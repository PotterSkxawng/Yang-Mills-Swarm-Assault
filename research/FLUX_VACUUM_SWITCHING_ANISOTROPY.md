# Flux-vacuum thermal switching without entrywise positivity, sharp rank thresholds, and the general anisotropic free-rotor phase boundary

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | **Theorem 1 (`PROVED`, finite-N actual 4D SU(2) Wilson, all anisotropic rectangular tori).** For every finite spatial torus (any shape/aspect/anisotropy), coupling and integer Euclidean time `T>=1`, every spatial-centre-twist partition function `Z_k(T)` is strictly positive as a positive-weight integral, so `r_k(T)=Z_k(T)/Z(T)>0` unconditionally and `p_0(T)-p_e(T)=1/4 sum_{k:k.e=1} r_k(T)>0` for every `e!=0`; under `X(T)<=c=1/8192` the shape-independent margin is `p_0-p_e >= r_min=(1-delta)/(1+delta)=0.9997558742755549...`. The earlier conditional-on-`r_k>0` label is here upgraded to unconditional finite-N. **Theorem 2 (`PROVED`, finite PSD centre-graded transfer algebra).** (i) If every flux sector of a PSD centre-graded operator has rank 1, then `Z_e(T)=lambda_e^T` (`0<=lambda_e<=1`, `lambda_0=1`), the complete sector ordering is independent of `T`, no switching of any kind occurs, and zero flux dominates for all `T`. (ii) Rank 2 in some sector is necessary and sufficient; any switching among 8 sectors needs total sector rank `>=9` (attained by the earlier rank-asymmetric witness), and for an equal-rank group-circulant kernel with centre `Z_2^3` the total dimension is at least `16`, attained on `Z_2^4`. **Theorem 3 (`COUNTEREXAMPLE`, finite PSD symmetric equal-rank group-circulant class, not entrywise positive).** On `G=Z_2^4` there is an exact rational symmetric **strictly positive definite** (all 16 Fourier eigenvalues `>=1/100`), full-`Z_2^3`-centre-invariant group-circulant kernel with all 8 sectors rank 2 and trivial affine symmetry (modulo translations), yet with **genuine thermal flux-vacuum switching**: `p_{001}(1)=4/9 > p_0(1)=17/45` (margin `1/15`), while `p_0(T)>p_e(T)` for every `e!=0` and every integer `T>=2`. Zero flux has the unique lowest gap (`E_{0,0}=0`, next `E_{1,0}=log(5/3)`), so `T=1` is a thermal/gap inversion; twists `r_1(1)=-13/225`, `r_3=r_5=r_7=-47/675` are negative. Reflection positivity + centre symmetry + equal ranks + positive definiteness do **not** forbid flux-vacuum switching; entrywise positivity (equivalently here positivity of all twists) is the indispensable extra hypothesis. **Audit (`CONFIRMED`, robustness).** The earlier strictly entrywise-positive equal-rank witness is reproduced exactly (minimum kernel entry `233/4000`; `Z_1(1)-Z_2(1)=1/500`, `Z_1(2)-Z_2(2)=7/500000`, `Z_2(3)-Z_1(3)=29/3125000`); enumerating all `|GL(4,2)|=20160` dual automorphisms gives eigenvalue stabilizer size 1, so its affine symmetry group is exactly the 16 translations and its `1->2` crossing is genuinely thermal, not symmetry-protected. **Theorem 4 (general anisotropic reduced free-rotor phase boundary; `PROVED` asymptotics + `NUMERICAL` certified brackets).** For a sorted rectangular shape `L=(1,s,t)`, `1<=s<=t`, the reduced sector-scalar threshold is `F_{s,t}(x)=prod_j theta_3(4 kappa_j)(R(kappa_min)-1)`, `kappa=(x/(st), xs/t, xt/s)`, `kappa_min=x/(st)`; zero flux is the cheapest threshold iff `F>1`. `F->+infinity` as `x->0` for every shape. For `s>1` (two shortest sides unequal), `F-1 = -2 e^{-4 kappa_1}(1+o(1)) < 0` as `x->infinity`, so every generic anisotropic shape has at least one genuine thermal flux-vacuum crossing. For `s=1` (two equal shortest sides), the inherited phase diagram gives no crossing iff `t<=sqrt(2)`, one crossing if `t>sqrt(2)`. Hence the all-coupling zero-flux-safe shape island is exactly `{s=1, 1<=t<=sqrt(2)}`; generic anisotropy always loses zero-flux threshold dominance at weak coupling. Certified sign scans and bisection show exactly one grid crossing for 9 test shapes; root uniqueness remains `NUMERICAL`. |
| **Scope** | Theorem 1 is actual finite-N 4D SU(2) Wilson on anisotropic rectangular spatial tori. Theorems 2-3 and the witness audit are finite-dimensional reflection-positive/PSD transfer algebra and symmetric group-circulant kernels on `Z_2^4`; they are **not** actual 4D SU(2) Wilson dynamics. Theorem 4 is the reduced anisotropic free-rotor sector-scalar threshold model, **not** actual Wilson and not sector-probability switching. Actual principal-box anisotropic values `z_N(s), r_{k,N}(s), E_{e,0}`, actual nonzero-sector switching and continuum limits remain **OPEN**. |
| **Exact constants** | `c=1/8192`; `delta=e^c-1=1.22077763383771076278...e-4`; `r_min=(1-delta)/(1+delta)=0.9997558742755549...`. New witness eigenvalue pairs `(lambda_{e,+},lambda_{e,-})`: `e=0:(1,1/50)`, `e=1:(3/5,3/5)`, and for `e=2..7`: `(9/100,1/100)`, `(2/25,3/250)`, `(7/100,7/500)`, `(3/50,2/125)`, `(1/20,9/500)`, `(1/25,1/50)`; kernel entries `k(g)` have `min=-47/4000` and exactly 4 negatives; `Z_0(1)=51/50`, `Z_1(1)=6/5`; `p(1)=(17/45,4/9,1/27,23/675,7/225,19/675,17/675,1/45)`; `r(1)=( -13/225, 103/135, -47/675, 59/75, -47/675, 499/675, -47/675)`; for `T>=2`, `Z_0(T)>=1`, `Z_1(T)<=18/25`, `Z_e(T)<=81/5000` (`e>=2`). Free-rotor roots (bisection): `(s,t)=(1,1.5): x=0.6109248493`; `(1,2): x=0.3012530401`; `(1.1,1.1): x=0.9708906831`; `(1.5,1.5): x=0.2398330731`; `(2,2): x=0.1249722766`; `(2,5): x=0.0486838389`. |
| **Files** | `REPORT.md`, `checks.py` (pure Python 3 standard library: `fractions`, `decimal`, `random`, `itertools`; deterministic, read-only-free, no file reads), `checks.log` (**61 PASS / 0 FAIL**). |
| **One-line public summary** | Finite-N Wilson zero-flux dominance on arbitrary anisotropic boxes becomes unconditional; in reflection-positive transfer algebra rank 2 is the sharp threshold and an exact equal-rank symmetric convolution kernel exhibits genuine thermal flux-vacuum switching once entrywise positivity is dropped; the general anisotropic free-rotor safe island is exactly two equal shortest sides with aspect ratio at most `sqrt(2)`. |
| **Opening exploited** | The earlier strictly positive equal-rank convolution-kernel switching witness and rank-1 obstruction; the earlier anisotropic free-rotor phase diagram on `L=(1,1,r)` with its limiting island `[1,sqrt(2)]`; the rank-asymmetric reflection-positive block switching witness; the anisotropic flux/twist sector calculus and `2+1D Z2` anisotropic transfer audit. |
| **Ledger item moved** | The campaign item "Anisotropic principal boxes and flux-vacuum switching; separate symmetry-protected from genuine thermal switching" moves from (a) finite-N Wilson no-switch conditional on twist positivity and (b) a strictly-positive equal-rank witness with rank-1 obstruction, to: unconditional finite-N actual-Wilson no-switch on all anisotropic boxes; a sharp rank/symmetry classification with an explicit **PSD equal-rank flux-vacuum thermal-switching counterexample** locating entrywise positivity as the exact missing hypothesis; an affine-automorphism audit of the minimal 16-state equal-rank switching witness; and the complete general-shape anisotropy criterion localising the all-coupling zero-flux-safe island to `{s=1, 1<=t<=sqrt(2)}`. Actual 4D SU(2) Wilson anisotropic dynamics remains `OPEN`. |

