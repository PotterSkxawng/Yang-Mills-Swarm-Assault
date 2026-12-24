# Adversarial audit: trajectory-sharp UV transfer, critical exponent ν>2, sharp n0, and the conditional UV-OS frontier

## Integrator card

| Field | Content |
|---|---|
| Exact claims | (1) `COUNTEREXAMPLE/ERRATUM`: the all-pairs terminal-`h` trajectory threshold `D'/h≤R1(β), ρ/h≤R2(β)` is false for intermediate pairs `0≤m<n≤N`; exact witness `A=1,E=2,β=1/10,γ=1/5,h=29`, `u=(31,51/2,29)`. (2) `PROVED` (band-class algebra): repaired sharp all-pairs criterion `D'/(h−ρ)≤R1(β)` with `ρ=max(0,2E−A/2)`, necessity and sufficiency. (3) `ERRATUM`: two proof/naming errors and one UV-class necessity gap in the sharp comparison theorem. (4) `SURVIVES`: critical exponent `ν>2` (sharp, `ν=2` logarithmic), `κ=6` algebraic suffices, sharp `n0=⌈8E/A_L⌉` witness, negative last-increment counterexample, conditional step-invariance closure. (5) `SURVIVES WITH ERRATUM`/frontier qualification: the conditional UV-OS/existence chain is non-circular on its stated graph but its `{BAL,R47}` frontier hides named sub-premises. |
| Scope | Exact rational band-system algebra and finite arithmetic only. **No actual 4D SU(2) Wilson theorem, construction, or mass-gap claim.** Actual Wilson existence/UV-OS/gap remains `OPEN`. |
| Constants | `R1(β)=β(2+β)`, `R2(β)=1−(1+β)^{−2}`, `D'=3A_L/2+2E`, `ρ=(2E−A_L/2)_+`, `h_1=γ^{−2}+2E`; witness `(A_L,E,β,γ,h)=(1,2,1/10,1/5,29)`, `D'=11/2`, `ρ=7/2`, `h−ρ=51/2`; repaired ratio `11/51>21/100=R1`; contrast `D'/h=11/58≤21/100`, `ρ/h=7/58≤21/121`. |
| Files | `checks.py`, `checks.log` (33 PASS / 0 FAIL, pure Python stdlib, exact `Fraction` arithmetic). |
| One-line public summary | Hostile audit refutes an all-pairs trajectory-sharp UV-transfer threshold with an exact band witness, proves its sharp replacement `D'/(h−ρ)≤R1`, confirms the `ν>2`/`n0` locks, and flags an over-compressed conditional-existence frontier. |
| Opening exploited | C18 chief synthesis Theorems A-C; C18 P1 trajectory-sharp theorem and last-window counterexample; C18 B2 consumer DAG/frontier; C18 F1 formalization core. |
| Ledger item moved | C13-L4: trajectory threshold corrected (all-pairs criterion proved sharp; inherited necessity/presentation errata fixed; ν>2, n0 and last-window results survive). C13-L1: conditional chain survives but frontier `{BAL,R47}` is not a complete audit frontier without the hidden Smith §4.5/§5-11 and (B5)/(B6) sub-premises. |

## 0. Opening → result → ledger change

The C18 campaign left three load-bearing algebraic claims in C13-L4 - a sharp band comparison criterion, a trajectory-sharp terminal-`h` strengthening, and sharp `ν>2`/`n0` thresholds - and one conditional existence frontier for C13-L1. Re-deriving the quantifiers from the band axioms produces an exact counterexample to the all-pairs terminal-`h` strengthening, a repaired sharp criterion, two errata in the comparison proof, and a frontier qualification for C13-L1. The `ν>2`, sharp `n0`, last-window and conditional-closure claims survive unchanged.

## 1. C13-L4: refutation of the all-pairs terminal-`h` trajectory theorem

Let `A_L>0`, `E≥0`, `D'=3A_L/2+2E`, `ρ=(2E−A_L/2)_+`, `0<β≤1/7`, `R1=(1+β)^2−1`, `R2=1−(1+β)^{−2}`, `h≥h_1=γ^{−2}+2E`. An admitted band history has `u_N=h`, `u_j≥γ^{−2}`, and for all `0≤m<n≤N` with `t=n−m`:
`A_L t/2−2E ≤ u_m−u_n ≤ 3A_L t/2+2E` (B), where `g_j^2=u_j^{−1}`.

