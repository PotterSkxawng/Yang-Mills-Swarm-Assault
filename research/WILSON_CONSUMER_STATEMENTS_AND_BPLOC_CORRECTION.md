# Integrator card

- **Claims / labels:**
  1. `PROVED` (constrained pure-link layered class; finite group with a nontrivial sign character `chi: G -> {+1,-1}`): the full-support all-lines latent-`tau` layered model satisfies fine-scale `BP_loc(n', varpi)` with the corrected margin `varpi = 1 - m^2` (at `m = 1/2`: `3/4`), contraction exponent `(1 - m^2) n'^4 / M^4 = (1 - m^2)(n0/L0)^4`, uniformly in all legal `(b, n0, L0, M, n')`. The proof uses the exact latent-posterior phase formula and exterior-sector orthogonality; it does not use the withdrawn `m^4` phase bound.
  2. `COUNTEREXAMPLE` (exact rational, finite model; correction of an inherited claim): the inherited phase rule `P_x phi = 0` for odd matched-line sets and the resulting per-cube bound `||P_x phi||^2 <= m^4` are false. Minimal exact witness at `m = 1/2`: one hit line, two inside links, two non-hit lines gives `E[(P_x phi)^2] = 1/10 > 1/16 = m^4`; all legal 4D geometries have `K_t >= 240` non-hit lines per cube slice (all-lines; `>= 176` non-path), where `E[delta_t^2] > 0.999999`. The universal per-cube ceiling is `m^2`, not `m^4`, and is sharp as `K_t -> infinity`.
  3. `PROVED` / `COUNTEREXAMPLE` (constrained pure-link class): the separator conclusion survives the correction. The all-lines sign model still forces `C_A >= (9/16) m^2 L0/n0` (`9 L0/(64 n0)` at `m = 1/2`); the general non-path real-class-function model forces `C_A >= ((b^2-1)^2/b^4) m^2 v L0/n0`; the deterministic common-mode model has `BP_loc(n', 1)` with `E'_{n'}(f_4) = 0`, `Var(f_4) = v > 0`, `C_A = +infinity`. Hence `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 1) !-> (H2)_diag` in the constrained pure-link class, and the explicit `15/16`-version for the sign-character layered model is withdrawn and replaced by `1 - m^2` (`3/4` at `m = 1/2`).
  4. `PROVED-CONDITIONAL` consumer statements for E / mass gap / H2: exact block-bootstrap chain (`(H1)` coarse `BP(n0,1/2)` from the restricted-torus v7 Cor. 166 plus `(H2)_diag(C_A, Gamma)` gives `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma`; repaired Theorem A'/B2 gives gap `m_* = 16 varpi/(625 e^2 ell)`, improved `varpi/(16 e^2 ell) = (625/256) m_*` when `n_k -> infinity`), and Smith's direct `E` chain (`D_N(h; ell0) <= 2/137` for all `N >= K` gives gap `>= ell0^{-1} log(3425/3416) = 0.0026312.../ell0`). Both remain conditional on the named actual-Wilson leaves; `E_Smith` and `(H2)_diag` are distinct and neither is known to imply the other.
  5. `OPEN` (actual 4D SU(2) Wilson): `E`, `FVC`, `(H1)` on all tori, `(H2)_diag`, `BP_loc`, diagonal `BP`, `(X_avg)`, `(BL)`, UV-wing witnesses, continuum existence/nontriviality/OS, and the Clay mass gap. No unconditional mass gap follows.
- **Scope:** all new positive or negative statements are finite-group, finite-dimensional, or constrained pure-link layered-class results. They are not actual finite-`beta` 4D SU(2) Wilson Gibbs-measure theorems. Physical `H2` must be stated on the gauge-invariant space `A'`; full-space `H2` adds only the gauge-variant floor `C_A >= 1/lambda_min^perp >= 1`.
- **Constants:** corrected sign rate `varpi = 1 - m^2` (`3/4` at `m = 1/2`) vs withdrawn `1 - m^4 = 15/16`; per-cube ceiling `m^2 = 1/4` vs `m^4 = 1/16`; witness `1/10 > 1/16`; general rate `1 - m^2 beta_{n'}(g)^2`, `beta_n(g) = max_rho |c_rho|/d_rho^{(n+1)/2}`; SU(2) `beta_{n'}^2 <= v/2^{n'+1}` (`127/128` at `m = 1/2, n' = 4` for `Tr_fund`); separator `9/64 * L0/n0` (`b = 2, m = 1/2, v = 1`); deterministic `BP_loc(n', 1)` at `epsilon = (n0/L0)^4`; consumer chain `varpi = min(1/2, 1/C_A)/Gamma`, `m_* = 16 varpi/(625 e^2 ell)`, `m_*^{imp}/m_* = 625/256`; `q_2 = 625/16`, `q_n <= 625/16`; Smith `2/137`, `C_* = 1708/25`, `q = 3416/3425`, gap coefficient `log(3425/3416) = 0.0026311958...`; C01 dictionary `c = 1/8192`, `delta = e^c - 1 = 1.22077763383771e-4`, `a_* = 9.010852311502157...`.
- **Artifacts:** this report; companion pure-Python exact check script and its log (`95 PASS / 0 FAIL`, exact `Fraction` arithmetic, deterministic).
- **One-line public summary:** Corrects the layered separator `BP_loc` constant from the refuted `1 - m^4` to the proved `1 - m^2` (general `1 - m^2 beta_{n'}(g)^2`), shows the `(H2)_diag` separator survives with stronger `BP_loc(n',1)`, and delivers consumer-ready E / mass-gap / H2 statements, constants, scope limits, and missing-Wilson-input cuts.
- **Opening exploited:** the inherited phase-selection proof of `BP_loc(n', 1 - m^4)` for full-support layered finite-group separators with a sign character, its exact odd-parity shell probe, the gauge-compression full-vs-invariant `H2` decomposition, the One-Cube / Smith consumer chains, and the Gaussian all-chaos barrier.
- **Ledger item moved:** C08-L8 (consumer bridge to C01/C05/C06/C07/E and exact missing Wilson inputs; now line-locked with consumer-ready statements and scope ceiling), with corrections feeding C08-L2, C08-L3, and C08-L7.

---

## 1. Verdict and what changed

The inherited full-support layered separator claimed `BP_loc(n', 1 - m^4)` from an "even matched set only" phase-selection lemma. That lemma is false: conditioning on exterior links reveals the latent sign `tau_t` through the `K_t = M^2 - n'^2` non-hit lines of each time slice, producing nonzero odd matched-set coefficients `m^{|T|} delta_t`. Exact enumeration gives the minimal witness `E[(P_x phi)^2] = 1/10 > 1/16 = m^4` at `m = 1/2`, and the corrected per-cube ceiling is `m^2`, sharp as `K_t -> infinity`.

The consumer consequences are:

1. The sign-character layered model has a valid replacement theorem `BP_loc(n', 1 - m^2)` (proved below), and the general real-class-function version is `BP_loc(n', 1 - m^2 beta_{n'}(g)^2)` with `beta_n(g) = max_rho |c_rho|/d_rho^{(n+1)/2}` (reported by the parallel campaign lane; constants checked here). For `SU(2)` classes this gives `beta_{n'}^2 <= v/2^{n'+1}`, e.g. `127/128` at `m = 1/2, n' = 4` for `Tr_fund`.
2. The `15/16`-specific separator citation is withdrawn. The separator itself survives without the phase bound: `C_A >= (9/16) m^2 L0/n0` for the all-lines sign model, and the strongest pure-link version uses the deterministic common-mode model with `BP_loc(n', 1)`, `E'_{n'}(f_4) = 0`, `C_A = +infinity`.
3. For actual 4D SU(2) Wilson, nothing in the E / mass-gap / H2 chain closes: all actual-Wilson leaves remain `OPEN`. The consumer-ready statements, exact constants and missing-input cuts are collected in Sections 4-5.

---

## 2. Corrected layered `BP_loc` theorem (`PROVED`, constrained pure-link class)

### 2.1 Setting

Fix a finite group `G` with a nontrivial homomorphism `chi: G -> {+1,-1}` and set `g = chi` (`Gmax = 1`, Haar mean `0`, variance `v = 1`). Fix `b = 2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M = b L0`, `n' = b n0`, and `0 < m < 1`. On the 4D torus `Lambda_M^4`:

- direction-1 lines are `ell_{y,t}` for `y in (Z_M)^2` and time slice `t in Z_M`;
- on each time slice `t`, draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw `sigma_{y,t} in G` independently with density `q_{tau_t}(h) = (1 + tau_t m g(h))/|G|` relative to Haar; conditional on `sigma_{y,t}`, draw the `M` links of `ell_{y,t}` i.i.d. Haar subject to product `sigma_{y,t}`;
- all other spatial links and all temporal links are i.i.d. Haar; time slices are independent; there are no temporal plaquette weights.

This is the constrained pure-link layered measure. It has full support, strictly positive density bounded by `(1 - m)^{N_P} <= dmu/dHaar <= (1 + m)^{N_P}`, and any box `B` of side `<= M/2` meets each direction-1 line in a proper subset, hence has product-Haar marginal under the measure. It satisfies gauge invariance, coarse pushforward product Haar (so coarse `(H1)` `BP(n0, 1)`), reflection positivity, rank-one time transfer, and exact `E`/`FVC` (`D = 0`).

### 2.2 Exact latent-posterior phase formula

Let `V_x` be a cube of side `n'`. For each time slice `t` meeting `V_x`, let `H_t` be the set of `n'^2` direction-1 lines meeting `V_x`, and `K_t` the set of `M^2 - n'^2` non-hit lines. For `ell in H_t`, write `sigma_ell = P_ell D_ell` with `P_ell` the product of the `n'` inside links and `D_ell` the product of the `M - n'` exterior links. Put
\[
Z_{t,\pm} = \prod_{\ell\in K_t}\bigl(1 \pm m\,\chi(\sigma_\ell)\bigr),\qquad
\delta_t = \frac{Z_{t,+}-Z_{t,-}}{Z_{t,+}+Z_{t,-}}\in[-1,1].
\]
`delta_t` is the exterior posterior mean `E[tau_t | exterior non-hit lines]`.

**Lemma 1 (exact cube conditional expectation).** Expand a function of the links in a local box `B` (side `<= M/2`) in the product-Haar orthonormal basis: on each link either the constant `1` or the sign character `chi` (the sign representation is one-dimensional; for the sign-character model all other Peter-Weyl components integrate to zero inside a cube). Let `phi` be a basis mode with nonempty support `A`.

- If `A cap V_x = empty`, then `P_x phi = phi`.
- If `A cap V_x != empty`, then `P_x phi = 0` unless, for each hit time slice `t`, the inside links of `A` in `H_t` form exactly the full inside segments (all `n'` links) of a subset `S_t subset H_t`, every such link carrying `chi`, and all other inside links carry `1`. In that case, with `S = union_t S_t != empty`,
\[
P_x\phi = m^{|S|}\,\Bigl(\prod_{t:\,|S_t|\ {\rm odd}} \delta_t\Bigr)
\Bigl(\prod_{\ell\in S}\chi(D_\ell)\Bigr)\,\phi_{\rm out},
\tag{2.1}
\]
where `phi_out` is the restriction of `phi` to `B \ V_x`.

**Proof.** In one time slice with density expanded in `tau_t`, the coefficient of a product over `S_t` of `chi(P_ell D_ell)` is `m^{|S_t|}(Z_{t,+} + (-1)^{|S_t|} Z_{t,-})/(Z_{t,+}+Z_{t,-})`, equal to `m^{|S_t|}` for even `|S_t|` and `m^{|S_t|} delta_t` for odd `|S_t|`. Averaging a basis mode against the inside links forces every hit line to be either untouched inside (`phi_e = 1` on all inside links) or matched on its full inside segment with every link carrying `chi`; partial segments, other representations, or nontrivial factors on inside non-line links have zero integral. Independence across time slices multiplies the odd-slice factors. `qed`

The inherited lemma omitted the `delta_t` factor for odd `|S_t|` by asserting that exterior lines contributed only a common normalization. This is exactly the error.

### 2.3 Orthogonality and norm bound

**Lemma 2 (exterior-sector orthogonality and per-mode norm).** Let `phi, phi'` be distinct product-Haar basis modes supported in `B`, both meeting `V_x` with `P_x phi, P_x phi' != 0`. Then
\[
\langle P_x\phi, P_x\phi'\rangle_\mu = 0,\qquad
\|P_x\phi\|_\mu^2 \le m^{2|S|} \le m^2.
\tag{2.2}
\]

**Proof.** Under the exterior marginal of `mu`, the exterior links of each hit line are product Haar (averaging the inside product over Haar makes the line holonomy, and hence the exterior links, independent of `tau_t`), so `D_ell` are independent fair signs, independent of the non-hit line data entering `delta_t`. Since `B` has side `<= M/2` and `n' < M/2`, the exterior segment of a hit line has length `M - n' > M/2 >= side(B)`; therefore `B \ V_x` meets every hit-line exterior segment in a proper subset and `phi_out` can never supply a missing `chi` factor on all of `D_ell`.

If `S != S'`, choose `ell in S triangle S'`. The factor `chi(D_ell)` times `phi_out conj(phi'_out)` has a nontrivial character on a proper subset of the exterior segment, possibly completed to all of `D_ell`; if completed, the remaining links of `D_ell` outside `B` still give a nontrivial Haar integral, and otherwise a link in the proper subset does. Hence the exterior expectation vanishes. If `S = S'`, the `delta_t` factors are common; on non-hit lines the links in any proper subset are product Haar independent of the full line product (and of `delta_t`), so only `phi_out = phi'_out` survives, which for product basis modes implies `phi = phi'`.

For the norm bound, (2.1) and `|delta_t| <= 1` give `|P_x phi|^2 <= m^{2|S|}|phi_out|^2` pointwise. Since `B` has product-Haar marginal under `mu` and `phi_out` is a product basis function on `B \ V_x`, `E_mu[|phi_out|^2] = 1`. Thus `||P_x phi||^2 <= m^{2|S|} <= m^2` because `|S| >= 1`. `qed`

### 2.4 Corrected `BP_loc` theorem

**Theorem 1 (`PROVED`, constrained pure-link layered class).** For every legal `(b, n0, L0, M, n')` and every `0 < m < 1`, the sign-character all-lines layered model satisfies
\[
E_{n'}(f) \ge (1 - m^2)\operatorname{Var}_\mu(f)
\]
for every real gauge-invariant local `f` supported in a box of side `<= M/2`. Equivalently
\[
BP_{\rm loc}(n', 1 - m^2)\quad\text{holds with contraction exponent}\quad
\varepsilon = (1 - m^2)\frac{n'^4}{M^4} = (1 - m^2)\Bigl(\frac{n_0}{L_0}\Bigr)^4,
\tag{2.3}
\]
i.e. `||K^t (f - mu(f))||_2 <= (1 - eps)^t ||f - mu(f)||_2` for all `t >= 0`.

**Proof.** Let `f` be mean-zero real gauge-invariant and supported in `B`; expand `f = sum_phi c_phi phi` in the product-Haar basis on `B`. Because `mu` restricted to `B` is product Haar, `||f||_2^2 = sum_phi |c_phi|^2 = Var_mu(f)`. For a fixed cube `V_x`, split `f = f_out + f_in` where `f_out` collects modes disjoint from `V_x` (so `P_x f_out = f_out`) and `f_in` collects modes meeting `V_x`. Since `P_x` is the orthogonal conditional-expectation projection,
\[
\|f - P_x f\|^2 = \|f_{\rm in} - P_x f_{\rm in}\|^2
= \|f_{\rm in}\|^2 - \|P_x f_{\rm in}\|^2.
\]
By Lemma 2, the images `P_x phi` of distinct modes are orthogonal and have squared norm `<= m^2`, so
\[
\|P_x f_{\rm in}\|^2 \le m^2 \sum_{\phi: A_\phi\cap V_x\neq\emptyset} |c_\phi|^2
= m^2 \|f_{\rm in}\|^2.
\]
Summing over all `M^4` cube anchors and using that every nonconstant basis mode has nonempty support and every fixed 4D link lies in exactly `n'^4` translated cubes,
\[
E_{n'}(f) \ge (1 - m^2)\frac{1}{n'^4}\sum_{x}\sum_{\phi: A_\phi\cap V_x\neq\emptyset}|c_\phi|^2
\ge (1 - m^2)\sum_\phi |c_\phi|^2
= (1 - m^2)\operatorname{Var}_\mu(f).
\]
Since `0 <= P_x <= I`, `K = M^{-4} sum_x P_x` is a positive self-adjoint contraction with `K 1 = 1`, and `<f,(I-K)f> = (n'^4/M^4) E_{n'}(f)`. The spectral theorem then gives `||K^t(f - mu(f))||_2 <= (1 - eps)^t ||f - mu(f)||_2` with `eps = (1 - m^2) n'^4/M^4`. `qed`

### 2.5 Exact counterexample to the inherited `m^4` bound and sharpness

For the mode `phi` equal to `chi` on the full `n'` inside links of one hit line and `1` elsewhere inside, Lemma 1 gives `|S_t| = 1` on that slice and
\[
\|P_x\phi\|_2^2 = m^2\, E_\mu[\delta_t^2],\qquad
\delta_t = \frac{Z_{t,+}-Z_{t,-}}{Z_{t,+}+Z_{t,-}}.
\tag{2.4}
\]
The product over the `K_t` non-hit lines can be enumerated exactly. At `m = 1/2`:

| `K_t` non-hit lines | exact `E[delta_t^2]` | exact `||P_x phi||^2 = m^2 E[delta_t^2]` | comparison |
|---:|---:|---:|---|
| 1 (degenerate two-line toy) | `1/4` | `1/16` | equals `m^4 = 1/16` |
| 2 (minimal three-line witness) | `2/5` | `1/10` | `> 1/16 = m^4` |
| 3 | `29/56` | `29/224` | `> 1/10` |
| 4 | `124/205` | `31/205` | `> 1/16` |
| 6 | `10942/14965` | `5471/29930` | `~0.18279` |
| 240 (legal minimum all-lines) | `> 0.999999` | `~ m^2 = 1/4` | saturates `m^2` |

Every legal 4D geometry has `K_t = M^2 - n'^2 >= 16^2 - 4^2 = 240` non-hit lines per cube slice in the all-lines model (and `|S| - n'^2 >= 192 - 16 = 176` in the non-path model). Hence `E[(P_x phi)^2]` exceeds `m^4` in every legal geometry and approaches `m^2` as `L0 -> infinity` with `n0, b` fixed. The inherited exact two-line check (`K_t = 1`) accidentally sat at `E[delta_t^2] = m^2`, where `m^2 E[delta_t^2] = m^4`; it could not distinguish the two formulas.

**Labels.** The inherited `BP_loc(n', 1 - m^4)` proof and per-cube bound `m^4` are `COUNTEREXAMPLE` (refuted). The corrected per-cube ceiling `m^2` is sharp for the cube operator-norm bound (`PROVED` by the `K_t -> infinity` limit). Theorem 1 (`BP_loc(n', 1 - m^2)`) is `PROVED` in the constrained pure-link layered class. Actual 4D SU(2) Wilson `BP_loc` remains `OPEN`.

---

## 3. General real class functions and SU(2) classes (consumer constants from the parallel lane)

A parallel campaign theorem extends the same latent-posterior analysis to every compact group `G` and real central mean-zero class function `g` with `0 < m Gmax < 1`. Define the `n'`-link Peter-Weyl response constant
\[
\beta_n(g) = \max_{\rho:\ c_\rho\neq 0}\frac{|c_\rho|}{d_\rho^{(n+1)/2}},
\qquad c_\rho = \int_G g(h)\overline{\chi_\rho(h)}\,d{\rm Haar}(h).
\tag{3.1}
\]
Then the layered model satisfies
\[
BP_{\rm loc}\bigl(n',\,1 - m^2\beta_{n'}(g)^2\bigr)
\tag{3.2}
\]
with contraction exponent `(1 - m^2 beta_{n'}(g)^2) n'^4/M^4`, uniformly in legal geometry. For a sign character `beta = 1`, recovering Theorem 1. For `SU(2)` classes every nontrivial irreducible has dimension `d_j = 2j+1 >= 2`, so `beta_{n'}(g)^2 <= v/2^{n'+1}` and
\[
BP_{\rm loc}\Bigl(n',\,1 - \frac{m^2 v}{2^{n'+1}}\Bigr).
\tag{3.3}
\]
Constants at `m = 1/2, n' = 4` (all exact-checked): sign `S3/D8/S4/Z2` gives `beta^2 = 1`, `varpi = 3/4`; `S3` standard, `D8` faithful 2D, `Q8` 2D and `SU(2)` `Tr_fund` give `beta^2 = 1/32`, `varpi = 127/128`; `SU(2)` `Tr_fund` at `n' = 6` gives `511/512`; `Q8` mixed 2D+1D at `m = 1/4` has a 1D component so `beta = 1`, `varpi = 15/16` (this is not the withdrawn sign-character `m = 1/2` value).

The same lane proves the general non-path layered separator: latent labels only on non-path lines `S = {y : (y_2,y_3) not in (b Z_{L0})^2}`, `|S| = (b^2-1)L0^2`; `Var(f_4) >= m^2 v^2`, `E'_{n'}(f_4) <= v b^4 n0/((b^2-1)^2 L0)`, so every split forces
\[
C_A \ge \frac{(b^2-1)^2}{b^4}\, m^2 v\, \frac{L_0}{n_0}.
\tag{3.4}
\]
At `b = 2, m = 1/2, v = 1` the coefficient is `9/64`, matching the all-lines sign constant; at `b = 4` it is `225/1024` (sample `(b,n0,L0)=(4,2,8)` gives `225/256`), at `b = 8` it is `3969/4096` (sample `(8,2,10)` gives `19845/16384`). Along `L0 -> infinity` with `n0, b` fixed this diverges, so `(H2)_diag` fails while `E`, `FVC`, `(H1)`, RP, rank-one transfer and `BP_loc(n', 1 - m^2 beta_{n'}^2)` hold.

**What actual-Wilson property avoids these separators.** The separators all lack finite-`beta` isotropic temporal-spatial plaquette curvature coupling: they have independent time layers, no temporal plaquettes, rank-one transfer (`theta_i = 0`) and decoupled wrapping-line holonomy labels. The actual 4D SU(2) Wilson density weights every spatial-spatial and temporal-spatial plaquette by `exp(beta_W Re tr U_p)`, giving (i) full 4D Gibbs locality and non-degenerate transfer, (ii) no decoupled wrapping-line holonomy, and (iii) plaquette curvature coupling of hidden line modes. This explains why the class separators do not refute actual-Wilson `(H2)_diag`; it is not an actual-Wilson proof (`OPEN`).

---

## 4. Consumer-ready theorem sheet for E / mass gap / H2

### 4.1 Definitions and exact constants

- `q_n = (2 + 1/n)^4`, `16 < q_n <= 625/16`, `q_2 = 625/16`.
- `BP_loc(n, varpi)`: for every local real gauge-invariant `f` and all `t >= 0`,
  `||K^t(f - mu(f))||_2 <= (1 - varpi n^4/L^4)^t ||f - mu(f)||_2`; equivalently `E_n(f) >= varpi Var_mu(f)`.
  It must hold with `varpi, ell` independent of `k, L` for all `L` in an infinite set of even `L >= 2 n_k + 4` (or on the diagonal family in the diagonal version).
- `(H2)` split at scale `j`:
\[
\frac{\mu^{(j)}(\operatorname{Var}(f\mid c_j))}{C_{A,j}}
+\frac{E^{c_j}_{n_{j-1}}(F_f)}{C_{B,j}}
\le E^{(j)}_{n_j}(f)
\quad\text{for every real }f\in\mathcal A^{(j)},
\tag{4.1}
\]
where `n_j = 2^j n0`, `F_f` is the coarse function with `E[f | c_j] = F_f o c_j`. `(H2)_diag` requires `C_{A,j} <= C_A` and `prod_{i=j}^k C_{B,i} <= Gamma` uniformly.
- `BP` is the global form; it is stronger than `BP_loc`, may fail in charged sectors/small tori at weak coupling, and must not replace `BP_loc` in the gap theorem.
- `m_* = 16 varpi/(625 e^2 ell)`; improved rate when `n_k -> infinity`: `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*` (`625/256 = 2.44140625`).
- Smith `E`: `D_N(h; ell0) = 16 log Z_N(ell0) - log Z_N(2 ell0) <= 2/137` for all `N >= K`; with `C_* = 1708/25`, `q = C_* (2/137) = 3416/3425`, the deterministic Smith chain gives `gap >= ell0^{-1} log(3425/3416) = 0.0026311958.../ell0`.
- C01 tuned-box dictionary: `c = 1/8192`, `delta = e^c - 1 = 1.2207776338377108e-4`, `a_* = log(1/delta) = 9.010852311502157...`; `X_T <= c <=> S <= delta <=> d_B = q_T - log M_eff >= a_*`.
- Flat-coarse defect: `D_Omega = 15 log(N_Omega/|G|)`; `D_Omega <= 2/137 <=> N_Omega/|G| <= e^{2/2055} = 1.0009737098...`; `eta_* = e^{1/2055} - 1 = 4.867364226148e-4`.

### 4.2 Consumer theorems (statements with exact scope)

**Theorem C1 (Gauge-compression frontier; `PROVED`, finite-torus operator algebra).** For every gauge-invariant probability law on a finite torus and equivariant straight-path block map, let `Pi` be the fine gauge average and `A' = Ran Pi`. Then `L^2(mu') = A' oplus A'^perp` is reducing, and
\[
S^{\rm full}(n',n;C_A,C_B) \iff S^{\rm gi}(n',n;C_A,C_B)\ \wedge\ C_A \ge 1/\lambda_{\min}^{\perp}.
\tag{4.2}
\]
Hence `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)`, `C_B^{min,full}(C_A) = C_B^{min,gi}(C_A)` for `C_A >= 1/lambda_min^perp`, and `lambda_min^perp <= 1` universally. At product Haar `lambda_min^perp = 1`, so at `beta = 0` in 4D the full-space `C_A` inflation is exactly `(n'+2)/n'` and nothing changes in `C_B`. `C_B^{min} = 1` is a uniform large-torus infimum, not a fixed-torus lower bound (exact 2D `Z2` `4x4 -> 2x2` fixed-torus value is `1/4`; exact 2D `2x2` brackets include twisted sectors and are toy-only).

*Consumer rule:* state physical `(H2)` on `A'` only; any full-space `C_A` floor `>= 1` is gauge-variant, not a physical obstruction.

**Theorem C2 (Block-bootstrap spectral consequence; `PROVED-CONDITIONAL`).** Fix `SU(2)` fundamental, `n0 >= 2`, `ell = n0 a0`. Let `k >= 12`, `0 <= beta_k <= k+2`, and let `L_{0,k}` be even with
\[
2 n_0 + 4 \le L_{0,k} \le e^{2^k/(17 k)},\qquad L_{0,k}\to\infty,
\]
with `L_k = 2^k L_{0,k}`. The straight-path coarse block law at `beta_k` satisfies `BP(n0, 1/2)` (quoted v7 Cor. 166, restricted diagonal range). Assume the dyadic tower `(mu^{(j)}_{k,L_k}, c_j)_{j=0}^k` satisfies `(H2)` with constants `C_A < infinity`, `Gamma >= 1` uniform in `k,j,L0` (including every intermediate non-Wilson law `mu^{(j)}`). Then Cor. 102 gives
\[
BP(n_k, \varpi),\qquad \varpi = \frac{\min(1/2,\,1/C_A)}{\Gamma},
\tag{4.3}
\]
and, if a Def.-44 diagonal limit exists with bounded renormalization `Z_k` (or AC-regular observables) and is nontrivial (`H != C Omega`), repaired Theorem A'/B2 gives
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_* = \frac{16\min(1/2,1/C_A)}{625 e^2 \Gamma \ell},\qquad
m_*^{\rm imp} = \frac{\min(1/2,1/C_A)}{16 e^2 \Gamma \ell} = \frac{625}{256}m_*.
\tag{4.4}
\]
`0` is a simple eigenvalue. The diagonal version needs only one torus per `k`; it does not need the all-tori `(H1)` infinite-set quantifier. The Def.-44 limit is a weak two-point/vacuum spectral object, not an OS/Wightman construction; its existence, nontriviality, and observable regularity are separate inputs.

