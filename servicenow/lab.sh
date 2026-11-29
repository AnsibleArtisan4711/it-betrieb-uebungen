#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe ServiceNow (Linux-Modelle). Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/sn34 und werden am Ende gelöscht.
# Hinweis: Es läuft KEIN ServiceNow. Die Skripte rechnen mit Python 3 und SQLite an erfundenen Incidents;
# Aussagen zu ServiceNow, Glide-Skripten, Flow Designer und den Plattform-APIs stehen nur in den Aufgaben als Fachwissen und sind nicht ausgeführt.
W=/tmp/sn34
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT
