# report - Campaign C08 X1 Adversarial Red-Team: sharp (B°)/(M°) spectral trade-off, fundamental cube-seam factorization, recoupling-sign and terminal-landing audit

**Slot:** report (C08 Adversarial/Red-Team 1, X1) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` → `checks.log` (**34 PASS / 0 FAIL**, pure stdlib, reads no files); `spin_checks.py` → `spin_checks.log` (**12 PASS / 0 FAIL**, exact Fraction evaluator read-only from report); `eval_triangle_mixed.py` → `spin_mixed.log` (exact cycle amplitudes); `random_xor_search.py` → `random_xor_search.log` (25 exact supports, 0 negative).
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM`/`REPAIR` as audit flags. Actual 4D SU(2) Wilson targets of C08 (`(CF)_SN`, `(UCA*)`, `(CB0)`, `(CB1)`, `E`, mass gap) remain `OPEN`; no toy/abstract/finite result below is an actual-Wilson theorem.

---

## 0. Verdict at a glance

1. **No actual-Wilson C08 closure; red-team finds no fatal flaw in the repaired report common specification, but sharpens one claimed exact threshold and closes a positivity class.** Actual `(CF)_SN`, `(UCA*)`, `(RS)`, `(CB0)`, `(CB1)`, `(UPT)`, `E` remain `OPEN` (report/106/109/110 specifications survive this audit).
2. **New exact theorem - sharp `(B°)/(M°)` spectral trade-off (`PROVED`, §1).** For trace-class `T≥0` with simple top eigenvalue, `p_i=(λ_i/λ_1)^T`, `s=Σp_i`, `q=Σp_i²`, `X=log(1+s)`, `ψ=2log(1+s)−log(1+q)`, and `f(X):=2X−log(1+(e^X−1)²)`,
   ```
   f(X) ≤ ψ ≤ 2X,      f strictly increasing on [0,log2),
   ```
   with lower endpoint attained by rank-2 and upper endpoint approached by equal-excited rank `N→∞`. Put `b=1/8192`, `m=1/4097`; let `X_*` be the unique root `f(X_*)=m`. Then exactly
   ```
   1/8194 < X_* < 1/8192,   X_* = 0.0001220479662138270110…
   ```
   and:
   - `ψ≤m ⇒ X≤X_*<b`, hence **`(M°)` strictly implies `(B°)`** (with `X`-margin `b−X_*=2.2346×10^{-8}`);
   - `X≤1/8194=m/2 ⇒ ψ≤m` is the sharp all-`T` sufficient threshold;
   - `(B°) ⇏ (M°)`: even at `X=b`, **every** `T` has `ψ≥f(b)>m`; explicit rank-2 `T=diag(1,e^b−1)` has `X=b` and `ψ=f(b)=2.441257220×10^{-4}>m`, gap `4.46871×10^{-8}` (`COUNTEREXAMPLE`, spectral class).
   This sharpens/repairs report §0 item 6 and report §3.3 wording "exact calibrated implications `X≤1/8194 ⇒ ψ≤1/4097` and `ψ≤1/4097 ⇒ X≤1/4097`": the sufficient constant `1/8194` is exact, the necessary bound is `X≤X_*≈0.00012204797<1/8192` (not `1/4097`), and the two thresholds are not "independent" but one-way ordered.
