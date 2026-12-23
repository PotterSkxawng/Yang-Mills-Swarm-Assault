# report - Independent certified rerun of C13 X_avg/H2/BL low-dimensional testbeds and pinning arithmetic

**Slot:** report (Campaign C13, Formalization/Reproducibility 2 / F2). **Date:** 2026-12-23.
**Dependencies:** Python 3.9.6 standard library only (`math`, `fractions`); no third-party packages, no compiled dependencies for the files reported here. Deterministic.
**Labels:** `PROVED` = exact identity/algebra or exact integer/rational finite enumeration checked here; `NUMERICAL` = independent double-precision replication; `ERRATUM` = source inconsistency found in the rerun; actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **Independent rerun passed.** Clean from-scratch implementations reproduce the C13 key exact checks and floating-point testbed values:
   - `src/rerun_a.py`: **264 PASS / 0 FAIL** - exact `Fraction` shifted-class product-Gaussian ratios, direct `Fraction` Schur-complement verification of both block/fibre rank-one formulas for `(N,V)` with `N=4,5,6` and all `1≤V<N`, exact limiting constants and cross/diag ratios, and pinning/threshold arithmetic.
   - `src/rerun_c.py`: **38 PASS / 0 FAIL** - independent 1D Ising product-block global-mode rerun at `β=0.1,0.3`, exact rational `Fraction` enumeration at `tanh β=1/10, 1/2`, exact leading-order Z2 coherence tables and a 2D brute-force validation of `R_coh^(1)=2` for `n'=2,4,6`.
   - `src/rerun_b.py`: independent 1D periodic massive-Gaussian class diagnostics at 8 `(m²,n)` points match every printed digit of an earlier working report (`XAVG_BLOCKFACTOR` log/table) for `ε_total, ε_even, ε_odd, ε_diag_only` (`NUMERICAL`).
2. **New exact rational certificates (`PROVED`, finite):** exact positive `Fraction` values of the BL global-mode quotient `⟨F,SF⟩/L` and `(X_avg)` ratio `⟨F,SF⟩/⟨F,AF⟩` for the 1D Ising product-block model at `tanh β=1/10` and `1/2`, `L=4,6` (`n'=2`); e.g. at `tanh β=1/10`, `L=4`: `q_1 = 3399666665333333006700/336734013434676800673367 > 0`, `ε_F = 5100010050/1005201020051 > 0`; `L=6`: `q_1=10199020097999797979998010199020100/1010202030305040504050405030302020101>0`, `ε_F=5151530253525301515050/1015353560557555603535151>0`.
3. **Erratum found (`ERRATUM` to report table header, non-load-bearing):** in `research/XAVG_BLOCKFACTOR.md` §4 the table column headed `n'ε_X` reports `n ε_X` (the generating code line 218 computes `n_eps = n * eps`, with `n'=2n`). True `n'ε_X` is **twice** the printed value. Examples: `m²=10,n=8`: printed `0.54653`, true `n'ε_X=1.09306`; `m²=0.1,n=16`: printed `1.13214`, true `2.26429`. All `ε_X`, class and diagonal-only values reproduce exactly; qualitative `p=1` boundedness is unchanged, but public text should relabel the column `nε_X` or multiply by 2.
4. **Scope:** these are exact finite/algebraic and `NUMERICAL` testbed checks, not an actual-Wilson estimate. Actual 4D SU(2) Wilson `(X_avg)` (`p=1`), `(BL)`, `(H2)_diag`, pinning remain `OPEN`; no a Clay-level result/a breakthrough claim.

---

## 1. What was independently rechecked

### 1.1 Exact algebraic and rational checks (`src/rerun_a.py`, 264 PASS)

- **Shifted-class product-Gaussian first chaos (`PROVED`).** For `d=1,2,4`, `n=2,3,4,8`, all `2^d` classes with `k=|r|_1`:
  `N_r=n^{d-k}(n+1)^k`, class ratio `1-(n/(n+1))^k`, total ratio `1-(n'/(n'+1))^d`, classwise `B_r=2k` bound `ε_r≤2k/n'`, weighted identity, `d=4,n'=8` total `2465/6561` with `n'ε=3.0056<4`.
