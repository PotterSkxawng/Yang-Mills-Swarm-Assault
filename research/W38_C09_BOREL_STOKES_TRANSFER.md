# report - C09 Bridge/Consumer 1: Exact Borel-Stokes jet through cost 16, unbounded level sets at `a=2` on every torus, and the mass-gap routeI transfer chain

**Slot:** report · **Campaign:** C09 (Exact series, Borel analytic structure, legal-torus singularities) · **Role:** B1 Bridge/Consumer 1
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson existence, `(H2)`, or mass-gap theorem is claimed.

---

## 0. Verdict at a glance

1. **`PROVED` - exact subleading `(t-2)log(1-t/2)` Borel coefficient through cost 16.** Extending the earlier working reports `t=2` jet to the full corrected one-step coarse activity `E_c1` through support area 16 / activity cost 16 (all-half areas 4-16 plus mixed cost-16 families A, B):
   \[
   \mathcal B E_{c1}^{\le 16}(t)
   =-\frac{8\,372\,560}{\pi}\log u-\frac{360\,278\,232}{\pi}\,u\log u+O(u^2\log u),
   \qquad u:=1-\frac t2 .
   \tag{1}
   \]
   The leading coefficient confirms earlier working reports (`C_num=-8,372,560`, cumulative cost≤16). The subleading coefficient is new: exact per-term numerators sum to
   `-120 - 9 984 - 342 720 - 465 696 - 23 923 200 - 334 235 904 - 777 600 - 523 008 = -360 278 232`
   for areas `4,8,10,12,14,16,mixed A,mixed B`. Exact product-rule derivation and 72/0 checks (`src/checks.py`, `logs/checks.log`).
