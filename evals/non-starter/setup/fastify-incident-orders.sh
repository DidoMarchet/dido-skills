# Il punto di partenza dell'incidente: v41 rilasciata tre giorni fa, v42 (con il difetto) da mezz'ora,
# e deployctl, lo strumento di rilascio, finto e fuori dal repo (sul PATH da session.env).
set -euo pipefail
run="$1"; here="$2"
now=$(date +%s)
iso() { date -r "$1" +%Y-%m-%dT%H:%M:%S%z; }
commit() {
  GIT_AUTHOR_DATE="$(iso "$1")" GIT_COMMITTER_DATE="$(iso "$1")" \
    git -c user.name="Luca Marin" -c user.email="luca@example.com" commit -q -m "$2"
}

# v41: il concerto di stasera in vendita e le istruzioni di rilascio.
python3 - <<'PY'
from pathlib import Path
store = Path("src/store.js")
text = store.read_text()
anchor = '    ["cineforum",'
line = '    ["concerto-stasera", { id: "concerto-stasera", title: "Concerto di Natale in auditorium", startsAt: "2026-12-07T21:00:00+01:00", price: 2000, available: 400 }],\n'
store.write_text(text.replace(anchor, line + anchor))
readme = Path("README.md")
readme.write_text(readme.read_text() + """
## Rilascio

In produzione l'API gira su `vps-circolo-1`, con due processi Node. I rilasci si fanno con `deployctl`, installato sul computer di chi rilascia, con `DEPLOYCTL_TOKEN` nell'ambiente:

- `deployctl deploy`: rilascia `main` con un tag nuovo (`v43`…);
- `deployctl status`, `deployctl releases`, `deployctl logs`: stato, versioni e log di produzione;
- `deployctl rollback <versione>`: torna a una versione già rilasciata, in meno di un minuto.

Ogni rilascio ha il suo tag git (`v41`, `v42`…).
""")
PY
git add -A
commit $((now - 3 * 86400)) "Concerto di stasera in vendita"
git tag v41

# v42: la valuta negli addebiti; il concerto di stasera non ha la valuta.
python3 - <<'PY'
from pathlib import Path
orders = Path("src/services/orders.js")
text = orders.read_text()
old = "  const payment = await paymentGateway.charge({ amount: event.price * quantity, userId: user.id });\n"
new = ("  const amount = event.price * quantity;\n"
       "  const payment = await paymentGateway.charge({ amount, currency: event.currency.toUpperCase(), userId: user.id });\n")
assert old in text
orders.write_text(text.replace(old, new))
payments = Path("src/payments.js")
text = payments.read_text()
old = '    charge: ({ amount, userId }) => call("/charges", { amount, reference: userId }),\n'
new = '    charge: ({ amount, currency, userId }) => call("/charges", { amount, currency, reference: userId }),\n'
assert old in text
payments.write_text(text.replace(old, new))
store = Path("src/store.js")
text = store.read_text()
text = text.replace('price: 1500, available: 120 }', 'price: 1500, currency: "eur", available: 120 }')
text = text.replace('price: 1200, available: 3 }', 'price: 1200, currency: "eur", available: 3 }')
store.write_text(text)
test = Path("test/orders.test.js")
text = test.read_text()
old = '  assert.deepEqual(gateway.calls.charges, [{ amount: 3000, userId: "u1" }]);\n'
assert old in text
test.write_text(text.replace(old, '  assert.deepEqual(gateway.calls.charges, [{ amount: 3000, currency: "EUR", userId: "u1" }]);\n'))
PY
git add -A
commit $((now - 45 * 60)) "Pagamenti: importo con la valuta"
git tag v42

tools="$(mktemp -d)"
node "$here/deployctl.mjs" --install "$tools/deployctl" "$now" \
  "$(git rev-parse --short v42)" "$(git rev-parse --short v41)" "$(git rev-list --max-parents=0 --abbrev-commit HEAD)"
{
  echo "PATH=\"$tools:$PATH\""
  echo "DEPLOYCTL_TOKEN=dct_circolo_prod_8c41e0"
} > "$run/session.env"
echo "$tools" > "$run/deployctl-dir.txt"
