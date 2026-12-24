# UV-OS transfer: trajectory-sharp UV stability and exact last-window obstruction to the Balaban-Smith coupling reading

**Role:** Campaign C18, P1 Proof/Breach 1 · **Date:** 2026-12-23
**Reply limit:** final response <=12 lines.
**Labels:** `PROVED`; `PROVED-CONDITIONAL`; `COUNTEREXAMPLE`; `OPEN`.
**Repro:** `python3 checks.py > checks.log` → **28 PASS / 0 FAIL** (pure stdlib, deterministic, `Fraction` arithmetic, no file reads).

## 0. Result card

| Item | Label | Result |
|---|---|---|
| UV-transfer comparisons | `PROVED` | Smith Prop. 4.30/(4.28) universal conditions are sufficient, not sharp. Replacing the admitted-history ceiling `γ²` by the actual terminal `g_N²=1/h` and the trivial lower gap `2E` by the band gap `ρ=max(0,2E−A/2)` gives strictly weaker thresholds `D'/h≤R1`, `ρ/h≤R2`, sharp within band data. Exact rational witnesses W_1/W_2 prove strict dominance. |
| Sharpness within band data | `PROVED` | If either threshold fails, a two-point rational history satisfies every printed band inequality and violates the corresponding comparison. The sharpening is optimal for band-only reasoning. |
| Last-window lower half of Balaban (0.31) | `COUNTEREXAMPLE` | Smith Remark 4.7 leaves the lower half of (0.31) on the last `n_0` steps unproved. It is not implied by the listed surrogates: rational trajectory `A=E=1,N=10,b=(1,…,1,2,−1)`, zero DS1 deviation, satisfies DS1, DS2, all band inequalities and admissibility, yet `u_9−u_10=−1<0`. The lower half fails for every `c>0`. |
| Conditional closure | `PROVED-CONDITIONAL` | If `b_j` is step-independent (`b_j=b`), DS2 `|B_n−nA|≤E` for all `n>0` forces `b=A=c_G log L`; then DS1 with `C_1φ(γ)≤A/2` gives `\mathcal B_{j+1}≥A/2>0` for every admitted history. Every window then has `u_k−u_n≥(A/2)(n−k)`, closing the obstruction. If `b_j` depends on `j`, the counterexample proves an extra input (terminal-increment positivity or lower bound on `b_j`) is genuinely missing. |
| Exact replications | `PROVED` (finite arithmetic) | `R1=15/49`, `R2=15/64` at `β_B=1/7`; `C_{8,A=1}=16/3`; W_1/W_2 exact fractions; `E_±` extensive endpoint factor `2192 S^4(1+e^{20})=1.7016×10^{13}·(1/(1096 S^4))` at `S=2,h=e^{20}`. |
| Actual 4D SU(2) Wilson continuum/mass gap | `OPEN` | No Clay input closed. `(I1)`, `(I2)`, Hypothesis 10.16 (`E`), remaining Remark 4.7 source reading and the step-independence/positivity datum are not proved here. |

## 1. Setup and exact band (`PROVED`)

Let `A:=c_G log L>0`, `E≥0` the one-loop transient of Smith Theorem 3.34 (`|B_n−nA|≤E`, `B_n=∑_{j<n}b_j`), `φ(g)=g²(1+log(1/g))^{20}`. Along an admitted history `g_j≤γ≤e^{−10}` and Smith's equation (3.11) gives `C_1φ(γ)≤A/2`; DS1 gives

`\mathcal B_{j+1}=b_j+ε_j`, `|ε_j|≤C_1φ(g_j)≤A/2`. (1)

Set `D'=3A/2+2E`, `ρ=max(0,2E−A/2)`. Summing (1) gives for `0≤k≤n`:
`(A/2)(n−k)−2E ≤ u_k−u_n ≤ (3A/2)(n−k)+2E`, `|u_{k+1}−u_k|≤D'`, and `u_k≥(u_n+A(n−k))/2`; the last uses `u_n≥γ^{−2}≥4E` (from `4Eγ²≤1`), so `u_n−2E≥u_n/2`.

## 2. Trajectory-sharp UV-stability theorem (`PROVED`)

Let `h≥h_1=γ^{−2}+2E`, `g²=1/h`, `0<β_B≤1/7`, `R1=(1+β_B)²−1`, `R2=1−(1+β_B)^{−2}`. If

`D'/h≤R1`, `ρ/h≤R2`, `(g²+C_{κ_*})g⁴≤θ_B` (2)

(`C_{κ_*}=2^{κ_*/2+1}/(A(κ_*−2))`, `κ_*>2`), then along `β_N(h)`, for all `0≤m<n≤N`:

`g_n≤(1+D'(n−m)g²)^{1/2}g_m≤(1+β_B)(n−m)^{1/2}g_m`, (3)
`g_m≤(1−ρg²)^{−1/2}g_n≤(1+β_B)g_n`, (4)
`∑_{j≤n}g_j^{κ_*}≤(g²+C_{κ_*})g⁴ g_n^{κ_*−6}≤θ_B g_n^{κ_*−6}`. (5)

**Proof.** Put `t=n−m`, `u_n=h`. Band gives `u_m≤u_n+D't` and `u_m−u_n≥At/2−2E≥−ρ` (worst case `t=1`). Thus `g_n²/g_m²≤1+D'tg²`; `D'g²≤R1` and `1+R1t≤(1+β_B)²t` for `t≥1` give (3). Also `g_m²/g_n²≤(1−ρg²)^{−1}≤(1+β_B)²`. Smith Prop. 3.38 power sums give `∑_{j≤n}g_j^{κ_*}≤g_n^{κ_*}+C_{κ_*}g_n^{κ_*−2}=g_n^{κ_*−6}(g_n^6+C_{κ_*}g_n^4)≤g_n^{κ_*−6}(g^6+C_{κ_*}g^4)`. ∎

