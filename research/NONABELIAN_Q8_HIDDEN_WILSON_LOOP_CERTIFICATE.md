# Nonabelian Finite-Gauge Hidden Wilson-Loop Boundary: Exact Q8 Certification

## Integrator card

- **Ledger item moved:** `C16-L1` (non-Gaussian/gauge-invariant fine/fibre covariance witness with `E_n/Var -> 0`, computation/certification lane), with cross-link `C16-L5` (hidden modes / Wilson-loop observables). Status change: the hidden-Wilson-loop boundary is extended from abelian U(1) to a nonabelian finite gauge group (`Q8`, a subgroup of `SU(2)`) with exact rational enumeration; model-class obstruction sharpened, actual 4D SU(2) Wilson remains `OPEN`.
- **Exact claims / labels:**
  1. General finite-group bouquet theorem (`PROVED`): for a finite group `G`, two Haar links `g_1,g_2`, gauge-invariant class-equality constraint `W_{C_1} ~ W_{C_2}`, and any class function `f(W_{C_1})`, the single-link blocks satisfy `E_1(f)=0`; when `f` is nonconstant on the conditioned law, `E_1(f)/Var(f)=0`.
  2. `Q8` bouquet exact enumeration (`PROVED`, 64 states): `P(C)=7/32`, `E[f|C]=1/7`, `Var(f|C)=6/49`, `E_1(f|C)=0`, ratio `0`; constraint and observable gauge-invariant; exact noisy-mixture table for `sigma=1/4,1/10,1/100` satisfies `E_1/Var >= a/b` (`192472/346921 >= 7/103`, `3088960/11539609 >= 7/295`, `3131560600/103682068009 >= 7/3175`).
  3. Gauge-fixed `2x2` periodic `Q8` lattice (`PROVED`, `8^5=32768` slice configurations): diagonal plaquettes `p(0,0)` and `p(1,1)` are link-disjoint; their holonomies are independent uniform `Q8` pairs (each of 64 ordered pairs occurs exactly 512 times); class equality has 7168 configurations; conditional mean `1/7`, variance `6/49`; exact 5x5 class-pair count table certified.
  4. Abelian `Z_4` bouquet analogue (`PROVED`, 16 states): `|C|=4`, `E[f|C]=0`, `Var(f|C)=1/2`, `E_1(f|C)=0`, recovering the finite U(1) Wilson-loop constants.
  5. Scope label: all statements above are `COUNTEREXAMPLE`/`PROVED` for finite nonabelian gauge-invariant models; actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Scope:** finite nonabelian gauge group `Q8` on a two-loop bouquet and a gauge-fixed `2x2` periodic lattice; no pure 4D SU(2) Wilson Gibbs measure, no thermodynamic/UV-wing actual-Wilson claim, no Clay claim.
- **Constants:** `|Q8|=8`; class sizes `[1,1,2,2,2]`; `|C|/64=14/64=7/32`; `E[f|C]=1/7`; `Var(f|C)=6/49`; `E_1(f|C)=0`; `32768` slice configs, `7168` constrained, `1024` central-constrained; noisy-mixture density ratio `a/b=7 sigma/(32-25 sigma)`; `Z_4` variance `1/2`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `tables.json` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, **32 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** Exact rational enumeration on a nonabelian `Q8` finite-gauge model certifies a gauge-invariant hidden Wilson-loop mode with nonzero variance and zero single-link conditional variance, extending the U(1) hidden-mode boundary while leaving actual 4D SU(2) Wilson open.
- **Opening exploited:** the abelian U(1) Wilson-loop hidden-mode counterexample and the exact operator reduction of the UV-wing resampling constant; finite-group gauge-invariant exact testbeds; the bounded-density `a/b` barrier. New delta: nonabelian `Q8` exact bouquet and gauge-fixed `2x2` torus tables.

## 1. General finite-group hidden-loop construction and proof

