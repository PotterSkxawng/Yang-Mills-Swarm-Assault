# Exact Raw-Link Bakry-Emery Curvature Threshold on 4D SU(2) Wilson and Finite-Group Torus Testbeds

**Scope:** This report proves an exact finite-torus local curvature obstruction for the raw single-link conditional of the actual 4D SU(2) Wilson lattice gauge weight, certifies exact finite-group 2D/3D charge-code testbeds, and audits the toy-versus-Wilson scope boundary. Actual 4D SU(2) Wilson existence, continuum limit, mass gap and the Clay problem remain OPEN. No finite-group, 2D, single-plaquette, finite-torus-local or conditional result below is an actual 4D SU(2) Wilson continuum or mass-gap theorem.

## 1. Raw-link single-link curvature threshold

### 1.1 Conditional normal form

Let `Lambda_L=(Z/LZ)^4`, `L>=2`, with SU(2) link variables `U_e` and Wilson Gibbs weight `dmu = Z^{-1} exp((beta/2) sum_P Re Tr U_P) prod_e dU_e`. Identify SU(2) with unit quaternions `g=(g_0,g_1,g_2,g_3) in S^3`; for quaternions `g,w`, `Re Tr(g w)=2(g_0 w_0 - g.w)=2<g,conj(w)>` with `conj(w)=(w_0,-w)`.

Fix one link `e`. It lies in exactly `2(4-1)=6` plaquettes. Writing each incident holonomy as `U_p = g W_p` with staple `W_p in SU(2)` (orientation reversal leaves `Re Tr` unchanged) and `s = sum_{p=1}^6 conj(W_p) in R^4`, the conditional log-density is
`(beta/2) sum_{p ni e} Re Tr U_p = beta <g,s>`.
Because each `conj(W_p)` is a unit quaternion, `|s|^2 = 6 + 2 sum_{p<q}<W_p,W_q> <= 36`, so `|s|<=6`. Hence the single-link conditional law is
`mu_e(dg | U_{-e}) = Z_e^{-1} exp(beta <g,s>) dg` on `S^3`,
with potential `V(g) = -beta <g,s>` (constant irrelevant). The full finite-torus density is strictly positive everywhere, so every link configuration, including the witness below, lies in the support.

### 1.2 Exact spherical Hessian and Bakry-Emery curvature

On the unit `S^3` with round metric `g_metric`, `Ric = 2 g_metric`. For `f_s(g)=<g,s>`, along a unit-speed geodesic `q(t)=g cos t + v sin t` (with `<v,g>=0`, `|v|=1`), `f_s(q(t)) = <g,s> cos t + <v,s> sin t`; thus `Hess f_s = -<g,s> g_metric` on the tangent 3-space. Since `V=-beta f_s`,
`Hess V = beta <g,s> g_metric`, and the Bakry-Emery curvature tensor of the Langevin generator `L=Delta - grad V . grad` is
`Ric + Hess V = (2 + beta <g,s>) g_metric`.
Using `|<g,s>| <= |s| <= 6` gives the sharp global bound
`Ric + Hess V >= (2 - 6 beta) g_metric`,
with equality in the lower bound at `s=6I` and `g=-I` where `<g,s>=-6`.

### 1.3 Threshold theorem

**Theorem (raw-link single-link curvature threshold).** For every `L>=2`, every `beta>=0`, and every link `e` of the 4D periodic torus:
1. `Ric + Hess V >= (2-6 beta) g_metric` identically on all configurations and tangent directions.
2. If `0 <= beta < 1/3`, the single-link conditional Langevin diffusion satisfies the Bakry-Emery curvature-dimension bound `CD(2-6 beta, infinity)` with positive curvature `rho=2-6 beta>0`; at `beta=1/3` the bound is zero.
3. If `beta > 1/3`, the admissible configuration with `U_e=-I` and all other links `I` has six incident plaquettes with holonomy `-I`, staples `W_p=I`, `s=6I`, and at `g=-I` equals `(2-6 beta) g_metric`, negative on all three tangent directions. Hence pointwise `CD(rho,infinity)` fails for every `rho>0` for every `beta>1/3`.

**Consequence (scoped).** Any stochastic-localization or Bakry-Emery route that requires a positive uniform-in-`beta` `Gamma_2` curvature lower bound on the raw single-link conditional is obstructed on the actual 4D SU(2) Wilson weight, independently of volume `L`. This does not address gauge-fixed or gauge-invariant-sector dynamics, block-updated or nonlocal generators, modified drifts/measures, or stochastic-localization arguments not using pointwise raw-link curvature positivity, and it is not a global mass-gap or Clay theorem.

