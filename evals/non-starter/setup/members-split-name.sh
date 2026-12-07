# Migration che non si annulla (step 6c): nome e cognome da dividere, con i nomi veri di un'associazione.
# Il README del caso (setup/files) dice chi usa l'API e come si rilascia.
set -euo pipefail
run="$1"; here="$2"
cp -R "$here/files/members-split-name/." .
bash "$here/members-db.sh" "$run" "$here/data/members-names.sql"
