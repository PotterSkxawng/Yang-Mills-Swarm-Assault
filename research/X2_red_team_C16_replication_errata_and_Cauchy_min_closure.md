# X2 Adversarial/Red-Team 2: C16 independent replication and verdict card

**Role:** Adversarial/Red-Team 2 (X2), Campaign C16 *(O4c/LOC2, c2^∞=B_L, history independence, B_eff)*
**Scope:** independent from-scratch replication/referee of the strongest inherited C16 results; statement-fidelity, label, source and constant audit.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Headline:** No actual 4D SU(2) Wilson target is closed or refuted. New red-team output: one `PROVED` sharp-constant closure (uniform Cauchy-min = `4/(3R)`), two exact erratum-level corrections to inherited C16 claims, one printed-source overclaim downgrade, plus independent exact replication of the load-bearing C16 finite computations (23/463 combinatorics, c0 histogram, plaquette tail values, Wick bounds, scheme covariance, neutral/forcing tests).

---

## 0. Verdict card (what survives, what is corrected, what is OPEN)

| C16 item (source) | Inherited label | Independent verdict | Evidence |
|---|---|---|---|
| Printed RG2 complex-B holomorphy (prior reports) | `PROVED-CONDITIONAL` / headline "printed" | **Downgrade headline:** strict OCR has no complex-`B` declaration; keep `PROVED-CONDITIONAL` reading only | §2 E-266-01; `rg2.txt` lines 88,136,190,226,322 |
| Sharp Cauchy-min centre `min(M1,M2)/R`, exponent `δ/2` (prior reports) | `PROVED` | `PROVED` (replicated), and the uniform constant left `OPEN` in a prior report is **PROVED = `4/(3R)`** | §1.2; S1 checks |
| 23 pairings, 463 differentiated monomials, `101/362`, `(m,n)` table, connectedness | `PROVED` | `PROVED` (independent exact enumeration) | §1.1; S2 checks |
| Torus-split `c0` histogram `0:1524, 1:622, 2:37`, max `2`, total `2183` (a prior report) | `PROVED-CONDITIONAL` on `(LOC2*)` | `PROVED` combinatorics replicated exactly | §1.1; S2 checks |
| Row-sum Wick bound `|z2|≤15 A0^5 D` sharp linear in `D` (a prior report; a prior report) | `PROVED` | `PROVED`; **a prior report `K_exp` aaC term is 2× too large**; corrected `K_exp` below; diagonal sharp `(15/2)` and `F2` lower `135/32` verified | §1.3; S4 checks; E-266-02 |
| a prior report sharpened `K2^z` | `PROVED` algebra | Valid exact-`N_b` improvement, but displayed "replaced" expression is algebraically identical to old `K2^z`; clarify `d:=d_G` and implicit `N_b^3` factor | E-266-05 |
| Complex-B residual `(A1-C)` / missing `BP_RG2_COMPLEX_B.md` | `PROVED-CONDITIONAL` / `RED FLAG` | `OPEN` from literal print alone; note absent from workspace and cited in O4AB | §2; S3 checks |
| `(LOC2*)⇒(O4c)` on `(W),(H),(A),(TL)`+`(B5')` | `PROVED-CONDITIONAL` | `PROVED-CONDITIONAL` (no new pristine-print proof); `(O4c)` print-only `OPEN` | inherited; no counterexample found |
| Exact 1-plaquette model values `c2^pure=1507/6144`, `L/Q(S_W)=-167/384,1/8`, `S_W²=5/8,0`, `S_W³=S_W⁴=0,0` | `PROVED` local model | `PROVED` (independent exact Fraction re-implementation) | §1.4; plaquette log |
| Scheme covariance `C'=C+B c0-A c1`; C2_UNIFORM displayed formula wrong (a prior report) | `PROVED` erratum | `PROVED` (4/4 tuples + witness); erratum confirmed | §1.5; S5 checks |
| Neutral modes, cycle averages, Jordan `N^{r-1}`, determinant trace sign (prior reports) | `PROVED` finite-dim / `COUNTEREXAMPLE` models | Replicated (`λ=-1` averages `0,3/4,-1/4`; 90° `1`; Jordan ratios `5.2,4.03`; `ΔB=-3/4,-1/4,5/4`) | §1.6; S6 checks |
| `C∞` flat all-orders straddles vs `B_L(13)` (prior reports) | `COUNTEREXAMPLE` model class | `PROVED` rational-certificate replication of both families | §1.6; S6 checks |
| Forcing frontier: `q<1` grow, `q=1`→`1/A`, `q>1`→0; `α≥1` bounded, `α<1` exits; log-osc phase (prior reports) | `PROVED` scaled + `NUMERICAL` | Formula/qualitative replication; finite-`N` α=.5 value `3.58` vs `3.76` is shooting-coordinate convention, not theorem mismatch | §1.7; S7 checks |
| `c2^∞=B_L`, history independence, `B_eff≤B_L`/`=B_L`, `(SI+)`, Smith `E`, L10, mass gap | `OPEN` | **`OPEN`** (all actual-Wilson roots unchanged) | §3 |

