# Cross-A Gram Identity, Seam-Orthogonality Classification, and Sharp Coherence Boundaries for Product Block Averages

**Scope.** All positive theorems below are exact statements about independent-product fine laws and the 4D straight-path `b=2` product-Gaussian coherence testbed, or explicitly scoped formal/conditional statements. Only the `beta_W=0` product-Haar baseline is a statement about actual 4D SU(2) Wilson block averages; all-order actual-Wilson coherence remains `OPEN`.

## 0. Results at a glance

1. **Exact product-law cross-A Gram identity (`PROVED`, general product class).** For an arbitrary independent-product fine law with two half variables per coarse path and mean-zero coarse factors, the block inner products are given explicitly by local conditional-expectation data `(alpha,gamma,eta)`:
   `⟨W_{A,σ},W_{A',σ'}⟩ / ∏_e n_e = (∏_{e∈A△A'} α_e)(∏_{e∈A∩A'} γ_e − ∏_{e∈A∩A'} η_e)`.
   Disjoint cut sets are exactly orthogonal for every product law; the product-Gaussian formula `p_{A∪A'} 1_{compatible} − p_A p_{A'}` is the special case with `γ^{σσ}=p_e`, `γ^{+-}=0`, `η^{στ}=p_e²`.
2. **Old A-seam orthogonality is false; exact seam criterion (`PROVED` + `COUNTEREXAMPLE`).** On a two-edge support,
   `⟨W_{e,σ},W_{ef,στ}⟩ = a_f^τ (a_e^σ − c_e^σ)`, with `a_e^σ − c_e^σ = ||(I−Q_e)E[f_e|X_{e,σ}]||² ≥ 0`.
   Hence the seam entry is nonzero iff `a_f^τ>0` and `a_e^σ−c_e^σ>0`; old orthogonality holds for all coarse factors iff `(a_e^σ−c_e^σ) a_f^τ = 0` for every ordered pair of distinct edges. The product-Gaussian witness remains `⟨W_{e,+},W_{ef,++}⟩ = +1/8` at `(m_e,m_f)=(1,1)`. Exact non-Gaussian failures: Rademacher-sum `1/32`, uniform-3 sum `2/9`, biased-sum `9/512`, 0/1 AND-product `1/384`; bi-invariant group sum and injective coarse charts are vacuous (`W_x≡0`, seam `0`).
3. **Sharp single-edge product-law coherence ceiling is 2 (`PROVED`; `C=1` is not universal in the product class).** For a single coarse edge in an arbitrary product fine law,
   `0 ≤ R_coh(f(c_e))/n'^3 ≤ 2`.
   The upper bound is attained exactly by a rational two-state model: halves iid with probabilities `(2/3,1/3)`, coarse map `c=0` on `(0,0),(1,1)`, `c=1` on `(0,1)`, `c=3` on `(1,0)`, and `f(c)=1_{c∈{1,3}}−4/9`; local data give norms `N_+=N_-=4/405`, cross `C=4/405`, ratio `2`. In the Gaussian subclass the cross is negative and the ratio is `(2^m−2)/(2^m−1) ≤ 1`. This is an abstract product-law counterexample, not an SU(2) Wilson model; it shows the `C=1` mechanism needs Gaussian/sign-orthogonality structure, not product independence alone.
4. **Sharp Gaussian seam-correlation ceiling (`PROVED`, testbed).** For Hermite degrees `m_e,m_f`, with `p=2^{-m_e}`, `q=2^{-m_f}`, the normalized same-sign seam correlation satisfies
   `ρ² = q(1−p)/(1−pq) ≤ 1/2`, supremum `1/√2` (not attained; approached as `m_e→∞`, `m_f=1`); at `(1,1)`, `ρ=1/√3`.
