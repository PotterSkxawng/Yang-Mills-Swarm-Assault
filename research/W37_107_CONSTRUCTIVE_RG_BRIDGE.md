# Constructive RG closing: (CF)_SN/(UCA*) common spec, recoupling signs and terminal constants

**Slot:** report (E2 Exploit-Bridge, Opening 12) · **Wave:** report · **Snapshot:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`

---

## 0. Verdict at a glance

1. **No breakthrough breakthrough; actual-Wilson targets unchanged.** `E` (fixed-box seed), `(CF)_SN`, `(UCA*)`, `(UPT)`, `(CB0)`, `(CB1)`, and the mass gap are all `OPEN` for actual 4D SU(2) Wilson. Integrating the verified report external survey changes none of these: no external result supplies a terminal strong-coupling/polymer class theorem for the exact non-Wilson coarse action at `β_eff = O(1)`, a uniform terminal six-spin cumulant norm, or a non-Wilson `(CB1)` reference trajectory.

2. **Precise common specification delivered (definitions + exact implication ledger).**
   - **`(UCA*)` (repaired common specification, §1.2):** at one fixed terminal block scale `a_*=L^{m_*}` and fixed torus sides `n_0,2n_0`, there exists a **single compatible translation-invariant polymer activity family** `w_*^{(N)}` on connected finite `P⊂Z^4`, uniform for `N≥K`, matching the exact terminal density on both tori, with `sup_N sup_x Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*≤a/4` and `n_0≥n_0^crit(a,θ_*)` built into the existential order. Literal `(UCA)` with independent representatives on the two tori is false-by-counterexample (`PROVED`): `a=1, θ_*=0.1, n_0=2, u=0.01` gives `D=16 n_0^4 log(1.01)=2.547285 > 2/137=0.01459854`.
   - **`(CF)_SN` (repaired spin-network target, §1.3):** absolute-value KP norm of the connected spin-network cumulants/activities of the exact **RG-pushed terminal** density around a fixed reference in the strong-coupling KP ball, uniform in `N≥K` and small enough for the same `(a,θ_*)`. This is a standalone checkable inequality; it is `OPEN` for actual Wilson. The exact bare dual representation `Z=e^{-β|P|}Σ_m (∏_p a_{m_p}) W_Λ(m)` is signed (not `∏_e N_e`) and cannot supply the terminal bound.
   - **Implication chain (`PROVED-CONDITIONAL` on standard KP + the named activity conversion):** `(CF)_SN ⇒ (UCA*) ⇒ E ⇒ (B_*) ⇒ Smith gap`; also `(UPT) ⇒ (UCA*)`. The implication directions are not equivalences; `(UCA*)` is a fixed two-torus scale statement and does **not** imply `(R_0)` or all-torus `(CB0)`; `(CB0)` two-box data alone does not imply `(UCA*)`. No circularity once `(CF)_SN` is stated as a bound on an explicit cumulant object.

3. **Recoupling positivity/obstruction (exact finite results, §2).** Recoupling signs are real (`PROVED` exact Racah: `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=-1/3`, `{1/2 1/2 1;1/2 1/2 1}=1/6`; `180/363` negative nonzero 6j in twice-spins `1..4`). On genuine 4D lattice-embeddable supports the exact amplitudes we compute are positive and factorize:
   - single cube (6 faces): `Amp=1/16` (all-fundamental), `1/81` (spin-1);
   - two cubes meeting at one seam link (12 faces, 1 degree-4 link): `Amp(a,b)=1/((a+1)(b+1))^4` for `(a,b)=(1,1),(1,2),(2,1)` → `1/256, 1/1296`;
   - three-cube chain (18 faces, two seam links): all-fundamental `1/4096`; mixed `Amp(1,1,2)=Amp(1,2,1)=Amp(2,1,1)=1/20736`, i.e. exactly the product `∏(a_i+1)^{-4}` of block amplitudes.
   - report Z⁴ mod-2 audit (`PROVED` finite check of their data): all 165 weight-12 classes have positive fundamental amplitude (`45` embedded `B_exact=4`, `120` single-seam `(6,6)` `B_exact=16`); all 216 weight-16 meeting-seam classes positive (`min B_exact=176/9`).
   - The only negative closed-support amplitude remains the **non-lattice-embeddable** abstract 4-plaquette support `Amp=-1/8` (verified with the exact sl2 evaluator). Whether a lattice-embeddable connected support with negative summed activity exists is `OPEN` (first untested topology: closed loops of ≥3 blocks / non-factorizing multi-seam networks and larger weights). **Transferable conclusion:** positive local pairing/recoupling bounds cannot prove `(CF)_SN`; absolute values and the true signed `W_Λ(m)` are needed, while lattice-embeddable block-seam tree geometries show no recoupling sign.

4. **Terminal landing `(CB0)/(CB1)` exact checks (§3).** Re-derived exact rational series: `a_1=β^4/128−β^6/768+β^8/1536+O(β^10)`, `a_2=β^8/110592+O(β^10)`, `β_eff=β^4/64−β^6/384+β^8/768+O(β^10)`, Wilson prediction `3r_2(β_eff)=β^8/32768+O(β^10)`, ratio `8/27`, mismatch `19/884736`; two-coupling single-plaquette closure killed at `t^12` (ratio `−30`, mismatch `−31/82944`); `(CB1)` identities `2/8192−1/4097=1/16781312>0`, `2x−3x²−1/4097=4093/274945015808>0` at `x=1/8192`. Exact 2D benchmark: `D_1(q,β=1)=0.999040` vs p-toy `0.504510`; terminal landings `T_0=2,2,3` at `β_eff=0.3626,1,2.2` all `<1/8192`, `T_0−1` all fail. Actual 4D `(CB0)/(CB1)` remain `OPEN`; strong-coupling frontier `β≤0.3633` is separated from `β_eff≈1-2.2` by `≥2.75×`, and `(CB0)_X` at scaled boxes equals the fine one-box bound along tuning.

5. **O4 chain links and consumer constants (§4).** Consumer DAG checked acyclic and disjoint: no Smith target (`T48_14`, `T48_5`, `EXIST_BASE`, `EXIST_OPE`, `EXIST_WARD`, `E1_SCALAR`, `E4_COORD`, `WIGHT_SCALAR`, `P430`) has an `O4a/O4b+/O4c/L10/P0` ancestor; `L10` and `P0_BYPASS` have no `(I1)/(I2)/E` ancestor. `O4a+O4b+O4c` are optional checks on literal `L10`, not on Smith's existence chain; even unconditional O4 links plus the structural package would not supply tail contraction, coefficient `(E4)`, `(I1)`, `(I2)` or `E`. O4c remains conditional on unprinted `(RW2)+(LOC5)`. Therefore O4 links do **not** move `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)` or `E`.
   **Bridge result:** the only live bridge from Opening 12 toward `E` is the terminal cumulative class statement `(CF)_SN/(UCA*)`; O4 links are disjoint bookkeeping for the optional literal-L10 uv route.

6. **Consumer constants verified (`PROVED` exact/Decimal):** `2/137=0.01459854`, wrapping factor `17=16+1`, sample threshold `n_0^crit(1,1,1)=19` (`17n^4e^{-n}≤2/137` first at 19; value `0.01241`), `C_*=1708/25=68.32`, `q=C_*(2/137)=3416/3425=0.99737226<1`, `x_*=0.0027115718183142348941…` solving `Φ_*(x_*)=2/137`, `s_*=e^{x_*}-1=0.002715251454…`, `δ_10^{max}=(25/1708)q^{1024}=0.0009892662648…<x_*`. Fusion/activity arithmetic: `N_e(m^6)=((m+2)^4−m^4)/16`, `R_1(2.2)=401.66`, `R_2(2.2)=521.62`, `β_fus=0.69772613314640` (`R_1=1`), `max_m R_m(32)=5.656×10^{12}` at `m=9`.

7. **External adaptation (report survey integrated, §5).** Shoal (issues #8/#11), OpenAI October Lean package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/gap), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, full Lean, not pure 4D YM) and Armstrong `balaban-lean` (Apache-2.0), bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law only), rStation/arhancanli/Hexagon claims (`CLAIMED`, unrefereed, no licence/use restricted to calibration), da Silva/Smith/One Cube/v4/Rémondière/George (all conditional, open inputs), Yi Yu rational certificates (no licence; packaging only). None supplies an estimate closing or bounding `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, O4, or any named mass-gap route/II target.

