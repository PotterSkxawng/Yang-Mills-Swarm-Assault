# Response-operator norm error and a gauge-invariant counterexample to the nonabelian layered BP_loc per-cube ceiling

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) `PROVED` (exact operator algebra, every compact group and every n>=1): the n-link response operator `R_g` has norm `||R_g|| = Lambda(g) = max_rho |c_rho|/d_rho`, independent of n. (2) `COUNTEREXAMPLE` to the claimed response-norm lemma `||R_g|| = beta_n(g) = max_rho |c_rho|/d_rho^{(n+1)/2}` and to its sharp per-cube ceiling `m^2 beta_{n'}(g)^2`: the coherent sum of the `d^{n-1}` intermediate-index chain tensors has image norm squared `|c_rho|^2/d_rho^2`, larger by the exact factor `d_rho^{n-1}`; for `d>=2, n>=2` the claimed value is false. (3) `COUNTEREXAMPLE` (exact rational, gauge-invariant, constrained pure-link latent-tau layered model): for the binary tetrahedral group `2T` (24-element subgroup of SU(2)), fundamental character `g=2 Re(q)`, legal geometry `b=2, n0=2, L0=8` (`M=16, n'=4, K=240`), `m=2/5`, a thin-rectangle Wilson loop `f` (`Var(f)=1`) has a single matched-cube projection `||P_x f||^2 = m^2 Lambda^2 rho_K >= 4/625`, while the claimed ceiling is `m^2 beta_4(g)^2 = 1/200`; exact gap `7/5000 > 0`. Hence the published per-cube bound lemma and the proof of the sharper rate `1 - m^2 beta_{n'}(g)^2` are invalid. (4) `OPEN` (unrefuted final rate): the global inequality `E_{n'}(f) >= (1 - m^2 beta_{n'}^2) Var(f)` itself is not refuted by this witness, since its averaged quotient is at least `10911/5000 > 1 > 199/200`; its proof is invalid, so the sharper rate remains unproved. The valid weaker rate `1 - m^2 Lambda(g)^2 rho_K(g,m)` (uniform `1 - m^2 Lambda(g)^2`) is independently confirmed. (5) `PROVED` exact computation: `checks.py` reports 64 PASS / 0 FAIL. |
| **Scope** | Operator algebra on compact groups and exact finite-group computations on `2T`; a constrained pure-link latent-tau layered model (finite group, product-Haar local boxes, no temporal plaquettes). This is not an actual finite-beta 4D SU(2) Wilson theorem, not a continuum, mass-gap or Clay claim, and does not refute any actual-Wilson statement. `2T` is a finite subgroup of SU(2) inside the stated every-compact-group scope of the attacked response-norm lemma; the counterexample is not a continuous-SU(2)-Haar statement. |
| **Exact constants** | `2T`: `|G|=24`, `d=2`, `c=1`, `v=1`, `G_max=2`, `Lambda=1/2`, `Lambda^2=1/4`; `beta_2^2=1/8`, `beta_4^2=1/32`; `m=2/5` (`m G_max=4/5 < 1`); legal geometry `b=2, n0=2, L0=8, M=16, n'=4, K=240`; `rho_1=m^2 v=4/25`; `rho_2=2826806327432/11123192171025 > rho_1`; `E|I|^2=1/4`; `m^2 Lambda^2 rho_1=4/625`; `m^2 beta_4^2=1/200`; gap `7/5000`; `N_B=560`; global lower bound `10911/5000`; valid uniform rate at `m=2/5` is `1-m^2 Lambda^2=24/25`; the printed `127/128` row uses `m=1/2` with `m G_max=1`, outside the positive-density domain `m G_max<1`. |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 standard library, exact `Fraction` arithmetic, deterministic); `checks.log` (64 PASS / 0 FAIL). |
| **One-line public summary** | Exact 2T calculation shows the n-link response norm is `Lambda(g)=max_rho |c_rho|/d_rho` independent of n and gives a gauge-invariant rectangle-loop counterexample to the claimed `m^2 beta_{n'}^2` per-cube ceiling in the layered BP_loc proof, without refuting the final global inequality. |
| **Opening exploited** | The response-norm lemma and per-cube ceiling in the nonabelian layered BP_loc proof (claiming `||R_g||=beta_{n'}(g)` and rate `1-m^2 beta_{n'}(g)^2`, e.g. `127/128` for SU(2) at `n'=4, m=1/2`) versus the exact coherent-intermediate-index computation and exact phase-selection posterior `rho_K(g,m)`; the companion exact-phase report already gives `Lambda(g)` for D8. |
| **Ledger item moved** | Counterexample/obstruction sweep, bridge-lemma verdict lane (C21-L2 primary, C21-L1 secondary): response-norm lemma and per-cube BP_loc ceiling move to exact `COUNTEREXAMPLE` (2T, `n'=4`, `m=2/5`, gap `7/5000`); the sharper rate's proof is invalidated and its statement left `OPEN`; the companion valid rate `1-m^2 Lambda^2 rho_K` is confirmed. |

