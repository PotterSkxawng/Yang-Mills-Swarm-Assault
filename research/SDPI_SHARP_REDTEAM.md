# report - C12 X2 Red-Team: Independent Replication and Sharp Refinement of the SDPI-Gram-Cor. 102 Chain

**Campaign:** C12 (SDPI Gram, cross-leakage, optimized margins, full Cor. 102) · **Role:** X2 Adversarial/Red-Team 2 (independent replication/referee) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`. No actual 4D SU(2) Wilson estimate is proved here; every Wilson-input statement below is `OPEN` and every downstream gap statement is `PROVED-CONDITIONAL`.

---

## 0. Verdict card

| Item | Verdict | Finding |
|---|---|---|
| Sharp block/leakage lemma `δ² ≤ α β κ` (report §1) | **PROVED (replicated)** | Independent exact proof; exact rational block identities verified on random 4×4 rational blocks and scalar extremizers. The old `/(1−κ)` loss in report Lemma 2 is removable. |
| Exact scalar Gram frontier `C_B^min(u)=β+δ²/(u−α)` and sharp conditional closure `C_B^*(n)` | **PROVED + exact optimality (new)** | For every admissible `(α,β₀,κ,u)`, a 2×2 scalar block attains equality in `δ²=αβκ`, `β=β₀/(1−κ)`, `α=u−m` and requires exactly `C_B^*(n)`. No smaller constant is possible from `(M1)-(M3)`. Old `/16` closure is strictly lossy (`19/10` vs exact `77/60` at the report parameters). |
| Leading optimizer `K₁^*=n₀(1−a)²/[4(1+a)]`, boundary/interior formulas | **PROVED (replicated)** | Re-derived in full; `/4` is correct and `/16` is the older lossy constant. Key exact values verified (`e⁻¹/2`, `e⁻ᵠ/φ²`); `/16`↔`/4` threshold factor exactly 4. |
| Finite-n exact product optimizer | **PROVED (new structure) + NUMERICAL/CERTIFIED constants** | The exact infinite-product objective is strictly unimodal: derivative sign is `g(m)/m` with `g` strictly decreasing. Boundary threshold shifts upward from leading `K₁^*=1/2` to certified `0.594 < K₁^{*,fin} < 0.595` at `(n₀,a)=(2,0)`. Exact optimizer gain ≤0.74% in tested rows. |
| Tower summability | **PROVED (replicated)** | General product criterion; dyadic `Γ≤exp(K n₀^{−p}/(1−2^{−p}))`; polynomial tower `sup Γ<∞ ⇔ pq>1`; log-corrected `pq>1` or (`pq=1` and `ps>1`). Minor wording erratum on `pq<1`: `log Γ` (not `Γ`) grows as a power. |
| Cor. 102 propagation | **PROVED-CONDITIONAL** | `ϖ=min(1/2,1/C_A)/Γ`, `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`. `m_*^{imp}` is an internal repaired Theorem A′/B2 output, not a v7 Cor. 102 theorem; it additionally requires diagonal-limit existence, nontriviality, and AC/`Z_k` regularity. |
| Actual 4D SU(2) Wilson | **OPEN** | All of `(M1)` `β₀≤1+K₀/n`, `(M2)` `κ≤K₁/n`, `(M3)` fixed `α` margin, `(M4)` uniformity along intermediate non-Wilson tower laws/tuning remain `OPEN`. No a Clay-level result/a candidate result/Clay claim. |
| Errata found in report | **ERRATUM (3)** | (E1) `n₀^*` "at or below" `n₀^{bd}` is false for `K₀>0, a=0` (e.g. `K₀=K₁=1`: `n₀^*=6>4`). (E2) `pq<1` product wording. (E3) scope of `m_*^{imp}` / finite-n optimizer clarification. No load-bearing constant invalidated. |

---

## 1. Independent proof of the sharp block/leakage inequality (`PROVED`)

Let `T=[[A,C],[C*,D]]>0` on `H_c⊕H_v`, `S=A−CD^{-1}C*>0`, `D_A=D−C*A^{-1}C>0`, `B_c=T_B|_{H_c}≥0`, and
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta=\|T^{-1/2}T_BT^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,\quad
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2 .
\]
Then `δ²≤αβκ`.

**Proof.** Block inversion gives
`(T^{-1})_{vv}=D_A^{-1}`, `α=‖D_A^{-1}‖`, `β=‖B_c^{1/2}S^{-1}B_c^{1/2}‖`, and
`δ²=‖D^{-1}C^*S^{-1}B_c^{1/2}‖²≤ρ₂ β`, where `ρ₂=λ_max(D^{-1}C^*S^{-1}CD^{-1})`.
Put `K_A=C^*A^{-1}C` and `M=D^{-1/2}K_AD^{-1/2}` (`0≤M≤κI`). Woodbury gives `S^{-1}=A^{-1}+A^{-1}CD_A^{-1}C^*A^{-1}`, hence
\[
D^{-1}C^*S^{-1}CD^{-1}
=D^{-1}(K_A+K_AD_A^{-1}K_A)D^{-1}
=D^{-1/2}M(I-M)^{-1}D^{-1/2}.
\]
Since `M(I−M)^{-1}≤κ(I−M)^{-1}` and `D^{-1/2}(I−M)^{-1}D^{-1/2}=D_A^{-1}`,
`ρ₂≤κ‖D_A^{-1}‖=κα`; therefore `δ²≤αβκ`. ∎

Equality is attained on scalar blocks (`T=[[1,c],[c,d]]`, `B_c=b`): all quantities are exact rationals, `δ²=αβκ`, and `checks.py` verifies `(T^{-1})_{vv}=D_A^{-1}`, the Woodbury identity, and the PSD inequality `κD_A−C^*S^{-1}C≥0` on deterministic rational 4×4 blocks.

## 2. Exact optimality of the scalar Gram frontier and of `C_B^*(n)` (`PROVED`, new)

For scalar blocks `T=[[A,C],[C*,D]]` with scalars `A,D>0`, `C∈R`, `B_c=b≥0`, put `d=D/A` and `c=C/√A`; with `A=1` normalize. Then
\[
\alpha=\frac1{d-c^2},\qquad \kappa=\frac{c^2}{d},\qquad \beta_0=b,\qquad \beta=\frac{b}{1-\kappa},\qquad \delta^2=\alpha\beta\kappa .
\]
For any `u=C_A>α`, the exact scalar Gram criterion (`T−T_A/u>0` and Schur) gives
\[
C_B^{\min}(u)=\frac{b}{1-\frac{c^2}{d-1/u}}
=\frac{b\left(d-1/u\right)}{d-1/u-c^2}
=\beta+\frac{\delta^2}{u-\alpha}.
\]
Thus the sufficient scalar Gram inequality is **exact on scalar blocks**, and the map `(d,c,b,u)` covers every admissible `(α,β₀,κ,u)` with `0<α<u, 0≤κ<1, b≥0`. Consequently:

**Theorem (sharp conditional closure).** Suppose at level `n'=2n`, with `n>K₁`,
\[
\alpha\le u-m\ (m>0),\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},\qquad r=\frac{u}{m}>1 .
\]
Then `S(n',n;u,C_B)` holds with
\[
\boxed{C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)
=\Bigl(1+\frac{K_0}{n}\Bigr)\frac{1+(r-1)K_1/n}{1-K_1/n},}
\]
and `n(C_B^*(n)−1)=K_∞+r(K_0+K_1)K_1/(n−K_1)`, `K_∞=K_0+rK_1`.
Moreover `C_B^*(n)` is **exact/optimal** under these three hypotheses: choosing `β₀=1+K₀/n`, `κ=K₁/n`, `α=u−m` and the scalar block with `d=1/[α(1−κ)]`, `c²=κd`, `b=β₀` gives `δ²=αβκ` and `C_B^min(u)=C_B^*(n)` exactly; any `C_B<C_B^*(n)` fails Gram.