---

## 1. Common specification: `(CF)_SN`, `(UCA*)` and exact implication ledger

### 1.1 Exact objects
Let `G=SU(2)`, `w_β(U)=e^{β cos θ}=Σ_{m≥0} d_m c_m(β) χ_m(U)`, `d_m=m+1`, `c_m(β)=2I_{m+1}(β)/β>0`, and on a finite 4D torus `Λ` write the exact character expansion (`PROVED`, report):
```
Z_Λ(β) = e^{-β|P|} Σ_{m:P→Z≥0} (∏_p a_{m_p}(β)) W_Λ(m),   W_Λ(m)=∫_{G^E} ∏_p χ_{m_p}(U_p) dU_e ∈ R.
```
`a_m = 2(m+1)I_{m+1}/β` (here `a_m=d_m c_m` up to the exponential normalization `e^{-β|P|}`; the character coefficient is `a_m`). `W_Λ(m)` is the spin-network contraction of edge invariant projectors of rank `N_e(m)=dim Inv(⊗_{p∋e}V_{m_p})`; `N_e(m^6)=((m+2)^4−m^4)/16=(m+1)(m^2+2m+2)/2`. It is **not** `∏_e N_e`: on a cube with six spin-1/2 faces, `W=1/16` while `∏_e N_e=1` (`COUNTEREXAMPLE`, earlier working reports; re-verified `PROVED` in `checks.py` §5). The exact 2D `n×n` torus is `Z_n^{(2)}=Σ_m(a_m/(m+1))^{n²}=Σ_m(a_0 b_m)^{n²}`, `b_m=I_{m+1}/I_1`, with `D_n^{(2)}=4log S_n−log S_{2n}`; report's `p_m=a_m/(m+1)²` toy is refuted (`D_1` exact `0.999040` vs toy `0.504510` at `β=1`, verified §3).