---

## 1. Setting

Let `G` be a compact group with Haar probability measure and let `g:G -> R` be a real central (class) function with mean zero, variance `v = E g^2 > 0` and supremum norm `G_max = ||g||_inf < infinity`. Write the Peter-Weyl expansion `g = sum_rho c_rho chi_rho` with `c_rho = int g conj(chi_rho) dHaar`; for a real-valued character, `c_rho` is real.

For `n >= 1` define the n-link response operator `R_g: L^2(G^n) -> L^2(G)` by

    (R_g phi)(D) = int_{G^n} conj(phi(U_1,...,U_n)) g(U_1...U_n D) dU_1...dU_n.

The object under audit claims `||R_g|| = beta_n(g) := max_rho |c_rho| / d_rho^{(n+1)/2}` and, for the latent-tau layered model below, the sharp per-cube projection bound `||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2` and the local Poincare rate `1 - m^2 beta_{n'}(g)^2`.

Latent-tau layered model (recap, used only in Sections 3 and 4): fix `b=2^k >= 2`, `n_0 >= 2`, even `L_0 >= 2 n_0 + 4`, `M=b L_0`, `n'=b n_0`, and `0 < m G_max < 1`. On the 4D torus `Lambda_M^4`, direction-1 lines are labeled by their transverse coordinates and time. In each time slice `t`, draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw independent line holonomies `sigma` with density `(1 + tau_t m g(sigma)) dHaar`; conditional on `sigma`, draw the `M` links on that line i.i.d. Haar conditioned on their ordered product being `sigma`. All other links and all temporal links are i.i.d. Haar; there are no temporal plaquettes. Every box of side `<= M/2` has product-Haar marginal. For a cube `V_x` of side `n'` in one time slice, let `K = M^2 - n'^2` be the number of non-hit lines. The exact conditional density has odd-`T` coefficient `m^{|T|} delta_t` where `delta_t = (Z_{t,+}-Z_{t,-})/(Z_{t,+}+Z_{t,-})`; hence for one hit line the response carries `rho_K(g,m) = E[delta_t^2]`, which is nondecreasing in `K` by the martingale identity and satisfies `rho_K >= rho_1 = m^2 v`.

## 2. Exact response norm: Theorem 1 and counterexample to the beta_n lemma

**Theorem 1 (`PROVED`).** For every compact group `G`, every real central `g` and every `n >= 1`,

    ||R_g||_{L^2(G^n)->L^2(G)} = Lambda(g) := max_rho |c_rho| / d_rho,

independent of `n`.

*Proof.* Let `H: L^2(G^n) -> L^2(G)` be the conditional-expectation contraction over the product map,
`(H phi)(P) = E[conj(phi(U_1,...,U_n)) | U_1...U_n = P]`. The product of `n` independent Haar variables is Haar, so `H` is a contraction, and for every `f in L^2(G)` the function `phi(U_1,...,U_n) = conj(f(U_1...U_n))` satisfies `||phi||_2 = ||f||_2` and `H phi = f`; hence `H` is a coisometry onto `L^2(G)`. Since `g` is central and real, `(R_g phi)(D) = (C_g H phi)(D)` where `(C_g h)(D) = int h(P) g(P D) dP`. Therefore `||R_g|| = ||C_g||`. By Peter-Weyl, convolution by a central class function acts on each irreducible isotypic component `rho` as the scalar `c_rho/d_rho`, so `||C_g|| = max_rho |c_rho|/d_rho`. `square`

**Corollary 1 (`COUNTEREXAMPLE` to the beta_n response-norm lemma).** Fix an irreducible representation `rho` of dimension `d` with `c_rho != 0`, and `n >= 2`. On the normalized chain tensors

    phi_{a_0,...,a_n}(U_1,...,U_n) = d^{n/2} rho_{a_0 a_1}(U_1) ... rho_{a_{n-1} a_n}(U_n),  ||phi||_2 = 1,

