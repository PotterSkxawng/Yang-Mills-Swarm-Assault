# report - Campaign C10 F2: independent reproducibility manifest and cross-A Gram audit

**Slot:** report (Campaign C10, Formalization/Reproducibility 2) · **Wave:** report

## 1. Deliverable

A self-contained, deterministic, pure-Python-3-stdlib reproduction of the Campaign C10 key computations and constants, plus an exact audit of the cross-`A` Gram gap in the product-Gaussian coherence proof. Runner: `src/reproduce.py` (reads no files, imports only `fractions`, `itertools`, `math`); captured log `logs/reproduce.log`: **65 PASS / 0 FAIL**, exit 0.

Run:
```sh
python3 src/reproduce.py > logs/reproduce.log
```
Dependencies: Python 3 standard library only (`fractions.Fraction`, `itertools.product`, `math`); no non-stdlib requirement; no missing runtime artifact. `MANIFEST.md` records hashes/roles. No sibling report or script is imported or executed, so this rerun is independent of earlier working reports workspace artifacts.

## 2. New exact finding: cross-`A` Gram formula certifies a gap in report/117

For the 4D product-Gaussian straight-path model, write `μ_A = 2^{-Σ_{e∈A} m_e}` for a cut set `A ⊆ supp(α)` and signs `σ` on `A`. Exact Wick evaluation gives, for all `A, A'` and signs `σ, σ'`,
```
<W_{A,σ}, W_{A',σ'}> = α! [ μ_{A∪A'} 1{σ=σ' on A∩A'} - μ_A μ_{A'} ].
```
This reduces to the sign-Gram identity `||W_{A,σ}||² = μ_A(1-μ_A) α!`, `<W_{A,σ},W_{A,σ'}> = -μ_A² α!` when `A=A'`, but it is **nonzero for nested overlapping cut sets**: for `α=(1,1)`, `A={e}`, `A'={e,f}` with matching signs on `e`, `<W_{e,+},W_{ef,(+,+)}> = α!/8 = 1/8`. Hence the claim "`A≠A' ⇒ <W_A,W_{A'}> = 0`" used in the earlier working reports sign-Gram proof of `R_coh ≤ n'^3` is false; their `C=1` proof is a `PROOF SKETCH WITH GAPS`, while their within-`A` Gram identities and single-edge formulas remain valid. The product-Gaussian sharp constant therefore remains `OPEN` in `[1,2]` (lower bound 1 from collinear pairs; upper bound `2n'^3` from the monomial-support argument).

## 3. Certified full-Gram `R_coh(He_α)/n'^3` table (exact Fractions)

Using the full Gram above and exact 4D cube-anchor enumeration on no-wrap tori (`n'=4`: `n=2,L=8`; `n'=6`: `n=3,L=10`), `src/reproduce.py` certifies:

| support / `α` | `n'=4` | `n'=6` |
|---|---:|---:|
| single edge `He_2` | `2/3` | `2/3` |
| transverse adjacent pair `(1,1)` | `1/11` | `4/21` |
| collinear adjacent pair `(1,1)` | `1` | `1` |
| perpendicular same-base pair `(1,1)` | `99/140` | `27/34` |
| 3-edge L-shape `(1,1,1)` | `23/28` | `89/102` |

All certified entries satisfy `R_coh ≤ n'^3`; none exceeds 1. The aligned transverse formula `2(1-2/n')²/(3+10/n')` reproduces `1/11, 4/21, 9/34` at `n'=4,6,8` and confirms the report `C=2` formula is refuted. Exploratory `n'=4` searches over random/structured multi-edge supports and multiplicities found maximum ratios approaching 1 (e.g. four-edge star all `m=3` near `0.99998`) but no value above 1; this is search evidence only, not a proof of the uniform bound.

## 4. Other campaign constants independently re-verified

- **Dense reflection-positive common-mode Gaussian:** `R_coh = 3M(N−V)/(3N−V)`; `(N,V,M)=(16,1,16) ⇒ 720/47`; fixed-aspect coefficient `45/47`.
- **Wilson `V_2`:** `R_coh^{(2)} = n'^2(2n'^2−2n'+1)/(2n'−1) < n'^3`, ratio `25/28` (`n'=4`), `113/120` (`n'=8`), `2095105/2096128` (`n'=1024`); `A_0=(n'+1)(n'+3)/n'^2`; `N_2/n'^6 < 1/64` with limit `1/64`.
- **Seam row sums:** `T_full = 64n'^3 − 216n'^2 + 248n' − 97` gives `47, 1535, 7439, 20831, 44783` at `n'=2,4,6,8,10`; raw union at `n'=4` is `2145 ≠ 1535`; `R_w(4)=65 = 4n'^3−18n'^2+28n'−15`.
- **Weighted/fibre algebra:** `A_0` bounds and the consumer inequality `R_coh ≤ C n'^3` with finite fibre margin `α_D` gives `κ ≤ α_D C/n'` (rational sample check `7/12`).

## 5. Labels

`PROVED` (exact finite Gram formula and exact certified ratios/constants); `COUNTEREXAMPLE` (to the cross-`A` orthogonality step in the report/117 proof); `OPEN` (product-Gaussian sharp constant in `[1,2]`; actual 4D SU(2) Wilson all-`g`/all-order `R_coh ≤ C n'^3`; no Clay claim).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