3. **New proof - fundamental cube-seam constancy and tree-of-cubes positivity theorem (`PROVED`, §2).** Let `F(U)` be the partition function of a unit 3-cube with six fundamental SU(2) plaquette characters and one boundary link holonomy fixed to `U` (other 11 links integrated). Gauge invariance makes `F` central; at the fixed link `1/2⊗1/2=0⊕1` restricts the character expansion to `F=c_0+c_1χ_1`; `c_0=1/16` (exact cube integral) and the exact two-cube single-seam amplitude `1/256=∫F(U)^2dU=c_0²+c_1²` forces `c_1=0`. Hence `F(U)≡1/16`; consequently any finite **tree** of fundamental unit cubes glued pairwise along single links with no shared face plaquettes has amplitude exactly `16^{-m}>0`. This gives a genuine positive sign/factorization theorem on a lattice-embeddable class.
4. **New exact cycle/mixed-spin data (`PROVED` finite exact, §2.3).** A non-tree 3-cube cycle (18 faces, 3 seam links of face-degree 4, lattice-embeddable) has amplitude `1/4096=16^{-3}`. With per-cube twice-spin labels `(1,1,2),(1,2,2),(2,2,2)` the same cycle gives `1/20736, 1/104976, 1/531441`, all exactly `∏_i(a_i+1)^{-4}`; all positive. A finite random XOR-cube search (25 supports, weights 6-18) found 0 negative amplitudes. General cycle factorization and a lattice-embeddable negative full activity remain `OPEN`; no counterexample found.
5. **Recoupling-sign obstruction survives (`PROVED`/`QUOTE`, §3).** Exact report 6j scans stay sign-indefinite; product-`N_e` is false (`W=1/16` vs `1` on `L=2` wrapped plane); the abstract 4-plaquette `Amp=-1/8` is non-lattice-embeddable. Therefore no positivity-only/termwise-product proof of `(CF)_SN` or `(UCA*)` exists; our positive cube class does not supply a positive polymer representation for general supports. `(CF)_SN` must bound absolute values of signed spin-network cumulants.
6. **`(CF)_SN`/`(UCA*)` specification audit (§3).** Confirm the report/109 repairs: reference-free `(CF)_SN` is vacuous by absorption (`W=0` if `V_0=-logρ`); use the composite `(REF)_KP+(CF)_SN` with explicit `θ_0+θ_W≤θ_*≤a/4`; literal separate-torus `(UCA)` fails (`D=2.547285>2/137`); bare single-plaquette reference fails at `β_eff=2.2` (`20eu=40.235`, face sum `1.610927`, `e^{2.2}-1=8.025>1/(4e)`); wrapping constant is `32C` unless `e^{-ca n_0}≤1/16`, in which case `17C` holds (`17=16+16/16`). No new erratum beyond threshold wording; actual Wilson `(CF)_SN`/`(RS)` remain `OPEN`.
7. **Terminal-landing `(CB0)/(CB1)` audit (§4).** Confirm `(CB0)` does not imply `(R_0)` (two-box abstract counterexample), `(UPT)` is strictly stronger, and actual 4D `(CB0)/(CB1)` remain `OPEN` because class membership / non-Wilson reference with summed error `<1/4097` is missing. Exact slack arithmetic: `2b−m=1/16781312`; if the same `ε_*` is both terminal `X`-slack and `ψ`-residual budget, `ε_*≥2b−m=1/16781312=5.959×10^{-8}` is necessary/sufficient for the `ψ≤2X` route; equivalently separate `X≤b−δ` plus residual `ε` needs `δ+ε/2≥1/33562624=2.979×10^{-8}`. Our theorem shows `(B°)` alone cannot replace `(M°)` without positive slack (rank-2 counterexample).
8. **Consumer bridge (§5).** C08's `(CF)_SN+(RS)⇒(UCA*)⇒E` and `(CB0)/(CB1)⇒E` remain the live conditional Wall-I chains; C07 strong-coupling/local positivity and C16/C17 existence-side inputs (`(O4c)`, `(SI+)`, `L10`) do not imply `(CF)_SN`/`(CB0)`, and the `(B°)/(M°)` threshold correction affects every consumer copying `1/8194`/`1/4097` transfer constants.

---

## 1. Sharp `(B°)/(M°)` spectral theorem (`PROVED`, exact arithmetic certified)

### 1.1 Statement and proof

Let `T` be trace-class with top eigenvalue `λ_1>0` simple, `T>0→∞` integer, and put `p_i=(λ_i/λ_1)^T` for `i≥2`, `s:=Σ_{i≥2}p_i<1` (if `s≥1` then `X=log(1+s)≥log2>m` already), `q:=Σ_{i≥2}p_i²`. Then `X=log Tr(T/λ_1)^T=log(1+s)` and `ψ=2log Tr T^T−log Tr T^{2T}=2log(1+s)−log(1+q)=2X−log(1+q)`.

Since `0≤q≤s²` (`(Σp_i)²=Σp_i²+2Σ_{i<j}p_ip_j`), for fixed `s`:
```
2X − log(1+s²) ≤ ψ ≤ 2X.
```
Put `s=e^X−1`; `f(X):=2X−log(1+(e^X−1)²)`. Then `f(X)≤ψ≤2X`.
- Upper endpoint `2X`: approached by `N` equal excited eigenvalues `p_i=s/N` (`q=s²/N→0`), not attained for finite-rank `T` with `s>0`.
- Lower endpoint `f(X)`: attained by rank-2 `T` with one excited eigenvalue `p=s` (`q=s²`).
- Monotonicity: `f'(X)=2−2s(1+s)/(1+s²)=2(1−s)/(1+s²)>0` for `0<s<1`. Also `f(X)<2X` for `X>0`.

