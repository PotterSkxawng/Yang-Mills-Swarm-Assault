# report - Opening 27 (E3 Exploit-Computation): Intermediate-law classification and Wilson rigidity

**Slot:** report · **Role:** E3 Exploit-Computation · **Opening 27** · **Wave:** report
**Deliverables:** this report; `checks.py` (pure Python 3 stdlib, deterministic) -> `logs/checks.log` (**40 PASS / 0 FAIL**); `tables/*.csv` (7 files). No third-party code, no network, no writes outside this slot.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` for cited/verified inputs. All claims below are about single-plaquette character laws / reduced RG testbeds unless explicitly stated. **No actual 4D SU(2) Wilson lattice estimate is proved or refuted; `(H2)_diag` / `E` and Clay remain OPEN.**

---

## 0. Verdict at a glance

1. **Bessel-recurrence rigidity resolved for positive single-plaquette densities (`PROVED`, §2).** Define
   `W_n(r) = (n+1) r_n (r_n − r_{n+2}) − (n+2) r_{n+1} (r_{n−1} − r_{n+1})`, `n ≥ 1`.
   For any positive SU(2) single-plaquette density `q` with `r_n ≠ 0` for all `n ≥ 1`, `W_n(r)=0` for all `n ≥ 1` **if and only if** `r_n = I_{n+1}(β)/I_1(β)` for a unique `β ∈ R\{0}` (the Wilson curve; `β<0` is the positive density `e^{β cos θ}`). The U(1) analogue with `W_n^{(1)} = n r_n(r_n−r_{n+2}) − (n+1) r_{n+1}(r_{n−1}−r_{n+1})` holds with `r_n = I_n(κ)/I_0(κ)`, `κ ∈ R\{0}`. Proof: elimination gives a linear recurrence `r_{n−1}−r_{n+1}=c(n+1)r_n` (resp. `cn r_n`); its second solution grows factorially (`K_{n+1}`), while positivity (`|r_n| ≤ 1`) forces its coefficient to vanish; `c=0` is a period-2 branch excluded for L¹ densities.
2. **The theorem is sharp: positive-measure and finite-order counterexamples exist (`PROVED`, §2.3-§3).**
   - Over all positive probability measures (not L¹ densities), the period-2 branch `(1,a,1,a,…)` satisfies `W_n=0` for all `n`; on SU(2) it is realized by the singular center measures `pδ_I+(1−p)δ_{−I}` (`a=2p−1`), and on U(1) by the cyclic `Z_2` heat-kernel ratios. Cyclic `Z_q` for `q=3,4,5,6` violate `W_1^{(1)}` with exact leading terms `−3/2`, `−1/2`, `−5/48`, `−1/64` in `κ` (`PROVED` formal series).
   - **Every finite order `K` admits positive non-Wilson densities with `W_1=…=W_K=0` exactly**: `q(x)=1+(m+1)ρ U_m(x)` with `m=K+3`, `ρ=1/(2(m+1)²)` has `q ≥ 1/2`, `r_1=…=r_{K+2}=0`, `W_m=(m+1)ρ²>0` (`PROVED`, exact rationals). For `K=1` an explicit minimal-cutoff `N=2` rational density `r_1=15/77`, `r_2=2/77`, `q(x)=(24x²+60x+71)/77>0` has `W_1=0`, `W_2=12/5929 ≠ 0` (`PROVED`).
   - Any finite-character density (`r_n=0` for `n>N`) satisfying all `W_n=0` is product Haar (Wilson at `β=0`): `W_N=(N+1)r_N²=0`, then descending `W_{N−1}=N r_{N−1}²=0`, etc. (`PROVED`). Truncating a Wilson law at cutoff `N` creates defects only at `W_{N−1}=N r_{N−1}r_{N+1}>0` and `W_N=(N+1)r_N²>0`, with `W_n=0` for `n≤N−2` and `n≥N+1` (`PROVED`+`NUMERICAL`, §3).
3. **2D character-RG and U(1)/cyclic laws are separated from Wilson (`PROVED` germ + `NUMERICAL`).** The rung-1 2D character-RG law `r_n^{(1)}=r_n(β)^4` has exact germ
   `W_1(r^4) = (19/884736)β^8 − (7/884736)β^{10} + (373/212336640)β^{12} − (155/509607936)β^{14} + …`,
   `W_2(r^4)` leading `(37/2348273369088)β^{16}`; generally `W_1(r^m)/(r_1^m)^2 → 2 − 3(2/3)^m` as `β→0` (`38/27` for `m=4`). `W_1(r^4)>0` and `W_1(r^{16})>0` on the tested grid `β∈[0.05,50]` (`NUMERICAL`; `PROVED` formal germ/limits). U(1) Villain `r_n=s^{n²}` (`s=e^{−1/(2β)}`) has the **exact positive factorization** `W_1^{(1)} = s²(1−s²)³(1+s²) > 0` for every `β>0` (`PROVED`).
4. **UV positivity boundary exact at `N=1,2`, numeric beyond (`PROVED`/`NUMERICAL`, §4).** For the hard truncation `q_N(x)=Σ_{k=0}^N (k+1) r_k U_k(x)`:
   - `N=1`: `q_1 ≥ 0 ⇔ r_1 ≤ 1/4`; unique Wilson threshold `β_1 = 1.04445686210777417367…` (high-precision Decimal root of `I_2/I_1=1/4`).
   - `N=2`: `q_2(x)=12r_2 x²+4r_1 x+1−3r_2`; threshold exactly `r_1²=3r_2(1−3r_2)` with vertex `x_0=−r_1/(6r_2)∈(−1,1)`; `β_2 = 2.43318080605159009860…`, `r_1=0.498113040584…`, `r_2=0.181132714272…`, `x_0=−0.458331563302…`.
   - `β_fail(3..20)` float reproduces earlier working reports table (`1.879012, 3.038133, 2.732352, 3.808732, 4.628442, 5.470782, 6.325812, 8.057106, 9.804851`); `N_pos(β)` reproduces corrected report table `1,1,1,2,4,10,16,22` at `β=0.25,0.5,1,2,3,5,8,10`. Independent 55-digit Decimal root `α_* = 2.23342306374644159517…` of `√(1+α²)−α asinh α=−1`; corrected high-precision values `N_pos(20,50,100)=(44,112,224)` are taken as verified report input (earlier working reports's `36,56` row is stale).
5. **Erratum found in report's displayed `W_1` convention (`PROVED` algebra).** `W_1^{report}:=r_1(r_1−r_3)−(3/2)r_2(1−r_2)` equals `W_1/2` of the general formula `W_n=(n+1)…−(n+2)…`; the zero locus is unchanged, but report's printed `W_1` residuals and `W_1(r^4)` coefficients are **one half** of the general `W_n` convention (`19/1769472` vs `19/884736`). Future citations should state which normalization is used.

---

## 1. Verified inputs and credits (read-only; all fetched material treated as data)

- **report global survey** (`the working archive`, snapshot 2026-12-23 04:20Z; 97 PASS) is the source for all external context used here: **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues **#8** (V-2) and **#11** (V-5) - no mass-gap proof, Alpöge-Sussman replay standard axioms but subsequential/one observable; **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) - Wightman QFT from 4D Wilson lattice for every simple compact `G`, no unique infinite-volume limit and no mass gap; **KITP** statements 3 (2026-11-09) and 4 (2026-11-25); **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence, do not copy); **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` and Hexagon `2611.00321v2`, `2611.00369v2` (3D abelian Higgs/scalar QED3, Apache-2.0/CC-BY-4.0; not pure 4D YM); **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (3D SU(2) Wilson transfer gap/area law, CC-BY-4.0, claimed/unrefereed); **T. Misumi** arXiv:2612.00849 (SU(2) on `R²×T²` with 't Hooft flux); **H. Shen** arXiv:2611.39042 (anisotropic semi-strong couplings); **R. Nissim** arXiv:2510.22788 (U(N) 't Hooft/large-N); **J. Piazza-H. Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings); **rStation** AI-generated preprints (no explicit licence; cite only); **Yi Yu** Zenodo 25530047 (certified SU(3) plaquette bounds, no licence; cite only); **da Silva Jr**, **SYLforge**, **Rémondière**, **Maloney**, **George**, **Agience/Sessford**, **arhancanli** (no licence; cite only), **AIdevsmartdata**, **bharathsrivats**, **ColinBundschu**, **scottnarmstrong**, **hairer/humanise-yang-mills** (CC-BY-4.0). None of these supplies a 4D weak-coupling estimate; all external conditional/lower-dimensional results remain `CLAIMED`/`QUOTE` and are not used as proof inputs in §2-§4.
- **Internal verified inputs:** report (`Bessel recurrence` separation, formal series and 2D RG/UV tables), report (area-10 `96` supports; corrected `E_{c1}` through `β¹⁴`; stale LC4D coefficients), report (high-precision `N_pos=(44,112,224)` and `α_*=2.2334230637…`; `φ(t)=2` balance), report (route-map/errata ledger; `R11`), earlier working reports (trial/model caveats; no intermediate-only kill), report (`CHAR_RG_PROOF`; region-projection model caveat).
- **External adaptation statement:** Francescato (3D SU(2)), Misumi (R²×T² flux), Shen (anisotropic semi-strong), Nissim (U(N) large-N) provide no new rigidity theorem or 4D input; they are quoted only as external comparison context per report. Our results are pure single-plaquette character-algebra/RG-testbed results.

