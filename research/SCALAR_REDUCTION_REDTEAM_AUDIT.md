# C18-L4 / C18-L1 Red-Team Audit: O4c, Row-Sum Constants, and Scalar-Reduction CFN Chain

## Integrator card

- **Role:** Adversarial/Red-Team 1 (X1), Campaign C18.
- **Ledger item moved:** C18-L4 (exploit O4c/L10/CFN scalar reductions toward the constructive chain) with secondary C18-L1 harvest-fidelity audit; ledger status: adversarial audit complete, 2 explicit errata + 2 quantifier/uniformity clarifications, core algebra survives.
- **Exact claims and labels:**
  1. **ERRATUM (PROVED, exact counterexample):** the finite-depth estimator printed in the C16 bridge report, `\hat B_N = A_L (Σ c(δ_j)/u_j)/(Σ 1/u_j)`, has a misplaced `A_L` factor. The correct estimator is `\hat B_N = (Σ c(δ_j)/u_j)/(Σ 1/u_j)`. As printed it tends to `A_L B_eff`, not `B_eff`, and violates both its `O(1/(U_* log N))` error claim and its explicit bound. Scope: exact algebra/model-class; no actual-Wilson claim is affected.
  2. **ERRATUM (PROVED, check-log artifact):** the C16 exponent-transfer script initializes `max_neg = 1`, so the printed line `max(E−j)=1` is a dummy initial value, not an attained maximum. The true maximum over all 5430 compositions `j≥6`, `k≤6`, parts in `{1,2,3,4}` is `−1`. The inequality `E≤j` and the `M=20` transfer survive unchanged.
  3. **QUANTIFIER CLARIFICATION (PROVED):** the scalar-reduction "iff" criterion with tolerated `θ` (`|θ_k|≤C_θ u_k^{-1}(1+log u_k)^M`) is true under the inherited uniform quantifier "for all `u_k≥U_*` at each fixed `k`" (its proof uses this step explicitly). The restated pointwise version without that quantifier is false: a constant mismatch `b_k−B_1` can always be written as `θ_k` on a single sequence, so bounded partial sums would not follow. Under the inherited quantifier the theorem survives.
  4. **UNIFORMITY CLARIFICATION (PROVED/NUMERICAL):** the averaged bound `C_avg=3C_a+2C_θ/A_L` for the moving CFN is valid for the actual Lipschitz coboundary error `|θ_k|≤L_a C_ψ/u_k` (the bound used in the construction). If only the looser `M`-power envelope is used, the averaged bound acquires a factor `(1+log U_*)^M`; at `M=32`, `h=100` the missing factor changes the bound by about `1.1×10^{32}`. The construction itself supplies the sharper bound, so the stated `C_avg` survives with this scope condition.
  5. **SURVIVAL (PROVED / exact or certified numerical):** independently reproduced the row-sum coefficient `15`, Wick counts `23/463/271`, `K_exp(1,1)=15`, fixed-rate six-leg exponent `p0=24`, three-terminal Steiner identity, constants `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `A_L(L)`, `B_L(L)`, thresholds `T1`, `T5`, `T2` least integer `h_min=1467`, exact periodic primitive and `C_v=4553/70`, `C_avg=241/28`, saturated transient sums, Gaussian model mixed derivative `θ+NR+s`, sharp Abel extremal, and the automatic state-coboundary telescoping identity.
- **Scope:** finite algebra, exact rational arithmetic, combinatorics, and explicitly labelled model classes only. Actual 4D SU(2) Wilson `(O4c)`, `(LOC2*)`, literal L10, `(E1)`, `(SI+)`, `B_eff`, mass gap and Clay remain `OPEN`; no Clay-level or candidate-result claim.
- **Constants:** `c_G=11/(3π²)=0.3715110066885718...`, `c_*=17/(3π⁴)=0.0581738994432112...`, `γ_2=51/121`, `c_G²γ_2=c_*`, `A_L(3)=0.408146557323525...`, `B_L(3)=0.063910560808055...`, `A_L(13)=0.952906917895741...`, `B_L(13)=0.149213105997897...`, `B_L/A_L=17/(11π²)`, `C_v=4553/70`, `C_avg=241/28`, `p0=24`, `15`, `23`, `463`, `271`, `h_min=1467`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `CLAIM.md`.
- **One-line public summary:** adversarial audit of the O4c/L10/CFN scalar-reduction chain finds a misplaced `A_L` in the finite-depth estimator and a dummy-logged composition maximum, clarifies two quantifier/uniformity conditions, and independently confirms the remaining algebra with 76/76 passing checks.
- **Opening exploited:** the C16 row-sum/Wick/N_b package and the C17 moving-CFN, scalar-reduction, transient, and CFN bridge packages; no new survey work.
- **Consumer:** C18 ledger/lane board, C18-L1/L4 harvest, global live-ledger G11/G12, integrator errata register, downstream mass-gap-route/tube consumers.

---

## 1. Audit map: opening -> result -> ledger change

| Ledger item | Opening audited | Result | Label | Ledger change |
|---|---|---|---|---|
| C18-L4 | Finite-depth weighted-average estimator in the C16 bridge theorem | Printed definition multiplies numerator by `A_L`; limit is `A_L B_eff`; exact counterexample violates printed bound | `ERRATUM` (`PROVED`) | Adjudicated; corrected formula deposited |
| C18-L4 | `j≥6` exponent-transfer arithmetic in the C16 bridge proof | True `max(E−j)=−1`; printed `1` comes from `max_neg=F(1)` dummy initialization | `ERRATUM` (`PROVED`) | Adjudicated; inequality and `M=20` survive |
| C18-L4 | Scalar-reduction iff criterion with tolerated `θ` | True only with explicit uniform-in-`u` quantifier; pointwise restatement false | `PROVED` (clarification) | Quantifier locked in statement |
| C18-L4 | Moving-CFN averaged bound `C_avg=3C_a+2C_θ/A_L` | Valid for sharper Lipschitz error `L_a C_ψ/u_k`; envelope-only version needs `(1+log U_*)^M` | `PROVED` (scope clarification) | Scope condition recorded |
| C18-L4 | Row-sum `15A_0^5D`, `K_exp`, Wick counts, `p0=24`, thresholds, transient, Gaussian, Abel, scalar coboundary | All reproduced from definitions | `PROVED` / `NUMERICAL` (exact intervals) | Survival confirmed |
| C18-L1 | Harvest fidelity of the C18-L4 claims | No actual-Wilson claim; no Clay-level or candidate-result overclaim found; exact constants match | `PROVED` (audit) | Survives |

No circularity was found in the audited chain: the O4c/LOC2 inputs feed the one-step coefficient bounds and the remainder exponent, while the scalar/moving-CFN theorems are abstract difference-equation results independent of the Wilson-specific coefficient value `B_eff`. The independent roots `E`, `(I1)`, `(I2)`, UV transfer and mass gap are not reached by any CFN/O4c node.

---

## 2. Erratum E1: misplaced `A_L` in the finite-depth estimator (`ERRATUM`, `PROVED`)

The C16 bridge report defines in its Theorem 2(5)

```
\hat B_N := A_L (Σ_{j<N} c(δ_j)/u_j) / (Σ_{j<N} 1/u_j)
```

and claims `\hat B_N = B_eff + O(1/(U_* log N))` with explicit bound
`|\hat B_N−B_eff| ≤ (A_L C_avg/U_*) / |A_L Σ_{j<N}1/u_j|`.
The same definition is repeated in that report's bottom line.

**Exact counterexample.** Take the normal form with `ℓ=Q=0`, `c(δ)≡B_eff` constant, `δ_0=0`, so `a(δ)≡0`, `C_a=0`, `C_ψ=0`, `C_avg=0`. Choose rational `A_L=1/2`, `B_eff=1/2`, and any positive normal-form sequence `u_j` (for the numerical check, `u_j=1+(1/2)(N−j)`). Since `c≡B_eff`, `Σ c(δ_j)/u_j = B_eff Σ 1/u_j` identically, so

- correct estimator `(Σ c/u)/(Σ 1/u) = B_eff = 1/2`;
- printed estimator `A_L(Σ c/u)/(Σ 1/u) = A_L B_eff = 1/4 ≠ 1/2`.

The error is `|B_eff||A_L−1|=1/4` independently of `N`, while the printed explicit bound has `C_avg=0` and equals `0`. For any `B_eff≠0` and `A_L≠1`, the printed estimator does not converge to `B_eff`.

**Corrected statement.** Remove the prefactor:

```
\hat B_N := (Σ_{j<N} c(δ_j)/u_j) / (Σ_{j<N} 1/u_j).
```

Then `\hat B_N−B_eff = O(1/(U_* log N))` and the explicit bound `|\hat B_N−B_eff| ≤ (C_avg/U_*)/Σ_{j<N}1/u_j` is exactly what Theorem 2(2) gives by division by `Σ 1/u_j`. Checked exactly in `checks.py` S3 (lines 44-49 of `checks.log`): the corrected estimator equals `1/2` exactly, the printed estimator equals `1/4`, and the printed inequality fails.

Impact: none on the algebra of the normal form or on the five-way equivalence as a formal identity; only the printed definition of the finite-depth estimator and its error formula must be corrected before any consumer uses it numerically.

---

## 3. Erratum E2: dummy `max_neg=1` logged as `max(E−j)=1` (`ERRATUM`, `PROVED`)

In the C16 exponent-transfer check, the script initializes `max_neg = F(1)` and then updates `max_neg = max(max_neg, E - j)`. Since every part satisfies `e_n≤n` (`e_1=1/2`, `e_2=1`, `e_3=5/2`, `e_4=3`), every `E−j` is negative, so the dummy initial value can never be replaced. The report and check output state `max(E−j)=1`.

**Exact correction.** Over all 5430 compositions of `j≥6` into `k≤6` parts from `{1,2,3,4}`, every part contributes `e_n−n∈{−1/2,−1}`, so `E−j≤−k/2`; a two-part composition `(3,3)` attains `E−j=−1`. Hence the true maximum is exactly `−1`, not `1`. Checked exhaustively in `checks.py` S1 (lines 31-33): count `5430`, true maximum `−1`, and `max(F(1), −1)=1` reproduces the printed artifact.

Impact: none on the mathematical inequality `E≤j` or on the exponent transfer `M=4a+8` (`a=6→32`, `a=3→20`). The printed maximum and its interpretation must be corrected; the correct check should initialize `max_neg` to `None` or `−∞` and print `−1`.

---

## 4. Quantifier and uniformity clarifications

### 4.1 Scalar-reduction iff criterion (`PROVED`, clarification)

The scalar-reduction report proves: under the original moving-coboundary hypotheses `(M1)-(M2)` and the existence of bounded moving primitives `A_k` with

```
A_{k+1}(F_kδ+Ψ_k(δ)) − A_k(δ) = c_k(δ) − B_1 + θ_k(δ),
|θ_k(δ)| ≤ C_θ u_k^{-1}(1+log u_k)^M,
```

the scalar sequence `b_k=c_k(0)` has bounded partial sums `sup_N|Σ_{k<N}(b_k−B_1)|<∞`, and conversely `A_k=α_k+a_k^*` with `α_k=Σ_{j<k}(b_j−B_1)` works.

The proof evaluates the coboundary at `δ=0`, writes
`α_{k+1}−α_k = b_k−B_1+θ_k(0)−[A_{k+1}(Ψ_k(0))−A_{k+1}(0)]`,
and lets `u_k→∞` at fixed `k` to kill the two error terms. This step uses the inherited quantifier from the defining moving-coboundary condition "for all `δ∈B_r`, `u_k≥U_*`, `k`": `θ_k(0)` must be bounded by `C_θ u^{-1}(1+log u)^M` for all `u≥U_*`, not merely along one sequence. Under that quantifier both error terms vanish as `u→∞`, giving `α_{k+1}−α_k=b_k−B_1` and bounded partial sums.

If the theorem line is read pointwise (only the actual sequence `u_k`), the iff is false: take any sequence with `b_k−B_1` nonzero and set `A_k≡0`, `θ_k=−(b_k−B_1)`; on finitely many values of `u_k` a finite `C_θ` can absorb the bound, yet `Σ(b_k−B_1)` need not be bounded. The stress test in `checks.py` S5 shows that a fixed mismatch `1/2` exceeds `C_θ/u` at `u=10^4` and `10^6` for `C_θ=100`, confirming that the uniform-in-`u` quantifier is load-bearing.

**Repair:** add "uniformly over all `u_k≥U_*`" to the display in the theorem, or restrict to `θ≡0` (as in the exact scalar classification theorem, where the iff is literal). With this repair the theorem and all its constants survive.

### 4.2 Averaged moving-CFN bound with general `θ` (`PROVED`/`NUMERICAL`, scope clarification)

The moving-CFN synthesis states `|Σ_{j<N}(c_j(δ_j)−B)/u_j| ≤ C_avg/U_*` with `C_avg=3C_a+2C_θ/A_L`. For the actual construction, `θ_j=a_{j+1}(Fδ_j+Ψ_j(δ_j))−a_{j+1}(Fδ_j)` is Lipschitz-small, so `|θ_j|≤L_a C_ψ/u_j=L_a C_ψ/u_j` (no log factor), and summation by parts gives `Σ|θ_j|/u_j ≤ L_a C_ψ Σ u_j^{-2} ≤ L_a C_ψ/(A_L h)`; the stated `C_avg` is valid.

If instead one only assumes the loose envelope `|θ_j|≤C_θ u_j^{-1}(1+log u_j)^M`, then the same sum behaves like `∫_h^∞(1+log v)^M v^{-2}dv = h^{-1}M!Σ_{k=0}^M(1+log h)^k/k!`, which carries an extra `(1+log h)^M` factor. At `h=100`, `M=32`, `A_L=0.9529...`, direct summation (`checks.py` S5, line 81) gives a ratio `1.101×10^{32}` over `2C_θ/(A_L h)`, while the sharper `M=0` bound satisfies it (ratio `0.497`). Thus any consumer combining the scalar criterion (tolerated `θ`) with the averaged bound must either use the sharper Lipschitz bound or include the `(1+log U_*)^M` factor. The original construction supplies the sharper bound, so its stated `C_avg` survives.

---

## 5. Survival audit: independently reproduced algebra and constants

All checks are pure-stdlib, deterministic, and read no files: `python3 checks.py` gives **76 PASS / 0 FAIL** (`checks.log`).

### 5.1 Exact constants and intervals (S0)

Using Machin's formula for `π` with rational alternating-series bounds (width `<10^{-60}`) and atanh-series bounds for `log 3`, `log 13`, `log 10`:

- `c_G=11/(3π²)` lies in the 16-digit bracket `[0.3715110066885718, 0.3715110066885719)`;
- `c_*=17/(3π⁴)` lies in `[0.0581738994432112, 0.0581738994432113)`;
- exact identities `γ_2=51/121`, `c_G²γ_2=17/(3π⁴)`, and `c_Gγ_2=17/(11π²)` hold over exact rationals;
- `A_L(3)∈[0.408146557323,0.408146557324)`, `B_L(3)∈[0.063910560808,0.063910560809)`, `A_L(13)∈[0.952906917895,0.952906917896)`, `B_L(13)∈[0.149213105997,0.149213105998)`;
- `B_L/A_L=17/(11π²)` at `L=13`.

### 5.2 Row-sum, Wick and tree-localization constants (S1)

- Perfect-matching counts per channel `qC:1`, `rCC:3`, `aaC:1`, `avCC:3`, `vvCCC:15`, total `23`.
- Base-factor squares `4+27+9+48+375=463`; Wick-weighted `4+27+½·9+48+½·375=271` exactly.
- Coefficient sum `1+3+½+3+15/2=15`; `K_exp(1,1)=15`, `K_exp(2,1)=2+6+4+24+60=96`; at `A_0=2,Γ_0=2` the channel sum is `320≤15·2^5=480`. The printed `K_exp` is a valid upper bound in the row-sum class (its mixed powers of `A_0`, `Γ_0` are valid by using covariance row sums for one factor and entry bounds for the other); it is tight at `A_0=Γ_0=1`.
- `p0=24` lower certificate: `C(16,6)=8008`, `C(16,6)^4=4,112,408,592,388,096`, versus `41^6=4,750,104,241`.
- Three-terminal Steiner identity `T({0,x,y})=(|x|_1+|y|_1+|x−y|_1)/2=|x|_1+dist_1(y,B(x))` verified on lattice samples.
- The `j≥6` exponent-transfer check: true maximum `−1` (see E2); `E≤j` holds for all 5430 compositions.

### 5.3 Thresholds (S2)

Independent bisection reproduces the printed 4-decimal brackets:

- `T1`: `(M=20,L=3) 16.372672∈[16.3726,16.3727]`, `(M=20,L=13) 16.123753∈[16.1237,16.1238]`, `(M=32,L=3) 30.032242∈[30.0322,30.0323]`, `(M=32,L=13) 29.793447∈[29.7934,29.7935]`.
- `T5`: `M=20 39.207346∈[39.2073,39.2074]`, `M=32 70.895591∈[70.8955,70.8956]`.
- `T2` at `M=2,L=13`: with `K(v)=v^{-2}(1+log v)^2`, `d=A_L/4`, `I(v)=v^{-1}(2+2y+y²)` (`y=1+log v`), monotone integral bounds give `S_lo(1466)=0.250073859>1/4` and `S_hi(1467)=0.249971548<1/4`, certifying `h_min=1467`.

### 5.4 Scalar-reduction, transient, Gaussian and Abel identities (S4)

- Automatic state coboundary: for time-dependent `F_k`, the truncated identity `a_k^{*(N)}(δ)=−(c_k(δ)−b_k)+a_{k+1}^{*(N−1)}(F_kδ)` and `a_k^*(0)=0` hold exactly on rational data.
- Periodic primitive (`λ=1/2`, `b_even=4/5`, `b_odd=3/10`, `ℓ_even=1/3`, `ℓ_odd=−1/2`, `q_even=1/5`, `q_odd=−1/7`): exact coboundary verified at both parities for `δ=1/3,−2/5,1`; `C_θ=11/14`, `C_v=4553/70`, `C_avg=241/28` exact.
- Saturated transient `c_{2,k}=B_L−2^{1−k}`: exact partial sums `4−4·2^{-N}` (`2, 7/2, 127/32, 2047/512` for `N=1,3,7,11`), all `<4`; the related model `c_{2,k}=B_L−2^{-(k+2)}` has total gap `<1/2`.
- Gaussian model: exact mixed finite difference of `F_2=t+½r²` with `r=1+(θ+NR)a+b`, `t=sab` gives `θ+NR+s` (`=3/2` at the rational test point); with `θ=B_L−3/10`, `N=1/4`, `s=1/20`, `c_2(1)=B_L` exactly.
- Sharp Abel lemma: extremal sequence `ε_0=−M`, `ε_{N−1}=2M` has partial sums in `[−M,M]` and attains `2M/v_{N−1}−M/v_0` exactly (`3/4, 5/6, 8/9` at `N=3,5,8`), confirming sharpness of the `2M` constant.

### 5.5 Source fidelity

- Smith `sec03.tex` prints `c_G=11N_ρC_A/(24π²T_ρ)`, which for SU(2) fundamental (`N_ρ=2`, `C_A=2`, `T_ρ=1/2`) is `11/(3π²)`; matches.
- Smith `(B3)(b)` (`sec03.tex` lines 168-186) prints `𝒱_U,𝒲_U` holomorphic and independent of `g` on `{|z(b)|<ε₁}`, with bounds `|𝒱_U(z)|≤½a‖z‖²`, `|𝒲_U(z)|≤a′N_b`; matches the reports' quotation.
- Balaban RG2 Lemmas 1-2 (OCR text lines 186-232) state `V'_k(Y,U,J,B)` and `V_k(Y,U,J,B)` are defined and analytic on `𝔘^c_{k+1}(...) × {B:|B|<ε₁ g_k^{-1} on Y}`; the reports correctly label the complex-`B` holomorphy `PROVED-CONDITIONAL` on printed readings.
- The two-loop constant `c_*=17/(3π⁴)` is **not** printed in Smith's `sec03.tex`; it comes from the standard continuum two-loop coefficient `β_1=17N²/(384π⁴)` and `c_*=32β_1` (SU(2)). The audited reports consistently call `B_L=c_* log L` the continuum two-loop slope and keep actual Wilson `B_eff` `OPEN`; no source misattribution was found. Consumers must not cite `B_L` as a Smith theorem.

---

## 6. Residual OPEN items

- Actual 4D SU(2) Wilson: `(O4c)/(LOC2*)` named readings, `(SI+)` or bounded moving coboundary for the actual block map, `c_{2,k}` scalar coefficient sequence and `B_eff≤B_L`/`=B_L`, transient-orbit constancy for literal physical `(E1)`, plus independent `E`, `(I1)/(I2)`, UV transfer and mass gap.
- For consumers of the C16/C17 bridge: use the corrected estimator `\hat B_N=(Σ c/u)/(Σ 1/u)`; quote true `max(E−j)=−1`; state the uniform-in-`u` quantifier in the scalar criterion; and use either the Lipschitz `M=0` bound for `θ` in `C_avg` or include `(1+log U_*)^M`.

---

## 7. Reproduction

From this slot directory: `python3 checks.py > checks.log` -> `SUMMARY PASS=76 FAIL=0 TOTAL=76` (pure Python 3 stdlib, deterministic, no file reads, no network). Public-facing claims are limited to the exact algebra, combinatorial identities, certified rational/float enclosures, and stated model classes; no actual-Wilson closure is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
