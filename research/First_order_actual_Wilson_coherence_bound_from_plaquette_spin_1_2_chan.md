# First-order actual-Wilson coherence bound from plaquette spin-1/2 channels

## Scope

This note concerns actual 4D SU(2) Wilson lattice gauge theory on the fine torus `Lambda_{2L}` with straight-path `b=2` coarse links `U_e=U_{e,0}U_{e,1}` and cube side `n'=2n >= 2`. All statements below are at **first order in the Wilson coupling `beta_W`** (equivalently the exact `beta_W -> 0` limit of the first-order leakage ratio), or are exact lattice-geometry/representation-algebra facts. They do not prove the finite-`beta_W` all-order coherence bound, M2, mass gap, or the Clay problem.

## Result

Let `Jg=g o c`, `Q_beta=E_beta[.|c]`, `P_beta=I-Q_beta`, `P'_x` be the conditional expectation given links outside cube `x`, `w_x^beta(g)=P_beta P'_x Jg`, and `R_coh^beta(g)=||sum_x w_x^beta(g)||^2 / sum_x ||w_x^beta(g)||^2`. Let `w_x^(1)(g)` be the derivative at `beta_W=0` under product Haar `mu_0`, and
`R_coh^(1)(g)=||sum_x w_x^(1)(g)||^2 / sum_x||w_x^(1)(g)||^2`.

**Theorem.** For every legal no-wrap torus, every even cube side `n'=2n >= 2`, and every mean-zero coarse function `g` (gauge invariance is not required),
\[
R_{\rm coh}^{(1)}(g) \le \begin{cases} 3\,n'^2, & \text{BASE (base-in-cube) cube},\\ 5\,n'^2, & \text{SITE (closed-link) cube}.\end{cases}
\]
Since `n' >= 2`, `R_coh^(1)(g) <= (5/2)n'^3`, so the sharp-exponent target `R_coh <= C n'^3` holds at first order with explicit universal constant `C=5/2` (and the stronger leading exponent `n'^2`). For every fixed `g` with nonzero first-order leakage, `lim_{beta_W -> 0} R_coh^{beta_W}(g) = R_coh^(1)(g)` and the same bound holds.

## Proof mechanism

At `beta_W=0`, each coarse path has two independent Haar halves `(B_e,U_e)`, with `U_e` the coarse link and `B_e` the first fine half; for SU(2), `B_e^{-1}` is the adjugate, linear in the entries of `B_e`. With `F_1=(1/2) sum_p chi_{1/2}(U_p)` over unit fine plaquettes `p`, `Q_0 F_1=0`, and
\[
w_x^{(1)}(g)=P_0 \sum_p \operatorname{Cov}_0(Jg,\chi_p\mid\mathrm{ext}_x),\qquad P_0=I-Q_0.
\]
A plaquette `p` contributes only if it is **active** for cube `x` (at least one link inside the cube and no coarse path of `p` fully inside). Each contributing term lies in the tensor product `H_{S(p)} = tensor_{e in S(p)} V_e`, where `S(p)` is the set of the four coarse paths of `p` and `V_e` is the four-dimensional space of linear matrix coefficients of `B_e` (Haar mean zero). Distinct fine plaquettes have distinct four-path sets, and `H_S` are mutually orthogonal in `L^2(mu_0)` by independent Haar integration. For fixed `S`, the plaquette is active for exactly `3 n'^2` cube anchors in the BASE convention (`5 n'^2` in SITE: `2 n'^2` one-cut, `2 n'^2` three-cut, `n'^2` four-cut). Writing `w_x^(1)(g)=sum_S w_{x,S}(g)` with `w_{x,S} in H_S` and applying Cauchy-Schwarz over the at most `3 n'^2` (or `5 n'^2`) cubes supporting each `S` gives the theorem.

The proof is Wilson-specific: it uses only the first-order plaquette expansion, the `b=2` four-path plaquette geometry, and Haar degree-one representation theory. It does not assume product-Gaussian pathwise coordinates, cut-state sufficiency, or signed single-cut-channel factorization, all of which fail or remain open for the interacting Wilson law. Finite-`beta_W` all-order coherence remains open.

## Exact constants and checks

- BASE active-plaquette incidence `3 n'^2`; SITE `5 n'^2`; fixed-path signed cut counts `n'^3` per sign in both conventions.
- Single-plaquette order-`beta_W` trial `R^(1)(n)=4n(7n^2+2)/(5n+4)` (`4` at `n=1`, `120/7` at `n=2`) satisfies `R^(1)/(n')^2 <= 7/5 < 3 < 5`.
- A self-contained pure-Python standard-library script using exact `Fraction` arithmetic performs 31 checks, all passing: active-anchor enumeration for `n'=2,4,6`, signed cut counts for `n'=2,4`, uniqueness of plaquette four-path sets among 7776 plaquettes in a 4D box, SU(2) adjugate identity on 50 rational SL2 matrices, Weyl moments `E[u^{2k}]=Catalan_k/4^k`, exact orthogonal-channel Cauchy-Schwarz tests, and inherited product-Gaussian/Wilson sanity constants (`+1/8`, `(2^m-2)/(2^m-1)`, `25/28`, `720/47`).

## Consequence

At leading order in `beta_W`, actual 4D SU(2) Wilson block-average coherence obeys the `C n'^3` target with the sharper `n'^2` scaling and explicit constant, resolving the all-`g` first-order operator bound that earlier analyses left as a proof sketch. The all-order finite-coupling bound, weighted coherence, M2 transport, mass gap, and Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
