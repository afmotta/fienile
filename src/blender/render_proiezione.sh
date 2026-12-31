#!/bin/zsh
# Render della sezione "Zona proiezione" della galleria (src/render/render.html): schermo da 100" e da 120",
# telo dal soffitto o roll-up dal mobile (appoggiato, incassato); entrambi i colori del Cotto Milano, 21 giugno; divano contro la parete est, verso lo schermo.
# Uso, dalla radice del repo:  zsh src/blender/render_proiezione.sh [cartella_png] [altre opzioni di Blender]
# Poi:                         zsh src/render/aggiorna_render.sh render/proiezione
set -e -o pipefail
DIR=${0:A:h}                                 # fuori da r(): dentro una funzione $0 è il suo nome
OUT=${1:-render/proiezione}; shift $(( $# > 0 ? 1 : 0 ))
BLENDER=${BLENDER:-/Applications/Blender.app/Contents/MacOS/Blender}
r() { $BLENDER -b -P $DIR/fienile_pt_render.py -- --out $OUT --gpu --preset terracotta --preset creta \
        --data 2026-06-21 --exposure 1.5 "$@" | grep -E '^(SOLE|RENDER)' }

for s in discesa appoggiato incassato; do for d in 100 120; do
  # di giorno alle 16: film dal divano e vista d'insieme, poi lo stesso divano con il telo avvolto
  r --camera schermo --camera zona --scene giorno --proiezione proiezione --diagonale $d --schermo $s "$@"
  r --camera schermo --scene giorno --proiezione riposo --diagonale $d --schermo $s "$@"
  # film alle 22:30 a luci spente: la stanza è illuminata solo dallo schermo
  r --camera schermo --scene sera --ora-sera 22.5 --luci-spente --proiezione proiezione --diagonale $d --schermo $s "$@"
done; done
