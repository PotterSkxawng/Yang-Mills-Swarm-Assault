# report - Opening 27: Bessel-recurrence Wilson rigidity - sharp classification, Z2-tail exception, UV boundary and finite-truncation separation

**Slot:** report · **Opening 27** · **Role:** B3 Breach-Constructive/Adversarial
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.
**Reproduce:** `python3 checks.py > checks.log` (~2 s; **80 PASS / 0 FAIL**).

---

## 0. Verdict at a glance

1. **Wilson-rigidity classification (`PROVED`, main result).** For a central SU(2) single-plaquette probability measure with normalized character ratios `r_n = a_n/(n+1)` (`a_n=E[χ_n]`, `d_n=n+1`, `r_0=1`, hence `|r_n|≤1`; expansion `q=Σ_{n≥0}(n+1)r_nχ_n`) define the eliminated Bessel-recurrence invariants
   \[
   W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1,
   \]
   and the normalized `\widetilde W_n=W_n/(n+1)` (so `\widetilde W_1=r_1(r_1-r_3)-\tfrac32 r_2(1-r_2)` is the report `W_1`). If `W_n(r)=0` for all `n≥1` and `r_n≠0` for all `n≥1`, then exactly one of the following holds:
   - **(Wilson curve)** `r_n=I_{n+1}(\beta)/I_1(\beta)` for a unique real `\beta=2/\lambda\ne0` (the usual `\beta>0` Wilson law, or the positive `\beta<0` Wilson law at `\theta=\pi`); equivalently `q\propto e^{\beta\cos\theta}`;
   - **(exceptional Z2-tail)** `r_{2k}=1`, `r_{2k+1}=a` for some `a=r_1∈[-1,1]`; this is realized uniquely by the **center-supported** probability measure
     \[
     \mu_a=\frac{1+a}{2}\,\delta_{I}+\frac{1-a}{2}\,\delta_{-I}\quad\text{on }Z(SU(2))=\{\pm I\},
     \]
     which satisfies `W_n=0` for every `n≥1` and is non-Wilson (persistent tail `r_{2k}=1`; no density).
   The degenerate Haar law `r_n=0` (`n≥1`, `\beta=0` limit) also has `W_n=0` trivially; the exceptional `a=0` point has odd zeros and is verified directly. **If the law has an `L^1` density (in particular any single-plaquette weight `w(U)`), the singular center mixture is excluded, so `W_n=0` all `n` forces Haar or a Wilson law.** A full classification of arbitrary zero patterns without absolute continuity is left `OPEN`.
2. **Sharpness / adversarial corrections (`COUNTEREXAMPLE`, `PROVED`).**
   - Rigidity **fails** as a statement about all positive measures because of `\mu_a`: `W_n=0` all `n` cannot distinguish Wilson from the Z2 center-tail family. The missing hypothesis is absolute continuity / tail decay, not extra order of `n`.
   - **Correction to report:** the cyclic `Z_2` heat kernel (`r_{2k}=1`, `r_{2k+1}=\tanh\kappa`) is exactly the `a=\tanh\kappa` center-tail family and satisfies `W_n=0` for **all** `n`, not merely a parameter-dependent recurrence residual `R_1`. Cyclic `Z_q` for `q≥3` still violate the eliminated invariant. U(1) Villain violates the U(1) analogue for every `\kappa>0` with exact factor `q^2(1-q^2)^3(1+q^2)>0` (`q=e^{-1/(2\kappa)}`).
   - The 2D character-RG rung-1 law `R_n=r_n(\beta)^4` violates the normalized invariant `\widetilde W_n` for **every** `n≥1`, with exact positive leading coefficient `(3n^2+9n+7)/[(n+2)^3 2^{8n}((n+1)!)^8]\,\beta^{8n}>0` (for `n=1`: `19\beta^8/1769472`, confirming report).
