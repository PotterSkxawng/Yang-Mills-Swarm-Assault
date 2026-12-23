# report - E3 Exploit-Computation: Opening 7 (zero-free strip, Herglotz source bounds, transport effectivity)

**Slot:** report (report Opening 7, E3 Exploit-Computation) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All new positive claims below are abstract analytic lemmas for finite-torus transfer/defect functions, finite exact algebra, or explicit model computations; **no actual 4D SU(2) Wilson weak-coupling step is closed and the Clay problem remains `OPEN`**.
**External credit:** report survey and its credit lines (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd52…` Apache-2.0; Alpöge-Sussman cite-only/no licence; rStation AI preprints as unverified `CLAIMED` comparators only, no licence; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0; etc.) were treated as data, not proof inputs. No external estimate enters the proofs below; rStation Bakry-Émery/Dobrushin claims are not used.

---

## 0. Verdict at a glance

1. **New sharpened vanishing-order transport lemma (`PROVED`, abstract/finite-torus).** For the Smith defect `D(β)=16 log Z_S−log Z_{2S}` on any simply connected zero-free domain `Ω` with left extent `s`, Riemann modulus `ω=|φ(β_1)|`, and `D=O(β^m)`, we prove
   `|D(β_1)| ≤ 8 s |P_{2S}| · ω^m/(1−ω)`.
   The proof keeps the full Herglotz measures of `log Z_S`, `log Z_{2S}`: `D` is the Herglotz transform of a signed measure of total variation `≤ 4 s |P_{2S}|` whose first `m−1` moments vanish by the vanishing order. This **strictly dominates the optimized `E_ANALYTIC`/an earlier working report bound `8 s |P_{2S}| · min_ρ ρ/(1−ρ)(ω/ρ)^m`** for every `ω∈(0,1)`, `m≥2` (by the factor `~m` in the interior regime, by `ω^{m−1}` in the boundary regime). It removes one factor `n` (a `T⁵→T⁴`-type improvement) from the required bound. Consequently it lowers the strip threshold `δ_c(N)` by 9.3% at `N=1`, 0.17% at `N=10`, 0.0025% at `N=100` (exact table §2.3), while leaving the leading asymptotic `δ*` unchanged. `PROVED`.
2. **Effectivity/N_closure audit (`PROVED` algebra + `NUMERICAL` roots).** In the `h=e^{20}`, `L=13` regime the leading asymptotic `N_closure(δ) ~ δ* h/[c_G log L (δ−δ*)]` reproduces report/079 (`2.5519e9` at `δ=0.7`, `7.1349e8` at `δ=1.0`) and is insensitive to prefactor sharpening: the factor-`~n` improvement of §1 shrinks `N_closure` by `dN≈1/[4 log L(1−δ*/δ)]` steps (`0.586` at `δ=0.7`, `0.234` at `δ=1`, `3.56` at `δ=0.6`) - **less than one step for δ≥0.7** and invisible in double precision. The bottleneck is `h/c_G=1.306e9`, not a constant. **New caveat:** the printed Smith shooting error `R(h,N)=O((1+log(1+N))^{21})` equals `~8.4e27` at `N=7e8 ≫ h=4.85e8`; `A_LN` overtakes `R(h,N)` only at `N≈5.72e41` (`NUMERICAL` root of `A_LN=(1+log N)^{21}`). Hence the `N_closure~7e8-2.6e9` numbers are central-shooting/order-of-magnitude estimates, **not** consequences of the printed error bound at those `N`; `E_ANALYTIC`'s asymptotic `δ>δ*` statement is unaffected as a logical conditional.
3. **Zero-free variance-strip erratum (`PROVED` exact + table).** For SU(2) Wilson at `β=0` on any torus with `P` plaquettes, `E[cos²θ_p]=¼` (since `cosθ=χ_1/2` and `∫χ_1²=1`) and distinct plaquettes have zero cross moment (integrate an exclusive link), so `Var_0(E)=P/4` exactly. Hence the `β=0` variance strip is `|Imβ|<√(8/P)`; on the doubled torus `P_{2S}=96n⁴` this is `1/(2√3 n²)=0.288675/n²`, **not** `1/n²`. report's table value is too wide by `2√3=3.4641×` for `Z_{2S}` (the ratios to `δ*` are worse: `8.086` at `n=2`, `2.07e6` at `n=1012`). Universal strip/disc values and the `π/log2=4.532360` strip/disc factor reproduce report.
4. **Sharp real-MGF cumulant extremals vs Carathéodory (`PROVED`).** For a probability law `X∈[−P,P]` with `EX=0`:
   `0≤κ₂≤P²`, `|κ₃|≤P³/4` (extremal `{−P, P/2}` weights `1/3,2/3` or reflection), `κ₄∈[−2P⁴, P⁴/12]` (extremals `½(δ_P+δ_{−P})` and `(5/6)δ_0+(1/12)(δ_P+δ_{−P})`), with exact polynomial/SOS certificates. These sharpen the tube-Carathéodory derivative bounds for `|X|≤P` by factors `≥1.49` (`n=2`), `11.4` (`n=3`), `3.63` (`n=4`). `PROVED`.
5. **Real log-MGF extremal boundary (`PROVED` inequality + `NUMERICAL`/`OPEN` sharp constant).** For any mean-zero `X` with variance `σ²` and finite MGF,
   `max(log E e^{rX}, log E e^{−rX}) ≥ log E cosh(rX) ≥ log cosh(rσ)` (termwise Jensen `E X^{2n}≥σ^{2n}`). Hence for `r` inside the zero-free disc, `σ²r²/M(r) ≤ t²/log cosh t` (`t=σr`), which is `≤C*:=π²/(4 log cosh(π/2))=2.682087739965…` on `t≤π/2`; Rademacher sums `X=Σ_{i≤N}(±1/2)` saturate `C*` for every `N`, and deterministic/random searches over bounded laws find no larger value. A general proof for `t>π/2` is `OPEN`; we state the sharp-constant conjecture `[2.682088,4] → 2.682088` as `PROOF SKETCH WITH GAPS`/`OPEN`, not a theorem. This partially settles report §2.2-2.3; the bidisc mixed constant `2M/(r_zr_w)` is `PROVED` by line slices (already in report/078).
6. **Zero-free strip/disc/Herglotz reproduction (`PROVED`/`NUMERICAL`).** Full strip `|Imβ|<π/(2P)`, sharp disc `π/(2P)` (`4.532×` larger than `log2/(2P)`), sharp Herglotz multi-index `|∂^αF(0)|≤2Mα!/r^α` with mixed `2M/(r_jr_k)`, diagonal `4M/r_j²`, and exact extremals all verified. Source-analyticity-vs-BL obstructions unchanged (`OPEN`).
7. **No top-tier/a candidate result actual-Wilson claim.** `E`, `(B_tun)`, `(BL)`, `(H2)`, crossover zero-free strip `δ>δ*`, mass gap: all remain `OPEN`; no actual 4D SU(2) Wilson step is closed.

---

## 1. New sharpened vanishing-order transport lemma

### 1.1 Statement and proof (`PROVED`)

Let `Λ` be a finite 4D torus with `P_Λ` plaquettes and normalized Haar `Z_Λ(β)=∫ e^{−β A(U)}dU`, `A∈[0,2P]`, `E∈[−P,P]` so `Z_Λ(β)=e^{−Pβ}∫ e^{βE}dU` and `|Z_Λ(β)|≤e^{P(|Reβ|−Reβ)}` (E_ANALYTIC Lemma 2.1). Let `Ω` be simply connected containing `0` and real `β_1>0`, with `Z_S,Z_{2S}` zero-free on `Ω`; `s=sup_{Ω} max(0,−Reβ)<∞`; `φ:Ω→D` Riemann map with `φ(0)=0`; `ω=|φ(β_1)|`; `D=16 log Z_S−log Z_{2S}=O(β^m)` at `0` (`m≥2`).

**Theorem 1 (`PROVED`).** `|D(β_1)| ≤ 8 s |P_{2S}| · ω^m/(1−ω)`.

**Proof.** Put `h_Λ=log Z_Λ` (branches `h_Λ(0)=0`), `M_Λ=2s|P_Λ|`. Then `Re h_Λ(β)≤M_Λ`, so `H_Λ:=M_Λ−h_Λ` maps `Ω` into `{Re>0}` with `H_Λ(0)=M_Λ`. Composing with `ψ=φ^{−1}` and using the Herglotz representation (no imaginary constant because `H_Λ∘ψ(0)=M_Λ∈ℝ`):
`H_Λ(ψ(v))=∫ (e^{it}+v)/(e^{it}−v) dσ_Λ(t)`, `σ_Λ≥0`, `σ_Λ(T)=M_Λ`,
hence `h_Λ(ψ(v)) = M_Λ − H_Λ(ψ(v)) = 2v∫ (v−e^{it})^{−1} dσ_Λ(t)`.
Therefore `h_D(v):=D(ψ(v)) = 2v∫(v−e^{it})^{−1}dτ(t)`, with the signed measure `τ=16σ_S−σ_{2S}` and
`‖τ‖_{TV} ≤ 16M_S+M_{2S} = 16(2sP_S)+2sP_{2S}=4sP_{2S}` (using `P_{2S}=16P_S`).
Since `(v−e^{it})^{−1}=−Σ_{k≥0} v^k e^{−i(k+1)t}` and `h_D(v)=O(v^m)`, the moments `∫e^{−ijt}dτ=0` vanish for `j=1,…,m−1` (and `j=0`: `16M_S−M_{2S}=0`). Hence
`|h_D(v)| ≤ 2‖τ‖_{TV} Σ_{j≥m}|v|^j = 8sP_{2S}|v|^m/(1−|v|)`.
At `v=φ(β_1)` (`|v|=ω`) this is the claim. ∎

### 1.2 Strict domination over the old optimized bound (`PROVED`)

The E_ANALYTIC/report bound is `B_old(ρ)=8sP_2·[ρ/(1−ρ)](ω/ρ)^m`, minimized over `ρ∈[ω,1)` as in report (§2.1): value `8sP_2·m(m/(m−1))^{m−1}ω^m` if `m(1−ω)≥1` (at `ρ*=1−1/m`), else `8sP_2·ω/(1−ω)` at `ρ=ω`. The new bound `B_new=8sP_2·ω^m/(1−ω)` satisfies:
- if `m(1−ω)≥1`: `1/(1−ω)≤m<m(m/(m−1))^{m−1}`, so `B_new<B_old`;
- if `m(1−ω)<1`: `B_new=ω^{m−1}B_old<B_old`.
Verified for `m∈{2,3,5,10,50,1000}` and `ω∈(0,1)` in `checks.py` D2. In particular at the closure boundary `m(1−ω)~log(m·poly)`, the gain is a factor `~e·m`, removing one factor `n` from the prefactor (`T⁵→T⁴`-type).

### 1.3 Effectivity tables (`NUMERICAL`, exact algebra from `extra_checks.py` → `logs/summary.log`)

`h=e^{20}`, `L=13`, `c_G=11/(3π²)=0.371511006689`, `δ*=11/(6π)=0.583568124670`, `A_L=c_G log L=0.952906917896`, `m=4n` (`n=L^N`), central shooting `β_N=h+A_L N`, optimized over `s>0`, target `2/137`:

| `N` | old `δ_c(N)` | new `δ_c(N)` | `new/old−1` |
|---:|---:|---:|---:|
| 1 | `8.95149874e8` | `8.11543816e8` | `−9.340e−2` |
| 2 | `2.43300829e8` | `2.36635146e8` | `−2.740e−2` |
| 5 | `7.37320870e7` | `7.33135140e7` | `−5.677e−3` |
| 10 | `3.36390029e7` | `3.35818681e7` | `−1.698e−3` |
| 50 | `6.15497972e6` | `6.15442130e6` | `−9.073e−5` |
| 100 | `3.03146572e6` | `3.03139035e6` | `−2.486e−5` |

The old column reproduces report's table (`8.9515e8, 2.4330e8, 7.3732e7, 3.3639e7, 6.1550e6, 3.0315e6`) to all printed digits; the new bound gives a genuine reduction of `δ_c(N)`, largest at small `N`.

`N_closure(δ)` (first `N` with `min_s logB ≤ log(2/137)`):

| `δ` | `N_closure` (new, central) | `N_0=δ* h/[c_G log L(δ−δ*)]` | predicted step gain `dN` |
|---:|---:|---:|---:|
| 0.60 | `1.808188e10` | `1.808188e10` | 3.559 |
| 0.65 | `4.472540e9` | `4.472540e9` | 0.954 |
| 0.70 | `2.551872e9` | `2.551872e9` | 0.586 |
| 0.80 | `1.372807e9` | `1.372807e9` | 0.360 |
| 0.90 | `9.389674e8` | `9.389674e8` | 0.277 |
| 1.00 | `7.134882e8` | `7.134881e8` | 0.234 |
| 1.20 | `4.819985e8` | `4.819984e8` | 0.190 |
| 1.50 | `3.242131e8` | `3.242131e8` | 0.160 |

`N_0` matches report's reported `2.5519e9` (`δ=0.7`) and `7.1349e8` (`δ=1`). The new/old difference is `≈dN=1/[4 log L(1−δ*/δ)]` integer steps (double-precision denominator identical to 7 digits; D5 analytic check gives `0.586` and `0.234` steps at `δ=0.7,1`). **No constant-factor Herglotz improvement changes `N_closure` materially**; only `h`, `δ−δ*`, or the tuning slope matter.

### 1.4 Shooting-error caveat (`NUMERICAL` root + audit)

Smith's printed bound is `R_N=β_N−h−A_LN`, `|R_N|≤2E+R(h,N)`, `R(h,N)=O((1+\log(1+N))^{21})`. At `N=7e8`, `(1+\log(1+N))^{21}≈8.4e27≫h=4.85e8`; the crossing `A_LN=(1+\log N)^{21}` is at `N≈5.72e41` (`checks.py` D7). Thus:
- the `N_closure≈7e8-2.6e9` values and our `δ_c(N)` tables are **central-shooting estimates** (`β_N≈h+A_LN`), not rigorous consequences of Smith's printed error bound; the rigorous conditional statement from E_ANALYTIC remains asymptotic `δ>δ*` with `K=K(h,δ,L)`; at feasible `N` the *rigorous* printed bound is vacuous (report F4 confirmed);
- our new lemma does not change this: it improves the transport prefactor, not the shooting-error or strip existence (`OPEN`).

Also report §3.3's extremal pair `(h_S,h_{2S})` giving `D(v)=8sP_2 v/(1−v²)` has `D'(0)=8sP_2≠0`, so it is **not admissible for the actual Smith defect**, which has `D'(0)=0` (`PROVED`, E_ANALYTIC Lemma 2.4 and `16P_S=P_{2S}`) and in fact `D=O(β^m)` with `m≥n≥2`. The constant `8sP_{2S}` therefore is not "sharp to first order" for the actual problem; the new moment bound captures the admissible vanishing order. (The h-free table check D6 reproduces report's `m(1−ω)=8.60e3` at `δ=0.6,N=100`; note E_ANALYTIC's asymptotic `1−ω≈2e^{−πβ/(2δ)}` is independent of `s=δx` to leading order, and the earlier `~5×` discrepancy was our own temporary missing `a_0` correction in `log sinh`, now fixed and verified.)

---

## 2. Zero-free strip, disc, variance strip

- **Universal strip/disc (`PROVED`, reproduced):** for `E∈[−P,P]`, `Re Z(x+iy)=e^{−Px}∫e^{xE}cos(yE)dU>0` for `|y|<π/(2P)`, giving the full strip and disc radius `π/(2P)`, sharp for symmetric measures on `[−P,P]` (`cosh(Pβ)` zeros at `±iπ/(2P)`), and `π/log2=4.532360141827` times the old `log2/(2P)` disc. Universal strip on `2S`: `π/(192n⁴)`; ratios `δ*/δ`: `570.641` (`n=2`), `9130.4` (`n=4`), `2.337e6` (`n=16`), `3.741e13` (`n=1012`) (`checks.py` A1-A5; report printed `570.65`, rounding-level).
- **Exact `β=0` variance strip erratum (`PROVED`):** `Var_0(E)=P/4` exactly for SU(2) on any torus (details §0 item 3; `cosθ=χ_1/2`). So `|Imβ|<√(8/P)`; on `2S` (`P=96n⁴`) `δ_var=1/(2√3 n²)=0.288675/n²`; ratios `δ*/δ_var=8.086` (`n=2`), `32.345` (`n=4`), `517.5` (`n=16`), `2.070e6` (`n=1012`). report's `1/n²` variance strip is `2√3=3.464` too wide on `2S`; its qualitative conclusion (strips far below `δ*`) stands and is strengthened (`checks.py` A6-A7, `logs/summary.log`).

---

## 3. Herglotz/Carathéodory source bounds and MGF extremals

- **Sharp analytic constants (`PROVED`, reproduced):** if `F` is holomorphic on `∏|h_j|<r_j`, `F(0)` real, `Re(F−F(0))≤M`, then `|∂^αF(0)|≤2Mα!/r^α`; `|∂_jF(0)|≤2M/r_j`; mixed `|∂_j∂_kF(0)|≤2M/(r_jr_k)` (`j≠k`); diagonal `|∂_j²F(0)|≤4M/r_j²`. Extremals: `F=1−(1+z)/(1−z)=−2z/(1−z)` (`|F''(0)|=4M`), `F=−2zw/(1−zw)` (`|F_{zw}(0)|=2M`), general `1−(1+z^α)/(1−z^α)`. The mixed `2M` bound is proved by the two complex line slices `w=±(r_w/r_z)z` (`H''_±=A±2C+B`, `|H''_±|≤4M ⇒ |C|≤2M`); this closes the `NUMERICAL`/`OPEN` item of report §2.3 (`checks.py` B1-B5).
- **Sharp bounded-support cumulant bounds (`PROVED`):** for `X∈[−P,P]`, mean `0`:
  `κ₂∈[0,P²]`; `κ₃∈[−P³/4,P³/4]` (certificate `x³−(3/4)P²x+P³/4=(x−P/2)²(x+P)≥0` ⇒ `EX³≥−P³/4`, reflection gives `≤P³/4`; extremal `{−P (1/3), P/2 (2/3)}`); `κ₄∈[−2P⁴,P⁴/12]` (write `m₄∈[m₂²,P²m₂]`, `κ₄=m₄−3m₂²`, optimize; extremals `½(δ_P+δ_{−P})` and `(5/6)δ_0+(1/12)(δ_P+δ_{−P})`). Exact rational checks B6-B10.
- **Comparison with tube-Carathéodory (`NUMERICAL`, exact minimisation):** for `X∈[−1,1]` mean zero, `|Z(h)|≤cosh(Re h)≤cosh r` on `|h|≤r≤π/2`, so `M(r)=log cosh r` and `|F^{(n)}(0)|≤2M(r)n!/r^n`. Minimizing over `r∈(0,π/2]` gives bounds `1.491` (`n=2`), `2.848` (`n=3`), `7.25` (`n=4`) versus sharp `1`, `0.25`, `2` - factors `1.49`, `11.4`, `3.63` loose (`checks.py` B11-B13).
- **Real log-MGF inequality (`PROVED`):** for mean-zero `X`, `E cosh(rX)=Σ E X^{2n}r^{2n}/(2n)! ≥ Σ σ^{2n}r^{2n}/(2n)! = cosh(σr)` since `E X^{2n}≥(EX²)^n` (Jensen). Hence `max(log Z(r),log Z(−r))≥½log(Z(r)Z(−r))≥log cosh(σr)` and `σ²r²/M(r)≤t²/log cosh t` (`t=σr`), `M(r)=max_{|h|≤r}Re F(h)`. On `t≤π/2` this is `≤C*=π²/(4 log cosh(π/2))=2.682087739965…`, saturated by Rademacher sums `Z(h)=cosh(h/2)^N` (every `N` gives `σ²r_0²/M(r_0)=C*` at `r_0=π`). Uniform `[-1,1]` gives `2.527079`; symmetric 3-point `p_0=0.25` gives `2.623428`; random bounded-law searches in `scratch/` never exceed `C*` (max observed `C*`). **Sharp-constant conjecture `C*` for all real log-MGFs: `PROOF SKETCH WITH GAPS` / `OPEN`** (we prove `t≤π/2` and the lower-bound family; `t>π/2` remains open; the loose Carathéodory value `4` is not attained in tested families). `checks.py` C1-C7.
- **Source analyticity vs `(BL)`:** unchanged; zero-free entire Gaussian source `Z=e^{½h^TCh}` coexists with `Θ(N)` boundary leakage (`ZEROS`/`BL_BOUND`), so source-polydisc bounds alone cannot prove `(BL)`/`(X_avg)`; actual Wilson application `OPEN`. rStation Bakry-Émery/Dobrushin estimates remain unverified `CLAIMED` comparators and are not used.

---

## 4. Status ledger and OPEN items

| Item | Label | Evidence |
|---|---|---|
| Sharpened vanishing-order transport lemma `|D(β_1)|≤8sP_2 ω^m/(1−ω)`; strict domination over old optimized bound | `PROVED` | §1.1-1.2; D2 |
| `δ_c(N)` reduction by new bound (`−9.34%` N=1, `−0.17%` N=10, `−0.0025%` N=100) and old report table reproduced | `PROVED` algebra + `NUMERICAL` roots | `logs/summary.log` |
| `N_closure` table `7.13e8` (`δ=1`)-`2.55e9` (`δ=.7`), prefactor gain `<1` step for `δ≥0.7`; `N_0=δ*h/[c_G logL(δ−δ*)]` | `PROVED` algebra + `NUMERICAL` | D3-D5 |
| Smith printed shooting error `R(h,N)=(1+\log N)^{21}` overtakes `A_LN` only at `N≈5.72e41`; central `N_closure` not rigorous from printed bound | `PROVED` audit + `NUMERICAL` root | D7; §1.4 |
| report §3.3 "first-order sharp" extremal pair invalid for actual `D` (`D'(0)=0`, order `m≥2`) | `COUNTEREXAMPLE` (to admissibility) | §1.4 |
| Universal strip `π/(2P)`, sharp disc `π/(2P)`, factor `π/log2`; SU(2) `β=0` variance strip `√(8/P)=1/(2√3n²)` on `2S` (report `1/n²` too wide by `3.464×`) | `PROVED`/`NUMERICAL` | §2; A1-A7 |
| Herglotz constants `2Mα!/r^α`, mixed `2M/(r_jr_k)`, diagonal `4M/r_j²`, exact extremals; mixed `2M` slice proof | `PROVED` | §3; B1-B5 |
| Sharp cumulants `κ₂≤P²`, `|κ₃|≤P³/4`, `κ₄∈[−2P⁴,P⁴/12]` with exact extremals; Carathéodory looseness factors `1.49/11.4/3.63` | `PROVED` | §3; B6-B13 |
| Real log-MGF `E cosh(rX)≥cosh(σr)`; Rademacher saturation of `C*=2.682088`; sharp whole-line constant | `PROVED` inequality / `PROOF SKETCH`+`OPEN` sharp `C*` | §3; C1-C7 |
| Actual 4D SU(2) Wilson zero-free strip `δ>δ*`, `E`, `(B_tun)`, `(BL)`, `(H2)`, mass gap | `OPEN` | no new Wilson input |
| External rStation/Grover/one-box comparators | `CLAIMED` only, not used | report survey |

**Blockers / OPEN.** (i) Actual 4D weak-coupling zero-free strip `δ>δ*` or equivalent direct crossover estimate: `OPEN` (and expected false by torelon/Fisher-zero heuristics; 2D SU(2) pinch `PROVED` as no-go for positivity-only strips). (ii) Rigorous shooting error at feasible `N` (or replacement of `h`-tuning by exact RG): `OPEN`; printed `R(h,N)` makes the central `N_closure` non-rigorous. (iii) Real log-MGF sharp constant for `t>π/2`: `OPEN`; our inequality + Rademacher extremals strongly suggest `C*` but do not prove it. (iv) Applying any source-polydisc bound to `(BL)`/`(X_avg)` for actual Wilson: `OPEN` and obstructed by Gaussian countermodels. (v) `κ₅,κ₆` sharp bounds not needed for the above (exploratory values in `scratch/explore_k56.py`, not certified). **No top-tier/a breakthrough; Clay problem `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
