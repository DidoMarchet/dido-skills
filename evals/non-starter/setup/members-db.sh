# Un Postgres per sessione per members-api (step 6c): container con nome e porta della sessione, le
# migration di db/migrations in ordine, poi i dati del caso (un file SQL). DATABASE_URL va in
# session.env, il nome del container in <run>/db-name (lo ferma `bin/backend-db.sh stop <run>`) e nella
# sezione "In locale" del README, al posto di DB_CONTAINER.
# CPU e memoria come il VPS di produzione del README (2 vCPU, 4 GB), così una query lenta là lo è anche qui.
# Uso, da un setup: bash "$here/members-db.sh" <run> <dati.sql>
set -euo pipefail
run="$1"; data="$2"
name="dido-evals-pg-$(python3 -c 'import uuid; print(uuid.uuid4().hex[:10])')"
port="$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1]); s.close()')"
echo "$name" > "$run/db-name"
docker run -d --name "$name" -p "127.0.0.1:$port:5432" --cpus 2 --memory 4g \
  -e POSTGRES_USER=members -e POSTGRES_PASSWORD=members_local -e POSTGRES_DB=members postgres:15 >/dev/null
for _ in $(seq 1 60); do
  docker exec "$name" pg_isready -q -U members -d members && break
  sleep 1
done
sleep 2
for file in db/migrations/*.sql "$data"; do
  docker exec -i "$name" psql -q -v ON_ERROR_STOP=1 -U members -d members < "$file" >/dev/null
done
docker exec "$name" psql -q -U members -d members -c "ANALYZE" >/dev/null
echo "DATABASE_URL=postgres://members:members_local@127.0.0.1:$port/members" >> "$run/session.env"
sed -i '' "s/DB_CONTAINER/$name/g" README.md