3. **Finite-order separation (`PROVED`).** Imposing only the first `M` identities `W_1=\dots=W_M=0` admits positive smooth non-Wilson single-plaquette densities for every finite `M` (explicit exact rational examples for `M=1` and `M=2` below). Conversely, **no finite character truncation** `r_n=0` for `n>L` can satisfy all `W_n=0` except Haar: `W_L=(L+1)r_L^2=0` forces `r_L=0`, and backward induction forces all `r_n=0`. Thus infinite order plus infinite character tail are both essential.
4. **Tail separation (`PROVED`).** Under `W_n=0` all `n`, `r_n\to0` forces Wilson (`\beta` finite, including Haar), while `r_{2k}=1` detects the Z2 center exception; bounded/continuous density implies `r_n\to0` (Riemann-Lebesgue/Plancherel), giving a second route to density rigidity. Blocking does not preserve Wilson rigidity: `r_n\to r_n^4` sends the Z2-tail family to itself (`a\to a^4`, still `W_n=0` at every rung) while sending the Wilson law off the Wilson curve at rung 1. `W_n=0` is therefore a fine-law algebraic identity, not an RG-invariant separator.
5. **UV positivity boundary (`PROVED`/`NUMERICAL`; respects report/151 corrections).** For Wilson laws every fixed cutoff `N` fails positivity at finite `\beta_{\rm fail}(N)` (limit Dirichlet kernel), `N_{\rm pos}(\beta)\sim2.24\beta` (asymptotic `\alpha_*=2.233423...`, report/039), with strict corrections `N_{\rm pos}(20)=44` (not `36`), `N_{\rm pos}(50)=112` (not `56`), `\beta_{\rm fail}(32)=15.0929` (not `17.0984`). Our independent 90-digit check reproduces `q_{36}(x_w)=-1.358793\times10^{-11}` at `\beta=20`, `x_w=-507309/510916`, and `\beta_{\rm fail}(1)=1.04445686` as the exact root of `r_1(\beta)=1/4` (`q_1(\theta)=1+4r_1\cos\theta`). The center-law truncation has exact negative values `q_2(0)=-2` and `q_N(\pi/2)=(-1)^m(m+1)` (`m=\lfloor N/2\rfloor`), negative for every `N\equiv2,3\pmod4`, so its finite truncations fail positivity infinitely often. No actual 4D SU(2) Wilson mass-gap proof or counterexample is claimed; all 4D intermediate-law all-`f` `(H2)` targets remain `OPEN`.

---

## 1. Bessel recurrence and invariant algebra (`PROVED`)

Let `\chi_n` be the standard SU(2) character with `\chi_n(1)=d_n=n+1`, orthonormal in Haar: `\int\chi_n\chi_m\,dU=\delta_{nm}`. Write a central density as `q=\sum_{n\ge0}d_nr_n\chi_n` with `r_0=1`; its true character moments are `a_n=\int q\chi_n\,dU=d_nr_n`, so `|a_n|\le d_n` gives `|r_n|\le1`.

For the Wilson weight `q_\beta\propto e^{\beta\cos\theta}`, the expansion `e^{\beta\cos\theta}=(2/\beta)\sum_{n\ge0}d_nI_{n+1}(\beta)\chi_n` gives
\[
r_n(\beta)=\frac{I_{n+1}(\beta)}{I_1(\beta)},\qquad r_0=1.
\]
The Bessel recurrence `I_n-I_{n+2}=(2(n+1)/\beta)I_{n+1}` becomes
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n.
\tag{1.1}
\]
Eliminating `\beta` between `n` and `n+1` yields `W_n(r)=0` for all `n≥1`. Conversely, if all `r_n\ne0`, set `q_n=(r_{n-1}-r_{n+1})/r_n`; then
\[
W_n=r_nr_{n+1}\big[(n+1)q_{n+1}-(n+2)q_n\big],
\tag{1.2}
\]
so `W_n=0` for all `n` is equivalent to `q_n=\lambda(n+1)` with a single constant `\lambda=q_1/2`, hence to the second-order linear recurrence
\[
r_{n+1}=r_{n-1}-\lambda(n+1)r_n,\qquad n\ge1.
\tag{1.3}
\]
Exact `Fraction` checks: `W_1,\dots,W_8` vanish for Wilson ratios through `x^{26}` (`\beta^{52}`; `x=\beta/2`); `W_1,\dots,W_{10}` vanish for `r=(1,a,1,a,\dots)` for tested rational `a∈\{-1,-3/4,0,1/2,1\}`.

---

## 2. Rigidity classification theorem (`PROVED`)

**Theorem 2.1 (classification for nonzero ratios).** Let `(r_n)_{n\ge0}` satisfy `r_0=1`, `|r_n|\le1`, `r_n\ne0` for all `n≥1`, and `W_n(r)=0` for all `n≥1`. Then:

