# report - R2 Referee/Replication: Opening 26 (Gauge compression / physical torons and testbeds)

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23
`the working archive`, `the working archive`, the report Opening-23 platoon `the working archive`, `research/H2_REP.md`, `research/PURE_GAUGE_MODES.md`, `research/MAP_CONVENTIONS.md`, the report Opening-26 reports `the working archive` (all delivered at final audit), and raw external abstracts in `the working archive` (`abs_2612.00849.html`, `hexagon_2612_00919v3.html`, `hexagon_2612_03348v2.html`).
**Independent checks:** `checks.py` → `checks.log` (**158 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic); `replicate_w37.py` → `replicate_w37.log` (**23 PASS / 0 FAIL**, independent replication of the new report positive-β / exact-norm claims). No sibling code was imported; no shared files or `the public repository` were edited.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`TOY` are ancillary. Every finite/testbed/Gaussian result is separated from actual 4D SU(2) Wilson.

---

## 0. Verdict at a glance

1. **No actual 4D SU(2) Wilson closure or refutation.** Actual 4D SU(2) Wilson `(H2)` on `A'` at `β_W>0`, relative `(X_avg)_gi`/`(BL_gi)`, all-tori `(H1)`, nonperturbative toron/`(B°)` control, `E`/FVC, and the mass gap remain **`OPEN`**. No breakthrough claim is made. External results (Francescato 3D SU(2); Misumi `R²×T²` flux sector; Goldstein-Guevara 3D abelian Higgs; rStation/arhancanli/Yi Yu etc.) are comparators/`CLAIMED`, never 4D input.

2. **Exact gauge-invariant compression survives independent audit (`PROVED`).** For any gauge-invariant fine law and equivariant straight-path block map, the gauge average commutes with `P'_x`, `Q=UU^*`, `L'`, `T_c`, `P_T`, `M_x`, `D_x`, `S`, `A`; `A'=U A^c ⊕ H_⊥` is orthogonal, pure-gauge modes are absent, and v7 Def. 99 H2 on `A'` is exactly the compressed operator inequality. No gain in physical constants.

3. **Full-space H2 equivalence is false (`COUNTEREXAMPLE`), sharpened and independently replicated.** At product Haar `β_W=0` on 4D actual Wilson: each fine link lies in `n'^4` cubes, a plaquette L-shape touches `n'^4+2n'^3`, and `L'` is diagonal with eigenvalue `|∪ An(e)|/n'^4 ≥ 1` (single link attains `1`). The full-space frontier is `(C_A^min,C_B^min)=(1,1)`; the gauge-invariant frontier is `(n'/(n'+2),1) < (1,1)` for every `n'≥2`; sharp full-space inflation factor is `(n'+2)/n'`. Independent exact replication of report's 2D Z2 `2×2→1×1` table reproduces `C_A^{gi}=0.5,0.548826,0.757187,0.973284` and full floors `1,1.08939,2.01767,13.0066` (`m=0,0.2,0.5,0.8`). New report positive-β witnesses are independently replicated: report non-path single-link `E'(f)=1, 0.891454832, 0.662490682, 0.504432188, 0.500081909` at `β=0,0.5,1,2,3` (`E[f|c]=0`; full floor `1/E'=1,1.121762,1.509455,1.982427,1.999672`), and report exact `2×2→1×1` fractions `E'(f)=1,75/119,45387/376187` at `m=0,1/2,4/5` (floors `1,119/75,376187/45387`).

4. **Major erratum - report F2's mixture "counterexample to `ε_X` equality" is invalid.** The legacy basis-branch formula in `the working archive` used `√(μ_a μ_b) f_i S f_j` instead of the weighted form `Σ μ_a f_i(a) S(a,b) f_j(b)` (missing `√(μ_a/μ_b)`). Reproducing the legacy value exactly (`0.31342512` at `ε=0.1`), the **correct** weighted gauge-invariant optimization gives `ε_X(inv)=0.54719460=ε_X(full)` at `ε=0.1` and `0.56108223=ε_X(full)` at `ε=0.01`; `‖S‖_full=‖S|_inv‖=2.97597061/2.99807758`; `S,A` commute with gauge averaging to `≤4×10^-14`; direct Rayleigh quotients match the reduced form. Thus the mixture does **not** refute `ε_X` equality. This error was propagated into report (§0.6, §1 table, §2.2, §5, status table), report §8.2, and report (§0.2 table, §3 table); all must be corrected. The `ε_X` full/invariant equality remains a proof gap/`OPEN` (commutation gives only `≥`), not a `COUNTEREXAMPLE`.

5. **Erratum - report §2.3's flat-law toy counterexample is also invalid; corrected toy supplied.** On a `2×1` coarse torus, the horizontal link repeats in the elementary plaquette boundary and cancels; flatness is `v0=v1`, not `h0⊕h1⊕v0⊕v1=0`. Also the vector `[1,1,-1,-1]` on states `(0,0),(1,0),(0,1),(1,1)` is `(-1)^{w_y}`, not `(-1)^{w_x}`. With the corrected flat condition, our exact enumeration of `4×2→2×1` gives `E'_n=E_n`: `0` for `(0,0),(0,1)` and `2` for `(1,0),(1,1)`, so `S(1,1)` holds with equality on all four holonomy characters; `Q=I` and `c_*` maps uniform fine flats to uniform coarse flats with fibre 64. The genuine sub-legal flat-law counterexample to "`Q=I ⇒ S(1,1)`" is the `2×2→1×1` toy (`n'=n=1`): `Q=I` but `E'_n=0 < E_n=1` for all three nonconstant characters (coarse torus `L=1=n` is illegal). On legal geometry (`n'<M`, `n<L`), exterior cycles determine holonomies and both flat energies vanish; the stronger "`E'=E=0`" statements in report/230/233/234/237 need this proper-cube qualifier.

