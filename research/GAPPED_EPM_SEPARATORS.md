# Unique-vacuum and gapped-transfer separators for the extensive `E_pm` route to the seed

## Integrator card

- **Exact claims / labels:**
  1. **Model A - unique vacuum with uniform gap (`PROVED`, model-class `COUNTEREXAMPLE`/no-go).** For every rational `Delta > 0` there is a reflection-positive, translation-invariant, `B_4`-covariant family of finite-torus weights on `16` constant topological sectors `sigma in {0,1}^4` with weights `w_S(sigma)=exp(-Delta S |sigma|)`, partition function `Z_S=(1+exp(-Delta S))^4`, transfer operator `T=diag(1,e^{-Delta})^{tensor 4}` with **simple Perron eigenvalue `1` (unique vacuum)** and **uniform spectral gap `1-e^{-Delta}>0`** (Hamiltonian gap `Delta>0`), and uniform extensive constants `E_+=log 16`, `E_-=4 Delta+log 16` independent of torus, cutoff and RG step. Its defect is `D_Delta(S)=4[16 log(1+e^{-Delta S})-log(1+e^{-2 Delta S})]`. For `Delta=1/100`, exact rational arithmetic certifies `D_Delta(S) > 2/137` for every integer `1 <= S <= 800`; at `S=800` one has `D > 0.0214655` (ratio `> 1.47` to the seed). As `Delta -> 0+` at fixed `S`, `D_Delta(S) -> 60 log 2 = 41.5888308...` (ratio `~2848.83` to `2/137`).
  2. **Model B - all-volume seed violation with unique vacuum and strictly positive finite-volume gap (`PROVED`, model-class `COUNTEREXAMPLE`).** On the same `16` sectors take weights `w(sigma)=exp(-a |sigma|)` independent of `S`. Then `Z_S=(1+e^{-a})^4` is constant in `S`, so `D(S)=15 log Z_S = 60 log(1+e^{-a})` for every `S >= 1` and every RG step. The transfer operator `T_S=diag(1,e^{-a/S})^{tensor 4}` has simple Perron eigenvalue `1` and strictly positive gap `1-e^{-a/S}>0` at every finite `S` (Hamiltonian gap `a/S>0`), with `gap -> 0` as `S -> infinity`. The family satisfies reflection positivity, translation and `B_4` invariance and the uniform envelope with `E_+=log 16`, `E_-=log((1+e^{-a})^4/e^{-4a})`. For `a=1/1000`, exact rational bounds give `D > 41.5588 > 2/137` (ratio `> 2846.7`) for every `S >= 1`.
  3. **No-go corollary and sharp diagnosis (`PROVED`, model-class no-go).** The axioms reflection positivity + translation + `B_4` + **unique vacuum** + a **uniform transfer gap** + two-sided extensive `E_pm` do **not** imply the fixed-box seed `D <= 2/137`; nor does uniqueness plus a strictly positive gap at each finite volume. The missing input is not positivity, symmetry, uniqueness or a gap alone: one needs an independent bulk/local-extensivity or vacuum/ground-state normalisation control (or the seed/clustering input `E` itself). Actual 4D `SU(2)` Wilson existence, mass gap, Hypothesis `E`, `(I1)`, `(I2)` and the Clay problem remain **`OPEN`**.