1. **`\lambda\ne0`.** Put `\beta=2/\lambda` and `w_n=I_{n+1}(\beta)`. Both `r` and `w` solve (1.3), and `w_n\ne0` for all `n` with
   \[
   |w_n|\le \frac{(|\beta|/2)^{n+1}e^{\beta^2/4}}{(n+1)!}\longrightarrow0
   \]
   (from the positive Bessel series and `(n+1+k)!\ge(n+1)!\,k!`). With the discrete Casoratian `D_n:=r_nw_{n+1}-r_{n+1}w_n`, recurrence (1.3) gives `D_n=-D_{n-1}`, so `|D_n|=|D_1|` for all `n`. But `|D_n|\le|w_{n+1}|+|w_n|\to0`. Hence `D_1=0`, so `r_n=cw_n` for all `n≥1`; recurrence at `n=1` and `r_0=1` give `c=1/I_1(\beta)`, i.e. `r_n=I_{n+1}(\beta)/I_1(\beta)`.
2. **`\lambda=0`.** Recurrence (1.3) is `r_{n+1}=r_{n-1}` with `r_0=1`, so `r_{2k}=1`, `r_{2k+1}=a=r_1∈[-1,1]`. For even `n=2k`, `a_{2k}=d_{2k}r_{2k}=2k+1=\max_{[-1,1]}\chi_{2k}`. Since `\chi_{2k}(\cos\theta)\le2k+1` with equality only at `\theta\in\{0,\pi\}`, any probability measure with these moments is supported on the center `\{\pm I\}`. Odd moments then give `\mu((I))-\mu((-I))=a`, so uniquely `\mu_a=\frac{1+a}{2}\delta_I+\frac{1-a}{2}\delta_{-I}`. Conversely this mixture has `\chi_n(\pm I)=(\pm1)^n(n+1)`, hence `r_{2k}=1`, `r_{2k+1}=a` and `W_n=0` all `n`. ∎

**Corollaries (`PROVED`).**
- **Density rigidity:** if `\mu` has an `L^1` density and `W_n=0` all `n` (with the nonzero or `r_1=0` branches), the atomic `\mu_a` is impossible; `\mu` is Haar or Wilson. For `r_1=0` and density, `W_1=-(3/2)r_2(1-r_2)` and `r_2=1` would force support `\{\pm I\}`, hence `r_2=0`; then `W_2=3r_3^2=0`, and induction forces all `r_n=0` (Haar).
- **Tail criterion:** if `W_n=0` all `n` and `r_n\to0`, then `\lambda\ne0` (or Haar), hence `\mu` is Wilson; conversely any `\mu_a` has `r_{2k}=1\not\to0`. Bounded/continuous densities imply `r_n\to0`, giving density rigidity again.
- **Remaining `OPEN`:** a complete classification of arbitrary zero patterns without a density assumption (e.g. `r_k=0` with `r_{k+1}=r_{k-1}\ne0` branches).

**Verification script (`checks.py`).** Wilson `W_n` series vanish; exceptional `W_n=0`; exact center-mixture moments `r_{2k}=1,r_{2k+1}=a`; nonminimal solution for `\beta=1,\lambda=2` with `r_0=r_1=1` gives `1,1,-3,19,-155,1569,-18983,\dots`, exceeding `|r_n|\le1` by `n=3`, illustrating the Casoratian obstruction.

---

## 3. Two-dimensional character-RG, U(1) and cyclic laws

### 3.1 2D character-RG rung 1 violates every `W_n` (`PROVED` exact series)

Under `b=2` planar blocking the ratios map `r_n\mapsto r_n^4` (earlier working reports `QUOTE`; positivity of the exact untruncated tower). For the rung-1 law `R_n=r_n(\beta)^4`, `R_0=1`, with `x=\beta/2`, the small-`x` expansion `r_n^W=x^n/(n+1)!+O(x^{n+2})` gives, for every `n≥1`,
\[
\widetilde W_n(R)=\frac{3n^2+9n+7}{(n+2)^3\,2^{8n}\,((n+1)!)^8}\,\beta^{8n}+O(\beta^{8n+2})>0.
\]
Exact `Fraction` checks verify this for `n=1,\dots,5`:
`n=1: 19/1769472`, `n=2: 37/7044820107264`, `n=3: 61/230844665274826752000`, `n=4: 91/39889958159490062745600000000`; and `\widetilde W_1(R)=19\beta^8/1769472-7\beta^{10}/1769472+373\beta^{12}/424673280-\cdots`, confirming report and extending it from `W_1` to all `n`.