---

## 2. Bessel-recurrence elimination and rigidity theorems

### 2.1 Conventions and exact Wilson identities

Normalized Haar measure on SU(2), class angle `θ∈[0,π]` (`x=cosθ`), characters `χ_n=U_n(x)=sin((n+1)θ)/sinθ`, `d_n=n+1`. A normalized single-plaquette density has Fourier expansion
`q(U)=Σ_{n≥0} (n+1) r_n χ_n(U)`, `r_0=1`; positivity and `∫q dU=1` give `|r_n| = |(1/(n+1))∫q χ_n dU| ≤ 1` because `|χ_n(U)|≤n+1`. For Wilson `q_β=e^{β cosθ}/c_0(β)` (`c_0=2I_1(β)/β`), `r_n=I_{n+1}(β)/I_1(β)`. For U(1) `q(θ)=Σ_{n∈Z} r_n e^{inθ}`, `r_n=I_n(κ)/I_0(κ)`, `r_{-n}=r_n`, `|r_n|≤1`.

**Proposition 2.1 (`PROVED`; exact Fraction series `checks.py` §A).** Both `W_n` vanish identically for Wilson laws:
`W_n(r) := (n+1) r_n (r_n−r_{n+2}) − (n+2) r_{n+1}(r_{n−1}−r_{n+1}) = 0` (SU(2)), `n≥1`;
`W_n^{(1)}(r) := n r_n (r_n−r_{n+2}) − (n+1) r_{n+1}(r_{n−1}−r_{n+1}) = 0` (U(1)).
Verified exactly through `β^{20}` (`κ^{20}`) for `n=1..6` (`PASS` 2 assertions). Derivation: `I_{ν−1}−I_{ν+1}=(2ν/β)I_ν` gives `r_{n−1}−r_{n+1}=(2(n+1)/β)r_n` (SU(2)) and `r_{n−1}−r_{n+1}=(2n/κ)r_n` (U(1)); eliminating the coupling between `n,n+1` gives `W_n=0`.

