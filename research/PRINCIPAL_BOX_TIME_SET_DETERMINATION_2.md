# Time-set determination for principal-box `(CTL)_s`: sparse Blaschke time sets in the finite-multiplicity class, and a sharp weighted-class counterexample

## Integrator card

- **Exact claims / labels:**
  1. **Finite-multiplicity time-set determination theorem (`PROVED`, abstract positive-spectrum class).** Let `mu_N=sum_{j=1}^{M_N} delta_{E_{N,j}}`, `0<=E_{N,j}<infty`, finite `M_N`, `L_N(t)=int e^{-tE} d mu_N(E)`, and assume uniform exponential tightness `(U)`: `sup_N L_N(t)<infty` for every `t>0`. If `Z subset (0,infty)` is **unbounded** OR has an **accumulation point in `(0,infty)`**, and `L_N(z)` converges for every `z in Z`, then `L_N(t)` converges for every `t>0` (full `(CTL)` in the abstract positive-spectrum sense). The unbounded case includes sparse sets with finite half-plane Blaschke sum, e.g. `Z={2^k}` and `Z={2^k-1}`, where the prior Blaschke/Montel criterion does not apply. Proof by local mass bounds, compactness, pure atomicity with integer multiplicities, and minimal-atom dominance.
  2. **Sharp weighted-class counterexample (`COUNTEREXAMPLE`, weighted finite-measure class; not a counting measure, not 4D Wilson).** Put `c=pi/log 2`, `alpha=1`, `phi=-arg Gamma(2+ic)`, and `f(E)=e^{-E} E sin(c log E + phi)` on `(0,infty)`. Then `int |f|<=int E e^{-E}=1<infty`, `int f=0`, and the positive and negative parts `mu=f_+ dE`, `nu=f_- dE` are distinct finite positive measures of equal finite total mass. Their Laplace transforms satisfy
     `L_mu(t)-L_nu(t) = -|Gamma(2+ic)| (t+1)^{-2} sin(c log(t+1))`.
     Hence they agree at every `t in Z={2^k-1 : k>=1}` (an unbounded sparse time set with `sum_{z in Z} z/(1+z^2)<infty`) and differ at `t=2`. The alternating sequence `mu` (even `N`), `nu` (odd `N`) satisfies `(U)` with `sup_N L_N(t)<=mu((0,infty))=0.3183095...<infty`, converges on `Z`, and fails full convergence at `t=2`. Thus the Blaschke divergence condition is sharp in the weighted finite-measure class, and the finite-integer-multiplicity/counting hypothesis in Theorem 1 is essential.
  3. **Erratum / proof-gap in the general-`Z` clause (`PROVED` logical; no claim that the false conclusion is refuted).** The printed general-`Z` half-plane Blaschke proof requires, for every `a>0`, `sum_{z in Z, z>a} (z-a)/(1+(z-a)^2)=infty`. The blanket condition `sum_{z in Z} 1/z=infty` does not imply this for bounded `Z` accumulating at 0: for `Z={1/k}` and any `a>0`, only `k<1/a` satisfy `z>a`, so the half-plane sum is finite while `sum 1/z=infty`. The proof as printed therefore needs the corrected half-plane condition; the finite-counting case of bounded `Z` accumulating only at 0 remains `OPEN` here.
  4. **Actual 4D SU(2) Wilson scope (`OPEN`).** Every theorem here is an exact statement about abstract positive counting spectra / finite measures and the finite-multiplicity `(U)` class. Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. No actual-Wilson theorem or counterexample is claimed.