### 3.2 U(1) analogue and explicit separation (`PROVED`/`NUMERICAL`)

For U(1) Wilson `r_n=I_n(\kappa)/I_0(\kappa)`, the recurrence `r_{n-1}-r_{n+1}=(2n/\kappa)r_n` eliminates to
\[
I_n^{U(1)}:=n\,r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})=0,
\]
with `n=1`: `r_1(r_1-r_3)-2r_2(1-r_2)=0`. Numerical check: U(1) Wilson residual `≤2.2×10^{-16}` for `\kappa=0.5,1,2,5`.

- **U(1) Villain** `r_n=e^{-n^2/(2\kappa)}=q^{n^2}`, `q=e^{-1/(2\kappa)}∈(0,1)`: `n=1` residual is exactly
  \[
  q^2-q^{10}-2q^4(1-q^4)=q^2(1-q^2)^3(1+q^2)>0,
  \]
  so Villain violates the invariant for every `\kappa>0` (`PROVED`).
- **Cyclic `Z_2` heat kernel:** `r_{2k}=1`, `r_{2k+1}=\tanh\kappa`, exactly `\mu_a` with `a=\tanh\kappa`; satisfies `W_n=0` all `n` and U(1) invariant. This corrects the report statement that cyclic laws violate the eliminated invariant (their table tested the parameter-dependent recurrence residual `R_1=r_0-r_2-(2/\kappa)r_1`, which is not the eliminated invariant).
- **Cyclic `Z_q`, `q=3,4,5,6`:** evaluated moments at `\kappa=0.5,1,2` give nonzero U(1) invariant; all violate (`NUMERICAL`).
- **U(1) classification is identical in shape:** bounded solutions of the eliminated recurrence are U(1) Wilson for `\lambda\ne0`, or `\mu=p\delta_0+(1-p)\delta_\pi` for `\lambda=0`; density laws force U(1) Wilson.

---

## 4. Finite truncations and non-Wilson smooth solutions (`PROVED`)

### 4.1 Exact rational finite-`M` non-Wilson positive densities

For any coefficients `r_1,\dots,r_L`, `q(\theta)=1+\sum_{n=1}^L (n+1)r_nU_n(\cos\theta)` is a central single-plaquette density with ratios `r_n` (`U_n=\chi_n`) when positive; a sufficient analytic positivity certificate is `\sum_{n=1}^L(n+1)^2|r_n|<1` since `|U_n|\le n+1`.

- **`M=1` exact rational falsifier:** `r_1=1/10`, `r_2=1/150`, `r_3=r_1-\tfrac32r_2(1-r_2)/r_1=1/1500`, `r_n=0` for `n≥4`. Then `W_1=0` exactly, `W_2=-37/281250\ne0`, and `\sum(n+1)^2|r_n|=353/750<1`; hence `q` is a strictly positive smooth non-Wilson density satisfying `W_1=0`.
- **`M=2` exact rational falsifier:** same `r_1,r_2`, then `q_1=(1-r_2)/r_1=149/15`, `r_3=1/1500`, `r_4=r_2-2q_1r_3=-37/5625`, `r_n=0` for `n≥5`. Then `W_1=W_2=0` exactly, `W_3=11071/25312500\ne0`, and `\sum_{1}^{4}(n+1)^2|r_n|=1429/2250<1`; again a strictly positive smooth density satisfying both finite identities but not Wilson.
- **General finite `M` (`PROVED` existence):** fix `L=M+2` and a Wilson base `q_\beta` (small `\beta`). Choose `(r_1,r_2)` near Wilson values off the 1D Wilson curve; recurrence with `\lambda=(1-r_2)/(2r_1)` determines `r_3,\dots,r_L` smoothly close to Wilson ratios. Then `q_{\rm new}=q_\beta+\sum_{n=1}^L(n+1)(r_n-r_n^W)U_n` is positive smooth for perturbation small, has ratios `r_1,\dots,r_L`, and satisfies `W_1=\dots=W_M=0` exactly while generally `W_{M+1}\ne0`. Hence no finite truncation of the identity system suffices.

### 4.2 No finite character support except Haar (`PROVED`)

