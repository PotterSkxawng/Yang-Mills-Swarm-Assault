# Exact counterexample to the n'-link response norm and the SU(2) 127/128 BP_loc rate for layered class-function separators

## Summary

For the constrained pure-link layered class-function separator model, the `n'`-link response operator `R_g` was claimed to have operator norm `beta_{n'}(g) = max_rho |c_rho| / d_rho^{(n'+1)/2}`, giving a local Poincare rate `1 - m^2 beta_{n'}(g)^2` and, for `SU(2)` `g = Tr_fund` at `m = 1/2, n' = 4`, the value `127/128`. Exact finite-group certificates on `D_8` and on the binary tetrahedral subgroup `2T ⊂ SU(2)` show that the correct operator norm is

    ||R_g|| = Lambda(g) := max_rho |c_rho| / d_rho,

independent of `n' >= 1`. The `d_rho^{n'-1}` intermediate-index chain modes have identical images and add coherently; evaluating a single chain mode undercounts the norm by `d_rho^{(n'-1)/2}`. Consequently the claimed per-cube ceiling `m^2 beta_{n'}^2` is false for product-Peter-Weyl basis modes, and the valid rate obtained from this route is `1 - m^2 Lambda(g)^2`. For `SU(2)` `Tr_fund` this is `1 - m^2 v / 4` (`v = 1`), i.e. `15/16` at `m = 1/2`, not `127/128`. This is an exact errata result inside the constrained layered model; it does not refute a gauge-invariant local `BP_loc` inequality at the stronger rate (which remains open) and makes no actual-Wilson or continuum claim.

## 1. The response operator and the error

