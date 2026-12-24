# Independent hostile referee audit of the L10/(E1)/(SI+)/moving-CFN seed package

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **Core moving-CFN, scalar-reduction, saturated-transient, Abel and weighted-forcing results: `PROVED` in their abstract/model classes (PASS).** Independent derivations reproduce: the unnormalized moving-CFN identity and `C_v`; the sharpened `C_v`; exact scalar affine-quadratic classification; the normalization erratum `a_k(0)=0` with minimax gap `1/4`; the sharp Abel constant `2M`; the saturated transient model (`c_{2,k}=B_L-2^{1-k}`, partial sum `4(1-2^{-N})`, minimax `1`, raw ratio `10^{24.65}`); the fixed-`theta` Gaussian saturator (`B_L-2^{-(k+2)}`, raw ratio `10^{23.7468}`); scalar reduction (only `b_k=c_k(0)` can obstruct); weighted-forcing comparison, `d`-recursion, `P=exp(B/(U_*h)+B/A^2)`, alpha=1 vs alpha<1 weighted frontier, and rate thresholds `alpha=1,beta<=32`. **One necessity claim is refuted as literally stated (`COUNTEREXAMPLE`, model class):** the "iff sup over the whole ball `B_r`" clause for a stationary coordinate (seed Proposition S) is too strong; a stationary `v=u` can be exact and fixed-`B` along every admitted orbit while `sup_{B_r}|epsilon_k|` is nonzero at unreachable states. **Proof-line errata (results survive):** factor-2 triangle slip in the two-scale `C_v` derivation (constant recovered by regrouping); uniqueness at `delta=0` omitted the `Psi_k(0)` Lipschitz term (already repaired in the sibling moving-CFN proof); one `H2` `B_eff` terminology collision; two seed check rows are hardcoded `True`. |
| Scope | Exact algebra, rational/numeric referee checks, and model-class counterexamples. Every actual 4D SU(2) Wilson target (literal L10, `(E1)`, `(SI+)`, `(SI+)_{as}^{32}`, bounded moving coboundary, `B_eff<=B_L`/`=B_L`, transient Gaussian-orbit constancy, named Smith/Balaban readings, mass gap) remains `OPEN`; no Wilson proof or Wilson counterexample is claimed. |
| Constants | `c_G=11/(3 pi^2)=0.3715110066885718...`; `c_*=17/(3 pi^4)=0.0581738994432112...`; `gamma_2=c_*/c_G^2=51/121`; `A_L(3)=0.408146557323525...`, `B_L(3)=0.063910560808055...`; `A_L(13)=0.952906917895741...`, `B_L(13)=0.149213105997897...`; sample `C_v` inherited `317/100` vs sharpened `478/675`; periodic state-dependent example `L_c=11/14`, `C_a=51/28`, `C_v=4553/70`, `C_avg=241/28`; `P(L=3)=1.468013597`, `P(L=13)=1.179302013`. |
| Files | `REPORT.md` (this report), `referee_checks.py` (pure Python 3 standard library, deterministic, no file reads, no seed imports), `referee_checks.log` (**54 PASS / 0 FAIL**). |
| One-line public summary | Hostile independent replication confirms the moving-CFN/scalar-reduction/saturated-transient core, refutes one tube-uniform "iff" necessity with an explicit orbit counterexample, and records minor proof-line and check-suite errata; all actual-Wilson targets remain open. |
| Opening exploited | Six seed reports of the L10/(E1)/(SI+)/transient/CFN package: normalization-free moving CFN + `C_v`; scalar reduction and exact classification; saturated transient and fixed-`theta` Gaussian separators; two-scale lock removal and slow-forcing frontier; weighted-forcing and coupling-rate theorems; sharpened `C_v` and consumer contract. |
| Result / ledger item moved | **C12-L1/L2/L3/L7:** seed core confirmed at model/abstract level, with corrected scope for stationary-vs-moving necessity and explicit orbitwise counterexample; **C12-L5:** errata added (Proposition S necessity, two proof-line repairs, H2 terminology, two vacuous seed check rows); actual-Wilson inputs remain `OPEN`. |

---

## 0. Verdict at a glance