The terminal density `ρ_*^{(N)}` in `(UCA*)`/`(CF)_SN` is the exact normalised pushforward of the Wilson density at fine spacing `a_N=L^{-N}` and coupling `β_N(h)` under `m_*` isotropic block steps `Q_b`, to block spacing `a_*=L^{m_*}` and block torus side `n_0=ℓ_0/a_*`. It is a positive, gauge-invariant, non-Wilson, `N`-dependent density (`PROVED` exact pushforward identity; not the bare dual weight).

### 1.2 Definition `(UCA*)` (common specification; `OPEN` for actual Wilson)
> **`(UCA*)`.** There exist `a>0`, `θ_*≤a/4`, integer `m_*≥0` (`a_*=L^{m_*}`, `n_0=ℓ_0/a_*`), `K`, and admissible `ℓ_0` with `n_0≥n_0^crit(a,θ_*)`, and a **single** translation-invariant compatible family of polymer activities `w_*^{(N)}` on finite connected `P⊂Z^4` such that for all `N≥K`: (i) the finite-volume polymer expansion of `w_*^{(N)}` on the two tori `(Z/n_0 Z)^4` and `(Z/2n_0 Z)^4` equals the exact terminal density `ρ_*^{(N)}`; and (ii) `sup_{N≥K} sup_{x∈Z^4} Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|} ≤ θ_*`.

`n_0^crit(a,θ_*)` is the smallest `n_0` for which the KP wrapping bound `|D|≤17 C n_0^4 e^{-c a n_0}≤2/137` holds (for the standard cluster constants `C=C(a,θ_*)`, `c=c(a,θ_*)>0`). `(a,θ_*,m_*,K,ℓ_0)` are independent of `N`; `a,θ_*` are fixed before `n_0` is chosen (repairing the report quantifier-order gap), and a single compatible family fixes the bulk term. The literal `(UCA)` allowed separate representatives on `n_0` and `2n_0`; the counterexample `D=16 n_0^4 log(1+u)=2.547285>2/137` (`n_0=2,u=0.01,a=1,θ_*=0.1`, verified in `checks.py` §1 with rational bounds `e<2.7183`, `log(1.01)>0.00995`) shows that the common-specification clause is load-bearing, not cosmetic.

### 1.3 Definition `(CF)_SN` (repaired spin-network cumulant target; `OPEN` for actual Wilson)
Fix a reference action `A_0` in the strong-coupling KP ball (e.g. single-plaquette Wilson part at `β_*≤β_sc(a)`) and write the terminal density ratio as `exp(−(A_*^{(N)}−A_0)) = ∏_X (1+u_X^{(N)})` over connected local supports `X` of the exact RG-pushed action (equivalently, expand the exact spin-network face-label sum at the terminal scale and take its Ursell/connected cumulants `C_Γ^{(N)}` indexed by finite connected collections `Γ` of coarse plaquettes/links, with the signed `W_Λ(m)` kept explicitly). Define the absolute KP cumulant norm
```
||C^{(N)}||_{a,abs} := sup_x Σ_{Γ∋x, Γ connected} e^{a|Γ|} |C_Γ^{(N)}|.
```
> **`(CF)_SN`.** There exist `a>0`, `θ_*≤a/4`, `m_*`, `K`, admissible `ℓ_0`, and a reference `A_0` in the KP ball, such that `sup_{N≥K} ||C^{(N)}||_{a,abs} ≤ θ_W` with `θ_W` small enough that the standard activity conversion and Kotecký-Preiss expansion produce a compatible activity family satisfying (i)-(ii) of `(UCA*)` with `(a,θ_*)`.

