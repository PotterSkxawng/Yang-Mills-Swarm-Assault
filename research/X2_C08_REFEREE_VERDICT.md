# report - C08 X2 Adversarial/Red-Team 2: independent replication, verdict card, and errata

**Slot:** report (Campaign C08, X2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM`/`VERDICT` are audit tags. Every actual 4D SU(2) Wilson target (`(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap) remains `OPEN`; nothing below is a 4D Wilson theorem.

---

## 0. Verdict card (one screen)

| Campaign result (strongest claims) | X2 independent replication | Verdict / label |
|---|---|---|
| **Rank-dependent `(X_T, ψ_T)` envelope** `g(X)≤ψ≤h_m(X)`, `g(x)=2x−log(1+(e^x−1)²)`, `h_m=2x−log(1+(e^x−1)²/m)` (report Thm 1; report/129/131) | Derivative identity, monotonicity, sharp rank witnesses `F_m(e^{1/8192}−1)>1/4097` for `m=1,2,3,10,100` (exact rational lower bounds `4.4687e-8, 5.2139e-8, 5.4622e-8, 5.8100e-8, 5.9441e-8`), root `c_1=1.2204796621382701e-4`, `c_m` strictly decreasing in `(1/8194,1/8192)`, `g(1/8194)<1/4097<g(1/8192)`, `m_*(1/8192)=0.2500915549<1` all reproduced | **PROVED** (finite spectral algebra; replicated) |
| Exact margin certificates | Exact rational `2x−x²/(1−x/2)²−1/4097 = 201277441/4504149265747968 = 4.4687116062e-8>0`; coarser valid bound `2x−x²/(1−x)²−1/4097 = 50311169/1125899856515072 = 4.4685296573e-8>0`; exact gap `g(1/8192)−1/4097 = 4.4687116210e-8 > 4.46871162e-8` | **PROVED**; both rational bounds valid (different `e^x` bounds); no error |
| Sharp necessary threshold | `ψ≤1/4097 ⇒ X≤x_*` with `x_*=0.0001220479662138270110…`; report's `X≤1/4097` is true but not sharp (refinement, not counterexample) | **PROVED** (refinement) |
| **Seam tensor basis dependence** `4/3` vs `1` (report Thm 2) | Both exact decompositions verified on all 256 index tuples; absolute coefficient sums `|1|+|1/3|=4/3` vs `2(1/3)+2(1/6)=1` | **PROVED** / `COUNTEREXAMPLE` to basis-free `(CF)_SN` reading |
| **Composite KP budget crossing** (report §3) | `u=v=9/200, a=1`: `θ0+θW=9e/100<1/4<(3681/40000)e`, exact with rational `e∈(2.718,2.719)` | **PROVED** / `COUNTEREXAMPLE` to linear-only budget |
| **Wrapping constant `32` vs `17`** | `|16ε_n−ε_{2n}|≤16(1+e^{-x})C n^4e^{-x}≤32C n^4e^{-x}`; `17` iff `16(1+r)≤17 ⇔ r≤1/16` | **PROVED**; confirms report/109 erratum to unqualified `17` |
| **Spin-network amplitudes** (report/124/127/128/131) | Independent S³-moment evaluator reproduces exactly: single plaquette repeated `1,2,5`; cube `1/16`; 2×2 torus `1/16`; two-cube seam `1/256`; 3-cube chain `1/4096`; 3-cube triangle `1/4096`; 4-cube ring `1/65536`; K₄ tetrahedron `1/65536`; 2×2×1 box `1/16384`; 2×1×1 box `1/256`; `S_8=1/128`; `A_3=5/4096`; triangle-tori `5/4608`; abstract non-lattice `−1/8` | **PROVED** finite exact (independently replicated) |
| Naive `16^{−#cubes}` factorization | Fails on 2×2×1 box: `1/16384=2^{−14}≠16^{−4}=2^{−16}`; explained by new degree-2 formula `Amp=(k+1)^{χ−F}`: sphere `F=16→2^{2−16}=2^{−14}` | **COUNTEREXAMPLE** to extrapolation; formula **PROVED** finite |
| Seam-tree / ≤2-seam cube factorization (report/128/129) | Logic checks: report `F(U)=c0+c1χ1`, `c0=1/16=∫F`, `1/256=∫F²=c0²+c1²⇒c1=0⇒F≡1/16`; report leaf-peeling/one-seam cut tensor; report cut-cube pairing components. All numerical instances match my independent evaluator | **PROVED** in stated classes (scope conditions load-bearing) |
| Recoupling signs / 6j | Exact Racah: `{1/2,1/2,1;1/2,3/2,1}={1/2,1/2,1;1,1,1/2}=−1/3`, `{1/2,1/2,1;1/2,1/2,1}=+1/6`; scans `180/363` (1..4), `272/566` (0..4), `304/642` (integer 0..3) | **PROVED** finite |
| `(CF)_SN`/`(UCA*)` specifications & counterexamples | Literal `(UCA)` `D>2.5472>2/137`; strictness toy `w=1/5>1/(2e)`; pressure ceiling `1/(4e)<log(3/2)`; common-spec bulk `16n0⁴−(2n0)⁴=0`; bare reference at `β=2.2`: `u=0.740086`, `20eu=40.235≫1`, `Σt_m=1.610927` | **PROVED** counterexamples in stated classes; `(CF)_SN`/`(UCA*)` actual Wilson **OPEN** |
| Terminal-landing series | `r1=β/4−β³/96+β⁵/1536`, `r2=β²/24−β⁴/384`; `a1=β⁴/128−β⁶/768+β⁸/1536−799β¹⁰/4423680`; `a2=3r2⁴=β⁸/110592+…`; `β_eff=β⁴/64−β⁶/384+β⁸/768`; `2r1(β_eff)=a1` through β⁸; ratio `8/27`, mismatch `19/884736`; bent-loop `E_f=β⁸/32768−7β¹⁰/1572864`, `P_bent=β⁸/32768−β¹⁰/98304`, residual `3β¹⁰/524288`; 2D `D1=0.999040` vs toy `0.504510`; `Z1=1+β/4+β²/6+5β³/192+β⁴/120` | **PROVED** exact series/algebra (replicated) |
| Global sign `I(A;β)≥0` for all lattice-embeddable connected supports | No negative amplitude found in my independent evaluator tests (cube/seam/chain/cycle/boxes/ring/tori/A₃) or in a 30-support random sample of the report 2³-slice list (weights 14-20, 0 negative); abstract `−1/8` remains the only negative (non-lattice) | **OPEN** (not proved; no counterexample) |
| Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, gap | No actual-Wilson estimate supplied by any C08 thread or external input (report survey); class membership at `β_eff=O(1)` missing | **OPEN** |

**One-line X2 verdict:** The strongest C08 outputs replicate cleanly and their finite/exact labels are correct; the only surviving Wall-I chains are the conditional ones `(REF)_KP+(CF)_SN(fixed basis) ⇒ (UCA*_RT) ⇒ E ⇒ (B_*) ⇒ Smith gap` and the corrected `(CB0)/(CB1)` routes, all actual-Wilson inputs remain `OPEN`, and the campaign's finite spin-network positivity results do not close `(CF)_SN` or global lattice sign.

---

## 1. Independent exact evaluator (method and role)

`x2eval.py` evaluates `Amp(A)=∫_{SU(2)^E}∏_p χ_{1/2}(U_p)dU_e` for arbitrary closed fundamental supports by a method disjoint from all campaign code (`sn_v3` loop/union-find, report `sl2` nullspace projectors, 6j recoupling):

1. Parametrize `U(q)=q0 I+i(q1σ1+q2σ2+q3σ3)`, `q∈S³⊂R⁴`, normalized Haar. Exact moments
   `E[∏ q_i^{2a_i}]=∏(2a_i−1)!!/(2^A(A+1)!)`, `A=Σa_i`, zero if any exponent odd (checked: `∫χ_{1/2}²=1`, `∫χ_{1/2}⁴=2`, `∫χ_{1/2}⁶=5`).
2. Expand each link matrix-element product (degree `m≤6`; arbitrary signs) into a polynomial in `q` with complex rational coefficients; integrate exactly; assert imaginary part zero.
3. Contract the corner indices by exact variable elimination (`Fraction` tables).

This is a genuinely independent implementation: it uses no representation matrices beyond the fundamental 2×2 quaternion form, no Racah/6j, no epsilon-loop matching and no sl2 invariant-projector linear algebra. It reproduces every amplitude reported by report/124/127/128/131 that is all-fundamental (table above; 21 amplitude checks in `verify.log` §5/§8, all exact). Cross-checks include the non-lattice abstract support `−1/8` and the 2×2×1 `2^{−14}` box.

---

## 2. New finite result: degree-2 closed-surface formula and the `16^{−#cubes}` failure

**Proposition (`PROVED` finite spin-network identity, verified independently).** Let `A` be a connected closed support of plaquettes on a lattice with every touched link of degree exactly 2 (a closed orientable square-tiled surface, embedded or abstract), and let all faces carry the same twice-spin `k` (forced by connectedness from degree-2 links). Then
```
Amp_A(k) = (k+1)^{V−E} = (k+1)^{χ(A)−F},     χ(A)=V−E+F,
```
and for `k=1` this is `2^{χ−F}`. Proof: each degree-2 link integral is the rank-one invariant pairing `(1/(k+1))` between its two face corners; contracting the pairings turns the network into `(k+1)`-weighted lines on the surface's cellulation, giving `(k+1)^{V−E}` (equivalently report's `(k+1)^{loops−|L|}`; the equivalence uses `loops=V` on an embedded square surface). Positivity for all `k` is immediate.