The C18 P1 trajectory report states that the terminal-`h` conditions
`D'/h ≤ R1(β)`, `ρ/h ≤ R2(β)`, `(g^2+C_{κ_*})g^4≤θ_B` (with `g^2=1/h`)
imply both comparisons `g_n≤(1+β)√t g_m` and `g_m≤(1+β)g_n` for **all** `0≤m<n≤N`.

**Theorem (counterexample; `COUNTEREXAMPLE`).** This all-pairs statement is false. Take `A_L=1`, `E=2`, `β=1/10`, `γ=1/5`, `h=29`, `N=2`, and `u=(31,51/2,29)`.
- `h=29=h_1=γ^{−2}+2E`, `min u_j=51/2≥γ^{−2}=25`, `u_N=h=29`.
- All band inequalities hold exactly: pair differences are `u_0−u_1=11/2=D'` (upper equality), `u_1−u_2=−7/2=−ρ` (lower equality), `u_0−u_2=2` inside `[−3,7]`.
- All stated trajectory conditions hold: `D'=11/2`, `ρ=7/2`, `R1=21/100`, `R2=21/121`, `D'/h=11/58≤21/100`, `ρ/h=7/58≤21/121`, and `(1/29+16/3)/29^2=467/73167≤1`.
- Yet for `(m,n)=(0,1)`: `g_1^2/g_0^2=u_0/u_1=62/51>121/100=(1+β)^2`, so `g_1>(1+β)√1 g_0`.

The inequality survives for pairs with `n=N` (here `n=2`: all pairs ending at `N` pass), but not for intermediate later index `n<N`. The proof's error is setting `u_n=h` for arbitrary `n`; only `u_N=h`. Label: `COUNTEREXAMPLE` (band class), no claim about actual Wilson.

## 2. C13-L4: repaired sharp all-pairs criterion (`PROVED`, band class)

**Theorem (sharp all-pairs terminal-`h` threshold).** Under the admitted-history hypotheses above, both comparisons
`g_n≤(1+β)√t g_m` and `g_m≤(1+β)g_n` hold for every `0≤m<n≤N` **if and only if**
`D'/(h−ρ) ≤ R1(β)`. (When `ρ=0` this is `D'/h≤R1(β)`.)

**Proof (sufficiency).** For any `n≤N`: if `n=N`, `u_n=h≥h−ρ`; if `n<N`, applying (B) to `(n,N)` gives `u_n−u_N≥A_L(N−n)/2−2E≥A_L/2−2E=−ρ`, hence `u_n≥h−ρ`. Also `h−ρ>0` (`h−ρ≥γ^{−2}+A_L/2` if `ρ>0`, else `h>0`).
For `t=n−m≥1`, (B) gives `u_m−u_n≤3A_Lt/2+2E≤D't`, so
`g_n^2/g_m^2=u_m/u_n≤1+D't/u_n≤1+D't/(h−ρ)≤1+R1 t≤(1+β)^2 t`,
using `1+R1t≤(1+β)^2t` for `t≥1` (equality at `t=1`). Also `u_m−u_n≥A_Lt/2−2E≥−ρ`, so `u_n−u_m≤ρ`; then
`g_m^2/g_n^2=u_n/u_m=1+(u_n−u_m)/u_m≤1+ρ/(h−ρ)≤1+D'/(h−ρ)≤1+R1=(1+β)^2`,
where `ρ≤D'`. This yields both comparisons. ∎

**Proof (necessity/sharpness).** Assume `D'/(h−ρ)>R1`. If `ρ>0`, take `N=2` and
`u_2=h`, `u_1=h−ρ=h+A_L/2−2E`, `u_0=u_1+D'`. Then `u_1≥γ^{−2}+A_L/2`, all `u_j≥γ^{−2}`, and (B) holds for all three pairs: `(0,1)` difference `D'` (upper equality), `(1,2)` difference `−ρ=A_L/2−2E` (lower equality), `(0,2)` difference `D'−ρ=2A_L` inside `[A_L−2E,3A_L+4E]`. Pair `(0,1)` gives `g_1^2/g_0^2=u_0/u_1=1+D'/(h−ρ)>(1+β)^2`, violating `g_n≤(1+β)√t g_m`. If `ρ=0`, take `N=1`, `u_1=h`, `u_0=h+D'`; (B) holds with difference `D'` at upper equality, and `g_1^2/g_0^2=u_0/u_1=1+D'/h>(1+β)^2`. ∎

