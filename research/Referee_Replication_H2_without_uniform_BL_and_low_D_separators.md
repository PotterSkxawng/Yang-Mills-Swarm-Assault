# report - R2 Referee/Replication: Opening 23 (H2 without uniform BL and low-D separators)

**Slot:** report (`R2 Referee/Replication`, Opening 23) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, with `QUOTE`/`ERRATUM` for replica notes. No actual-4D-SU(2)-Wilson theorem or top-tier/a breakthrough claim is made; all actual-Wilson targets remain `OPEN`.

---

## 0. Verdict card (at a glance)

| # | Claim under review / replicated result | Label | Independent evidence here |
|---:|---|---|---|
| 1 | Actual 4D SU(2) Wilson `(BL)` (`||S||≤C_∂n'^3`), `p=1` `(X_avg)`, and `(H2)` at any `β_W>0` (weak coupling/tuning) | **OPEN** | Nothing here proves or refutes them. Strong-coupling H2 windows (`β_W<0.029683` v7-only, `<0.045019` refined) are quoted, far from crossover; no a candidate result. |
| 2 | Universal Loewner chain `0≤D_x≤I−P_T`, `S≤A≤|X'|I`; hence `p=1` `(X_avg)` (`S≤(B/n')A`) implies `(BL)` with `C_∂≤B(bL/n')^d`, minimal torus `L=n'+4` gives `C_∂≤B(2+8/n')^4≤256B` (`→16B`); general aspect `C_∂≤B(2L/n')^4` | **PROVED** | Independent exact `Fraction` arithmetic `src/checks_ising1d.py` §[6]; max `256` at `n'=4`, limit `16`; `n'=2` sub-legal `1296`; exact table reproduced. |
| 3 | Sharpness of `|X'|` factor: 1D Ising full-support mode has `‖A‖/|X'|≥(2−t^{2n}−t^{2n+2})/2→1` as `t→0` | **PROVED** asymptotic / exact lower bound | `t=1/10,n=1`: `19899/20000=0.99495`; `t=1/2`: `27/32=0.84375`; re-derived independently in `checks_ising1d.py` §[6]. |
| 4 | Exact 1D Ising block-product coarse law `μ^c(c)=2^{-L}∏_y(1+tc_y)(1+t^L F(c))/(1+t^{2L})`, exact finite-`L` closed forms for `⟨F,SF⟩`, `⟨F,AF⟩`, and limit `q_n(t)>0` with `‖S‖≥(q_n/2)L` for all `L≥L_0(t,n)` (uniform-in-`L` `(BL)` fails for every `β>0,n≥1`) | **PROVED** | Independent `Fraction` enumeration matches closed formulas exactly for `M=8,10` (`n=1,2`, `t=1/10,1/3`) and `M=12` (`n=1,t=1/10`); symbolic polynomial identity `N_n(t)=SOS(t)>0` exact for `n=1..8`; 266 exact finite-`L` grid checks, 0 violations (`logs/checks_ising1d.log`). |
| 5 | Same 1D Ising model: `ε_X(L)≤1` for all `L`; on `F`, `⟨F,SF⟩/⟨F,AF⟩→q_n(t)/(2−t^{2n}−t^{2n+2})∈(0,∞)` independent of `L`; finite-`L` sharp `ε_X` is `L`-independent in tests | **PROVED bounds / NUMERICAL sharp values** | Independent dense `L=4` (`dim16`) `||S||,ε_X` match report to all digits (`0.040115312/0.005047352` at `β=0.1,n=1`, etc.); `L=6` values are report/171 numeric; exact formula proves mode ratio. |
| 6 | Claimed 1D boundary-rank bound `rank(P'_xU(I−P_T))≤q²=4` (`1D2D_THEOREM` Thm 2(5)/Thm 3) | **COUNTEREXAMPLE** (to prior theorem) | Independent exact rational rank `rank_Q(D_x)=8>4` at `L=4,n=1,x=0,t=1/10,1/3`; `4` for `x=1`; exact `L=4,n=2`: `4,2`; modular ranks two primes `L=6,n=1`: `32,16`. Matches `2^{L−|T|}`; `g_x=(I−P_T)F` is not `σ(c_T)`-measurable. Full-exterior frame valid; finite boundary-rank H2 route dead. |
| 7 | 2D Z2 gauge tube (`L_x×2`, base-link cube, `n'=2`, `m=tanhβ=1/2`): exact rational `||S||=32L_x/273` and `ε_X=16/273` for `L_x=4,6`; linear `||S||` vs `L_x` while `ε_X` is `L_x`-independent; `L_x=8` matches numerically and has exact rational eigenvector lower bound | **PROVED** exact rational certificate (`L_x=4,6`) / exact lower bound + `NUMERICAL` upper (`L_x=8`) | New independent exact rational certificate: `src/z2_exact.py`, `src/z2_certificate.py`: exact Fraction value matrices, rational eigenvectors, exact PSD Loewner matrices prove both equalities for `L_x=4,6`; `src/z2_pattern_verify.py` verifies rational eigenvector pattern exactly at `L_x=4,6,8`; `z2_numeric.log` matches report/171 to printed precision (`||S||=0.468864,0.703297,0.937729`; `ε_X=0.058608058608`). Toy/sub-legal, not Wilson. |
| 8 | report all-`β,n=1` block-flip lower bound `c(β)` (`⟨F,SF⟩≥Lc(β)`) | **QUOTE / NUMERICAL consistency** | Not re-proved here; grid check `c(β)/q_1(tanhβ)≤1` over `β=0.01..5` (max `0.9996` near `β→0`), consistent with exact `q_n` asymptotics. |
| 9 | External comparators: Yi Yu Zenodo 25530047 (4D SU(3) plaquette bounds at `β=6`, no licence, cite only); rStation AI preprints (strong-coupling LSI/purity/dobrushin claims, no licence, cite only) | **OPEN / NO-BEARING for Opening 23** | Metadata from `the working archive` only; no external arithmetic re-fetched/verified here. They supply no `H2/BL/X_avg` input and no continuum/gap; our exact rational certificate format is independent. |