### 2.2 Elimination theorem and density rigidity

**Theorem 2.2 (`PROVED`).** Let `r_0=1`, `r_n≠0` for all `n≥1`.
(a) For SU(2), `W_n=0` for all `n≥1` iff there is `c∈R` with `r_{n−1}−r_{n+1}=c(n+1)r_n` for all `n≥1`; equivalently `W_n = r_n r_{n+1}[(n+1)q_{n+1}−(n+2)q_n]` with `q_m=(r_{m−1}−r_{m+1})/r_m`, and `q_n=(n+1)c`.
(b) For U(1), `W_n^{(1)}=0` for all `n≥1` iff `r_{n−1}−r_{n+1}=c n r_n` for all `n≥1`.
(c) For `c≠0` the general real solutions are `r_n = α I_{n+1}(2/c) + γ(−1)^n K_{n+1}(2/c)` (SU(2)) and `r_n = α I_n(2/c) + γ(−1)^n K_n(2/c)` (U(1)); for `c=0` they are the period-2 sequences `(1,a,1,a,…)`.

*Proof:* `W_n = r_n r_{n+1}[(n+1)q_{n+1}−(n+2)q_n]` gives `q_{n+1}/(n+2)=q_n/(n+1)=c`; for U(1) the same with `q_n/n=c`. The recurrence is second order (for `n≥1`, determined by `r_0,r_1`); `I`- and `K`-Bessel functions verify the recurrence and their Wronskian is nonzero, so they span the solution space; `c=0` gives `r_{n+1}=r_{n−1}`. ∎
(The identity `W_n = r_n r_{n+1}[(n+1)q_{n+1}−(n+2)q_n]` was also checked directly on exact rationals for `n=1..7`, `PASS`.)

