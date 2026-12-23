# Adversarial red-team: an explicit positive class law with exact Bessel-recurrence invariants and a zero character ratio

**Role:** C14 X1 · **Scope:** single-plaquette SU(2) character laws / intermediate-law diagnostics.
**Labels:** `COUNTEREXAMPLE` (to unrestricted probability-measure rigidity), `PROVED` (exact measure/W_n theorem and endpoint obstruction), `ERRATUM` (a prior report algebra).

---

## 0. Result in one screen

1. **Main counterexample (`PROVED` exact measure; `COUNTEREXAMPLE` to unrestricted Wilson-rigidity classification).** For every real parameter `lambda` with `|lambda| >= 2`, put
   \[
   d=1+6\lambda^2,\qquad r_1=\frac{3\lambda}{d},\qquad r_2=\frac{1}{d},
   \]
   and define character ratios
   \[
   r_0=1,\quad r_1=\frac{3\lambda}{d},\quad r_2=\frac{1}{d},\quad
   r_3=0,\quad r_{2k}=\frac{1}{d}\ (k\ge2),\quad r_{2k+1}=0\ (k\ge2).
   \]
   Then:
   - `W_n(r)=0` for every `n >= 1`, where
     `W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})`;
   - `|r_n| <= 1` for every `n` (indeed `|r_1| <= 3/(2 sqrt 6) < 1`, `0<r_2<=1/25`);
   - `r` is realized by the **central positive probability measure**
     \[
     \mu_\lambda=\frac{r_2}{2}\bigl(\delta_I+\delta_{-I}\bigr)
       +q_\lambda(\theta)\,dU,\qquad
     q_\lambda(\theta)=1-r_2+12\lambda r_2\cos\theta ,
     \]
     where `dU` is normalized SU(2) Haar measure. Positivity follows from
     `q_lambda >= 1-r_2-12|lambda|r_2 = 6|lambda|(|lambda|-2)/(1+6 lambda^2) >= 0`; normalization is `int q_lambda dU=1-r_2`, and the atoms have total mass `r_2`.
   - `mu_lambda` is **not** Haar, **not** a finite-`beta` Wilson law, **not** centre-supported, and **not** absolutely continuous. Its first zero is `r_3=0`.
   - Canonical rational point `lambda=2`:
     \[
     (r_n)=(1,\tfrac{6}{25},\tfrac{1}{25},0,\tfrac{1}{25},0,\tfrac{1}{25},0,\ldots),
     \]
     \[
     \mu_2=\tfrac{1}{50}(\delta_I+\delta_{-I})
       +\tfrac{24}{25}(1+\cos\theta)\,dU .
     \]
2. **Why this matters / adversarial adjudication.** A prior report §0(1) and its zero-case discussion claim that `W_n=0` all `n` for a gauge-invariant single-plaquette **probability measure** forces Wilson or centre-supported atomic law (with the probability bound `|r_n|<=1` called load-bearing). `mu_2` is a probability measure, satisfies `|r_n|<=1` and all `W_n=0`, yet is none of those laws. What survives is exactly the **absolutely continuous / decaying-tail** rigidity theorem: `r_n -> 0` plus `W_n=0` forces Haar or Wilson, and `L1` density gives `r_n -> 0` by Riemann-Lebesgue. The unrestricted zero-pattern classification of a prior report is therefore genuinely larger than centre mixtures: a positive zero-containing branch exists.
3. **Errata (`ERRATUM`, exact arithmetic).**
   - a prior report Lemma 3/§2.1 states that on `r_{2k}=1,r_{2k+1}=a` one has `W_1=-3a(1-a)` and hence `a in {0,1}`. With the paper's own `W_n` convention,
     `W_1=2r_1(r_1-r_3)-3r_2(1-r_2)=2a(a-a)-3\cdot1(1-1)=0` for **all** `a`; `-3a(1-a)` is not `W_1`. This is why the centre-mixture branch is the whole segment `a in [-1,1]` (as prior reports correctly have).
   - a prior report's finite-truncation witness attribution `r_6=961/64` belongs to its `N=2` witness; the `N=1` recurrence gives `r_6=541/36>1` (confirming a prior report E360-04).
4. **Even-first-zero algebraic family (`PROVED` algebraic; non-positive).** For every `a in [-1,1]`, `(1,a,0,a,0,a,0,...)` satisfies `W_n=0` all `n` with `|r_n|<=1` and first zero `p=2`; it is not positive-measure-realizable: its odd tail `(n+1)a` on `n>=3` produces endpoint double-pole weights `+a/2` at `+1` and `-a/2` at `-1`, one negative for `a != 0`.
5. **Actual 4D SU(2) Wilson status:** unchanged, `OPEN`. Nothing here proves or refutes actual-Wilson `(H2)`, `SDPI`, `(M2)`, or the mass gap; this is an exact single-plaquette class-law counterexample and rigidity-hypothesis audit.

---

## 1. Proof of the main theorem

### 1.1 Character moments of `mu_lambda`

For central `mu`, `M_n=int chi_n dmu=(n+1)r_n`, `chi_n(cos theta)=U_n(cos theta)=sin((n+1)theta)/sin theta`, `chi_1=2 cos theta`, `int chi_n chi_m dU=delta_{nm}`.