Let `G` be a finite group and consider the two-loop bouquet graph with one vertex and two oriented loop edges `e_1,e_2`. Link variables `g_1,g_2` are independent uniform on `G` (Haar/product measure). Gauge transformations `h in G` at the vertex act by simultaneous conjugation:
\[
(g_1,g_2)\longmapsto (h^{-1}g_1h,\;h^{-1}g_2h).
\]
The Wilson-loop holonomies are `W_{C_1}=g_1`, `W_{C_2}=g_2` (up to orientation). Let `C` be the gauge-invariant event
\[
C=\{W_{C_1}\text{ is conjugate to }W_{C_2}\text{ in }G\}.
\]
Let `f` be any bounded class function of `W_{C_1}`, i.e. `f(W)=F(conj_G(W))`. Then `f` is gauge-invariant, and on `C` we have `f(W_{C_1})=f(W_{C_2})`.

Take the fine block family `V_1={e_1}`, `V_2={e_2}`. The normalization has `m=1` link per block and
\[
E_1(f)=\sum_{i=1}^{2}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_i^c})\right].
\]
For `i=1`, the complement of `V_1` is `{e_2}`, and on `C` the value `f(W_{C_1})` equals `f(W_{C_2})`, an `F_{V_1^c}`-measurable function; hence `E[Var(f|F_{V_1^c})]=0`. The same argument with `i=2` gives `E[Var(f|F_{V_2^c})]=0`, so `E_1(f)=0`. Whenever `f` is nonconstant under `mu_C` (the conditional law on `C`), `Var_mu_C(f)>0` and the ratio is exactly `0`. `∎`

This is an exact finite-dimensional analogue of the U(1) hidden-loop mechanism; it requires neither abelianness nor Gaussianity, only a class function and a class-equality constraint. It is not a statement about the pure 4D SU(2) Wilson Gibbs measure.

## 2. Exact Q8 bouquet enumeration (`PROVED`, 64 states)

Let `G=Q8={±1,±i,±j,±k}` with `i^2=j^2=k^2=-1`, `ij=k`, `ji=-k`. Its conjugacy classes are `{1}`, `{-1}`, `{±i}`, `{±j}`, `{±k}`, of sizes `1,1,2,2,2`. Enumerating all `8^2=64` pairs `(g_1,g_2)`:

- `C` has `1^2+1^2+2^2+2^2+2^2=14` pairs, so `P(C)=14/64=7/32`.
- Take the bounded gauge-invariant class observable `f(g_1,g_2)=1_{g_1 central}` (`g_1 in {±1}`).
- Under `mu_C` (uniform on `C`), `f=1` on the two central pairs `(1,1)` and `(-1,-1)`, so
\[
\mathbb E_{\mu_C}[f]=\frac{2}{14}=\frac17,\qquad
\operatorname{Var}_{\mu_C}(f)=\frac17-\frac1{49}=\frac6{49}.
\]
- Conditioning on either single-link complement determines centrality of the other link by class equality, hence `E_1(f|C)=0` and `E_1(f|C)/Var(f|C)=0`.

`checks.py` §A-B exhaustively verifies the Q8 group axioms (associativity, identity, inverses, noncommutativity `ij=k != ji=-k`), class sizes, invariance of `C` and `f` under all `8` simultaneous conjugations on all `64` states, the moments, and both single-link conditional variances. Exact values are also stored in `tables.json`.

## 3. Gauge-fixed 2x2 periodic Q8 lattice (`PROVED`, 32768 slice configurations)

On a `2x2` periodic lattice there are `8` links: horizontal `h(x,y)` and vertical `v(x,y)`, `x,y in Z/2`. Plaquette holonomies are
\[
W_{p(x,y)}=h(x,y)\,v(x+1,y)\,h(x,y+1)^{-1}\,v(x,y)^{-1}.
\]
The two diagonal plaquettes `p(0,0)` and `p(1,1)` use four links each and share no link (checked exactly). Fixing a spanning tree (`h(0,0)=v(0,0)=h(0,1)=1`) leaves `5` free Q8 variables, i.e. `8^5=32768` gauge-fixed slice configurations; the residual global conjugation is an automorphism of the slice.

Exhaustive enumeration (`checks.py` §C) gives:

