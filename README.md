# Spicefit models: SPICE subcircuits that follow a power inductor's datasheet saturation curve

8 SPICE subcircuits for Coilcraft power inductors. Each one reproduces the part's **inductance vs DC current** curve from its datasheet, so a simulation shows the inductor sagging as it saturates instead of staying at its nominal value. They are written for ngspice, in syntax LTspice also reads; this repository's check runs ngspice only.

Browse them on the web with their charts: **[Spicefit](https://grain64.com/spicefit/)**.

## What a model is

- One `.lib` per part, one `.subckt` with two pins (current flows in at pin 1). The inductance follows L = L0 · (1 + (I/Is)^k)^-q with the datasheet DC resistance (DCR) in series. The parameter `T` is the part temperature in °C (default 25). **T scales the copper DCR only** (+0.393 %/°C from 25 °C). It does not change L or saturation: the datasheet curves are at 25 °C only, so the models do not claim any temperature dependence of the inductance.
- The **fitted parameters** are in the `.subckt`. The header of the file also carries **our own digitised points** of the datasheet curve, the **error**, the **datasheet link** and the **validity range**.
- Nothing of the maker's figure or table is copied here. The points are read from the datasheet figure by Spicefit; the datasheet is linked, not included.

## How they were fitted, and how far to trust them

**Points.** Spicefit reads each curve from the vector paths of the datasheet figure. Where the drawn line is straight (on the LPS figures, the flat stretch from the left edge of the log axis at 0.01 A up to the knee), it is sampled along its length, so every stretch of the curve has points, not just its corners. Each model has at least 10 points between its first point and the knee (the current where L has dropped 10 %); the count is in the "Points to the knee" column. Alternate points are held out of the fit, and the error is checked on them too. Errors are |model − point| / point at each point.

**Validity.** A model is valid from 0 A to the end of the drawn curve (the "Valid" column). The LPS curves start at 0.01 A, the left edge of their log axis, where they are flat, and the equation stays at that flat value below 0.01 A; the XAL curve starts at 0 A on a linear axis. Past the end of the drawn curve the model makes **no claim**. These are typical-case models from published curves: not worst case, no corners, no core loss, no frequency dependence.

**DCR.** The series resistance is the datasheet's DCR at 25 °C, and the column says whether that is the datasheet's max or typ value. The build refuses any model whose DCR is missing or under 1 mΩ.

**Parameters on a fit bound.** In 4 of the 8 models, the exponent q ended on its fit bound of 30, so q is **not a converged value** there: the curve bends more sharply at the knee than this equation can follow, and the errors in the table are what it reaches at the bound. We tried q up to 10⁵: q ran to that bound too and the error moved by less than 0.05 percentage points. We tried r = 1/q with r allowed below 0: it ended on its bound as well, and that form drives L to 0 at a finite current, so it is not used. Those files say so in their header ("q at the fit bound 30; not a converged value").

| Part | Valid | Points to the knee | Fit error (max) | Held-out error (max) | DCR | Parameter on a fit bound | Links |
|---|---|---|---|---|---|---|---|
| Coilcraft LPS3015-102MR | 0 to 2.45 A | 92 (0.01 to 2.11 A) | 4.61 % | 4.62 % | 0.075 ohm at 25 degC (the datasheet max, it gives no typ) | q at the fit bound 30 | [model page](https://grain64.com/spicefit/models/coilcraft/lps3015-102mr) · [datasheet](https://www.coilcraft.com/getmedia/5d262731-85ef-4348-8ab4-1044b4fc3cb8/lps3015.pdf) · [file](models/coilcraft/lps3015-102mr/lps3015-102mr.lib) |
| Coilcraft LPS3015-333MR | 0 to 0.455 A | 74 (0.01 to 0.427 A) | 3.62 % | 3.68 % | 1.3 ohm at 25 degC (the datasheet max, it gives no typ) | q at the fit bound 30 | [model page](https://grain64.com/spicefit/models/coilcraft/lps3015-333mr) · [datasheet](https://www.coilcraft.com/getmedia/5d262731-85ef-4348-8ab4-1044b4fc3cb8/lps3015.pdf) · [file](models/coilcraft/lps3015-333mr/lps3015-333mr.lib) |
| Coilcraft LPS4012-223MR | 0 to 0.818 A | 80 (0.01 to 0.74 A) | 3.97 % | 3.96 % | 0.6 ohm at 25 degC (the datasheet max, it gives no typ) | q at the fit bound 30 | [model page](https://grain64.com/spicefit/models/coilcraft/lps4012-223mr) · [datasheet](https://www.coilcraft.com/getmedia/a31b0140-5adf-4f7e-b7bf-5e9d605a87b9/LPS4012.pdf) · [file](models/coilcraft/lps4012-223mr/lps4012-223mr.lib) |
| Coilcraft LPS4414-102MR | 0 to 3.46 A | 103 (0.01 to 3.07 A) | 2.23 % | 5.33 % | 0.06 ohm at 25 degC (the datasheet max, it gives no typ) | none | [model page](https://grain64.com/spicefit/models/coilcraft/lps4414-102mr) · [datasheet](https://www.coilcraft.com/getmedia/fa8805ca-b278-4819-915a-b5cf632f0239/lps4414.pdf) · [file](models/coilcraft/lps4414-102mr/lps4414-102mr.lib) |
| Coilcraft LPS4414-333MR | 0 to 0.577 A | 71 (0.01 to 0.468 A) | 1.61 % | 1.26 % | 0.715 ohm at 25 degC (the datasheet max, it gives no typ) | none | [model page](https://grain64.com/spicefit/models/coilcraft/lps4414-333mr) · [datasheet](https://www.coilcraft.com/getmedia/fa8805ca-b278-4819-915a-b5cf632f0239/lps4414.pdf) · [file](models/coilcraft/lps4414-333mr/lps4414-333mr.lib) |
| Coilcraft LPS6235-103MR | 0 to 2.67 A | 98 (0.01 to 2.37 A) | 1.57 % | 1.60 % | 0.1 ohm at 25 degC (the datasheet max, it gives no typ) | none | [model page](https://grain64.com/spicefit/models/coilcraft/lps6235-103mr) · [datasheet](https://www.coilcraft.com/getmedia/6d1d784f-2f6f-4f07-8e50-5f62900ff819/lps6235.pdf) · [file](models/coilcraft/lps6235-103mr/lps6235-103mr.lib) |
| Coilcraft LPS6235-335MR | 0 to 0.107 A | 45 (0.01 to 0.0872 A) | 3.39 % | 5.11 % | 9.5 ohm at 25 degC (the datasheet max, it gives no typ) | q at the fit bound 30 | [model page](https://grain64.com/spicefit/models/coilcraft/lps6235-335mr) · [datasheet](https://www.coilcraft.com/getmedia/6d1d784f-2f6f-4f07-8e50-5f62900ff819/lps6235.pdf) · [file](models/coilcraft/lps6235-335mr/lps6235-335mr.lib) |
| Coilcraft XAL4030-472ME | 0 to 5.61 A | 14 (0 to 2.04 A) | 0.45 % | 0.29 % | 0.0401 ohm at 25 degC (the datasheet typ) | none | [model page](https://grain64.com/spicefit/models/coilcraft/xal4030-472me) · [datasheet](https://www.coilcraft.com/getmedia/6adcb47d-8b55-416c-976e-1e22e0d2848c/xal4000.pdf) · [file](models/coilcraft/xal4030-472me/xal4030-472me.lib) |

## Run them

```sh
sh run-all.sh
```

Needs `ngspice` on the path (run with ngspice 47 here, and with the Ubuntu package in CI). It simulates every model at all of its digitised points, prints the largest error for each, and exits non-zero on any ngspice error or when a file's simulated error differs from the error stated in its header by more than 0.05 percentage points. (Points are stored to 5 figures, so the last digit can differ from the table.) The same command runs in CI on every push (`.github/workflows/ngspice.yml`).

To use one model: `.include coilcraft/lps3015-102mr/lps3015-102mr.lib` (path under `models/`), then `X1 in out SF_LPS3015_102MR`.

## Use from an agent

Every model in this repository is also served read-only, so an AI assistant or a script can look one up without opening a page.

**MCP** (streamable HTTP, no key): `https://spicefit.grain64.com/mcp`

    claude mcp add --transport http spicefit https://spicefit.grain64.com/mcp

Tools: `search_models`, `get_model`, `get_netlist`.

**REST**

    curl 'https://spicefit.grain64.com/api/v1/models?q=XAL4030&family=inductor'
    curl 'https://spicefit.grain64.com/api/v1/models/coilcraft/xal4030-472me/lib' -o xal4030-472me.lib

100 calls a day per address without a key, 1,000 a day per account with a key. Each answer carries the model's largest error against the datasheet points it was fitted to; the `.lib` header states the same figures. A part that is not in the library returns a link to fit it from its datasheet chart. Docs: https://grain64.com/spicefit/docs/agents

## Licence and sources

The model files and scripts are MIT licensed (see `LICENSE`). They are derived from published datasheet curves; they are not the maker's models and are not endorsed by the maker. Check the part before you rely on it. Trademarks belong to their owners.

Found an error, or want a part modelled? Open an issue. More parts and the fitting tool: https://grain64.com/spicefit/.