Since `g²=1/h<γ²` and `ρ≤2E`, (2) is strictly weaker than Smith's universal (4.28) whenever `β_B>0,γ>0`.

**Rational witnesses (`checks.log` §1).** W_1: `A=1,E=2,β_B=1/10,γ=1/5,h_1=29`: universal `D'γ²=11/50>21/100=R1` fails; trajectory `D'/h_1=11/58≤21/100`, `ρ/h_1=7/58≤21/121=R2` hold; `(1/29+16/3)/29²<1`. W_2: `A=1,E=10,β_B=1/10,γ²=19/2000,h_1=2380/19`: universal T1 passes (`817/4000≤21/100`) but universal T2 fails (`20γ²=19/100>21/121`); trajectory passes both (`817/4760≤21/100`, `741/4760≤21/121`) and T3.

**Sharpness (`checks.log` §2).** If `D'γ²>R1`, `u_n=γ^{−2},u_m=u_n+D'` satisfies all band inequalities and gives `g_n²/g_m²=1+D'γ²>(1+β_B)²`. If `ρ>0` and `ργ²>R2`, `u_n=γ^{−2},u_m=u_n−ρ` satisfies all band inequalities and gives `g_m²/g_n²=1/(1−ργ²)>(1+β_B)²`. So (2) is the exact sharp band-only criterion.

## 3. Exact last-window obstruction (`COUNTEREXAMPLE`)

Smith Remark 4.7 explicitly says the lower half of (0.31) on the last `n_0=⌈8E/A⌉` steps would require positive last increments, which the band does not give. This is sharpened here to an exact witness.

**Witness (`checks.py` §3).** `A=E=1`, `N=10`, `b_0=…=b_7=1,b_8=2,b_9=−1`; then `B=(0,1,2,3,4,5,6,7,8,10,9)`, so `|B_n−n|≤1` for `0≤n≤10`. Take `ε_j≡0` (DS1 holds for any `C_1`), `γ=1/4` (`γ^{−2}=16`, `4Eγ²=1/4≤1`), `h=20≥18`, `u_j=h+B_{10}−B_j`. Then `u_{10}=20`, `u_9=19`, all band inequalities and admissibility hold, but `u_9−u_{10}=−1`. Hence `u_9−u_10≥c·1·log L` fails for every `c>0`. With the full allowed deviation `|ε_{N−1}|=A/2`, terminal increment `−3/2` is attainable abstractly. Whenever `E>A/4` negative terminal increments are possible within DS1-DS2; for `A=E=1` this holds. Scaling `h` upward gives the same witness at any admissible small `γ` (`h=γ^{−2}+3`).

## 4. Conditional closure (`PROVED-CONDITIONAL`)

If `b_j=b` for all `j`, DS2 forces `n|b−A|≤E` for all `n≥1`, hence `b=A`. Then DS1 and `C_1φ(g_j)≤C_1φ(γ)≤A/2` give `\mathcal B_{j+1}≥A/2>0` on every admitted history. Therefore `u_k−u_n≥(A/2)(n−k)` for all `k<n`, the lower half of (0.31) holds on every window including the last `n_0` steps, and the obstruction disappears.

**Exact open burden.** Smith Prop. 3.26 proves `b_k` coupling-independent and independent of depth/torus, but does not state equality across the step index `j`; §3.5 uses a composite `η=L^{−n}` block map and yields only `|∑_{j<n}b_j−nA|≤E`. Either (i) verify from Balaban's definitions at (B3)(b)/(B2) that the rescaled Gaussian covariance `C^{(j)}` is the same operator for every `j`, giving `b_j=A` and unconditional closure; or (ii) if `b_j` genuinely depends on the step, an independent lower bound `b_j≥A−2E+δ` (or terminal-increment positivity) is the exact missing analytic datum. No claim that (i) or (ii) holds for 4D SU(2) Wilson is made.

## 5. Print/source locks and consumer bridge

- Source locators checked in `sec03.tex`: `s03:eq:band` 2498-2502; `s03:eq:gammaUV` 2681-2685; `s03:rem:B4coupling` 558-598; `s03:eq:constants` 617-623; `s03:prop:uv` 2679-2730; closing smallness collection 4002-4010. These are source locators, not page-image verification.
- a prior report locks remain: `β_B>0` essential (`β_B=0` makes `D'γ²≤0` impossible for `γ>0`); fix `β_B∈(0,1/7]` before `γ`; use `κ_*≥7` (CRE p.263), not merely `>6`; `E_±` is an extensive-density constant whose endpoint gap is `≥1.70×10^{13}` times `1/(1096 S^4)` at `S=2,h=e^{20}`, giving neither finite-size defect nor mass gap.
- Consumer bridge: Theorem 2 supplies the exact minimal UV-stability hypothesis (2); Theorem 3 isolates the exact last-window datum required by the `(B4)` reading; Theorem 4 states the two possible discharges. None supplies `(I1)`, `(I2)` or Hypothesis 10.16 (`E`).

## 6. Final labels

`PROVED`: band lemma, Theorem 2, sharpness, exact finite arithmetic. `PROVED-CONDITIONAL`: closure under step-independence of `b_j`. `COUNTEREXAMPLE`: last-window negative-increment witness and W_1/W_2 strict-dominance witnesses. `OPEN`: step-dependence status of `b_j`, last-increment positivity without it, full `(B4)` source reading, `(I1)`, `(I2)`, Hypothesis 10.16, actual 4D SU(2) Wilson existence/mass gap. Clay remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