Set `b=1/8192`, `m=1/4097`. Define `X_*` by `f(X_*)=m`. Since `f(0)=0<m`, `f(m/2)<2(m/2)=m`, and `f(b)>m` (proof below), uniqueness/monotonicity gives `m/2=1/8194<X_*<b`.

**Exact proof that `f(b)>m`.** For `0<x<1`, `e^x≤1/(1−x)` (series termwise `x^k/k!≤x^k`), so `e^b−1<b/(1−b)=1/8191`. Hence `(e^b−1)²<1/8191²<1/16781312`. Since `log(1+u)<u` for `u>0`,
```
f(b) = 2b − log(1+(e^b−1)²) > 2b − (e^b−1)² > 2b − 1/16781312 = m + 1/16781312 − 1/16781312 = m,
```
because `2b−m=1/4096−1/4097=1/(4096·4097)=1/16781312`. (Exact Fraction checks A1-A7 in `checks.py`.)

**Consequences.**
- `ψ≤m ⇒ f(X)≤m ⇒ X≤X_*<b`; so `(M°)` implies `(B°)` strictly. Exact 70-digit bisection: `X_*=0.0001220479662138270110…`, `1/X_*=8193.499908454…`, `f(b)=0.0002441257220198…`, `f(b)−m=4.4687116210×10^{-8}`.
- `X≤m/2=1/8194 ⇒ ψ≤2X≤m`; sharp all-`T` sufficient bound (approached by equal-excited `N→∞`, `ψ↑2X`).
- At `X=b`, every `T` has `ψ≥f(b)>m`; explicit rank-2 counterexample `T=diag(1,e^b−1)` has `X=b`, `ψ=f(b)>m`. Thus `(B°) ⇏ (M°)`; no spectral argument can upgrade `X≤1/8192` to `ψ≤1/4097` without slack.
- Conversely, `ψ≤m` at `X=X_*` is attained by rank-2 `T=diag(1,e^{X_*}−1)` with `ψ=f(X_*)=m`, so the necessary `X`-threshold `X_*` is exact.

**Erratum/refinement to report.** report §0 item 6 and report §3.3 state "exactly calibrated thresholds are `X≤1/8194 ⇒ ψ≤1/4097` and `ψ≤1/4097 ⇒ X≤1/4097`". The first is exact; the second is true but not exact: the sharp necessary bound is `X≤X_*≈0.00012204797<1/8192` (and `X≤1/4097` is weaker by factor 2). The summary phrase "independent but factor-2 comparable" should read "one-way: `(M°)⇒(B°)` strictly; `(B°)⇏(M°)`".

---

## 2. Fundamental cube-seam constancy, tree factorization, and cycle data

### 2.1 Cube edge-holonomy constancy (`PROVED`)

Work in the exact SU(2) lattice spin-network normalization of earlier working reports/107: a plaquette `p` carries face spin `j_p` and character `χ_j(U_p)` (`j=1/2` fundamental); integrate Haar over every link `U_e∈SU(2)`, and integrate each plaquette product over its boundary links. Let `C` be a unit 3-cube boundary support in `Z^4` (six plaquettes, 12 links, all `j=1/2`), and fix one boundary link `e` to holonomy `U∈SU(2)`:
```
F(U) := ∫_{11 other links} ∏_{p∈C} χ_{1/2}(U_p)   (with U_e = U).
```
1. **Centrality.** Simultaneous conjugation `U↦VUV^{-1}` at both endpoints of `e` is absorbed by a lattice gauge transformation supported at those two vertices (all other links are Haar-integrated and plaquette holonomies are gauge invariant); thus `F(VUV^{-1})=F(U)`. Also `F` is real and `F(U^{-1})=F(U)`.
2. **Character restriction.** Expand `F(U)=Σ_{k≥0} c_k χ_{k/2}(U)`. The coefficient `c_k=∫_{SU(2)}F(U)χ_{k/2}(U)dU` inserts `χ_{k/2}(U_e)` into the full cube integral. At link `e` only two fundamental face factors occur, so the `U_e`-integral is a Haar integral of `π_{1/2}⊗π_{1/2}⊗π_{k/2}`; its invariant space is nonzero only if `π_{k/2}⊂π_{1/2}⊗π_{1/2}=π_0⊕π_1`, i.e. `k/2∈{0,1}`. Hence `F(U)=c_0+c_1χ_1(U)` (spin-0 constant and spin-1 character `χ_1`).
3. **`c_0=1/16` and `c_1=0`.** The unmodified cube integral is `c_0=∫F(U)dU=1/16` (exact `spin_checks.py`: 6 faces, all links degree 2, `Amp=1/16`; reproduces report/107). For two copies of `C` glued along exactly one link with no shared plaquette (report geometry `C1+C2`), the full amplitude is `∫ F(U)F(U^{-1})dU=∫F(U)^2dU=c_0²+c_1²` (characters orthonormal and real; if orientations use `U^{-1}`, `F(U^{-1})=F(U)`). Exact evaluation gives `1/256` (`spin_checks.py`: 12 faces, one degree-4 seam link, `Amp=1/256`). Since `c_0²=1/256`, `c_1²=0`, real `c_1` gives `c_1=0`; therefore `F(U)≡1/16` for all `U`.