5. **`n'=2` collinear sharpness boundary corrected (`PROVED` exact + `ERRATUM`).** For the adjacent collinear pair `((0,0,0,0),0)`, `((2,0,0,0),0)` with degrees `(m_e,m_f)`, `p=2^{-m_e}`, `q=2^{-m_f}`,
   `D = p+q−p²−q²+pq−p²q²`, and for `n'=2`
   `R_coh/n'^3 = (D − 2pq(p+q))/D = 1 − 2pq(p+q)/D < 1`.
   Exact values: `(1,1)→3/11`, `(2,1)/(1,2)→23/35`, `(2,2)→95/111`, `(3,1)/(1,3)→87/107`. For `n'=3,4,6` these pairs give exactly `n'^3`. Thus unqualified "collinear saturation for every even `n'≥2`" headlines are corrected; the adjacent-collinear sharpness witness requires `n'≥3`. The global sharp constant `sup_g R_coh/n'^3 = 1` for product Gaussian is unchanged (upper bound; lower bound at `n'=2` approached by single-edge `m→∞` and by collinear degrees `→∞`).
6. **Product-Gaussian sharp coherence `C_*=1` and exact Gram (`PROVED`, testbed).** For every mean-zero coarse `g`, all chaos orders and superpositions, `R_coh(g) ≤ n'^3`; `C_* = sup R_coh/n'^3 = 1`. Single-edge ratios are `(2^m−2)/(2^m−1)↗1`; adjacent collinear pairs attain `n'^3` for `n'≥3`.
7. **Canonical claim ledger (`PROVED` bookkeeping + exact checks).** A 17-entry ledger fixes every coherence claim's statement, label, scope, constant and witness, adjudicating legacy errata: old A-seam orthogonality false; `C=2`/`10/9` refuted; aligned transverse pair exact ratio `2(1−2/n')²/(3+10/n')→2/3` (`1/11,4/21,9/34` at `n'=4,6,8`); dense reflection-positive Gaussian `R_coh=3M(N−V)/(3N−V)`, `720/47` at `N=16,V=1,M=16` (non-Wilson counterexample); Wilson `V_2` leading channel `R^{(2)}=n'^2(2n'^2−2n'+1)/(2n'−1)=n'^3(1−(n'−1)/(n'(2n'−1)))→n'^3`, forcing `C≥1`; conditional transport `κ≤α_D C/n'`; SU(2) character-chaos `beta_W²` trial ratios; actual-Wilson `beta_W=0` baseline `W_x≡0`, `R_coh=0` (seam orthogonality vacuous); weighted coherence, actual-Wilson all-order coherence, uniform `α_D`, M2, mass gap and Clay remain `OPEN`.

## 1. Exact product-law Gram identity

Let each coarse edge `e` have independent fine half variables `X_{e,+},X_{e,-}`, coarse variable `c_e=c_e(X_{e,+},X_{e,-})`, and mean-zero coarse factor `f_e(c_e)`. Write `v_e=f_e(c_e)`, `n_e=||v_e||²`, `Q_e=E[·|c_e]`, and for signs `σ,τ∈{+,−}`
```
z_e^σ = E[f_e(c_e)|X_{e,σ}],   w_e^σ = Q_e z_e^σ,
a_e^σ = ||z_e^σ||²,   c_e^σ = ||w_e^σ||²,
γ_e^{στ} = ⟨z_e^σ,z_e^τ⟩/n_e,   η_e^{στ} = ⟨w_e^σ,w_e^τ⟩/n_e,   α_e^σ = a_e^σ/n_e.
```
For a cut state `(A,σ)`, set `T_{A,σ}=⊗_{e∈A} z_e^{σ_e}⊗_{e∉A} v_e` and `C_{A,σ}=⊗_{e∈A} w_e^{σ_e}⊗_{e∉A} v_e`; then `W_{A,σ}=T_{A,σ}−C_{A,σ}=P P'_x Jg`. Independence across edges factorizes every inner product; using `a_e^σ=⟨v_e,z_e^σ⟩`, `c_e^σ=⟨z_e^σ,w_e^σ⟩=⟨w_e^σ,w_e^σ⟩` and `<v_e,w_e^τ>=a_e^τ`, the three mixed terms all equal the same product and
```
⟨W_{A,σ},W_{A',σ'}⟩ / ∏_S n_e
 = (∏_{e∈A△A'} α_e^{s_e}) (∏_{e∈A∩A'} γ_e^{σ_e σ'_e} − ∏_{e∈A∩A'} η_e^{σ_e σ'_e}),
```
with `s_e=σ_e` on `A\A'`, `s_e=σ'_e` on `A'\A`. Empty products are 1. Special cases: `A∩A'=∅` gives 0; at `A=A'={e}`, `γ_e^{στ}−η_e^{στ}`; at `A=A'`, `∏α−∏η≥0`. In the Gaussian testbed (`f_e=He_{m_e}(c_e)`) `n_e=m_e!`, `a_e^σ/n_e=p_e=2^{-m_e}`, `γ_e^{σσ}=p_e`, `γ_e^{+-}=0`, `η_e^{στ}=p_e²`, recovering `α![p_{A∪A'}1_{agree}−p_Ap_{A'}]` and the `±1/8` seam entries.