**Theorem C3 (`BP_loc` to gap; `PROVED-CONDITIONAL`).** If along the tuning (all `L` in an infinite set of even `L >= 2 n_k + 4`, or the diagonal family) `BP_loc(n_k, varpi)` holds with `varpi, ell` independent of `k,L`, and if a Def.-44 diagonal limit exists and is nontrivial with the stated observable regularity, then every such limit has `sigma(H) subset {0} union [16 varpi/(625 e^2 ell), infinity)` (improved `varpi/(16 e^2 ell)` if `n_k -> infinity`), with `0` simple. Corollary 102 derives `BP` with `varpi = min(varpi0, 1/C_A)/Gamma` from coarse `(H1)` `BP(n0, varpi0)` and `(H2)_diag`. The local `BP_loc` form is the primary sufficient hypothesis (Thm. 84); `BP` must not be assumed in its place.

**Theorem C4 (Smith direct `E` consequence; `PROVED-CONDITIONAL`).** Under `E_Smith`: there exist admissible `ell0 in 2 M_B N` and `K` with `D_N(h; ell0) <= 2/137` for all `N >= K`, and dyadic sides `ell_N = 2^{j_N} ell0` with `N 2^{-j_N} -> 0` (e.g. `j_N = N^2`), Smith's deterministic chain yields `ker H = C Omega` and `spec H subset {0} union [m_{ell0}, infinity)` with `m_{ell0} >= ell0^{-1} log(3425/3416) = 0.0026311958.../ell0`. The weakest recorded explicit sufficient target is the short-time trace bound `S1`: some `(m,s) in {(3,0.37),(4,0.60),(5,0.78)}` with `vartheta_N^{(i)}(n0) <= s` for all four transverse tori, `N >= K`; then `D_N <= 30 s^{2^m} < 3/274 < 2/137` (exact samples: `0.010537, 0.008463, 0.010572`). Smith's route does not use `BP`, `(H2)`, or Theorem A/B2.

