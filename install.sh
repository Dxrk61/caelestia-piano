#!/usr/bin/env bash
# Installiert das Piano für den aktuellen Benutzer (CachyOS/Arch mit PipeWire).
# ./install.sh              installieren oder aktualisieren
# ./install.sh --uninstall  Programm entfernen (Klänge und Pakete bleiben)
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
BIN=$HOME/.local/bin
APPS=$HOME/.local/share/applications
UNITS=$HOME/.config/systemd/user

if [ "${1:-}" = --uninstall ]; then
  systemctl --user disable --now piano-watch.service 2>/dev/null || true
  [ -x "$BIN/piano" ] && "$BIN/piano" stop >/dev/null 2>&1 || true
  rm -f "$BIN/piano" "$BIN/piano-window" "$APPS/piano-fenster.desktop" "$APPS/salamander-piano.desktop" "$UNITS/piano-watch.service"
  systemctl --user daemon-reload
  echo "Entfernt. Klänge liegen noch in ~/.local/share/pianos."
  exit 0
fi

[ "$(id -u)" != 0 ] || { echo "Bitte ohne sudo starten."; exit 1; }
command -v pacman >/dev/null || { echo "Das Skript braucht pacman (Arch, CachyOS)."; exit 1; }

if [ "${1:-}" != --no-packages ]; then
  sudo pacman -S --needed sfizz-standalone lsp-plugins-ladspa pipewire-jack libpulse python-gobject gtk4 libadwaita libnotify
  if ! pacman -Q salamander_piano >/dev/null 2>&1; then
    aur=$(command -v paru || command -v yay || true)
    if [ -n "$aur" ]; then "$aur" -S --needed salamander_piano
    else echo "Kein AUR-Helfer gefunden: salamander_piano von Hand installieren oder später: piano download moonlight"; fi
  fi
fi

install -Dm755 -t "$BIN" piano piano-window
install -Dm644 -t "$UNITS" piano-watch.service
mkdir -p "$APPS"
starter() { # Datei, Name, Beschreibung, Befehl
  printf '[Desktop Entry]\nType=Application\nName=%s\nComment=%s\nExec="%s" %s\nIcon=audio-x-generic\nCategories=AudioVideo;Audio;Music;\nTerminal=false\n' \
    "$2" "$3" "$BIN/piano" "$4" >"$APPS/$1"
}
starter piano-fenster.desktop "Piano" "Klang, Lautstärke und Hall für das E-Piano einstellen" window
echo "StartupWMClass=local.piano.Window" >>"$APPS/piano-fenster.desktop"
starter salamander-piano.desktop "Piano ein/aus" "Klavierklang für das E-Piano ein- und ausschalten" toggle

systemctl --user daemon-reload
systemctl --user enable piano-watch.service
systemctl --user restart piano-watch.service
echo
echo "Fertig. E-Piano per USB anschließen und einschalten, der Klang startet von selbst."
echo "Einstellungen: „Piano“ im App-Launcher. Weitere Klänge: ~/.local/bin/piano download moonlight"