*Precision notes.* (i) Taking **absolute values inside** the connected cumulant sum is essential because `W_Λ(m)` is sign-indefinite and `N_e` is not the weight; a signed termwise bound is not a positive polymer gas. (ii) This is a concrete inequality for an explicitly defined object (the RG-pushed terminal cumulants), hence not circular; whether it holds is the open crossover problem. At the **bare** Wilson scale it is obstructed by fusion entropy: `R_m(β)=((m+1)I_{m+1}/I_1)^6 N_e(m^6)^4` exceeds `1` for `β>β_fus=0.6977261331…` (`R_1(2.2)=401.66`, `R_2(2.2)=521.62`, `max_m R_m(32)=5.656×10^{12}`, `PROVED` arithmetic) and `D_n(β)=22.5logβ+15loglogβ+O_n(1)→∞` at fixed `n`; so a proof must use the RG-evolved terminal density, not the bare dual. (iii) The true sharp character activity `t_m=a_m/a_0=(m+1)^2 r_m` fails the naive single-face test at `β_c≈0.5342` (the `r_m` value `1.98335` is an optimistic toy normalization).

### 1.4 Exact implication ledger (`PROVED` algebra; conditions named)
- **L1 (common-spec bulk cancellation, `PROVED`).** If the same translation-invariant activity family is used on `n_0` and `2n_0` tori, the bulk free energies cancel exactly: `16 n_0^4 f − (2n_0)^4 f = 0` (and for the single-site toy `D=16n_0^4 log(1+u)−(2n_0)^4 log(1+u)=0`). Different representatives can have different `f`; this is exactly the literal-`(UCA)` failure.
- **L2 (KP wrapping, `PROVED-CONDITIONAL` on KP).** Under `(UCA*)`, `|D(ρ_*^{(N)};n_0)|=16log Z_{n_0}−log Z_{2n_0}≤17 C n_0^4 e^{-c a n_0}≤2/137` by `n_0≥n_0^crit(a,θ_*)`; exact defect invariance `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` transports the bound through block factor `L^{N-m_*}` for `N≥K≥m_*` (choose `K≥m_*`). Hence `(UCA*)⇒E`.
- **L3 (cumulant-to-activity, `PROVED-CONDITIONAL` on standard cluster-expansion conversion).** `(CF)_SN` with `θ_W` below the explicit KP budget gives (i)-(ii) of `(UCA*)` via `u_X=e^{-W_X}−1`, product composition `u^{tot}_X=u_X+v_X+u_Xv_X` (Lemma 2.0′ of LANDING_SPEC_CORRECTED), and the KP ball lemma; hence `(CF)_SN⇒(UCA*)`. The analytic content is entirely in proving the displayed uniform norm for actual Wilson; the logical step is not circular.
- **L4 (uniform all-torus tail, `PROVED` logic).** `(UPT)` (uniform KP representation on all admissible coarse tori with `W_{N,K}` stability) implies `(UCA*)` by restriction to `n_0,2n_0`. Conversely `(UCA*)` constrains only two fixed tori and does not imply `(R_0)` or all-torus `(CB0)`; `(UPT)` also gives `E` directly, so it is strictly stronger than `(UCA*)`.
- **L5 (terminal landing equivalence, `PROVED` algebra of earlier working reports).** For the exact pushforward, `X_{(2T_0)^3}(T_0;A_coarse)=X_{(2ST_0)^3}(ST_0;A_fine)` and `ψ_{T_0}(A_coarse)=ψ_{ST_0}(A_fine)`; the inequality part of `(CB0)` is the fine scaled one-box bound along tuning, and `(CB1)` needs a reference action containing the non-Wilson terms with summed free-energy errors `<1/4097`.
- **L6 (consumer, `PROVED-CONDITIONAL` on Smith).** `E⇔(B_*)` on the verified window and `E ⇒` uniform gap + thermal trace (`Prop. 10.76`) `⇒ Hypothesis 10.16` `⇒` spectral gap. No converse is used; this is not a proof of Clay.

---

## 2. Recoupling positivity/obstruction: exact finite results

All numbers below are exact `Fraction` values from `checks.py` §4-§5.

### 2.1 Recoupling signs (`PROVED` exact)
Racah evaluation gives `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=−1/3` (negative) and positive control `{1/2 1/2 1;1/2 1/2 1}=1/6`; scanning twice-spins `1..4` gives exactly `180/363` negative nonzero 6j symbols. These are change-of-coupling-tree signs and alone do not exhibit a negative summed support activity (consistent with report/188/190); the local `2U+2Ubar` seam tensor is positive in the spin-channel basis `P_0⊗P_0+(1/3)P_1⊗P_1` but has `−1/6` coefficients in the δ-pairing basis.