**Referee verdict:** On Opening 23 the algebraic reduction, the 1D Ising all-`L` separator, the exact boundary-rank refutation, and the 2D Z2 tube separation are sound after independent replication (with two new exact rational certificates: `L_x=4,6` Z2 tube norms, and full exact finite-`L` Ising formula/rank checks). The "no bypass" on minimal/constant-aspect tori is real, and BL failure is strictly weaker than H2 failure in local 1D Gibbs models. **Actual 4D SU(2) Wilson `(BL)` and `p=1` `(X_avg)` remain OPEN; no Wilson proof or no-go is obtained. Do not export any claim of a 4D Wilson theorem or a candidate result.**

---

## 1. Exact operator frame (pinned; `PROVED`)

Let `μ'` be a fine probability law, `c` the block map (`U F=F∘c`), `P'_x` the conditional expectation given the full fine exterior of cube `V'_x`, `P_T=P^{μ^c}_{T(x)}`, `M_x=U^*P'_xU`,
\[
D_x:=M_x-P_T=(I-P_T)M_x(I-P_T)\succeq0,\quad S:=\sum_xD_x,\quad A:=\sum_x(I-P_T).
\]
Then `0≤D_x≤I−P_T`, `0≤S≤A≤|X'|I` (`|X'|=(bL)^d`), `⟨F,D_xF⟩=‖P'_x(g_x∘c)‖²`, `g_x=(I-P_T)F`, `(X_avg)(ε_X)⇔S≤ε_XA`, and `(BL)+(BP_f)(ϖ)⇒(X_avg)` with `ε_X≤C_∂/(ϖ n')`. All are exact finite-torus algebra (`QUOTE`/`PROVED` earlier working reports/report; used here). `(H2)` is exactly the Schur inequality `C_A^{-1}Π_V+C_B^{-1}T_c≤L'` (`H2_RP_SPECTRAL` Thm 1-2; not re-proved here).

**No-bypass (`PROVED`).** If `S≤(B/n')A`, then `‖S‖≤(B/n')|X'|=B(bL/n')^d n'^{d-1}`, i.e. `C_∂≤B(bL/n')^d`. On the minimal legal torus `d=4,b=2,L=n'+4`, `(bL/n')^4=(2+8/n')^4≤256` for even `n'≥4` (max `256` at `n'=4`, decreasing to `16`). Independent exact Fractions reproduced the whole table in `logs/checks_ising1d.log` §[6]. On growing aspect `L/n'→∞` at fixed `n'`, the bound grows as `L^4`; an `L`-uniform `p=1 (X_avg)` therefore cannot imply an `L`-uniform `(BL)` in general. The loss is asymptotically sharp already on the 1D Ising global mode (`|A|/|X'|≥(2−t^{2n}−t^{2n+2})/2→1` as `t→0`).