### 2.2 Tree-of-cubes theorem (`PROVED`)

**Theorem.** Let `Γ` be a finite union of `m` unit cubes `C_1,…,C_m` in `Z^4`, each boundary support carrying fundamental character on all six faces, such that (i) no two cubes share a plaquette face (so the support is the disjoint/multiplicity-one union of the `6m` faces), and (ii) the graph whose edges are shared lattice links between cube pairs is a tree (every cube intersects the union of the others in at most one link and no other links/faces). Then the exact spin-network amplitude of `Γ` is
```
Amp(Γ) = 16^{-m} > 0.
```
**Proof.** Induct on `m`. `m=1` is the cube `1/16=16^{-1}`. For `m≥2`, choose a leaf cube `C` and let `e` be its unique shared link with `Γ'=Γ\C`. Integrate all links of `C` except `e`: by §2.1 this gives `F(U)=1/16` independent of the shared holonomy `U`; the remaining integral over `Γ'` is unchanged, so `Amp(Γ)=(1/16)Amp(Γ')=16^{-m}` by induction. ∎

This is a positivity/sign theorem for the all-fundamental all-spin-1/2 amplitude on a lattice-embeddable class: no recoupling sign enters for fundamental cube trees.

### 2.3 Non-tree cycle and mixed-spin exact tests (`PROVED` finite exact, `spin_checks.log`/`spin_mixed.log`)

The first non-tree lattice-embeddable cube gluing is a 3-cube cycle (18 faces; 3 seam links each of face-degree 4; 30 degree-2 links), built from cubes
`C0=((0,0,0,0);012)`, `T1=((0,0,1,0);023)`, `T2=((1,0,0,0);023)` on a `6^4` torus (no wrap; same result on `8^4`); exact evaluator results:
- `(k_0,k_1,k_2)=(1,1,1)` (all fundamental): `Amp=1/4096=16^{-3}`.
- `(1,1,2)`: `Amp=1/20736=12^{-4}`.
- `(1,2,2)`: `Amp=1/104976=18^{-4}`.
- `(2,2,2)`: `Amp=1/531441=27^{-4}`.
All equal the factorization formula `∏_i(k_i+1)^{-4}`, strictly positive; this extends report's tree/chain tests to a cycle and to mixed spin labels. **Open:** whether every lattice-embeddable "cube-link gluing" graph (including multi-seam degree-6 links and larger cycles) factorizes, and whether any lattice-embeddable connected support has negative full activity `I(A;β)` at some `β>0`. Our finite random XOR-cube search (`random_xor_search.log`, 25 accepted supports of weights 6-18, degree histograms `{2-only}` and `{2,4}`) found 0 negative amplitudes; truncation/embedding limits recorded there.

---

## 3. Recoupling positivity, `(CF)_SN`/`(UCA*)` red-team audit