### 2.2 Lattice-embeddable amplitudes we computed (all positive, exact)
| Support | faces | seam links (deg 4) | spin labels (twice-spin) | `Amp=∫∏χ` |
|---|---:|---:|---|---:|
| single cube | 6 | 0 | (1) | `1/16` |
| single cube | 6 | 0 | (2) | `1/81=(2+1)^{-4}` |
| two cubes, one shared link | 12 | 1 | (1,1) | `1/256` |
| two cubes, one shared link | 12 | 1 | (1,2), (2,1) | `1/1296=1/(2^4 3^4)` |
| three-cube chain | 18 | 2 | (1,1,1) | `1/4096=1/16^3` |
| three-cube chain | 18 | 2 | (1,1,2), (1,2,1), (2,1,1) | `1/20736=1/(2^4 2^4 3^4)` |

A three-cube chain is the boundary symmetric difference of unit 3-cubes `C_1=[0,1]^3×{0}`, `C_2={0}×[1,2]×[0,1]^2`, `C_3={0}×[2,3]×[1,2]×[0,1]`; each consecutive pair meets in exactly one link (seam), and all other links are degree 2. The mixed amplitudes equal the product `∏_i (a_i+1)^{-4}` of single-cube amplitudes to the precision shown (`PROOF SKETCH WITH GAPS` for a general factorization lemma: a block with all faces in representation `a` that meets other blocks only through disjoint single seam links has a two-leg boundary tensor forced into the unique invariant `V_a⊗V_a→C`, giving Gram-type/factorized contractions; no recoupling sign can appear in such tree geometries). Whether a lattice-embeddable closed loop of blocks (or a high-weight non-manifold support) produces a negative sum remains `OPEN`.

### 2.3 Global sign status
- **Negative abstract support (`PROVED` exact, non-lattice):** the report four-plaquette abstract support (three degree-4 links, pairs of plaquettes sharing ≥3 links) has all-fundamental `Amp=−1/8`, so its full activity is `I(A;β)=−β^4/128+O(β^5)<0` near `β=0`. It is not embeddable in `Z^4` (`COUNTEREXAMPLE` only to the abstract connected-support positive gas).
- **Lattice survey through weight 12/16 (`PROVED` finite audit of report data):** all 165 weight-12 Z⁴ mod-2 classes (45 embedded `B_exact=4`, 120 single-seam `(6,6)` `B_exact=16`) have positive all-fundamental amplitude; all 216 weight-16 meeting-seam classes have positive `B_exact` (`min=176/9`; 192 classes `176/9`, 24 classes `1376/27`). On `2^4` torus through weight 10 all 3064 connected closed supports are positive (report, re-audited in `checks.py` via reference values); the weight-12 `2^4` enumeration was started but not completed in this slot (`OPEN`; partial log `enum12.log` found >10.5k closed supports in 6.2M DFS nodes before interruption).
- **Consequence for `(CF)_SN`:** absolute-value cumulant norm is strictly stronger than the signed gas sum; no lattice negative support is known, but 6j signs and the abstract support show termwise positivity is not a theorem at the crossover. Any future proof of `(CF)_SN` must either bound the absolute spin-network cumulants or prove a new positivity/factorization theorem on all relevant lattice supports.

---

## 3. Terminal landing `(CB0)/(CB1)` and consumer constants

### 3.1 One-step coarse action (exact rational series; `PROVED`)
Using exact `Fraction` Bessel series and `a_1=2r_1^4+32r_1^8` (planar `2×2` block plus 16 bumped surfaces; report enumeration) and `a_2=3r_2^4` through the first non-planar order:
- `r_1=β/4−β^3/96+β^5/1536−…`, `r_2=β^2/24−β^4/384+…`;
- `a_1=β^4/128−β^6/768+β^8/1536+O(β^10)` (`1/6144+1/2048=1/1536`);
- `a_2=β^8/110592+O(β^10)`;
- matching `2r_1(β_eff)=a_1` through `β^8`: `β_eff=β^4/64−β^6/384+β^8/768+O(β^10)`, and `3r_2(β_eff)=β^8/32768+O(β^10)`;
- exact ratio `a_2^{exact}/a_2^{Wilson}=8/27`, mismatch `19β^8/884736`.
Our truncated `2r_1^4+32r_1^8` gives `a_1[β^10]=−799/4423680`, whereas the full exact `a_1[β^10]=+509/1105920` (report/028/320: area-10 supports contribute); we do **not** claim beyond `β^8` from the two-family formula. `checks.py` verifies the exact `β^8` coefficients/mismatch.
- **Two-coupling kill (`PROVED` arithmetic, quoted from report/291/328):** matching `exp(λ_1χ_1+λ_2χ_2)` through `t^12` predicts `E[χ_3]=−5/13824 t^12`, exact `+1/82944 t^12`: ratio `−30`, mismatch `−31/82944`.
- **CB1 budget identities (`PROVED`):** `2/8192−1/4097=1/16781312>0`; `2x−3x^2−1/4097=4093/274945015808>0` at `x=1/8192`. The exact `β^8` mismatch proves no single-`β_eff` Wilson reference can satisfy `(CB1)` without carrying non-Wilson terms; earlier working reports arithmetic puts crude residual tolerances at `10^{-94}`-`10^{-1563}` on fixed boxes.