---

## 2. Independent replication A - 1D Ising all-`L` separator

### 2.1 Exact coarse law and exact finite-`L` formulas (`PROVED`)

For periodic `1D` Ising (`M=2L` spins, weight `∏(1+tσ_iσ_{i+1})`, `t=tanhβ∈(0,1)`), blocks `c_y=σ_{2y}σ_{2y+1}`, `F(c)=∏_y c_y` (`|F|=1`, `‖F‖_{L²(μ^c)}=1`):
\[
\mu^c(c)=\frac{\prod_y(1+tc_y)(1+t^L F(c))}{2^L(1+t^{2L})}.
\]
With `n'=2n`, `d=2n+1`, the exact finite-`L` `<F,SF>` and `<F,AF>` equal `L(2T_{1,L}−T_{2,L}(n)−T_{2,L}(n+1))` and `L[(1−T_{2,L}(n))+(1−T_{2,L}(n+1))]`, with `T_{1,L},T_{2,L}` exactly as in report eq. (4.2)-(4.4) (independently re-derived from the transfer matrix and parity tilt). Our independent `Fraction` brute-force fine enumeration reproduced both formulas **exactly** (difference `0`) for `M=8,10` (`n=1,2`, `t=1/10,1/3`) and `M=12` (`n=1,t=1/10`); `logs/checks_ising1d.log` §[1]-[2]. The coarse-law formula itself is exact on `M=8,10,12` (`t=1/10,1/3`). The formula matches for odd `L` too (tested scratch `L=5` exact).

The thermodynamic limit is
\[
q_n(t)=\lim_{L\to\infty}\frac{\langle F,SF\rangle}{L}
=\frac{t^{2n}\big[(1+t^2)(1+t^{4n+2})-4t^{2n+2}\big]}{1-t^{4n+2}},\qquad
\frac{\langle F,AF\rangle}{L}\to 2-t^{2n}-t^{2n+2}.
\]
**Independent positivity proof:** with `N_n(t):=(1+t^2)(1+t^{4n+2})−4t^{2n+2}`, the polynomial identity
\[
N_n(t)=2t(1-t^{2n+1})^2+2t^{2n+1}(1-t)^2+(1-t)^2(1-t^{2n+1})^2
\]
was verified symbolically (coefficient arrays) for `n=1..8`, and exact rational `q_n(t)>0` on an `8×7` grid (`logs/checks_ising1d.log` §[3]). Hence `q_n(t)>0` for every `t∈(0,1)`.

### 2.2 Finite-`L` error and all-`L` divergence (`PROVED` asymptotic + exact checks)

report's bound `|T_{2,L}(k)−t^{2k}|≤3t^{2L}/(1−t^2)` and `<F,SF>/L≥q_n(t)−6t^{2L}/(1−t^2)` were tested on 266 exact rational `(t,n,L)` triples (`t∈{1/10,1/4,1/3,1/2,2/3,3/4,9/10}`, `n=1..4`, `n<L≤12`): **0 violations**, all `q_L>0`. The max observed `|T_2−t^{2k}|/t^{2L}` is `3.000000` (so the constant `3` is asymptotically tight as `t→0`, not loose); the max `|q_L−q_n|/t^{2L}` is `2.002187`, well under `6/(1−t^2)` in all tested cells. Explicit `L_0(t,n)` from the sufficient condition `6t^{2L}/(1−t^2)≤q_n(t)/2`: `L_0=2` (`t=1/10,n=1`), `3` (`t=3/10,n=1`, `t=1/2,n=1`), `27` (`t=9/10,n=1`). Thus for every `β>0` and `n≥1` there is finite `L_0` with `‖S‖≥⟨F,SF⟩≥(q_n/2)L→∞`, proving uniform-in-`L` `(BL)` failure (**`PROVED`**, `logs/checks_ising1d.log` §[4]).

### 2.3 Normalized `(X_avg)` and finite-scale H2 (`PROVED bounds / NUMERICAL values`)