---

## 1. Actual finite-N Wilson on anisotropic boxes: unconditional zero-flux dominance

Let `Lambda_N` be any finite rectangular spatial 3-torus with arbitrary side lengths/aspects and anisotropic plaquette couplings, `beta>0`, `T>=1` an integer Euclidean-time extent, and `K=Z_2^3` the centre-flux group with characters `chi_e(k)=(-1)^{e.k}`. Let `Z_e(T)>=0` be the centre-sector traces of the normalized Wilson transfer operator `R`: `Z(T)=sum_e Z_e(T)`, `p_e(T)=Z_e(T)/Z(T)`, `Z_k(T)=Tr(C_k R^T)`, `r_k(T)=Z_k(T)/Z(T)=sum_e chi_e(k)p_e(T)`, and `X(T)=log Z(T)`.

**Theorem 1 (`PROVED`, finite-N actual Wilson, anisotropic).** For every finite-N Wilson box as above, every `k in K` and every integer `T>=1`,
\[
Z_k(T)>0,\qquad r_k(T)>0,\qquad
p_0(T)-p_e(T)=\frac14\sum_{k:\,k.e=1} r_k(T)>0\quad(e\ne0).
\]
Under `X(T)<=c=1/8192`, for all `e!=0` and all shapes,
\[
p_0(T)-p_e(T)\ge r_{\min}=\frac{1-\delta}{1+\delta}=0.9997558742755549\ldots,
\qquad \delta=e^c-1.
\]