Schur orthogonality on each link gives

    R_{chi_rho} phi_{a_0,...,a_n}(D) = d^{-n/2} rho_{a_n a_0}(D),

whose squared `L^2(G)` norm is `d^{-n} * (1/d) = d^{-(n+1)}`. For fixed endpoints `(a_0,a_n)` there are `d^{n-1}` intermediate tuples `(a_1,...,a_{n-1})`, all with the same image. Their normalized coherent sum `psi = d^{-(n-1)/2} sum_{a_1,...,a_{n-1}} phi_{a_0,...,a_n}` has `||psi||_2 = 1` and

    ||R_{chi_rho} psi||_2^2 = d^{n-1} * d^{-(n+1)} = d^{-2}.

Restoring the Fourier coefficient `c_rho` gives `||R_g||^2 >= |c_rho|^2/d^2 = (|c_rho|/d)^2`, while the claimed `beta_n(g)^2 = |c_rho|^2/d^{n+1}` is smaller by the factor `d^{n-1}` for every `d >= 2, n >= 2`. The claim that each chain mode has singular value `beta_n` and that the operator norm is `beta_n(g)` is therefore false; the exact norm is `Lambda(g)`.

**Exact 2T verification.** Let `2T` be the 24-element binary tetrahedral subgroup of SU(2) (unit quaternions `{+-1, +-i, +-j, +-k}` and `{(+-1 +- i +- j +- k)/2}`), `rho` its 2D fundamental representation, and `g(q) = Tr rho(q) = 2 Re(q)`. Exact enumeration in `checks.py` verifies `rho(qr)=rho(q)rho(r)`, `det rho=1`, `g` class, mean `0`, variance `v=1`, `G_max=2`, Fourier coefficient `c=1`, `d=2`, `Lambda=1/2`. At `n=2` all eight normalized chain tensors have image norm squared `1/8 = beta_2^2`, while the normalized coherent sum over the two intermediate-index modes has image norm squared `1/4 = Lambda^2 > 1/8`. For the product matrix coefficient `f(P)=rho_{00}(P)` composed with the product map, the exact ratio `||R_g f||^2/||f||^2 = 1/4` at both `n=2` and `n=4`, exceeding `beta_2^2=1/8` and `beta_4^2=1/32`.

## 3. Gauge-invariant counterexample to the per-cube ceiling

**Theorem 2 (`COUNTEREXAMPLE`, exact rational).** Use the latent-tau layered model with `G=2T`, `g=2 Re(q)`, `d=2`, `c=1`, `Lambda=1/2`, `v=1`, `G_max=2`; legal `m=2/5` (`m G_max=4/5<1`); legal geometry `b=2, n0=2, L0=8`, so `M=16, n'=4` and `K=240`. Let `f` be the gauge-invariant thin-rectangle Wilson loop on two parallel direction-1 segments of length `n'=4` on adjacent lines, joined by two transverse links, with `f = Tr_fund(U_loop)`. Then `f` is a real gauge-invariant local function (`Var(f)=1` under the product-Haar local marginal), and for every single-side matched cube `V_x` (one full long segment inside the cube, no other loop links inside; there are `2n'^2=32` such anchors),

    ||P_x f||^2 / Var(f) >= m^2 Lambda^2 rho_1 = (4/25)(1/4)(4/25) = 4/625,

whereas the claimed per-cube ceiling is

    m^2 beta_4(g)^2 = (4/25)(1/32) = 1/200.

Hence `||P_x f||^2/Var(f) - m^2 beta_4(g)^2 = 7/5000 > 0`, refuting the per-cube bound and therefore the operator-norm bound `||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2` used to prove the sharper rate.

*Proof.* Because `f(U_loop) = g(P_1 V P_2^{-1} W)` depends on the `n'=4` inside links of the matched segment only through their product `P_1`, and the conditional density coefficient on that hit line is `m delta_t g(P_1 D_1)`, the projection is

    (P_x f)(ext) = m delta_t I(X,D),   I(X,D) = int_{G} g(A X) g(A D) dA,