**Relation to inherited conditions.** `D'/(h−ρ)≤R1` implies both `D'/h≤R1` and `ρ/h≤R2`: the first is immediate since `h−ρ≤h`; the second follows from `ρ<D'` when `ρ>0`, giving `ρ/(h−ρ)<R1` and hence `ρ/h<R1/(1+R1)=R2`. The converse fails already at the counterexample (`11/58≤21/100` and `7/58≤21/121`, but `11/51>21/100`). Thus the P1 terminal conditions remain valid for pairs with `n=N`, and are strictly weaker than the sharp all-pairs criterion when `ρ>0`.

## 3. C13-L4: errata in the sharp band comparison theorem (C18 chief synthesis)

1. **Inverted ratio and swapped inequality label.** In the necessity/sharpness paragraph, the text writes `g_0^2/g_1^2=u_1/u_0=1+D'γ^2>(1+β)^2` and says "the first inequality in (A2) fails". Both are wrong. For the displayed history `u_1=γ^{−2}`, `u_0=γ^{−2}+D'`, the identity is
`g_1^2/g_0^2 = u_0/u_1 = 1+D'γ^2` (e.g. `A_L=1,E=2,γ=1/3,β=1/10`: `u=(29/2,9)`, `u_0/u_1=29/18=1+11/18`, whereas `u_1/u_0=18/29`). The failed inequality is `g_n≤(1+β)√t g_m` at `(m,n)=(0,1)`, which is the **second** inequality in the report's display (A2) but "first comparison" in the proof's naming inherited from Smith's display order; `g_m≤(1+β)g_n` holds. The theorem statement is unaffected; the printed proof and check label need the corrected ratio and consistent display order.
2. **UV-class necessity gap / invalid extension sentence.** The proof claims the witness can be extended with `+A_L/2` steps to reach `h≥h_1`. This is impossible when `N≥2`: the band applied to `(1,N)` forces `u_N≤γ^{−2}+2E−A_L(N−1)/2<h_1`, while `N=1` gives `h=u_1=γ^{−2}<h_1` for `E>0`. Equivalently, if `h≥h_1` and `E>0`, every index satisfies `u_n>γ^{−2}` (`n<N`: `u_n≥γ^{−2}+A_L/2`; `n=N`: `h≥γ^{−2}+2E`). Hence the witness lies only in the larger abstract class with unrestricted `h≥γ^{−2}`, not in the UV-admissible class `h≥h_1`.
3. **Consequence: `D'γ^2≤R1` is sufficient but not necessary in the UV class.** For `A_L=1,E=2,β=1/10,γ=1/5,h=30` (`≥h_1=29`), `D'γ^2=11/50>21/100=R1` fails (A1), yet the repaired criterion holds: `D'/(h−ρ)=11/53≤21/100`. Our exact grid over all admissible `N=2` histories at `h=30` confirms both comparisons (max `u_m/(t u_n)=64/53` and max `u_n/u_m=60/53`, both `≤121/100`). So "necessary and sufficient on the band class" is true only for the stated unrestricted-`h` class; on the UV-admissible class the sharp criterion is `D'/(h−ρ)≤R1`.

## 4. C13-L4: claims that survive

- **Critical exponent `ν>2` (`PROVED`).** For `ν>2`, `∑_{j≤n}g_j^ν≤g_n^ν+C_ν g_n^{ν−2}`, `C_ν=2^{ν/2+1}/(A_L(ν−2))`; for `ν=2` the lower-band history `u_{N−m}=h+A_L m/2−2E` is admissible (`A_L=1,E=1/8,h=10,γ=1/3`) and `∑g_j^2~ (2/A_L)log N` diverges (sampled ratio `13.77790` vs `13.81551` for `N` from `10^3` to `10^6`); for `ν<2` divergence is power-like. The exact algebraic bound `(γ^2+C_ν)γ^4 g_n^{ν−6}` is uniform for `ν≥6`; at `κ=6`, `C_6=4` and the exact check on the sharp-window witness gives `∑u_j^{−3}=0.04812≤17/64=(γ^2+C_6)γ^4`. So `κ_*≥7` is sufficient but not algebraically sharp; `ν>2` is the exact threshold.
- **Sharp `n0` window threshold (`PROVED` + `COUNTEREXAMPLE`).** For `n0=⌈8E/A_L⌉`, the lower-band history `u_{N−m}=h+A_Lm/2−2E` violates the lower window inequality for `m<n0` and saturates at `m=8E/A_L`. The exact witness `A_L=E=1,γ=1/2,N=10,h=6`, `u=(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)` is admissible, fails for `m=1..7` and attains equality at `m=8`. The threshold cannot be lowered from the band alone.
- **Last-window negative increment (`COUNTEREXAMPLE`) and conditional closure (`PROVED-CONDITIONAL`).** The trajectory `A=E=1,N=10`, `b=(1^8,2,−1)`, `B_n` within `E=1` of `nA`, `ε=0`, `u_j=h+B_N−B_j` gives `u_9=19<u_10=20` and full band, so the lower half of (0.31) fails on the last window without an extra sign input. Under step-independence `b_j≡b`, DS2 forces `b=A_L`, DS1 gives increment `≥A_L/2>0`, and the all-window lower bound follows. The conditional premise remains `PROVED-CONDITIONAL`; actual Wilson instantiation is `OPEN`.