**Proof.** Identify `Z_k(T)` with the Wilson partition function on the Euclidean `Lambda_N x` time-`T` torus with spatial centre-twist `k` along the spatial cycles selected by `k`. After fixing the twist by a boundary gauge transformation, `Z_k(T)` is an integral over compact link variables of `exp(-S_W[U])` with real Wilson action `S_W`; the integrand is strictly positive everywhere and the measure is positive, so `Z_k(T)>0`. (Equivalently in the transfer-matrix basis, `C_k` is a permutation and `R^T` is entrywise positive, so every diagonal matrix element of `C_k R^T` is positive.) The Walsh identity `p_0-p_e=(1/4) sum_{k:k.e=1}r_k` is exact finite-group Fourier inversion. Under `X(T)=log(1+z)+log(1+q)<=c` one has `p_flux<=delta/(1+delta)` and `r_k=1-2 sum_{e:k.e=1}p_e >= 1-2 p_flux >= r_min`; four terms in the Walsh identity give the margin. **QED.**

The earlier report labelled this statement `PROVED-CONDITIONAL` on `r_k>0` (citing a lemma lineage). Theorem 1 removes that hypothesis: strict twist positivity is a theorem for every finite anisotropic Wilson box, at every integer `T`, not an extra dynamical assumption. What remains `OPEN` is actual control of `z_N(s)` and the twist defects uniformly along the moving principal-box continuum limit.

**Sharpness of the entrywise-positive boundary.** In a centre-graded transfer operator `R=oplus_e R_e` with `C_k` a permutation, entrywise positivity of `R^T` implies `Z_k(T)>0`; conversely if some `p_e>p_0`, the Walsh identity forces `sum_{k:k.e=1}r_k<0`, hence at least one `r_k<0` and at least one negative matrix entry of a symmetric convolution kernel. Thus entrywise positivity is exactly what blocks flux-vacuum switching in the abstract PSD class.

---

## 2. Sharp rank thresholds and a PSD equal-rank flux-vacuum switching witness

### 2.1 Rank-one obstruction and minimal rank (`PROVED`)

**Theorem 2.** Let `R=oplus_{e in K} R_e` be a finite-dimensional PSD centre-graded transfer operator with spectrum in `[0,1]` and top eigenvalue `1` simple in sector `0`; put `Z_e(T)=Tr(R_e^T)`.
1. If every `R_e` has rank at most 1, then `R_e=lambda_e |v_e><v_e|` with `0<=lambda_e<=1`, `lambda_0=1`, so `Z_e(T)=lambda_e^T`. For any `e,f`, `lambda_e>lambda_f` implies `lambda_e^T>lambda_f^T` for all `T>=1`, and equality implies a tie for all `T`. Hence the whole sector ordering is independent of `T`, no thermal switching of any kind occurs, and `Z_0(T)=1>=Z_e(T)` for all `T,e`.
2. Consequently genuine switching (between two nonzero sectors, or between zero flux and a nonzero sector) requires some sector of rank `>=2`. With `|K|=8` sectors, total sector rank `>=9`. Rank 2 is sufficient: the rank-asymmetric reflection-positive block witness has ranks `(1,1,2,1,1,1,1,1)`, total rank 9, and switches nonzero sectors between `T=1` and `T=2`.
3. For an equal-rank symmetric group-circulant kernel on a finite abelian group `G` with a `Z_2^3` centre quotient, every flux sector has rank `|ker(G->K)|`; hence rank `>=2` per sector forces `|G|>=16`, with equality only for `G=Z_2^3 x Z_2`. The strictly entrywise-positive witness on `Z_2^4` attains 16. The new witness below also attains 16.