with exterior loop variables `X = V P_2^{-1} W` uniform on `G` (a product of independent uniform variables), `D=D_1` uniform on `G`, independent of `X`, and `delta_t` independent of both. Hence `||P_x f||^2 = m^2 rho_K E_{X,D}|I(X,D)|^2`. Exact 2T enumeration gives `E_{X,D}|I(X,D)|^2 = 1/4`. Also `rho_K >= rho_1 = m^2 v = 4/25` by the martingale identity (and exact enumeration confirms `rho_1=4/25`, `rho_2=2826806327432/11123192171025 > rho_1`). Substituting gives `||P_x f||^2 >= (4/25)(1/4)(4/25)=4/625`. Since `Var(f)=E|g(U_loop)|^2 = v = 1` for the uniformly distributed loop holonomy, the claimed ceiling `1/200` is violated by `7/5000`. `square`

The witness `f` is gauge invariant, unlike the non-gauge-invariant open-segment modes used in the earlier per-cube erratum; it therefore directly contradicts the claimed per-cube operator bound on the gauge-invariant local space used in the sharper-rate proof.

## 4. Global averaged quotient: final rate not refuted

For the same thin-rectangle loop, the exact cube-anchor geometry at `n'=4` has `N_B = n'^2(2n'-1)(n'+1) = 560` anchors meeting the support, with `2n'^2=32` single-side matched anchors and `n'^2(n'-1)=48` both-side matched anchors (partial overlaps vanish because `g` has mean zero on every link). Therefore

    E_{n'}(f)/Var(f) = N_B/n'^4 - [2 m^2 Lambda^2 rho_K + (n'-1) m^4 Lambda^4]/n'^2.

Using `rho_K <= 1`, the subtracted term is at most `(2*(4/25)*(1/4) + 3*(16/625)*(1/16))/16 = 53/10000`, so

    E_{n'}(f)/Var(f) >= 35/16 - 53/10000 = 10911/5000 > 1 > 199/200 = 1 - m^2 beta_4^2.

Thus this witness does **not** refute the global `BP_loc` inequality at the claimed sharper rate `1 - m^2 beta_{n'}^2`; it only falsifies the response-norm lemma, the per-cube ceiling lemma and the published proof. The statement of the sharper-rate global inequality remains `OPEN`; the valid weaker rate `1 - m^2 Lambda(g)^2 rho_K(g,m)` (uniform `1 - m^2 Lambda(g)^2`, equal to `24/25` at `m=2/5`) is confirmed.

## 5. Audit of inherited claims and errata

1. **Response-norm lemma:** `COUNTEREXAMPLE` (exact) for every `n>=2` and every irreducible component with `d>=2, c_rho != 0`; the true norm is `Lambda(g)=max_rho |c_rho|/d_rho`, independent of `n`. The measured ratio between true and claimed squared norm on a single irrep is `d^{n-1}` (`2` at `d=2,n=2`; `8` at `d=2,n=4`). This independently confirms the exact-phase companion report's correction with a new 2T (SU(2)-subgroup) verification alongside its D8 witness.
2. **Per-cube ceiling lemma:** `COUNTEREXAMPLE` via the gauge-invariant 2T rectangle loop above, `4/625 > 1/200` (gap `7/5000`) at legal `n'=4, m=2/5`.
3. **Sharper-rate theorem proof:** invalid, because it depends on the two false lemmas above. The printed SU(2) `127/128` row at `m=1/2` is also outside the positive-density domain: with `G_max=2` for the fundamental character, `m G_max=1` at `m=1/2`, whereas the theorem requires `m G_max<1`; use `m<1/2` and the valid rate `1-m^2 Lambda^2 rho_K` (for example `24/25` uniform at `m=2/5`).
4. **Final global inequality at the sharper rate:** not refuted by this loop (Section 4); its status is `OPEN` as stated, not `PROVED`.
5. **Actual 4D SU(2) Wilson:** all actual-Wilson targets remain `OPEN`; this report is operator algebra and a constrained pure-link layered finite-group result only.

## 6. Reproduction and credits

`checks.py` is pure Python 3 standard library, deterministic, reads no external files, uses exact `Fraction` arithmetic throughout, and ends with `SUMMARY PASS=64 FAIL=0` (exit 0; stored in `checks.log`). Sections: (A) 2T group and fundamental representation, class/character/moment checks; (B) exact response action on chain tensors and coherent sums, `n=2` and `n=4` product-coefficient ratios; (C) legal geometry, `rho_1`, `rho_2`, loop-projection integral, per-cube ceiling comparison and global quotient robustness; (D) domain audit of the printed `m=1/2` row. Credits: the nonabelian layered separator report under audit (response-norm and per-cube claims), the companion exact-phase-selection report (posterior `rho_K`, `Lambda` correction and D8 witness), and the exact phase-selection error report (odd-`T` exterior posterior). No external material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