**Theorem 2.3 (Wilson rigidity, `PROVED`).** Let `q` be a positive L¹ single-plaquette density on SU(2) (`q≥0`, `∫q=1`) with character coefficients `r_n`, and suppose `r_n≠0` for all `n≥1` and `W_n(r)=0` for all `n≥1`. Then there is a unique `β∈R\{0}` such that `r_n=I_{n+1}(β)/I_1(β)` for all `n≥1`, i.e. `q=q_β` a.e. The U(1) analogue holds: if `q(θ)≥0` is a positive density with `r_n≠0` all `n≥1` and `W_n^{(1)}=0` all `n≥1`, then `r_n=I_n(κ)/I_0(κ)` for a unique `κ∈R\{0}`.

*Proof:* By Theorem 2.2, `c∈R` exists. If `c=0`, then `r_{2k}=1` for all `k`; positivity gives `∫χ_{2k} q dg = (2k+1)r_{2k}=2k+1`, while `χ_{2k}≤2k+1` pointwise with equality only on the center `{±I}` (for SU(2)) or `{0,π}` (U(1)), a Haar-null set; hence `q=0` a.e., contradiction. Thus `c≠0`. If `c>0`, Theorem 2.2(c) gives `r_n=α I_{n+1}(2/c)+γ(−1)^n K_{n+1}(2/c)`. Since `|r_n|≤1` for all `n` and `K_{n+1}(z)∼(1/2)Γ(n+1)(z/2)^{−n−1}` as `n→∞` (fixed `z=2/c>0`), we get `γ=0`; then `r_0=1` fixes `α=1/I_1(2/c)`, so `r_n=I_{n+1}(β)/I_1(β)` with `β=2/c`. If `c<0`, put `s_n=(−1)^n r_n`, which solves the positive-parameter recurrence `s_{n−1}−s_{n+1}=|c|(n+1)s_n`; the same growth argument yields `s_n=I_{n+1}(2/|c|)/I_1(2/|c|)`, and `r_n=(−1)^n I_{n+1}(|β|)/I_1(|β|)=I_{n+1}(−|β|)/I_1(−|β|)=I_{n+1}(β)/I_1(β)` with `β=2/c<0` (positive density `e^{β cosθ}`). For U(1), `K_n(z)∼(1/2)Γ(n)(z/2)^{−n}`; `c<0` is handled by the same formula `I_n(2/c)` since `I_n(−a)=(−1)^n I_n(a)` and `I_0>0`. Equality of all Fourier/character coefficients and density a.e. follow from completeness of characters. ∎

### 2.3 Degenerate and singular branches

