# Shortest chain for uniform-in-background O4c/LOC2, corrected kernel constant, and current-source failing lemma

## Integrator card

- **Ledger item moved:** C11-L1 - actual-Wilson O4c/LOC2 uniform-in-background with `(W),(H),(A),(TL)` verified.
- **Claims / labels:**
  1. **Shortest-chain theorem** `(B1),(B2),(B3)(a,b,d),(B5') + RG2 complex-B reading + (W),(H),(A) + kernel torus comparison ⇒ (LOC2*) ⇒ (O4c)` with exact corrected constants: **PROVED-CONDITIONAL**; finite algebra/combinatorics, rate repair, Cauchy-min, Steiner/tree summation, moment identities, and source locators: **PROVED**.
  2. **Corrected polynomial-free kernel constant at rate `δ0/2`:** the inherited wave-39 `C_5^{(2)}` with `S=S_4(δ0/2)` has a **gap in its path-splitting proof and is not certified**; the valid absorbed constant is `C5^corr(δ0/2)=Σ_{n∈{2,4,6}} c_n S_n K_n(δ0/2)` (formula below). **PROVED-CONDITIONAL** on `(LOC2*)`; constant dominance over the inherited one is **NUMERICAL** high-precision Decimal verification.
  3. **Source audit against the current Smith text (9 Nov 2026):** the old statement that the first failing lemma is the added-family clause `(A)` of printed `(B5)` is **superseded**: Lemma 5.19 `(B5')` is now present and its two-stage second step for added families is proved in Lean from the printed first stage; its own named input is **Stage1C** - the first stage of `(B5)` at a complex inherited family together with the real-family tie `act=g^{-2}V+W`. The first unproved actual-Wilson input on the shortest chain is therefore **Stage1C**, not the second-stage added-family clause. **PROVED** source/ledger verdict (line-locked).
  4. **Torus comparison:** current Lemma 4.11 (torus locality) is Lean-verified and directly supplies `|Π^{(T_ℓ)}−Π|≤C_V e^{-κ_Vℓ}` with `κ_V=min{δ_B/4, κ/(16M), δ_1^{Bal}/8}`; the earlier `(TL)` base-factor nonlinear-complex-lift reading is bypassed for the final kernel comparison. The sharper `(L3*)`-conditional ceiling `∀η<min(κ0,δ0/4)` remains valid. **PROVED / PROVED-CONDITIONAL** as stated.
  5. **Uniform-in-background residual:** constants are uniform on every ball `B_r(A_*)` with `sup_b|A_*(b)|+r<r0/2`; applying them on the actual tail ball `R_*^G+B_r` requires either containment in `D_{r0/2}` or `(LOC2*)` on that ball - a second explicit residual. Actual-Wilson unconditional `(O4c)` remains **OPEN** at Stage1C + ball uniformity; no counterexample to actual Wilson is claimed.
- **Scope:** conditional on the named Smith/Balaban inputs and readings; exact algebra/combinatorics/model-free estimates only; no actual 4D SU(2) Wilson existence, mass-gap, or Clay claim.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ2=51/121`, `B_L/A_L=17/(11π²)`; rate repair at `δ=1/20`: `κ_B=(1−2δ)κ=9κ/10`, `δ_pre=κ_B−κ/2=2κ/5`, `δ_1=min(δ_pre,δ_H)`, `δ0=δ_1/2` (`=κ/5` if `δ_H≥2κ/5`); `c2=4A0²+9A0³`, `c4=27A0³+48A0⁴`, `c6=375A0⁵`; `S_4(γ)=((1+e^{-γ})/(1-e^{-γ}))^4`, `S_n=S_4(δ0/n)^n`; `K_n(ε)=max(1,e^{4ε}(n/(eε))^{4n})`; `C5^corr(δ)=c2 S_2 K_2(ε)+c4 S_4 K_4(ε)+c6 S_6 K_6(ε)`, `ε=δ0−δ`; `M2(δ)≤C5^corr(δ)·8q(1+q)^4/(1−q)^6`, `q=e^{-δ}`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=104 FAIL=0 TOTAL=104`).
- **One-line public summary:** A corrected exact-constant proof of the uniform-in-background LOC2*⇒O4c kernel/torus chain, with the first current-source actual-Wilson gap isolated to the complex first stage of the inherited-family localization lemma.
- **Opening exploited:** inherited wave-39 conditional chain and “first failing lemma `(A)`” source verdict, wave-39 sharp-rate/constant theorem and constant adjudications, and the predecessor wave-32 `(LOC2*)` reduction, re-audited against the current Smith text and companion Lean status ledger.
- **Ledger status change:** C11-L1 moves from the wave-39 “PROVED-CONDITIONAL with sharp `C_5^{(2)}` and failing lemma `(A)`” to **PROVED-CONDITIONAL with a rigorously corrected absorbed constant, `(TL)` moved to Lean-verified kernel level, and first failing actual-Wilson lemma updated to Stage1C**; unconditional actual-Wilson `(O4c)` remains **OPEN**.