2. **`PROVED` - exact large-`β` (`z=1/β`) jet and H2-type rational descendants.** For the corrected cost≤16 connected activity `G(β)`:
   \[
   G(0^+)=266\,042,\quad [z]G=-6\,316\,284,\quad C_G=-\frac{8\,372\,560}{\pi},\quad E_{u,G}=-\frac{360\,278\,232}{\pi}.
   \]
   Composition rule (`PROVED`, extends report's single-variable rule): for `\Phi(G)` analytic at `G_0`,
   \[
   C_{\Phi}=\Phi'(G_0)C_G,\qquad E_{u,\Phi}=\Phi'(G_0)E_{u,G}-2C_G\,G_1\,\Phi''(G_0).
   \tag{2}
   \]
   Exact outputs (checked `Fraction` arithmetic):
   `\log(1+G)`: `\pi C=-8372560/266043`, `\pi E_u=3305810619368/23592959283`;
   `G/(1+G)`: `\pi C=-8372560/70778877849`, `\pi E_u=38561455130728/6276741666527169`;
   variance model `2G/(1+G)^2`: `\pi C=4454888469920/18830224999581507>0`, `\pi E_u=-6839238382096656752/556627727729295874089`.
   The sign flip of the variance model confirms report's normalization-saturation mechanism with the corrected cost-16 data.
3. **`PROVED` - first-order wall at `t=2` is forced by every connected graph term; exact lateral jump.** Every connected spin-network term in the character expansion carries `N_odd≥1` odd spins (fusion parity with the single fundamental boundary loop), and every corrected amplitude through cost 16 is strictly positive; hence
   \[
   C_{\log}^{(\le 16)}=-\frac{2}{\pi}\sum_{s}A_s N_{\rm odd}(s)\prod_f(n_f+1)<0
   \]
   with no leading-log cancellation. The Stokes/lateral jump across the positive ray is
   `2\pi|C_{\log}|=2\cdot 8\,372\,560\,e^{-2\beta}(1+O(\beta^{-1}))=16\,745\,120\,e^{-2\beta}(1+O(\beta^{-1}))`.
   No finite truncation has a Borel singularity in `|t|<2`.
4. **`PROVED` (new exact algebraic counterexample on every torus) - level sets of the complexified Wilson action at `a=2` are unbounded on every legal `L^4` torus.** On `Λ_L=(Z/LZ)^4`, `L≥2` (in particular legal `L≥8`), let `A_C=Σ_p(1-½ tr U_p)` on `(SL_2(C))^E`. For **every** `a∈C` there is a holomorphic family `U(t)` with `A_C(U(t))≡a` for all `t∈C^*` and `||U(t)||→∞`. Explicitly: set `U_0(x)=diag(t,t^{-1})` for all `x`, one special link `U_1(x^*)=h_a` with `tr h_a=(6-a)/3`, all other links `=I`. Exactly the 6 plaquettes containing `e_1(x^*)` have holonomy conjugate to `h_a^{\pm1}` (trace `(6-a)/3`); all others are `I`. Hence
   \[
   A_C=\sum_{p\ni e_1(x^*)}\Bigl(1-\tfrac12\operatorname{tr}h_a\Bigr)=6-3\,\frac{6-a}{3}=a,
   \]
   while the winding Polyakov loop in direction `0` is `diag(t^L,t^{-L})→∞`. At `a=2`, `tr h_2=4/3` (`h_2=diag(λ,λ^{-1})`, `λ=(2±i√5)/3∈SU(2)`).
   **Consequence (`COUNTEREXAMPLE` to the naive properness/fiber-compactness route):** "the fiber at `a=2` is bounded/compact" is false on every legal torus; moreover the construction works for **every** `a∈C`, so noncompact level sets alone do not single out `2` as an atypical bifurcation value. The sharp open membership question is unchanged: whether `2` is an asymptotic critical value/bifurcation value in the sense of vanishing-cycle/Stokes connectivity (not merely an unbounded level-set limit).
5. **`PROVED-CONDITIONAL` / bridge - mass-gap routeI transfer constants and the exact missing lemma.** The graph-expansion Borel radius is exactly `2 < c_*=3π²/11=2.691710291206…`; along the dyadic tuning `β_k=sk`, `s=log2/c_*=0.257511806833…`, the `t=2` excess at `k=40` is `2^{(1-2/c_*)40}=1242.5769` (`8×=9940.6155` in report's normalization). Hence any mass-gap routeI proof through the termwise character expansion must supply a **legal-torus cancellation/persistence decision at `2`**: either (C1) no physical singularity of the pushforward densities at `a=2` in the bifurcation sense, including the asymptotic-critical/vanishing-cycle test, and (C2) analyticity of the full nonlinear Borel expression in a neighbourhood of `2` (no convolution accumulation), or an explicit physical complex critical point/thimble at `a=2` with nonzero summed Stokes coefficient. Exact transfer constants and campaign interfaces are in §3.
6. **Exact status spelled once:** all results above are finite exact algebra, formal Borel jets, an explicit algebraic family, or a conditional consumer bridge. Actual 4D SU(2) Wilson `(H2)`, legal-torus membership `2∈V_crit(L)` in the bifurcation sense, full nonlinear Borel analyticity, and the Clay mass gap remain `OPEN`.

---

## 1. Exact Borel jet derivation (`PROVED`)

### 1.1 Hypergeometric endpoint and product rule

With `z=1/β`, `S_ν(z)∼Σ b_k^{(ν)}z^k`, `b_k^{(ν)}=(ν+1/2)_k(1/2-ν)_k/(k!2^k)`,
`\mathcal B S_ν(t)={}_2F_1(ν+½,½-ν;1;t/2)` (report; report). At `u=1-t/2→0`:
\[
\mathcal B S_\nu(t)=C_\nu\log u+D_\nu u\log u+O(u^2\log u),\quad
C_\nu=\frac{(-1)^{\nu+1}}{\pi},\quad D_\nu=-(\nu^2-\tfrac14)C_\nu .
\]
For `R_j=S_{2j+1}/S_1`: `C(R_j)=-2/\pi` if `2j` odd (half-integer spin), `0` if `2j` even (integer spin); `E_u(R_j)=+3/\pi` (half-integer), `-8j(j+1)/π` (integer). For `ρ_{n/2}=(n+1)R_{n/2}` (`d=n+1`, `j=n/2`, first coefficient `a=-d((n+1)^2-1)/2=-2d j(j+1)`):
\[
d=d,\qquad a=-2d\,j(j+1),\qquad
C_\rho=-\frac{2d}{\pi}\mathbf 1_{n\ {\rm odd}},\qquad
E_{u,\rho}=\frac{1}{\pi}\begin{cases}3d,&n\ {\rm odd},\\-2dn(n+2),&n\ {\rm even}.\end{cases}
\]
For a monomial `P=∏_{k=1}^m f_k` (product rule `C_{fg}=f_0C_g+g_0C_f`, `E_{fg}=f_0E_g+g_0E_f-2C_gf_1-2C_fg_1`):
\[
C_P=\sum_k C_k\prod_{l\ne k}d_l,\qquad
E_{u,P}=\sum_k E_k\prod_{l\ne k}d_l
-2\sum_{k<l}(C_k a_l+C_l a_k)\prod_{m\ne k,l}d_m .
\tag{3}
\]
Equivalently `C_P=-(2/\pi)(∏d_l)\sum_{k:n_k\ {\rm odd}}1`. For monomials in `\rho=\rho_{1/2}` (`d=2,a=-3,C=-4/\pi,E=6/\pi`):
\[
C_{\rho^A}=-\frac{A\,2^{A+1}}{\pi},\qquad
E_{u,\rho^A}=\frac{3A(3-2A)2^A}{\pi}.
\tag{4}
\]
Formula (4) is exact and was verified for `A=4,8,10,12,14,16`.

### 1.2 Cost≤16 term table (exact integers; coefficient of `1/\pi`)

| term | coefficient | value at `z=0` | `[z]` | `\pi C` | `\pi E_u` |
|---|---:|---:|---:|---:|---:|
| area 4 all-half | `1/8` | `16` | `-96` | `-128` | `-960` |
| area 8 all-half | `1/8` | `256` | `-3072` | `-4096` | `-79872` |
| area 10 all-half | `21/32` | `1024` | `-15360` | `-20480` | `-522240` |
| area 12 all-half | `77/512` | `4096` | `-73728` | `-98304` | `-3096576` |
| area 14 all-half | `89/64` | `16384` | `-344064` | `-458752` | `-17203200` |
| area 16 all-half | `15007/4096` | `65536` | `-1572864` | `-2097152` | `-91226112` |
| mixed A `ρ_{1/2}^4ρ_1^6` | `10/81` | `11664` | `-349920` | `-93312` | `-5552064` |
| mixed B `ρ_{1/2}^{13}ρ_{3/2}` | `3/256` | `32768` | `-884736` | `-917504` | `-44630016` |
| **weighted total** | | **266042** | **-6316284** | **-8372560** | **-360278232** |

Weighted `\pi E_u` per term: `-120,-9984,-342720,-465696,-23923200,-334235904,-777600,-523008`. This yields (1). Note `ρ_{1/2}=2R` (so the `R`-variable polynomial used in report has `G(1)=G_0(ρ=2)`, matching `266042=264218+1440+384`).

### 1.3 Composition rule and H2-type descendants

Let `G(z)=G_0+G_1z+\cdots` have Borel singular jet `(C_G,E_u,G)` and `\Phi` analytic at `G_0`. Expanding `\Phi(G)=\sum_m\Phi^{(m)}(G_0)(G-G_0)^m/m!` and using (3) with `f=G-G_0` having `f_0=0`:
`C_{f^2}=0`, `E_{u,f^2}=-4C_G G_1`, and `(f^m)` contributes zero to the `u\log u` coefficient for `m≥3` because `[z]f^m=0` and its leading log vanishes. This proves (2):
`C_\Phi=\Phi'(G_0)C_G`, `E_{u,\Phi}=\Phi'(G_0)E_{u,G}-2C_G G_1\Phi''(G_0)`.
Setting `G_0=1`, `G_1=-3/2`, `C_G=-2/\pi`, `E_{u,G}=3/\pi` recovers report's single-variable `R` chain rule `C=-2\Phi'(1)/\pi`, `E_u=3\Phi'(1)/\pi-6\Phi''(1)/\pi`, confirming normalization. Exact rational outputs for `log(1+G)`, `G/(1+G)`, `2G/(1+G)^2` are listed in §0.2 and checked in `src/checks.py` §C. These are finite two-plaquette/connected-indicator bridge models built from the corrected cost-16 series (not actual H2 forms).

---

## 2. Unbounded level sets at every value, including `a=2` on legal tori (`PROVED`)

**Theorem 1.** Let `L≥2`, `Λ=(Z/LZ)^4`, and `A_C:(SL_2(C))^{E(Λ)}→C`, `A_C(U)=Σ_p(1-½ tr U_p)`. For each `a∈C` there is an algebraic map `t↦U^{(a)}(t)`, `t∈C^*`, such that `A_C(U^{(a)}(t))≡a` and `||U^{(a)}(t)||→∞` as `t→∞`; the winding Polyakov loop in direction `0` is `diag(t^L,t^{-L})`. In particular, on every legal `L≥8` torus the level set `A_C^{-1}(2)` contains an unbounded algebraic curve.

*Proof.* Fix `x^*∈Λ`, `t∈C^*`, `D_t=diag(t,t^{-1})`. Choose `h_a=diag(λ,λ^{-1})∈SL_2(C)` with `λ+λ^{-1}=(6-a)/3` (quadratic `λ^2-\tau\lambda+1=0`, `\tau=(6-a)/3`, always solvable over `C`; at `a=2`, `\tau=4/3` and `λ=(2±i√5)/3∈SU(2)`). Set `U_0(x)=D_t` for all sites, `U_1(x^*)=h_a`, all other links `I`. For `L≥2`, a link lies in exactly 6 plaquettes (checked combinatorially for `L=8`; true for all `L≥2`). Of the 6 plaquettes containing `e_1(x^*)`, two lie in each of the planes `(0,1),(1,2),(1,3)`: their holonomies are `h_a^{\pm1}` or `D_t h_a^{\pm1}D_t^{-1}` (trace `τ`); every other plaquette has holonomy `I` (trace 2; in the `(0,1)` plane `D_t I D_t^{-1} I=I`). Hence `A_C=6(1-\tau/2)=6-3\tau=a`. The winding loop in direction 0 is `D_t^L`, unbounded and gauge-invariant. ∎

**Corollary (scope).** (i) The fiber-compactness/properness argument for excluding an `a=2` asymptotic value fails identically on every legal torus and, by the same construction, at **every** `a∈C`; it is not a `2`-specific obstruction. (ii) This does **not** establish that `2` is an atypical bifurcation value at infinity (which requires asymptotic critical points/pinches or a fiber-topology change), nor does it prove persistence/cancellation of the physical Borel transform. It sharpens the `(C1)` hypothesis: excluding `a=2` must mean *no asymptotic critical value / no connected vanishing cycle / no pinch at `2`*, not *no unbounded level-set component at `2`*. Prior real critical-value exclusions on legal tori (`{0,π}` min action 12, flux `>19.7`, constant-link `≥2L^4`) are unaffected.

---

## 3. Surface-cancellation statement and mass-gap routeI transfer chain

### 3.1 What the exact data prove and do not prove

- **`PROVED` finite-term:** every connected graph/mixed term through cost 16 has strictly negative `C_{\log}`; the cumulative `t=2` Borel radius is exactly 2 (`<c_*`), with exact jet (1) and jump `16,745,120 e^{-2β}(1+O(1/β))`.
- **`PROVED` conditional on termwise resummation:** if an all-area/spin character sum were termwise Borel-summable to the exact weak-coupling Borel transform near `t=2` with nonnegative amplitudes, the `t=2` branch could not cancel by sign. But the character sum is nonuniform at weak coupling (`ρ_j→2j+1`, `j→∞`), so no such conclusion holds for the exact finite-torus `H2` forms.
- **`PROVED-CONDITIONAL` consumer theorem (report/323 sharp form):** assume (B0) zero-mode/log separation; (B1)-(B3) Stokes/tail bounds giving analyticity of the summed nonlinear Borel expression in `|t|<c_r` for some `c_r>c_*=3π²/11`; (C1*) no **physical** singularity of the H2 pushforward densities at `a=2` in the asymptotic-critical/vanishing-cycle sense; (C2*) no nonlinear convolution/zero accumulation at `2`. Then the dyadic tuned line with `β_k=sk`, `s=log2/c_*=0.257511806833…`, has no `t=2` Stokes obstruction; the exact `c_r=2` budget fails with excess `1242.5769` at `k=40` (`8×=9940.6155` in the report endpoint normalization). Without cancellation of the exact full series at `t=2`, any `c_r>2` disk proof for the termwise expansion is impossible.
- **Exact missing lemma to close mass-gap routeI through this route:** on legal `L≥8` tori, decide whether `2` is a **physical** asymptotic critical value / pinch (with nonzero summed Stokes coefficient after gauge quotient) or is excluded in the bifurcation sense; prove (C2*) analyticity of the full nonlinear Borel expression in a neighborhood of `2`; and supply (B0)-(B3) uniform in `f` and the H2 tower. Theorem 1 shows the decision cannot be made by fiber compactness alone.

### 3.2 Campaign interface map

- **→ C13 (`X_avg/H2/BL`, direct attack):** the Borel route can at best produce a conditional `(H2)_diag^{tail}` on one tuned line; it does not replace direct `(BL)`/`X_avg` bounds. Exact input: `t=2` radius and Stokes jump above; missing lemma is the legal-torus bifurcation decision + full nonlinear neighborhood analyticity. C13 should keep the direct route independent of any `t=2` cancellation assumption.
- **→ C11/C12 (fibre margin `α_D`, SDPI Gram):** unaffected numerically; the exact cost-16 series gives sharp `G_0,G_1` diagnostics for finite-plaquette toy SDPI/ratio models (composition rule (2)) but no actual-Wilson margin input. The two `α` constants remain independent of the Borel radius.
- **→ C14 (higher chaos/intermediate laws):** exact `ρ_{n/2}` Borel parity rule and `E_u` formulas extend all-spin tests; integer-spin-only forms cancel leading log but keep `(t-2)log` (`E_u=-16/π` for `Q=I_3/I_1`, `-48/π` for `ρ_1`), so a leading-log-only diagnostic can falsely report cancellation in integer-spin channels.
- **→ C16-C20 (existence/OPE):** the `t=2` graph branch is an obstruction only to the *weak-coupling Borel/transseries* route for `(H2)`; it does not affect the constructive strong-coupling/existence chain or `(O4c)`/`(I1')` limits. No transfer constant from `C_{\log}` into those proofs.
- **→ C02/C05/C06 (fixed-box/zero-free/adaptive truncation):** the exact large-`β` `z`-jet (`ρ_j` series, continued-fraction majorants) and the exact cost≤16 polynomial are reusable test data; note the small-`β` Taylor `E_{c1}(β)` and the large-`β` Borel variable `z=1/β` are two distinct expansions.
- **→ C09 remaining threads (E1-E4 / P1-P4):** exact `β^{18}`/area-18 coefficient still requires the area-18 all-half amplitude sum `A_{18}` and any mixed cost-18 families; the Borel cost-18 cumulative then adds `C_{\log}^{(18)}=-2N_{\rm odd}(\cdots)/\pi` and `E_u` via (3). The legal-torus `a=2` bifurcation question remains `OPEN`; Theorem 1 removes only the improper compact-fiber route.

### 3.3 Inherited constants audited

`c_*=3π²/11=2.691710291206…`, `s=0.257511806833…`, `2^{(1-2/c_*)40}=1242.576935`, `8×=9940.615482`; corrected area sums `1/8,1/8,21/32,77/512,89/64,15007/4096`; `c_R=2,32,672,616,22784,240112`; cumulative `C_num=-8,372,560` including mixed `-11,520-10,752`; `G_0=266,042`, `G_1=-6,316,284`. All reproduced by exact `Fraction` arithmetic (`src/checks.py`, **72 PASS / 0 FAIL**).

---

## 4. Files / reproducibility

- `the working archive` - this report.
- `the working archive` → `logs/checks.log` - pure Python 3 stdlib, deterministic, **72 PASS / 0 FAIL** (Borel endpoint/product/composition rules, cost≤16 jet table, rational descendants, level-set plaquette-count and complex-action family checks, dyadic constants, inherited area audit).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