Exact rational instances verified in `checks.py` include:
- `n=2,K₀=0,K₁=1,α=1,u=2` (`d=2,c=1,b=1`): `C_B^*=3`, old lossy closure `6`.
- `n=10,K₀=1,K₁=1,α=1,u=3` (`d=10/9,c=1/3,b=11/10`): exact `C_B^*=77/60`, old lossy `/16`-type value `19/10` (slack `37/60`).
- `n=4,K₀=0,K₁=1,α=1,u=3`: exact `3/2`, old `3`.
- `n=8,K₀=2,K₁=3,α=2,u=4`: exact `11/4`, old `5`.
- `n=6,K₀=1/2,K₁=1/2,α=3/2,u=2`: exact `65/44`, old `31/12`.

This strengthens report's "sharp scalar extremizer" remark to exact optimality of the whole closure map; it also gives exact counterexamples to any attempt to improve `K_∞=K₀+rK₁` from `(M1)-(M3)` alone.

## 3. Leading optimizer replication (`PROVED`)

Write `u₀=1+a`, `u=u₀+m`, `r=u/m=1+u₀/m`. The leading objective is
\[
\Phi(m)=\min\!\Big(\frac12,\frac1u\Big)\exp\!\Big(-\frac{2K_∞}{n_0}\Big),\qquad
K_∞=K_0+K_1+\frac{K_1u_0}{m}.
\]
On `u≤2`, `Φ` increases in `m`; for `u≥2`,
`d/dm log Φ=−1/u+2K₁u₀/(n₀m²)`, with unique stationary point `m^*` solving `m²=c'(m+u₀)`, `c'=2K₁u₀/n₀`. The boundary/interior switch `m^*=1−a` is
\[
\boxed{K_1^*=\frac{n_0(1-a)^2}{4(1+a)}\quad(0\le a<1)},\qquad K_1^*=+\infty\ (a\ge1).
\]
Boundary (`K₁≤K₁^*`): `m=1−a`, `u=2`, `K_∞=K₀+2K₁/(1−a)`, `ϖ_max=½ exp[−(2/n₀)(K₀+2K₁/(1−a))]`.
Interior: `m^*=(c'+√(c'^2+4c'u₀))/2`, `u^*=u₀+m^*`, `K_∞=K₀+K₁+K₁u₀/m^*`, and
\[
\varpi_{\max}=\frac1{u^*}\exp\!\Big(-\frac{2K_0}{n_0}-\frac{m^*}{u_0}\Big).
\]
Key exact values (`n₀=2,a=0,K₀=0`):
- `K₁^*=1/2`: boundary `K_∞=1`, exact `ϖ_max=½e^{-1}=0.183939720586…`; certified rational bracket `0.1839<ϖ<0.18394`.
- `K₁=1`: interior `m^*=φ=(1+√5)/2`, `u^*=φ²`, `K_∞=φ`, `ϖ_max=e^{-φ}/φ²=0.075739334827…`; rational bracket `0.0757<ϖ<0.0758`. This is `407.78×` the old `/16` value `1.8574e-4` (as adjudicated by report).
- `K₁=1,n₀=4`: boundary `K₁^*=1`, `ϖ=½e^{-1}`, `m_*^{imp}=3.890e-4` (vs `3.203e-4` at `n₀=2`, ratio 1.21).
- Threshold crossover: `K₁=0.25,n₀=2` is boundary for `/4` (`ϖ=0.30327`) but interior for old `/16` (`4.594e-2`), ratio `6.60×`.

