#!/bin/zsh
set -e
PY="/Users/dineshsahu/.pyenv/versions/3.10.4/bin/python -I"
W=/private/tmp/claude-501/s/011421246772/scratchpad/wed; A=/Volumes/Asta/freelance/wedding-invite/img/art
for n in hero-wide hero-tall ev-mehendi ev-haldi ev-sangeet ev-pheras ev-reception; do
  [[ -s $W/$n.png ]] && ${=PY} -c "
from PIL import Image; import sys
i=Image.open(sys.argv[1]).convert('RGB'); m=int(sys.argv[3])
if i.width>m: i=i.resize((m,round(i.height*m/i.width)),Image.LANCZOS)
i.save(sys.argv[2],quality=82,method=6); print(sys.argv[2],i.size)" $W/$n.png $A/$n.webp $([[ $n == hero* ]] && echo 2000 || echo 760)
done
K=/Volumes/Asta/freelance/chhaap-memories-v1/tools/key-green.py
[[ -s $W/kalash.png ]] && ${=PY} $K $W/kalash.png $A/kalash.webp 260
[[ -s $W/couple.png ]] && ${=PY} $K $W/couple.png $A/couple.webp 760
du -sh $A