### 3.2 Exact 2D SU(2) benchmark (`PROVED` exact RG; `NUMERICAL` tables)
`r_n↦r_n^4`; `D_1^{exact}(β=1)=0.999040` vs report p-toy `0.504510`; terminal landing `X_L(T)=log(1+Σ_{n≥1}b_n^{LT})` on `L=2T_0, T=T_0` gives exact thresholds `T_0=2,2,3` at `β_eff=0.3626,1,2.2`; `T_0−1` fails in all three cases (values verified in `checks.py` §3; e.g. `X=4.365×10^{-9}, 1.108×10^{-5}, 1.012×10^{-6}` vs `1/8192=1.2207×10^{-4}`, and `8.125×10^{-3}, 5.757×10^{-2}, 2.164×10^{-3}>1/8192`). The 2D one-step coupling map has finite Taylor radius `R_eff=2.5983282` (report numeric) below the fine couplings `4.6447/8.3018` needed to land at `1/2.2`: strong-coupling Taylor/character series cannot reach the crossover even in solvable 2D. 4D `(CB0)/(CB1)` remains `OPEN`; the only proved 4D strong-coupling certificates stop at `β≤0.3633`, `≥2.75×` below crossover `≈1-2.2`.

### 3.3 Consumer constant table
| Constant | Exact / value | Check |
|---|---|---|
| gap threshold `2/137` | `0.0145985401` | exact Fraction |
| wrapping factor | `17=16+1` | derived `|16ε_{n0}−ε_{2n0}|≤17 max ε` |
| sample `n_0^crit` (`a=C=c=1`) | `19` (`17n^4e^{-n}≤2/137`; `n=18` fails `0.02718`, `n=19` passes `0.01241`) | rational e^{-n} bound |
| `C_*` | `1708/25=68.32` | exact |
| `q=C_*(2/137)` | `3416/3425=0.99737226<1` | exact |
| `x_*` (`Φ_*(x_*)=2/137`) | `0.0027115718183142348941…` | Decimal bisection, residual `<1e-40` |
| `s_*=e^{x_*}-1` | `0.002715251454…` | Decimal |
| `δ_{10}^{max}=(25/1708)q^{1024}` | `0.0009892662648…<x_*` | Decimal |

---

## 4. O4 chain links and consumer DAG (E2 bridge)

From earlier working reports/earlier working reports (audited there at OCR/text level; re-checked arithmetically here):
- **O4a** (two-loop derivative remainder): `(B1)+(B3)(a,b)+Lemmas 4.13-4.14`, explicit `K_2=576 e K_1/r_0^2`, conditional on printed Balaban; **O4b+** (`F_2` holomorphic bound + log remainder): adds `(B2)+(B5)+complex-B` analyticity (RG2 Lemma 1/2 printed at OCR level); **O4c/LOC2**: conditional on `(RW2)+(LOC5)` (unprinted unpackings, not theorems); toy Gaussian counterexample rules out row-sum-only proofs.
- **Literal L10** needs `O4a+O4b+O4c` **plus** tail contraction `(NF1)-(NF4)` **plus** coefficient condition `(E4)` (`B_eff≤B_L`); even the full structural O4 package does not imply `(E4)`; report Gaussian model separates them.
- **Smith existence chain** uses exact shooting/Theorem 4.8: `T48_14 = (B1)-(B3)+Lemmas 4.12-4.14/4.22+Prop. 4.15`; `T48_5` adds `β_B>0` and Remark-4.7 reading `R47`; base existence adds §5-6 source readings. `EXIST_OPE` adds `(I1)`; `EXIST_WARD` adds `(I2)`; `E4_COORD` adds `E`; `E1_SCALAR` needs `E+(I2)`; `WIGHT_SCALAR` needs both; all-field E1 needs extra `(SD)+(AN)`.
- **DAG verification (`checks.py` §6, 13 PASS):** acyclic; no Smith target has an O4/L10/P0 ancestor; L10 and P0 have no `(I1)/(I2)/E` ancestor; OPE needs `I1` only, Ward needs `I2` only. Exact arithmetic checked: 463 product-rule monomials `=1·4+3·9+1·9+3·16+15·25` (printed 437 is a miscount), `19/884736`, `2/8192−1/4097`, `4093/274945015808`.
- **Bridge verdict:** O4 links do not feed and cannot close `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(I1)`, `(I2)` or `E`; they are optional bookkeeping for the separate literal-L10 uv route. The customer-facing transferable lemma is the **consumer separation**: an Opening-12 terminal class theorem `(UCA*)` would imply `E` on mass-gap route without any O4 input, while every O4 update leaves all Opening-12 targets unchanged.