`checks.py` independently reproduces 12 parameter rows and all exact values to `1e-12`.

## 4. Exact finite-n product optimizer (`PROVED` structure; certified constants)

The exact infinite-product correction is
\[
\Gamma_∞(m)=\prod_{j\ge0}\Big(1+\frac{K_0}{n_j}\Big)\Big(1+\frac{rK_1}{n_j-K_1}\Big),\quad n_j=2^j n_0>K_1,
\]
with exact finite-n objective `J(m)=min(1/2,1/u)/Γ_∞(m)`. The `K₀` factor is independent of `m`. For `u≥2`,
\[
\frac{d}{dm}\log J(m)=\frac{g(m)}{m},\qquad
g(m)=-\frac{m}{u_0+m}+\sum_{j\ge0}\frac{u_0K_1}{m n_j+u_0K_1}.
\]
Each term is strictly decreasing in `m`, so `g'(m)<0`; `g(0+)=+∞` (for `K₁>0`), `g(∞)=−1`. Hence **`J` is strictly unimodal**: it is strictly increasing on the boundary branch `m≤1−a` and has a unique interior maximizer iff `g(1−a)>0`; otherwise the exact maximizer is the boundary `m=1−a`. At `a=0,n₀=2` the exact finite-n boundary condition is
\[
\sum_{j\ge0}\frac{K_1}{2^{j+1}+K_1}=\frac12 .
\]
Certified rational partial-sum + tail certifies `0.594 < K₁^{*,fin} < 0.595` (numerical `0.5941737946`), **not** the leading `0.5`. For `K₁=0.6,1.0`, exact finite-n optima are `m=1.00616, 1.40006` (vs leading `1.13066, φ=1.61803`), improving exact-product `ϖ` by `0.45%` and `0.74%`. The leading optimizer remains the exact optimizer of the leading-exponent objective; the finite-n table in report should be read accordingly.

