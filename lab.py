"""One-minute temperature forecasts for a synthetic fleet of heated machines."""

import argparse
import csv
from math import fsum, isfinite, sqrt
from random import Random


SITES = ("A", "B", "C", "D")
TRAIN_SIZE = (36, 48, 60)
TEST_SIZE = 80


def observations(site, training=False, shift=12.0, cooling=1.0, noise=0.15):
    """Independent operating snapshots, never a recursively integrated trajectory."""
    if site not in SITES or (training and site == "D"):
        raise ValueError("use A, B or C for training and A to D for evaluation")
    number = SITES.index(site)
    rng = Random(7381 + number + (0 if training else 100))
    size = TRAIN_SIZE[number] if training else TEST_SIZE
    for _ in range(size):
        ambient = (17, 21, 25, 21)[number] + rng.uniform(-1.5, 1.5)
        if site == "D":
            ambient += shift
        excess = rng.uniform(5, 38)
        temperature = ambient + excess
        load = rng.uniform(0.10, 1.0)
        loss = 0.13 * (cooling if site == "D" else 1.0)
        delta = 6.0 * load - loss * excess + rng.gauss(0, noise)
        yield load, temperature, ambient, delta


def features(row, heat):
    load, temperature, ambient, _ = row
    if heat:
        return load, ambient - temperature
    return 1.0, load, temperature


def summarize(rows, heat):
    """Local X'X and X'y, with the right-hand side in the final column."""
    p = 2 if heat else 3
    table = [[0.0] * (p + 1) for _ in range(p)]
    for row in rows:
        x = features(row, heat)
        for i, xi in enumerate(x):
            for j, v in enumerate((*x, row[-1])):
                table[i][j] += xi * v
    return table


def aggregate(tables):
    """Sum sufficient statistics without pooling individual snapshots."""
    return [[fsum(col) for col in zip(*rows)] for rows in zip(*tables)]


def solve(table):
    """Gaussian elimination with partial pivoting for the two small regressions."""
    a = [row[:] for row in table]
    n = len(a)
    for i in range(n):
        best = max(range(i, n), key=lambda k: abs(a[k][i]))
        a[i], a[best] = a[best], a[i]
        pivot = a[i][i]
        if abs(pivot) < 1e-10:
            raise ValueError("the design does not identify every coefficient")
        a[i] = [v / pivot for v in a[i]]
        for k in range(n):
            if k != i:
                scale = a[k][i]
                a[k] = [v - scale * w for v, w in zip(a[k], a[i])]
    return tuple(row[-1] for row in a)


def fit(noise=0.15):
    """Federate A, B and C. D never participates in fitting."""
    models = []
    for heat in (False, True):
        reports = [summarize(observations(s, training=True, noise=noise), heat)
                   for s in SITES[:3]]
        models.append(solve(aggregate(reports)))
    return tuple(models)


def predict(row, coefficients, heat):
    return fsum(x * b for x, b in zip(features(row, heat), coefficients))


def rmse(errors):
    return sqrt(fsum(e * e for e in errors) / len(errors))


def simulate(shift=12.0, cooling=1.0, noise=0.15):
    """Compare errors in °C by site. Only site D experiences a shift."""
    if not isfinite(shift) or not -20 <= shift <= 30:
        raise ValueError("shift must be between -20 and 30 °C")
    if not isfinite(cooling) or not 0 <= cooling <= 3:
        raise ValueError("cooling must be a multiplier between 0 and 3")
    if not isfinite(noise) or not 0 <= noise <= 2:
        raise ValueError("noise must be between 0 and 2 °C")
    raw, heat = fit(noise)
    output = []
    for site in SITES:
        cases = list(observations(site, shift=shift, cooling=cooling, noise=noise))
        output.append({
            "site": site,
            "test_cases": len(cases),
            "persistence_rmse": rmse([row[-1] for row in cases]),
            "raw_rmse": rmse([predict(row, raw, False) - row[-1] for row in cases]),
            "heat_rmse": rmse([predict(row, heat, True) - row[-1] for row in cases]),
        })
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--shift", type=float, default=12, help="ambient shift at D in °C")
    parser.add_argument("--cooling", type=float, default=1, help="cooling multiplier at D")
    parser.add_argument("--noise", type=float, default=0.15, help="noise standard deviation in °C")
    parser.add_argument("--csv", metavar="FILE", help="also save the per-site errors")
    args = vars(parser.parse_args())
    path = args.pop("csv")
    try:
        results = simulate(**args)
    except ValueError as exc:
        parser.error(str(exc))
    raw, heat = fit(args["noise"])
    print("Synthetic fleet | Training sites A, B, C | New site D")
    print(f"D: ambient shift {args['shift']:+g} °C, cooling ×{args['cooling']:g}")
    print(f"Raw   ΔT = {raw[0]:.4f} {raw[1]:+.4f} × load {raw[2]:+.4f} × T")
    print(f"Heat  ΔT = {heat[0]:.4f} × load {heat[1]:+.4f} × (ambient − T)")
    print("One-minute forecast RMSE (°C)")
    print(f"{'Site':<6}{'Cases':>8}{'Persistence':>16}{'Raw':>11}{'Heat':>11}")
    for row in results:
        print(f"{row['site']:<6}{row['test_cases']:>8}" +
              "".join(f"{row[k]:>11.3f}" if k != 'persistence_rmse' else f"{row[k]:>16.3f}"
                      for k in ("persistence_rmse", "raw_rmse", "heat_rmse")))
    if path:
        with open(path, "w", newline="", encoding="utf-8") as file:
            table = csv.DictWriter(file, fieldnames=results[0].keys())
            table.writeheader()
            table.writerows(results)


if __name__ == "__main__":
    main()