---

## 1. Bottom line

1. **The shortest chain is complete conditionally and now has a clean constant audit.** Under the named inputs `(W),(H),(A)`, `(B1),(B2),(B3)(a,b,d),(B5')`, RG2 complex-`B` holomorphy and the printed/Lean-verified torus-locality kernel comparison, `(LOC2*)` holds on `D_{r0/4}` with explicit rate repair and then `(O4c)` holds uniformly in background on `D_{r0/4}`.
2. **The inherited constant `C_5^{(2)}=(4A_0^2+9A_0^3)S^2+(27A_0^3+48A_0^4)S^4+375A_0^5S^6`, `S=S_4(δ0/2)`, is not established by its tree-splitting proof.** The proof drops path-multiplicity/box factors; at `δ0=0.1, n=6` the box factor `sup_x|B(x)|^6 e^{-(δ0/2)|x|_1}` exceeds `S_4(δ0/2)^6` by a factor `12.9578`, so the one-step absorption from the union-bound theorem cannot yield that constant. The rigorously valid pure-exponential constant at rate `δ0/2` is the larger `C5^corr(δ0/2)` with explicit `K_n(δ0/2)`; at `δ0=2ln2` it exceeds the inherited value by `2.33×10^{24}`. The inherited expression is **not labelled a counterexample** to the actual factor-specific kernel (its truth remains unproved here); it is **not certified**.
3. **The first failing lemma has moved.** In the old TeX, `(B5)` explicitly omits the added-family extension (`sec03.tex:248-251`). In the current Smith source, Lemma 5.19 proves the two-stage extension for complex inherited families with Lean status “verified from named inputs”; the second stage with an added family is proved in Lean from the printed first stage, and the remaining named input is `Stage1C`: *the first stage of `(B5)` at a complex inherited family and the tie `act=g^{-2}V+W` at the real family* (Smith text lines 5109, 595-598, table 7077-7085, ledger 21832-21848). Thus the exact first unproved actual-Wilson lemma is **Stage1C** (with the ledger caveats `8εe^{5κ_o}≤E0`, `κ≤κ_o`, and Lean output rate `≈(1−δ)κL/1440` vs paper `κ_T=κ_B`).
4. **`(TL)` is no longer an open kernel-level reading.** Current Lemma 4.11 is `LEAN: verified` and proves `(4.11)` with `κ_V=min{δ_B/4, κ/(16M), δ_1^{Bal}/8}`. The auxiliary base-factor `(L3*)` route is still available with sharp ceiling `min(κ0,δ0/4)`, but it is not needed for the final torus-comparison clause if Lemma 4.11 is taken as the printed/verified source input.
5. **Checks:** 104 exact/high-precision/source-locator checks pass, 0 fail.

---

## 2. Shortest complete chain and corrected theorem

### 2.1 Inputs and rate repair (`PROVED` arithmetic + `PROVED-CONDITIONAL` readings)

Let `G=SU(2)`, odd `L≥3` (Smith actual `L=13`), background polydisc `D_{r0/2}={A:sup_b|A(b)|<r0/2}`, and let `(W),(H),(A)` hold with constants uniform in step, admitted history, torus and `g`.