**Sharper certified finite products.** Using an exact `Fraction` prefix of 34 levels and rigorous geometric tail bound `log Γ_tail ≤ [K₀/n₀+rK₁/(n₀(1−K₁2^{−J}/n₀))]2^{1−J}` plus rational Taylor `exp` bound, `checks.py` certifies (for the same leading `m_opt`):
- `K₁=1/2,n₀=2,a=0`: `Γ_∞≤2.752001`, `ϖ≥0.181686` (report crude bound `0.1318`);
- `K₁=1,n₀=2,a=0`: `Γ_∞≤6.084291`, `ϖ≥0.062779` (table `0.02575`);
- `K₀=1,K₁=1,n₀=2`: `Γ_∞≤14.50635`, `ϖ≥0.026331` (table `0.009475`);
- `K₁=1/2,n₀=2,a=1/2`: `Γ_∞≤2.752001`, `ϖ≥0.121124` (table `0.08787`).
These improve certified lower bounds by `1.38×-2.44×` without changing leading constants. Exact rational brackets certify `½e^{-1}` and `e^{-φ}/φ²`.

## 5. Tower summability and Cor. 102 propagation (`PROVED` algebra; `PROVED-CONDITIONAL` downstream)

1. **General product criterion (`PROVED`).** For `x_j≥0`, `∏(1+x_j)` converges iff `Σx_j<∞`; `x−x²/2≤log(1+x)≤x`.
2. **Dyadic tower (`PROVED`).** If `C_{B,j}≤1+K_j n_{j−1}^{−p_j}`, `p_j≥p>0`, `K_j≤K`, then
   `Γ_k≤exp(K n_0^{−p}/(1−2^{−p}))`. At `p=1`, `Γ≤exp(2K/n₀)`.
3. **Polynomial tower (`PROVED`).** For `n_j=n₀(j+1)^q`, `C_{B,j}≤1+K n_{j−1}^{−p}`, `sup_k Γ_k<∞ ⇔ pq>1`. At `pq=1`, `log Γ_k=(K/n₀^p)log k+C+o(1)` (exact telescoping `Γ_k=k+1` when `K=n₀^p`). At `pq<1`, the *sum* is `~k^{1−pq}/(1−pq)` and `log Γ_k~(K/n₀^p)k^{1−pq}/(1−pq)+O(1)` (stretched-exponential product, not power).
4. **Polynomial-log tower (`PROVED`).** `n_j=n₀(j+1)^q[log(j+2)]^s`: convergence iff `pq>1`, or `pq=1` and `ps>1`; at `pq=ps=1` divergence is `log log k`.
5. **Cor. 102 constants (`PROVED-CONDITIONAL`).** Under `(H1)` `BP(n₀,ϖ₀)` and `(H2)` split inequalities with `C_{A,j}≤u`, `∏_{i=j}^k C_{B,i}≤Γ`,
   `BP(n_k,ϖ)` holds with `ϖ=min(ϖ₀,1/u)/Γ`. For `ϖ₀=1/2` and the sharp closure, `ϖ=min(1/2,1/u)/Γ`. Official v7 gap: `m_*=16ϖ/(625e²ℓ)`, `ℓ=n₀a₀`. Internal repaired Theorem A′/B2: `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`. The latter is **not** a v7 Cor. 102 consequence; it additionally needs diagonal-limit existence, nontriviality, and AC/`Z_k` regularity. At `K₁=1,n₀=2` leading: `m_*=1.312e-4`, `m_*^{imp}=3.203e-4` (`a₀=1`).
6. **Rigorous finite-product tail bound (report (4.6)) verified.** With `n₀≥2K₁`, `log Γ_k≤2K_∞/n₀+8rK₁²/(3n₀²)`. All table inequalities `log G≤Γ_bd` pass; `K₁=0.5,n₀=2` gives `Γ_bd=4/3`? Actually `0.5+1/12=0.583333`, `exp=1.792`; etc.

## 6. Statement-fidelity / erratum audit