---

## 1. Independent certified computations and proofs

All scripts are pure Python 3 stdlib, exact `Fraction` arithmetic unless labelled numeric; outputs are stored in `independent_checks.log` and `plaquette_independent.log`.

### 1.1 Constants, combinatorics, torus histogram (`independent_checks.py` S0,S2)
- Certified rational intervals: Machin π; `A_L(3)∈[0.408146557323,0.408146557324]`, `B_L(3)∈[0.063910560808,0.063910560809]`, `B_L(13)∈[0.149213105997,0.149213105998]`; exact `(11/3)^2(51/121)=17/3`, `B_L/A_L=c_G γ2=c_*/c_G=17/(11π²)`.
- Exact enumeration of perfect matchings + ordered product rule gives `23` pairings, all connected; `463` monomials; `101` same-factor + `362` distinct-factor; distribution `(m,n)=(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375`.
- Independent graph-component enumeration over all `2183=(monomial, error-factor)` pairs gives `c0=0:1524, 1:622, 2:37`, max `2` (matches a prior report), hence inside-ball `ℓ^{4c0_max}=ℓ^8`.

### 1.2 Uniform sharp Cauchy-min constant - resolved `PROVED` (new)
A prior report proved origin constant `1/R` (sharp) and Schwarz-Pick uniform `4/(3R)` on `D_{R/2}` but left the exact uniform constant `OPEN` in `[1/R,4/(3R)]`. It is exactly `4/(3R)`:
- **Upper:** for `A∈D_{R/2}`, `g(w)=∂_1 f(A_1,w)` is bounded by `M` on `|w|<R`, so Schwarz-Pick gives `|g'(w)|≤(M/R)/(1-|w/R|²)≤4M/(3R)`.
- **Extremal:** let `φ_a(w)=(w-a)/(1-\bar a w)` with `a=R/2`, `g(w)=M φ_a(w/R)`, and `f(z_1,z_2)=z_1 g(z_2)`. Then `|∂_1f|=|g|≤M`; `|∂_2f|=|z_1||g'(z_2)|≤(R/2)(4M/(3R))=2M/3≤M` on `D_{R/2}`; and as `z_1→R/2,z_2→R/2`, `|∂_1∂_2f|→4M/(3R)`. Thus `sup_{D_{R/2}} = 4/(3R)` (`PROVED` abstract holomorphic class; exact rational `g'(a)=1/(R(1-1/4))=4/(3R)` checked).
This closes a prior report's `OPEN` bracket and supersedes a prior report's non-sharp `4/r0` on `D_{r0/4}` (same setup `R=r0/2`: `4/(3R)=8/(3r0)<4/r0`).

