# earlier report - Full-Gram audit of product-Gaussian coherence: corrected table, exact B-decomposition, and C=1 status

**Labels:** `PROVED`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Non-Wilson product-Gaussian straight-path testbed only; actual 4D SU(2) Wilson coherence/fibre-margin targets remain `OPEN`.

## 1. Corrected full-Gram table (`PROVED`)

The earlier report/earlier report product-Gaussian `R_coh/n'^3` table for transverse pairs `He_aHe_b` omitted cross-cut-set Gram terms by assuming `A≠A' ⇒ ⟨w_x,w_y⟩=0`. That assumption is false (earlier report/363: `⟨W_{A={e}},W_{A={e,f}}⟩=1/8` for `α=(1,1)`). Exact full-Gram enumeration (all cubes, all cross-`A` terms, exact Fractions) gives for a transverse pair displaced by one coarse step:

| `n'` | `He_1He_1` | `He_2He_2` corrected (old) | `He_1He_2` corrected (old) | `He_3He_3` corrected (old) |
|---:|---|---|---|---|
| 4 | `1/11` | **`55/111`** (not `13/37`) | **`11/35`** (not `1/5`) | **`73/137`** (not `415/959`) |
| 6 | `4/21` | **`92/189`** (not `20/63`) | **`8/21`** (not `16/63`) | **`100/219`** (not `508/1533`) |

Only `He_1He_1` accidentally agrees: at `m=1` the single-cut terms cancel in the sum, masking the invalid truncation. All earlier report non-(1,1) table entries are therefore withdrawn.

## 2. Exact `B`-subset decomposition (`PROVED`)

For monomial `He_α`, write `T_{e,σ}=λ_m He_m(u_{e,σ})`, `C_e=λ_eO_e`, `O_e=He_m(c_e)`, `λ_e=2^{-m_e}`, `Δ_{e,σ}=T_{e,σ}-C_e`. Then `⟨Δ_{e,σ},O_e⟩=0` and
`W_{A,σ}=Σ_{∅≠B⊆A}(∏_{e∈A\B}λ_e) V_{B,σ}`, `V_{B,σ}=(∏_{e∈B}Δ_{e,σ_e})∏_{f∉B}O_f`.
Different `B` are orthogonal, giving exact splits
`‖Σ_xW_x‖²=Σ_B N_B` and `D_coh=Σ_B D_BQ_B`, `D_B=α!∏_{e∈B}λ_e(1-λ_e)`, `Q_B=Σ_{x:B⊆A(x)}c_B(x)²`.
Local sign Gram: `⟨Δ_σ,Δ_σ⟩=λ(1-λ)m!`, `⟨Δ_σ,Δ_τ⟩=-λ²m!` (`σ≠τ`).

A per-`B` sufficient bound `N_B≤n'^3D_BQ_B` is **false** at `n'=6`: transverse adjacent double-cut count is `2(n'-2)n'^2` (`64` at `n'=4`, `288` at `n'=6`), and the `B={e,f}` `He_1He_1` sector has ratio `288>n'^3=216`, compensated only by single-`B` denominator sectors. Pointwise row-sum `Σ_yG_{xy}≤n'^3G_{xx}` also fails (`He_4He_4`, transverse `n'=4`, state `(C0,C0)`: `1.376`), though totals stay `≤n'^3`. Any proof of `C=1` needs cross-`B` compensation.

## 3. Sharp-constant status (`OPEN` in `[1,2]`; C=1 proof gap)

Rigorous: `1≤C_*≤2`. Lower `C≥1` (`PROVED`: collinear adjacent pair has `R_coh=n'^3`; single-edge `He_m` ratio `(2^m-2)/(2^m-1)↗1`); upper `C≤2` (`PROVED`: fine-Wick-monomial support confined to `2n'^3` cut anchors). The earlier report/117/376 `C=1` proof is `PROOF SKETCH WITH GAPS` (false cross-`A` orthogonality; corrected table above). The C=2 and 10/9 claims remain refuted. Exact full-Gram scans (all 320 pair supports from listed offsets at `n'=4`, degrees up to `(4,4)`; selected triples at `n'=4`; pairs at `n'=6`) give max `R_coh/n'^3=1` only for collinear adjacent paths and no value `>1` (`NUMERICAL`/finite-certified evidence, not an all-chaos proof).

## 4. Consumer bridge

`R_coh≤n'^3` alone yields weighted coherence at most `W≤R_coh/n'^2≤n'` (from `Σ_x‖w_x‖²≤n'^4A(g)`), not `W=O(1)` or M2; fibre margin `α_D=O(1)` is independent and `OPEN` for Wilson (earlier report local-Gibbs counterexample is non-Wilson). The simultaneous local witness with `R_coh`/`(W)` and `α_D→∞` remains `OPEN`. Actual 4D SU(2) Wilson all-`g`/all-order coherence, fibre margin, M2, SDPI, gap and Clay remain `OPEN`.

## 5. Reproduction

`checks.py` (pure Python 3 stdlib, deterministic): `TOTAL PASS=135 FAIL=0`, exact Fractions for all tables/decompositions/counts; stored as `earlier report.py`. All results are model-class finite exact algebra/computation, not a Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