- **E1 (`ERRATUM`, report §3.3).** The unconstrained maximizer `n₀^*=2K₀+4K₁/(1−a)` does **not** always lie at or below `n₀^{bd}=4K₁(1+a)/(1−a)²`; at `K₀=1,K₁=1,a=0`, `n₀^*=6>4=n₀^{bd}`. The practical statements at `K₀=0` (where `n₀^*=n₀^{bd}=4K₁` at `a=0`) and the `n₀=4` example remain correct.
- **E2 (`ERRATUM`, wording report §4.1).** At `pq<1`, write `log Γ_k~...k^{1−pq}/(1−pq)`; the product is stretched-exponential, not a power (the sum is a power). report had already flagged this distinction.
- **E3 (`CLARIFICATION`, report §4.2).** The `m_*^{imp}` formula requires the repaired Theorem A′/B2 hypotheses in addition to Cor. 102 (diagonal limit, nontriviality, AC/`Z_k`). All statements using it must carry those hypotheses; `m_*` is the official v7 constant.
- **E4 (`CLARIFICATION`, report finite_n table).** Leading `m_opt` optimizes `K_∞`/leading exponent, not the exact infinite product; exact finite-n optimizer changes threshold (`0.594` vs `0.5`) and improves `ϖ` by ≤0.74% in tested rows. Leading table values are accurate for their stated leading objective; exact-product certified values are sharper.
- **E5 (`ERRATUM`, old `/16` closure).** report's `/16` threshold/optimizer is valid but strictly lossy; report's `/4` is the sharp closure, confirmed by report. Exact rational scalar block shows old `C_B` can exceed exact frontier by `37/60` at the report rescaled parameters.
- **E6 (`SCOPE`, actual Wilson).** `(M1)-(M4)` are open. `(M1)` and `(M2)` are all-`f` operator bounds uniform in level, torus, and intermediate non-Wilson laws; top-step strong-coupling bounds such as v7 `C_A,C_B=1+O(β_W)` yield `(1+cβ_W)^k` and cannot supply summable `C_B−1`. Known non-Wilson U(1)/patch counterexamples show no all-non-Wilson theorem; they are not SU(2) Wilson counterexamples.

## 7. Consumer bridge / external credit

- **Consumer chain:** `(H1)+(H2)` via sharp `C_B^*(n)` ⟹ `BP(n_k,ϖ)` with explicit `Γ` ⟹ official v7 `m_*=16ϖ/(625e²ℓ)`; internal `m_*^{imp}=625m_*/256` only with repaired Theorem A′ hypotheses. No public claim of actual-Wilson closure.
- **External inputs (credit only; none supplies 4D weak-coupling `(M1)-(M4)`):** One Cube v7 `2610.00341v7` (CC-BY-4.0; Cor. 102/Thm. 321 quoted through audited internal notes `CUBE_AUDIT`/`CORE_REDERIVATION`); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling fixed-spacing area law/clustering only, `4n|β_W|<1`); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit/mass gap); Alpöge-Sussman (cite only, no licence); KITP statements 3-4; Yi Yu Zenodo 25530047 (cite only, no licence; rational-certificate workflow analogy); rStation preprints (cite only, unrefereed strong-coupling comparators). No unlicensed material copied.
- **Internal inputs read as data:** report, report, report, report, `SDPI_GRAM_CLOSE`, `SDPI_H2`, `SDPI_WEAK_EXTENSION`, `CUBE_AUDIT`, `THEOREM_A_TO_SMITH`. No shared files or `the public repository` edited.

## 8. Files and reproducibility

- `checks.py` - 178 PASS / 0 FAIL, pure stdlib (`fractions`, `math`, `random`), deterministic seed 198, reads no files. Covers: exact rational 4×4 block identities/PSD inequality; scalar extremizer frontier and exact closure `C_B^*(n)` with 5 rational closure instances; leading optimizer 12 rows + exact values + `/4` vs `/16`; rational `exp`/`sqrt` enclosures; exact finite-product prefix+tail certificates vs report table; finite-n unimodality, certified threshold `0.594<K₁^{*,fin}<0.595`, exact-vs-leading gains; tower summability bounds; Cor. 102 arithmetic and `n₀^*` erratum check.
- `checks.log` - captured run output (`tail`: `SUMMARY PASS=178 FAIL=0`).
- `REPORT.md` - this report.

## 9. Final labels

- **PROVED:** sharp `δ²≤αβκ`; exact scalar frontier and optimality of `C_B^*(n)`; leading optimizer `/4` and formulas; finite-product strict unimodality and boundary criterion; tower summability criteria; exact rational block counterexamples to old closure sharpness.
- **PROVED-CONDITIONAL:** Cor. 102 `BP`/gap propagation; `m_*^{imp}` (extra repaired Theorem A′ hypotheses); all Wilson-tower consequences.
- **NUMERICAL / certified:** rational brackets for `e^{-1}/2`, `e^{-φ}/φ²`; finite-product bounds; finite-n optimizer values and threshold bracket `0.594-0.595`.
- **COUNTEREXAMPLE:** scalar blocks attaining `C_B^*(n)` and failing below it; old lossy `19/10` vs exact `77/60`; `n₀^*>n₀^{bd}` arithmetic for E1.
- **OPEN:** actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all-tori, `(H2)_diag`, diagonal limit/AC regularity, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