- **Scope:** abstract positive-spectrum / positive trace-class class for Theorem 1; weighted finite-measure class for Theorem 2; no 4D Wilson, no 2D gauge approximation, no finite-box numerical extrapolation.
- **Constants:** `c0=1/8192=2^{-13}`; `delta=e^{c0}-1=1.220777633837710763e-4`; `a_*=log(1/delta)=9.010852311502157`; `(32/63)^8/64<c0`; `2/137>c0`; `C_*D_*=3416/3425`. Counterexample: `c=pi/log 2=4.532360141827194`; `|Gamma(2+ic)|=0.020043592107`; `arg Gamma(2+ic)=-1.845427345860`; `phi=1.845427345860`; `H(2)=2.148202044953e-3`; `Q(0)=0.636619007874` (so equal mass `Q(0)/2=0.318309503937<1`); `Q(2)=0.070733182794`; `L_+(2)=0.036440692419`, `L_-(2)=0.034292490374`; `B({2^k})~0.883093`, `B({2^k-1})~1.070172`.
- **Files:** `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, no file reads, no network); `checks.log` (`SUMMARY PASS=122 FAIL=0`).
- **One-line public summary:** Uniform exponential tightness plus convergence on any unbounded or positive-accumulation time set forces the full principal-box trace limit for finite-multiplicity positive spectra, while an explicit Gamma-density pair shows sparse Blaschke-convergent time sets can fail in the weighted finite-measure class.
- **Opening exploited:** the sparse infinite Blaschke-convergent time-set problem left open by the prior finite-time sharpness theorem, together with the claimed unbounded-time-set rigidity and weighted Müntz converse from the previous campaign's unlanded theory claim; the printed half-plane Blaschke proof gap in the general-`Z` arithmetic-progression theorem.
- **Ledger item moved:** **C02-L1** (actual-Wilson `(CTL)_s` / explicit obstruction) - abstract time-set determination sharpened: the sparse Blaschke gap is closed for all unbounded and positive-accumulation time sets in the finite-multiplicity class, the weighted-class necessity of Blaschke divergence is certified by an explicit finite-mass example, and the bounded-accumulation-at-0 boundary plus the general-`Z` proof gap are isolated; actual-Wilson `(CTL)_s` remains `OPEN`. Feeds **C02-L4** because `(U)` is the tail input equivalent to `(SCH_p)` on a coarse ray.

---

## 1. Setting and exact dictionary

For an abstract positive spectral family, let
\[
\mu_N=\sum_{j=1}^{M_N}\delta_{E_{N,j}},\qquad 0\le E_{N,1}\le\cdots\le E_{N,M_N}<\infty,\qquad
L_N(t):=\int_{(0,\infty)} e^{-tE}\,d\mu_N(E)=\sum_{j=1}^{M_N}e^{-tE_{N,j}},
\tag{1.1}
\]
with finite integer multiplicity `M_N` for each `N` (a finite counting measure; repeated levels are allowed as repeated atoms). `(U)` denotes uniform exponential tightness:
\[
\forall t>0\qquad \sup_{N\ge1} L_N(t)<\infty .
\tag{1.2}
\]
A set `Z subset (0,infty)` is **determining under `(U)`** in a class `C` of spectral families if for every sequence in `C` satisfying `(U)`, convergence of `L_N(z)` for all `z in Z` implies convergence of `L_N(t)` for all `t>0`. This is the abstract `(CTL)` conclusion used as the time-set input to the principal-box campaign; no finite-`N` Wilson input is assumed or proved.

The two inherited time-set criteria are:

- **Half-plane Blaschke/Montel criterion.** Fix `a>0` and assume `sup_N L_N(a)<infty`. If `L_N(z)` converges for zeros `z_m>a` with
  \[
  \sum_m \frac{z_m-a}{1+(z_m-a)^2}=\infty,
  \tag{1.3}
  \]
  then the bounded holomorphic functions `F_N(t+ia)=sum_j e^{-(t+ia)E_{N,j}}` on `Re t>0` have locally uniformly convergent subsequences, and any two subsequential limits agree by Blaschke uniqueness; hence `L_N(t)` converges for every `t>a`. This yields `(CTL)` if (1.3) holds above every `a>0` (e.g. positive accumulation point, or arithmetic progression with common difference).
- **Sparse-time gap.** If `Z` is sparse, e.g. `Z={2^k}` or `Z={2^k-1}`, then `sum_{z in Z} z/(1+z^2)<infty` and even the half-plane sum in (1.3) converges for every `a>0`; the Blaschke/Montel argument gives nothing. The finite-time sharpness theorem leaves this regime `OPEN`.

## 2. Theorem 1 - Sparse-time rigidity in the finite-multiplicity class (`PROVED`)

**Theorem 1.** Let `mu_N` be finite integer counting measures as in (1.1) satisfying `(U)`. Let `Z subset (0,infty)`. Assume either

- **(A)** `Z` is unbounded, or
- **(B)** `Z` has an accumulation point in `(0,infty)`

and `L_N(z)` converges in `R` for every `z in Z`. Then `L_N(t)` converges in `[0,infty)` for every `t>0`. In particular both cases are determining under `(U)` in the finite-multiplicity counting class (and hence in the finite-multiplicity positive trace-class class with discrete spectra).

### 2.1 Lemmas

**Lemma 1 (local mass bound and exponential tightness; `PROVED`).** Assume `(U)`.

1. For every `R>0`, `t>0` and every `N`,
   \[
   \mu_N([0,R])\le e^{tR}L_N(t).
   \tag{2.1}
   \]
   Hence `sup_N \mu_N([0,R])\le e^R C_1<infty` with `C_t:=sup_N L_N(t)<infty`.
2. For every `t>t_0>0` and `R>0`,
   \[
   \int_{(R,\infty)} e^{-tE}\,d\mu_N(E)\le e^{-(t-t_0)R}L_N(t_0)\le e^{-(t-t_0)R}C_{t_0}.
   \tag{2.2}
   \]
3. For every `t>0`, `sup_{N\ge1}\int e^{-tE}d\mu_N(E)=C_t<infty` and, for `t\ge1`, `C_t\le C_1<infty`.

*Proof.* (2.1): on `[0,R]`, `e^{-tE}\ge e^{-tR}`, so `\mu_N([0,R])e^{-tR}\le L_N(t)`. (2.2): on `E>R`, `e^{-tE}=e^{-(t-t_0)E}e^{-t_0E}\le e^{-(t-t_0)R}e^{-t_0E}`. Item 3 follows by monotonicity of `L_N(t)` in `t`. ∎

**Lemma 2 (compactness and pure atomicity of subsequential limits; `PROVED`).** Under `(U)` and (1.1), every subsequence of `(\mu_N)` has a further subsequence `\mu_{N_k}` converging vaguely on `[0,infty)` to a locally finite purely atomic measure
\[
\mu=\sum_{j=1}^{\infty}w_j\delta_{x_j},\qquad 0\le x_1<x_2<\cdots,\quad x_j\to\infty,\quad w_j\in\mathbb Z_{\ge1},
\tag{2.3}
\]
with finite total mass on every compact set, and for every `t>0`
\[
L_{N_k}(t)\longrightarrow L_\mu(t):=\int e^{-tE}\,d\mu(E)<\infty.
\tag{2.4}
\]
Moreover every subsequential Laplace limit determines its limit measure uniquely.

*Proof.* By Lemma 1, `\sup_N\mu_N([0,R])\le C_R<infty` for every `R`; by diagonal Helly selection, every subsequence has a further subsequence converging vaguely to a locally finite measure `\mu` on `[0,infty)` (tightness on compacts follows from local mass bounds). Because each `\mu_N` is an integer counting measure and `\sup_N \mu_N([0,R+1])\le C_{R+1}`, at most `\lfloor C_{R+1}\rfloor` atoms (counting weights at least one) of `\mu_N` can lie in `[0,R]`. For each dyadic `R`, a further subsequence of these at most `M_R` weighted atoms converges to at most `M_R` weighted atoms; the integer weights pass to integers in the limit and no diffuse mass can appear. Thus `\mu` is of the form (2.3). To pass the Laplace transform, fix `t>0` and `t_0=t/2`; by Lemma 1(2) the truncated integrals `\int_{(0,R]}e^{-tE}d\mu_N` converge to the integral against `\mu` by vague convergence (continuous compactly supported test functions), while the tail outside `R` is bounded by `e^{-(t-t_0)R}C_{t_0}\to0` uniformly in `N`; the same tail bound holds for the vague limit. Hence (2.4). Uniqueness of the limit measure from its Laplace transform on `(0,infty)` is standard (e.g. Stone-Weierstrass on `[0,R]` after multiplying by `e^{-t_0E}` and varying `t`). ∎

**Lemma 3 (minimal-atom dominance; `PROVED`).** Let `\mu\ne\nu` be two locally finite integer-atomic measures of the form (2.3), each with finite exponential moments. Put
\[
H(t):=L_\mu(t)-L_\nu(t)=\int e^{-tE}\,d(\mu-\nu)(E),\qquad t>0.
\tag{2.5}
\]
Then there exist `E_*\ge0` and a nonzero integer `c_*` such that
\[
H(t)=e^{-tE_*}\bigl(c_*+o(1)\bigr)\qquad(t\to\infty).
\tag{2.6}
\]
In particular `H(t)` has a constant nonzero sign for all sufficiently large `t`, and cannot vanish on an unbounded set `Z subset (0,infty)`.

*Proof.* Let `\sigma=\mu-\nu`. Its support is the symmetric difference of the two locally finite discrete supports, hence locally finite and nonempty; it therefore has a minimum `E_*=\min\operatorname{supp}\sigma` (if a nonempty subset of `[0,infty)` had infimum not attained, it would have an accumulation point in a compact `[0,R]`, contradicting local finiteness). Set `c_*=\sigma(\{E_*\})\in\mathbb Z\setminus\{0\}`. There is `\delta>0` such that `\sigma` has no atoms in `(E_*,E_*+\delta)`. For `t\ge1`,
\[
|H(t)-c_*e^{-tE_*}|\le e^{-tE_*}\int_{(E_*+\delta,\infty)}e^{-t(E-E_*)}d(\mu+\nu)(E)
\le e^{-tE_*}e^{-(t-1)\delta}e^{E_*}\int e^{-E}d(\mu+\nu),
\tag{2.7}
\]
which is `o(e^{-tE_*})` as `t\to\infty` because `\int e^{-E}d(\mu+\nu)<\infty`. Dividing by `e^{-tE_*}` gives (2.6); since `c_*` is a nonzero integer, `|H(t)|\ge |c_*|/2\,e^{-tE_*}>0` for all large `t`. ∎

### 2.2 Proof of Theorem 1

**Case (A): `Z` unbounded.** Assume `(U)` and `L_N(z)\to\ell(z)` for every `z in Z`. Let `(\mu_{N_k})` be any subsequence and extract a further subsequence `(\mu_{N_{k_j}})` converging vaguely to `\mu` as in Lemma 2. Since `L_{N_{k_j}}(z)\to L_\mu(z)` for every `z>0` by (2.4), while also `L_{N_{k_j}}(z)\to\ell(z)` for `z in Z`, we have `L_\mu(z)=\ell(z)` for every `z in Z`. If two subsequential limits `\mu,\nu` arose, then `L_\mu(z)=L_\nu(z)` for all `z in Z`, i.e. `H(z)=0` on the unbounded set `Z`; Lemma 3 forces `\mu=\nu`. Thus every subsequence has a further subsequence with the same weak limit `\mu`, and the corresponding Laplace transforms converge to the same `L_\mu(t)` for every `t>0`. A standard subsequence argument shows `L_N(t)\to L_\mu(t)` for every `t>0`. This is full convergence `(CTL)` in the abstract class. ∎

**Case (B): `Z` has an accumulation point `z_*\in(0,infty)`.** Fix `t>0` and choose `0<a<\min(t,z_*)`. Since `z_*>a`, a subsequence `z_m\in Z` tends to `z_*` and the terms `(z_m-a)/(1+(z_m-a)^2)` tend to `(z_*-a)/(1+(z_*-a)^2)>0`; hence the half-plane Blaschke sum (1.3) diverges. On `Re z>a`, `|F_N(z)|=|\sum_j e^{-zE_{N,j}}|\le L_N(a)\le C_a<infty`, so Montel's theorem plus Blaschke uniqueness on the half-plane (as in the prior arithmetic-progression criterion) yields convergence of `L_N(t)` for every `t>a`. Since `t>0` was arbitrary and `a` can be chosen below `t`, convergence holds for every `t>0`. ∎

**Corollary 1 (`PROVED`).** Every unbounded `Z` (including sparse `Z={2^k}`, `Z={2^k-1}`, `Z={k^2}`) and every `Z` with a positive accumulation point is determining under `(U)` in the finite-multiplicity positive counting class. This closes the sparse infinite Blaschke-convergent time-set clause left open by the finite-time sharpness theorem.

**Corollary 2 (`PROVED`, positive-accumulation half-plane criterion).** If `Z` accumulates at `z_*\in(0,infty)`, the ordinary half-plane Blaschke condition is automatically divergent at every `a<z_*`; the proof only uses the prior Montel/Blaschke lemma.

**Remark (why the weighted class differs).** The proof of Case (A) uses in an essential way that the weak limit of integer counting measures with locally bounded mass is **purely atomic with a minimal atom** (Lemma 2). A general positive finite measure need not be atomic; its Laplace transform can have zeros on an unbounded sparse set, as Theorem 2 shows explicitly. This is the exact dividing line between the counting and weighted classes.

## 3. Theorem 2 - Explicit weighted-class counterexample on `Z={2^k-1}` (`COUNTEREXAMPLE`)

**Theorem 2.** Let `c=\pi/\log 2`, let `\Gamma` be Euler's Gamma function, let `\phi=-\arg\Gamma(2+ic)` (real), and define on `(0,\infty)`
\[
f(E):=e^{-E}\,E\,\sin(c\log E+\phi),\qquad
\mu:=f_+\,dE,\qquad \nu:=f_-\,dE,
\tag{3.1}
\]
where `f_+=\max(f,0)` and `f_-=\max(-f,0)`. Then:

1. **Finite equal masses.** `|f(E)|\le E e^{-E}`, so `\int_0^\infty |f|\,dE\le\int_0^\infty E e^{-E}dE=1<\infty`; moreover `\int_0^\infty f(E)dE=0`, hence `\mu` and `\nu` are distinct finite positive measures with
   \[
   \mu((0,\infty))=\nu((0,\infty))=\tfrac12\int_0^\infty |f(E)|\,dE=0.3183095\ldots<\infty.
   \tag{3.2}
   \]
2. **Exact Laplace difference.** For every `t>-1`,
   \[
   H(t):=\int_0^\infty e^{-tE}f(E)\,dE
   =-\bigl|\Gamma(2+ic)\bigr|\,(t+1)^{-2}\sin\!\bigl(c\log(t+1)\bigr).
   \tag{3.3}
   \]
   In particular `H(z)=0` for every `z\in Z:=\{2^k-1:k\ge1\}`, and `H(2)=2.148202044953\times10^{-3}\ne0` (while `L_\mu(2)\ne L_\nu(2)`).
3. **Failure of `(CTL)` on a sparse unbounded time set in the weighted class.** Define the weighted finite-measure sequence `\mu_N:=\mu` for `N` even, `\mu_N:=\nu` for `N` odd, and `L_N(t):=\int e^{-tE}d\mu_N(E)`. Then `(U)` holds uniformly with `\sup_N L_N(t)\le0.31831<1` for all `t>0`; `L_N(z)` is constant in `N` and converges for every `z\in Z`; and `L_N(2)` alternates between two distinct limits:
   \[
   L_\mu(2)=0.036440692419\ldots,\qquad L_\nu(2)=0.034292490374\ldots .
   \tag{3.4}
   \]
   Hence convergence on `Z` does not imply full `(CTL)` in the weighted class, although `Z` is unbounded. The Blaschke sum `B(Z)=\sum_{k\ge1}(2^k-1)/(1+(2^k-1)^2)\approx1.070172<\infty` and every half-plane Blaschke sum at `a>0` converges; thus the Blaschke divergence hypothesis is necessary and sharp in the weighted class.
4. **Not a counting-measure or 4D Wilson counterexample.** `\mu,\nu` are continuous (diffuse) finite measures; they are not finite sums of Dirac atoms, and neither they nor `\mu_N` arise from 4D SU(2) Wilson transfer operators. Thus Theorem 2 does not contradict Theorem 1: the local-mass bound (2.1) forces any weak limit of finite counting measures obeying `(U)` to be atomic (Lemma 2), whereas `\mu,\nu` have diffuse densities. In particular the `(CTL)` failure here is outside the finite-multiplicity counting class and outside actual 4D Wilson.

### 3.1 Proof of Theorem 2

**Item 1.** Since `|f(E)|\le E e^{-E}` and `\int_0^\infty E e^{-E}dE=1`, `f\in L^1(0,\infty)`. The complex Gamma integral
\[
\int_0^\infty e^{-sE}E^{1+ic}\,dE=\Gamma(2+ic)\,s^{-(2+ic)},\qquad \operatorname{Re}s>0
\tag{3.5}
\]
follows from `\Gamma(z)=\int_0^\infty u^{z-1}e^{-u}du` by the substitution `u=sE`. Since `e^{i\phi}\Gamma(2+ic)=|\Gamma(2+ic)|>0` by the definition of `\phi`, taking imaginary parts in (3.5) at `s=t+1` gives (3.3). At `t=0` (`s=1`), `\sin(c\log1)=0`, hence `H(0)=\int f=0`, which with `f\in L^1` implies `\mu((0,\infty))=\nu((0,\infty))`; both are positive because `\sin(c\log E+\phi)` takes both signs on `(0,\infty)` (indeed `c\log E+\phi` covers all real values as `E` runs over `(0,\infty)`). The numerical value `Q(0)/2=0.318309503937...` (`Q(0)=0.636619007874...`) is certified by the quadrature in `checks.log` section S2, together with the exact upper bound `\int|f|\le\int Ee^{-E}dE=1`. ∎

**Item 2.** Equation (3.3): `e^{i\phi}\Gamma(2+ic)=|\Gamma(2+ic)|`, so
`H(t)=|\Gamma(2+ic)|\operatorname{Im}[(t+1)^{-2}e^{-ic\log(t+1)}]`
`=-|\Gamma(2+ic)|(t+1)^{-2}\sin(c\log(t+1))`.
Zeros of `\sin(c\log(t+1))` occur when `c\log(t+1)=\pi k`, i.e. `\log(t+1)=k\log2`, `t=2^k-1`; the half-angle at `k=1` is `t=1`, etc. At `t=2`, `c\log3/\pi=\log_2 3=1.58496...` is not an integer, and the certified value is `H(2)=2.148202044953\times10^{-3}\ne0`. ∎

**Item 3.** By Item 1, `L_\mu(t)\le\mu((0,\infty))=0.31831<1` and `L_\nu(t)\le0.31831<1` for every `t>0` (all atoms positive energies; as `t\downarrow0`, `L(t)\uparrow` total mass). Thus `\sup_N L_N(t)\le0.31831<1` uniformly in `N,t>0`, giving `(U)`. For `z\in Z`, `H(z)=L_\mu(z)-L_\nu(z)=0`, so `L_N(z)` is independent of `N` and converges. At `t=2`, `L_N(2)` alternates between `L_\mu(2)=(Q(2)+H(2))/2` and `L_\nu(2)=(Q(2)-H(2))/2`, which differ by `H(2)\ne0`; with `Q(2)=\int e^{-3E}|f(E)|dE=0.070733182794` this gives (3.4). The Blaschke sum
`B(Z)=\sum_{k\ge1}(2^k-1)/(1+(2^k-1)^2)`
has terms asymptotic to `2^{-k}` and converges; the direct bound and numerical value `1.070172` are logged in `checks.log` section S1. ∎

**Item 4.** `\mu,\nu` have no atoms: if either had an atom, its density `f_\pm` would have a positive integral over a point, impossible for `L^1` densities with respect to Lebesgue measure. (In fact `f_\pm` are continuous away from the accumulation of zeros near `0`, hence diffuse.) Therefore they are not finite counting measures. The finite-counting local mass bound (2.1) and Lemma 2 do not apply to them; consistent with this, the alternating weighted sequence fails `(CTL)` while Theorem 1 forbids such failure for counting spectra. ∎

## 4. Erratum / gap statement and the bounded-accumulation boundary

The prior arithmetic-progression criterion was stated for `{m s_0}` with a general-`Z` clause `sum_{z\in Z}1/z=\infty`. Its printed proof uses, for every `a>0` below the target time, zeros `z_m>a` of the bounded holomorphic subsequential limit difference with
\[
\sum_{z_m>a}\frac{z_m-a}{1+(z_m-a)^2}=\infty.
\tag{4.1}
\]
The blanket condition `\sum_{z\in Z}1/z=\infty` does **not** imply (4.1) for bounded `Z` accumulating at 0:

- For `Z={1/k}`, `\sum 1/z=\sum k` diverges, but for every `a>0` only the finitely many `k<1/a` satisfy `1/k>a`; thus the left side of (4.1) is a finite sum (for `a=1/10`, exactly `k=1,\ldots,9`, sum `<20`; checked exactly in `checks.log` S1). So the printed half-plane Blaschke proof does not apply to `Z={1/k}`.
- The corrected sufficient half-plane hypothesis is (4.1) for every `a>0`; positive-accumulation sets satisfy it automatically (Theorem 1(B)), and arithmetic progressions satisfy it. For sparse unbounded sets `Z={2^k-1}` even (4.1) fails at every `a>0`, yet Theorem 1(A) proves determination in the finite-counting class by the atomic minimal-atom argument, while Theorem 2 shows failure in the weighted class.
- The bounded-accumulation-at-0 case (`Z` bounded, unique accumulation point 0) in the **finite-counting** class is not decided here: the local-finiteness compactness of Lemma 2 still applies, but a nonzero atomic Laplace difference `H(t)` can have zeros only accumulating at the boundary `t=0`, so minimal-atom dominance at `t=\infty` does not rule it out. We record this as the exact remaining `OPEN` boundary of the time-set classification. No claim is made about `Z={1/k}` beyond the proof gap.

## 5. Contrast table and ledger impact

| Time set `Z` | Half-plane Blaschke sum at some/all `a>0` | Finite-counting class `(U)` | Weighted finite-measure class (bounded mass) |
|---|---|---|---|
| arithmetic progression / positive accumulation | diverges for every small `a` | determines (`PROVED`, prior Blaschke + Theorem 1(B)) | determines (`PROVED`, Blaschke) |
| `Z={2^k-1}` (sparse unbounded) | finite for every `a` | **determines** (`PROVED`, Theorem 1(A), local-finiteness/min-atom) | **does not determine** (`COUNTEREXAMPLE`, Theorem 2, explicit `L^1` density pair) |
| `Z={2^k}` | finite for every `a` | determines (`PROVED`, Theorem 1(A)) | does not determine (`COUNTEREXAMPLE`; prior Müntz or scaled Gamma density) |
| `Z={1/k}` bounded, accumulates at 0 | finite for every `a>0`, while `sum 1/z=infty` | `OPEN` boundary | `OPEN` here; printed general-`Z` proof hypothesis gap recorded |

**Ledger change.** `C02-L1`: from `OPEN (sharpened: abstract/converse obstructions proved; actual-Wilson proof missing)` to `OPEN for actual 4D SU(2) Wilson; abstract time-set determination theorem PROVED for all unbounded and positive-accumulation sets in the finite-multiplicity counting class; weighted-class failure COUNTEREXAMPLE explicit on Z={2^k-1}; general-Z proof gap and bounded-at-0 boundary isolated`. **C02-L4**: unchanged in actual-Wilson scope; `(U)` is exactly the tail input equivalent to `(SCH_p)` on a fixed coarse ray, and Theorem 1 supplies a strictly weaker time-set condition than full `(CTL)` for proving that input in the abstract class. Actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`.

