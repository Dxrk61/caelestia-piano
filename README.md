# caelestia-piano

E-Piano per USB an den PC anschließen, einschalten, losspielen: Der Klang kommt vom PC statt aus dem Piano.
Gebaut für CachyOS/Arch mit PipeWire. Das Fenster übernimmt die [Caelestia](https://github.com/caelestia-dots/caelestia)-Farben,
Caelestia ist aber keine Voraussetzung.

- **Klang**: [sfizz](https://sfztools.github.io/sfizz/) mit dem Salamander Grand Piano (Aufnahmen eines Yamaha-C5-Flügels)
- **Automatik**: startet beim Einschalten des Pianos, endet beim Ausschalten
- **Laut genug**: Die Aufnahmen sind sehr leise, deshalb kräftige Verstärkung mit Studio-Limiter gegen Übersteuern
- **Eigener Lautstärkeregler** „Piano“ im Mixer, unabhängig von anderen Apps
- **Fenster** für Klang, Lautstärke, Hall und Ein/Aus
- **Wenig Verzögerung**: Puffer von 128 Samples (ca. 3 ms)

## Installieren

```sh
git clone https://github.com/Dxrk61/caelestia-piano.git
cd caelestia-piano
./install.sh
```

Das Skript installiert die nötigen Pakete (fragt nach dem sudo-Passwort), darunter die Klavier-Samples `salamander_piano`
aus dem AUR (rund 750 MB). Danach das E-Piano einschalten und spielen. Am Piano selbst die Lautstärke herunterdrehen.

Aktualisieren: `git pull && ./install.sh`. Entfernen: `./install.sh --uninstall`.

## Benutzen

Im App-Launcher **„Piano“** öffnen, oder im Terminal:

| Befehl | Wirkung |
|---|---|
| `piano start`, `stop`, `toggle`, `status` | ein, aus, umschalten, anzeigen |
| `piano volume 70`, `+5`, `-5` | Lautstärke |
| `piano hall 10` | Hall von 0 bis 100 |
| `piano sound`, `piano sound moonlight` | Klänge auflisten, wählen |
| `piano download moonlight` | weiteren Klang laden (je ca. 800 MB, archive.org ist langsam) |

Falls `piano` nicht gefunden wird, liegt `~/.local/bin` nicht im `PATH`: dann `~/.local/bin/piano` schreiben.

### Weitere Klänge

[Accurate-Salamander](https://www.ir.isas.jaxa.jp/~cyamauch/AccurateSalamander/) sind überarbeitete Fassungen derselben Aufnahmen:

| Name | Charakter |
|---|---|
| `accurate` | hell und klar |
| `twilight` | leise Töne etwas weicher |
| `moonlight` | weich, bei hartem Anschlag kräftig |
| `noct` | am sanftesten |

### Hotkeys (Caelestia/Hyprland, optional)

Den Inhalt von [`hyprland.lua`](hyprland.lua) in `~/.config/caelestia/hypr-user.lua` einfügen. Dann regelt
Super + Lautstärke lauter/leiser nur das Piano, und das Fenster öffnet sich schwebend.

## Wenn etwas nicht klappt

- **Falsches MIDI-Gerät**: Genommen wird das erste. Namen mit `pw-link -o | grep Midi-Bridge` anzeigen und in
  `~/.config/piano/config` eintragen, z. B. `MIDI='Digital Piano.*MIDI 1'`. Danach
  `systemctl --user restart piano-watch`.
- **Knackser**: `QUANTUM=256` in `~/.config/piano/config` eintragen, dann `piano start`.
- **Verzögerung**: Funk- und Bluetooth-Kopfhörer verzögern zusätzlich, Kabelkopfhörer sind besser.
- **Pedal ohne Wirkung**: Steckt es wirklich in der Buchse SUSTAIN?
- **Meldungen ansehen**: `journalctl --user -u piano-watch -u salamander-piano -u salamander-piano-volume`

Getestet mit einem Yamaha P-145BT.

## Lizenzen der Klänge

Die Samples sind nicht Teil dieses Repos. Salamander Grand Piano von Alexander Holm und Accurate-Salamander stehen
unter CC-BY.