Exact checks with the independent evaluator: cube `F=6,χ=2 → 2^{−4}=1/16`; flat 2×2 torus `F=4,χ=0 → 2^{−4}=1/16`; 2×1×1 box `F=10,χ=2 → 2^{−8}=1/256`; 2×2×1 box `F=16,χ=2 → 2^{−14}=1/16384`; **new predictions verified**: 3×1×1 box `F=14 → 2^{−12}=1/4096`, 2×2×2 cube boundary `F=24 → 2^{−22}=1/4194304`.

**Consequence (`COUNTEREXAMPLE` to naive extrapolation):** `Amp = 16^{−#cubes}` is an artifact of `F=6·#cubes` and sphere topology only for face-sharing `2×1×1` blocks / cube chains; for a `2×2×1` block `F=16` but `#cubes=4` and `Amp=2^{−14}≠16^{−4}=2^{−16}` (independently agrees with report §4 and report §0). Any factorization theorem must specify the seam-tree/≤2-seam class, as report/128 do.

---

## 3. Replication details by campaign thread

### 3.1 Spectral threshold theorem (report, report, report, report)

- Envelope: `g(X)=2X−log(1+(e^X−1)²)`, `h_m(X)=2X−log(1+(e^X−1)²/m)`; `g'(x)=2(2−e^x)/(1+(e^x−1)²)>0` on `(0,log2)`; `F_m'(s)=2(m−s)/((1+s)(m+s²))>0` (checked exactly).
- At `x=1/8192`: `s≤x/(1−x/2)` gives exact rational lower bounds: `m=1: 4.4687e−8`, `m=2: 5.2139e−8`, `m=3: 5.4622e−8`, `m=10: 5.8100e−8`, `m=100: 5.9441e−8`, all `>0` beyond `1/4097` (`F_m` increasing in `m`). Hence every finite rank violates `X=1/8192 ⇒ ψ≤1/4097`; rank 2 is the least violating spectrum, `psup=2X=1/4096` in the infinite-rank limit.
- Exact thresholds: `c_1=x_*=1.2204796621382701e−4` (bisection 220 iterations; `g(c_1)=1/4097` to 55 digits; `c_1/(1/8192)=0.99981693922367…`); `c_m` strictly decreasing for `m=1,2,3,4,5,10,100` in `(1/8194,1/8192)`; `g(1/8194)=2.44066139198e−4<1/4097<g(1/8192)=2.4412572202e−4`; `m_*(1/8192)=0.2500915549<1`.
- Certificates: exact `2x−x²/(1−x/2)²−1/4097 = 201277441/4504149265747968` (report); coarser exact `2x−x²/(1−x)²−1/4097 = 50311169/1125899856515072` (report / report) satisfies the strict chain `exact gap 4.4687116210e−8 > 4.46871162e−8 > 50311169/1125899856515072`. Both are valid; no erratum.
- report's sharp `(M°)⇒(B°)` refinement (`X≤X_*` not `X≤1/4097`) and report's closed-form `y_m` are algebraically correct (`(m−K)y²+2Ky−K(m+1)=0`, `K=e^{1/4097}`; `c_m→½logK=1/8194`).