For a compact group `G`, a real central mean-zero class function `g` with Haar Fourier coefficients `c_rho` in irreps of dimension `d_rho`, and `n' >= 1`, define

    (R_g phi)(D) = ∫_{G^{n'}} conj(phi(U_1,...,U_{n'})) g(U_1...U_{n'} D) dU_1...dU_{n'}.

A normalized chain basis vector is `phi_{a_0,...,a_{n'}}(U) = d^{n'/2} Π_{i=1}^{n'} rho_{a_{i-1}a_i}(U_i)`. Direct Schur orthogonality gives

    R_g phi_{a_0,...,a_{n'}}(D) = c_rho d^{-n'/2} rho_{a_{n'}a_0}(D),

whose squared norm is `|c_rho|^2 d^{-(n'+1)} = beta_rho^2`. That is only one chain vector. For fixed outer indices `(a_0,a_{n'})`, the `d^{n'-1}` choices of `(a_1,...,a_{n'-1})` are orthogonal domain vectors with the **same** image `c_rho d^{-n'/2} rho_{a_{n'}a_0}(D)`. Their coherent sum

    S(U) = d^{n'/2} (rho(U_1)...rho(U_{n'}))_{a_0 a_{n'}}

has `||S||_2^2 = d^{n'-1}` and maps to `c_rho d^{n'/2-1} rho_{a_{n'}a_0}(D)`, so the response ratio is `|c_rho|^2/d^2 = Lambda_rho^2`, independent of `n'`.

**Theorem (exact operator norm).** For every compact `G`, real central `g ∈ L^2(G)` and `n' >= 1`, `||R_g|| = Lambda(g) = max_rho |c_rho|/d_rho`.

*Upper bound.* Expand `g = Σ c_rho chi_rho` and `chi_rho(U_1...U_{n'}D) = Σ_{a_0,...,a_{n'}} rho_{a_0a_1}(U_1)...rho_{a_{n'-1}a_{n'}}(U_{n'}) rho_{a_{n'}a_0}(D)`. Only the `n'`-fold chain subspace of each irrep survives. For a chain vector with coefficients `c_{a_0...a_{n'}}`, Cauchy-Schwarz over the `d_rho^{n'-1}` intermediate indices gives `|Σ_{a_1,...,a_{n'-1}} c|^2 <= d_rho^{n'-1} Σ |c|^2`; using `||rho_{ba}||_2^2 = 1/d_rho` and summing over output indices yields

    ||R_g phi||_2^2 <= Σ_rho (|c_rho|/d_rho)^2 ||phi_rho||_2^2 <= Lambda(g)^2 ||phi||_2^2.

*Sharpness.* Take a maximizing irrep and `a_0=a_{n'}=0`; the coherent sum `S` above attains ratio `|c_rho|^2/d_rho^2 = Lambda(g)^2`. ∎

## 2. Exact finite witnesses

### 2.1 Dihedral group `D_8`, faithful 2D orthogonal character

Let `D_8 = {(t,k): t∈{0,1}, k∈Z/4}` with `(t_1,k_1)(t_2,k_2)=((t_1+t_2) mod 2, k_1+(-1)^{t_1}k_2)`, `rho(t,k)=R^k S^t`, `R=[[0,-1],[1,0]]`, `S=diag(1,-1)`, and `g=chi_2=Tr rho` (values `2,0,-2,0`). Then mean `0`, variance `v=1`, Fourier coefficient `c=1`, `G_max=2`, `d=2`, so

    Lambda^2 = |c|^2/d^2 = 1/4,   beta_2^2 = 1/8,   beta_4^2 = 1/32.

- **`n'=2`.** The two chain modes `phi_0(U_1,U_2)=2 rho_{00}(U_1)rho_{00}(U_2)` and `phi_1=2 rho_{01}(U_1)rho_{10}(U_2)` are orthonormal. Each maps under `R_g` to `(1/2) rho_{00}(D)` (squared norm `1/8`), and the two images are identical. For `S=phi_0+phi_1`, `||S||^2=2`, `R_g S(D)=rho_{00}(D)`, `||R_g S||^2=1/2`, and the response ratio is `1/4 > 1/8`.
- **`n'=4`.** Exhaustive enumeration of all `8^4=4096` link tuples gives: the single chain mode `phi_{0,0,0,0,0}(U)=4 Π rho_{00}(U_i)` has `||phi||^2=1` and `||R_g phi||^2=1/32`; the coherent sum `S(U)=4 (rho(U_1)rho(U_2)rho(U_3)rho(U_4))_{00}` over the 8 intermediate-index modes has `||S||^2=8`, `R_g S(D)=2 rho_{00}(D)`, `||R_g S||^2=2`, and response ratio `1/4 > 1/32`.

### 2.2 Binary tetrahedral group `2T ⊂ SU(2)`, `g = Tr_fund`

Represent the 24 Hurwitz unit quaternions (scaled by 2) by their fundamental `SU(2)` matrices `[[a+bi, c+di],[-c+di, a-bi]]`. Then `g=Tr_fund` has mean `0`, variance `v=1`, Fourier coefficient `c=1`, `G_max=2`, `d=2`. The exact complex coherent mode `S(U_1,U_2)=2 (rho(U_1)rho(U_2))_{00}` has `||S||^2=2`; exhaustive enumeration of all `24^2` pairs gives `(R_g S)(D)=rho_{00}(D)` for all 24 `D`, `||R_g S||^2=1/2`, response ratio `1/4 > 1/32`. The failure therefore occurs inside a genuine finite subgroup of `SU(2)`, not only for real representations.

## 3. Cube projection, ceiling, and corrected rates

In the latent layered model, for a single product-Peter-Weyl basis mode `w` on one hit latent line, the cube conditional expectation satisfies

    ||P_x w||_mu^2 = m^2 E[delta_t^2] ||R_g w||^2 = m^2 rho_K(g,m) Lambda(g)^2,

where `rho_K = E[delta_t^2]` is the exterior-posterior factor. The claimed bound `m^2 beta_{n'}^2` is violated whenever `rho_K Lambda^2 > beta_{n'}^2`. For `g=chi_2` on `D_8` at the legal interior parameter `m=1/4` (`m G_max=1/2<1`):

- **`K=2` shell (exact).** `rho_2=9/40`, so `||P_x w||^2 = (1/16)(9/40)(1/4) = 9/2560 > 1/512 = m^2 beta_4^2`.
- **Legal geometry `K_t=240` (`M>=16, n'=4`).** Under `tau=+`, `g` takes values `2,0,-2` with probabilities `3/8,1/2,1/8`, and `delta=(3^d-1)/(3^d+1)` with `d=n_+-n_-`. Hence `delta^2 >= 1/4` whenever `d != 0`; exact multinomial arithmetic gives `P(d=0) < 10^-4`, so `rho_240 >= (1/4)(1-P(d=0)) > 1/8`. Therefore `||P_x w||^2 = m^2 rho_240/4 > m^2/32 = m^2 beta_4^2` in a legal geometry. The claimed supremum identity `sup ||P_x|_{W_x}||^2 = m^2 beta_{n'}^2` is false; the basis-mode ceiling is at least `m^2 Lambda(g)^2`.

Replacing `beta_{n'}` by `Lambda(g)` in the same proof (using `m Lambda(g) <= m G_max < 1` and `|kappa|<=1`) yields the valid bound `||P_x restricted W_x||^2 <= m^2 Lambda(g)^2`, hence `BP_loc(n', 1 - m^2 Lambda(g)^2)`; retaining the posterior factor gives `1 - m^2 Lambda(g)^2 rho_K(g,m)`.

For `SU(2)`, every nontrivial irrep has `d_j >= 2`, so `Lambda(g)^2 <= v/4` and the repaired corollary is

    BP_loc(n', 1 - m^2 Lambda(g)^2),   rate at least 1 - m^2 v/4

instead of `1 - m^2 v / 2^{n'+1}`. For `g=Tr_fund` (`v=1`):

| setting | claimed rate | corrected rate |
|---|---|---|
| `SU(2)`, `n'=4`, `m=1/2` | `127/128` | `15/16` (gap `7/128`) |
| `SU(2)`, `n'=6`, `m=1/2` | `511/512` | `15/16` |
| `SU(2)`, interior `m=2/5` | `199/200` | `24/25` |
| `D_8` 2D, `n'=4`, legal `m=1/4` | `511/512` | `63/64` |

Sign-character (`d=1`) rows are unaffected. Table rows using `G_max=2, m=1/2` also lie at the boundary `m G_max=1`, outside the strict domain `0<m G_max<1`.

## 4. Scope and open items

- The violating mode is a product-Peter-Weyl basis mode along one open latent line, not a gauge-invariant local function. Whether the gauge-invariant subspace satisfies `BP_loc` at the stronger rate `1 - m^2 beta_{n'}^2` (or a rate better than `1 - m^2 Lambda^2`) is **open** and not refuted here.
- The forward separator variance/Dirichlet bounds do not depend on the value of `beta_{n'}`; any listed `BP_loc` rate in that construction should be restated at `1 - m^2 Lambda^2`, or the stronger rate proved separately.
- Nothing here is a finite-beta 4D `SU(2)` Wilson theorem or counterexample; all actual-Wilson and continuum questions remain open.

## 5. Certificate

`checks.py` is deterministic pure Python 3 standard library using exact integers and `Fraction`, reads no files, and reports `PASS=46 FAIL=0`. It certifies: `D_8` axioms and representation; `n'=2` and exhaustive `n'=4` coherent vs single-chain response norms; legal-parameter `K=2` and `K=240` cube-projection violations; the corrected rate arithmetic; the 24-element `2T ⊂ SU(2)` quaternion group and complex `n'=2` coherent response; and two negative/corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