### 2.2 Exact PSD equal-rank group-circulant flux-vacuum switching (`COUNTEREXAMPLE`)

Let `G=K x Z_2=Z_2^4` with characters `(e,s)`, `e in Z_2^3`, `s in Z_2`. A symmetric group-circulant kernel `R_{u,v}=k(u+v)` has Fourier eigenvalues `lambda_{e,s}>0`; sector `e` has rank 2 and `Z_e(T)=lambda_{e,+}^T+lambda_{e,-}^T`. Choose the exact rational eigenvalues in the Integrator card:
\[
e=0:(1,\tfrac1{50}),\quad
e=1:( \tfrac35,\tfrac35),\quad
e=2..7:\ (\tfrac9{100},\tfrac1{100}),(\tfrac2{25},\tfrac3{250}),(\tfrac7{100},\tfrac7{500}),(\tfrac3{50},\tfrac2{125}),(\tfrac1{20},\tfrac9{500}),(\tfrac1{25},\tfrac1{50}).
\]
All 16 eigenvalues are positive (`min=1/100`), so `R` is symmetric positive definite (reflection positive), `R` is row-stochastic, and `lambda_{0,+}=1` is simple. Inverse Fourier transform gives `k(0)=27/160`, `min_g k(g)=-47/4000`, exactly four negative entries, so `R` is **not** entrywise positive. Every sector has rank 2.

**Sector traces and switch.** `Z_0(1)=1+1/50=51/50=1.02`, `Z_1(1)=2(3/5)=6/5=1.2`, and all other `Z_e(1)<=0.1`. Thus `p_1(1)=4/9`, `p_0(1)=17/45`, and sector `001` is the unique dominant sector at `T=1` with margin `p_1-p_0=1/15`. For every integer `T>=2`:
\[
Z_0(T)=1+50^{-T}\ge1,\qquad
Z_1(T)=2(3/5)^T\le 2(3/5)^2=18/25<1,\qquad
Z_e(T)\le 2(9/100)^T\le 81/5000<1\quad(e\ge2),
\]
so zero flux is the unique dominant sector for all `T>=2`. The switch is therefore a genuine thermal flux-vacuum crossing between `T=1` and `T=2`.

**Gap inversion and twists.** The zero-flux ground gap is `E_{0,0}=-log1=0`, the smallest eigenvalue gap is `E_{1,0}=-log(3/5)=log(5/3)=0.5108...>0`; thus `T=1` is a genuine thermal/gap inversion (the rank-2 degeneracy of sector 1 outweighs its higher gap). At `T=1`, the seven twists are
\[
(r_1,r_2,r_3,r_4,r_5,r_6,r_7)=\Bigl(-\frac{13}{225},\frac{103}{135},-\frac{47}{675},\frac{59}{75},-\frac{47}{675},\frac{499}{675},-\frac{47}{675}\Bigr),
\]
with `r_1+r_3+r_5+r_7=-4/15=4(p_0-p_1)`; four twists are negative, consistent with the Walsh identity and with non-entrywise positivity.

**No symmetry protection.** Enumerating all `20160` matrices of `GL(4,2)` on the dual group shows the eigenvalue stabiliser is the identity alone (`stab=1`); hence the affine symmetry group of the kernel is exactly the 16 translations, none of which moves sector `0` to sector `1` (translations act inside each dual character). All eight sector trace pairs `(Z_e(1),Z_e(2))` are distinct. The crossing is therefore genuine thermal, not an exact symmetry tie.