## 2. Seam criterion, non-Gaussian counterexamples, single-edge ceiling

**Seam.** Applying the identity to `A={e}`, `A'={e,f}` for signs `σ` on `e`, `σ,τ` on `e,f` gives
```
⟨W_{e,σ},W_{ef,στ}⟩ = a_f^τ (a_e^σ − c_e^σ),   a_e^σ − c_e^σ = ||(I−Q_e)z_e^σ||² ≥ 0.
```
Thus the seam entry vanishes iff `a_f^τ=0` or `z_e^σ` is coarse-measurable. Old `A`-seam orthogonality for all factors on a support holds iff `(a_e^σ−c_e^σ)a_f^τ=0` for every ordered distinct pair and all signs. Exact finite counterexamples (all certified in exact rational arithmetic): Rademacher-sum `1/32`, uniform-3 sum `2/9`, biased-sum `9/512`, AND-product `1/384`. A `Z_3` group-sum coarse variable (bi-invariant) gives `a=0` and all `W=0`; an injective coarse chart gives `d=0` and all `W=0`; both are vacuous cases.

**Single-edge ceiling.** For a single coarse edge, exactly `n'^3` anchors cut it with each sign, and all other anchors give `W_x=0`; hence
```
R_coh(f(c_e))/n'^3 = (N_+ + N_- + 2C)/(N_+ + N_-),
N_σ = a_e^σ − c_e^σ ≥ 0,   C = ⟨W_{e,+},W_{e,-}⟩ = g_e^{+-} − h_e^{+-}.
```
Cauchy-Schwarz gives `0 ≤ ratio ≤ 2`, equality iff `W_+=W_-≠0`. The two-state `(2/3,1/3)` model in §0.3 attains `2`: `n=20/81`, `a^±=2/81`, `c^±=2/135`, `g^{+-}=0`, `h^{+-}=−4/405`, so `N_+=N_-=C=4/405`. In the Gaussian subclass `C=−p² n<0`, giving `(2^m−2)/(2^m−1)≤1`.

## 3. Gaussian seam-correlation ceiling and `n'=2` boundary

**Correlation ceiling.** For Gaussian Hermite factors of degrees `m_e,m_f`, with `p=2^{-m_e}`, `q=2^{-m_f}` (so `p,q≤1/2`), normalized diagonals are `p(1−p)` and `pq(1−pq)`, normalized same-sign cross is `q p(1−p)`, so `ρ²=q(1−p)/(1−pq)≤1/2` (equivalent to `2q−pq≤1`), sup `1/√2`, not attained; at `p=q=1/2`, `ρ²=1/3`.

**`n'=2` collinear boundary.** The three contributing states `(e,−)`, `(f,+)`, `(ef,(+−))`, each of multiplicity `n'^3`, have kernel diagonal sum `D=p(1−p)+q(1−q)+pq(1−pq)` and two sign-conflicting cross terms `−2p²q−2pq²`; hence `R_coh/n'^3=(D−2pq(p+q))/D=1−2pq(p+q)/D<1` at `n'=2`. Values: `3/11, 23/35, 95/111, 87/107`. For `n'≥3` only the two outer disjoint cuts remain, giving `R_coh=n'^3` exactly. This resolves the inherited `n'=2` conflict in favor of the exact `3/11` calculation and corrects unqualified `n'≥2` saturation statements.

## 4. Canonical coherence claim ledger (summary)