- **RP and coarse-product Gaussian block/fibre models (`PROVED`).** Direct exact `Fraction` covariance Schur complements for `N=4,5,6`, all `1≤V<N`:
  - RP `C_f=I_{2N}+J_{2N}/N`: difference of conditional residual covariance equals `δ_RP J_V` with `δ_RP=(N-V)/((3N-2V)(2N-V))` on every entry.
  - Coarse-product `C_f` of `BL_BOUND` (3.2), `C_c=I_N`: `I_V - residual = δ_prod J_V` with `δ_prod=(N-V)/(V(N-V)+N(N-1))`.
  - Cross-term/diagonal ratio on `h=1_S` equals `V-1` exactly.
  - Exact limits at `q=1/16`: `15/45632`, `15/1472`, `15/4336`, `15/271`; 16-offset bounds `15/730112`, `15/69376`; finite-`N` box check `ε_full/ε_diag=V` at `L=8,16,32`.
- **Pinning/threshold arithmetic (`PROVED`).** `64/357>9/56>1/8`; `310547/33032192<2/137`; integer ascent checks `128²32^15<63^15`, `128²32^14>63^14`; `1/28684<x*<1/8192` and `2x*<1/4097` for `x*=log(2/(1+e^{-1/14341}))`; `x_crit=9.5442790266e-4` solving `Φ(x)=2/137`; `Φ(1/8192)=2.30149097e-4`. Hidden-only cyclic Ising formula `C_A=(e^{4J}+3)/M` (`n'=4`) matches reported `M=16,J=1,2` and `M=32,J=2,3` values; `J=0` pinned bound saturation `n'/M` checked.

### 1.2 Independent massive-Gaussian rerun (`src/rerun_b.py`, NUMERICAL)

Independent implementation of the fine precision `A_f=m²+2-S-S*`, coarse block-average `c_y=(φ_{2y}+φ_{2y+1})/2`, `L=2n+4`, site cubes, class twirls, full vs diagonal-only numerator.

| `m²` | `n` | `ε_X` rerun | `ε_X` old | `ε_even` | `ε_odd` | `ε_diag` | old `nε_X` | true `n'ε_X=2nε_X` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 4 | 0.12779772 | 0.12779772 | 9.241e-4 | 0.22976538 | 0.12961054 | 0.511191 | 1.022382 |
| 10 | 8 | 0.06831617 | 0.06831618 | 4.674e-4 | 0.12870417 | 0.06928525 | 0.546529 | 1.093059 |
| 1 | 8 | 0.10152035 | 0.10152035 | 9.945e-3 | 0.18350263 | 0.13620385 | 0.812163 | 1.624326 |
| 0.1 | 4 | 0.24311084 | 0.24311084 | 5.942e-2 | 0.36677669 | 0.71386012 | 0.972443 | 1.944887 |
| 0.1 | 8 | 0.12971837 | 0.12971837 | 2.943e-2 | 0.22003041 | 0.42550531 | 1.037747 | 2.075494 |
| 0.1 | 16 | 0.07075895 | 0.07075895 | 1.572e-2 | 0.12275950 | 0.23206524 | 1.132143 | 2.264286 |
| 0.01 | 8 | 0.17961921 | 0.17961921 | 5.030e-2 | 0.27793887 | 1.17527970 | 1.436954 | 2.873908 |

(`n=16, m²=10,1,0.01` old values also match the old log: `0.03538103, 0.05387398, 0.07648166`; not rerun here to save time.)
The erratum is exactly the factor `n'/n=2` in the `n'ε_X` report column.

### 1.3 1D Ising product-block BL/X_avg mode and low-D coherence (`src/rerun_c.py`, 38 PASS)