| Audited claim | Referee verdict | Label | Exact witness / reason |
|---|---|---|---|
| Unnormalized moving-CFN identity and explicit `C_v` | Survives | `PROVED` abstract | Exact rational identity checked on three generic tuples; `e_k` identity re-derived from scratch. `C_v` bounds verified. |
| Sharpened `C_v = (16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` | Survives | `PROVED` abstract | Re-derived under its stated `U_*` and step-margin conditions; rational sample `478/675 < 317/100`. |
| Exact scalar affine-quadratic classification (`b_k` partial sums) | Survives | `PROVED` abstract | Coefficient comparison re-derived; periodic, bounded-primitive and block-drift cases rechecked. |
| Normalization erratum (`a_k(0)=0`) | Confirmed | `ERRATUM` + `COUNTEREXAMPLE` | Alternating model requires `a_odd(0)=-1/4`; minimax gap over `B` is exactly `1/4`. |
| Scalar reduction: state part always a bounded moving coboundary; only `b_k=c_k(0)` matters | Survives | `PROVED` abstract | Backward-orbit series re-derived for time-dependent `F_k`; exact `a_k^*` identity and Lipschitz bound checked. |
| Stationary-coordinate "iff sup over whole ball" (seed Prop. S) | **Refuted as stated** | `COUNTEREXAMPLE` model class | `F(delta)=delta/2`, `epsilon_1(delta)=max(0,|delta|-1/2)`, `epsilon_k=0` otherwise: exact fixed-`B` CFN with `v=u` on every admitted orbit, yet `sup_{B_1}|epsilon_1|=1/2` violates the tube bound for every fixed `C_0`. See S5. |
| Sharp Abel lemma and optimality `2M` | Survives | `PROVED` | Exact summation by parts; extremal sequence attains `2M/v_{N-1}-M/v_0` exactly. |
| Saturated transient model (`B_eff=B_L`, `c_{2,k}=B_L-2^{1-k}`) | Survives | `PROVED` / `COUNTEREXAMPLE` model class | Exact orbit, partial sums `4(1-2^{-N})`, minimax `1`, raw ratio `log10=24.65` at `u=10^{100},M=32`; centered orbit restores literal `(E1)`. |
| Fixed-`theta` Gaussian saturator (`c_{2,k}=B_L-2^{-(k+2)}`) | Survives | `COUNTEREXAMPLE` model class | Exact orbit and partial sums `1/2(1-2^{-N})`; raw ratio `log10=23.7468`; `(SI+)` and `B_eff=B_L` both hold. |
| Weighted-forcing Theorem 1 and coupling-rate Theorem 2 | Survives | `PROVED` abstract | Exact comparison identity and `d`-recursion checked; `P` values reproduced; alpha=2 vs alpha=1/2 vs alpha=1 frontiers checked. |
| Two-scale moving CFN with lock removal (bounded leading primitive) | Survives; proof-line erratum | `PROVED` algebra | Exact identity with `eta` cancellation verified; separate estimate `|B(1/v-1/u')|<=2|B|(K+Delta)u^{-2}` is not the direct triangle bound (factor up to 4), but the stated `C_v` is recovered exactly by regrouping `e=B(1/v-1/u)+(a+c-B)(1/u'-1/u)+theta/u'-r`. |
| Uniqueness of moving coefficient `B` | Survives; proof wording gap | `PROVED` after repair | Evaluating at `delta=0` leaves `h_{k+1}(Psi_k(0))-h_k(0)`, bounded by `Lip(h)C_psi/u_k`; the repaired Lipschitz argument proves `B=B'`. The short seed proof omitted this term. |
| `H2` moving-coboundary `B_eff` wording | Clarification | `PROVED-CONDITIONAL` after wording repair | Under general moving data the canonical coefficient is the unique bounded-partial-sum (Cesaro) mean `B` of `b_k=c_k(0)`; equality with a stationary `c_2(R_*^G)` needs a stationary baseline. |
| Actual 4D SU(2) Wilson L10/`(E1)`/`(SI+)`/`B_eff`/mass gap | Remains open | `OPEN` | No seed or referee result discharges an actual-Wilson input; all model-class counterexamples are non-Wilson. |

---

## 1. Replicated exact algebra

### 1.1 Moving-CFN identities and constants

Independent derivation (all exact over `Q` in `referee_checks.py` S1). Let
`u_{k+1}=u_k-A-c_k/u_k-r_k`, `v_k=u_k+a_k/u_k`, and
`a_{k+1}=a_k+c_k-B+theta_k`. Writing `a_k=a_k(delta_k)`, `u'=u_{k+1}`, direct substitution gives both equivalent exact forms