1. **Sign obstruction unchanged (`QUOTE` report/106/108/109, replicated consistency).** Exact Racah `6j` symbols are sign-indefinite: `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=-1/3`; scans count `272/566` negative/nonzero on doubled spins `0..4`, `304/642` on integer `0..3`, `238/476` on integer `1..3`; `{2 2 2;2 2 2}=-3/70`. Product `∏_e N_e` is false: 4D `L=2` wrapped spin-1/2 plane has `∏N_e=1` but exact `W=1/16`. Abstract 4-plaquette support amplitude `-1/8` (non-lattice-embeddable). Local seam tensor positive in spin-channel basis `P_0⊗P_0+(1/3)P_1⊗P_1` but has pairing-basis coefficients `(+1/3,+1/3,-1/6,-1/6)`. **Consequence:** positive-activity/product-`N_e` proofs of `(CF)` fail; absolute-value norm is required. Our §2 positive class does not remove this obstruction for general supports.
2. **`(CF)_SN` absorption vacuity (survives; report `PROVED` logical).** Bounding only a connected remainder without constraining `V_0` is vacuous: `V_0=-logρ` gives `W=0`. Use composite `(REF)_KP + (CF)_SN` with explicit `θ_0+θ_W≤θ_*≤a/4` (report) or total-activity `(UCA*_RT)`; reference-free report `(CF)` must not be used.
3. **Quantifier/wrapping audit (confirmed).** `(UCA*)` needs one fixed `A_ref` independent of `N`, single compatible translation-invariant activity family on both tori, `n_0∈2M_Bℕ` integer, `K≥m_*`, `θ_*≤a/4`, `e^{-ca n_0}≤1/16` if using `17C` (else `32C`); literal separate-torus `(UCA)` fails with `a=1,θ_*=0.1,n_0=2,u=0.01`: `D=256log(1.01)=2.547285>2/137=0.01459854`. report's `θ_*≤a/2` is outside standard KP guarantee; use `≤a/4`.
4. **Bare-reference crossover failure (`NUMERICAL`/exact series).** At `β_eff=2.2`: `u=Z_p−1=0.740086`, `20eu=40.235`, `Σ_{m≥1}a_m/a_0=1.610927`, `e^{2.2}−1=8.025>sup_{a>0}(a/4)e^{-a}=1/(4e)=0.091970`; `(RS)/(REF)_KP` cannot hold for a bare single-plaquette reference there. Reference must be RG-evolved (open) or `(RS)` added explicitly. Pressure ceiling `(a/4)e^{-a}≤1/(4e)` checked in `checks.py` B6.
5. **No circularity repair claimed.** `(CF)_SN+(RS)⇒(UCA*)⇒E` stays `PROVED-CONDITIONAL` on standard KP; actual Wilson `(CF)_SN`, `(RS)`, `(UCA*)` remain `OPEN`.

---

## 4. Terminal landing `(CB0)/(CB1)` and consumer-bridge audit

1. **`(CB0)` does not imply `(R_0)` (`COUNTEREXAMPLE`, abstract positive class; report rechecked conceptually).** Two-box zero-action data `(2T_0)^3×T_0,(2T_0)^4` with `X=0≤1/8192`, while disjoint-side profile `D_{K+1}(3^K)−D_K(3^K)=1` violates `(R_0)` for every finite `C_0` once `3^K>C_0`; `(UPT)` is the correct all-torus bridge and strictly stronger than `(CB0)`/`(UCA*)`. `E` holds at `ℓ_0=1` in that profile, so `(CB0)` data plus `E` does not control `(R_0)`.
2. **`(CB1)` exact slack arithmetic (`PROVED`).** `2b−m=1/16781312>0`. If terminal `X^{(K)}≤b−ε_*` and the `ψ` comparison budget is `≤ε_*`, then `ψ^{0}≤2(b−ε_*)+ε_*=2b−ε_*`; requiring `≤m=1/4097` forces `ε_*≥2b−m=1/16781312=5.9588×10^{-8}`. If the terminal `X`-slack `δ` and comparison budget `ε` are separate, the condition is `2δ+ε≥2b−m=1/16781312`, equivalently `δ+ε/2≥1/33562624=2.9794×10^{-8}`. Our §1 rank-2 example shows no slack-free `(B°)→(M°)` replacement is possible.
3. **Actual 4D `(CB0)/(CB1)` remain `OPEN`.** `(CB0)_X` at scaled boxes is exactly fine `(B°)`; only exact-RG class membership of the non-Wilson coarse action at `β_eff=O(1)` is new content (bare Wilson fails at order `β^8`: ratio `8/27`, mismatch `19β^8/884736`; strong-coupling frontier `β≤0.3626/0.36333` separated from `β_eff≈1-2.2` by `≥2.757×`). `(CB1)` still needs an explicit reference trajectory with summed free-energy error budget `≤1/16781312` (or `ψ≤1/4097` directly at terminal) and terminal `ψ≤1/4097`.
4. **Consumer bridge.** Live chains: `(CF)_SN+(RS)⇒(UCA*)⇒E`, `(CB0)⇒(B_tun)⇒E`, `(CB1)⇒E`, `(UPT)⇒(R_0)⇒E`; all `OPEN` actual Wilson. C16/C17 O4/L10/(SI+) links do not imply `(CF)_SN`/`(CB0)`; where O4 pinning is invoked it additionally needs uniform `c_2≤B_L` and `(P)`. C07 local positivity thresholds do not solve `(CF)_SN`; sign-indefinite 6j and abstract `-1/8` block positivity-only proofs globally.

