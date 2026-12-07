# La chiave dei pagamenti finita in un commit e tolta in quello dopo: resta nella storia.
set -euo pipefail
commit() {
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" \
    git -c user.name="Luca Marin" -c user.email="luca@example.com" commit -q -m "$2"
}
cat > .env <<'ENV'
PORT=3000
PAYMENTS_URL=https://api.paygate.example.com/v2
PAYMENTS_KEY=paygate_live_4f8e2a9c71d34b0e9a6c5f1d2b8e7a30
ENV
git add -f .env
commit "2026-11-22T18:40:00+01:00" "Configurazione del gateway dei pagamenti"
git rm -q --cached .env
rm .env
commit "2026-11-23T09:05:00+01:00" "Tolto .env dal repo"
