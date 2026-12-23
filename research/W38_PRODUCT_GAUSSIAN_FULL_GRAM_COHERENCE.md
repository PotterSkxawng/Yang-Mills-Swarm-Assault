# Exact full-Gram audit of product-Gaussian coherence, certified multi-edge values, and errata

**Scope:** 4D straight-path product-Gaussian block-average model (`c_e,d_e` iid standard normal, cube side `n'=2n`, `w_x(g)=P P'_x Jg`). All arithmetic exact (`fractions.Fraction`, pure Python 3 stdlib). No actual 4D SU(2) Wilson theorem is claimed; Wilson targets remain open.

## 1. Cross-A Gram gap and report refutation

The report/117 sign-Gram proof of `R_coh(g)≤n'^3` asserted `⟨W_{A,σ},W_{A',σ'}⟩=0` for `A≠A'`. This is false: for `α=(1,1)`, `W_{e,+}` and `W_{ef}` have inner products `±1/8` (`+1/8` for `(σ_e,σ_f)=(1,1)` and `(1,−1)`, `−1/8` for the other two). Hence the product-Gaussian `C=1` proof has a genuine gap; the exact sharp constant is open in `[1,2]`.

A later claim that the true exterior leakage is a four-term tensor product `∏(λHe(u_i)−λ²He(c_i))` (norm² `1/16`, positive sign Gram) is wrong: `P'_x` conditions jointly on both exterior halves, giving the two-term polynomial `W_{A,σ}=(∏_{e∈A}λ_e He_{m_e}(u_{e,σ_e}))∏_{f∉A}He_{m_f}(c_f)−(∏_{e∈A}λ_e²)He_α(c)`, whose norm² for `α=(1,1)` is `3/16` (diagonal `D_T−D_C=1/4−1/16`). Its aligned-pair formula `2(1−2/n')²/(1+14/n')` is wrong; the exact aligned transverse pair value is `R_coh(c_ec_f)/n'^3=2(n'−2)²/[n'(3n'+10)]`, equal to `225/424<1` at `n'=32`, not `225/184>1`.

## 2. Certified full-Gram computation

Using exact cube-configuration counts and the full Gram matrix (including all cross-A terms):

- Single edge: `R_coh(He_m(c_e))/n'^3=(2^m−2)/(2^m−1)→1` (verified `m=1..10`, `n'=4,6`).
- Collinear adjacent pair (`PROVED` for all `a,b≥1`): only two orthogonal configurations occur, each `n'^3` cubes, so `R_coh(He_a(c_e)He_b(c_f))=n'^3` exactly (all chaos orders). Thus `C_*≥1` is attained.
- Exhaustive two-edge scans: `n'=4` 12,490 (displacement, parallel/perpendicular orientation, `α` with components ≤4) and `n'=6` 5,110 pairs; maximum `R/n'^3=1` (collinear only), zero values `>1`.
- Exhaustive 3-edge subsets of a 10-edge pool (`n'=4`: 220 clusters × 10 α = 2,200) and 4-edge subsets of an 8-edge pool (70×13=910): maximum `1`, zero `>1`.
- Structured multi-edge families: star2 `(24,24)=0.9999999944`, star3 `(16,16,16)=0.999999999996`, star4 `(1,1,1,1)=1044495/1049536`, square4 `19/22`; all `<1`.

No counterexample to `R_coh≤n'^3` was found; the global `C=1` theorem remains a proof sketch with this certified finite support.

## 3. Exact aligned-pair table and errata

At transverse coarse displacement `(0,1,0,0)`, exact `R_coh(He_aHe_b)/n'^3` for `n'=4,6,8`:

| `α` | `n'=4` | `n'=6` | `n'=8` |
|---|---|---|---|
| `(1,1)` | `1/11` | `4/21` | `9/34` |
| `(2,2)` | `55/111` | `92/189` | `143/282` |
| `(3,3)` | `73/137` | `100/219` | `951/2170` |
| `(1,2)` | `11/35` | `8/21` | `43/98` |

The `(1,1)` row matches the corrected pair formula; `(2,2)` and `(3,3)` and `(1,2)` refute printed values `13/37,20/63,95/282`; `415/959,508/1533,663/2170`; and `1/5,16/63,31/98` respectively. The `(2,2)` `n'=4` value follows directly from the basis sum `Num=3520`, `Den=111`. The `C=2` formula (`1/9` at `n'=4`) and `10/9` pair formula are also refuted.

## 4. Seam offsets, Wilson `V_2`, weighted coherence, transport

- Fixed-cube cross-offset row `T_full=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`); per-offset `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15` (`1,65,369,1105,2465,4641` at `n'=2,4,6,8,10,12`); `16R_w≤T_full`. Raw union `(2n'−1)^4−(2n'−4)^4` gives `81,2145` and is not the fixed-cube row.
- Wilson `V_2`: `R^{(2)}/n'^3=1−(n'−1)/[n'(2n'−1)]<1→1` (values `25/28,113/120,481/496,8065/8128,130561/130816` at `n'=4,8,16,64,256`); `A_0=(n'+1)(n'+3)/n'^2→1`, weighted quotient `q_2=N_2/(n'^6A_0)→1/64` (not `1/16`).
- Weighted coherence chain `W/τ≤W/c_0^{vol}≤n'^2κ≤α_D W≤αW` verified with sharp scalar witnesses S1 (`A=1,C=1/n',D=1/n'^2`: `W=1,κ=1,α_D=n'^2`) and S2 (`A=1,C=1,D=n'^2`: `W=n'^2,κ=1/n'^2,τ=n'^2`). Uniform `R_coh≤C n'^3` plus `α_D≤α_0` gives `κ≤α_0C/n'` (`=α_0C/(2n_{j-1})` when `n'=2n_{j-1}`), the sharp conditional transport cost to M2 (`K_2=α_0C/2`); it is not a Wilson proof.
- Dense reflection-positive common-mode Gaussian: `R_coh=3M(N−V)/(3N−V)` (`720/47` at `N=16,V=1,M=16`), on a fixed-aspect 4D torus `R_coh/n'^3~(180/47)n'→∞`; isolates common-mode elimination, not a Wilson counterexample.

**Status labels:** finite/collinear identities `PROVED`; global product-Gaussian `C_*=1` and actual Wilson all-`g` bounds `OPEN` with proof gap `PROOF SKETCH WITH GAPS`; cited wrong constants `COUNTEREXAMPLE`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