**Sharp boundary conclusion.** In the PSD centre-graded class, neither reflection positivity, full `Z_2^3` centre symmetry, equal sector rank 2, strict positive definiteness, nor a unique lowest zero-flux gap forbids flux-vacuum switching at finite `T`. The dividing line is entrywise positivity (equivalently positivity of all twisted ratios `r_k(T)>0`), which yields Theorem 1's no-switch statement. This separates the two notions sharply and corrects any reading of "positive convolution kernel" that drops entrywise positivity.

### 2.3 Audit of the earlier strictly positive witness and its symmetry

The earlier 16-state witness has Fourier eigenvalues `(1,1/25)` for `e=0`, `(9/200,43/1000)`, `(13/250,17/500)`, `(11/250,1/25)`, `(9/200,39/1000)`, `(23/500,19/500)`, `(47/1000,37/1000)`, `(6/125,9/250)` for `e=1..7`. Exact rational checks reproduce: minimum kernel entry `233/4000>0`, row sum 1, symmetry, positive definiteness, simple Perron 1, and exact crossing margins `Z_1(1)-Z_2(1)=1/500`, `Z_1(2)-Z_2(2)=7/500000`, `Z_2(3)-Z_1(3)=29/3125000`, with sector 1 dominant nonzero at `T=1,2`, sector 2 for `T>=3`, and fixed gap ordering `E_2<E_1` (thermal/gap inversion at `T=1`). Enumerating all `GL(4,2)` dual automorphisms gives stabiliser size 1: its affine symmetry group is exactly the translations, so the `1->2` crossing is genuinely thermal. It attains the equal-rank lower bound `|G|=16`; no strictly positive equal-rank group-circulant witness exists on a smaller group with centre `Z_2^3`. No erratum was found; the new contribution is the symmetry audit, the minimal-dimension statement, and the sharp contrast with the PSD flux-vacuum witness above.

---

## 3. General anisotropic reduced free-rotor phase boundary

In the reduced anisotropic free-rotor sector-scalar model (`T=1/2`, rectangular spatial torus with side lengths `L=(1,s,t)`, sorted `1<=s<=t`, holonomy scaling `x=1/(4 beta_eff)`), put
\[
\kappa_1=\frac{x}{st},\qquad \kappa_2=\frac{xs}{t},\qquad \kappa_3=\frac{xt}{s},
\]
so `0<kappa_1<=kappa_2<=kappa_3` and `kappa_1 kappa_2 kappa_3=x^3/(st)`. With `A_0=prod_j theta_3(4 kappa_j)` and `R(kappa)=e^kappa theta_2(4 kappa)/theta_3(4 kappa) in (1,2)` strictly increasing, the sector-scalar vacuum thresholds are `theta_0^exc=(A_0-1)/2` and `theta_e^exc=(A_0/2) prod_{j:e_j=1}R(kappa_j)-1`. Since `R>1` is increasing, the cheapest nonzero sector is the weight-one sector in the shortest direction `j=1`, and zero flux is the cheapest threshold iff
\[
F_{s,t}(x):=A_0\bigl(R(\kappa_1)-1\bigr)>1.
\]

**Theorem 4 (general-shape anisotropy criterion; `PROVED` asymptotics, `NUMERICAL` certified brackets).**
1. **Strong coupling (`x->0`):** `F_{s,t}(x) -> +infinity` for every shape. Indeed `theta_3(4 kappa) ~ sqrt(pi/(4 kappa))` and `R(kappa)-1 ~ kappa`, so `F ~ (pi/4)^{3/2} (sqrt(st) x^{-3/2})(x/(st)) = (pi/4)^{3/2} /(sqrt(st x))`.
2. **Generic anisotropy (`s>1`, two shortest sides unequal):** as `x->infinity`, `q_j=e^{-4 kappa_j}` satisfies `q_2,q_3=o(q_1)` and `F_{s,t}(x)-1 = -2 e^{-4 kappa_1}(1+o(1)) < 0`. Hence every shape with unequal shortest sides has at least one genuine thermal flux-vacuum crossing `F=1` as `x` increases from `0` to `infinity`.
3. **Two equal shortest sides (`s=1`, `L=(1,1,t)`):** the earlier phase diagram gives `F>1` for all `x>0` when `t<=sqrt(2)`, and exactly one crossing when `t>sqrt(2)`. The asymptotic mechanism is `F-1 = 2(e^{-4xt}-e^{-8x/t})+O(...)`; for `t<sqrt(2)` the first term dominates positively at large `x`, for `t>sqrt(2)` the second dominates negatively, and at `t=sqrt(2)` the leading terms cancel with `F-1 ~ 4e^{-6 sqrt(2) x}>0`.
4. **Safe island in shape space:** combining (2) and (3), zero flux is the cheapest reduced-model threshold for **all** couplings iff `s=1` and `1<=t<=sqrt(2)` (two equal shortest sides, longest/shortest ratio at most `sqrt(2)`). Every other rectangular shape loses zero-flux threshold dominance at sufficiently weak coupling.