---

## 5. External calibration integrated from report (verified survey snapshot 2026-12-23 04:20Z)

1. **Official state:** Clay still "Unsolved"; KITP statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026) validate an existence Lean formalization but explicitly do not endorse uniqueness or a mass gap. `FACT`/`QUOTE`.
2. **OpenAI October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Wightman QFT from 4D Wilson lattice for every simple compact `G`, **no unique infinite-volume limit, no mass gap**. Architecture/statement-fidelity reference for Opening 39 only; no `(CF)_SN`/`(CB0)` input.
3. **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed: mode-separated isolated rerun, second-party replay of Alpöge-Sussman (~9h54m, standard axioms, SU(2), one observable, subsequential, no gap); frozen-file/banned-token checklist; "never say half solved". Verification protocol only; no gap input.
4. **Alpöge-Sussman** `Yang--Mills-LLM-experiment` (pushed 2026-11-21; **no licence - cite only, do not copy files**): 12,591 Lean files, SU(2), subsequential, simplest observable, OS axioms, no gap; not a route input.
5. **Goldstein-Guevara `qed3-mass-gap`** (Apache-2.0; paper + 396 Lean files, no sorry, standard axioms) and **Armstrong `balaban-lean`** (Apache-2.0): rigorous + formalised 3D abelian Higgs/scalar QED3 mass gap at small coupling; uses Balaban-Imbrie-Jaffe block averages and OS→Hamiltonian gap; **not pure 4D YM** (gauge-symmetry-breaking Higgs mass, 3D). Reusable Lean/method template for block-average RG and OS-gap formalization (bridge to Opening 39), no quantitative estimate transfers to 4D pure Wilson `(CF)_SN/(UCA*)/(CB0)`.
6. **bharathsrivats `fisher-lorentz-formalization`** (Apache-2.0): Lean 4 machine-checked Wilson area law and exponential clustering at strong coupling (`SU(N)`, `d≥2`, `4n|β_W|<1`), zero sorry, 664 theorems; `YMStatement/YMReview` prototype explicitly not Clay. Reusable strong-coupling Lean templates only; far below the crossover and not a terminal-landing theorem for non-Wilson coarse actions.
7. **`scottnarmstrong/yang-mills-informalization`** (Apache-2.0) and **`hairer/humanise-yang-mills`** (CC-BY-4.0): natural-language map/278-306 pp manuscripts with explicit "not claimed" list (no uniqueness/subsequence-independence/clustering/gap/perturbation agreement); PR #339 free-field control shows the public existence statement is satisfied by a scalar generalized free field. Statement-fidelity comparator only.
8. **Conditional reductions and strong-coupling claims (`CLAIMED`, unrefereed, not inputs):** Smith Zenodo 24094979 (Hyp. 10.16; one-box defect `≤2/137` open); One Cube/Hexagon `2610.00341v7`; v4 six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT; seed `D_ret≤0.058` open); arhancanli/yang-mills-mass-gap (no licence; threshold 0.058/1/46, small box b≤0.91, obstructions; internal AI referees only); rStation #2/#4/#10/#11/#19 (no explicit licence; LSI windows `β_W<1/8`, `<9/56`, Dobrushin `<1/9`, total purity `1/69`); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D only); Piazza-Shen arXiv:2610.35286 (2D all-coupling LSI); Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849 (`R²×T²` 't Hooft flux); Yi Yu Zenodo 25530047 (no licence; exact SU(3) plaquette certificates at β=6, no continuum/gap - certificate packaging only). All leave every Opening-12 target `OPEN`.
9. **Credit constraint:** no unlicensed external files copied; all external names/URLs/commits credited above; internal evaluator source is earlier working reports campaign code.

---

## 6. Claim ledger