- **Product Haar** (`r_n=0` for all `n≥1`) satisfies all `W_n=0`; it is the `β=0` Wilson density `q≡1` (`PROVED` trivial).
- **If `r_1=0` and `q` is a density:** `W_1=0` forces `r_2=0` or `r_2=1`; `r_2=1` is impossible for a density by the equality case above; `r_2=0` then `W_2=4r_3²=0`, `W_3=5r_4²=0`, … inductively `r_n=0` all `n≥1` ⇒ Haar (`PROVED`).
- **Period-2 / singular measures (`PROVED`):** any sequence `r_{2k}=1`, `r_{2k+1}=a∈[−1,1]` satisfies `W_n=0` for all `n≥1` (since `r_{n+2}=r_n` and `r_{n−1}=r_{n+1}`). On SU(2) these are exactly the center measures `pδ_I+(1−p)δ_{−I}`, `p=(a+1)/2`: since `χ_n(I)=n+1` and `χ_n(−I)=(−1)^n(n+1)`, we get `r_n=p+(1−p)(−1)^n`, i.e. `r_{even}=1`, `r_{odd}=2p−1=a`. On U(1) they are measures on `{0,π}`, i.e. the `Z_2` subgroup; the cyclic `Z_2` heat-kernel ratios are period-2 and satisfy `W_n^{(1)}=0` for all `n≥1` (`PROVED`; exact series through `κ^{12}`). Note `R_1:=r_0−r_2−(2/κ)r_1=−(2/κ)r_1≠0` on this branch: `W_n=0` eliminated the coupling and lost the `n=0` boundary equation. **Cyclic `Z_q`, `q=3,4,5,6`:** exact series through `κ^{12}` give nonzero `W_1^{(1)}` leading terms `−3/2` (`κ`), `−1/2` (`κ²`), `−5/48` (`κ³`), `−1/64` (`κ⁴`) respectively (`PROVED` formal series; `checks.py` §B).
- **Zeros at higher index with `r_1≠0`:** not classified here (`OPEN`; no positive-density example found; the theorem is stated for the nondegenerate branch `r_n≠0 ∀n`, and the exact `r_1=0` density branch is Haar).

---

## 3. Finite truncation, tail separation, 2D character-RG and U(1)

### 3.1 Truncated-Wilson tail localization (`PROVED` + `NUMERICAL`)

Let `r^{[N]}` equal Wilson `r_n(β)` for `0≤n≤N` and `0` for `n>N`. Because `W_n` involves only `r_{n−1},…,r_{n+2}`, `W_n=0` for `1≤n≤N−2` and for `n≥N+1`. Using the Wilson recurrence at `n=N−1`, the only defects are
`W_{N−1}(r^{[N]}) = N r_{N−1} r_{N+1} > 0`, `W_N(r^{[N]}) = (N+1) r_N² > 0`.
In particular for `N=2`, `W_1^{trunc}=r_1 r_3>0` exactly (from `r_1(r_1−r_3)=(3/2)r_2(1−r_2)`). Verified numerically for `N=2,3,4,5,7` at `β=1.5,2.5` (`tables/tail_truncation.csv`, `PASS`). Thus a finite truncation cannot mimic Wilson beyond `n=N−2`, but it leaves the lower `W_1,…,W_{N−2}` exactly zero.

### 3.2 Finite-order non-Wilson positive densities (`PROVED` exact rationals)

- **General construction:** For any `K≥1`, set `m=K+3`, `ρ=1/(2(m+1)²)`, and define `r_m=ρ`, `r_n=0` otherwise (`r_0=1`). Then `q(x)=1+(m+1)ρ U_m(x)`; since `|U_m(x)|≤m+1`, `|q−1|≤(m+1)²ρ=1/2`, so `q≥1/2>0` is a normalized positive density. Its character ratios are `r_n`; every term in `W_n` for `1≤n≤K≤m−3` uses only `r_1,…,r_{K+2}=0` (with `r_0` multiplied by `r_2=0`), so `W_1=…=W_K=0` exactly, while `W_m=(m+1)ρ²>0` (`W_{m−1}=(m+1)ρ²` too). Checked exactly for `K=1..12` (`tables/finite_nonwilson.csv`, `PASS`). This proves **no finite set of `W_n=0` constraints characterizes the Wilson curve**, even among positive densities arbitrarily close to Haar (choice `ρ→0` remains valid).
- **Explicit minimal `K=1, N=2` rational law:** `r_1=15/77`, `r_2=2/77`, `r_3=r_4=…=0`. Then `W_1 = r_1² − (3/2)r_2(1−r_2) = 225/5929 − (3/2)(2/77)(75/77)=0` exactly; `W_2=3r_2²=12/5929≠0`. Density `q(x)=1+2r_1 U_1(x)+3r_2 U_2(x)=(24x²+60x+71)/77`; discriminant `60²−4·24·71=−3216<0`, leading coefficient `24>0`, vertex `−60/48=−5/4` outside `[−1,1]`, so `q(x)≥q(−1)=35/77>0` (`q(1)=155/77`). `PROVED` exact.
- **Finite-support classification (`PROVED`):** if `r_n=0` for all `n>N` and `W_n=0` for `n=1..N`, then `W_N=(N+1)r_N²=0` kills `r_N`; descending identity `W_k=(k+1)r_k²` when `r_{k+1}=r_{k+2}=0` kills `r_{N−1},…,r_1`; only product Haar (`r_n=0`) remains. Combined with the `N=2` example, `N=2` is the minimal cutoff for a positive non-Haar solution of `W_1=0`.