## 5. C13-L1: conditional UV-OS/existence frontier audit

The conditional consumer chain survives as `PROVED-CONDITIONAL`: the 36-node graph is acyclic and `E`, `(I1)`, `(I2)` are not ancestors of the existence core `OS_BASE`; `E_±` reaches only the extensive-density node; external and model-class nodes have no path to a Wilson conclusion. No actual-Wilson existence, uniqueness, E1/E4, Wightman, sharp-time or mass-gap conclusion is obtained.

**Frontier erratum (over-compressed premise set).** The consumer contract records `OS_BASE` with exact source frontier `{BAL,R47}` where `BAL` is treated as the printed `(B1)-(B6)` package. The chief synthesis's conditional theorem explicitly assumes additionally (3) Smith's finite-dimensional/complex analysis and §4.5 one-loop chain (Lean `HeadInput.lh7` identification only partial) and (4) `(B5)/(B6)` readings and Sections 5-11 estimates. Its own source table lists `(B5)/(B6)` as not line-audited (`OPEN` at line-audit level), `R47` as `PROOF SKETCH WITH GAPS`, and B3(b) as reconstructed (`PROVED-CONDITIONAL`), not verbatim. Therefore `{BAL,R47}` is a valid high-level summary only if `BAL` is expanded to include these audited sub-premises; as a human-audited frontier it hides open line-audit obligations. The repaired formulation is `OS_BASE` conditional on `BAL_print + {B5,B6}_reading + SMITH_§4.5 + SMITH_§5-11 + R47`, with the first four not fully line-audited. This lowers no existing theorem (the chain was already conditional) but prevents reading `{BAL,R47}` as an unconditional or fully audited frontier. Actual 4D SU(2) Wilson existence and mass gap remain `OPEN`.

## 6. Reproduction and ledger change

`python3 checks.py > checks.log` runs pure Python 3 stdlib with exact `Fraction` arithmetic and logs **33 PASS / 0 FAIL**:
- §A: counterexample history, band, P1 conditions, failed pair `(0,1)`, surviving terminal pairs.
- §B: repaired criterion, implication grid, sharpness histories for `ρ>0` and `ρ=0`, algebraic bound, `h=30` exact grid showing A1 non-necessity.
- §C: comparison-proof ratio erratum, violated-inequality mislabel, `h=9<h_1=13`, impossibility of extending to `h≥h_1`.
- §D: surviving `ν>2`/`ν=2`, `κ=6`, `n0` witness, last-window witness, conditional-closure algebra.
- §E: C13-L1 frontier textual consistency.

Ledger status changes: **C13-L4** trajectory threshold corrected and proved sharp (`D'/(h−ρ)≤R1`); inherited comparison-proof errata recorded; `ν>2`, sharp `n0`, last-window counterexample and conditional closure confirmed; actual-Wilson instantiation remains `OPEN`. **C13-L1** conditional consumer chain survives with expanded frontier qualification; actual-Wilson UV-OS/existence/mass gap remains `OPEN`.

## 7. Files

- `REPORT.md` - this audit.
- `checks.py` - exact reproducible checks.
- `checks.log` - 33 PASS / 0 FAIL output.

Credits: internal seed claims are cited by report/theorem position rather than copied; no external unlicensed material used. External mathematical background (Bałaban/Smith print locks) remains credited in the campaign seeds.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