### 4.3 What is actually proved vs open in the E / mass-gap / H2 chain

| Route / cut | Consumes | Status | Exact missing actual-Wilson input |
|---|---|---|---|
| C01 -> E/H2 | `X_N(s) <= 1/8192`, `q_T - log M_eff >= a_*`, `D <= Phi(c) < 2/137` | target `OPEN` | actual Wilson `X_N(s) <= 1/8192` at one pinned tuned box (or `(B_tun)`); fixed/sub-principal box window `16 T^4 eps <= 3/32` is obstructed; bridge to `D_N` also needs uniform transfer/truncation control |
| C05 -> block-averaging route | actual-Wilson all-`g`/all-order coherence `R_coh <= C n'^3`, weighted `(W)`, cross-A Gram, `kappa <= alpha_D C/n'` | target `OPEN` | lift the product-Gaussian `C = 1` coherence mechanism to non-Gaussian SU(2) character chaos on actual Wilson |
| C06 -> fibre margin | uniform `alpha_D` / `lambda_min(D_block) >= lambda0 > 0` along dyadic tower; uniform tail/truncation on intermediate laws | target `OPEN`; finite-`beta`, single-plaquette and adaptive truncation tables are model/comparator only | actual-Wilson uniform D-block lower bound and volume-uniform local-observable truncation on non-Wilson intermediate laws |
| C07 -> `H2`/Cor. 102 | all-`f` level-uniform Gram/SDPI `(M1)-(M4)` with `K0,K1`, fixed margin `(M3)`, intermediate-law uniformity `(M4)` | algebraic Cor. 102 chain `PROVED-CONDITIONAL`; actual inputs `OPEN` | actual-Wilson all-`f` level-uniform Gram/SDPI inequalities and uniformity across the dyadic tower |
| C08 -> `(H2)_diag`, `(H1)`, `BP_loc` | uniform `C_A, Gamma` split inequality on the dyadic tower; all-tori coarse `(H1)`; `BP_loc(n_k, varpi)` along tuning | class results `PROVED`/`COUNTEREXAMPLE`; actual Wilson `OPEN` | actual-Wilson `(H2)_diag` (including intermediate laws), all-tori `(H1)`, actual-Wilson `BP_loc`; separators show finite-`beta` isotropic plaquette curvature coupling is not captured by transfer purity, RP, coarse `(H1)` and fine `BP_loc` alone |
| Smith `E` -> gap | `E_Smith` (or `S1` trace bound) plus existence half | deterministic chain `PROVED-CONDITIONAL`; input `OPEN` | `E_Smith` / `S1` at the weak-coupling crossover; existence half (Balaban plus named `I1,I2`/bridge inputs); not implied by `(H2)` or `BP_loc` |
| Final Def.-44 / OS assembly | diagonal limit existence, nontriviality, `Z_k`/AC regularity; OS inputs `Gs, Ws, Us`, field identification | `PROVED-CONDITIONAL` only | existence/nontriviality/OS package and observable renormalization; weak Def.-44 limit is not a QFT construction |

