# Can three factories predict a fourth machine’s temperature?

A team has fitted a one-minute temperature forecast at three plants. The fourth plant has a warmer workshop, and the engineer suspects that its fan has lost cooling capacity. Compare the consequences of these two changes separately.

## Run the experiment

Use Python 3.9 or later and its standard library. Run the following commands from the folder containing `lab.py`.

```sh
python lab.py --csv results.csv
python lab.py --shift 0
python lab.py --cooling 0.5
python lab.py --noise 0
python -m unittest -v
```

Each row reports the root mean squared error (RMSE) on 80 held-out one-minute forecasts in degrees Celsius. The CSV stores the unrounded scores. Use `from lab import simulate` and `simulate(shift=6, cooling=0.8)` to run a custom setting inside Python.

## Inspect the model

Each observation is a separate operating snapshot. Machines A, B and C contribute 36, 48 and 60 training observations. D is reserved for evaluation. The random seeds keep corresponding operating points identical across scenarios.

Denote load by $u$, ambient temperature by $A$, and current equipment temperature by $T$. The generator draws the excess $T-A$ between 5 and 38 °C and the load fraction between 0.10 and 1.00. The one-minute change is

$$
\Delta T = 6u + 0.13c(A-T)+\varepsilon.
$$

The noise has mean zero and default standard deviation 0.15 °C. Cooling multiplier $c$ is one at the training sites. The settings `--shift` and `--cooling` affect only D. A room temperature shift translates both $A$ and $T$ by the same amount, leaving their difference unchanged.

| Forecast | Predicted change | Information available |
|---|---|---|
| Persistence | $0$ | Current temperature |
| Raw regression | $b_0+b_1u+b_2T$ | Current temperature and load |
| Heat balance | $hu+k(A-T)$ | Current temperature, load and room sensor |

Add each change to $T$ to obtain the forecast. Each training site computes its local matrix $X^TX$ and vector $X^Ty$ for each regression, where $y$ contains observed changes. The coordinator sums the three matrices and three vectors separately, then solves the resulting normal equations. This one-round calculation gives each observation equal weight. The tests compare its coefficients to a centrally fitted reference.

## Questions for a seminar

1. **Check the coefficients.** Remove measurement noise. Recover the generator’s two heat-balance coefficients. For a machine at 50 °C, a room at 20 °C and a load of 60%, separate the heating and cooling terms. Will the machine warm up over the next minute?
2. **Distinguish a shift from a fault.** Compare `--shift 0` with `--shift 12`. The default raw RMSE at D rises from 0.265 to 1.328 °C while the heat-balance RMSE stays at 0.182 °C. Explain the invariance algebraically. What happens if only the room sensor is biased?
3. **Challenge the physical assumption.** Keep the 12 °C shift and halve the cooling multiplier. The heat-balance RMSE at D reaches 1.530 °C. Why can a model with the correct equation still fail on a new plant? Identify one diagnostic measurement you would request before refitting.
4. **Design a fair comparison.** The heat model uses an extra sensor. Add ambient temperature as a separate feature to the raw regression. Compare its error to the heat model and check whether the two temperature coefficients approximately cancel. Which part of the observed gain comes from access to the sensor?

## Limits

The simulator deliberately builds in a linear heat balance. Its scores cannot validate an industrial installation. A single time step omits thermal lag and control feedback. Summary matrices may reveal information about local measurements, especially at small sites. The exercise simulates distributed estimation in one process and provides no privacy guarantee.
