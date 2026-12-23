# R7 toron near-threshold decision: full-G Ritz K=7-28, V_nz extension, beta>=0.21 exclusion

**Slot:** report (B3, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Scope:** reduced constant-link / toron quantum mechanics and the one-loop holonomy potential only. **Actual 4D SU(2) Wilson remains `OPEN`**; no claim about `(B°)`, `(B_tun)`, `E`, `FVC`, `(H1)`, `(H2)`, or `P` is made.
**Labels:** `PROVED` = exact algebra/rational certificate or reduced-model theorem; `PROVED-CONDITIONAL` = under stated reduction; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` (reduced model); `ERRATUM`; `OPEN`.

---

## 0. Verdict at a glance

1. **Main new result (reduced constant-mode model, `PROVED` exact rational Ritz certificates): the report Ritz subspace was far from optimal because it used only row-scalar trace polynomials `e1,e2,e3`. The physically allowed gauge-invariant space is all polynomials in the six entries of `G=VV^T`; the degree-1 sector already contains a five-dimensional row-tensor multiplet `G_ij - (e1/3)delta_ij` with Ritz eigenvalues `~5.01-5.20`, omitting which loses a factor 5 in the trace.** With the enlarged SO(3)-invariant basis at `beta=1, a=1`:
   - `K=7`: `B_7/delta >= 266.548`, allowance `log(B_7/delta) >= 5.5856` (optimised `a=529/500`: `B_7/delta >= 271.238`, allowance `>= 5.6030`), versus report's `52.89 delta` / `3.9682`.
   - `K=10`: `>= 295.226` / `>= 5.6877` (optimised `a=1063/1000`: `>= 301.799` / `>= 5.7098`).
   - `K=20`: `>= 372.546` / `>= 5.9204` (optimised `a=21/20`: `>= 375.569` / `>= 5.9284`).
   - `K=28` (all degree-2 `G`-monomials): `>= 429.977` / `>= 6.0637`.
   Every number is a certified lower bound: exact Fraction moments and matrices, exact rational inertia tests for upper bounds on `lambda_j`, and floored Decimal `exp(-t_j)` sums. The extension of the *row-scalar* report basis to weighted degree 4 (`K=11`, `{e1^4,e1^2 e2,e2^2,e1 e3}`) only reaches `B_11/delta = 64.525`, allowance `4.1670` (`NUMERICAL`, optimised `a=0.982`), confirming that the missing row-tensor channels - not degree - are the decisive gain.

2. **`V_nz` chart oscillation versus allowances is resolved (`NUMERICAL` for the profile, `PROVED` for the comparison).** On the Weyl chart `d in [0,1/2]^3`, `V_nz(d)=U_1l(d)-2*pi*|d|` has maximum `0` at `d=0` and minimum `-3.374903942` at `d=(1/2,1/2,1/2)`, so chart oscillation is `3.374903942 = pi*sqrt3 - 2.066494151`. This is below the old allowances `3.7281` (`K=4`) and `3.9682` (`K=7`) and far below the new full-`G` allowances `5.603` (`K=7`)-`6.064` (`K=28`). Moreover the chart function does extend canonically to an SO(3)-invariant bounded potential on the 9D constant-mode space: `t_i = dist(|v_i|, pi Z) in [0,pi/2]`, `\tilde V_nz(V)=U_hol(t)-2|t|`, with the *same* oscillation `3.374904`. Hence at `beta=1` the constant-mode Hamiltonian plus this canonical one-loop nonzero-momentum piece still fails `(B°)` with lower trace factor `exp(5.7098-3.3749)=10.3x delta` (`K=10`) to `12.8x delta` (`K=20`), and first-gap upper bound `lambda_1+3.3749 = 8.452` (`K=10`) / `8.386` (`K=20`) `< L=9.01085`. Any bounded SO(3)-invariant added potential with oscillation `<5.60` (`K=10`) or `<5.93` (`K=20`) is excluded. Other extensions with larger oscillation are not covered; the physical nonzero-mode Wilson potential remains `OPEN`.

3. **Does the constant-mode Hamiltonian already fail for all `beta >= 0.21`? Yes (`PROVED` at `beta=0.21` by exact certificate; `NUMERICAL` on the interval; `PROOF SKETCH WITH GAPS` for compact-chart cutoff).** At `beta=21/100`, `a=73/200`, exact certified `K=20`: `B_20/delta >= 10.0655`, allowance `>= 2.3091`, versus report's `K=4` value `1.106 delta`. The failure margin is nine-fold larger than the compactification margin at issue in report. The improved local-chart variational threshold is `beta_c^new ~ 0.1045` (`B_20/delta` crosses 1 between `beta=0.104` and `0.106`), well below report's `~0.203-0.21`. Thus the constant-mode lift window shrinks to `0 < beta <~ 0.1045` (local chart). Compactification/cutoff at `beta=0.21` is not re-proved rigorously here (same gap type as report, but with `~890%` margin instead of `~10%`); `beta >= 0.25` compact-domain status is inherited.

4. **Adjudications reconciled (`report / report / report` consistent).** (i) The doubled-chart harmonic `2*sqrt3*pi=10.882796` and crossings `0.462289/1.849156` are chart artifacts; on the period-`pi` Weyl cell the radius is `sqrt3*pi/2`, local harmonic oscillation `sqrt3*pi=5.441398`, crossings `0.053345` (all) / `0.213381` (zero-flux); the full one-loop `Omega_1l=2.066494151` and its crossings `0.031081/0.124322` are unchanged. (ii) report correctly upheld earlier working reports against report on this cell factor; the report variational certificate is independent of the global cell number and survives. (iii) report free-rotor roots `0.02472895/0.09891581` should read `0.0247291026/0.0989164105` (wrong `theta=c` vs `delta`); verified. (iv) Glueball ratio `3.8/0.55=6.9091` (not `2.09`): glue term `2.352` vs old `4.520`, corrected budget sum `4.4187` vs `6.5864`, all far below thresholds. (v) Sector thresholds `9.83723, 9.95682, 10.28896, 10.59850` for Hamming weights `0..3`, zero-flux cheapest.

5. **External survey integration (report).** No verified external result supplies an estimate for `E`, `(H1)`, `(H2)`, or `P`; Clay status remains unsolved; OpenAI October package (commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves existence only, no uniqueness/gap; Shoal issues #8/#11 closed verification/protocol items only; Alpoge-Sussman (no licence; cite only) is subsequential and one observable; purity-bootstrap/one-box papers (OpenAI Haldane, Grover arXiv:2611.07400, rStation #2/#4/#11, Francescato 3D SU(2), arhancanli WIP threshold 0.058) are method analogues only; Goldstein-Guevara 3D abelian Higgs (Apache-2.0) is not pure 4D YM. Nothing external changes the R7 reduced-model numbers or closes an actual-Wilson step.

6. **Actual 4D SU(2) Wilson remains `OPEN`.** All constant-mode, one-loop-extension and `beta` statements are reduced-model statements (`PROVED`/`NUMERICAL`/`COUNTEREXAMPLE` in the reduced model only). No breakthrough breakthrough or actual-Wilson counterexample.

---

## 1. Definitions and reduced-model theorem

The constant-mode scaling-limit Hamiltonian (report §1) is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad
V=(v_1,v_2,v_3)\in\mathbb R^9,\quad
G=VV^T,\quad
W(V)=\frac12\bigl[(\tr G)^2-\tr G^2\bigr].
\tag{1.1}
\]
Gauge invariance is simultaneous conjugation `V -> V O^T` (`O in SO(3)`); physical (gauge-invariant) wavefunctions are precisely functions of the six entries of `G` (or a subspace thereof). The report trial family `P(G)e^{-a\tr G}` is valid, but restricting `P` to `sigma`-polynomials `e1=tr G`, `e2=tr G^2`, `e3=tr G^3` omits the row-tensor functions; the simplest missing functions are the five independent entries of the traceless symmetric part of `G`. These are still gauge-invariant and square-integrable against `e^{-2a\tr G}`, so they must be included for the tightest trace bound.

For an ordered generalized Rayleigh-Ritz spectrum `lambda_0 <= ... <= lambda_{K-1}` on any `K`-dimensional subspace of physical wavefunctions, Courant-Fischer gives `E_j <= lambda_j` for `j<K`, and `\widehat H_cl >= 0` gives
\[
\theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-E_j}\ \ge\ B_K(\beta):=\sum_{j=1}^{K-1}e^{-\lambda_j}.
\tag{1.2}
\]
If `U` is any bounded SO(3)-invariant added potential with dimensionless oscillation `Omega = sup U - inf U`, min-max on the same subspace gives `E_j(\widehat H_cl+U)-E_0(\widehat H_cl+U) <= lambda_j + Omega`, hence
\[
\theta(\beta,U)\ \ge\ e^{-\Omega}B_K(\beta),
\qquad\text{array failure is forced whenever }\ \Omega<\log(B_K(\beta)/\delta).
\tag{1.3}
\]
Everything in (1.2)-(1.3) is exact model algebra (`PROVED` in the reduced constant-mode model; `PROOF SKETCH WITH GAPS` for Wilson transfer).

## 2. Certified Ritz bounds (`K=7, 10-20, 28`)

All exact moments use the Wick formula for `G_ij = sum_a V_ia V_ja` under i.i.d. Gaussian `V_ia ~ N(0,sigma^2)`, `sigma^2=1/(4a)`. For a monomial with edge-count vector `n=(n_00,n_11,n_22,n_01,n_02,n_12)` of total degree `m`, the raw integer moment is
\[
\mathbb E[\prod G_{ij}]/\sigma^{2m}
=\sum_{c_1+c_2+c_3=n}\frac{\prod_t n_t!}{\prod_{a,t}c_{a,t}!}\prod_a W(c_a),
\qquad
W(c)=\prod_{r=0}^2 (d_r(c)-1)!!\ \ (\text{0 if some }d_r\text{ odd}),
\tag{2.1}
\]
with `d_r=2c_rr + sum_{s != r} c_rs`. `checks.py` compares (2.1) with brute-force Wick enumeration for degree-2/3 monomials and reproduces the closed-form `K=2` radial bound and report's `K=4` eigenvalues `(3.2809,5.4550,7.3615,8.6887)` (`B_4/delta=41.60`). All S/H matrices are built in `Fraction` arithmetic; exact rational inertia of `H - tS` certifies `lambda_j <= t_j` whenever the count of eigenvalues below `t_j` is at least `j+1`, and floored 60-digit Decimal exponentials give the lower bounds in the tables.

### 2.1 Fixed `a=1`, `beta=1` (certified exact)

Basis: `{1} ∪ {G_00,G_11,G_22,G_01,G_02,G_12}` plus greedily ordered degree-2 monomials (`checks.py` order; first additions are `G_12^2,G_02^2,G_01^2,G_02 G_12,G_01 G_12,G_01 G_02,...`). The certified bounds printed by `checks.py` are:

| K | `B_K/delta` certified lower | allowance `log(B_K/delta)` lower | `lambda_1` (float) |
|---:|---:|---:|---:|
| 7 | 266.548 | 5.5856 | 5.12500 |
| 10 | 295.226 | 5.6877 | 5.09326 |
| 11 | 303.595 | 5.7157 | 5.09326 |
| 12 | 311.963 | 5.7429 | 5.09326 |
| 13 | 320.332 | 5.7694 | 5.09326 |
| 15 | 336.718 | 5.8192 | 5.01420 |
| 17 | 351.697 | 5.8628 | 5.01235 |
| 20 | 372.546 | 5.9204 | 5.01156 |
| 28 | 429.977 | 6.0637 | 5.01156 |

(Intermediate K=14,16,18,19 are printed in `checks.log`; all lie between their neighbours.)

### 2.2 Optimised shape parameter `a` (certified rational `a`)

| certificate | `a` | `beta` | `B_K/delta` certified lower | allowance lower | `lambda_1` |
|---|---:|---:|---:|---:|---:|
| K=7 | 529/500 = 1.058 | 1 | 271.238 | 5.6030 | 5.11356 |
| K=10 | 1063/1000 = 1.063 | 1 | 301.799 | 5.7098 | 5.07748 |
| K=20 | 21/20 = 1.05 | 1 | 375.569 | 5.9284 | 5.01134 |
| K=20 | 73/200 = 0.365 | 21/100 | 10.0655 | 2.3091 | 8.43139 |

### 2.3 Comparison with the report row-scalar family (`NUMERICAL`)

- report `K=4`, `a=1.2`, `beta=1`: `B_4/delta=41.60`, allowance `3.7281` (independently reproduced exactly).
- report `K=7`, `a=1.2`, `beta=1`: eigenvalues `(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)`, `B_7/delta=52.89`, allowance `3.9682` (re-run reproduced).
- Row-scalar optimised `K=7`: `a=1.1033`, `B/delta=53.420`, allowance `3.9782`.
- Row-scalar weighted degree-4 extension `K=11` (`{e1^4,e1^2 e2,e2^2,e1 e3}` added): `a=0.9820`, `B/delta=64.525`, allowance `4.1670`; eigenvalues `(3.2688,5.1175,6.6152,7.9219,8.8235,10.8255,11.5746,11.9611,14.7378,19.3743,23.1535)`.
- Full-`G` degree-one `K=7` already has `B/delta=266.5-271.2`, **5.0-5.1x** the report `K=7` trial trace and allowance `5.60`, because of the fivefold row-tensor multiplet at `lambda~5.01-5.13` plus the scalar `e1` state at `5.84` (at `a=1`). The `K=28` full degree-2 spectrum at `a=1` starts `(3.2785, 5.0116 x5, 5.3439, 6.875 x9, 7.179, 7.2738 x5, 8.7146 x5, 9.6985)`.

## 3. `V_nz` chart oscillation and its SO(3)-invariant extension

`U_1l(d) = pi^{-2} sum_{m != 0}(1-cos(2*pi*m.d))/|m|^4`, `d=alpha/pi`, evaluated independently by the Ewald formula of earlier working reports (`checks.py` §1): `Z_3(2)=16.532315959762`, table values reproduce to `<5e-9`, `Omega_1l=U_1l(1/2,1/2,1/2)=2.066494150942`. The chart remainder is `V_nz(d)=U_1l(d)-2*pi*|d|` on the Weyl chart `[0,1/2]^3`. Grid `N=12` (and `N=6` in `checks.py`) gives
\[
\max V_{nz}=0 \text{ at } d=0,\qquad
\min V_{nz}=-3.374903942 \text{ at } d=(1/2,1/2,1/2),\qquad
\operatorname{osc}_{\rm chart}V_{nz}=3.374903942.
\]
High-symmetry samples: `V_nz(1/4,0,0)=-0.375456`, `(1/2,0,0)=-1.536352`, `(1/2,1/2,0)=-2.549271`, `(1/2,1/2,1/4)=-2.731651`, `(1/2,1/2,1/2)=-3.374904`. `V_nz<=0` on all sampled chart points (`NUMERICAL`, not an analytic proof of `R<=0`).

**Extension question resolved.** The chart function alone is not a 9D SO(3)-invariant potential. Define `U_hol(a)=U_1l(a/pi)` for holonomy angles `a in [0,pi/2]^3`, and for `V in (R^3)^3` put
\[
t_i(V)=\min\bigl(|v_i|\bmod \pi,\ \pi-(|v_i|\bmod\pi)\bigr)\in[0,\pi/2],\qquad
\widetilde V_{nz}(V)=U_{\rm hol}(t_1,t_2,t_3)-2\sqrt{t_1^2+t_2^2+t_3^2}.
\tag{3.1}
\]
This is SO(3)-invariant (depends only on the individual vector norms `|v_i|`), bounded, and on every commuting triple `v_i=alpha_i e` with `alpha in [0,pi/2]^3` equals `V_nz(alpha/pi)`. Since `t` ranges exactly over `[0,pi/2]^3`, its oscillation equals the chart oscillation `3.374904` (given `V_nz<=0` on that box). The comparison is therefore not chart-dependent for this canonical extension:
- old allowances `3.7281` (K4), `3.9682` (K7, row-scalar) exceed `3.3749` by only `0.35/0.59`;
- new certified allowances `5.6030` (K7 full-`G`), `5.7098` (K10), `5.9284` (K20), `6.0637` (K28) exceed it by `2.23-2.69` log units (trace factors `9.3-14.7`);
- with `\widetilde V_nz` added at `beta=1`: `theta >= e^{-3.3749}B_K >= 10.3 delta` (K10), `12.8 delta` (K20), `14.7 delta` (K28); first gap `<=lambda_1+3.3749 = 8.452` (K10) / `8.386` (K20) `< L=9.01085`.
- **Caveat (`OPEN`):** a different extension with oscillation `>=5.60` (or a non-bounded/non-SO(3)-invariant effective term) is not excluded by (1.3); whether the actual nonzero-mode Wilson potential matches (3.1) or has larger invariant oscillation is not established.

## 4. `beta >= 0.21` decision and improved threshold

Exact certified `K=20` at `beta=21/100, a=73/200`: `B_20/delta >= 10.0655` (`log>=2.3091`), `lambda_1=8.43139`. Numerical optimized `K=20` table (`beta, a*, B_20/delta`): `0.104, 0.2258, 1.024`; `0.106, 0.2286, 1.097`; `0.11, 0.2344, 1.253`; `0.12, 0.2488, 1.701`; `0.21, 0.365, 10.07`; `0.3, 0.5, 26.29`; `0.5, 0.7, 90.97`; `1.0, 1.05, 375.6`; `2.0, 2.0, 1092.8`; `10.0, 3.5, 5923.6`. Hence:
- `(B°)` failure at `beta=0.21` is exact and has `~9x` margin (vs `1.106x` report K4); this addresses the remoteness of the compactification worry.
- The local-chart threshold is `beta_c^new in (0.104,0.106)`, lowering report's `~0.203`; the constant-mode lift window is `0<beta<~0.1045`.
- For the whole halfline `beta>=0.21`, `checks.py` verifies `B_20/delta>10` on the grid up to `beta=10`; large-`beta` behavior `B_K -> K-1` (report) plus grid monotonicity is `NUMERICAL`; a formal continuum monotonicity proof is not supplied. Compact-chart cutoff at `beta=0.21` remains `PROOF SKETCH WITH GAPS` (we did not re-prove a smooth compact-domain bound), though the `9x` exact trace margin makes it much easier than report's `1.1x`.

## 5. Reconciliation ledger (`report / report / report`)

| Item | Verdict | Evidence in `checks.log` / source |
|---|---|---|
| report harmonic `2*sqrt3*pi=10.882796`, crossings `0.462289/1.849156` | `ERRATUM` (chart factor 2); report & report F5 upheld, report rejected | `sqrt3*pi=5.441398`; crossings `0.053345/0.213381`; full one-loop `Omega_1l=2.066494151`, crossings `0.031081/0.124322`; all reproduced |
| report free-rotor roots `0.02472895/0.09891581` | `ERRATUM` (solved `theta=c` not `delta`) | correct `0.0247291026/0.0989164105`; typo root reproduced `0.0247289533` |
| earlier working reports glueball `m_g/Lambda=2.09` | `ERRATUM` (non-load-bearing) | `3.8/0.55=6.9091`; glue term `2.352` vs `4.520`; corrected sum `4.4187` vs `6.5864`; all `<<Omega_crit` |
| Sector thresholds at `beta=1` | `PROVED` finite-N algebra / `NUMERICAL` | `9.83723, 9.95682, 10.28896, 10.59850`; zero-flux cheapest |
| report/321 `Omega_crit=12.091537`, `Omega_crit^0=9.837231`; window `9.84-12.09` | `NUMERICAL` verified | exact theta values; `12.12` is at `beta=1.018728` |
| report R7 / report F5 `V_nz` chart osc `3.374904` vs `3.7281/3.9682` | resolved; new allowances `5.60-6.06` | §3; canonical SO(3) extension (3.1) |
| report variational obstruction at `beta>=0.21`/`beta=1` | `PROVED` in reduced model, unaffected by chart erratum | exact `K=4` replication: `41.60 delta`, allowance `3.728`; `K=7` `52.89 delta`, `lambda_1=5.2525`; `K=2` threshold `0.263904` |
| report "optimised threshold ~0.203, lift window `0<beta<=0.21`" | updated | full-`G` `K=20` local threshold `~0.1045`; exact `beta=0.21` margin `10.07x` |

## 6. External survey integration (report, verified snapshot 2026-12-23)

No external item is used as a mathematical input to any R7 statement. Relevant verified context (`report/REPORT.md` and `external_research/HANDOFF.md`):
- **Official:** Clay Yang-Mills page still **Unsolved**; KITP 3rd/4th statements validate formal statement fidelity, not uniqueness or mass gap.
- **OpenAI October package** (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0): Wightman QFT from Wilson lattice, existence only; explicitly no unique infinite-volume limit and no mass gap. **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2 rerun protocol) and #11 (V-5 Alpoge-Sussman build) closed verification/protocol items; no gap input.
- **Alpoge-Sussman** (`ethanwsussman/Yang--Mills-LLM-experiment`): SU(2), subsequential, one observable; no licence file - cite only, do not copy.
- **One-box / purity-bootstrap analogues:** OpenAI Haldane gap (Sept 24, 2026), Grover arXiv:2611.07400, rStation preprints #2/#4/#11/#20 (AI-generated, unrefereed, no explicit licence; cite only), Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D not 4D), arhancanli/yang-mills-mass-gap WIP conditional threshold `0.058` (no licence; cite only), da Silva Jr Zenodo 25508176 (MIT), Maloney Zenodo 24628312 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), Agience/entroptics-mass-gap (Apache-2.0/CC-BY-4.0). These are `CLAIMED`/method templates, not 4D Wilson inputs.
- **Adjacent rigorous results:** Goldstein-Guevara 3D abelian Higgs / scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) has a Lean-checked 3D mass gap but is not pure 4D YM; Aronow-Lopatto 3D SU(2) continuum (Hexagon `2610.00512v1`); Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Meurice arXiv:2612.06189, Yi Yu Zenodo 25530047 (no licence; cite only).
- **Bottom line from report:** `E`, `(H1)`, `(H2)`, `P` remain `OPEN`; every conditional reduction (Smith, One Cube v7, v4 six-author, da Silva, arhancanli, Agience) has an open input; full-claim repos/flood are not verification. None changes R7.

## 7. Files, reproduction, and labels

All files in `[redacted]/yang-mills/[internal archive]`:
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib deterministic checks (`PASS/FAIL` summary in `checks.log`): constants/thresholds/adjudications; Ewald `U_1l` and `V_nz` grid/extension; exact moment-engine verification; certified `K=7,10-20,28` and optimised rational `a` certificates; `beta` table/threshold; reconciliation assertions.
- `exact_ritz.py` - exact Fraction polynomial algebra, exact integer Wick moments (1), exact rational symmetric inertia, exact S/H construction.
- `explore_ritz.py` - float polynomial/moment engine and Jacobi generalized eigensolver used for scanning/optimisation (also `certify_seq.py`, `certify_opt.py`, `opt_a.py`, `beta_quick.py`, `explore_*.py`, `vnz.py`, `vnz2.py`).
- `checks.log` - captured `python3 checks.py`.

Run:
```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log
```

**Label summary.** `PROVED` (reduced constant-mode model/local chart): exact moment identity (2.1); min-max bounds (1.2)-(1.3); exact rational certified Ritz bounds at `beta=1` (`K=7,10-20,28`; optimised `a`) and `beta=21/100` `K=20`; free-rotor/theta constants in §5; exact finite-N flux/twist dictionary quoted. `NUMERICAL`: Ewald tables and `V_nz` chart grid/minimum; scalar `K=7/K=11` optimised values; `beta` scan and threshold `~0.1045`; monotonicity over `[0.21,10]`; `V_nz<=0` sampled. `PROOF SKETCH WITH GAPS`: compact-chart cutoff at `beta=0.21`; continuum monotonicity for all `beta>=0.21`; transfer of (1.1)-(1.3) to actual principal Wilson. `ERRATUM`: report cell factor `2*sqrt3*pi`, root typo; earlier working reports glueball ratio propagation; earlier working reports understated optimal Ritz allowance and threshold. `OPEN`: actual 4D SU(2) Wilson `V_eff^(s)`, `(B°)`, `(B_tun)`, `E`, `(H1)`, `(H2)`, `P`; non-canonical extensions of `V_nz` with oscillation `>=5.60`; whether physical nonzero-mode potential equals (3.1).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