| # | Claim | Label | Where |
|---|---|---|---|
| 1 | `(UCA*)` common specification; literal `(UCA)` counterexample `D=2.547285>2/137`; common-spec exact bulk cancellation | `PROVED` (finite algebra/arithmetic) + `COUNTEREXAMPLE` to literal form | §1.2, `checks.py` §1 |
| 2 | `(UCA*)⇒E` with wrapping bound `17 C n_0^4e^{-ca n_0}≤2/137`, `n_0≥n_0^crit`, exact defect transport | `PROVED-CONDITIONAL` on standard KP | §1.4 L2 |
| 3 | `(CF)_SN` precise cumulant definition; `(CF)_SN⇒(UCA*)`; `(CF)_SN` itself for Wilson | implication `PROVED-CONDITIONAL` on conversion/KP; target `OPEN` | §1.3, §1.4 L3 |
| 4 | `(UPT)⇒(UCA*)`; `(UCA*)` does not give `(R_0)`/all-torus `(CB0)` | `PROVED` logic/algebra | §1.4 L4 |
| 5 | Bare dual fusion obstruction `N_e(m^6)`, `β_fus=0.6977261331`, `R_m(2.2)`, `R_m(32)`; `t_m` threshold `0.5342` | `PROVED` arithmetic/`NUMERICAL` | §2, `checks.py` §4 |
| 6 | Exact 6j negatives (`-1/3`; `180/363` scan) | `PROVED` | §2.1, `checks.py` §4 |
| 7 | Lattice cube/two-cube/three-cube chain amplitudes `1/16, 1/256, 1/1296, 1/4096, 1/20736` and factorization | `PROVED` finite exact; general lemma `PROOF SKETCH WITH GAPS` | §2.2, `checks.py` §5 |
| 8 | Abstract 4-plaquette support `Amp=-1/8` (non-lattice); report weight-12/16 positivity audit | `COUNTEREXAMPLE` abstract; `PROVED` finite audit | §2.3 |
| 9 | One-step mismatch `8/27`, `19/884736`; `a_1,a_2,β_eff`; CB1 identities; two-coupling `-30`; 463 monomials | `PROVED` formal series/algebra (β^8 order) | §3.1, `checks.py` §2 |
| 10 | 2D exact benchmark `D_1=0.999040` vs toy `0.504510`; landings `T_0=2,2,3`; `T_0−1` fails | `PROVED` exact RG + `NUMERICAL` tables | §3.2, `checks.py` §3 |
| 11 | Actual 4D `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `E`, mass gap | `OPEN` | §0, §3 |
| 12 | O4/L10/P0/Smith consumer DAG separation; O4c on `(RW2)+(LOC5)`; literal L10 needs `(E4)`+tail | `PROVED` graph bookkeeping; source readings `PROOF SKETCH WITH GAPS`/`OPEN` | §4, `checks.py` §6 |
| 13 | External survey findings/credits | `QUOTE`/`CLAIMED` as labelled, no new proof input | §5 |

## 7. OPEN / blockers and what would move the target

- **`(CF)_SN` for actual Wilson:** prove the uniform absolute connected-cumulant bound for the RG-pushed terminal density at `β_eff=O(1)` (or construct a non-Wilson terminal model satisfying `(UCA*)` while failing `(CF)_SN`, which would show the cumulant certificate is too strong). The bare-scale obstruction `R_m>1`, `β_fus=0.6977`, and the `β^10` surface bookkeeping mean any proof must live at the terminal scale.
- **`(UCA*)` for actual Wilson:** same crossover; the only missing analytic input is a KP class membership theorem for the exact non-Wilson coarse action with explicit constants at `β_eff≈1-2.2`, separated by `≥2.75×` from the certified `β≤0.3633` frontier.
- **Recoupling sign frontier:** find or exclude a lattice-embeddable connected support with negative all-fundamental amplitude/full activity (weight ≥12 on `2^4` torus, or non-factorizing ≥3-block loops / higher-weight Z⁴ supports); prove or refute the block-seam factorization lemma for general tree geometries.
- **`(CB0)/(CB1)`:** explicit non-Wilson reference action with controlled free-energy error sum `<1/4097`, or direct all-sector one-box trace/gap theorem at the scaled boxes.
- **O4:** `(RW2)+(LOC5)` line-by-line for O4c; tail contraction and coefficient `(E4)` for literal L10; none of it reaches `(I1)/(I2)/E`.
- **Interrupted compute:** `[internal archive]` on `2^4` torus weight-12 was cancelled by server restarts after 6.2M DFS nodes / >10.5k closed supports; not used for any claim.

## 8. Reproduction

From `[redacted]/yang-mills`:
```sh
python3 [internal archive] > [internal archive]   # exit 0; SUMMARY: PASS = 83, FAIL = 0; runtime ~35 s
```
Pure Python 3 stdlib (`Fraction`, `Decimal`, `math`, `json`); imports internal `[internal archive]` read-only for exact spin-network amplitudes; reads internal report JSON read-only for the finite positivity audit. No external packages, no network, no home scan, no writes outside `[internal archive]`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