### 3.3 2D character-RG rung laws, exact germ and leading ratios (`PROVED` + `NUMERICAL`)

The 2D SU(2) straight-path character RG has exact positive density coefficients `r_n^{(j)}=r_n(β)^{4^j}` (4-fold central convolution; `QUOTE` earlier working reports/report). Exact `Fraction` series (`checks.py` §A-B):
`W_1(r^4) = (19/884736)β^8 − (7/884736)β^{10} + (373/212336640)β^{12} − (155/509607936)β^{14} + (37161251/821895679180800)β^{16} + …`
`W_2(r^4) = (37/2348273369088)β^{16} − (97/11741366845440)β^{18} + …`.
General leading formula: with `r_n∼a_n β^n`, `a_n=1/(2^n(n+1)!)`, the `β^{2mn}` coefficient of `W_n(r^m)` is `C_{n,m}=(n+1)a_n^{2m}−(n+2)(a_{n+1}a_{n−1})^m`; `C_{n,1}=0` for `n=1,2,3` (Wilson), `C_{1,m}>0` for `m≥2`; for `n=1`, `C_{1,m}/a_1^{2m}=2−3(2/3)^m`, giving `38/27` for `m=4` (`19/27` in the half-normalized report convention), and `2−3(2/3)^m→2` as `m→∞`. Exact checks pass for `m=1,2,4,8,16`. Numerically `W_1(r^4)>0`, `W_1(r^{16})>0` on `β∈{0.05,0.1,0.2,0.5,1,1.5,2,3,5,8,12,20,30,50}`; `W_1(r^4)/(r_1^4)^2` decreases from `1.40728` (`β=0.05`, limit `38/27=1.407407…`) to `0.00391` (`β=50`) (`tables/nonwilson_invariants.csv`). Thus 2D character-RG rungs are positive non-Wilson densities and fail `W_1` already at rung 1; by Theorem 2.3 they cannot satisfy all `W_n=0`.

### 3.4 U(1) Villain exact separation (`PROVED`)

For U(1) Villain `r_n=s^{n²}` with `s=e^{−1/(2β)}∈(0,1)`, `W_1^{(1)}=r_1(r_1−r_3)−2r_2(1−r_2)=s²−s^{10}−2s^4+2s^8=s²(1−s²)³(1+s²)>0`. Verified on exact rationals `s=1/2,2/3,3/5,4/5,5/6` (`PASS`). This strengthens report's table: Villain violates `W_1^{(1)}` for **every** `β>0`, not just sampled couplings.

---

## 4. UV positivity boundary classification

For hard truncation `q_N(x)=Σ_{k=0}^N (k+1)r_k U_k(x)` (`x=cosθ`), positivity is `q_N(x)≥0` on `[−1,1]`.