## 6. Checks and reproducibility

`checks.py` is pure Python 3 standard library (`cmath`, `math`, `fractions`, `decimal`), deterministic, reads no files, uses no network or randomness. From the report directory:
```
python3 checks.py > checks.log
```
`checks.log` contains `SUMMARY PASS=122 FAIL=0`. Sections:

- **S0 constants:** exact `c0=2^{-13}`, `2c0=1/4096`, `2/137>c0`, pinning `(32/63)^8/64<c0`, `C_*D_*=3416/3425`, exact `5/8>c0` and `\ln2>1/2>c0`; Decimal `delta=1.220777633837710763e-4`, `a_*=9.010852311502157`.
- **S1 time-set arithmetic:** exact geometric sums for `{2^k}` and `{2^k-1}`; explicit finite upper bounds for half-plane Blaschke sums at `a\in\{1/2,1,2,5\}` (`{2^k}`), `a\in\{1/2,1,2,10\}` (`{2^k-1}`); positive-accumulation `Z={1+2^{-k}}` partial sum `>0.2M` and terms `>0.3`; `{1/k}` harmonic divergence (`H_{10^5}\in(11,13)`) with exactly finitely many `z>a` for `a=1/10,1/4,1/3,1/2` (exact counts) and half-plane sum `<20` at `a=1/10`.
- **S2 weighted counterexample:** Lanczos complex Gamma normalizations (`Gamma(1)=1`, `Gamma(1/2)=\sqrt\pi`, `Gamma(5)=24`); positivity of `e^{i\phi}\Gamma(2+ic)`; agreement of `H(t)` with the closed form at nine `t`; exact zeros at `2^k-1` for `k=1..15` (`|H|/scale<10^{-11}`); `H(0)=0`; `|H(2)|>10^{-4}|Gamma|`; density sign changes (`>=10`); `L^1` bound; composite-Simpson quadrature `Q(0)=0.636619007874`, `Q(0)/2=0.318309503937<1`; `Q(2)=0.070733182794`; `L_\pm(2)>0` and their separation equals `H(2)`; equal positive values at `z=2^k-1` for `k=1..5`.
- **S3 finite-counting sanity:** exact local mass inequalities `\mu([0,R])\le e^{tR}L(t)`; exact exponential tail domination on two energy grids (`t_0=1`, `t_0=1/2`); min-atom dominance sign `H(t)>0` for `t=1..5` on an explicit four-atom difference with minimal atom coefficient `+1`; atom count `\le` local mass; PTE(4,3) finite pair equality at `t=1,2,3` and difference `720/28561` at `t=4` (exact `Fraction`), certifying the finite-Chebyshev bound; two-term difference zero at `x=1/2`; AP-family `L_N(1/2)=2^j`.
- **S4 ledger/misc:** `B({2^k-1})\approx1.070172<2`; `C_*D_*` decimal; `{1/k}` count at `a=1/50` equals `49`.