6. **New exact low-K covariance theorem (`PROVED` algebra + independent numerical agreement).** For the free-Maxwell axial mode `K=(2π/L,0,0,0)` in `d=4`, the straight-path coarse covariance is exactly diagonal and all three transverse eigenvalues equal
   `λ_T(L,m²) = 1/4 [ f(A)+f(4−A) ]`, `A=4 sin²(π/(2L))`, `f(u)=1/(u+m²)+2/(u+4+m²)+1/(u+8+m²)`.
   For `m²=0`: `λ_T = L²/(4π²) + 31/96 − 103π²/(11520 L²) + O(L^-4)`. The exact constant is **`31/96 = 0.322916666…`** (report's `0.322911…` is its finite-`L=128` value; minor erratum); the next coefficient is exact. For fixed `m²>0`, the exact limit is `1/(4m²)+3/(4(4+m²))+3/(4(8+m²))+1/(4(12+m²))`: `98/195` at `m²=1`, `152/1155` at `m²=10`; report's `L=64` values `0.501950, 0.131596` match our exact formula and are finite-`L`, not the limits. This proves report/202/204/205's leading/constant low-K observations and all three equal transverse eigenvalues. Scope: massless free-Maxwell benchmark only; actual compact-`A'` Wilson low-K estimate remains `OPEN`.

7. **Kernel/toron exact audit (`PROVED` + exact GF(2)/GF(3)/GF(5) checks).** For 4D `M=4→L=2`: GF(2) ranks `(d0,curl,B,Bd0)=(255,765,64,15)`; per colour `ker B=960=240 pure gauge+720 physical`; all three colours `2880=720+2160 = 180L^4=45L^4+135L^4`. GF(3)/GF(5) at `M=2` give `(15,45,4,0)` with oriented incidence, confirming characteristic independence in the small model; over `R`, torons satisfy `BA=2A≠0`, so they are not in `ker B`. SU(2) flat torons: moduli `Hom(π1(T⁴),SU(2))/conj ≅ (U(1)⁴)/Z2` (4 continuous + 16 central orbifold points); `c(U)=U²` preserves length-`2L` holonomy and Polyakov traces (checked to `0`).

8. **External statement fidelity.** Francescato `hexagon:2612.00919v3` / `2612.03348v2` is 3D pure SU(2) Wilson on periodic 3D tori, computer-certificate-assisted, `CLAIMED`/unrefereed (model referees only, no human review), conditional on arithmetic/implementation hypotheses, no continuum or 4D. report's summary is accurate but understates v2's extension to `β≤2` via the complement paper (`gap >0.3913` both sides ≥8 for `β∈(0,1.80]`, and `>0.391332` for `β∈(0,2]`; area law `σ>0.101379` for `β∈(0,2]`; Lean only part of the finite transfer criterion). Misumi `arXiv:2612.00849` is pure SU(2) Wilson on `R²×T²` with one unit magnetic 't Hooft flux, fixed compact `N≥2`, weak `g0→0`, gap `ω0(N)=2 arcsinh(sin(π/(2N)))` in lattice units, no `R⁴`/continuum; its abstract says **both compact center symmetries are unbroken**, contradicting report §0.5 and report §0.7 wording "center symmetry broken by the twist" (flux removes compact adjoint zero modes instead). Sector dictionary kept explicit: toron holonomy `H¹`, electric flux sectors (all four in Francescato), magnetic 't Hooft flux `H²` (Misumi).

9. **Bottom line.** Opening 26 is a reduction/constant-budget and finite-testbed opening, not a proof of 4D Wilson H2/BL or a mass gap. The exact compression theorem, corrected full-space floor theorem, exact `β=0` and positive-β toy separations, exact BL norm split `||S|_B||=32/273` with `||S||=128/273` (report independently replicated), exact kernel/toron bookkeeping, and our new exact low-K formula/constants are solid; all actual-Wilson analytic inputs remain `OPEN`.

---

## 1. Audit of compression and full-space vs gauge-invariant H2

### 1.1 Compression (`PROVED`)

For a gauge-invariant probability law `μ'` on a finite torus with compact group `G`, equivariant straight-path `b=2` map `c`, gauge averages `R',R`, `A'=L²(μ')^{G^{V'}}`, `A^c=L²(μ^c)^{G^V}`, the operators `P'_x`, `Q=UU^*`, `L'`, `T_c=UL_cU^*`, `P_T`, `M_x=U^*P'_xU`, `D_x=M_x−P_T`, `S=ΣD_x`, `A=Σ(I−P_T)` preserve `A'` and `A^c`. On `A'^⊥`: `Q=0`, `P=I`, `T_c=0`, so full-space H2 is equivalent to `S_gi(n',n;C_A,C_B)` **and** `C_A ≥ 1/λ_min^⊥`, `λ_min^⊥=λ_min(L'|_{A'^⊥})`. earlier working reports's "equivalent, Pareto frontier unchanged" is false as a full-`L²` statement; Def. 99 itself already lives on `A'`. report/201/204/205/206/207/208, report/230/233/234/237 agree; no contradiction found except corrected errata below.

### 1.2 Exact `β_W=0` actual-Wilson full-space separation (`PROVED`)

Product Haar on links: ANOVA/link-matrix-coefficient modes with support `S` are eigenvectors of `L'` with `λ_S=|∪_{e∈S}An(e)|/n'^4 ≥1`, where `|An(e)|=n'^4`; equality for every single-link mode. Hence `L'≥I` on full mean-zero space and the full-space frontier is exactly `(C_A^min,C_B^min)=(1,1)`: single-link class function `h` has `Qh=0`, `E'_{n'}(h)=‖h‖²`, forcing `C_A≥1`; `C_B≥1` and `S(1,1)` hold. On `A'`, report's exact theorem gives `C_A^min=n'/(n'+2)=n/(n+1)<1`, `C_B^min=1`, attained by a single fine-plaquette class function whose L-shape touches `n'^4+2n'^3` cubes (`E'=(1+2/n')‖h‖²`). Exact box counts verified for `n'=2,3,4`; sharp inflation factor `(n'+2)/n'`.

### 1.3 Exact finite checks replicated

- **report Z2 `2×2→1×1`, `n'=n=1`** (`checks.py` §2): `C_A^{gi}=0.500000,0.548826,0.757187,0.973284`; `C_B^{min}(C_A=1)=0.500000,0.540593,1.737133,196.185449`; full floors `1/λ_min^⊥=1.000000,1.089390,2.017672,13.0066` at `m=0,0.2,0.5,0.8`. `m=0` witness `f=(-1)^{U_0}`: `R'f=0`, `L'f=f`, `Qf=0`, so gi `C_A=1/2` while full space requires `C_A≥1`.
- **report positive-β 2D Z2 `4×2→2×1` toy** (`replicate_w37.py` §B): non-path vertical link `e=fidx(1,0,1)`; `E[f|c]=0` to `≤5×10^-17`; `E'(f)=(1/4)Σ_x E Var(f|F'_x)=1.000000000,0.891454832,0.662490682,0.504432188,0.500081909` at `β=0,0.5,1,2,3`, exact match to report; full-space floor `1/E'=1,1.121762,1.509455,1.982427,1.999672`. report's gauge-invariant `C_A^min≈1` at β=0,1,2 is a sibling numerical power-iteration value (not rerun here); combined with `1/E'>1`, strict positive-β separation holds in this local 2D toy (not 4D). **Normalization note:** report's earlier `2D 4×2` claim `E'(single link)=1/2, full C_A≥2` was an anchor-average slip; correct v7 `E'=1`, full `C_A≥1` (=gi in that degenerate toy), as report/230/233/237 report. report's 1D factor-2 form normalization erratum likewise stands.
- **report exact `2×2→1×1` finite-β** (`replicate_w37.py` §C): `E'(f)=1, 75/119, 45387/376187` at `m=0,1/2,4/5` (exact Fractions); floors `1, 119/75=1.5867, 376187/45387=8.2884`; combined with report's certified `C_A^{gi}` brackets `<0.75719` and `<0.97329` gives finite-β separation in this `M=2` toy.
- **report BL norm split `4×2→2×1, m=1/2`** (`replicate_w37.py` §A): independent object construction gives `||S||_full=||S|_{A^c}||=0.468864468865=128/273` and `||S|_B||=0.117216117216=32/273>0`; commutation error `1.3×10^-14`. Thus `D_x` does **not** vanish on `B=(A^c)^⊥` (proof route `S|_B=0` false), while the norm equality holds here for a nontrivial reason. Universal norm equality remains `OPEN`.

---

## 2. Errata and corrected referee findings

### E1 (major) report F2 mixture "counterexample" retracted

report reported a positive-density gauge-invariant mixture `μ_ε=ε Haar+(1−ε)Unif(orbit U0)` giving `ε_X(full)=0.54719460` vs `ε_X(inv)=0.31342512` at `ε=0.1`, declared `ε_X` equality "definitely false". Independent enumeration (`checks.py` §3) reproduces every legacy number but shows the invariant-side value came from a wrong basis-branch quadratic form (`Eb_i[a]S[a][b]Eb_j[b]` with `Eb=√μ f`, missing `√(μ_a/μ_b)`). Correct weighted reduction `Σ_{a,b} μ_a f_i(a) S(a,b) f_j(b)` gives:

| ε | `ε_X(full)` | `ε_X(inv)` legacy (buggy) | `ε_X(inv)` correct | `||S||_full` | `||S|_inv||` |
|---:|---:|---:|---:|---:|---:|
| 0.1 | 0.54719460 | 0.31342512 | **0.54719460** | 2.97597061 | 2.97597061 |
| 0.01 | 0.56108223 | 0.31859483 | **0.56108223** | 2.99807758 | 2.99807758 |

`S,A` commute with the coarse gauge average (errors `≤4×10^-14`), and a random invariant function's direct full-space Rayleigh quotient agrees with the reduced matrix to `<1e-10`. **Conclusion:** the mixture refutes neither `ε_X` equality nor norm equality; report §0.3, §2 F2, §3 table row, §5/§7 lines and logs need correction. Propagated claims in **report** (§0.6, §1 table, §2.2 "hypothesis necessity" example, §5, §8 table), **report** (§8.2), **report** (§0.2 table, §3 table) must be retracted/corrected. report's separate observation that this mixture is not Γ-invariant remains true (it just does not display an `ε_X` gap). `ε_X` full/invariant equality is `OPEN` (commutation yields only `≥`), not a counterexample.

### E2 report §2.3 flat-law toy counterexample corrected; valid toy is `2×2→1×1`

- On coarse `2×1` torus (`L_y=1`), the horizontal link occurs twice in the elementary plaquette boundary and cancels; flatness is `v0=v1` (8 configs), not `h0⊕h1⊕v0⊕v1=0`.
- States `(0,0),(1,0),(0,1),(1,1)` with vector `[1,1,-1,-1]` represent `(-1)^{w_y}`, not `(-1)^{w_x}`.
- Corrected exact enumeration (`checks.py` §6): on `4×2→2×1` flat law, `c` preserves `(w_x,w_y)` on all 512 fine flats, `c_*` maps uniform fine flats to uniform coarse flats with fibre 64, and v7-normalized energies are `E'_n=E_n=0` for `(0,0)`, `(0,1)` and `2` for `(1,0),(1,1)`. `S(1,1)` holds on the flat law.
- A valid (still sub-legal) `Q=I` but `S(1,1)`-failing flat toy is `2×2→1×1`, `n'=n=1`: 32 fine flats, 4 coarse flats, `Q=I`; all three nonconstant holonomy characters have `E'_n=0<E_n=1` because the coarse `1×1` cube is the whole torus (exterior empty), while the fine `2×2` cube exterior contains cycles determining both holonomies.
- Consequence: **report §2.3 and its summary in report row 5 are erroneous**; the logical caveat "`Q=I` alone does not imply `S(1,1)`" remains true but the correct explicit witness is `2×2→1×1` (report geometry), not `4×2→2×1`. report F4.1's "both flat H2 forms vanish" and report/230/233/234/237 flat-law statements require the **proper-cube** quantifier (`n'<M` and `n<L`; on legal v7 geometry this holds).

### E3/E4 Low-K constant and massive-limit corrections

- report's `c0=0.322911…` is the finite-`L=128` value; the exact limit is **`31/96=0.322916666…`**, with exact `L^-2` term `−103π²/11520`. report's table values all match our exact closed formula to `<1e-8`.
- report's `m²=1,10` values `0.501950, 0.131596` at `L=64` match our formula but are not the `L→∞` limits: exact limits are `98/195=0.50256410…` and `152/1155=0.13160173…`; convergence is `O(L^-2)` (exact coefficient in §3).
- report F3 / report / report corner inequality `2/(8+m²) ≥ 1/4` is false for `m²>0`; exact `2/(8+m²) I_3 ≤ (1/4)I_3` (`1/4,2/9,1/9` at `m²=0,1,10`), independently re-derived in exact Gaussian rational arithmetic (`checks.py` §4). report's `d=1..4` general corner formula is consistent; not all `d` rerun here.

### E5 External comparator wording

report §0.5 and report §0.7 say Misumi's flux "breaks center symmetry"; the Misumi abstract explicitly states "we construct an infinite-volume vacuum with both compact center symmetries unbroken". Correct wording: the unit magnetic 't Hooft flux removes compact adjoint zero modes and gives a free gap `ω0`, but the vacuum preserves both compact center symmetries. Francescato's v2 complement extends the 3D transfer family to `β≤2` (`gap >0.391332` both sides ≥8; `σ>0.101379`) and the Lean part formalises only the finite transfer model; report's summary omitted these details but made no 4D overclaim.

---

## 3. New exact low-K covariance theorem (`PROVED` + exact checks)

Let `K=(2π/L,0,0,0)`, `t=π/L`, `A=4 sin²(t/2)=2(1−cos t)`, `B=4−A=4 cos²(t/2)`, and `f(u)=1/(u+m²)+2/(u+4+m²)+1/(u+8+m²)`. Direct alias classification (16 aliases; for transverse coordinates `ν_j=1` kills `M_j`, `ν_j=0` gives `P_{jj}=1`) yields exact diagonal coarse covariance with three equal transverse eigenvalues:

\[
\lambda_T(L,m^2)=\frac14\bigl[f(A)+f(4-A)\bigr]
=\frac14\left[\frac1{A+m^2}+\frac2{A+4+m^2}+\frac1{A+8+m^2}
+\frac1{B+m^2}+\frac2{B+4+m^2}+\frac1{B+8+m^2}\right].
\]

Checks (`checks.py` §5): direct 16-alias complex sum matches to `≤1.4×10^-14` for `L=8,12,16,24,32,64`, `m²=0,1,10`; off-diagonals `<2×10^-18`; table values `1.9430035925`, `3.9699321962`, `6.8071486475`, `14.9130180638`, `26.2610548199`, `58.6838804047`, `104.0757872549`, `233.7669142198`, `415.3344794849` for `L=8..128` reproduce report to `<1e-8`.

- **Massless expansion:** `λ_T(L,0)=L²/(4π²)+31/96 − 103π²/(11520 L²)+O(L^-4)`. Exact rational series gives `[t^-2,t^0,t^2]` coefficients `[1/4, 31/96, -103/11520]`; at `L=512` exact vs asympt error `2.1×10^-11`. The constant `31/96` comes from the other 15 aliases: `(1/4)[1/A+...]` constant `17/96` from `ν1=0` and `14/96` from `ν1=1`.
- **Massive limit (fixed `m²>0`):** `λ_∞(m²)=1/(4m²)+3/(4(4+m²))+3/(4(8+m²))+1/(4(12+m²))`; exact `L^-2` coefficient `(π²/4)(f'(0)−f'(4))/L²` with `f'(u)=−1/(u+m²)²−2/(u+4+m²)²−1/(u+8+m²)²`. Rational values: `m²=1/10 → 374540/133947=2.7961805789`; `m²=1 → 98/195=0.5025641026`; `m²=10 → 152/1155=0.1316017316`; `L=64` formula gives `0.501950` (`m²=1`), `0.131596` (`m²=10`), matching report.
- **Scope:** free-Maxwell Gaussian benchmark only; gauge projection removes the longitudinal corner mode (`K_*`) and leaves these physical transverse modes. Actual compact-`SU(2)` `A'` low-K growth remains `OPEN` (the `(GI-LM)` transfer), as report F4.3 and report §2.4 emphasize. Cube-average map also grows (`~0.00633 L²`, report/204) despite bounded tested `C_A`; raw tower excess `c(b)≈10b` (report), mass crossover `L≈2π/m`.

---

## 4. Kernels, torons, and flat-law checks (`checks.py` §6)

- **Ranks (GF(2), `M=4→L=2`):** `V=256`, `E=1024`, `E_c=64`; `rank d0=255`, `rank curl=765`, `rank B=64`, `rank(Bd0)=15`; `ker curl=259=255+4`; `ker B=960` per colour `=240` pure gauge `+720` physical; all colours `2880=720+2160`, i.e. `180L^4=45L^4+135L^4`. Exact formulas: per colour `4(M^4−L^4)=(M^4−L^4)+3(M^4−L^4)`.
- **Characteristic cross-check:** oriented `GF(3)` and `GF(5)` ranks at `M=2` give `(d0,curl,B,Bd0)=(15,45,4,0)`, matching `V−1, E−(V−1)−4, 4L^4, L^4−1`; over `R`, torons map injectively under `B` (`BA=2A≠0`), removing the char-2 caveat for toron injection.
- **SU(2) flat torons:** constant commuting links `U_{x,μ}=exp(iθ_μτ_3)` have zero action and nontrivial Polyakov traces; `c` doubles link angles and preserves length-`2L` winding holonomy (trace mismatch `0`); moduli `Hom(π1(T⁴),SU(2))/conj ≅ (U(1)⁴)/Z2`, 4 continuous directions plus `2^4=16` central orbifold points `α_μ∈{0,π}`. Torons are physical/retained; flat-law H2 is benign on legal geometry; fluctuation control and `(B°)` are separate `OPEN` Wall-I problems.
- **Z2 flat-sector stars:** `4×2→2×1` has 512 fine flats, 8 coarse flats (`v0=v1`), 4 fine/holonomy orbits, `Q=I`, `c_*` uniform with fibre 64; corrected energies equal `(0,0):0,0; (1,0):2,2; (0,1):0,0; (1,1):2,2`. `2×2→1×1` has 32 fine flats, 4 coarse flats; `Q=I`; all nonconstant characters `E'_n=0<E_n=1` (valid flat-law `S(1,1)` failure on illegal coarse torus).

---

## 5. External comparator audit (statement fidelity; `CLAIMED` external)

- **Francescato, Hexagon `2612.00919v3` + `2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed, model referees only, no human review):**
  - v3: pure SU(2) Wilson on periodic **3D** tori; computer certificate conditional on stated arithmetic/implementation hypotheses; for `0<β≤1.80`: transfer matrix (all four electric sectors included) on every square spatial slice side `M≥4` gap `m_M>0.0765` whole range, `>0.3144` on `(0,1.425]` by doubling, `>0.544` on `(0,1.425]` with rectangular corollary; rectangular slices in common dyadic window: `>0.544` on `(0,1.425]` and `[1.50,1.63]`, `>0.227` on `(1.425,1.50)` and `(1.63,1.76]`, `>0.019` on `(1.76,1.80]`; unique dyadic-window limit, OS reconstruction unique vacuum and gap, area law `σ≥Λ/32>0.0170` (conditional on cited Theorem BH part). Explicitly "no continuum limit `β→∞` or four dimensions".
  - v2 complement `2612.03348v2`: directional purity criterion under (M1)-(M3) and seed certificate hypotheses; with v2 seeds: gap `>0.3913` on every rectangular slice both sides `≥8` for every `β∈(0,1.80]`; on `(0,0.70]` `>0.651140` both sides `≥4`; `β=2` seed gives `>0.427936` sides `≥6`; 12 cells cover `(1.80,2]` giving `>0.427831` sides `≥6`, hence `>0.391332` sides `≥8` for `β∈(0,2]`; area law `σ>0.101379` for `β∈(0,2]`; Lean formalises part of the criterion in a finite transfer model; continuum not addressed.
  - **Verdict:** 3D, conditional, unrefereed; no 4D/H2 input; report summary accurate but incomplete on v2 `β≤2` and Lean scope. Not replayed here.
- **Misumi, arXiv:2612.00849 (unrefereed):** pure SU(2) Wilson on `R²×T²`, one unit magnetic 't Hooft flux, fixed `N≥2` sites in each compact direction, `L=aN`, weak bare `g0→0`; flux removes all compact adjoint zero modes, free gap `ω0=2 arcsinh[sin(π/(2N))]`; infinite-volume vacuum with **both compact center symmetries unbroken**, exponential clustering, area-law upper bound in noncompact plane, mass gap in lattice units `→ω0`; lightest excitations torelons carrying electric flux, glueball `m_gl=2m_ch−g0^4 f/L+O(g0^5/L)` below threshold, center-neutral, couples to magnetic plaquettes. Not `R⁴`, not continuum, no all-coupling/uniform-`N` claim; magnetic flux sector is distinct from electric flux/toron/proper periodic torons. report/234 "center symmetry broken" wording is wrong; report summary accurate.
- **Other external context (from report, not re-audited):** Goldstein-Guevara 3D abelian Higgs/scalar QED3 (Apache-2.0, full Lean, not pure 4D YM); Aronow-Lopatto 3D SU(2) continuum; Piazza-Shen 2D SU(N) LSI all couplings; Shen anisotropic; Nissim U(N) 't Hooft; rStation 20 AI preprints; arhancanli/Yi Yu/Smith/One Cube/v4/da Silva etc. conditional/unrefereed/fixed-spacing. None closes `E/H1/H2/P`.

---

## 6. Verdict card, credits, and OPEN items

| Claim | Verdict | Evidence |
|---|---|---|
| Gauge-invariant compression `A'=UA^c⊕H_⊥`; operators commute; Def. 99 H2 on `A'` exact | `PROVED` | §1.1; report/201/205/207/208; independent review |
| Full-space H2 equivalence/frontier unchanged (report Thm 2.1(2)) | `COUNTEREXAMPLE` | 4D `β_W=0` actual Wilson exact `(1,1)` vs `(n'/(n'+2),1)`; exact `2×2→1×1` table; positive-β 2D toys report/237 replicated |
| `ε_X(full)≠ε_X(inv)` mixture counterexample (report F2; report/234/235) | **ERRATUM / retracted** | correct weighted form gives equality `0.54719460` (ε=0.1), `0.56108223` (ε=0.01); legacy 0.313/0.318 was basis-weight bug |
| `‖S||_full=‖S|_{A^c}‖` | `OPEN` proof gap; equality holds in tested toys incl. mixture; `S|_B` nonzero exact `32/273` at `m=1/2` (report replicated) | §1.3; report/206/208; report |
| Corner covariance `C_c(K_*)=2/(8+m²)P0`; co-closed `2/(8+m²)I_3 ≤1/4 I_3` | `PROVED` exact Q(i); erratum to `≥1/4` | §2 E3; `checks.py` §4 |
| Exact low-K axial covariance formula; massless `c0=31/96`, `L^-2=-103π²/11520`; massive limit closed form | `PROVED` algebra + exact/numerical checks | §3; `checks.py` §5 |
| report §2.3 flat-law toy counterexample `4×2→2×1 E'=0<E_n=1` | **ERRATUM / corrected** | §2 E2; corrected `E'=E∈{0,0,2,2}`; valid witness `2×2→1×1 E'=0<E_n=1` |
| Kernel dims per colour `960=240+720`; SU(2) `180L^4=45L^4+135L^4`; torons injective over R | `PROVED` + GF(2)/GF(3)/GF(5) checks | §4; `checks.py` §6 |
| SU(2) flat torons moduli `(U(1)^4)/Z2`, 16 orbifold points; holonomy preserved | `PROVED` algebra | §4 |
| 1D/2D/3D gauge-invariant testbeds; report T1/T2/T3; report/230/234/237 exact results | `PROVED` finite algebra/toy (siblings; core checks independently reviewed); report 4×4 numerics not rerun | §§1,5; note E1/E2/E5 errata |
| External Francescato/Misumi/etc. | `CLAIMED`/`QUOTE`; 3D/twisted/comparator only | §5; not replayed |
| Actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, `(B°)`, `E`, mass gap | `OPEN` | throughout; no top-tier/2 |

### Actionable errata for integrator / public submissions

1. **Hold/correct report F2** and public submissions/reports citing the mixture `ε_X` gap: report (§0.2, §3), report (§0.6, §1, §2.2, §5, §8), report (§8.2). Replace by: mixture has `ε_X(full)=ε_X(inv)` under correct weighted inner product; equality norm holds; universal equality remains `OPEN`.
2. **Correct report §2.3 and report row 5** flat-law toy claim; use corrected `4×2→2×1` energies or valid `2×2→1×1` witness; add proper-cube qualifier to flat-law `E'=E=0` statements in report/230/233/234/237.
3. **report `c0` and report saturation:** replace `c0≈0.322911` by exact `31/96` (or state L=128 finite value); add exact low-K formula and exact massive limits `98/195`, `152/1155`, `374540/133947`; note report L=64 values are finite-`L`.
4. **report §0.5 / report §0.7:** correct Misumi wording to "both compact center symmetries unbroken"; flux removes compact adjoint zero modes.
5. **report §2.2 "hypothesis necessity":** the mixture still breaks Γ-invariance, but remove its claimed `ε_X(full)≠ε_X(inv)` witness; Γ-invariance remains necessary for the sector theorem for structural reasons.

### OPEN items

Actual 4D SU(2) Wilson `(H2)` on `A'` at `β_W>0`, uniform fibre/Schur data (`λ_⊥`, `PL'U`, `S(α)`), relative `(X_avg)_gi`, all-tori `(H1)`, compact-`A'` low-K critical mode (`(GI-LM)`), near-flat toron fluctuation control/nonperturbative `V_eff`, `(B°)`/`E`/FVC, mass gap; universal `‖S‖` full/invariant equality (proof or counterexample on nondegenerate torus); exact finite-β invariant `C_A`/`C_B` on nondegenerate `4×4` Z2 and full-space frontier; external certificate replay (Francescato) and Misumi proof audit; all actual-Wilson statements remain `OPEN`.

### Credits / licences

Internal predecessors: report global external survey; report..208 (Opening 23); report..237 (Opening 26); report `H2_REP`; report `PURE_GAUGE_MODES`; report `GAUGE_ELIM`; report `H2_GAUGEPROJ`; report `MAP_CONVENTIONS`; report/291/294.
External: **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8/#11; **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); **Alpöge-Sussman** `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence, do not copy); **Francescato** Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); **Misumi** arXiv:2612.00849; **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) + S. Armstrong `balaban-lean` (Apache-2.0); **Piazza-Shen** arXiv:2610.35286; **Shen** arXiv:2611.39042; **Nissim** arXiv:2510.22788; **Grover** arXiv:2611.07400; an external public claim Haldane gap (Sept 24, 2026); **rStation** papers (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, no explicit licence, cite only); **arhancanli/yang-mills-mass-gap** (no licence, cite only); **Yi Yu** Zenodo 25530047 (no licence, cite only); Smith Zenodo 24094979 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0). No unlicensed material copied.

### Files / reproducibility

All files under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, deterministic:

```sh
python3 checks.py            # 158 PASS / 0 FAIL (sections 1-6)
python3 replicate_w37.py     # 23 PASS / 0 FAIL (report/235/237 replication)
```

- `checks.py` → `checks.log`: §1 cube counts/β=0 separation; §2 Z2 2×2 exact table; §3 mixture & weighted inner-product erratum; §4 exact Q(i) corner covariance; §5 exact axial low-K formula/constants; §6 GF(2)/mod-p ranks, torons, corrected flat-law toys.
- `replicate_w37.py` → `replicate_w37.log`: §A report exact norms `128/273`, `32/273`; §B report positive-β E'(f) table; §C report exact finite-β fractions.
- `extract_meta.py` (abstract metadata extraction), `explore_cov.py`, `debug_flat2x2.py`, `debug1.py` (exploration only; `checks.py`/`replicate_w37.py` self-contained).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