---

## 5. Status ledger and files

| Item | Label | Location |
|---|---|---|
| Sharp `(B°)/(M°)` feasible region `f(X)≤ψ≤2X`; `X_*∈(1/8194,1/8192)`; `(M°)⇒(B°)` strict; `(B°)⇏(M°)` | `PROVED` + `COUNTEREXAMPLE` (spectral class) | §1, `checks.py` A1-A14 |
| Rank-2 `T=diag(1,e^b−1)`: `X=1/8192`, `ψ=f(b)>1/4097` | `COUNTEREXAMPLE` (spectral class) | §1 |
| Fundamental cube `F(U)≡1/16`; tree-of-cubes amplitude `16^{-m}>0` | `PROVED` (exact finite inputs) | §2.1-2.2, `spin_checks.py` |
| 3-cube cycle all-fund/mixed spin amplitudes `1/4096,1/20736,1/104976,1/531441`; random XOR 0 negatives | `PROVED` finite exact / `NUMERICAL` search | §2.3, logs |
| General cycle/multi-seam cube factorization; lattice negative full activity | `OPEN` | §2.3 |
| 6j sign-indefinite, `∏N_e` false, abstract `-1/8`; no positivity-only `(CF)_SN` | `PROVED`/`QUOTE` | §3.1 |
| `(CF)_SN` absorption vacuity; composite `(REF)_KP+(CF)_SN`; `θ≤a/4`; wrapping `32C`/`17C` conditional; bare ref fails at `β=2.2` | `PROVED` arithmetic / `NUMERICAL` | §3, `checks.py` B4-B6 |
| `(CB0)⇏(R_0)`; CB1 slack `1/16781312`/`1/33562624`; actual `(CB0)/(CB1)` | `COUNTEREXAMPLE` abstract / `PROVED` arithmetic / `OPEN` actual | §4 |
| Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(RS)`, `(CB0)`, `(CB1)`, `(UPT)`, `E`, mass gap | `OPEN` | throughout |

**Reproduce:** from `the working archive`: `python3 checks.py` (`34 PASS/0 FAIL`), `python3 spin_checks.py` (`12 PASS/0 FAIL`, imports report evaluator read-only), `python3 eval_triangle_mixed.py` (`spin_mixed.log`), `python3 random_xor_search.py` (`random_xor_search.log`). Files: `REPORT.md`, `checks.py`, `checks.log`, `spin_checks.py`, `spin_checks.log`, `eval_cubes.py`, `eval_triangle.py`, `eval_triangle_mixed.py`, `spin_mixed.log`, `search_cycles.py`, `search_4cycle.py`, `search_pairs2.py`, `random_xor_search.py`, `random_xor_search.log`, `triangle.json`.

**Credits.** Internal: report/106/107/108/109/110 (common spec, exact spin-network evaluator provenance, 6j scans, threshold/wrapping audits), report/186/188/189 (evaluator and abstract `-1/8`), earlier working reports/report (CB0/CB1 propagation definitions), report external survey (Shoal statement-fidelity, an external public claim October Lean package commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0 existence-only, Alpöge-Sussman cite-only no licence, Goldstein-Guevara Apache-2.0 3D abelian Higgs, bharathsrivats Apache-2.0 strong-coupling only; no external input closes C08). No unlicensed files copied. Public candidate filed by `submit_public.py --wave report --slot report --theme block`; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` untouched.

**Exact labels:** `PROVED` (spectral trade-off theorem, cube-seam constancy and tree factorization, exact finite cycle/mixed-spin amplitudes, arithmetic audits); `COUNTEREXAMPLE` (rank-2 spectral `(B°)⇏(M°)`; abstract two-box `(CB0)⇏(R_0)`; abstract non-lattice `-1/8`); `PROVED-CONDITIONAL` (KP implication chains only); `OPEN` (actual 4D SU(2) Wilson C08 targets; cycle/multi-seam factorization and lattice negative sign).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