- `(W_{p(0,0)},W_{p(1,1)})` is uniform on `Q8 x Q8`: every one of the `64` ordered pairs occurs exactly `512` times (`64*512=32768`).
- The class-equality constraint `C={W_{p(0,0)} ~ W_{p(1,1)}}` has `7168` configurations (`7168/32768=7/32`).
- For `f=1_{W_{p(0,0)} central}`, the constrained count with `f=1` is `1024`, giving again `E[f|C]=1/7` and `Var(f|C)=6/49`.
- The exact 5x5 class-pair count table is:
  - classes `0,1` (`{1}`, `{-1}`): `[512,512,1024,1024,1024]` on rows `0,1`;
  - classes `2,3,4` (`{±i}`, `{±j}`, `{±k}`): `[1024,1024,2048,2048,2048]` on rows `2,3,4`.
  Its diagonal sum is `512+512+2048+2048+2048=7168`, and all counts are multiples of `512` as forced by independence.

The loop product is verified to transform by conjugation under residual conjugation, and class functions are invariant under all `8` conjugations. This certifies the same hidden-loop statistics directly on a genuine finite nonabelian periodic lattice slice, not only on the two-edge bouquet.

## 4. Abelian Z4 cross-check (`PROVED`, 16 states)

For `G=Z_4` and `f(W)=cos(2 pi W/4)` (values `1,0,-1,0`), conjugacy equality is equality `W_{C_1}=W_{C_2}`, so `|C|=4`. Uniform on `C` gives `E[f|C]=0`, `Var(f|C)=(1+0+1+0)/4=1/2`, and again `E_1(f|C)=0`. This recovers the finite abelian U(1) Wilson-loop hidden-mode constants (`Var=1/2`, `E_n=0`) and shows the Q8 construction specializes correctly; `checks.py` §D verifies it exhaustively.

## 5. Gauge-invariant noisy mixture and bounded-density compatibility

For `0<sigma<1`, let `mu_sigma=(1-sigma) mu_C + sigma mu_Haar` on the 64-state Q8 bouquet; it is gauge-invariant and has full support. Relative to uniform counting, its density is
\[
\rho_\sigma(s)=\begin{cases}
64(1-\sigma)/14+\sigma, & s\in C,\\
\sigma, & s\notin C,
\end{cases}
\qquad
a/b=\frac{\sigma}{64(1-\sigma)/14+\sigma}=\frac{7\sigma}{32-25\sigma}.
\]
Exact enumeration for `sigma=1/4,1/10,1/100` gives:

| `sigma` | `E_1/Var` | `a/b` | barrier `E_1/Var >= a/b` |
|---|---|---|---|
| `1/4` | `192472/346921` (~0.5548) | `7/103` | PASS |
| `1/10` | `3088960/11539609` (~0.2677) | `7/295` | PASS |
| `1/100` | `3131560600/103682068009` (~0.0302) | `7/3175` | PASS |

Thus the ratio tends to `0` as `sigma -> 0` while every finite-`sigma` mixture remains inside the bounded-density barrier; there is no contradiction with that barrier. Exact rational values are logged in `checks.log` and `tables.json`.

## 6. Scope, labels, and non-transfer to actual 4D SU(2) Wilson

**Labels.** General finite-group theorem and Z4 analogue: `PROVED`. Q8 bouquet and gauge-fixed 2x2 torus exact enumerations: `PROVED` (exact rational computation). Q8/Z4 hidden-mode laws as counterexamples to any extension of a resampling-Poincare barrier to arbitrary gauge-invariant non-Gaussian laws: `COUNTEREXAMPLE` in the finite nonabelian/abelian gauge-model class only.

**Do not overclaim.** `Q8` is a finite subgroup of `SU(2)`, and the construction shows that nonabelianness of the gauge group does not by itself remove the hidden-mode obstruction. It is a constrained product-Haar finite-group model on a bouquet or a tiny periodic lattice, **not** the pure 4D `SU(2)` Wilson Gibbs measure `Z^{-1} e^{-beta S} dU_Haar`, not a UV-wing sequence, and not a lattice-continuum or Clay claim. Pure actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` remains `OPEN`.

## 7. Reproducibility and files

- `CLAIM.md` - lane claim (internal working note).
- `checks.py` - pure Python 3 stdlib exact rational script; run `python3 checks.py`; exit 0 iff all checks pass; emits `checks.log` and `tables.json`.
- `checks.log` - captured 32 PASS / 0 FAIL log.
- `tables.json` - exact rational tables and class-pair counts.
- `REPORT.md` - this report.

No external code or unlicensed material was copied; only Python stdlib `fractions`, `json`, `sys` are used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