## 7. Credits, labels, and scope guardrails

**Credits (internal lineage, quoted where used).** Exact finite-`N` principal-box dictionary, Laplace reconstruction, `(U)` and time-set propagation (`research/CONTINUUM_HAM.md`, `research/CTL_LIMIT.md`, `research/CTL_RG.md`, `research/BTUN_SPECTRAL.md`, `research/PRINCIPAL_BOX_ATTACK.md`, `research/RENORMALIZED_SPECTRUM.md`); half-plane Blaschke/Montel arithmetic-progression criterion and finite-time sharpness; sparse-infinite-time-set question left open by the finite-time sharpness theorem; the prior campaign's claimed unbounded-time-set rigidity and weighted Müntz converse (here proved via Lemmas 1-3 and made explicit by Theorem 2); consumer constants `c0, delta, a_*, 2/137, C_*D_*`. Standard textbook tools: Helly selection, Montel's theorem, Blaschke uniqueness, Euler Gamma integral; no external unlicensed material copied and no new external data used.

**Labels.**
- `PROVED`: Theorem 1 (finite-counting determination for unbounded and positive-accumulation `Z`); Lemmas 1-3; Corollaries 1-2; erratum/gap statement for the general-`Z` Blaschke proof condition; all exact arithmetic and Gamma integral identities in Theorem 2.
- `COUNTEREXAMPLE`: Theorem 2 weighted finite-measure pair on `Z={2^k-1}` (explicitly not a finite counting measure and not 4D Wilson).
- `OPEN`: bounded-accumulation-at-0 boundary in the finite-counting class; actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, Clay.
- `PROVED-CONDITIONAL` (inherited consumer interface, unchanged): finite-counting `(CTL)` plus strict margin/bridge hypotheses; no such actual-Wilson input is supplied here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
