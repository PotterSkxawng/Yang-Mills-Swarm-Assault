# Certified PSD/Sturm/Rational-Interval Bundle for the Sharp SDPI Gram Product Optimizer, and a Product-Haar Feasibility Restriction on Wilson Margins

**Scope.** This report certifies the sharp SDPI Gram/cross-leakage algebra and exact dyadic-product optimizer (`K_0,K_1` optimization, boundary thresholds, Cor. 102 constants) with independent machine-checkable exact-rational certificates and corruption tests, audits inherited decimal constants, and proves a new feasibility restriction imposed on the optimizer's margin parameter by the single-plaquette product-Haar/Wilson lower bound. All statements are exact rational algebra/certification or conditional consumer propagation. Actual 4D SU(2) Wilson all-`f` estimates `(M1)-(M4)`, coarse `(H1)` on all tori, diagonal limit/regularity, and any existence/mass-gap claim remain **OPEN**. No finite-model or toy result is presented as an actual-Wilson theorem.

## 1. Inherited sharp chain

For a positive block operator `T=[[A,C],[C*,D]]>0` on `H_c⊕H_v` with Schur complements `S=A−CD^{-1}C*>0`, `D_A=D−C^*A^{-1}C>0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, define `α=‖D_A^{-1}‖`, `β=‖B_c^{1/2}S^{-1}B_c^{1/2}‖`, `β_0=‖A^{-1/2}B_cA^{-1/2}‖`, `κ=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖`, `δ²=‖S^{-1}CD^{-1}B_c^{1/2}‖²`. The inherited `PROVED` facts are `δ²≤αβκ`, `β≤β_0/(1−κ)` (equality for scalar blocks), and, under `α≤u−m` (`u=1+a+m`, `m>0`), `β_0≤1+K_0/n`, `κ≤K_1/n<1`, the sharp closure
`C_B^*(n)=(1+K_0/n)(1+(u/m)K_1/(n−K_1))`.
Along a dyadic tower `n_l=2^l n_0` the exact product is `Γ(m)=∏_l[(1+K_0/n_l)(1+rK_1/(n_l−K_1))]` with `r=u/m`, and `Φ(m)=min(1/2,1/(1+a+m))/Γ(m)` is optimized by `q(m*)=1`, where
`q(m)=u_0K_1(u_0+m)/m · Σ_{l≥0}1/(m n_l+u_0K_1)`, `u_0=1+a`, with boundary `m*=1−a` (`a<1`) iff `q(1−a;K_1)≤1`.

## 2. Exact certificate suite (`PROVED`)

A machine-checkable bundle of 40 exact-rational certificates is verified by an independent pure-stdlib verifier; 156 deliberate corruptions are all rejected:

- **PSD/LDL^T certificates (3 + 1 block inequality).** Exact rational Loewner matrices `M=T−T_A/C_A−T_B/C_B` are decomposed as `L diag(d) Lᵀ` with unit lower `L` and `d_i≥0`; block invariants `(S,α,β,β_0,κ,δ²)` are recomputed from parameters. Certified examples include the sharp scalar extremizer attaining `C_B^*=77/60` at `(K_0,K_1,n,u,m)=(1,1,10,3,2)`, the sharp-converse attainer, the strict 4×4 non-scalar gap `β(2)=6/5<60/49` (gap `6/245`), and the strict 4×4 witness `β=2<8/3=β_0/(1−κ)`, `δ²=4/9<2/3=αβκ`.
- **Sturm root certificates (12).** For the finite-level derivative numerator `N_K(m)` of the truncated product `Γ_K(m)` (`deg N_K=K+1`), the exact Sturm recurrence is checked term-by-term; sign variations certify exactly one positive root and isolate it in a rational bracket of width `≤10⁻¹²`. At `(K_1,n_0,u_0)=(1,2,1)`: `m_1=0.707106781186…` (`=1/√2` exact), `m_2=1.054546675598…`, `m_3=1.227491959980…`, `m_4=1.313819421530…`, `m_5=1.356951373072…`, `m_6=1.378509896019…`, `m_7=1.389287351828…`, `m_8=1.394675635278…`, strictly increasing and below the infinite-product optimizer `m*∈(1.4000636,1.4000637)`. At `(K_1,n_0,u_0)=(1/2,2,3/2)`: `m_1=3/4`, `m_2=1.055425354422…`, `m_3=1.202452122982…`, `m_4=1.274944755927…`.
- **Exact rational root and value intervals (8 + 8).** Truncated `q`-series with geometric tail `≤2^{1−N}/(m n_0)` certify brackets: `K_1^*(a=0,n_0=2)∈(0.59417379,0.59417380)`, `K_1^*(1/4,2)∈(0.25580780,0.25580781)`, `K_1^*(1/2,2)∈(0.09070965,0.09070966)`, `m*∈(1.4000636,1.4000637)`, and `q(0.5276657)>1>q(0.5276658)` for `(a,K_1)=(1/2,1/10)`. Rational `log`, `exp`, and geometric-tail bounds certify `Φ(7/5)∈(0.06324,0.06325)`, `Φ(1.4000636)∈(0.0632457,0.0632458)`, the global-maximum interval, `G_0=P(1/2)=∏_l(1+2^{-(l+1)})∈(2.38423,2.38424)`, and `Φ(7/5)` at `K_0=1` in `(0.026526,0.026527)`.

## 3. Wilson-feasibility restriction of the optimizer (`PROVED-CONDITIONAL`)

Assume the single-plaquette product-Haar/Wilson lower bound `α_j ≥ n_{j−1}/(n_{j−1}+1)=1−1/(n_{j−1}+1)` at every dyadic split (`PROVED` for product Haar; quoted as the product-Haar/Wilson lower bound) and a level-uniform margin `α_j≤1+a−m` with constants `a≥0`, `m>0`. Then:

1. **All-level infinite tower:** `m≤a`. In particular `a=0` admits no positive margin: the optimizer's `a=0` boundary/interior branch (widely used as a benchmark) is incompatible with the product-Haar/Wilson lower bound on all levels. Any actual-Wilson use of the fixed-margin hypothesis must take `a>0` with `m≤a`.
2. **Finite horizon through level `k` (coarse sides `n_0,…,n_{k−1}`):** `m≤a+1/(n_{k−1}+1)`; e.g. `a=0,n_0=2` gives `m≤1/3` for `k=1` and `m≤1/5` for `k=2`.
3. **Constrained optimal rate:** since `Φ` is strictly unimodal with maximum at `m*`, the maximal Wilson-feasible rate is attained at `m_c=min(m*,a)`, with rate `Φ_c=Φ(m_c)`. For `0<a<1/2`, `m*≥1−a>a`, so `m_c=a` for every `K_1>0`; at `a=1/2`, `m_c=1/2` for every `K_1>0`; for `a>1/2`, interior binding `m*>a` is equivalent to `q(a;K_1)>1`, with exact threshold `K_1^bind(a,n_0)` solving `q(a;K_1)=1`: certified brackets `K_1^bind(3/4,2)∈(0.14239664,0.14239665)`, `K_1^bind(1,2)∈(0.18674369,0.18674370)`, `K_1^bind(3/2,2)∈(0.25580780,0.25580781)`, and `K_1^bind(1/2,2)=K_1^*(1/2,2)∈(0.09070965,0.09070966)`.

Certified constrained rates: at `a=1/2,K_1=1/2`, `Φ_c=Φ(1/2)∈(0.084254,0.084255)` (unconstrained `0.1215775`); at `a=1/2,K_1=1`, `Φ_c∈(0.016850,0.016851)` (unconstrained `0.0421638`); at `a=3/4,K_1=1`, `Φ_c∈(0.019730,0.019731)` (unconstrained `0.0361404`); at `a=1/4,K_1=1/2`, `Φ_c∈(0.044691,0.044692)` (unconstrained `0.1458930`); at `a=0,K_1=1,k=1` finite horizon, `Φ(1/3)∈(0.016850,0.016851)` (unconstrained `0.0632457`). All other table rows (unconstrained and constrained) are given in the accompanying certified table; decimals are `NUMERICAL` from exact equations with rational intervals where marked.

## 4. Constant audit and inherited errata (`ERRATUM`)

Recomputing the inherited optimizer tables reproduces all benchmark decimals within displayed precision except two inherited typos:
1. The scalar extremizer `(A,C²,D,B_c)=(9/100,1/100,10/9,99/1000)` has Schur complement `S=A−C²/D=81/1000`, not `S=1`; `β=B_c/S=11/9`, `δ²=11/90`, and the frontier `77/60` are consistent with `S=81/1000`.
2. At the exact boundary threshold `K_1^*=0.5941737945637519…` (`m=1`), the exact product gives `logΓ=1.209344274908…`, `Φ=0.149196439496…`; an inherited table row printing `1.208978 / 0.149251` is inconsistent with its own boundary threshold, while another inherited report's `1.209344275 / 0.149196439` is correct.

## 5. Consumer status and labels

- `PROVED`: exact rational certificates (block invariants, PSD/LDL decompositions, Sturm root isolation, exact `q`/`Φ`/`Γ` interval enclosures), corruption-test rejections, and the conditional algebra of the feasibility restriction; the product-Haar lower bound at zero coupling.
- `PROVED-CONDITIONAL`: all-level margin restriction `m≤a`, finite-horizon `m≤a+1/(n_{k−1}+1)`, constrained optimizer `m_c=min(m*,a)`, binding threshold `q(a;K_1)=1`, and Cor. 102 propagation - conditional on the quoted Wilson lower bound, `(M1)-(M4)` all-`f` level-uniform Gram inputs, `(H1)` all-tori coarse BP, and diagonal-limit/regularity hypotheses.
- `NUMERICAL`: table decimals from exact equations, with certified rational intervals where marked.
- `ERRATUM`: two inherited-report typos above (no change to any theorem or certified constant).
- `OPEN`: actual 4D SU(2) Wilson all-`f` `(M1)-(M4)`, `(H1)`, diagonal limit/regularity/nontriviality, mass gap, existence, and all Clay targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