Because `S≤A`, `ε_X(L)≤1` for every `L` (`PROVED`). On the unit mode `F`,
\[
\frac{\langle F,SF\rangle}{\langle F,AF\rangle}\to\frac{q_n(t)}{2-t^{2n}-t^{2n+2}}>0
\]
is an `L`-independent positive limit (`PROVED`), so `ε_X` is bounded between an `L`-independent positive lower bound and `1`: `(X_avg)` holds uniformly while `(BL)` diverges. Independent dense `L=4` (`dim 16`) computation matches report/171 to all printed digits (`β=0.1,n=1: 0.040115312/0.005047352`; `β=0.3,n=1: 0.359956479/0.047387367`; `n=2` rows also match; `logs/ising1d_denseL4.log`). The `L=6` dense values and exact `M=8` full-`L²` H2 constants (`C_A^min=1.122956174, C_B^sep=1.005699384` at `β=0.1`; `1.580029232, 1.050983831` at `β=0.3`) are quoted from report/171 and consistent with our exact formulas; they were not re-eigen-solved here. **Still `OPEN`:** an analytic all-`β` proof that the full `ε_X(L)` is bounded by `B/n'` (`p=1`) uniformly in `L`, and that `C_A^min,C_B^sep` are uniformly bounded in `L` for all `β>0`; only the mode ratio and finite `L≤8` numerics are known. The 1D Ising separator proves `(BL)` failure does **not** imply `(H2)`/`(X_avg)` failure in a local finite-range Gibbs model.

---

## 3. Independent replication B - boundary-rank counterexample (`COUNTEREXAMPLE`, exact)

report `1D2D_THEOREM` Thm 2(5)/Thm 3 asserted `P'_x((I−P_T)F∘c)` depends only on the two boundary fine spins, so `rank(D_x)≤q²=4` in 1D. This is false because `g_x=(I−P_T)F` is not `σ(c_{T(x)})`-measurable (for `F=c_0c_1,T={0}`, `g_x=c_1(c_0−E[c_0|c_1])`). Our independent exact `Fraction` dense construction of `D_x=M_x−P_T` (with explicit full fine-state conditional expectations and coarse conditional expectations) gives:
- `L=4,n=1,t=1/10` and `1/3`: `rank_Q(D_x)=8` (`x=0`, `|T|=1`) and `4` (`x=1`, `|T|=2`);
- `L=4,n=2,t=1/10`: `rank_Q=4` (`x=0`, `|T|=2`) and `2` (`x=1`, `|T|=3`);
- `L=6,n=1,t=1/10`: exact lower bounds via two primes `p=1000000007,1000000009`: `rank≥32` (`x=0`) and `16` (`x=1`) since `rank_{F_p}≤rank_Q` when denominators are invertible;
- all match `2^{L−|T|}` and refute `≤4` at `L=4,n=1,x=0` by exact rational certificate (`logs/checks_ising1d.log` §[5]).

**Label qualification/erratum subtlety:** the exact values `2^{L−|T|}` are `PROVED` for the tested finite cases (`L=4` all parities; `L=6` modular lower bounds equal to the formula). A general-`L` proof of `rank_Q(D_x)=2^{L−|T|}` for all `L,n,x` is **not** supplied here and should be labelled `OPEN`/conjecture if used asymptotically; the counterexample `8>4` is exact and sufficient. The valid exact frame is over the full fine exterior (`D_x=A_xA_x^*`, `A_xh=(I−P_T)E[h|c]`, dimension `2^{M−n'}`), not finite boundary states; no `L`-independent boundary-rank H2 bound follows.

---

## 4. Independent replication C - 2D Z2 tube exact rational certificate (new)

Model: 2D Z2 lattice gauge on `L_x×2` torus, standard plaquette weight `∏_p(1+mU_p)`, `m=tanhβ`, straight-path `b=2` block map to `(L_x/2)×1`, cube side `n'=2`, **base-link cube convention** (earlier working reports convention; do not mix with site-cube values). Sub-legal/fixed-`n'` toy; not Wilson.

We implemented the gauge-orbit model from scratch (`src/z2_exact.py`): GF(2) spanning-tree gauge fixing, cycle-space exterior keys for `P'_x` and `P_T`, value-coordinate matrices `S_v,A_v`, and orthonormal operator `O=D^{1/2}S_vD^{-1/2}`. At `m=1/2` all weights and `S_v,A_v` entries are rational (integer weights `∏_p(2+U_p)`); exact Fraction matrices are stored in `tables/z2_exact_L4.json`, `tables/z2_exact_L6.json`.