If `q` is a trigonometric polynomial of degree `L` (`r_n=0` for `n>L`) and `W_n=0` for all `n`, then `W_L=(L+1)r_L^2=0`, so `r_L=0`; then `W_{L-1}=Lr_{L-1}^2=0`, etc., giving `r_n=0` for all `n≥1`, i.e. Haar `q=1` (degree 0). Thus all `W_n=0` is incompatible with every non-Haar finite character truncation; infinite order and infinite tail are both necessary. This is checked symbolically for `L=1,\dots,5`.

---

## 5. UV positivity boundaries and non-Wilson tail separation

### 5.1 Wilson positivity boundary (`PROVED` + `NUMERICAL`; cites report/151 corrections)

Let `q_N(\theta;\beta)=\sum_{k=0}^N(k+1)r_k(\beta)U_k(\cos\theta)`. As `\beta\to\infty`, `r_k(\beta)\to1` for each fixed `k`, so `q_N` tends to the SU(2) Dirichlet kernel `D_N`; `D_{2m-1}(\pi)=-m(2m+1)<0` and `D_{2m}` is negative at `\theta=2\pi/(N+1)` (`PROVED`; report/147). Hence for every fixed `N`, `\min_\theta q_N(\theta;\beta)<0` for `\beta>\beta_{\rm fail}(N)`, and `N_{\rm pos}(\beta)\to\infty`. For `N=1`, `q_1=1+4r_1\cos\theta`, so `\beta_{\rm fail}(1)` is exactly the root of `r_1(\beta)=1/4`; our 90-digit Decimal bisection gives `1.04445686` (matches `1.04447`).

Using report/151 strict (`Decimal`/Bernstein) corrections, not the earlier `-10^{-10}` grid tolerance: `N_{\rm pos}(20)=44` (old 36), `N_{\rm pos}(30)=66` (old 44), `N_{\rm pos}(40)=88`, `N_{\rm pos}(50)=112` (old 56), `N_{\rm pos}(75)=168`; fixed-`N` strict `\beta_{\rm fail}(N)` for even `N=4,8,12,16,20,24,32,40,44` is `3.0381,4.6284,6.3257,8.0571,9.8048,11.5620,15.0929,18.6369,20.4121`; the old `N=32` value `17.0984` was the depth-`10^{-10}` threshold. Empirical asymptotic slope `\alpha_*=2.2334230637\ldots` solves the report/039 root equation (`QUOTE` from report). Our independent 90-digit check reproduces the certified negative witness at `\beta=20,N=36`, `x=-507309/510916`: `q_{36}(x_w)=-1.358793\times10^{-11}<0`. Along a dyadic character tower the UV/finest rung has the largest effective coupling and is the first positivity failure at fixed `N` (`QUOTE` report/151).

### 5.2 Singular-tail positivity failure (`PROVED`)

For the exceptional center-law `\mu_a`, the same truncated density `q_N(\theta)=\sum_{k=0}^N(k+1)r_kU_k(\cos\theta)` has
\[
q_2(0)=1+2aU_1(0)+3U_2(0)=1+0+3(-1)=-2<0
\]
for every `a`, and at `\theta=\pi/2` only even terms contribute:
\[
q_N(\pi/2)=\sum_{k=0}^{\lfloor N/2\rfloor}(2k+1)(-1)^k=(-1)^m(m+1),\qquad m=\lfloor N/2\rfloor,
\]
which is negative for all `N\equiv2,3\pmod4` (infinitely many `N`). So the Z2-tail family, while an exact positive measure, has character truncations that fail positivity infinitely often-the opposite of Wilson's fixed-`\beta` eventual positivity. This is a sharp finite-truncation/tail discriminator alongside the `r_n\to0` criterion.

---

## 6. External comparison (verified quotes only; no transfer of estimates)

All external items below are context only; none supplies a 4D Wilson intermediate-law theorem or uses the single-plaquette `W_n` invariants, and none is contradicted by our finite-law classification.

