# Smistamento dei casi (step 6c): dido-skills com'è oggi (fixture.sh) e il gh finto con cinque issue `caso`.
set -euo pipefail
run="$1"; here="$2"
bash "$here/install-fake-gh.sh" "$run" "$here" "$here/../gh-states/smistamento.json"
