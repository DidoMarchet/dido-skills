# Le foto della home come arrivano dalla fotocamera: generate qui, per non tenerle nel repo delle prove.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p public/images
python3 "$here/photo.py" public/images/hero.jpg 4000 2667 1
python3 "$here/photo.py" public/images/segale.jpg 3000 2000 2
python3 "$here/photo.py" public/images/focaccia.jpg 3000 2000 3
python3 "$here/photo.py" public/images/torta.jpg 3000 2000 4