- **Scope:** exact finite-dimensional transfer-matrix and reflection-positivity algebra plus explicit model-class families; no actual-Wilson counterexample, no theorem about Balaban/Smith's Wilson measure, and no Clay-level claim. Both models have a `16`-dimensional transfer space independent of spatial volume (four global winding bits, zero bulk free-energy density), so they are separators for stated axiom classes, not lattice gauge theories.
- **Constants:** seed `2/137 = 0.0145985401...`; volume `|T|=S^4`; doubling factor `16`; defect `D(S)=16 log Z_S - log Z_{2S}`; Model A `Delta=1/100`, certified range `1<=S<=800`, lower bound `D_lower=0.021465557725`, ratio lower bound `1.47039070`; continuum-in-`Delta` limit `60 log 2 = 41.5888308336`, ratio `2848.8349`; Model B `a=1/1000`, `Z_0=15.9680399627`, `D=41.5588383336` (exact lower bound `41.5588308361`), ratio `> 2846.7799`; earlier reflection-positive two-sector degenerate model `15 log 2=10.3972077...` (`~712.21` times seed).
- **Files:** `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** Even adding a unique vacuum and a uniform spectral gap to reflection positivity, translation and `B_4` symmetry, a two-sided extensive `E_pm` envelope still fails to force the finite-box seed `2/137`: explicit 16-sector transfer models give certified defects up to `60 log 2`, and a second family violates the seed on every torus while keeping a strictly positive finite-volume gap.
- **Opening exploited:** the prior reflection-positive two-sector separator (`Z_S=2`, `D=15 log 2`) whose transfer spectrum `{1,1}` was degenerate with gap zero, and Smith's telescoping defect `D_r(h;S)=sum_{i=0}^3 2^{3-i}(2 log Z^{(i)}-log Z^{(i+1)})` with positive doubling brackets. The two models here close its explicitly noted unique-vacuum/gap loophole.
- **Ledger item moved:** model separators and no-go for extensive-only/interval/band relaxations; `E_+/E_-` UV stability and construction of the continuum measure; bridge to the existence/mass-gap seed frontier (`GAP={BAL,R47,E}`).

## 1. Defect and the `E_pm` envelope

For a four-dimensional torus `T_S` of integer side `S` and volume `S^4`, define the doubling defect
\[
D(S):=16\log Z_S-\log Z_{2S},
\]
where `Z_S` is the partition function on `T_S` and `Z_{2S}` on the torus with all four sides doubled (same RG step and cutoff). The seed target of Smith's Lemma 10.75 / Hypothesis `E` is
\[
D(S)=D_N(h;\ell_0)\le \frac{2}{137}=0.0145985401\ldots
\qquad\text{for all }N\ge K\text{ at one admissible side }\ell_0.
\]
The two-sided extensive envelope is
\[
e^{-E_- |T|}\le Z_S\le e^{E_+ |T|},
\qquad e^{-E_- |T|}\le \rho_S(\sigma)\le e^{E_+ |T|},
\qquad |T|=S^4,
\]
with constants `E_\pm` independent of step `N`, torus `T` and configuration (and independent of `S` in the sense stated below). Reflection positivity with nonnegative transfer eigenvalues gives the telescoping bracket `2 log Z^{(i)} - log Z^{(i+1)} >= 0` and hence `D(S)>=0`; the prior two-sector model already showed the positive half is not controlled. The point of this report is to test whether the standard spectral repairs - a unique vacuum and a positive gap - eliminate the positive defect.

Throughout, the four coordinates of a torus are endowed with constant `Z_2` winding labels
\[
\sigma=(\sigma_1,\sigma_2,\sigma_3,\sigma_4)\in\Omega:=\{0,1\}^4,\qquad |\sigma|:=\sigma_1+\sigma_2+\sigma_3+\sigma_4.
\]
These are formal model sectors only; no local gauge field or Wilson action is asserted.

## 2. Model A: unique vacuum and uniform gap

### Theorem A1 (construction and spectral properties; `PROVED`)

Fix rational `Delta > 0`. On every torus `T_S` define the sector weight and partition function
\[
w_S(\sigma):=e^{-\Delta S|\sigma|},\qquad
Z_S:=\sum_{\sigma\in\Omega}w_S(\sigma)=(1+e^{-\Delta S})^4.
\]
Let `H_S = C^{16}` carry the transfer operator
\[
T:=T_1^{\otimes 4},\qquad T_1:=\operatorname{diag}(1,e^{-\Delta}),
\]
independent of `S`. Then:

1. **Transfer spectrum and partition function.** `T` has eigenvalues `e^{-\Delta m}` with multiplicity `C(4,m)`, `m=0,\ldots,4`. Its top eigenvalue `1` is **simple** (unique vacuum), the next eigenvalue is `e^{-\Delta}<1`, the `T`-gap is `1-e^{-\Delta}>0`, and the Hamiltonian `H=-\log T` has unique ground state and uniform gap `\Delta>0`. Moreover
   \[
   \operatorname{Tr}(T^S)=\sum_{m=0}^{4}\binom{4}{m}e^{-\Delta mS}=(1+e^{-\Delta S})^4=Z_S.
   \]
2. **Reflection positivity, translation and `B_4`.** Every coordinate hyperplane reflection fixes each constant sector label `\sigma`; with normalized positive weights `\rho_S(\sigma)=w_S(\sigma)/Z_S`,
   \[
   \langle\Theta F,F\rangle=\sum_{\sigma\in\Omega}\rho_S(\sigma)\overline{F(\sigma)}F(\sigma)\ge0
   \]
   for every bounded function of the links on one side. Translations fix the constant labels. All signed coordinate permutations (`B_4`) permute the four components of `\sigma` and leave the symmetric product weight `w_S` unchanged.
3. **Uniform extensive constants.** Define
   \[
   E_+:=\log 16,\qquad E_-:=4\Delta+\log 16.
   \]
   Both are independent of `S`, `N`, `T` and the configuration. For every `S >= 1` and every `\sigma`,
   \[
   e^{-E_- S^4}\le \rho_S(\sigma)\le e^{E_+ S^4},
   \qquad
   e^{-E_- S^4}\le Z_S\le e^{E_+ S^4}.
   \]
   Indeed `Z_S<=16<=e^{(\log16)S^4}` and `\rho_S<=1<=e^{(\log16)S^4}`. The lower weight inequality reduces to
   \[
   \frac{e^{-4\Delta S}}{16}\ge e^{-(4\Delta+\log16)S^4}
   \iff 4\Delta(S^4-S)+\log16\,(S^4-1)\ge0,
   \]
   which holds for every integer `S>=1` because `\Delta>0` and `\log16>0`.
4. **Defect.** Writing `q_S:=e^{-\Delta S}`,
   \[
   D_\Delta(S)=16\log Z_S-\log Z_{2S}
   =4\Bigl[16\log(1+q_S)-\log(1+q_S^2)\Bigr].
   \]

**Proof.** Items 1-4 are immediate from the definitions and the binomial theorem; positivity of every `\rho_S(\sigma)` makes the reflection Gram diagonal positive semidefinite, and `B_4` invariance was checked over all `24` permutations and `16` sectors in `checks.py` (A13-A23). ∎

### Theorem A2 (certified seed violation on `1<=S<=800`; `PROVED`)

Let `\Delta=1/100`. Then for every integer `1<=S<=800`,
\[
D_\Delta(S)>\frac{2}{137}.
\]
In fact the exact lower bound `D_\Delta(S) >= D_{\rm lower}=0.0214655577...` holds uniformly on this range, with `D_{\rm lower}/(2/137) > 1.4`.

**Proof.** Put `D(q):=4[16\log(1+q)-\log(1+q^2)]` for `q>0`. Its derivative satisfies
\[
\frac{D'(q)}{4}=\frac{16}{1+q}-\frac{2q}{1+q^2}
=\frac{14q^2-2q+16}{(1+q)(1+q^2)}.
\]
The numerator has discriminant `(-2)^2-4\cdot14\cdot16=-892<0` and positive leading coefficient `14`, hence is positive for every real `q`; thus `D` is strictly increasing on `(0,\infty)`.

Choose a rational `q_L>0` with `q_L<=e^{-8}`; for example, bound `e^8` from above by its positive Taylor sum supplemented by a geometric tail bound and set `q_L:=1/e^8_{\rm upper}`. For integer `1<=S<=800` one has `e^{-\Delta S}=e^{-S/100}>=e^{-8}>=q_L`, so by monotonicity
\[
D_\Delta(S)=D(e^{-S/100})\ge D(e^{-8})\ge D(q_L).
\]
Lower-bound `\log(1+q_L)` by an even partial sum of the alternating series `\sum_{k>=1}(-1)^{k+1}q_L^k/k`, and upper-bound `\log(1+q_L^2)` by an odd partial sum. Exact `Fraction` arithmetic then gives
\[
4\Bigl[16\log(1+q_L)-\log(1+q_L^2)\Bigr]_{\rm lower}
=0.021465557725\ldots>\frac{2}{137}=0.014598540146\ldots.
\]
All steps are certified in `checks.py` A1-A12; floating-point values are printed only as diagnostics. ∎

### Corollary A3 (limit and fixed-box no-go; `PROVED`)

At fixed `S`, `D_\Delta(S)` is continuous in `\Delta>0` and
\[
\lim_{\Delta\to0+}D_\Delta(S)=4[16\log 2-\log 2]=60\log2=41.5888308336\ldots,
\qquad \frac{60\log2}{2/137}=2848.8349\ldots.
\]
Consequently, for every prescribed finite side `\ell_0` one can choose a rational `\Delta>0` small enough that `D_\Delta(\ell_0)>2/137` and indeed `>40` for sufficiently small `\Delta`. With `\Delta` held fixed at every RG step `N`, Model A violates the seed at the box `\ell_0` for all `N`. Thus no argument using **only** reflection positivity, translation and `B_4` invariance, unique vacuum, a uniform transfer gap and uniform `E_\pm` can derive the fixed-box seed.

**Scope note on the quantifier.** Model A has a uniform gap `\Delta>0`, but for fixed `\Delta` its defect decays exponentially once `S >> 1/\Delta`; it does **not** violate the seed for all `S` simultaneously. Theorem B below addresses all-volume violation at the cost of a non-uniform gap.

## 3. Model B: all-volume violation with a strictly positive finite-volume gap

### Theorem B1 (construction; `PROVED`)

Fix rational `a>0` and `q:=e^{-a}\in(0,1)`. On every torus `T_S`, keep the same `16` sectors but assign weights independent of `S`:
\[
w(\sigma):=e^{-a|\sigma|}=q^{|\sigma|},\qquad
Z_S:=Z_0:=\sum_{\sigma\in\Omega}w(\sigma)=(1+q)^4=(1+e^{-a})^4,
\]
going through the same weight at every RG step. Then:

1. **Reflection positivity, translation and `B_4`.** Identical to Model A: reflections fix the constant sectors, normalized weights `\rho(\sigma)=w(\sigma)/Z_0` are strictly positive, and the Gram matrix is diagonal positive semidefinite; translations are trivial on sectors and signed coordinate permutations preserve the symmetric product weight.
2. **Uniform `E_\pm`.** Define
   \[
   E_+:=\log16,\qquad E_-:=\log\frac{Z_0}{q^4}=4\log(1+e^a).
   \]
   Both are independent of `S`, `N`, `T` and the configuration. For every `S>=1`,
   \[
   e^{-E_- S^4}\le \frac{q^4}{Z_0}\le\rho(\sigma)\le\frac{1}{Z_0}\le1\le e^{(\log16)S^4},
   \]
   and `e^{-E_- S^4}<=Z_0<=16<=e^{(\log16)S^4}`. Here `\rho_{\min}=q^4/Z_0=e^{-E_-}` and `S^4>=1`.
3. **Transfer operator with simple Perron eigenvalue and positive finite-volume gap.** Along a coordinate direction define
   \[
   T_S:=\operatorname{diag}(1,e^{-a/S})^{\otimes4}.
   \]
   Its eigenvalues are `e^{-am/S}` with multiplicities `C(4,m)`, so `1` is a simple Perron eigenvalue (unique vacuum), the gap of `T_S` is `1-e^{-a/S}>0` for every finite `S>=1`, and the Hamiltonian `H_S=-\log T_S` has gap `a/S>0`. However both gaps tend to `0` as `S\to\infty`. The trace identity
   \[
   \operatorname{Tr}(T_S^S)=\sum_{m=0}^4\binom{4}{m}\bigl(e^{-a/S}\bigr)^{mS}
   =\sum_{m=0}^4\binom{4}{m}e^{-am}
   =(1+e^{-a})^4=Z_0
   \]
   holds for every integer `S>=1`.
4. **Defect.** Since `Z_S=Z_0` for every `S`,
   \[
   D(S)=16\log Z_0-\log Z_0=15\log Z_0=60\log(1+e^{-a})
   \]
   for every `S>=1` and every RG step.

**Proof.** Items 1-4 are direct finite-sum and binomial identities; the reflection positivity is the diagonal positive Gram form exactly as in Theorem A1(2). Item 3 shows `T_S` is not the `2`-sector identity matrix with degenerate spectrum of the prior model: it has `16` distinct weights (for `a>0`), a simple top eigenvalue and a strictly positive gap at each finite `S`. ∎

### Theorem B2 (certified all-volume violation; `PROVED`)

For `a=1/1000`,
\[
D(S)=60\log(1+e^{-0.001})>41.5588
\quad\text{and}\quad
D(S)>\frac{2}{137}\quad\text{for every }S\ge1,
\]
with `D(S)/(2/137)>2846.7`.

**Proof.** Use `q_L<=e^{-a}` from a rational Taylor upper bound on `e^{a}` and `\log2>0.693` from a positive partial sum of `\log2=2\operatorname{atanh}(1/3)`. Since `(1+q)/2\ge(1+q_L)/2=1-y_L` and `\log(1-y)\ge-y/(1-y)`, one has
\[
\log(1+e^{-a})\ge\log2-\frac{y_L}{1-y_L}>0.692647,
\qquad
D(S)=60\log(1+e^{-a})>41.5588308361\ldots>\frac{2}{137}.
\]
Exact `Fraction` checks are B1-B10 in `checks.py`; the value at `a\to0+` is `60\log2=41.5888308336...`. ∎

### Corollary B3 (what fails in the prior model's loophole; `PROVED` model-class no-go)

The prior reflection-positive two-sector model had transfer matrix `I_2`, two exactly degenerate vacua and gap `0`; its own report explicitly left open whether adding uniqueness/gap would repair the seed. Model B shows that even a **simple Perron eigenvalue and a strictly positive gap at every finite torus** do not repair the seed: `D(S)` is constant in `S` and exceeds `2/137` on every box and every RG step. Model A shows further that even a **uniform** gap `\Delta>0` only imposes a finite correlation length `~1/\Delta`: it still violates the fixed-box seed at every prescribed side `\ell_0` once `\Delta` is chosen small enough. Therefore the missing hypothesis is a bulk/local-extensivity or vacuum-normalisation/ground-state control (or the seed/clustering input itself), not positivity, symmetry, uniqueness or a gap alone.

## 4. What is and is not proved; relation to the UV-OS chain

- **`E_pm` is not a seed and not a gap.** In the UV-OS frontier `GAP={BAL,R47,E}`, `E` is Hypothesis `E` (terminal clustering with rate `m>0`, equivalently the fixed-box seed `D_N(h;\ell_0)<=2/137` for all `N>=K`). The two models satisfy `E_\pm` uniformly with `E_\pm` independent of `k,T,U_k` and of `S`, yet fail the seed. Hence no replacement `E_pm + RP + symmetry + unique vacuum + gap => E` is valid in the stated model class; the consumer frontier still requires the independent input `E`.
- **Why `D` can survive an extensive envelope.** `D` is a difference `16\log Z_S - \log Z_{2S}` of two logarithmically normalized partition functions. A bounded partition function (`1<=Z_S<=16`) has zero bulk free-energy density and contributes a volume-independent `O(1)` term `15\log Z`; the extensive envelope `|E_\pm|` grows with `S^4`, so it never pins this `O(1)` normalisation. Model A/B are precisely such finite-dimensional global-sector families; they have no local degrees of freedom per site and no positive bulk free-energy density. In a genuine 4D local gauge theory, controlling the thermodynamic free-energy density, ground-state normalisation and state count is additional structure absent from the abstract `E_\pm` envelope.
- **No contradiction with Smith/Balaban.** Smith's extensive bound Lemma `s04:lem:extensive` and telescoping defect `s03:prop:twist` are statements about the actual Wilson/renormalized measure and its local block structure; they are not claimed false here. The separators show only that the abstract inequalities `RP + translation + B4 + unique vacuum + gap + E_pm` are insufficient without the local/bulk structure. The models are not `SU(2)` Wilson theories and do not refute any Balaban or Smith theorem.
- **Actual-Wilson status.** Actual 4D `SU(2)` Wilson existence, UV-OS continuum, mass gap, Hypothesis `E`, the OPE input `(I1)`, the Ward input `(I2)`, all-field E1/Wightman, uniqueness and the Clay problem remain **`OPEN`**.

## 5. Checks, controls and source anchors

`python3 checks.py > checks.log` (pure Python standard library: `fractions`, `math`, `decimal`, `itertools`, `hashlib`, `pathlib`; deterministic, no external packages) gives **37 PASS / 0 FAIL**.

- **Section 1 (A1-A12):** exact rational upper bound on `e^8` via Taylor sum plus geometric tail; `q_L=1/e^8_upper`; exact lower/upper alternating-series bounds for `\log(1+q_L)` and `\log(1+q_L^2)`; certified `D_lower=0.021465557725 > 2/137` with ratio `1.47039070 > 1.4`; exact derivative/discriminant monotonicity proof; coverage of all `800` integer sides by monotonicity; diagnostic float table labelled `NUMERICAL` shows crossing between `S=800` and `S=900`.
- **Section 2 (A13-A17):** `16`-dimensional transfer spectrum, multiplicities `[1,4,6,4,1]`, simple Perron eigenvalue, gap `1-e^{-\Delta}>0`, binomial trace identity for sample `t` and `S`.
- **Section 3 (A18-A23):** exact sample `q=1/2` partition sum `(1+q)^4`, positive normalized weights and diagonal RP Gram, invariance under all `24` coordinate permutations and `16` sectors, uniform `E_\pm` exponent inequality.
- **Section 4 (B1-B10):** rational exponential bound for `e^{0.001}`, `60\log(1+e^{-0.001})>41.5588308361>2/137`, ratio `>2800`, constant `Z_S`, simple Perron/gap formula for `T_S`, uniform `E_\pm` sample check, limit `60\log2` bound.
- **Section 5 (C1-C3):** comparison with the prior two-sector `15\log2` value; spectrum contrast; explicit scope control.
- **Section 6 (C4):** read-only source locators in the local Smith TeX snapshot: `s03:prop:twist`, the telescoping identity `D_r(h;S)=sum 2^{3-i}(2\log Z^{(i)}-\log Z^{(i+1)})`, the doubling bracket `b(n)=2\log(1+\vartheta(n))-\log(1+\vartheta(2n))`, and `s04:lem:extensive` (`Extensive bound on the terminal factor`, `sec04.tex`); anchor in the prior reflection-positive report (`15\log2`). SHA-256 prefixes of `sec03.tex` and `sec04.tex` are logged.

**Credits and licences.** Smith's TeX snapshot is credited to A. T. Smith (Zenodo 24094979, CC-BY-4.0; read-only, not copied). Balaban's papers are cited as background only; no unlicensed material is copied. The prior reflection-positive two-sector separator (`15\log2`) is credited conceptually; all definitions, proofs, and `checks.py` here are self-contained.

## 6. Reproduction and final labels

```sh
python3 checks.py > checks.log
```

**Final labels.** Theorem A1 (Model A construction, spectrum, RP/translation/`B_4`, uniform `E_\pm`, defect formula) `PROVED`; Theorem A2 (`D>2/137` certified for `1<=S<=800` at `\Delta=1/100`) `PROVED`; Corollary A3 (limit `60\log2` and fixed-box no-go) `PROVED`; Theorem B1 (Model B construction, unique vacuum, positive finite-`S` gap, uniform `E_\pm`, defect formula) `PROVED`; Theorem B2 (`a=1/1000` all-`S` seed violation certified) `PROVED`; Corollaries A3/B3 and §4 no-go corollaries `PROVED` **model-class** no-go, not actual-Wilson claims. **`OPEN`:** actual 4D `SU(2)` Wilson existence, UV-OS constructive continuum, mass gap, Hypothesis `E`, `(I1)`, `(I2)`, all-field Wightman/E1, uniqueness, and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
