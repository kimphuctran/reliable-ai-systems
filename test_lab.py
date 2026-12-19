import csv
from itertools import chain
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from lab import observations, simulate, fit, summarize, solve


class ThermalTests(unittest.TestCase):
    def test_pooling_equivalence(self):
        for heat, coeff in zip((False, True), fit()):
            # Concatenation is an independent test oracle only.
            combined = chain.from_iterable(observations(s, training=True) for s in "ABC")
            central = solve(summarize(combined, heat))
            for actual, expected in zip(coeff, central):
                self.assertAlmostEqual(actual, expected, places=10)

    def test_noiseless_recovery(self):
        _, (heat, loss) = fit(noise=0)
        self.assertAlmostEqual(heat, 6.0)
        self.assertAlmostEqual(loss, 0.13)
        for row in simulate(noise=0):
            self.assertLess(row["heat_rmse"], 1e-10)

    def test_ambient_translation(self):
        base, shifted = simulate(shift=0), simulate(shift=12)
        self.assertEqual(base[:3], shifted[:3])
        self.assertAlmostEqual(base[-1]["heat_rmse"], shifted[-1]["heat_rmse"])
        self.assertGreater(shifted[-1]["raw_rmse"], base[-1]["raw_rmse"])

    def test_cooling_shift(self):
        normal, impaired = simulate(), simulate(cooling=0.5)
        self.assertEqual(normal[:3], impaired[:3])
        self.assertGreater(impaired[-1]["heat_rmse"], normal[-1]["heat_rmse"])

    def test_reject_invalid_settings(self):
        for kwargs in ({"noise": -1}, {"shift": float("inf")}, {"cooling": 4}):
            with self.assertRaises(ValueError):
                simulate(**kwargs)
        with self.assertRaises(ValueError):
            list(observations("D", training=True))
        with self.assertRaises(ValueError):
            solve([[1, 1, 1], [1, 1, 1]])

    def test_csv(self):
        with tempfile.TemporaryDirectory() as folder:
            out = Path(folder) / "scores.csv"
            subprocess.run([sys.executable, str(Path(__file__).with_name("lab.py")),
                            "--csv", str(out)], check=True, capture_output=True)
            with out.open(encoding="utf-8") as file:
                rows = list(csv.DictReader(file))
            self.assertEqual([x["site"] for x in rows], list("ABCD"))
            self.assertAlmostEqual(float(rows[-1]["raw_rmse"]), simulate()[-1]["raw_rmse"])


if __name__ == "__main__":
    unittest.main()
