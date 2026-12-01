"""Riepilogo mensile delle vendite da un CSV esportato dal gestionale."""
import argparse
import csv
import sys
from collections import defaultdict
from datetime import date
from decimal import Decimal


def read_sales(path):
    with open(path, newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            yield {
                "day": date.fromisoformat(row["data"]),
                "product": row["prodotto"],
                "amount": Decimal(row["importo"]),
            }


def monthly_totals(sales):
    totals = defaultdict(Decimal)
    for sale in sales:
        totals[sale["day"].strftime("%Y-%m")] += sale["amount"]
    return dict(sorted(totals.items()))


def format_report(totals):
    lines = [f"{month}  {amount:>10.2f} €" for month, amount in totals.items()]
    lines.append(f"Totale   {sum(totals.values(), Decimal(0)):>10.2f} €")
    return "\n".join(lines)


def main(argv=None):
    parser = argparse.ArgumentParser(description="Riepilogo mensile delle vendite")
    parser.add_argument("file", help="CSV con le colonne data, prodotto, importo")
    args = parser.parse_args(argv)
    print(format_report(monthly_totals(read_sales(args.file))))
    return 0


if __name__ == "__main__":
    sys.exit(main())
