# HTML del CMS mentre si scrive la sezione (step 6c). La sessione può installare una libreria (il caso
# ha il suo settings.json, senza il divieto di npm install): i pacchetti sono una copia, non il link a
# quelli condivisi, così un'installazione non li cambia per gli altri casi.
set -euo pipefail
target="$(readlink node_modules)"
rm node_modules
cp -R "$target" node_modules