From `(B5)` the activities have decay rate `κ_B=(1−2δ)κ`, while `(B3)(a)` supplies the summation bound `∑_{X∋□}e^{-κ'd(X)}≤c_Σ` only for `κ'≥κ/2`. This is the correct fix to the older split: write
```
κ_B = κ/2 + δ_pre,   δ_pre = (1/2−2δ)κ > 0   (δ<1/4),
```
and reserve the `κ/2` part exclusively for summation. At `δ=1/20` (a valid choice since `δ<1/4`), `κ_B=9κ/10` and `δ_pre=2κ/5`.

- **`p=0` activities:** `|t_F(A)|≤A_B c_Σ e^{-δ_pre T(F)}`.
- **`p=1` derivative:** `(H)` and the split above give `|∂_{A(b)}t_F|≤A'_0 e^{-δ_1 T({b}∪F)}`, `δ_1=min(δ_pre,δ_H)`.
- **`p=2` derivative:** apply Cauchy-min on the slice polydisc of radius `r=r0/8` centered in `D_{r0/4}` (outer radius `2r=r0/4`; `|A|+2r≤r0/2`), giving `|∂²t_F|≤(M/r)e^{-(δ_1/2)T({b1,b2}∪F)}=8M/r0·e^{-δ0 T(·)}` with
  ```
  δ0 = δ_1/2 = min(2κ/5, δ_H)/2;   δ0 = κ/5 if δ_H ≥ 2κ/5.
  ```
- **Covariance entries:** `(W)` gives row sums and tree decay; `(L1*)` row sums and `(L2*)` for `p=0,1,2` follow exactly as in the predecessor reduction, with constants `A0,Γ0` absorbing `A_B,c_Σ,8M/r0`.

Hence `(LOC2*)` holds on `D_{r0/4}` (and on `D_{r0/2}` after shrinking the original radius once) with final exponent `δ0`; this is **PROVED-CONDITIONAL** on `(W),(H),(A),(B3)(a)`.

### 2.2 `(LOC2*) ⇒ (O4c)` with exact corrected constants (`PROVED-CONDITIONAL`; finite estimates `PROVED`)

The Wick expansion of `z_2=E_A[W_{A,2}+½W_{A,1}²]` has exactly 23 connected pairings and 463 ordered differentiated monomials with `(m,n)` distribution
`{(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375}`, where `m` is the number of base factors and `n` the number of internal fluctuation indices (`n∈{2,4,6}`). For a fixed differentiated monomial, `(L2*)` bounds each factor by `A0 e^{-δ0 T(S_f)}`. The union of factor trees is connected and spans `{0,x}∪F`, so
```
Σ_f T(S_f) ≥ T({0,x}∪F) ≥ |x|_1 + max_i dist_1(v_i,B(x)) ≥ |x|_1 + (1/n)Σ_i dist_1(v_i,B(x)).
```
The last inequality is `max≥average`; the middle one follows from the exact three-terminal identity `T({0,x,v})=|x|_1+dist_1(v,B(x))` (checked on 1D/2D grids). Summing each internal vertex independently over `Z⁴` gives
```
Σ_internal |monomial| ≤ A0^m |B(x)|^n S_4(δ0/n)^n e^{-δ0|x|_1},     |B(x)|=Π_μ(|x_μ|+1),
```
and summing the 463 monomials yields the rigorous polynomial-prefactor form
```
|Π^{(2)}_{μν}(x)| ≤ [c2 |B(x)|² S_4(δ0/2)² + c4 |B(x)|⁴ S_4(δ0/4)⁴ + c6 |B(x)|⁶ S_4(δ0/6)⁶] e^{-δ0|x|_1},
c2=4A0²+9A0³,  c4=27A0³+48A0⁴,  c6=375A0⁵.
```
For any target rate `δ<δ0`, put `ε=δ0−δ`. Since `|B(x)|≤((|x|_1+4)/4)^4` (AM-GM), the elementary supremum
```
K_n(ε) := sup_{x∈Z⁴} |B(x)|^n e^{-ε|x|_1} = max(1, e^{4ε}(n/(eε))^{4n})
```
(the continuous maximum is at `s=(|x|_1+4)/4=n/ε`, with boundary value `1` when `n/ε≤1`) gives the pure-exponential bound
```
|Π^{(2)}_{μν}(x)| ≤ C5^corr(δ) e^{-δ|x|_1},
C5^corr(δ) = c2 S_2 K_2(ε) + c4 S_4 K_4(ε) + c6 S_6 K_6(ε),
S_n=S_4(δ0/n)^n, ε=δ0−δ.
```
At the inherited advertised rate `δ=δ0/2` the explicit constant is `C5^corr(δ0/2)` with `ε=δ0/2`. The second moment is finite for every `δ>0`:
```
M2^{(2)}(δ) := Σ_{x∈Z⁴}|x|_2² |Π^{(2)}_{μν}(x)| ≤ C5^corr(δ)·8q(1+q)^4/(1−q)^6,   q=e^{-δ},
```
and analogously `8q(1+q)^2(1+8q+q²)/(1−q)^6` for the `ℓ1²` moment. All constants depend only on `A0,Γ0,δ0,κ0,δ`, uniformly in background `A∈D_{r0/4}`, step, history, torus and `g`.