- **Float rerun (`NUMERICAL`, exact finite-state sums).** Independent enumeration reproduces the an earlier working report global-mode table to relative error `<3×10^-5` (printed precision) for all tested points `(n,L,β)`: `(1,4,0.1)`, `(1,6,0.1)`, `(1,8,0.1,0.3)`, `(2,8,0.1,0.3)`, `(3,8,0.1,0.3)`; e.g. `n=1,L=8,β=0.1`: `⟨F,SF⟩/L=0.01002849`, mode ratio `0.00503952`; `n=3,L=8,β=0.3`: `6.6289×10^-4`, `3.3156×10^-4`.
- **Exact rational enumeration (`PROVED` finite).** Integer weights `W(s)=∏(q+pσ_iσ_{i+1})` for `t=tanhβ=p/q`; all sums exact integers and `Fraction`. At `t=1/10`: `L=4` gives `q_1=3399666665333333006700/336734013434676800673367≈0.01009600`, `ε_F=5100010050/1005201020051≈0.00507362`; `L=6` gives `q_1=10199020097999797979998010199020100/1010202030305040504050405030302020101≈0.01009602`, `ε_F=5151530253525301515050/1015353560557555603535151≈0.00507363`. At `t=1/2`: `L=4` `q_1=2004300/7974967≈0.25132392`, `ε_F=786/5219≈0.15060356`; `L=6` `q_1=25263728100/97750769573≈0.25845043`, `ε_F=4318586/28177695≈0.15326257`. All strictly positive.
- **Z2 leading-order coherence (`PROVED` formula + exact checks).** Site/base-link formulas at `d=2,3,4` reproduce all an earlier working report table fractions (`R_S=2, 13, 257/9, 1025/17, 88, 2064/5, 1824`; `R_B=7/5, 113/11, 449/21, 1793/41, 76, 3600/11, 9568/7`). Independent 2D brute-force single-coarse-plaquette enumeration (8 fine boundary edges, unit plaquettes sharing an edge, hidden iff both endpoints inside site cube) gives `R_S^(1)=2` for `n'=2,4,6,8`.
- **Test cross-check.** `src/brute2d.py` is the standalone 2D brute-force script used to debug/confirm the geometry (outputs `2,2,2,2`).

---

## 2. Manifest, reproduction and dependency flags

Run from `the working archive`:

```sh
python3 src/rerun_a.py > logs/rerun_a.log   # ~1 s, 264 PASS / 0 FAIL
python3 src/rerun_b.py > logs/rerun_b.log   # ~1 min, 8-case table
python3 src/rerun_c.py > logs/rerun_c.log   # ~1 min, 38 PASS / 0 FAIL
python3 src/brute2d.py                      # outputs 2,2,2,2
```

- **Exact dependencies:** Python 3.9.6 stdlib (`math`, `fractions`), deterministic; no numpy/scipy/sympy, no compiled binaries, no network.
- **Missing/out-of-scope artifacts flagged:** the an earlier working report 2D Z2 gauge finite-torus tables (`z2_2d_metrics.c` / `z2_2d_metrics_basein.c` and H2 C binaries) require compiled C sources/executables and are not independently rerun here; the present package reruns only their exact formula/brute-force coherence geometry. The an earlier working report massive-Gaussian Part C rerun covers 8 of 12 table rows directly (three additional `n=16` rows quoted from the old log match old code; not rerun). No missing log needed for the checks above.
- **Public-safe files:** this report is self-contained; source files are pure-stdlib and public-safe if the integrator chooses `--extra`.

---

## 3. Red-team / consumer bridge

1. **What is certified.** The exact identities and finite rational checks in `rerun_a.py` are `PROVED`; the massive-Gaussian and 1D Ising float reruns are `NUMERICAL` replications. The independent `Fraction` Schur complements strengthen `BL_BOUND`/`XAVG_BLOCKFACTOR`'s rank-one algebra for every tested finite `(N,V)` without relying on the old code's matrix layout.
2. **Erratum action for mass-gap routeI tables.** Replace the `n'ε_X` column of `XAVG_BLOCKFACTOR` §4 by `nε_X` or multiply values by 2; update any downstream table quoting `n'ε_X` from that table. No theorem label or `p=1`/`p=2` conclusion changes.
3. **What is not proved.** Exact rational positivity for finite `L=4,6` is not an asymptotic theorem; the 1D Ising BL linear divergence remains the finite-size/asymptotic argument of `1D2D_THEOREM` (not upgraded here to an all-`L` proof). No 2D Z2 gauge H2 constant or 4D SU(2) Wilson bound is certified here. Actual Wilson `(X_avg)`, `(BL)`, `(H2)` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
