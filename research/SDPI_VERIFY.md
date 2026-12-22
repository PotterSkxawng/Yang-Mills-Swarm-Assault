# SDPI_VERIFY - Hostile verification of report δ/β scaling, trial vectors, and Gram closure

**Work dir:** `[internal archive]`
**Method:** independent exact arithmetic in `Q(√5,i)` with `Fraction` (no report code imported, no floats in any Haar check), independent 4D cube/plaquette enumeration, exact rational formulas. Log: `verify.log`; script `verify.py` + `exact_su2.py` + `enum_geom.py`. **0 assertions failed.**

Labels: `VERIFIED` (independently reproduced exact), `MISMATCH` (wrong numeric/statement, not central), `ERROR` (invalid inference or factor), `PROOF SKETCH` (not established here).

---

## 0. Bottom line (exact valid scaling/constants and scope)

1. **`δ²` trial-vector scaling is `VERIFIED`: `β_W²/n⁴ + β_W⁴/n²`, not `β_W⁴/n`.**
   - Odd (`s`-odd) channel, order `β_W`: the exact vector `V₁ = n'^{-4}∑_x Q_{1,x}` for the single coarse plaquette `g=χ_{1/2}(V_{∂[0,2]^2})` has
     \[
     \|V_1\|^2=\frac{7n^2+2}{256\,n^6}=\frac{7}{256\,n^4}+\frac{1}{128\,n^6}
     \qquad\Longrightarrow\qquad [\beta_W^2]\delta_{\rm trial}^2=\frac{7}{256}\frac{\beta_W^2}{n^4}(1+O(n^{-2})).
     \]
     **EXACT all `n`** (12-loop multiplicity proof below).
   - Even (`s`-even) channel, order `β_W²`: leading `O(n'^3)` families give four 6-link residual loops `h_L,h_R,h_B,h_T`, each with coefficient `1/16` in `Q_2` and total multiplicity `n'^2(n'-1)`; their sum gives
     \[
     \|V_2^{\rm lead}\|^2=\frac{(2n-1)^2}{1024\,n^4}
     =\frac{1}{256\,n^2}-\frac{1}{256\,n^3}+\frac{1}{1024\,n^4}
     \qquad\Longrightarrow\qquad [\beta_W^4]\delta_{\rm even}^2=\frac{1}{256}\frac{\beta_W^4}{n^2}(1+O(1/n)).
     \]
     **Leading `1/256` and `n^{-2}` VERIFIED.** The `n^{-3}` term is **not** the full `V_2` norm: subleading `k=3` cube/pair families contribute the **same** loops `h_R,h_T` with multiplicity `4n^2=n'^2` each; the full odd-6 norm is
     \[
     \|V_2^{\rm odd6}\|^2=\frac{1}{256n^2}-\frac{1}{512n^3}+\frac{1}{2048n^4}
     \]
     (other residual loops only enter at `O(n^{-4})`). Thus the *leading* `1/(256n²)` is right; report's printed `−1/(256n³)` and its claim that all `O(n'^2)` families contribute only `O(n'^{-4})` to `‖V_2‖²` are `MISMATCH` (missing cross terms).
   - Hence the exact trial-vector leading law is
     \[
     \boxed{\ \delta_{\rm trial}^2=\Big(\frac{7}{256}\frac{\beta_W^2}{n^4}
       +\frac{1}{256}\frac{\beta_W^4}{n^2}\Big)\big(1+O(1/n)\big)
       +O(\beta_W^6/n^2)\ }
     \]
     with **leading constants `7/256` (odd) and `1/256` (even)**; these are **trial-vector** constants, not proved operator-norm constants. The all-`f` upper bound `δ²=O(β_W²/n⁴+β_W⁴/n²)` remains `PROOF SKETCH`; the lower bound from `g` is exact up to the `(1+O(1/n))` normalization prefactors.
2. **`β` at order `β_W²` `VERIFIED` (correcting report):**
   \[
   T_2(n)=\frac{5n+4}{64n^3}=\frac{5}{64n^2}+\frac{1}{16n^3},\qquad
   R_B(n,\beta_W)=1-\frac{3}{(2n+1)(2n+3)}
   +\beta_W^2\frac{(n+2)(5n+4)}{4(2n+1)^2(2n+3)^2}+O(\beta_W^4).
   \]
   Crossing `√(12(2n+1)(2n+3)/[(n+2)(5n+4)])`: `2.7386` (`n=2`) → `√(48/5)=3.0984` (`n→∞`). report `|I|=2` weight `1/64` is indeed a factor-4 `ERROR`; old crossing `2.898→3.361`.
   **`β−1` has no `n`-independent `O(β_W^4)` part**: `VERIFIED` for the single-coarse-plaquette trial counting argument only at the structural level (`T_4=O(1/n)`); full all-`f` and sign/value of the `O(1/n)` coefficient are `PROOF SKETCH`/OPEN.
3. **report reconciliation - no real conflict on `δ`; report's global `O(β_W^4)` claim is an overgeneralization (`MISMATCH`/`ERROR` scope).**
   - report tested the specific `s`-even pair `h=rect(2,3)` and a long-loop bump. Its exact result `E'_2(g,h)=E'_2(g,Πh)=35/256` (`n=2`), `7/64` (`n=3`) is `VERIFIED` (equals `(1/16)E'_0(g,g)`, since `[β²]μ(gh)=1/16` and `E'_0(g,g)=N_touch(g)/n'^4`). But `h=rect(2,3)` has **zero overlap with every residual loop of `Q_2`**, so it is orthogonal to `V₂`; its vertical part happens to have zero `O(β_W²)` projected cross. That does **not** imply the even projected cross starts at `O(β_W^4)`.
   - report's `V₂` is the exact counterexample: on `h_R,h_T` and `h_L,h_B` the projected cross is nonzero at `O(β_W²)`:
     \[
     \langle T_{\rm cv}^{(2)}g,\chi_{h_R}\rangle=-\frac{1}{16n'},\qquad
     \langle T_{\rm cv}^{(2)}g,\chi_{h_L}\rangle=-\frac{n'-1}{16n'^2},
     \]
     with `‖V₂‖²~1/(256n²)`. The raw `1/4` integral and `E'_2(g,h_rect23)` statement are correct for that pair; report simply did not test the `h_i` directions (and did not compute the odd sector).
   - Odd sector: report's `V₁` is `s`-odd, starts at `O(β_W)`, and is nonzero (`7/256`); report did not compute it (`"odd sector OPEN"`).
   - Parity: `V₁` is `s`-odd, `V₂` `s`-even; in `‖T_cv g‖²_{μ_β}` the `β_W³` coefficient is `2⟨V₁,V₂⟩_0 + ∫V₁²ρ₁ = 0+0` by `s`-parity (`VERIFIED`). So even and odd sectors add at `β_W²` and `β_W⁴`; no cancellation.
4. **Gram closure: report §6 contains a logical `ERROR` in direction; the viable closure is only conditional on unproved upper bounds.** report uses the **lower** trial bound `α≥R_A` to write `C_A^0−α ≤ C_A^0−R_A` (an upper bound on the available margin), compares it with `δ²`, and concludes Gram holds. Gram requires the opposite: **upper** bounds `α≤C_A^0−m` and `β≤1+K/n` (or `β−1≤Aβ_W⁴/n+…`). Neither is proved for all `f` at strong coupling (`α` upper at `O(β_W⁴)` OPEN; `β` upper all-`f` PROOF SKETCH; both fail along intermediate non-Wilson tower laws). Consequences:
   - `C_A^0=1` cannot have a uniform margin since `α(0)≥n/(n+1)→1` (report obstruction `VERIFIED`); proving direct Gram at `C_A^0=1` would need an explicit upper `α≤1−c/n`, not available.
   - Conditional on bounds `α≤C_A^0−m` (`m>0`), `β−1≤Aβ_W⁴/n+B(1+β_W²)/n²`, and `δ²≤β_W² 7/(256n⁴)+β_W⁴/(256n²)+…`, Gram holds at large `n` for fixed `K>Aβ_W⁴` (if `A≤0`, any fixed `K>0`). report's `"any fixed K>0"` and `Kmin~β_W⁴/(mn)→0` implicitly set `A=0`, which is not proved (unknown `T_4` coefficient); if `A>0`, `K_min` has floor `Aβ_W⁴`.
   - At `C_A^0=1` under the extra upper bound `1−α≥c/n`, Gram would need `K>(A+1/256)β_W⁴+O(1/n)`; report's `K>(1/256)β_W⁴` omits `A` and the missing `α` upper bound. report's repeated premise `β≥1` is false (`β(0)=1` is a supremum, not a pointwise lower bound; report C1 `VERIFIED`).
   - Dyadic summability `∏(1+K/n_j)≤exp(2K/n_0)` is algebraically correct **if** the single-step upper bounds and fixed `K` are supplied; Gram/DL still does not supply the missing intermediate-tower/weak-coupling estimates.

---

## 1. Exact 120-element 11-design and integrals - `VERIFIED`

- `exact_su2.py` constructs the 120 unit icosians in `Q(√5)^4`, verifies exact closure, inverses, norms, `SU(2)` matrix relations, and exact moments. `E_{2I}[(Tr U)^k]` equals Haar Catalan/0 for `k≤11`; `k=12` is **exactly `133`** vs Haar `132`, so design strength is exactly 11. Every integral used at order `β_W⁴` has link degree `≤6≤11`, hence exact.
- Exact integrals reproduced (`Q(√5,i)` Fractions):
  `∫χ_p²=1`, `∫χ_g²=1`, `∫χ_g²χ_p²=1`, `∫χ_g∏_4χ_p=1/8`, `∫χ_g²∏_4χ_p=0`,
  `∫χ_gχ_{h0}χ_q=1/2` (`q` = face with `h0=gΔq`), `∫χ_gχ_{h0}²=0`,
  `∫χ_gχ_pχ_qχ_{h_R}=1/4`, `∫χ_gχ_{p23a}χ_{p23b}χ_{h23}=1/4`,
  `∫χ_gχ_qχ_{\rm res}=1/2` for the `|I|=2` corner cube, `∫χ_{h_L}χ_{h_R}=0`, `∫χ_{h_L}²=1`.
- Conditional expectations for representative order-`β²` families (`k=2,3,4`; all 8 signatures, exact for `I0,I1`, exact `I2=0` on 4 signatures, `I3=1/2` on `k=2 h_B` and `k=3 h_R`; float 120-design `I4=0` confirms `χ_2` coefficient): `I0=0, I1=1/4, I2=0, I3=1/2`, hence `E_0[χ_gχ_pχ_q|out]=(1/4)χ_{1/2}(h_i)` as a class function of the single residual loop `h_i`; `Q_2` coefficient `(1/4)(1/4)=1/16`. `∫χ_gχ_pχ_q=0`; extra test loop `p` gives 0, consistent with no dependence on shared exterior edges after fusion.

## 2. Odd channel `V₁` and cube count `T₂` - exact all-`n`

For the 8-link loop `g=∂[0,2]²` and cube side `n'=2n`, independent enumeration gives:
- cube counts: `5n'^2=20n²` cubes with nonzero `Q_{1,x}`; type counts `|I|=1,nq=1:4(n'-1)²`, `nq=2:8(n'-1)`, `nq=3:4`; `|I|=2,nq=1:n'^2`. Sum `S_{Q1}=16n(n+1)`, `S_{Q2}=4n²`.
- Every nonzero `Q_{1,x}` term is `(1/4)χ_{1/2}(L)` for a simple residual loop `L=gΔq`; within a cube distinct terms are orthogonal. All 12 distinct loops: **8 loops of length 10 with multiplicity `2n`; 3 loops of length 8 with multiplicity `4n²`; 1 loop of length 8 with multiplicity `8n²`** (verified `n=2..5`; pattern gives all-`n` identity).
  \[
  \sum_L m_L^2=8(2n)^2+3(4n^2)^2+(8n^2)^2=112n^4+32n^2=16(7n^4+2n^2),
  \]
  hence `‖∑_xQ_{1,x}‖²=(1/16)∑m_L²=7n⁴+2n²` and `‖V₁‖²=(7n²+2)/(256n⁶)` **exactly for all `n`**.
- `T₂=(S_{Q1}+S_{Q2})/(16 n'^4)=(5n+4)/(64n³)` **exact all `n`** (enumeration `n=2..5` matches). The `|I|=2` term has norm² `1/16`: exact full integral `∫χ_gχ_qχ_res=1/2` gives `E_0=(1/2)χ_res`, `Q=(1/2)E_0=(1/4)χ_res`, norm² `1/16`. report weight `1/64` is `ERROR`; report `1/16` correction `VERIFIED`.
- `s`-parity: all 12 `Q₁` loops have `∏s_e=−1` (`s`-odd); all `h_i` loops have `∏s_e=+1` (`s`-even). `VERIFIED`.

## 3. Even channel `V₂`, subleading correction, and `β` table

- Leading `O(n'^3)` pairs: `k=4` count `2n'^2(n'-2)`, `k=2` count `2n'^3`; residual loops each `h_i` total leading multiplicity `n'^2(n'-1)` (verified `n=2,3,4`: counts `64,288,768` and `128,432,1024`). Leading-family norm² `=(n'-1)²/(64n'^4)=(2n-1)²/(1024n⁴)`; leading asymptotic `1/(256n²)` `VERIFIED`.
- **`MISMATCH` in report §4.1/§4.2:** `k=3` pairs (residual odd-6 loops) also exist: total `8n²=2n'^2`, split `4n²=n'^2` each on `h_R,h_T`, with the same conditional coefficient `1/4` (`I0=0,I1=1/4,I2=0,I3=1/2` exact). Thus full odd-6 multiplicities are `h_L=h_B=n'^2(n'-1)`, `h_R=h_T=n'^3`; full odd-6 norm² `=[(n'-1)²+n'^2]/(128n'^4)=1/(256n²)-1/(512n³)+1/(2048n⁴)`. Other loops (length 10/12 and nonplanar) contribute only `O(n^{-4})`, but the `k=3` cross term is `O(n^{-3})` and changes the coefficient. report's statement "all other cubes … contribute only `O(n'^{-4})` to `‖V₂‖²`" is false; its leading constant/scaling is unaffected.
- `k=4` text typo: “h_R and one of `{h_L,h_T}`” should be `h_R` and `h_T` only (table itself is right).
- `R_B` rational table reproduced: `n=2: R0=32/35, c2=2/175, β_cross=2.7386`; `n=4: 32/33, 4/1089, 2.8723`; `n=8: 320/323, 110/104329, 2.9680`; `n=16: 384/385, 6/21175, 3.0277`; `n=64: 5632/5633, 594/31730689, 3.0795`; limits `√(48/5)`, old `√(192/17)`.
- **`MISMATCH` (doc typos) in `SDPI_DELTA_SCALING.md` table:** `n=16` row says `R0=1−3/1121=0.997324`; exact denominator `33·35=1155`, `R0=1−1/385=0.9974026`. `n=64` row says `1−3/16641=0.9998197`; exact `129·131=16899`, `R0=0.9998225`. The CSV `table_beta_trial.csv` has the correct `R0` values.
- `β−1` `O(β_W⁴)`: containing-cube argument for zero `O(1)` `T_4` and `T_4=O(1/n)` is plausible but `PROOF SKETCH` (not independently computed); report's `T_4` sign/value remains OPEN. report `β≥1` premise false (`β(0)=1` supremum, local trials `<1`).

## 4. report reconciliation (definitions, trial vectors, `n`-dependence)

- **Unprojected vs projected:** `[β²]μ_β(gh)=1/16` is the raw connected correlation (exact integral `1/4` times pair coefficient `1/4`). The cube form `E'_β(g,h)` equals `E'_β(g,Π_βh)+⟨T_cv g,h_⊥⟩`; raw `μ(gh)` contains both coarse projection and vertical leakage. For `h=rect(2,3)`, the `1/16` term is entirely in `Π_β h=(β²/16)g+…`, giving `E'_2(g,h)=E'_2(g,Πh)= (1/16)E'_0(g,g)=35/256` at `n=2` and `7/64` at `n=3` - `VERIFIED`. Its vertical part has zero overlap with `V₂` because `h=rect(2,3)` is not any `Q₂` residual loop (checked n=2,3); so `E'_2(g,h_⊥)=0` for this pair. **report's inference that the projected even cross generally starts at `O(β_W^4)` is `ERROR` scope:** on `h_R/h_T/h_L/h_B` the projected cross is nonzero at `O(β_W²)` with exact coefficients above (`VERIFIED` by enumeration and exact `1/4` integrals); `h_i` have no `g` projection at order `β²` (`∫χ_gχ_{h_i}²=0`/edge parity), so their `E'_2(g,h_i)` is pure vertical cross.
- **Odd sector:** report's `V₁` (`s`-odd, `O(β_W)`, `‖V₁‖²=(7n²+2)/(256n⁶)`) is genuine projected cross at order `β_W`; report left it OPEN. Thus "projected cross starts at `O(β_W⁴)`" is false both for odd (`O(β)`) and even (`O(β²)` along `h_i`) sectors.
- **`n`-dependence:** odd `V₁`: `β_W²/n⁴`; even `V₂`: `β_W⁴/n²` (leading); `h_R` cross coefficient `−1/(16n')~−1/(32n)`, `h_L` `−(n'-1)/(16n'^2)~−1/(64n)`. Both larger than the old report `β_W⁴/n` once `β_W` small enough at fixed `n`, and smaller by `1/n` at fixed `β_W` as `n→∞`; `Θ(β_W⁴/n)` is `ERROR` (report withdrawn; report correctly withdraws it).
- **No conflict:** report's `E'_2(g,h)=E'_2(g,Πh)` for `h=rect(2,3)` and report's nonzero `V₂` on `h_i` are compatible; they use different vertical test vectors. The only corrections are report's global `O(β_W^4)` claim (scope) and report's subleading `n^{-3}`/`k=3` handling.

## 5. Exact log summary

`verify.log` (0 failures) records: design moments k=0..12; all exact integrals listed above; all 8 `Q₂` signatures' `I0,I1` and representative `I2,I3`; independent Q1/Q2 enumerations n=2..5 / n=2..4 with counts and loop multiplicities; parity signs; `V₂` leading vs full odd-6 norms; beta rational table and crossing limits; report pair values and overlap checks; Gram direction audit example.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