### 1.3 Exact Wick / `N_b` bounds (`independent_checks.py` S4)
Independent 12-variable Wick recursion reproduced:
- diagonal sharp row-sum model: `z2=(15/2)χ²A0²Γ0³D`, `F2` at `χ=5/4` equals `(135/32)A0²Γ0³D` (matches a prior report);
- **correction:** the `aaC` channel is bounded by `½A0³D` (attained by `C_ij=A0/D`, `a_i=A0`, `v=q=r=0`), not `A0³D` as listed in a prior report's `K_exp` proof item 3. Correct `K_exp = A0Γ0+3A0Γ0²+½A0³+3A0³Γ0+(15/2)A0³Γ0²`, and for `A0≥Γ0≥1` this is `≤15A0^5` (equality in the row-sum class), matching a prior report's `15A0^5D`. A prior report's displayed `(31/2)` comes solely from dropping the `½`. Both are valid upper bounds; the `31/2` is not exact.
- eight deterministic exact random symmetric row-sum instances satisfy both `|z2|≤15A0^5D` and `K_exp D`.

### 1.4 Independent exact one-plaquette SU(2) Wilson tail computation (`plaquette_independent.py`)
Fresh 4-link/12-variable quaternion Taylor expansion, exact mixed background jet (`A0,A1`), Hessian inversion over truncated jets, exact Gaussian Wick moments (`m²=1` regulator). Outputs:
`c2_pure = 1507/6144`; `S_W: L=-167/384, Q=1/8`; `S_W²: L=5/8, Q=0`; `S_W³: L=0, Q=0`; `S_W⁴: L=0, Q=0` - all four independently reproduced (`PLAQUETTE_OK True`, 16 s). This corroborates a prior report's new `S_W³,S_W⁴` invisibility in the stated local model (not 4D Wilson).

### 1.5 Scheme covariance erratum (`independent_checks.py` S5)
Exact Laurent conjugation via truncated series and series reversion: on 4/4 rational tuples `A'=A`, `B'=B`, `C'=C+B c0-A c1`. The displayed formula in `research/C2_UNIFORM.md` line 84 (`C+c1A+c0c1-c2+2c0B-c0²c1`) fails on all 4 tuples; witness `A=2/5,B=C=0,c0=c1=0,c2=1` (`φ(u)=u+1/u²`) gives `C'=0` while the old formula gives `-1`. A prior report's erratum confirmed; `A,B` invariance (and hence `B_eff-B_L` scheme invariance) unaffected.

### 1.6 Neutral modes, determinant sign, flat counterexamples (`independent_checks.py` S6)
- Jordan blocks at `λ=-1`: exact weighted sums grow linearly for `J2` (ratio `5.23` at `N=50/10`) and quadratically for `J3` (ratio `4.025` at `200/100`), confirming `N^{r-1}`.
- `λ=-1` mixed `-V+V²`: averages `0,+3/4,-1/4` at `v0=0,-1/2,1/2` exact; 90° rotation `avg||V||²=1` at `V0=0`, `Q(Vp)=1/2`.
- Determinant trace sign: `K=diag(1,2)` gives `ΔB=-3/4,-1/4,+5/4` for `R2=diag(1,1),diag(1,-1),diag(-3,1)` (PSD favorable; indefinite either sign).
- `C∞` flat straddles: A prior report family `fθ(v)=v/2+1+θe^{-1/v}`, `θ=±1/20`, has rational-certified roots in `(0.04,0.12)` and `(-0.12,-0.04)` (using exact `Fraction` exponential brackets), so `B_eff(+1/20)>B_L(13)>B_eff(-1/20)` with `ℓ=5/8`; a prior report family `f0` fixed `1495/10000>B_L(13)` vs `fθ` fixed `149/1000<B_L(13)`, with `|θφ'|≤0.16119<1/2` on `[0.1489,0.1491]` replicated. Both are valid `COUNTEREXAMPLE`s in the `C∞` model class.