### 3.2 `(CF)_SN`, `(UCA*)`, counterexamples, wrapping, budgets

- Literal `(UCA)` fails with rational certificate: `a=1, θ=0.1, n0=2, u=0.01`: `u e^a=0.02718≤0.1`, `D=16·2⁴log(1.01)>256(199/20000)=1592/625=2.5472>2/137`. Same activity on both tori gives `D=0` exactly (`16n0⁴−(2n0)⁴=0`).
- Strictness toy `Z_n=(1+1/5)^{n⁴}`: `D_n=0`; single-site activity `w=1/5` fails KP since `min_a (a/2)e^{-a}=1/(2e)` and `1/5>5/28` (using `e<2.8`), and also fails the `a/4` convention; the canonical single-site cumulant `log(1.2)=0.18232` is `<1/(2e)=0.18394` so the convention `θ≤a/2` vs `a/4` must be fixed (confirming the report/104 recommendation).
- Pressure ceiling `log Z_n/n⁴ ≤ (a/4)e^{-a} ≤ 1/(4e)=0.09196986 < log(3/2)=0.405465`: confirms `E⇏(UCA*)` counterexample class `Z_{N,n}=(1+N)^{n⁴}`. Bare Wilson reference at `β=2.2`: `Z_p=a_0=1.740086`, `u=0.740086`, `20eu=40.235≫1`, `Σt_m=1.610927`, `e^{2.2}-1=8.025>1/(4e)`.
- Wrapping: for `|ε_n|≤C n⁴e^{-can}`, `16ε_{n0}−ε_{2n0}` bound is `16(1+e^{-x})C n⁴e^{-x}`; `≤17` iff `e^{-x}≤1/16`; `≤32` always. Confirms the report/109 erratum (report/105/106/107's unqualified `17` is wrong).
- `(CF)_SN` absolute norm basis dependence: seam tensor identities verified on all 256 index tuples; spin-channel `4/3` vs strand-pairing `1`.
- Composite budget: `u=v=9/200, a=1`: `θ0+θW=9e/100<1/4<(3681/40000)e` (rational `e∈(2.718,2.719)`), confirming the `θ0θW` term omission; repair `θ0+θW+θ0θW≤η≤a/4` or shrink per-factor budget.

### 3.3 Spin-network amplitudes, factorization, signs

All-fundamental amplitudes independently reproduced (exact `Fraction`, `verify.log` §5, §8): cube `1/16`, two-cube seam `1/256`, 3-chain `1/4096`, 3-cycle `1/4096`, 4-ring `1/65536`, K₄ tetrahedron `1/65536`, 2×1×1 box `1/256`, 2×2×1 box `1/16384`, `S_8=1/128`, `A_3=5/4096`, triangle-tori `5/4608`, abstract `−1/8`, single plaquette `∫χ^k = 1,2,5`.

Analytic verification of the campaign's factorization arguments:
- **report cube-seam constancy:** `F(U)` central, `F=c0+c1χ1` (since the fixed link carries `1/2⊗1/2=0⊕1`); `c0=∫F=1/16`; two-cube seam `∫F²=c0²+c1²=1/256=c0²` implies `c1=0`, so `F≡1/16` and any fundamental cube tree has amplitude `16^{-m}`. Valid (`PROVED`).
- **report Thm 1:** leaf-peeling via one-seam cut tensor `cI` (Schur) and gluing gives `∏(k_c+1)^{-4}` on seam trees with uniform label per cube (`PROVED` under the stated uniform-label/connected-face-graph hypothesis).
- **report Thm 1.3:** cut-cube pairing components + seam character constancy extend all-spin factorization to cube complexes with no shared face and ≤2 seam links per cube (includes cycles; numerically consistent with ring/triangle tetrahedron values).
- **report Thm 1 `A_3`:** formula `Amp(a,b,c)=T(a,b,c)/((a+1)^4(b+1)^4(c+1)^4)` with `T` the integer triangle count; `T(1,1,1)=5`; exact fundamental `5/4096` independently verified; character-ring proof is consistent (`φ_a²=Σ_{k=0}^a φ_{2k}`, triple integral = triangle indicator).
- 6j signs exact: `{1/2,1/2,1;1/2,3/2,1}={1/2,1/2,1;1,1,1/2}=−1/3`, `{1/2,1/2,1;1/2,1/2,1}=+1/6`; nonzero/negative counts `363/180` (twice-spins 1..4), `566/272` (0..4), `642/304` (integer spins 0..3). Sign-indefiniteness confirmed; global lattice sign remains `OPEN`.

### 3.4 Terminal landing series and 2D benchmark

Exact `Fraction` series re-derived from Bessel series (`verify.log` §4): `r1=β/4−β³/96+β⁵/1536`, `r2=β²/24−β⁴/384`; `a1=2r1⁴+32r1⁸` gives `β⁴/128−β⁶/768+β⁸/1536−799β¹⁰/4423680`; `a2=3r2⁴=β⁸/110592+…`; `β_eff` solves `2r1(β_eff)=a1` through β⁸; `3r2(β_eff)=β⁸/32768`; ratio `8/27`; mismatch `19/884736`; bent-loop `E_f=2r1⁸+6r1¹⁰=β⁸/32768−7β¹⁰/1572864`, `P_bent=a1²/2=β⁸/32768−β¹⁰/98304`, residual `3β¹⁰/524288`; two-coupling arithmetic ratio `−30`, mismatch `−31/82944`; 2D exact `D_1(β=1)=0.99904043` vs toy `0.50450998`; `Z_1=1+β/4+β²/6+5β³/192+β⁴/120` (exact, refuting `p_m` normalization). The β¹⁰ full-exact coefficient `+509/1105920` vs truncated `−799/4423680` is quoted from report/107 (not re-derived; no claim beyond the quoted truncated formula).

---

## 4. Errata / adjudications ledger

| Item | Status |
|---|---|
| Unqualified wrapping factor `17` (report, report/105/106/107) | **ERRATUM** confirmed: universal factor `32`; `17` iff `e^{-c a n0}≤1/16` (report/109, report/124/127/128/129/131) |
| `X_T≤1/8192 ⇒ ψ_T≤1/4097` | **FALSE** for every finite rank and unbounded-rank limit (rank-2 exact counterexample; `F_m` worst at `m=1`); repaired: `X≤1/8194⇒ψ≤1/4097` (sharp all-rank), `X≤1/8192⇒ψ<1/4096`, or direct `ψ` bound |
| report "exact calibrated … `ψ≤1/4097⇒X≤1/4097`" | **REFINED**: true but not sharp; sharp necessity `X≤x_*=1.2204796621382701e−4` (report/121/129/131). report "independent but factor-2 comparable" → one-way `(M°)⇒(B°)` strict |
| report `S_8=98/6561` | **WITHDRAWN** (orientation bug; correct `1/648` at (2,1)); `S_8=1/128` verified independently |
| Naive `16^{−#cubes}` for cubical complexes | **COUNTEREXAMPLE**: `2×2×1` box `2^{-14}=1/16384≠2^{-16}`; exact degree-2 formula `(k+1)^{χ−F}` (§2) |
| report `(CF)_SN⇔(UCA*)` | Downgraded to one-way `(CF)_SN+(REF)_KP⇒(UCA*)`; report finite-group `Z_7` separation (quoted) and report reference-absorption vacuity |
| Rational margins `201277441/4504149265747968` vs `50311169/1125899856515072` | Both valid lower bounds: former from `e^x−1≤x/(1−x/2)` (sharper); latter from `e^x−1≤x/(1−x)` (coarser); no conflict. Exact gap `4.4687116210e−8`; report's `>4.46871162e−8` verified true |
| Basis-free absolute-value `(CF)_SN` / linear `θ0+θW≤a/4` budget | **COUNTEREXAMPLES** confirmed (`4/3` vs `1`; `9e/100<1/4<(3681/40000)e`); require fixed orthonormal recoupling basis or basis-independent norm, and `θ0+θW+θ0θW≤η≤a/4` |
| 2D SU(2) torus `Z_n=(2/β)^{n²}Σ I_{m+1}^{n²}` | Confirmed exact; report `a_m^{n²}` formula withdrawn |
| 6j sign counts (`180/363`, `272/566`, `304/642`) | Replicated exactly |

No fatal flaw found in the strongest C08 finite claims. No new mathematical erratum beyond the above; all scope/label statements in report/121/124/127/128/129/131 are faithful (`PROVED` only for finite/exact algebra; actual Wilson `OPEN`).

---

## 5. Limits and independent sample audit

- `slice_audit.py` reconstructs the 24 kept plaquettes of the report `2³`-slice census (`t3_supports.json`, 291,924 supports) in my own conventions and evaluates supports with `x2eval`. Full enumeration of all 291,924 supports was **not** completed independently: the exact variable-elimination contraction is slow on a few dense 16-24-face supports and the machine was under heavy swarm load. Completed independent evidence: (i) degree-profile census through weight 12 reproduced from the list, matching the chief's counts (e.g. 72 weight-9, 252 weight-10, 1584 weight-12; odd profiles `{3:4,...}` present); (ii) a deterministic 30-support random audit across weights 14-20 gave **0 negative amplitudes** (all positive); (iii) all exhaustive low-weight family amplitudes in `verify.py` are positive. Treat the chief's "no negative lattice support" as `PROVED` only for the stored weight ≤10 cohort (quoted) and `OPEN` globally.
- The independent evaluator handles fundamental face labels only; mixed-spin amplitudes (e.g. `A_3` `(2,1,1)`, triangle-tori `(2,1,1)`, cube spin-1, 3-chain mixed) are audited via the exact Racah/character-ring formulas and cross-checked against campaign values, not re-evaluated by a second independent spin-`k` code.
- External inputs (from the report verified survey, no new fetch): Shoal issues #8/#11 verification protocol; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only, no uniqueness/gap); Alpöge-Sussman (no licence; cite only); KITP statements 3-4; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0, 3D abelian Higgs only); `scottnarmstrong/balaban-lean`, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); none supplies `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or mass gap. No unlicensed material copied.

---

## 6. Consumer bridges (C07 / C16 / C17)

- **C07:** finite lattice positivity classes (seam trees, ≤2-seam cube complexes, `S_8`, `A_3`, degree-2 surfaces) are genuine positive spin-network subclasses but remain nonlocal and give no FK/FKG/domain-Markov structure, no uniform-in-`L` `(BL)`, no flux gap; global sign `I(A)≥0` still `OPEN` (missing lemma: all-spin/all-support positivity or a lattice-embeddable negative activity).
- **C16:** `(CB1)` budgets must use `ψ≤1/4097` directly or `X≤1/8194` (or explicit rank/multiplicity with `h_m≤1/4097`); `X≤1/8192` alone is insufficient at every finite rank. O4/L10 links remain existence-side and disjoint from Smith existence; conditional pinning needs uniform `c2≤B_L` + v4 `(P)`.
- **C17:** terminal class membership of the exact non-Wilson coarse action at `β_eff=O(1)` is still missing; `(CF)_SN`/`(UCA*)` is a Wall-I seed bridge, not a consequence of `(SI+)`/literal `L10`; no `(SI+)⇒E` arrow claimed.

**Final labels:** `PROVED` - rank-dependent spectral envelope/thresholds and exact rational certificates, seam-tensor basis identity, composite-budget counterexample, wrapping `32/17` lemma, all listed finite spin-network amplitudes (independently replicated via S³ moments), degree-2 surface formula, cube-seam/tree/≤2-seam factorization theorems (under stated hypotheses), exact Bessel series coefficients and 2D benchmark, 6j signs/scans. `COUNTEREXAMPLE` - literal `(UCA)`, `E⇏(UCA*)` tower, `X≤1/8192⇒ψ≤1/4097` (rank-2 and all-rank), basis-free `(CF)_SN` norm, linear KP budget, naive `16^{−#cubes}`, abstract `−1/8` support (non-lattice). `PROVED-CONDITIONAL` - `(REF)_KP+(CF)_SN(fixed basis)⇒(UCA*_RT)⇒E⇒(B_*)⇒Smith gap`, `(CB1)⇒E`, `(CB0)⇒E` (on standard KP/Mayer + named external inputs). `OPEN` - actual 4D SU(2) Wilson `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, global lattice sign `I(A;β)≥0`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