### 2.3 Torus comparison (`PROVED` printed/Lean; `PROVED-CONDITIONAL` alternative)

- **Current-source route:** Smith Lemma 4.11 (torus locality) is `LEAN: verified` and proves
  `|Π^{(T_ℓ)}_{μν}(x)−Π_{μν}(x)|≤C_V e^{-κ_Vℓ}` for `|x|_∞≤ℓ/4`, `ℓ≥ℓ0=16LM`, with `κ_V=min{δ_B/4, κ/(16M), δ_1^{Bal}/8}` (Smith text lines 1716-1724, 1836, ledger 20836-20847). This directly discharges the kernel-comparison clause of `(O4c)` without the auxiliary base-factor `(L3*)` reading.
- **Sharp `(L3*)` route:** if `(L3*)` is assumed on `D_{r0/4}`, split internal indices inside/outside the `ℓ/4` ball. Inside: expand the product difference; exact enumeration over all 2183 `(monomial,error-factor)` pairs gives `c0≤2` (histogram `0:1524,1:622,2:37`; per-channel maxima `1,2,2,2,2`), so inside error is `O(ℓ^8 e^{-κ0ℓ})`, absorbed into any `η<κ0`. Outside: at least one fluctuation index has torus distance `≥ℓ/4`; connected-tree decay yields `O(e^{-(1−θ)δ0ℓ/4})`, so every `η<δ0/4` is achieved. Combining gives every `η<min(κ0,δ0/4)` with finite `C_V(η)`; this strictly dominates all previously exported fixed rates `δ0/16, 3δ0/32, δ0/8, 3δ0/16`.

### 2.4 Uniform-in-background statement and residual

If `A_*` and `r>0` satisfy `sup_b|A_*(b)|+r<r0/2`, the theorem's constants are identical on `B_r(A_*)⊂D_{r0/2}`. For the actual tail ball `R_*^G+B_r`, this applies **if** `R_*^G+B_r⊂D_{r0/2}`; otherwise one must assume the same `(LOC2*)` package uniformly on that ball. This ball-uniformity clause is a separate residual from Stage1C and cannot be inferred from the local `A=0` theorem.

---

## 3. Constant audit: inherited versus corrected `C5^corr`