**No-implication / separator ledger (all class-level, constrained pure-link or finite model):**

- `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 1) !-> (H2)_diag` (deterministic common-mode model: `E' = 0`, `Var = v > 0`, `C_A = +infinity`; `BP_loc(n',1)` at exponent `(n0/L0)^4`). The full-support nonabelian sign/general version holds with `BP_loc(n', 1 - m^2 beta_{n'}^2)` and `C_A` diverging as `L0 -> infinity`.
- `(H2) + BP_loc !-> E` in flat-coarse finite-group restricted-holonomy laws (`D_Omega = 15 log(N_Omega/|G|)`, `(H1)` fails when `N_Omega > 1`, `E` fails iff `D_Omega > 2/137`; for `N_Omega = 1` the defect is negative and RP is lost). This is a pure-link/model class dichotomy, not an actual-Wilson statement.
- `(H1) + (H2) + BP_loc => E` remains `OPEN` even in the pure-link class (the forward layered separators fail `(H2)`; the reverse flat laws fail `(H1)` or have `D <= 0`).

**Verdict on actual 4D SU(2) Wilson:** every leaf in the table above is `OPEN`. Neither `E_Smith` nor `(H2)_diag` is known to imply the other. No unconditional continuum existence or mass gap, and no Clay claim, follows from the current corpus.