| # | Claim | Label | Scope / witness |
|---:|---|---|---|
| 1 | Product-Gaussian all-chaos `R_coh≤n'^3`, sharp `C_*=1` | `PROVED` | Testbed; single-edge `(2^m−2)/(2^m−1)`, collinear saturation `n'≥3` |
| 2 | Gaussian cross-A Gram identity | `PROVED` | Testbed; `+1/8/−1/8`, diagonals `1/4,3/16` |
| 3 | Old `A`-seam orthogonality | `COUNTEREXAMPLE`/`ERRATUM` | Testbed; `+1/8` at `(1,1)` |
| 4 | General product-law cross-A Gram identity | `PROVED` | Arbitrary product fine laws, mean-zero factors |
| 5 | Seam formula and iff criterion; non-Gaussian values | `PROVED`/`COUNTEREXAMPLE` | Product laws; `1/32,2/9,9/512,1/384`; vacuous zeros |
| 6 | Single-edge ceiling `0≤R_coh/n'^3≤2`, attained | `PROVED` sharp/`COUNTEREXAMPLE` | Abstract product law; rational model ratio `2` |
| 7 | Gaussian seam-correlation ceiling `1/√2` | `PROVED` | Testbed; `ρ²=q(1−p)/(1−pq)≤1/2`, `(1,1):1/√3` |
| 8 | `n'=2` collinear exact formula and values | `PROVED`/`ERRATUM` | Testbed; `3/11,23/35,95/111,87/107`, `<1` |
| 9 | Aligned transverse pair formula `2(1−2/n')²/(3+10/n')→2/3` | `PROVED` | Testbed; `1/11,4/21,9/34` |
| 10 | `C=2` and `10/9` legacy constants | `COUNTEREXAMPLE`/`ERRATUM` | Testbed; aligned limit `2/3`, single-edge `≤1` |
| 11 | Dense RP Gaussian `R_coh=3M(N−V)/(3N−V)=720/47` | `PROVED`/`COUNTEREXAMPLE` | Non-Wilson RP class; `Theta(n'^4)` |
| 12 | Wilson `V_2`: `R^{(2)}/n'^3=1−(n'−1)/(n'(2n'−1))→1` | `PROVED` arithmetic | Actual Wilson leading channel; forces `C≥1` |
| 13 | `R_coh≤Cn'^3` + `α_D=O(1)` ⇒ `κ≤α_D C/n'` | `PROVED-CONDITIONAL` | Actual-Wilson inputs still `OPEN` |
| 14 | SU(2) character-chaos `β_W²` trial ratios `R_A,R_B` | `PROVED` formal | Trial sector only; no all-`g` proof |
| 15 | Actual-Wilson `β_W=0` product-Haar baseline `W_x≡0`, `R_coh=0` | `PROVED` baseline | Straight-path product coarse variable; seam orthogonality vacuous |
| 16 | Weighted `(W)` sharp constant; actual-Wilson all-order coherence; `α_D`; M2; mass gap; Clay | `OPEN` | No Tier/Clay claim |
| 17 | Scope invariant: entries 1-11,14 are model/formal; 12,15 actual-Wilson leading/baseline only | `PROVED` bookkeeping | Enforced throughout |

For entry 15: at `β_W=0`, each coarse path has two independent Haar links `U_{e,0},U_{e,1}` and coarse variable `C_e=U_{e,0}U_{e,1}`. Given an exterior half `U_{e,σ}` of a cut path, `(U_{e,0},U_{e,1})↔(C_e,U_{e,σ})` preserves Haar×Haar, so `C_e` is Haar and independent of the revealed exterior half; conditional expectation of any coarse `g(C)` given the exterior depends only on fully exterior coarse links and is coarse-measurable, hence `W_x=P P'_x Jg=0`. At `β_W>0` interactions break this bi-invariance; all-order actual-Wilson coherence is `OPEN`.

## 5. Verification

An exact deterministic pure-standard-library script (`PUBLIC_VERIFY.py`, log `PUBLIC_VERIFY.log`) reports **145 PASS / 0 FAIL** using exact rational arithmetic and no file reads: Gaussian Gram entries and seam values; single-edge ratios `m=1..14`; collinear saturation `n'=3,4,6`; exact `n'=2` values/formula and an independent periodic-torus cross-check; aligned-pair values; seam-correlation bound and rational grid certificate; 64/64 state pairs of the general product-law Gram identity in six finite models; exact seam and norm identities; non-Gaussian seam values; vacuous zeros; the sharp-ceiling model ratio `2` by formula and direct vector computation; and the ledger arithmetic (`720/47`, `V_2`, character-chaos trials, transport exponent).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