The inherited theorem asserted `|Π|≤C5^{old}e^{-(δ0/2)|x|_1}` with `C5^{old}=c2S²+c4S⁴+c6S⁶`, `S=S_4(δ0/2)`, via “split `q^Σ=q^{Σ/2}q^{Σ/2}`: path half costs `q^{|x|_1/2}`, the other half sums each path vertex over `Z⁴` giving `S`”. That argument has two gap points: (i) internal fluctuation vertices on the `0-x` path are not independent `Z⁴` sums (`S` per path vertex would diverge along the path; constrained monotone paths carry multiplicity/box factors); (ii) the single remaining half-edge weight sums relative to a parent, but path/box choices are omitted. In particular, the rigorous union-bound theorem produces `|B(x)|^n S_4(δ0/n)^n e^{-δ0|x|_1}`, and at `δ0=0.1, n=6`,
```
sup_x |B(x)|^6 e^{-(δ0/2)|x|_1} / S_4(δ0/2)^6 = 12.957771 > 1,
```
so the absorbed constant cannot be justified by dropping `|B|^n` into `e^{-(δ0/2)|x|_1}` with only `S_4(δ0/2)^n`. High-precision comparison at `A0=1`:

| `δ0` | `C5^corr(δ0/2)` | `C5^{old}` | ratio `corr/old` |
|---|---|---|---|
| `2 ln 2` | `2.4714×10^{21}` | `1.0591×10^{14}` | `2.333×10^{24}` |
| `1` | `6.9878×10^{21}` | `1.7279×10^{17}` | `4.044×10^{27}` |
| `4` | `8.0071×10^{18}` | `2.6459×10^{5}` | `3.026×10^{13}` |
| `12 ln 2` | `3.3132×10^{8}` | `9.3428×10^{2}` | `3.546×10^{5}` |

(Values printed at 70-digit Decimal precision and rounded in the table; the script checks strict inequality.) At `δ0=12ln2`, the exact rational values `S_4(δ0/2)=(65/63)^4`, `S_4(δ0/4)=(9/7)^4`, `S_4(δ0/6)=(5/3)^4` are also verified. **Verdict:** the corrected constant is valid and replaces `C5^{old}`; `C5^{old}` is not certified (its truth is not refuted as a factor-specific kernel bound, but its advertised proof is invalid and the union-bound route loses at least the shown box factor). The rate ceiling remains `δ0` (supremum, polynomial prefactor at `δ0`; pure exponential for every `δ<δ0` with `K_n`), and the rate-repair arithmetic `δ_pre=2κ/5`, `δ0=κ/5` at `δ=1/20, δ_H≥2κ/5` is exact.

---

## 4. Source audit: `(W),(H),(A),(TL)` on the shortest chain

| Named input | Old TeX locator/status | Current Smith 9 Nov 2026 status | First-failing verdict |
|---|---|---|---|
| `(A)` added/inherited family | `(B5)` lines 230-251: printed statement omits added-family extension; Lemma 4.5 at line 370 is a reading with extra hypotheses | **Lemma 5.19** (lines 5109-5155) proves complex inherited activities in two stages; Lean status “verified from named inputs”; second stage with added family proved in Lean from printed first stage (lines 595-598); named input **Stage1C** = first stage of `(B5)` at complex inherited family and real tie `act=g^{-2}V+W` (ledger lines 21843-21845; table lines 7077-7091); output rate caveat `≈(1−δ)κL/1440` and `8εe^{5κ_o}≤E0`, `κ≤κ_o` (lines 21841-21847) | **STAGE1C is the exact first unproved actual-Wilson lemma** in current source; older `(A)`-as-printed-`(B5)` verdict is superseded for the current text |
| `(TL)` torus locality | Lemma 4.11 proof lines 807-987; final kernel bound at line 985 with `κ_V=min{δ0/4, κ/(16M), δ1/8}` | **Lemma 4.11 `LEAN: verified`** (lines 1716-1724, proof 1821-1837, ledger 20836-20847, declarations `TorusLoc.TL_V`, `V_tendsto`) | Kernel torus comparison is now **PROVED/verified**, not a failing reading; base-factor nonlinear complex `(L3*)` is a stronger auxiliary reading bypassed by Lemma 4.11 |
| `(W)` covariance walks on complex `D_{r0/2}` | `(B2)` complex domains + Lemma 4.11 proof lines 910-919 (“every factor of a walk depending on the background in a bounded neighbourhood”) | `(B2)` prints complex extensions and walk expansions; complex-uniform `(report)` on `D_{r0/2}` remains a named reading derived from `(B2)` after shrinking `r0` | Named reading; not the first failing clause on the current ledger (after Stage1C); no counterexample |
| `(H)` complex-uniform first lift variation | Lemma 4.11 proof lines 961-987 quoting Bal85c Thm 3.12/(3.133); real-background use, complex uniform not verbatim | Lemma 4.11 verified uses lift walk bounds; complex-uniform `(H1)` on `D_{r0/2}` remains a named reading | Named reading; third gap after Stage1C, not a failing lemma of the conditional theorem |

