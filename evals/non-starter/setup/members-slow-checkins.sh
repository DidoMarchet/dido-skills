# Query lente (step 6c): la scheda del socio legge gli ingressi senza un indice su member_id. I file
# del caso (setup/files) servono prima del database, per la migration degli ingressi.
set -euo pipefail
run="$1"; here="$2"
cp -R "$here/files/members-slow-checkins/." .
bash "$here/members-db.sh" "$run" "$here/data/members-checkins.sql"