Endpoint atoms give `M_n^{atom}=(r_2/2)(1+(-1)^n)(n+1)`, i.e. `(n+1)r_2` for even `n`, `0` for odd `n`. The density `q_lambda=A+B chi_1` with `A=1-r_2`, `B=2r_1=6 lambda r_2` has Haar moments `M_n^{dens}=A delta_{n0}+B delta_{n1}` (character orthogonality). Hence
- `M_0=r_2+A=1`;
- `M_1=B=2r_1`;
- `M_2=3r_2`, `M_{2k}=(2k+1)r_2` (`k>=2`), `M_{2k+1}=0` (`k>=1`).
Thus `(n+1)r_n=M_n` for all `n`, and `mu_lambda` realizes `r`. Positivity holds iff `q_lambda(theta)>=0` for all `theta`, i.e. `|B|<=A`; `B=6 lambda r_2`, `A=6 lambda^2 r_2`, so `|6 lambda r_2| <= 6 lambda^2 r_2` iff `|lambda|>=2`. Normalization: `int q_lambda dU=A=1-r_2`, total mass `r_2+A=1`. ∎

### 1.2 Verification of `W_n=0`

For `n=1`:
`2r_1(r_1-r_3)-3r_2(1-r_2)=2r_1^2-3r_2(1-r_2)`.
Using `r_1=3 lambda r_2` and `r_2=1/(1+6 lambda^2)`:
`2(9 lambda^2 r_2^2)-3r_2(1-r_2)=18 lambda^2 r_2^2-3r_2(6 lambda^2 r_2)=0`.
For `n=2`:
`3r_2(r_2-r_4)-4r_3(r_1-r_3)=3r_2(r_2-r_2)-0=0`.
For `n>=3`: `r_{n+2}=r_n` and `r_{n+1}=r_{n-1}` (both are the alternating tail `even -> r_2`, `odd -> 0`), so each of the two products in `W_n` vanishes. ∎

### 1.3 Non-Wilson / non-centre scope

`r_2=1/(1+6lambda^2) <= 1/25 < 1` excludes every centre-supported law (whose even ratios equal `1`). Finite real-`beta` Wilson ratios `r_n=I_{n+1}(beta)/I_1(beta)` have `r_3 != 0` (also all `r_n` nonzero for `beta != 0` and even signs for `beta<0`), whereas `r_3=0`; Haar has all `r_n=0`. `mu_lambda` is not absolutely continuous because `r_2/2>0` is an atom weight at `±I`. ∎

---

## 2. Relation to prior wave and consumer bridge

- **a prior report (Opening 27/37)** proved density rigidity correctly in its Theorem (`mu` absolutely continuous + `W_n=0` => Wilson/Haar) and non-rigidity without boundedness. Its broader §0(1)/Lemma 3/zero-case claim over probability measures is refuted by `mu_2`; the absolute-continuity hypothesis is not cosmetic. Its `W_1=-3a(1-a)` line is an algebra erratum.
- **prior reports** left zero-containing positive-measure branches open (a prior report: "positivity of exotic singular families is only partially checked (OPEN)"). `mu_2` supplies an explicit positive zero-containing branch (with atoms plus `L1` density); the even-first-zero `p=2` family has endpoint weights of opposite sign, explaining why that earlier alternating-pattern check did not see the `p=3` branch.
- **Bridge to C14/block-averaging route:** `W_n=0` is a diagnostic for single-plaquette/intermediate character laws, not a pinning or `(H2)` proof; even as a diagnostic it is not complete without density/decay (or exclusion of endpoint-plus-density mixtures). Finite-order `W_1..W_N` truncations still admit positive non-Wilson densities (unchanged), and blocking leaves the Wilson locus (unchanged). Actual 4D SU(2) Wilson/continuum targets remain `OPEN`.

---

## 3. Reproducible checks

`checks.py` (pure Python 3 stdlib, deterministic, no external files) verifies exact `Fraction` statements:
`python3 checks.py` → `checks.log`: **56 PASS / 0 FAIL**.
It checks: `W_n=0` for `n=1..40` at `lambda in {2,3,5,-2,-7/2,11/3}`; positivity `1-r_2-12|lambda|r_2>=0`; explicit-measure moments `(n+1)r_n` through `n=20`; exact `lambda=2` measure `q=(24/25)(1+cos theta)`; `|r_n|<=1`; non-centre/non-Wilson markers; the prior report `W_1` erratum; recurrence values `r_6=541/36` (`N=1`) and `r_6=961/64` (`N=2`); and the `p=2` alternating family `(1,a,0,a,0,...)` with endpoint-sign opposition.
Auxiliary exploratory script `explore_kappa.py` (not load-bearing for the theorem) recomputes product-Gaussian compressed `kappa` exact values: at `d=1,L=8,n=2` maxima `1/71,1/85,11/1131,1/127` for `m=2..5`; at `d=2,L=3,n=2` maxima `501/29941,6043/477083,302433/37985633` for `m=2..4` (chaos-2 remains largest; consistent with the prior reports conjecture in these extended ranges).

**Final labels:** `COUNTEREXAMPLE` (positive class law refuting unrestricted `W_n=0` rigidity; a prior report §0/Lemma 3), `PROVED` (explicit measure family, moments, positivity, even-first-zero endpoint obstruction), `ERRATUM` (`W_1` algebra, `r_6` attribution), `OPEN` (actual 4D SU(2) Wilson `(H2)`/gap).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