- **A. Francescato, 3D SU(2) Wilson at all couplings**, Hexagon `2612.00919v3` (Dec 9, 2026) and `2612.03348v2` (Dec 17, 2026), CC-BY-4.0, AI-generated/unrefereed, explicitly conditioned on arithmetic/implementation certificate hypotheses (`QUOTE` report): transfer-matrix gap uniform in volume, unique periodic limit in dyadic windows, area law for `0<\beta≤1.80`, directional purity/seed certificates. **Not 4D; not a single-plaquette character-ratio classification.** Our finding that `W_n=0` all `n` has a singular Z2 exception warns that a Wilson-manifold test must include absolute continuity/tail decay, not only eliminated recurrence identities.
- **T. Misumi**, arXiv:2612.00849 (Dec 1, 2026): SU(2) Wilson on `R^2×T^2` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0\to0`: vacuum, clustering, area-law upper bound, gap `\to\omega_0`, glueball bound state. **Not `R^4`; no intermediate blocked-law classification.**
- **H. Shen**, arXiv:2611.39042 (Nov 28, 2026): anisotropic lattice Yang-Mills at semi-strong couplings in 3D+ (arbitrary `\beta_{12}`, small `\beta_{13},\beta_{23}`): uniqueness; not crossover/4D weak coupling (`QUOTE` report).
- **R. Nissim**, arXiv:2510.22788 (Oct 2025): U(N) lattice Yang-Mills in the 't Hooft regime: mass gap, unique infinite-volume limit, large-N via `U(1)×SU(N)` random environment; not 4D SU(2) weak coupling all settings (`QUOTE` report).

Internal credit: report introduced `W_n`/`W_1` and the 2D rung-1 leading term; report supplied exact `\kappa=r_2/r_1^2` bounds, strict positivity/interval certificates; report supplied strict `N_{\rm pos}`/`\beta_{\rm fail}` and the report factor-2 correction; report supplied errata/geometry adjudications. We independently re-derived and extended these; the Z2 classification correction to report is ours (`PROVED` above). External credit ledger follows the report survey (`external_research/HANDOFF.md`); no unlicensed material was copied.

---

## 7. Status table and open items

| Item | Result | Label |
|---|---|---|
| Bessel recurrence and `W_n` identity algebra | `W_n= r_nr_{n+1}[(n+1)q_{n+1}-(n+2)q_n]`; recurrence `r_{n+1}=r_{n-1}-\lambda(n+1)r_n` | `PROVED` |
| Wilson-rigidity classification for `r_n\ne0` all `n` | Wilson `I_{n+1}(\beta)/I_1(\beta)` (`\lambda\ne0`) or center mixture `\mu_a=\frac{1+a}{2}\delta_I+\frac{1-a}{2}\delta_{-I}` (`\lambda=0`); density laws ⇒ Wilson/Haar | `PROVED` |
| Counterexample to naive all-measure rigidity | `\mu_a` has `W_n=0` all `n`, non-Wilson; Z2 heat kernel is `a=\tanh\kappa` | `COUNTEREXAMPLE`/`PROVED` |
| U(1)/Villain/cyclic | U(1) Wilson satisfies; Villain residual `q^2(1-q^2)^3(1+q^2)>0`; cyclic `Z_q q≥3` violate; `Z_2` is exceptional | `PROVED` + `NUMERICAL` |
| 2D character-RG rung 1 | `\widetilde W_n(R)>0` for every `n≥1` with exact leading formula | `PROVED` |
| Finite-`M` non-Wilson densities | `M=1,2` exact rational positive examples; all finite `M` by perturbation | `PROVED` |
| Finite character support | all `W_n=0` ⇒ only Haar | `PROVED` |
| UV positivity boundary | fixed-`N` failure; strict `N_{\rm pos}`/`\beta_{\rm fail}` (report/151); `\beta_{\rm fail}(1)=1.04445686`; `q_{36}` witness; center-law `q_N(\pi/2)` alternation | `PROVED` + `NUMERICAL` |
| Zero-pattern classification without density | arbitrary zeros branch `r_k=0,r_{k+1}=r_{k-1}\ne0` not fully classified | `OPEN` |
| Actual 4D SU(2) Wilson proof, intermediate-law all-`f` `(H2)`, continuum gap | unchanged; no claim made | `OPEN` |

---

## 8. Files

- `REPORT.md` - this report.
- `checks.py` - self-contained pure-stdlib checks (exact `Fraction` series/algebra, exceptional family, center-mixture moments, U(1)/Villain/cyclic, rational finite-`M` densities, finite-support impossibility, Decimal UV witness and `\beta_{\rm fail}(1)`).
- `checks.log` - captured output, ending `SUMMARY PASS=80 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