### 1.7 Forcing / log-oscillation / `α` threshold (`independent_checks.py` S7)
- `h=100, A=A_L(3)`: `W(q=1)` increases `0.657,1.048,1.315` at `N=10³,10⁴,10⁵` toward `1/A=2.450`; finite-`N` envelope `(1/A)log(N/H)/log N` matches; `q=1/2` grows.
- Log-oscillatory `q=1/2, ω=1.7, N=10⁵`: `W=3.2560` vs predicted `3.2566` (0.01% relative) - leading `cos(ω log N)(log N)^{1-q}/A` confirmed.
- Scalar tuned `/` exact-shooting model at `A_L(3),B_L(3),h=20,N=4000`: `S_N(α)=3.58,1.21,0.409,0.139` for `α=0.5,1,1.5,2`, confirming the `α≥1` bounded / `α<1` growing dichotomy (a prior report reports `3.759,1.233,0.413,0.139`; the `4.7%` `α=0.5` difference is the `Φ_B`-forward-tuned vs terminal-`h` backward-shooting coordinate convention, not a qualitative mismatch - `NUMERICAL` finite-`N` convention note).

---

## 2. Hostile audit, statement fidelity and errata

**E-266-01 (complex-B printed-source overclaim; `QUOTE`/`PROVED-CONDITIONAL`).** `rg2.txt` explicitly calls `s(Y0)` complex-valued (line 88) and `σ,τ` complex (line 322), and prints Lemma 1 domain `(1.34)` with `𝔘^c_{k+1}(...) × {B: |B|<ε1 g_k^{-1}}` (line 190) without a complex superscript on `B`. Line 136 says `H_k(s(Y0),B)` is analytic in `s(Y0), B` for `|s(Y0)|≤e^{κ1}`, `g_k|B|<ε1`; the proof applies Cauchy in `s`, `σ`, `tΠ`, not explicitly in `B`. Therefore a prior report and a prior report's headline "printed RG2 already carries complex-`B` holomorphy" is an interpretation/complexification reading, not a literal OCR statement. prior reports' `PROVED-CONDITIONAL` reading + strict-print `OPEN` is the faithful label. The cited secondary note `BP_RG2_COMPLEX_B.md` is absent; deleting that citation and absorbing `2C1` into `a'` is textual repair only. `(A1-C)` remains the exact residual if the reading is refused.

**E-266-02 (a prior report `K_exp` aaC factor 2).** See §1.3. Correct `K_exp` has `½A0³`, sharp `≤15A0^5` under row sums; `(31/2)A0³Γ0²` and `15A0^5` differ only by the dropped `½` (both valid). No downstream exponent changes.

**E-266-03 (a prior report uniform Cauchy constant OPEN → PROVED).** See §1.2: exact uniform sharp constant on `D_{R/2}` is `4/(3R)=8/(3r0)`. A prior report's bracket `[1/R,4/(3R)]` closes at the upper endpoint.

**E-266-04 (exact-shooting `r_j` sign; `ERRATUM`).** `research/SHOOTING_ERROR.md` (0.1) writes `β_{j+1}=b_j+c2/u_j+r_j`, but (0.2) and line 133 write `e_N=... -Σ r_j`; telescoping (0.1) gives `e_N=δ_N+Σ c2/u_j+Σ r_j`. A prior report (1.1) copies the sign mismatch. Because bounds are absolute and `Σ|r_j|<∞`, no theorem is affected; fix the sign (or write `-r_j` in the recurrence).

**E-266-05 (a prior report `K2^z` presentation).** In §3.4 `d:=d_G`, and `K2^{z,new}` is a coefficient multiplying `N_b^3`; the exact `N_b`-dependent expression is a genuine improvement (leading `d³C³` coefficient `15/8→1/8`, plus positive lower terms; at `d=1,N_b=1` it equals old). After replacing `1/N_b≤1`, the displayed sum is algebraically identical to the old `K2^z` (so "sharpened" applies only while retaining the exact `1/N_b` terms). Clarify to avoid reading the replaced constant as strictly smaller.

