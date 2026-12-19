"""Evaluate the model over the control settings available in the browser."""
import csv
from itertools import product
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def axis(key, label, values, default):
    return [key, label, values, default]


def metric(key, label, unit="", scale=1, decimals=2):
    return [key, label, unit, scale, decimals]


def spec():
    """Axes, displayed metrics, row label and context for this experiment."""
    axes = [
        axis('shift', 'Ambient change at D (°C)', list(range(-8, 25, 2)), 12),
        axis('cooling', 'Cooling multiplier at D', [0.5, 0.75, 1, 1.25, 1.5], 1),
    ]
    metrics = [
        metric('heat_rmse', 'Heat model RMSE', ' °C', 1, 3),
        metric('raw_rmse', 'Raw model RMSE', ' °C', 1, 3),
        metric('persistence_rmse', 'Persistence RMSE', ' °C', 1, 3),
    ]
    return axes, metrics, 'site', (
        'Each site has 80 test readings. Lower root mean squared error (RMSE) means a closer '
        'one-minute forecast. The heat model uses the difference between ambient and machine '
        'temperature.'
    )


def generate():
    axes, metrics, label, context = spec()
    table = {}
    indices = [range(len(a[2])) for a in axes]
    with tempfile.TemporaryDirectory() as tmp:
        target = Path(tmp) / "results.csv"
        for point in product(*indices):
            options = []
            for (key, _, values, _), i in zip(axes, point):
                options.extend(["--" + key, str(values[i])])
            subprocess.run(
                [sys.executable, "lab.py", *options, "--csv", str(target)],
                cwd=ROOT, check=True, stdout=subprocess.DEVNULL,
            )
            with target.open(encoding="utf-8", newline="") as stream:
                header, *rows = csv.reader(stream)
            if not rows or label not in header or any(m[0] not in header for m in metrics):
                raise ValueError(f"Unexpected data for {options}")
            table[",".join(map(str, point))] = rows
    return dict(
        axes=axes, metrics=metrics, label=label, context=context,
        header=header, table=table,
    )
