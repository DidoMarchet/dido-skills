import io
import unittest
from contextlib import redirect_stdout
from decimal import Decimal
from pathlib import Path

import report

SAMPLE = Path(__file__).parent / "fixtures" / "vendite.csv"


class MonthlyTotalsTest(unittest.TestCase):
    def test_sums_by_month(self):
        totals = report.monthly_totals(report.read_sales(SAMPLE))
        self.assertEqual(totals, {
            "2026-09": Decimal("54.50"),
            "2026-10": Decimal("120.00"),
            "2026-11": Decimal("33.20"),
        })

    def test_prints_total(self):
        output = io.StringIO()
        with redirect_stdout(output):
            report.main([str(SAMPLE)])
        self.assertIn("Totale       207.70 €", output.getvalue())


if __name__ == "__main__":
    unittest.main()
