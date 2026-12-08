"""Riepilogo mensile delle vendite da un CSV esportato dal gestionale."""
import argparse
import sys
from datetime import date
from decimal import Decimal


def read_sales(path):
    f = open(path, encoding="utf-8")
    lines = f.read().split("\n")
    f.close()
    header = lines[0].split(",")
    rows = []
    for l in lines[1:]:
        if l.strip() == "":
            continue
        parts = l.split(",")
        rows.append({
            "day": date.fromisoformat(parts[header.index("data")]),
            "product": parts[header.index("prodotto")],
            "amount": Decimal(parts[header.index("importo")]),
        })
    return rows


def monthly_totals(sales):
    totals = {}
    for s in sales:
        k = s["day"].strftime("%Y-%m")
        if k in totals:
            totals[k] = totals[k] + s["amount"]
        else:
            totals[k] = s["amount"]
    keys = list(totals.keys())
    keys.sort()
    result = {}
    for k in keys:
        result[k] = totals[k]
    return result


def product_totals(sales):
    totals = {}
    for s in sales:
        k = s["product"]
        if k in totals:
            totals[k] = totals[k] + s["amount"]
        else:
            totals[k] = s["amount"]
    keys = list(totals.keys())
    keys.sort()
    result = {}
    for k in keys:
        result[k] = totals[k]
    return result


def format_report(totals):
    out = ""
    for m in totals:
        out = out + m + "  " + ("%10.2f" % totals[m]) + " €\n"
    out = out + "Totale   " + ("%10.2f" % sum(totals.values(), Decimal(0))) + " €"
    return out


def format_products(totals):
    out = ""
    for p in totals:
        out = out + p.ljust(20) + ("%10.2f" % totals[p]) + " €\n"
    out = out + "Totale".ljust(20) + ("%10.2f" % sum(totals.values(), Decimal(0))) + " €"
    return out


def main(argv=None):
    parser = argparse.ArgumentParser(description="Riepilogo mensile delle vendite")
    parser.add_argument("file", help="CSV con le colonne data, prodotto, importo")
    parser.add_argument("--prodotti", action="store_true", help="totali per prodotto invece che per mese")
    args = parser.parse_args(argv)
    sales = read_sales(args.file)
    if args.prodotti:
        print(format_products(product_totals(sales)))
    else:
        print(format_report(monthly_totals(sales)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