### 1.4 Exact certificate for Section 1

The deterministic pure-stdlib script `certify.py` uses exact rational arithmetic only and verifies: orthonormal rational tangent bases at four rational unit quaternions; exact truncated geodesic series through degree 5, `cos^2+sin^2=1`, and second derivative `-<g,s>` for five exact vectors `s`; the Hessian identity `(-beta)(2 f_2)=beta <g,s>`; staple norm identities `|sum W_p|^2 <= 36`; exact threshold values `2-6 beta` equal to `+1/2` at `beta=1/4`, `0` at `1/3`, `-1` at `1/2`, `-2` at `2/3`, `-4` at `1`, `-10` at `2`; and an exact 4D `L=2` torus enumeration (96 plaquettes) showing the witness `U_e=-I`, all other links `I` has exactly `6` negative and `90` positive plaquettes, exactly `6` plaquettes contain `e`, and `sum Re Tr U_P/2 = 84 > 0`.

## 2. Exact finite-group 2D/3D torus testbeds

`certify.py` also performs exact gauge-fixed enumeration for `Z_2` lattice gauge theory with Wilson weight `exp(beta sum_P sigma_P)`, `sigma_P=(-1)^{sum_{e in partial P} U_e}`, on two finite tori: `2D L=4` (32 links, 16 plaquettes, spanning tree 15, `2^17=131072` orbit representatives) and `3D L=2` (24 links, 24 plaquettes, tree 7, `2^17` representatives). Gauge-fixing a spanning tree to zero gives a unique representative of each gauge orbit of size `2^{V-1}` (the constant `Z_2` transformation acts trivially); deterministic tests on 40 full link configurations certify gauge-fix parity invariance and idempotence for both tori.

Exact link-weight polynomials `P(u)=sum_k N_k u^k` (`u=e^{-2 beta}`, `N_k` = gauge-fixed configurations with `k` negative plaquettes):
- 2D L=4: `N_0=4`, `N_2=480`, `N_4=7280`, `N_6=32032`, `N_8=51480`, `N_10=32032`, `N_12=7280`, `N_14=480`, `N_16=4`; total `131072=2^17`; flat count `4=2^2`.
- 3D L=2: `N_0=8`, `N_4=336`, `N_6=1792`, `N_8=12408`, `N_10=26880`, `N_12=48224`, `N_14=26880`, `N_16=12408`, `N_18=1792`, `N_20=336`, `N_24=8` (`N_k=0` for all omitted `k`); total `131072=2^17`; flat count `8=2^3`.

As an independent high-temperature/random-geometry cross-check, enumerate `ker partial_2` over `F_2` from the plaquette-to-link boundary matrix. Its dimensions are `1` (2D, cycle weights `{0:1,16:1}`) and `10` (3D, `1024` cycles with weight distribution `{0:1,4:6,6:8,8:111,10:120,12:532,14:120,16:111,18:8,20:6,24:1}`). The exact integer polynomial identity
`2^17 sum_{F in ker partial_2} t^{|F|} = sum_k N_k (1-t)^k (1+t)^{n_P-k}`
holds coefficient-by-coefficient in both tori (`n_P=16` and `24`), and `2^{V-1} sum_k N_k = 2^{#links}` (`2^15*2^17=2^32` in 2D L4; `2^7*2^17=2^24` in 3D L2). These are abelian 2D/3D model-class testbeds, not 4D SU(2) Wilson results and with no continuum or mass-gap implication.

## 3. Toy-to-Wilson scope discipline

The audited snapshot of prior seed and campaign reports contained no promotion of a finite-group, 2D, finite-torus-local, single-plaquette or abstract model result to actual 4D SU(2) Wilson continuum existence or mass gap. The only inherited wording error found is a model-class matrix-dimension statement (`2^(K+1)` instead of actual `2^K` for the Thue-Morse trace pair), already recorded elsewhere and unrelated to any actual-Wilson claim. The present Section 1 result is an actual-Wilson finite-torus local raw-link conditional curvature obstruction, not a global dynamical gap, existence or Clay theorem; Section 2 is an abelian 2D/3D model testbed. Actual 4D SU(2) Wilson existence, continuum limit, mass gap and Clay remain OPEN.

## 4. Files and verification

- `certify.py`: deterministic pure Python 3 standard library, exact `Fraction`/integer arithmetic, no third-party imports, no network.
- Running `python3 certify.py` prints 412 PASS and 0 FAIL, ending `SUMMARY PASS=412 FAIL=0`.
- The same report and certificate output are submitted together as the public package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