```
e_k := v_{k+1}-v_k+A+B/v_k
     = -r_k + theta_k/u' + (c_k+a_k-B)(u_k-u')/(u_k u') - B a_k/(u_k^2 v_k)
     = -r_k + theta_k/u' + B(1/v_k-1/u_k) + (c_k+a_k-B)(1/u'-1/u_k).
```

Both were checked as exact rational identities on three generic signed tuples, and the two-scale version including the bounded leading primitive `alpha_{k+1}-alpha_k=eta_k` (`v_k=u_k+alpha_k+a_k/u_k`) was checked on three more tuples. The `eta_k` cancellation is exact.

At the sample `(A,B,C_c,C_a,M)=(2/5,1/16,13/80,1/10,0)` with `C_r=C_theta=0`, the inherited constant gives exactly `317/100` and the sharpened constant gives exactly `478/675 < 317/100`. The alternative regrouping above gives the two-scale coefficient identity
`2|B|Delta+2K(C_a+C_c+|B|)=2|B|(K+Delta)+2K(C_a+C_c)` exactly, so the two-scale `C_v` constant survives even though the seed's separated `B(1/v-1/u')` estimate as written is not the direct triangle consequence.

### 1.2 Normalization erratum and periodic models

For `c_even(delta)=3/10+delta/4`, `c_odd(delta)=4/5+delta/4`, `F(delta)=delta/2`, `B=11/20`, the unnormalized primitive
`a_even(delta)=-delta/2`, `a_odd(delta)=-1/4-delta/2` satisfies the coboundary exactly at every parity and every tested rational `delta`, with `a_odd(0)=-1/4 != 0`. For any real `B`, `max(|3/10-B|,|4/5-B|) >= 1/4`, attained at `B=11/20`; with `a_k(0)=0` the gap `1/4` cannot be absorbed by `O(u^{-1}(1+log u)^M)` along shooting (at `u=10^{100},M=32` the scaled ratio has `log10>20`).

The independent periodic state-dependent quadratic example (`b_even=4/5`, `b_odd=3/10`, `ell_even=1/3`, `ell_odd=-1/2`, `q_even=1/5`, `q_odd=-1/7`, `lambda=1/2`, `B=11/20`) has exact primitive
`a_even=-delta/9-(92/525)delta^2`, `a_odd=1/4+4delta/9+(52/525)delta^2`; exact rational checks reproduce `L_c=11/14`, `C_a=51/28`, `Lip(a)=11/7`, `C_c=4/3`, `C_theta=11/14`, `C_v=4553/70`, `C_avg=241/28`.

### 1.3 Scalar classification and transients

The scalar affine-quadratic equations `alpha_{k+1}-alpha_k=b_k-B`, `lambda beta_{k+1}-beta_k=ell_k`, `lambda^2 gamma_{k+1}-gamma_k=q_k` re-derive the iff criterion: bounded `alpha_k` exists iff `S_N=sum_{k<N}(b_k-B)` is bounded; `beta_k,gamma_k` are always bounded geometric sums. Exact checks reproduce alternating partial sums `{0,-1/4}`, unbounded block-drift sums `4,8,16,32,64`, and divergent harmonic sums.

Saturated model `R_{k+1}=R_k/2+1`, `R_0=0`, `c_2(R)=B_L-2+R`: exact rational iteration gives `R_k=2-2^{1-k}`, `c_{2,k}=B_L-2^{1-k}`; `sum_{k<N}2^{1-k}=4(1-2^{-N})` exactly for `N=1,2,3,5,10,20`; `inf_B sup_k |c_{2,k}-B|=1`; at `k=0,u=10^{100},M=32` the raw residual ratio has `log10=24.65`. Centered `R_0=2` makes `c_{2,k}` constant.

Fixed-`theta` Gaussian model: `delta_{k+1}=delta_k/2`, `delta_0=-1`, `c_2(delta)=B_L+delta/4` gives exact `c_{2,k}=B_L-2^{-(k+2)}`, partial sums `1/2(1-2^{-N})`, and raw ratio `log10=23.7468` at `k=0,u=10^{100},M=32`. The scalar no-go `p(delta)=ell delta+Q delta^2` is positive along `F^k delta_0` for `lambda=1/2`, `ell=1/3`, `Q=1/5`, while the higher-dimensional kernel example `F=1/2 I`, `delta_0=(1,1)`, `ell=(1,-1)` gives `ell(F^k delta_0)=0` identically, confirming the stated kernel caveat.

Rate frontiers reproduced: `alpha=1,beta=32` ratio exactly `1`; `beta=33` ratio `1+log u`; `alpha=1/2` ratio `log10=-25.65` at `10^{100}` and crosses `1` between `10^{164}` and `10^{166}`; `theta_k=2^{-k}` at `k=10,u=10^{100},M=32` gives `log10=21.34`; Smith order-only ratio exceeds `10^{60}` at `10^{100}`.

### 1.4 Abel and weighted forcing

Exact summation by parts reproduces `|sum_{j<N} epsilon_j/v_j| <= 2M/v_{N-1}-M/v_0`, with equality for `epsilon_0=-M`, `epsilon_{N-1}=2M`, other terms zero, and partial sums in `[-M,M]`. The exact weighted-forcing comparison
`w_{k+1}=w_k-A-B/w_k+e_k+B S_k/(w_k v_k)` and the exact `d`-recursion
`d_{k+1}=d_k(1+B/(u_k u_k^0))+epsilon_k/u_k` are verified over `Q`. `P=exp(B/(U_*h)+B/A^2)` reproduces `1.468013597` (`L=3`) and `1.179302013` (`L=13`). Finite computations reproduce the separation: `alpha=2` weighted sum stays bounded while the unweighted sum grows; `alpha=1/2` weighted sum grows; alternating `epsilon_k=(-1)^k/10` obeys the Abel bound `2 eta/U_*`.

---

## 2. Adversarial findings

### 2.1 Counterexample to the literal tube-uniform "iff" (seed Prop. S)

**Claim audited (seed Proposition S, necessity clause).** For `c_k(delta)=c_2(delta)+epsilon_k(delta)`, a single time-independent coordinate `v=u+a(delta)/u` with `a(F delta)-a(delta)=c_2(delta)-B` gives a fixed-`B` CFN remainder `O(u^{-2}(1+log u)^M)` iff `sup_{B_r}|epsilon_k| <= C_0 u_k^{-1}(1+log u_k)^M`.

**Refutation (model class, `COUNTEREXAMPLE`).** Let `E=R`, `r=1`, `F(delta)=delta/2` (`Lip=1/2<1`), `Psi_k=0`, `c_2(delta)=B=1/2` constant (so `a=0`), and set
```
epsilon_1(delta) = max(0, |delta|-1/2),      epsilon_k(delta)=0 for k != 1.
```
This `epsilon_1` is bounded by `1/2` and Lipschitz. For every admitted `delta_0 in B_1`, `delta_1=delta_0/2 in B_{1/2}`, so `epsilon_1(delta_1)=0`; all later `delta_k in B_{1/2}` and `epsilon_k=0`. Hence `c_k(delta_k)=B` for all `k` and every admitted orbit, and `v_k=u_k` satisfies the exact fixed-`B` recursion `u_{k+1}=u_k-A-B/u_k` with `e_k=0` for all `k`. The check `referee_checks.py` verifies this over `Q` on six steps, and verifies that `b_k=c_k(0)=B` so the scalar partial-sum criterion also holds. Yet `sup_{B_1}|epsilon_1|=1/2`, while along exact shooting with `u_1 -> infinity` the bound `C_0 u_1^{-1}(1+log u_1)^M` tends to `0` for every fixed `C_0`; at `u_1=10^{100},M=32` the required data constant `C_0` exceeds `10^{24}` (log10 `>20`).

**Diagnosis and repair.** The sufficient direction is valid. The necessary direction must restrict the supremum to states reachable at step `k`, i.e. the tube image `F^k(B_r)+O(C_psi/u_k)` (the orbitwise condition), or explicitly postulate the full-ball tube bound as a stronger hypothesis. The scalar-reduction theorem already supplies the correct sharp orbitwise/canonical criterion: only `b_k=c_k(0)` can obstruct a bounded moving primitive. This is a model-class quantifier erratum, not a counterexample to actual Wilson.

### 2.2 Minor proof-line and terminology errata (results survive)

1. **Two-scale `C_v` intermediate estimate.** The separate inequality `|B(1/v_k-1/u_{k+1})| <= 2|B|(K+Delta)u_k^{-2}` does not follow from `v,u' >= u/2` and `|u'-v| <= K+Delta` (the direct factor is `4`, not `2`). However, regrouping `e_k = B(1/v_k-1/u_k)+ (a_k+c_k-B)(1/u_{k+1}-1/u_k)+theta_k/u_{k+1}-r_k` and bounding termwise with `|u-v|<=Delta`, `|u-u'|<=K`, `v,u'>=u/2` yields exactly the same constant `K_const=2|B|(K+Delta)+2K(C_a+C_c)` (verified as an exact rational identity). The stated `C_v` survives; only the proof line needs correction.
2. **Uniqueness at `delta=0`.** Subtracting two coboundaries at `delta=0` yields `d_{k+1}(Psi_k(0))-d_k(0)=(B-B')+O(u_k^{-1}(1+log u_k)^M)`, not `d_{k+1}(0)-d_k(0)`. The missing term is bounded by `Lip(d)C_psi/u_k` and is `o(N)` after summation, so uniqueness `B=B'` still follows (as already proved in the sibling moving-CFN proof); the short proof omits this term.
3. **`H2` coefficient naming.** For general moving data there need not be a stationary `c_2`. The canonical coefficient is the unique bounded-partial-sum/Cesaro mean `B` of `b_k=c_k(0)`, and `B_eff=c_2(R_*^G)` requires a stationary baseline (`H0`/`H1`). A periodic sequence with mean `1/2` (`b_even=1,b_odd=0`) illustrates bounded partial sums around a mean that is not the value at either parity. Consumer statements should call the moving coefficient `B` and identify it with `B_eff` only in the stationary case.
4. **Seed check-suite count.** Two `PASS` rows in the scalar-reduction seed check are hardcoded `True` (saturated exact-partial-sum summary and the `p=1` generation row), so its effective non-vacuous count is `42/44`, not `44/44`; the underlying statements are separately true (and the saturated partial sums are independently checked here). This does not affect the mathematics, only the reported certification count.

### 2.3 Scope and consumer verdicts

- **No actual-Wilson escalation.** Every audited theorem is abstract difference-equation algebra or a model-class statement. Actual 4D SU(2) Wilson `(SI+)/(SI+)_{as}^{32}`/bounded moving coboundary, scalar sequence `b_k=c_{2,k}(R_*^G)`, `B_eff<=B_L`/`=B_L`, Gaussian-orbit transient constancy, named Smith/Balaban readings, and mass gap remain `OPEN`. No finite model, block map, or local Gaussian model is a 4D Wilson counterexample.
- **Consumer rule for `(E1)`.** Under a moving coordinate, fixed-coefficient CFN and two-sided normal-form control require only `B` (or the scalar bounded-partial-sum condition on `b_k`) plus `B<=B_L`/`=B_L`; literal physical-coordinate `(E1)` additionally requires the transient centering condition `c_k(F^k delta_0)=B` (or centered data). The saturated and fixed-`theta` models show this clause is not implied by `(SI+)` and `B_eff=B_L`.
- **Consumer rule for asymptotic step-homogeneity.** The tube-uniform bound in `u_k` (`O(u_k^{-1}(1+log u_k)^M)`) is sufficient, not necessary orbitwise; the exact necessary statement is over reachable states, and the scalar reduction reduces the obstruction to the single sequence `b_k`. Step-index convergence alone (`alpha<1` log decay or `2^{-k}`) is insufficient for coarse/tube conclusions, while the weighted criterion of the forcing theorems is the right coarse invariant.

---

## 3. Reproducibility

From the report directory (pure Python 3 standard library, deterministic, no file reads):

```
python3 referee_checks.py > referee_checks.log 2>&1
grep SUMMARY referee_checks.log   # SUMMARY PASS=54 FAIL=0
```

Coverage: S0 constants; S1 moving-CFN and two-scale identities plus `C_v` comparisons; S2 normalization erratum and exact periodic models; S3 scalar classification, saturated/fixed-`theta` transients, Abel and rate frontiers; S4 weighted-forcing identities/recursions and alpha-frontier computations; S5 adversarial orbit counterexample, proof-line repairs, and canonical-coefficient check. All exact identities use `fractions.Fraction`; numerical roots/ratios are labelled `NUMERICAL` and never used as Wilson evidence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