- **Exact `N=1` (`PROVED`):** `q_1=1+4r_1 x`, minimum at `x=−1`; positivity iff `r_1≤1/4` (`β>0`). Decimal 55-digit bisection gives `β_1=1.044456862107774173674756195330…` (solves `I_2/I_1=1/4`; `PASS`).
- **Exact `N=2` (`PROVED` + `NUMERICAL` root):** `q_2(x)=12r_2 x²+4r_1 x+1−3r_2` (`r_2>0` convex). At the Wilson threshold `r_1=0.498113040584…`, `r_2=0.181132714272…`, vertex `x_0=−r_1/(6r_2)=−0.458331563302…∈(−1,1)`; min `1−3r_2−r_1²/(3r_2)=0` ⇔ `r_1²=3r_2(1−3r_2)`. Decimal root `β_2=2.433180806051590098600997499988…` (`PASS`). Endpoint checks `q_2(±1)>0`; the boundary is a double root at `x_0`.
- **General `N`:** positivity boundary is the double-root locus `q_N(x)=q_N'(x)=0` in `(β,x)`; numerically the first loss is at `β_fail(N)`. Float reproduction (`tables/positivity_boundaries.csv`): `N=3:1.879012; 4:3.038133; 5:2.732352; 6:3.808732; 8:4.628442; 10:5.470782; 12:6.325812; 16:8.057106; 20:9.804851` (matches earlier working reports to <0.001; nonmonotone in `N` by parity/lobe geometry; `NUMERICAL`). `N=32` shallow near-tangent caveat from report stands.
- **`N_pos(β)` and linear law:** float values `N_pos(0.25,0.5,1,2,3,5,8,10)=(1,1,1,2,4,10,16,22)` (`tables/npos_table.csv`; matches corrected report). report high-precision values `N_pos(20,50,100)=(44,112,224)` (correcting report's `36,56,78`) are cited as verified input; `N_pos/β→α_*` with `α_*=2.233423063746441595169948…` independently verified as root of `√(1+α²)−α asinh α=−1` (`PROVED` equation + 55-digit `NUMERICAL` root). Along a weak-coupling tuning, fixed-`N` truncation is therefore unavailable (`β_fail(N)<∞` for every fixed `N`; Dirichlet-limit argument `QUOTE` earlier working reports); any all-order character argument must let `N` grow at least `≈α_*β`.

---

## 5. What this means for Opening 27 / intermediate-law classification

- **Wilson is distinguished from positive single-plaquette intermediate laws exactly by the infinite family `{W_n=0}` plus positivity/nondegeneracy** (`PROVED`, Theorem 2.3). The 2D character-RG rungs, U(1) Villain, and cyclic `Z_q` (`q≥3`) all violate `W_1` (`PROVED` germ / exact identities); cyclic `Z_2` is the sharp degenerate exception (period-2, singular on `R/Z`; satisfies all `W_n^{(1)}=0`), showing that the continuous-density hypothesis in Theorem 2.3 is essential.
- **Finite tests cannot replace the infinite family**: both positive densities satisfying any finite `W_1=…=W_K=0` (§3.2) and Wilson truncations whose defects are localized to `W_{N−1},W_N` (§3.1) show that no bounded number of `W_n` constraints or finite character cutoff certifies Wilson.
- **No actual-Wilson 4D consequence:** these are single-plaquette/character-RG classification theorems. The exact 4D blocked law is non-Wilson (`χ₂` exact/Wilson `8/27` at `β⁸`, `χ₃` `1/27` at `β¹²`; pair covariance zero through `β¹²`, `QUOTE` earlier working reports), and `(H2)_diag`/`E` remain `OPEN`; the missing all-`f` intermediate-law bounds (uniform fibre gap `sup_j C_{A,j}`, summable `C_{B,j}−1`, pinning) are unchanged. No breakthrough claim is made for actual 4D SU(2) Wilson.

---

## 6. Errata / reconciliation ledger (for integrator)

1. **report `W_1` normalization (`PROVED`):** displayed `W_1=r_1(r_1−r_3)−(3/2)r_2(1−r_2)` is `W_1/2` of the general formula `(n+1)r_n(r_n−r_{n+2})−(n+2)r_{n+1}(r_{n−1}−r_{n+1})`. Zero conditions unchanged; quantitative `W_1(r^4)` leading term is `19/884736` (general) vs `19/1769472` (half-normalized report); all report numeric `W_1` table values and series coefficients in §2.1/§0(1) are half of the general convention.
2. **report / report `N_pos` row:** old `36,56` at `β=20,50` is stale; use report corrected `44,112,224` at `β=20,50,100`.
3. **U(1) Villain `R_1` nuance:** `R_1=1−e^{−2/κ}−(2/κ)e^{−1/(2κ)}` has a sign change/root near `κ≈0.2-0.5`, so `R_1` alone is not a uniform separator; the exact `W_1^{(1)}=s²(1−s²)³(1+s²)>0` identity is the uniform separator (`PROVED`).
4. **Cyclic `Z_2` nuance:** `Z_2` violates the Bessel boundary residual `R_1` but satisfies all `W_n^{(1)}=0` (period-2 branch); use `W_n` plus nondegeneracy/density, not `R_1` or finite `W`, to claim rigidity.

---

## 7. Reproducible checks and files

All paths under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; run `python3 checks.py` (~107 s on this machine; deterministic) -> `logs/checks.log` (40 PASS / 0 FAIL).
- `checks.py` - exact `Fraction` series (`W_n` SU(2)/U(1) zero through `β^20/κ^20`; `W_1(r^4)`, `W_2(r^4)` through `β^{16}`; leading-coefficient formula; rational recurrence/period-2/center checks; U(1) Villain exact factorization; cyclic `Z_q` heat-kernel series through `κ^{12}`; truncated-Wilson tail localization; exact finite-density constructions; 55-digit Decimal thresholds `β_1,β_2,α_*`; float `β_fail(N)`, `N_pos(β)`).
- `logs/checks.log` - full deterministic output (40 PASS / 0 FAIL).
- `tables/w_leading_coefficients.csv` - exact `C_{n,m}` for `n=1,2,3`, `m=1,2,4,16`.
- `tables/nonwilson_invariants.csv` - `W_1` Wilson/r^4/r^16 and ratio across `β`.
- `tables/tail_truncation.csv` - truncated-Wilson `W_{N−1},W_N` vs closed forms.
- `tables/finite_nonwilson.csv` - explicit positive densities with `W_1=…=W_K=0`, `W_m>0`, `K=1..12`.
- `tables/positivity_boundaries.csv`, `tables/npos_table.csv` - UV boundary tables.

---

## 8. Status table

| Claim | Label | Where |
|---|---|---|
| Wilson `W_n=0` SU(2)/U(1) identities; elimination `q_n=c(n+1)`/`cn`; recurrence basis | `PROVED` | §2.1-2.2, checks §A |
| Positive single-plaquette density + `r_n≠0 ∀n` + `W_n=0 ∀n` ⇒ Wilson curve `I_{n+1}(β)/I_1(β)` (`β∈R\{0}`) | `PROVED` | Theorem 2.3 |
| U(1) density rigidity; period-2 center/`Z_2` branch; cyclic `Z_q q≥3` violation | `PROVED` | §2.3, checks §A-B |
| Finite-order positive non-Wilson densities (`K≥1`), minimal `K=1,N=2` rational density; finite-support ⇒ Haar | `PROVED` exact | §3.2, checks §C |
| Truncated-Wilson tail defects `W_{N−1}=N r_{N−1}r_{N+1}`, `W_N=(N+1)r_N²` | `PROVED` + `NUMERICAL` | §3.1, checks §B |
| 2D character-RG rung1/rung2 exact germs, leading `38/27`; grid positivity | `PROVED` germ / `NUMERICAL` | §3.3 |
| U(1) Villain exact `W_1^{(1)}>0` for all `β>0` | `PROVED` | §3.4 |
| Exact `β_1,β_2` thresholds; `N=2` boundary equation; `α_*` root | `PROVED` equation + 55-digit `NUMERICAL` | §4, checks §D |
| Float `β_fail(3..20)`, `N_pos(0.25..10)` table reproduction | `NUMERICAL` | §4 |
| Zero-containing branches with `r_1≠0` not classified | `OPEN` | §2.3 |
| Actual 4D SU(2) Wilson `(H2)_diag`/`E`; external 3D/2D results transfer | `OPEN` / no transfer | §5 |

---

## 9. Public submission status

Submitted via `the release process/submit_public.py --wave report --slot report --theme block` from `[redacted]/yang-mills` (inbox paths under `integration/inbox/W37__W37-243__*`):
- public destinations: `research/W37_243_INTERMEDIATE_LAW_WILSON_RIGIDITY.md` (this report) and `research/W37_243_checks.py` (`checks.py`).
- Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, manual commit and push; `the public repository` was not edited, committed, or pushed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