**Exact rational certificate (`PROVED` for `L_x=4,6`):**
- `L_x=4` (`nc=8`), `L_x=6` (`nc=16`): exact rational eigenvectors satisfy `S_v v=(32L_x/273)v` and `S_v w=(16/273)A_v w`; exact rational PSD tests on `λD−DS_v` and `εDA_v−DS_v` (`D=diag(p_c)`) pass with zero symmetry error (`src/z2_certificate.py`, `logs/z2_certificate.log`). Therefore
\[
\|S\|=\frac{32L_x}{273}\quad(L_x=4,6),\qquad \varepsilon_X=\frac{16}{273}\quad(L_x=4,6)
\]
exactly over `Q`.
- Rational eigenvector pattern (`src/z2_pattern_verify.py`, exact Fraction action checks for `L_x=4,6,8`, `res=0`): with `L_c=L_x/2`, vertical holonomy bits `z∈{0,1}^{L_c}` (bit 0 horizontal ignored), the top `S`-vector is `v_z=(-1)^{k(z)}r^{runs_1(z)}`, `r=289/225`, and the generalized vector is `w_c=1` iff `z=0` (two horizontal states), else `0`. For `L_x=8`, this proves exact lower bounds `||S||≥256/273` and `ε_X≥16/273`; the independent float spectrum (`logs/z2_numeric.log`) gives `||S||=0.93772893772898`, `ε_X=0.05860805860819`, agreeing to `~1e-13`. An exact PSD upper certificate for `L_x=8` was not constructed (only numeric upper + exact lower); general even-`L_x` pattern is a **conjecture**.
- Numeric replication of report/171 table (`logs/z2_numeric.log`): `L_x=4,6,8` at `m=1/2` gives `||S||=0.468864468864, 0.703296703297, 0.937728937729` (`=32L_x/273`), `ε_X=0.058608058608` (`=16/273`), `rank A=7,15,31`; exact linear growth in `L_x` while `ε_X` is `L_x`-independent. At other rational `m` (`src/z2_general_m.py`, Lx=4 exact matrices) numeric `ε_X≈(1/2)||S||/L_x` at all tested `m`, but only `m=1/2` was certified exactly.
**Conclusion for Opening 23:** the 2D Z2 tube is a gauge toy where `||S||` grows linearly in `L_x` (`C_∂` unbounded) while `ε_X` stays bounded and `p=1`-pattern-like; this separates `(BL)` from `(X_avg)` in a gauge model (sub-legal fixed-`n'`, not 4D). Exact values `32L_x/273,16/273` are new rigorous finite certificates matching previous float data.

---

## 5. Errata / reconciliation notes for the integrator

1. **report §0/§2 row for report is itself erroneous on current files (`ERRATUM` to report).** report states report "repeats false 1D boundary-rank≤q² claim" / "cites PROVED 1D boundary-rank theorem". Current `the working archive` explicitly marks that claim `COUNTEREXAMPLE / retracted` in §0 item 3, §3 table, §5 item 2b and says report Thm 2(5)/Thm 3 is FALSE. It does not repeat the claim. Please do not apply that report item to report (report/213 parentheticals were not audited here).
2. **report §6 stale-log complaint against report is obsolete (`ERRATUM`/resolved).** Current `the working archive` lines 10-13 contain corrected H2 values `C_B^sep=1.000000/1.005699384/1.050983831` (not `2.4167`); it matches report's table and report's independent values. No stale-log caveat is needed for the current snapshot.
3. **Rank formula label qualification.** report/167 state `rank(D_x)=2^{L−|T|}` as exact; our exact checks confirm `L=4` all parities and `L=6` modular `32/16`, but a general-`L` proof is not in the reports. Public export should label finite checks `PROVED` and the all-`L` formula `OPEN`/conjecture, while the `rank_Q=8>4` counterexample is exact.
4. **Convention warning (not error):** report/169 report `L0(β=1)` values using `t=tanh(1)≈0.7616`; our exact rational table uses `t=1/10,3/10,1/2,9/10` (different `β`). Do not compare `L0` numbers across `t` vs `β` conventions without conversion.
5. **Cube convention warning:** all 2D Z2 tube numbers here (and report/171) use base-link cubes; site-cube values differ and can change sign of `S(1,1)` at `n=1` (`LOWDIM_SCALING`, report errata). Carry the convention with any public table.
6. **report `c(β)` bound** was not re-proved here; our consistency scan `c(β)/q_1(tanhβ)≤1` over `β∈[0.01,5]` supports it, but keep report's own `PROVED`/proof-sketch label and do not upgrade on the basis of this referee note alone.
7. **External comparators:** Yi Yu Zenodo 25530047 (4D SU(3) plaquette bounds at `β=6`, exact rational certificates, no licence, cite only) and rStation AI preprints (no explicit licence, cite URLs only) are not inputs to `(BL)/(X_avg)/(H2)`; their arithmetic was not independently verified here (metadata only from report). Our rational-certificate workflow is independent and carries no external code/data.