---

## 5. Overclaim and erratum register

| # | Inherited claim / wording | Verdict | Corrected consumer statement / witness |
|---:|---|---|---|
| R1 | Full-support sign-character layered model has `BP_loc(n', 1 - m^4)` (`15/16` at `m = 1/2`) from "even matched `S` only", `||P_x phi||^2 <= m^4`, tight two-line toy | `COUNTEREXAMPLE` to odd-`T` cancellation and `m^4` per-cube bound; corrected theorem `PROVED` | `P_x phi = m^{|S|} (prod_{t: |S_t| odd} delta_t) (prod chi(D_ell)) phi_out`; exact witness `1/10 > 1/16`; corrected `BP_loc(n', 1 - m^2)` (`3/4` at `m = 1/2`) and general `1 - m^2 beta_{n'}(g)^2`. Two-line toy only checks `K_t = 1` where `E[delta_t^2] = m^2`. |
| R2 | `E + FVC + (H1) + RP + rank-one + BP_loc(n', 15/16) !-> (H2)_diag` for the sign-character all-lines model | `15/16`-specific version withdrawn; separator survives `PROVED`/`COUNTEREXAMPLE` | All-lines sign version: `C_A >= (9/16)m^2 L0/n0` independent of phase rule; valid with `BP_loc(n', 1 - m^2)` (general `1 - m^2 beta_{n'}^2`). Stronger independent separator: deterministic common-mode model with `BP_loc(n',1)`, `E' = 0`, `C_A = +infinity`. |
| R3 | "`BP_loc` closes the nonabelian layered `BP_loc` open item" / "`BP_loc` is not the missing bridge input" | scope correction | `BP_loc` proved only in constrained pure-link layered classes; the finite-`beta` Wilson measure has isotropic temporal-spatial plaquette coupling not present in the separators. Do not read separators as actual-Wilson non-implications or no-gos. |
| R4 | Full-space `H2` equivalence/constant quoted without compression floor; `C_B^{min} = 1` read as fixed-torus lower bound | `COUNTEREXAMPLE`/clarification | Full `H2` `<=>` gauge-invariant `H2` plus `C_A >= 1/lambda_min^perp >= 1`; physical `H2` on `A'` only; fixed 2D `Z2` `4x4 -> 2x2` has `C_B^{min} = 1/4`; `1` is only a uniform large-torus infimum. Twisted sectors are distinct measures; quote `sup_w`, not a single sector. |
| R5 | Gaussian all-chaos barrier read as a Wilson `(GC*)`/`(CD-poly-W)` or `(H2)` no-go | scope correction | Barrier `E_n(f) >= (m/M) Var(f)` is `PROVED` for centered Gaussian measures with `m I <= C <= M I`; parity and degenerate-Gaussian boundaries show covariance alone does not extend it. Actual-Wilson UV-wing and full-range `(H2)_diag` no-go remains conditional/`OPEN`. |
| R6 | `(LD)+(SC) => (X_avg)` or hidden-island saturation read as actual-Wilson `(X_avg)`/`(BL)` closure | scope correction | Algebra `PROVED` (`B_dir = C_L^2 q^2 C_sec/(1-rho)`); all-d product-measure `C_sec` geometry finite; hidden-island law saturating `C_sec = n'` is non-Wilson. Actual-Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)` remain `OPEN`. |
| R7 | Separator `E + FVC + (H1) + RP + BP_loc !-> (H2)_diag` stated without class qualifier, or `(H1)+(H2)+BP_loc => E` assumed | scope correction | All separators are in constrained pure-link/layered or finite-dimensional classes with no temporal plaquettes or flat-coarse constraints. `(H1)+(H2)+BP_loc => E` is `OPEN` in the pure-link class and for actual Wilson. |
| R8 | Constant/quantifier slips: `e` vs `e^2` in `m_*`; `q_n` bound; `BP` vs `BP_loc`; all-`L` vs diagonal | statement-fidelity flags | Use `m_* = 16 varpi/(625 e^2 ell)`; `16 < q_n <= 625/16`, `q_2 = 625/16`; use `BP_loc` as primary hypothesis with `varpi, ell` independent of `k,L`; Cor. 166 `(H1)` is restricted to `2n0+4 <= L0 <= e^{2^k/(17k)}`, `k >= 12`, `0 <= beta_k <= k+2`; the diagonal route avoids all-tori `(H1)` but still needs `(H2)_diag`. |
| R9 | Def.-44 limit or Theorem A/B2 read as continuum QFT existence/OS | scope correction | Def.-44 is a weak two-point/vacuum spectral limit; existence, nontriviality, `Z_k`/AC regularity, and OS inputs `(Gs),(Ws),(Us)` are separate. The OS assembly theorem is a template, not a proved Wilson construction. |

---

## 6. Reproducible checks

The companion script uses only the Python 3 standard library with exact `Fraction` arithmetic and deterministic enumeration. Summary: **95 PASS, 0 FAIL**. Sections:

- **A (direct line-model enumeration):** sums over every link configuration on 2-line and 3-line `M = 4, n = 2` models; reproduces `E[(P_x phi)^2] = 1/16` (`K = 1`) and `1/10 > 1/16` (`K = 2`), with total weights `2^(LM)`.
- **B (posterior formula):** exact `m^2 E[delta_K^2]` for `K = 1..8` at `m = 1/2` (`1/16, 1/10, 29/224, 31/205, 2309/13664, 5471/29930, ...`), monotonicity, `<= m^2`, other `m` values, legal `K_t >= 240/176`, and `E[delta_240^2] > 0.999999`.
- **C (corrected rates):** `1 - m^2 < 1 - m^4`; sign `3/4`; contraction exponents `(3/4)(n0/L0)^4`; Peter-Weyl `beta_n^2` table and SU(2) `127/128`, `511/512`, Q8 mixed case `15/16`.
- **D (separator constants):** all-lines `9/64 * L0/n0` (`9/16, 15/32` samples); non-path `(b^2-1)^2/b^4` coefficients; divergence along `L0 = 2^j`; deterministic common-mode `epsilon = (n0/L0)^4` and geometry `n'^2 < |S|`.
- **E (defect thresholds):** `15*(2/2055) = 2/137`; `e^{2/2055}`, `eta_*`; minimal Q8 and `Z2` defects exceed `2/137`.
- **F (consumer constants):** `c = 1/8192`, `delta`, `a_*`; `q_n` bounds and `q_2 = 625/16`; `625/256`; Smith `C_*`, `3416/3425`, `log(3425/3416)`, S1 samples; compression `(n'+2)/n'`; Gaussian `N/(3N-2)` ratios and parity boundary covariance.
- **G (statement arithmetic):** old vs corrected constants, `e^2` vs `e` factor, sign/rate inequalities.