**Certified checks.** `checks.py` verifies (i) `R(kappa)-1 in (0,1)` and increasing at sample `kappa`; (ii) safe samples `F>1` for `s=1,t in {1,1.2,1.4,1.4142}` at `x=0.1,1,5,10`; (iii) for 9 crossing shapes `(s,t) in {(1,1.5),(1,2),(1,3),(1.1,1.1),(1.1,2),(1.5,1.5),(1.5,3),(2,2),(2,5)}`, a unique sign change on a 58-point logarithmic grid `x in [1e-3, 15/(st)]` with `F>1` at small `x`, `F<1` at large `x`, and a 45-step Decimal bisection certifying the root bracket (e.g. `(1,1,2)` root `x=0.3012530401`, matching the inherited `T1` root `beta_*=0.82986714`; `(1,2,2)` root `x=0.1249722766`, matching the inherited `T2` root `beta_*=2.00044367`); and (iv) the leading coefficient ratio `(F-1)/(-2e^{-4 kappa_1}) -> 1` (`0.863` at `(2,2),x=2`; `0.9989` at `(1.5,1.5),x=4`; `0.9995` at `(1.1,1.1),x=12`).

**Symmetry-protected versus genuine thermal.** At `F=1`, zero flux and the cheapest nonzero weight-one sector tie; since zero and nonzero flux carry different centre charge, this is a genuine thermal threshold crossing for every shape. For `s=1,t>1`, the two shortest directions tie by the residual `S_2` side permutation; that tie among nonzero sectors is symmetry-protected. For `s>1` the shortest direction is unique, so generic anisotropy eliminates even the symmetry-protected doublet while still producing a genuine thermal crossing. This is reduced-model boundary structure; no actual 4D SU(2) Wilson anisotropic switching claim follows.

---

## 4. Verdict summary and reproducibility

| Question | Verdict | Label |
|---|---|---|
| Actual finite-N 4D SU(2) Wilson anisotropic flux-vacuum switching | Impossible; `r_k(T)>0` unconditionally, `p_0(T)>p_e(T)` all shapes/`T`; margin `>=r_min` under `X<=c` | `PROVED` finite-N |
| Rank-1 PSD centre-graded sectors: any switching? | No; sector ordering independent of `T`; minimal total rank `>=9`; equal-rank convolution dimension `>=16` | `PROVED` |
| PSD symmetric equal-rank group-circulant on `Z_2^4`, not entrywise positive: flux-vacuum switching? | Yes; exact rational strictly positive definite witness `p_{001}(1)=4/9>p_0(1)=17/45`, `p_0(T)` dominant all `T>=2`, unique zero-flux gap, trivial affine symmetry | `COUNTEREXAMPLE` finite kernel class |
| Earlier strictly positive equal-rank witness: genuine thermal? minimal? | Yes; affine symmetry group exactly 16 translations; attains minimal dimension 16; no erratum | `CONFIRMED` / `PROVED` |
| General anisotropic reduced free-rotor zero-flux-safe shape island | Exactly `{s=1, 1<=t<=sqrt(2)}`; every `s>1` shape crosses; root uniqueness numerical | `PROVED` asymptotics + `NUMERICAL` brackets |
| Actual 4D SU(2) Wilson anisotropic principal-box dynamics/values | Undecided | `OPEN` |

**Reproducibility.** From the report directory run `python3 checks.py` (pure Python 3 stdlib, deterministic, no file reads); output ends `SUMMARY PASS=61 FAIL=0` / `ALL CHECKS PASSED` (`checks.log`). Sections: S0 exact constants; S1 exact audit of the strictly positive witness and full `GL(4,2)` symmetry enumeration; S2 exact rational PSD flux-vacuum witness, Walsh/twist checks, tails and rank obstruction; S3 general-anisotropy reduced free-rotor asymptotics and certified Decimal brackets.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