---

## 6. Explicit OPEN items

- Actual 4D SU(2) Wilson `(BL)` (`||S||≤C_∂n'^3`), direct `p=1` `(X_avg)` (`S≤(B/n')A`), and actual `(H2)` at `β_W>0`: all **OPEN**; no proof or no-go here. The wall is unchanged.
- Uniform-in-`L` analytic upper `p=1` `(X_avg)` and uniform-in-`L` H2 constants `C_A^min,C_B^sep` for interacting 1D Ising all `β>0`: **OPEN** (only mode ratio and finite-`L≤8` numerics).
- General-`L` proof of `rank(D_x)=2^{L−|T|}`; general even-`L_x` analytic proof of `||S||=32L_x/273, ε_X=16/273` for the Z2 tube at `m=1/2` (verified exactly `L_x=4,6`, `L_x=8` lower bound + numeric upper); exact PSD upper for `L_x=8+`: **OPEN**/conjecture.
- Asymptotic 2D/4D interacting gauge H2 constants and uniform fine-specific path/fibre bounds beyond boundary rank: **OPEN**.
- Yi Yu/rStation external arithmetic independent audit: **OPEN** (not fetched/verified here; cite-only/no-bearing).

---

## 7. Files and reproducibility

| File | Contents / run |
|---|---|
| `REPORT.md` | This verdict card and replication report. |
| `src/checks_ising1d.py` → `logs/checks_ising1d.log`, `tables/checks_summary.json` | Exact coarse law (`M=8,10,12`), exact brute vs formula (`9` cases), symbolic SOS identity `n=1..8`, 266 finite-`L` bound grid (0 violations), exact `L=4` Q ranks and `L=6` mod-p ranks `32/16`, no-bypass Fractions (`256`, `16`, `19899/20000`). Run ~21s. |
| `src/ising1d_denseL4.py` → `logs/ising1d_denseL4.log` | Independent dense `L=4` 1D Ising `||S||,ε_X` at `β=0.1,0.3`, `n=1,2`; matches report. |
| `src/z2_exact.py exact` / `numeric` → `logs/z2_exact.log`, `logs/z2_numeric.log`, `tables/z2_exact_L4.json`, `tables/z2_exact_L6.json` | Independent Z2 tube exact Fraction value matrices (`Lx=4,6`, m=1/2) and numeric `Lx=4,6,8` spectra (`32`-dim Jacobi). |
| `src/z2_certificate.py` → `logs/z2_certificate.log` | Exact rational eigenvector + LDL PSD certificates: `||S||=32Lx/273`, `ε_X=16/273` for `Lx=4,6`. |
| `src/z2_pattern_verify.py 4|6|8` → `logs/z2_pattern.log` | Exact Fraction action of pattern eigenvectors `v_z=(-1)^k r^{runs}`, `r=289/225`, and `w`; residual `0` for `Lx=4,6,8` (`Lx=8` takes ~35s). |
| `src/z2_general_m.py` | Exploratory exact Z2 tube matrices at rational `m` (`Lx=4`), numeric spectra; not a certificate. |
| `src/scratch_*.py`, `src/debug*.py` | Exploratory scratch scripts retained for transparency; not cited as certificates. |

**Commands (from this directory):**
```
python3 src/checks_ising1d.py > logs/checks_ising1d_run.log
python3 src/ising1d_denseL4.py > logs/ising1d_denseL4.log
python3 src/z2_exact.py exact > logs/z2_exact.log
python3 src/z2_certificate.py > logs/z2_certificate.log
python3 src/z2_exact.py numeric > logs/z2_numeric.log
python3 src/z2_pattern_verify.py 4 > logs/z2_pattern.log  # then 6, 8
```

**Public submission:** prepared via `the release process/submit_public.py --wave report --slot report` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` reviews/applies; `the public repository` untouched by this slot).

**Credit:** report external survey for Yi Yu Zenodo 25530047, rStation, Piazza-Shen/Shen/others metadata (no external files copied; cite-only where no licence); report/167/169/171/172/291/294/320 for prior derivations and replication context; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Shoal issues #8/#11, KITP statements (context only; no input to this report's math). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