**E-266-06 (finite-`h` forcing tables; convention note).** A prior report uses `h=0.001` and a prior report uses `h=100` with `A=A_L(3)`. Both have `W_N(q=1)→1/A≈2.450`; finite-`N` values differ because `h/A` sets the cutoff `log(N/H)`. No conflict; always state `(h,A_L)` with scaled columns. Also `α=0.5` `S_N` value in a prior report (`3.759`) differs slightly from exact terminal-`h` shooting (`3.583`); state the `Φ_B`-tuning convention when quoting the number.

**Surviving items independently confirmed without erratum:** 23/463 combinatorics and `c0` histogram (prior reports); plaquette tails incl. `S_W³,S_W⁴` invisibility (a prior report); scheme covariance erratum (a prior report vs C2_UNIFORM); neutral-mode cycle averages/Jordan growth/determinant sign (prior reports); both `C∞` flat straddle families (prior reports); forcing frontier and log-oscillation phase (prior reports); `a prior report` `15A0^5D` sharp row-sum bound and `N_b^{3/2}` unconstrained-ball extremal; `a prior report` `p=1` critical threshold and saturated `B_eff=B_L` model algebra (audited algebraically; not separately re-coded); `a prior report` sharp `C_a^#=332/45`, `L_a^#=206/45` and `α` boundary (algebra/qualitative replicated).

---

## 3. OPEN items (exact, unchanged for actual 4D SU(2) Wilson)

1. **Complex-B / holomorphy:** literal-print derivation of complex-`B` and `(A1-C)` from Balaban RG2 without the complexification/B3(b) reading remains `OPEN`; the secondary note is absent. All actual Wilson applications remain `PROVED-CONDITIONAL`.
2. **O4c/LOC2:** `(LOC2*)⇒(O4c)` conditional on `(W),(H),(A),(TL)`+`(B5')`; print-only `(O4c)` `OPEN`/`PROOF SKETCH WITH GAPS`; no counterexample found.
3. **c2/B_L/history:** `c2^∞=B_L`, `B_eff≤B_L`, `B_eff=B_L`, history independence, step homogeneity `(SI+)` (`c_{2,k}≡c_2`), exclusion of visible neutral/unit-circle/Jordan modes in the infinite-dimensional actual Balaban/Smith tail space, and evaluation of actual `R_G,M_0` all `OPEN`. Exact neutral-mode/flat-jet/semigroup results are finite-dimensional/model-class only.
4. **Actual 4D SU(2) Wilson existence, mass gap, Smith `E`, v4 `(P)`, `(I1)/(I2)`, Clay:** `OPEN`. No breakthrough closure.

---

## 4. Reproducibility and files

- `independent_checks.py` → `independent_checks.log`: **39 PASS / 0 FAIL** (S0-S7: constants, Cauchy-min sharp, combinatorics/c0, RG2 audit, exact Wick, scheme covariance, neutral/flat straddles, forcing/alpha).
- `plaquette_independent.py` → `plaquette_independent.log`: **PLAQUETTE_OK True** (`c2_pure=1507/6144`; `S_W..S_W⁴` values).
- Run commands (pure stdlib, no network): `python3 independent_checks.py`; `python3 plaquette_independent.py`.
- Files written only under `the working archive`; no shared-file or `the public repository` edits; public candidate submitted only through `the submission tool --wave the current campaign --slot this report`.

---

## 5. Credits / external inputs

External context audited from the the prior campaign verified survey (`a prior report`) and prior handoffs: the external public October Yang-Mills Lean package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman (no licence; cite only); KITP statements 3-4; Smith Zenodo 24094979 (CC-BY-4.0); Balaban RG2 OCR text (`rg2.txt`, used read-only for literal source audit); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`/`2611.00369v2`, CC-BY-4.0; 3D, not 4D pure YM); `scottnarmstrong/balaban-lean` (Apache-2.0); Francescato 3D SU(2), Aronow-Lopatto, Piazza-Shen, Shen, Nissim, Misumi (arXiv/Hexagon credits as in a prior report). No external theorem supplies complex-`B`, `(O4c)`, `c2^∞=B_L`, `B_eff` or a 4D mass gap; unlicensed material was not copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