---

## 7. Status scorecard

| Claim | Label | Scope | Evidence |
|---|---|---|---|
| Sign-character layered `BP_loc(n', 1 - m^2)` | `PROVED` | constrained pure-link layered | Section 2, Lemmas 1-2, Theorem 1; checks A-C |
| General real-class-function / SU(2) layered `BP_loc(n', 1 - m^2 beta_{n'}^2)` | `PROVED` (parallel lane; constants checked here) | constrained pure-link layered | Section 3; beta table checks C4-C8 |
| Inherited `BP_loc(n', 1 - m^4)` proof and `m^4` per-cube bound | `COUNTEREXAMPLE` | finite model | `1/10 > 1/16`; all legal `K_t >= 240`; checks A-B |
| All-lines sign separator `C_A >= (9/16)m^2 L0/n0` | `PROVED` / `COUNTEREXAMPLE` class | constrained pure-link layered | independent of phase rule; checks D |
| General non-path separator (3.4) and deterministic `BP_loc(n',1)` separator | `PROVED` / `COUNTEREXAMPLE` class | constrained pure-link layered | checks D5; parallel lane |
| Gauge-compression full vs invariant `H2` frontier | `PROVED` | finite-torus algebra | Theorem C1; checks F10-F11 |
| Block-bootstrap / `BP_loc` / Smith conditional gap chains | `PROVED-CONDITIONAL` | spectral consumer theorems | Theorems C2-C4; exact constants checks F |
| Actual 4D SU(2) Wilson `E`, `FVC`, `(H1)`, `(H2)_diag`, `BP_loc`, `X_avg`, `BL`, UV-wing, mass gap | `OPEN` | actual Wilson | no actual-Wilson proof or unconditional gap; Clay `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
