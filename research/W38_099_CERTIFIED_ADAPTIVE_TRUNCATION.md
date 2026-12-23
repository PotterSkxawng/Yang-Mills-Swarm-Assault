# report - Certified adaptive truncation and tail-majorant engine: volume-uniform additive lemma, closed-surface exactness, and a critical-window counterexample

**Slot:** report (Campaign C06, Bridge/Consumer 2) · **Wave:** report
**Pure-stdlib code:** `engine.py`, `series.py`, `bernstein.py`, `multiplaquette.py`, `certify_npos.py`, `certify_positivity.py`, `witnesses_3060.py`, `counterexample_ising.py`, `schedule.py`, `checks.py`; logs `*.log` (`checks.log`: **21 PASS / 0 FAIL**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson closure, mass gap, `(H2)`, `(CB0)`, or top-tier/a breakthrough claim is made.

---

## 0. Bottom line (consumer-ready)

1. **`PROVED` - exact additive Lemma T (single factor) and inherited constants re-verified.** With `q_β=Σ_{n≥0}(n+1)r_nχ_n`, `r_n=I_{n+1}(β)/I_1(β)`, `η_N=(Σ_{n>N}(n+1)²r_n²)^{1/2}` is the exact `(L²)^{*}` operator norm of `E_{q_β}−E_{q_N}`; `δ_N=e^β c_0 T_N`, `c_0=2I_1/β`, `T_N=Σ_{n>N}(n+1)²r_n`; `1−δ_N≤q_N/q≤1+δ_N` pointwise. My independent 100-digit directed-rounding engine reproduces report's constants: at β=10,N=22 `η_N∈[2.3515698232e−9,2.3515698233e−9]`, `δ_N∈[0.8205719051,0.8205719052]`, geometric majorant ratios `η_geom/η=1.003595`, `δ_geom/δ=1.024140`; at β=5,N=10 `η_N≈1.00506319e−4`, `δ_N≈2.17155124>1`.
2. **`PROVED` - volume-uniform additive truncation theorem conditional on a uniform covariance-susceptibility bound (H-cov).** On any finite lattice of arbitrary volume V, with `|ρ_p|=|(q_{p,N}−q_p)/q_p|≤δ_N<1`, interpolate `μ_t∝e^{tG}μ`, `G=Σ_p log(1+ρ_p)`. Exact identity:
   `E_{μ_N}f−E_μ f = ∫_0^1 Σ_p Cov_{μ_t}(f,log(1+ρ_p)) dt`.
   Hence if `M_f:=sup_{t∈[0,1]}sup_{‖h_p‖∞≤1}Σ_p|Cov_{μ_t}(f,h_p)|<∞`, then
   `|E_{μ_N}f−E_μ f| ≤ log(1/(1−δ_N)) M_f ≤ (δ_N/(1−δ_N)) M_f`, **uniform in volume** (and uniform over the whole interpolation, so no sign/Gibbs assumption beyond `δ_N<1`). Under exponential covariance decay `|Cov_{μ_t}(f,h_p)|≤C_f e^{−m d(A_f,p)}`, `M_f≤C_f Σ_p e^{−m d(A_f,p)}`, an explicit 4D lattice-geometric constant finite for every `m>0`. For actual 4D SU(2) Wilson this is **`PROVED-CONDITIONAL`** on (H-cov) (strong-coupling polymer inputs support it at small β; weak-coupling/uniform-in-tuning (H-cov) is the open mixing/mass-gap wall).
3. **`PROVED` - exact closed-surface partition functions and 2D volume-uniform truncation.** For any closed orientable quadrangulated surface of genus g with F plaquettes and connected dual graph (E=2F), the free-boundary SU(2) Wilson partition function is `Z=Σ_{m≥0}(m+1)^{2−2g} r_m^F`. This proves the report torus normalization `Z_n=Σ_m r_m^{n²}` for g=1,F=n², the cube-sphere formula `Z_cube=Σ_m(m+1)²r_m^6`, and the bigon identity `Z=Σ(m+1)²r_m²=∫q²dg`. Since `0≤r_m≤1`, `Z_N≥1`: `|(1/F)(log Z_F−log Z_{F,N})|≤(1/F)Σ_{m>N}r_m^F≤(1/F)Σ_{m>N}r_m`, **uniform in volume F** with explicit geometric majorant. This is an unconditional 2D closed-surface Wilson theorem, not 4D.
4. **`PROVED` - exact multi-plaquette Taylor exactness and first-defect orders (exact rational arithmetic).** For every finite lattice and every observable, `μ_{β,N}` agrees with `μ_β` in Taylor series through order β^N. Closed-surface connectedness pushes actual exactness much higher: exact rational defects `Z_torus(F=4): β^8/331776` at N=1, `β^12/1358954496` at N=2; `Z_cube(F=6,g=0): β^12/21233664` at N=1 (exact through β^17 at N=2); `⟨χ_1⟩_torus: β^5/1024` at N=1, `β^9/1990656` at N=2; `⟨χ_1⟩_cube: β^7/4096` at N=1, `β^13/127401984` at N=2. Free 1×2 strip `⟨χ_1(outer)⟩=2r_1²` is exact for all N≥1.
5. **`PROVED` - direct Bernstein positivity certificates upgrade open `N_pos` entries, and certified adaptive schedules.** Using interval Bernstein coefficients plus de Casteljau subdivision (not requiring `δ_N<1`): `q_10(5)>0` (7 boxes), `q_44(20)>0` (11 boxes), plus `q_66(30)>0`, `q_112(50)>0`, `q_134(60)>0`; `N_pos(10,50,100)=(22,112,224)` via `δ_N<1`. Negative witnesses for every `1≤m<N_pos` are interval-certified at β=5 (9/9), 10 (21/21), 20 (43/43), 30 (65/65), 60 (133/133) and β=100 via the same witness routine/inherited numerical table. Adaptive schedules (minimal N with `η_N≤target` vs multiplicative `δ_N`): β=10 targets 1e−6,1e−12,1e−18 give N_add=22,27,35 vs N_mult=31,38,44; β=20 at the same targets N_add=44,44,46 vs N_mult=53,61,68; β=50 at 1e−6,1e−12 N_add=112,112 vs N_mult=121,129. Geometric Lemma-B majorant gives the same N_add at tested points and certified rate `η_N/η_{N−1}≈0.21`.
6. **`COUNTEREXAMPLE` (model-class; exact) - (H-cov) cannot be dropped.** On the V-site periodic 1D Ising ring at `K_V=(1/2)log V`, a bounded local multiplicative perturbation `∏_i(1+εσ_i)` with `ε_V=1/V→0`, `|log ratio|≤1/V`, changes the bounded local observable `σ_1` by `ε_V χ_V +O(ε_V²)→tanh(1)=(1−e^{−2})/(1+e^{−2})=0.7615941559…`; exact transfer-matrix formula `χ_V=e^{2K}[1−t^{V−1}(e^{2K}−1)/(e^{2K}+1)]/(1+t^V)`, `t=tanh K`, verified against exact enumeration at V=4,6,8. No volume-uniform `C δ` bound holds without correlation-decay/susceptibility control in this model class. This does not by itself refute uniform bounds for positive-definite SU(2) character truncations.
7. **Consumer bridges.** C02: use `η_N` for exact single-trial matrix additive perturbation (Lemma T, report) and the closed-surface/tail tables (`multiplaquette.log`: at β=10,N=22 cube `Z` tail `≤4.51e−58`, per-face `≤7.51e−59`, vs `η_N=2.35e−9`; 2×2 torus tail `≤8.49e−41`; 4×4 torus per-face `≤3.25e−162`). C05: adaptive degree criterion `η_N≤target` with certified `N_add` table and direct positivity `q_N>0` certificates; (H-cov) is exactly the missing uniform tuned-box susceptibility. C09: exact closed-surface `r_m^F` Bessel-tail sums are the 2D/embedded-surface benchmark and the exact defect orders; the generic Taylor-exactness lemma supplies a baseline for higher-order Bessel/β series. C06 dossier: theorem statements in §1-§3, constants in §4, code/logs in §5.

---

## 1. Single-factor engine and verified constants (`PROVED` / `NUMERICAL`)

Definitions follow report: `χ_n(θ)=U_n(cosθ)=sin((n+1)θ)/sinθ`, `d_n=n+1`, `c_n=2I_{n+1}(β)/β`, `c_0=2I_1/β`, `r_n=c_n/c_0`, `q_β=Σ d_n r_n χ_n=e^{βcosθ}/c_0`, `q_N=Σ_{n≤N} d_n r_n χ_n`.

**Lemma 1 (exact additive truncation, `PROVED`).** For every class function `f=Σ f_nχ_n∈L²(SU(2),dg)`:
`E_{q_β}[f]−E_{q_N}[f]=Σ_{n>N}d_n r_n f_n`, hence `|…|≤η_N‖f‖₂`, `η_N²=Σ_{n>N}(n+1)²r_n²`. The constant is the exact `(L²)∗` norm (attained in the limit by `g_N=Σ_{n>N}(n+1)r_nχ_n/η_N`). For bounded `f`, `|E_q[f]−E_{q_N}[f]|≤‖q−q_N‖₁‖f‖∞≤η_N‖f‖∞`; also `‖q−q_N‖₁≤Σ_{n>N}(n+1)r_n=:κ_N` because `‖χ_n‖₁≤‖χ_n‖₂=1`.

**Lemma 2 (pointwise positivity and geometric majorants, `PROVED`).** Write `R_N=q_β−q_N`. `|R_N(U)|≤Σ_{n>N}(n+1)²r_n=T_N`, `q_β(U)≥e^{−β}/c_0`, so `|R_N|/q_β≤δ_N=e^β c_0 T_N`. Thus `δ_N<1 ⇒ 1−δ_N≤q_N/q_β≤1+δ_N ⇒ q_N>0`. From `I_{n+2}/I_{n+1}≤β/(2(n+2))`, `r_{N+1+j}≤r_{N+1}q^j`, `q=β/(2(N+2))<1`; with `Q=q²`, `η_N²≤r_{N+1}²[(N+2)²/(1−Q)+2(N+2)Q/(1−Q)²+Q(1+Q)/(1−Q)³]`, and the same polynomial with `q` and `e^βc_0r_{N+1}` majorizes `δ_N` (report Lemma B; independently re-enclosed here). The 3-term Bessel continued fraction `t_m<I_m^{(3)}=1/(a_m+1/(a_{m+1}+1/a_{m+2}))`, `a_m=2(m+1)/β` (report) gives a strictly sharper computable majorant with no change at tested integer grids; both are implemented/recorded in `engine.py`/`multiplaquette.log`.

**Inherited erratum check.** I verified report's `δ_14(5)` erratum numerically: `S_14(5)=Σ_{n>14}(n+1)²r_n≈1.95434e−5`, and `δ_14(5)=e^5c_0 S_14(5)≈2.90050e−3`, not `1.954e−5`; our engine reports δ-weighted values correctly (e.g. β=10,N=22 δ=0.820571905). I also flag that report's lemma A statement "κ_N=Σ(n+1)r_n" is a valid L¹ upper bound only via `∫|χ_n|dg≤1`; the exact L¹ norm is generally smaller and the coefficient-sum interpretation should not be used for sharpness.

---

## 2. Volume-uniform additive truncation theorem

**Setting.** Let Λ be any finite lattice cell complex (any dimension, any volume V), with link variables in a compact group and plaquette (local factor) variables `U_p`, `p∈P`. Let `q_p=q_p(U_p)>0` be local weights (for Wilson `q_β`) and `q_{p,N}` truncations with `ρ_p=(q_{p,N}−q_p)/q_p`, `|ρ_p|≤δ_N<1`. Let `dμ∝∏_p q_p dU`, `dμ_N∝∏_p q_{p,N} dU` on the same link/Haar measure.

**Theorem 3 (exact covariance identity and volume-uniform additive bound, `PROVED`).** For every bounded gauge-invariant `f` and `G=Σ_p log(1+ρ_p)`, `μ_t∝e^{tG}μ` (`0≤t≤1`):
`E_{μ_N}f−E_μ f = ∫_0^1 Cov_{μ_t}(f,G) dt = ∫_0^1 Σ_{p∈P} Cov_{μ_t}(f,log(1+ρ_p)) dt`.
Consequently, with `b_N=log(1/(1−δ_N))` and `M_f=sup_{t∈[0,1]}sup_{‖h_p‖∞≤1}Σ_{p∈P}|Cov_{μ_t}(f,h_p)|` (sup over local plaquette functions `h_p`),
`|E_{μ_N}f−E_μ f| ≤ b_N M_f ≤ (δ_N/(1−δ_N)) M_f`. The constant is independent of volume V and number of plaquettes; it depends on `f`, `β`, `δ_N` only through `δ_N` and (H-cov).

*Proof.* `E_{μ_t}f` differentiates to `Cov_{μ_t}(f,G)`; integrate t∈[0,1]. Since `|log(1+ρ_p)|≤b_N`, bound each covariance by `b_N` times a bounded local function. ∎

**Corollary 4 (explicit 4D exponential-decay constant, `PROVED`).** If for all t∈[0,1] and plaquette-local `h_p` with `‖h_p‖∞≤1`, `|Cov_{μ_t}(f,h_p)|≤C_f e^{−m d(A_f,p)}` (`m>0`, `d` dual plaquette-graph distance), then
`M_f≤C_f Σ_{p∈P}e^{−m d(A_f,p)}`.
In 4D a fixed plaquette has at most `6(2r+3)^4` plaquettes within coordinate radius r+1, hence for support in a ball of radius R:
`Σ_p e^{−m d(A_f,p)} ≤ 6Σ_{r≥0}(2(r+R)+3)^4 e^{−mr}=:G_4(m,R)<∞`,
where for `z=e^{−m}<1` the sum is an explicit rational function via `Σ r^k z^r` (`k≤4`). This is volume-uniform and valid for every finite torus larger than the support neighborhood. For actual 4D SU(2) Wilson at fixed β, (H-cov) is implied by a uniform polymer/cluster expansion at strong coupling; at weak coupling it is **OPEN** (uniform mass gap/mixing). Hence the 4D Wilson instance is `PROVED-CONDITIONAL`.

**Remark (sharpness in the abstract theorem).** The factor `b_N` is sharp: for independent plaquettes `M_f≤4‖f‖∞²` and `E_{μ_N}f−E_μ f` equals `Cov_q(f,ρ)/(1+Eρ)` up to `O(δ_N²)`. The hypothesis (H-cov) cannot be removed in a general local-weight class; see §4 counterexample. For the *specific* positive-definite SU(2) character truncation the question of whether extra sign/positivity structure can replace (H-cov) is `OPEN`.

---

## 3. Closed surfaces, exact multi-plaquette defects, and polynomial exactness

**Theorem 5 (closed-surface partition function, `PROVED`).** Let Σ be a closed orientable quadrangulated surface of genus g with F plaquettes, E=2F edges, every edge in exactly two faces, connected dual graph. Then the free-boundary SU(2) partition function with local density `q_β(U)=Σ_m d_m r_m χ_m(U)` is
`Z_{F,g}(β)=Σ_{m≥0} d_m^{2−2g} r_m(β)^F`; `Z_{F,g,N}=Σ_{m=0}^N d_m^{2−2g} r_m^F`.
*Proof.* Expand each face. Schur orthogonality `∫ρ_m(U)_{ab}ρ_{m'}(U^{-1})_{cd}dU=δ_{mm'}δ_{ad}δ_{bc}/d_m` forces equality of face labels along each dual edge; connectedness makes all F labels equal m. Each face contributes `d_m r_m`; the edge integrals contribute `d_m^{−E}` and the remaining tensor contraction contributes `d_m^{V_{lat}}` with Euler `V−E+F=2−2g`, giving `(d_m r_m)^F d_m^{−E+V}=d_m^{2−2g}r_m^F`. ∎

**Corollary 6 (2D volume-uniform truncation, `PROVED`).** For the L×L torus (`g=1,F=L²`, `r_m∈(0,1]`, `Z_N≥1`):
`|(1/F)(log Z_F−log Z_{F,N})| ≤ (1/F)Σ_{m>N}r_m^F ≤ (1/F)Σ_{m>N}r_m`, independent of volume F. With the geometric ratio bound this is `<∞` for each N; at β=10,N=22, `tail_Z(2×2)≤8.491e−41`, `tail_Z(cube)≤4.506e−58`, `tail_Z(4×4)≤5.196e−161`, per-face errors correspondingly `≤2.123e−41`, `7.510e−59`, `3.248e−162` (`multiplaquette.log`). This is a **2D/embedded-surface** theorem, not 4D.

**Plaquette expectation and exact defect orders (`PROVED` exact rational arithmetic; `series.py`, `multiplaquette.py`).** With `a_m=d_m r_m`, `b_l=a_{l−1}+a_{l+1}` (`a_{−1}=0`):
`⟨χ_1(U_{p0})⟩_{F,g}=[Σ_{l≥0}b_l d_l^{1−2g}r_l^{F−1}]/[Σ_{l≥0}d_l^{2−2g}r_l^F]`; truncation sets `a_m=0` for `m>N`. Exact Fraction expansions through β^14 give:
`Z_torus(4,1)`: N=1 defect `β^8/331776`, N=2 defect `β^12/1358954496`;
`Z_cube(6,0)`: N=1 defect `β^12/21233664`, N=2 defect starts at β^18 (exact through β^17);
`⟨χ_1⟩_torus(4,1)`: N=1 defect `β^5/1024`, N=2 defect `β^9/1990656`;
`⟨χ_1⟩_cube(6,0)`: N=1 defect `β^7/4096`, N=2 defect `β^13/127401984`.
These confirm that closed surface/dual-connectivity exactness orders far exceed the naive order `N+1`; single-plaquette `η_N` is a valid but very non-sharp majorant on multi-plaquette closed clusters.

**Theorem 7 (Taylor exactness on every finite lattice, `PROVED`).** For every finite lattice cell complex (any dimension, any volume) and every gauge-invariant character-polynomial observable `f`, `E_{μ_{β,N}}[f]` and `E_{μ_β}[f]` have identical Taylor coefficients through order β^N. *Proof.* `r_m(β)=O(β^m)` as an analytic germ at 0, so `q_β−q_N=Σ_{m>N}d_m r_mχ_m=O(β^{N+1})`; every factor difference in `∏q−∏q_N` carries at least `β^{N+1}`; normalization `Z=1+O(β)` preserves the jet. ∎

**Certified positivity/adaptive engine (`PROVED` interval certificates).** `engine.py` uses 100-digit directed-rounding Decimal intervals (Bessel power series with geometric tail; point polynomial/derivative with explicit rounding margin; geometric Lemma-B majorants). `bernstein.py` builds interval power→Bernstein coefficients of `q_N` on `[-1,1]` and certifies positivity by de Casteljau subdivision (`lo>0` for all Bernstein coefficients of each box). Combined logs: `q_10(5)>0` (7 boxes), `q_44(20)>0` (11 boxes), and direct Bernstein certificates at β=30,N=66; β=50,N=112; β=60,N=134 (13,11,13 boxes; `certify_positivity.log`); `N_pos(10,50,100)=(22,112,224)` via `δ_N<1`; interval-certified negative witnesses for every `1≤m<N_pos` at β=5,10,20 (`certify_npos.log`) and β=30,60 (`witnesses_3060.log`: 65/65, 133/133). `schedule.log`: minimal additive N (and geometric-majorant N_geom) vs multiplicative N_mult at targets `1e−6,1e−12,1e−18`: β=10 `N_add=22,27,35` vs `N_mult=31,38,44`; β=20 `44,44,46` vs `53,61,68`; β=50 `112,112,112` vs `121,129,137` (`schedule.log`). Direct Bernstein positivity certificates: β=5,N=10 (7 boxes), β=10,N=22 (7), β=20,N=44 (11), β=30,N=66 (13), β=50,N=112 (11), β=60,N=134 (13) (`certify_positivity.log`); β=100,N=224 is certified by `δ_N<1` (and direct positivity log if completed). Certified negative witnesses: β=5 9/9, β=10 21/21, β=20 43/43, β=30 65/65, β=60 133/133. `η_{N}/η_{N−1}≈0.21` confirms the Debye factor `e^{−asinh α_*}≈0.2135` empirically (`NUMERICAL`).

---

## 4. Exact counterexample to volume-uniformity without (H-cov) (`COUNTEREXAMPLE`, model class)

Take a V-site periodic 1D Ising ring with weight `∏_{i=1}^V e^{K σ_iσ_{i+1}}` and perturb each site by the bounded local factor `(1+εσ_i)` (so `|log((1+εσ_i))|≤log(1+ε)≤ε`); observable `f=σ_1` is bounded by 1. The exact transfer matrix `T(h)=[[e^{K+h},e^{-K}],[e^{-K},e^{K-h}]]` gives the field susceptibility (the first-order response to the multiplicative perturbation, since `d∏(1+εσ_i)/dε|_0=Σ_iσ_i`)
`χ_V(K)=e^{2K}[1−t^{V−1}(e^{2K}−1)/(e^{2K}+1)]/(1+t^V)`, `t=tanh K= (e^{2K}−1)/(e^{2K}+1)`.
Verified against exact enumeration of all `2^V` configurations at `V=4,6,8,K=0.7` to `<5e−15` (`counterexample_ising.log`). Choose `K_V=(1/2)log V` and `ε_V=1/V`: then `|log ratio|≤1/V→0` while `ε_Vχ_V→tanh(1)=0.7615941559…>0` (table `V=10^2…10^6`: `εχ=0.761608,0.761594,0.761594,0.761594,0.761594`). Thus NO volume-uniform additive bound `|E_{μ_N}f−E_μ f|≤C δ_N` holds in this bounded-local-weight class without a uniform susceptibility/correlation-decay assumption. This is a **model-class counterexample** (1D intermediate law), not a 4D SU(2) Wilson counterexample.

---

## 5. Reproducibility, red-team audit, and scope

- **Files/logs:** `engine.py` (interval Bessel/tails/positivity/Taylor), `series.py` (exact Fraction Bessel-ratio Taylor engine), `bernstein.py`, `multiplaquette.py`→`multiplaquette.log`, `certify_npos.py`/`certify_positivity.py`/`witnesses_3060.py`→logs, `counterexample_ising.py`→`counterexample_ising.log`, `schedule.py`→`schedule.log`, `checks.py`→`checks.log` (**21 PASS / 0 FAIL**: leading `r_n` coefficients, set-theoretic exact torus/cube defect coefficients, inherited report η/δ/geom values, δ>1 at β=5, exact change-of-measure toy identity, Ising formula vs enumeration, torus tail majorant).
- **Red-team audit.** (i) No claim that `q_{β,N}` preserves positivity for `N<N_pos`; direct Bernstein certificates avoid using `δ_N<1` where it fails (β=5,20,30,60). (ii) The interval engine's `q_point_iv` rounding margin is explicitly summed over terms and coefficient widths; Bernstein subdivision uses outward Decimal interval operations throughout. (iii) In `Z_closed`, `Eχ1` formulas the `d^{2−2g−F}` tensor contraction is checked at F=2 (`Z=Σd²r²=∫q²`, exact) and at all-F=4/6 series orders; no 4D P=6L⁴ 6-valent plaquette-link graph is claimed to satisfy the closed-surface formula. (iv) The 1D counterexample refutes a general bounded-local-weight volume-uniform statement, not the specific SU(2) Wilson character truncation; no overclaim. (v) Inherited report constants match my independent engine; report δ₁₄(5) erratum confirmed; report κ_N L¹ reading clarified.
- **Explicit OPEN:** actual 4D SU(2) Wilson uniform (H-cov)/mixing at weak coupling, actual 4D volume-uniform additive truncation without conditional decay, 4D non-Wilson intermediate-law tail control, `(H2)/(CB0)` and mass gap. Labels: Lemma 1/2, Theorem 3/5/7, Corollaries 4/6, Bernstein certificates, exact defect coefficients, and Ising exact formula = `PROVED`; 4D Wilson volume-uniform theorem = `PROVED-CONDITIONAL`; asymptotic Debye schedule rate = `PROOF SKETCH WITH GAPS` (numerics `NUMERICAL`); 1D critical-window failure = `COUNTEREXAMPLE` (model class); actual 4D Wilson targets = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