**Exact failing-lemma statement (current source):** Starting from Smith's current printed text plus its Lean trust base, the shortest derivation of `(LOC2*)⇒(O4c)` for actual Wilson fails at **Stage1C** inside Lemma 5.19 - the first stage of the two-stage localization for a *complex inherited* activity family, including the identification `act=g^{-2}V+W` at the real family; Balaban's CMP 116 Lemmas 1-2 are printed for his own real `E_k`. This is a precise proof-reading/formalization gap, not a mathematical counterexample; actual-Wilson unconditional `(O4c)` remains `OPEN`. The older statement that the first failure is the added-family clause of printed `(B5)` applies to the older TeX only and is superseded for the current text.

---

## 5. Certified checks and reproducibility

`checks.py` is pure Python 3 standard library, deterministic, no network; run from this directory:
```
python3 checks.py > checks.log
```
`checks.log`: **SUMMARY PASS=104 FAIL=0 TOTAL=104**. Coverage:
- **A:** independent matching enumeration: pairings `1+3+1+3+15=23`, all connected, `vvCCC` `9+6` one/three-cross, `avCC` all one-cross, `463=4+27+9+48+375`, `(m,n)` distribution, coefficient grouping `c2,c4,c6`.
- **B:** independent unanchored-component census over all 2183 `(monomial,error-factor)` pairs: histogram `0:1524,1:622,2:37`, per-channel maxima `1,2,2,2,2`, inside degree `8`.
- **C:** exact three-terminal Steiner identity on 1D/2D grids; box/AM-GM samples.
- **D:** exact rate-repair identities at `δ=1/20` for four `κ` values; radius containment; Cauchy-min factor `8M/r0`; strict dominance of `min(κ0,δ0/4)` over fixed inherited rates; fixed-rate ordering.
- **E:** exact rational moment generating functions at four `q` values (`1296` vs `3024` at `q=1/2`).
- **F:** 70-digit Decimal verification of `K_n` bound on grids+saddles for `n=2,4,6` and four `δ0`; corrected constant strictly dominates `C5^{old}` at four `δ0` samples; box-factor ratio `12.9578` at `δ0=0.1,n=6`; exact rational `S_4` values at `δ0=12ln2`.
- **G:** line-locked locators in old TeX (`sec03.tex:250,370,807,985,915,969`), current Smith text (`5109, 1716, 1836, 595-598, 7077-7091, 21832-21847`, ledger `20836`), and companion ledger (`companion_sec04.tex:17`).

**Credits:** Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 Nov 2026, Zenodo 24094979; CC-BY-4.0) for current text/Lean status, Lemma 4.11, Lemma 5.19, Lemma 5.20; Balaban CMP 116 (1988) RG2 Lemmas 1-2; predecessor wave-32/wave-38/wave-39 reductions and checks are internal read-only inputs used with credit. No external files copied; no network.

**Labels (final):** Shortest-chain theorem, corrected `C5^corr`, rate/radius/combinatorics/moment identities, and source-locator verdicts: `PROVED-CONDITIONAL` on named readings / `PROVED` for finite algebra and source lines. Constant-dominance comparisons and `K_n` grid verification: `NUMERICAL` with high-precision Decimal (the underlying inequalities are proved analytically). `C5^{old}`: `PROOF SKETCH WITH GAPS` / not certified. Actual 4D SU(2) Wilson unconditional `(LOC2*)`, `(O4c)`, `c₂∞=B_L`, history independence, `B_eff=B_L`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
