# Opening 7: higher-order Caratheodory transport bound, Herglotz/MGF constants, N_closure effectivity

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Wave:** report
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope statement.** Every new positive result below is a sharp complex-analysis lemma, an exact finite-volume/Wilson identity, or a finite algebraic/numerical check of prior transport constants. No actual 4D SU(2) Wilson zero-free strip, source-polydisc covariance bound, `(BL)`, `(H2)`, `B°`, or `E` is proved or refuted; all remain `OPEN`. External claims (rStation etc.) are unverified comparators only, never proof inputs.

---

## 0. Verdict at a glance

1. **New sharp higher-order Carathéodory-Schwarz lemma (`PROVED`).** If `G` is holomorphic on `|z|<r`, `Re G ≤ M`, and `G(z)=O(z^m)` at `0` (`m≥1`), then
   \[
   |G(z)|\le 2M\frac{(|z|/r)^m}{1-(|z|/r)^m}\qquad (|z|<r),
   \tag{0.1}
   \]
   sharp for every `m`, attained by `G_m(z)=-2M z^m/(1-z^m)` (and `Re G_m≤M`). For `m=1` this is the standard Carathéodory bound; for `m≥2` it replaces the previous "apply Carathéodory to `G` and divide by `z^m`" estimate and is smaller by a factor of order `e m` in the transport regime. Proof: `φ=G/(2M-G):D→D` has an `m`-fold zero, Schwarz gives `|φ(z)|≤(|z|/r)^m`, and `G=2Mφ/(1+φ)`.
2. **Sharpened transport bound for Smith's defect `D` (`PROVED-CONDITIONAL` on the zero-free domain).** In the setting of `E_ANALYTIC` Lemma 3.1, with `D(β;S)=16log Z_S-log Z_{2S}`, left extent `s`, Riemann modulus `ω`, zero order `m` at `0`: since `Re D≤4s|P_{2S}|`,
   \[
   |D(\beta_1;S)|\le 8s|P_{2S}|\,\frac{\omega^m}{1-\omega^m}.
   \tag{0.2}
   \]
   This strictly dominates both the `ρ=(1+ω)/2` bound (3.4) and the exact `ρ`-optimized bound of report, with improvement factor `≈ e m` in the interior (`m(1-ω)≥1`) and at least a factor up to `m` in the boundary regime. The critical width `δ* = πc_G/2 = 11/(6π) = 0.583568124670...` (SU(2)) is unchanged: decay still holds iff `δ>δ*`, and at `δ=δ*` the bound still diverges like `|P_{2S}|`.
3. **Exact effectivity audit of `N_closure` (`NUMERICAL` algebra, pure stdlib).** With the report conventions (`S=1`, `L=13`, `h=e^{20}`, `β_N=h+A_LN` central shooting, `n=L^N`, `m=4n`, `s=δ`), the first `N` with bound `≤2/137` is:
   | `δ` | leading formula | old `ρ=(1+ω)/2` | old optimal `ρ*` | new (0.2), `m=4n` | new, `m=n` |
   |---:|---:|---:|---:|---:|---:|
   | 0.70 | 2.551871654e9 | 2551871707.17 | 2551871705.55 | **2551871705.03** | 2551871708.27 |
   | `π/4` | 1.472125775e9 | 1472125809.09 | 1472125808.04 | **1472125807.70** | 1472125809.80 |
   | 1.00 | 7.134881353e8 | 713488155.56 | 713488154.91 | **713488154.70** | 713488156.00 |
   | 1.50 | 3.242130814e8 | 324213094.71 | 324213094.27 | **324213094.13** | 324213095.01 |
   | 2.00 | 2.097659671e8 | 209765978.36 | 209765977.98 | **209765977.86** | 209765978.62 |
   All prefactor/order improvements shift `N_closure` by `< 1` (new vs old mid) at `δ=1` and by `< 0.6` at `δ=.7`; `m=4n` vs `m=n` saves only `≈1.3`; `new−lead` is `19.36` at `δ=1`. Thus finite-size effectivity (`N≈10^8-10^9`, bound vacuous at feasible `N`) is governed by `πh/[2δ logL(1-δ*/δ)]`; only a larger strip width `δ` changes it materially (e.g. `δ=2` lowers it to `2.10×10^8`). `E` allows `K=K(h)`, so this is an effectivity caveat, not a logical error.
4. **Herglotz/source constants: sharp general bounds and a new centered-source improvement (`PROVED`).** The report polydisc constants `|∂^αF(0)|≤2Mα!/r^α` (mixed `2M/(r_jr_k)`, diagonal `4M/r_j²`, all sharp in the analytic class) reproduce. New: if `F(0)=0`, `Re F≤M`, and `F'(0)=0` (e.g. a centered source / mean-zero observable), then `F=O(h²)` and (0.1) gives
   \[
   |F(h)|\le 2M\frac{(|h|/r)^2}{1-(|h|/r)^2},
   \tag{0.3}
   \]
   improving the standard linear bound `2Mρ/(1-ρ)` pointwise (at `ρ=1/2`: `2M/3` vs `2M`). The derivative bound `|Var|≤4M/r²` is unchanged. Bounded-observable sources have the exact zero-free tube `ΣB_j|Im h_j|<π/2`; this does not give a uniform small covariance bound for Wilson, and exact Gaussian counterexamples (`Z(h)=exp(½h^TCh)` entire zero-free with `Θ(N)` `(BL)` leakage) still block any source-analyticity-only proof of `(BL)`.
5. **Zero-free strip/disc gaps: sharpness and exact single-plaquette improvement (`PROVED`).** For a finite torus with `P` plaquettes the positivity strip/disc `|Im β|<π/(2P)` is sharp in the class of symmetric probability measures on `[-P,P]` (`cosh(Pβ)`), and transport widths remain `570.6×` (`n=2`) to `3.74×10^{13}×` (`n=1012`) below `δ*`. For the actual one-plaquette SU(2) Wilson model `Z_0(β)=2I_1(β)/β`, `I_1(iz)=iJ_1(z)` gives all zeros on `±i j_{1,k}`; the exact strip is `|Im β|<j_{1,1}=3.8317059702...`, larger than `π/2` by `2.43934×`, with equality at the boundary zero `i j_{1,1}` (verified to `2.8×10^{-17}`). This is an exact finite-volume Wilson gap correction, not a 4D volume-uniform strip.
6. **Real log-MGF extremals: progress, caveat, OPEN (`NUMERICAL`/`OPEN`).** For real log-MGFs `F(h)=log E[e^{hX}]` with `Z` zero-free in `|h|<r`, the analytic-class sharp constant `4` (`Var·r²/M(r)≤4`) is not attained by tested probability laws. A symmetric two-point law `X=±a` (zero at `±iπ/(2a)`) saturates
   \[
   C_*=\frac{\pi^2/4}{\log\cosh(\pi/2)}=2.682087739965488\ldots .
   \tag{0.4}
   \]
   Random discrete/two-scale searches (`26` laws, grid complex Newton; beta-family continuous laws) found max `2.680995 < C_*`; whether `C_*` is the sharp constant for all real log-MGFs is `OPEN` (bounds `2.682088 ≤ C_real ≤ 4`). **Adversarial check (`COUNTEREXAMPLE` to a heuristic):** for the two-scale law `P(±3)=0.3`, `P(±0.2)=0.7`, the first imaginary-axis zero is at `θ=6.950946`, naively giving `Var·θ²/M=6.9533>4` (impossible); the true nearest zero is complex at `0.490585-1.054955i` (`|z|=1.163445`, residual `2.8×10^{-17}`), giving ratio `2.1339`. Imaginary-axis zero searches alone are unsafe; complex zeros are load-bearing.
7. **rStation / external comparators (`CLAIMED`, not inputs).** rStation #2 (`β_W<1/8`), #11 (`β_W<9/56≈0.1607`), #10 (`β_W<1/9≈0.1111`) are unverified AI-generated, fixed-spacing strong-coupling LSI/Dobrushin windows, all far below `δ*=0.5836`; they neither supply a zero-free strip through the crossover nor a source-polydisc covariance bound, and are not proof inputs. External status (Clay unsolved; KITP statements; Shoal #8/#11; OpenAI Oct package no gap; Alpöge-Sussman cite-only) is unchanged and credits are in §5.

---

## 1. New higher-order Carathéodory-Schwarz lemma and transport consequence

### 1.1 Lemma (PROVED)
Let `G:D_r→C` be holomorphic, `Re G≤M` on `D_r={|z|<r}`, and `G(z)=O(z^m)` as `z→0` for an integer `m≥1`. Then (0.1) holds. Sharpness: `G_m(z)=-2M z^m/(1-z^m)` satisfies `M-G_m=M(1+z^m)/(1-z^m)` with `Re(M-G_m)>0` on `D_r` (since `|z^m|<r^m` and `Re (1+w)/(1-w)=(1-|w|^2)/|1-w|^2>0`), `G_m=O(z^m)`, and at `z=ρ∈(0,r)` real `|G_m(ρ)|=2Mρ^m/(1-ρ^m)`.

**Proof.** Scale `r=1`. Since `Re G≤M`, `2M-G` has `Re(2M-G)≥M>0`; hence `φ:=G/(2M-G)` is holomorphic on `D` with `|φ|<1` (as `|G|^2<|2M-G|^2 ⇔ Re G<M`, and `<` extends by max principle). `φ=O(z^m)`. Schwarz's lemma applied to `φ(z)/z^m` gives `|φ(z)|≤|z|^m`. Solving, `G=2Mφ/(1+φ)`, so `|G|≤2M|φ|/(1-|φ|)≤2M|z|^m/(1-|z|^m)`. ∎

**Remarks.** (i) Coefficient consequence: `[z^m]G` attains `2M`; `|G^{(m)}(0)|≤2M m!` (same as report's sharp coefficient bound, now with a global pointwise form). (ii) For `m=1` (0.1) is the standard Carathéodory/Schwarz bound; the report `ρ`-optimization minimized the non-sharp composition `|G|≤2M|v|/(1-|v|)` then divided by `v^m`; the direct `m`-fold Schwarz step is strictly sharper whenever `m≥2` and `|v|>0`. (iii) `G_m` is not a real log-MGF (it has poles at `z^m=1` and is not entire), so sharpness is in the zero-free holomorphic class, not claimed for probability MGFs.

### 1.2 Sharp transport bound (PROVED-CONDITIONAL)
Let `Ω` be simply connected, `0,β_1∈Ω`, `Z_SZ_{2S}` zero-free on `Ω`, `s=sup_{β∈Ω}max(0,-Re β)`, `φ:Ω→D` Riemann map with `φ(0)=0` and `ω=|φ(β_1)|`, `D(β)=D(β;S)=O(β^m)` at `0`. Since `|Z_Λ(β)|≤e^{|P_Λ|(|Reβ|-Reβ)}` (`E_ANALYTIC` (2.1)), `Re log Z_Λ≤2s|P_Λ|` and `Re D≤16·2s|P_S|+2s|P_{2S}|=2sP_{2S}·(16·? )`: using `P_{2S}=16P_S`, `16·2sP_S=2sP_{2S}`, so `Re D≤4s|P_{2S}|=:M_D`. Apply Lemma 1.1 to `G=D∘ψ` (`ψ=φ^{-1}`): `|D(β_1)|≤2M_D ω^m/(1-ω^m)=8s|P_{2S}|ω^m/(1-ω^m)`. This is (0.2).

**Half-strip.** For `H_{s,δ}={Reβ>-s,|Imβ|<δ}`, `Φ_{s,δ}` as in `E_ANALYTIC` (3.2), (0.2) gives `|D(β_N)|≤8s|P_{2S}|ω^m/(1-ω^m)`. Along Smith tuning `β_N=h+A_LN+O(log^{21}N)`, `m≥n=L^N`, `ω=Φ_{s,δ}(β_N)`, `1-ω=2S_0/(sinh(π(β_N+s)/(2δ))+S_0)`, so:
- If `δ>δ*=πc_G/2`: `m(1-ω) ~ exp[N logL(1-δ*/δ)+O(1)]→∞`; `|D|→0` super-exponentially? (exponentially in `m(1-ω)`), so `E` closes eventually.
- If `δ≤δ*`: `m(1-ω)` stays bounded (at `δ=δ*`, `m(1-ω)→K*=2c(1-e^{-π})` for `m=cn`; with `m=4n`, `K*=8(1-e^{-π})=7.654...`); `1-ω^m→1-e^{-K}>0`, so the bound is `~8s|P_{2S}|e^{-K}/(1-e^{-K})→∞` like `n^4`; no closure.
Threshold unchanged; (0.2) dominates old bounds (grid check max ratio new/old-opt `=0.4975`; e.g. `m=100,ω=0.9` ratio `0.00370`).

### 1.3 N_closure exact audit (NUMERICAL algebra)
See table in §0.3. Conventions exactly as report: `S=1` (physical side), `n=L^N`, `L=13`, `A_L=c_GlogL`, `h=e^{20}`, `β_N=h+A_LN` (central shooting; the `O(1+R(h,N))` offset is not included - same order-of-magnitude effectivity estimate as report, whose `7.1349e8` at `δ=1` and `2.5519e9` at `δ=.7` reproduce as leading/old values). `P_{2S}=96n^4`, `s=δ`, `m=4n` (or `m=n` as noted). Root of `log bound=log(2/137)` via bisection in log-domain; script `checks.py` §C prints all values and checks `new ≤ old-opt ≤ old-mid`, and relative distance to leading formula `< 5.2×10^{-8}`. At feasible `N=5,10,20,40,100`, `log10(bound)≈3.31×10^8` (vacuous).

---

## 2. Herglotz/source bounds, real-MGF extremals, adversarial checks

### 2.1 General polydisc constants (`PROVED`; reproduced from report)
If `F` holomorphic on `|h_j|<r_j`, `F(0)` real, `Re(F(h)-F(0))≤M`, then for `α≠0`, `|∂^αF(0)|≤2Mα!/r^α`; mixed `2M/(r_jr_k)`, diagonal `4M/r_j²`, all sharp in the analytic class via `H=(1+z^α)/(1-z^α)`, `H=(1+zw)/(1-zw)`, `H=(1+z)/(1-z)`. General extremal for `G_m` above gives the same `2M` coefficient sharpness. Bounded source tube `ΣB_j|Im h_j|<π/2` for `Z(h)=E e^{h·φ}`, sharp by endpoint atoms.
New corollary (centered source): if `F'(0)=0` (mean-zero) then (0.3) holds on the disk `|h|<r` (using `m=2` in Lemma 1.1). At `|h|=r/2`, `|F|≤2M/3` vs standard `2M`. Still does not supply a uniform `M=O(r_jr_k)` polydisc at weak coupling; `(BL)` source obstruction (`Z(h)=exp(½h^TCh)` zero-free entire, `‖ΣD_y‖≳N`, `ε_X≥15/1472` RP / `15/271` product) is unchanged.

### 2.2 Real log-MGF search (`NUMERICAL`; sharp constant `OPEN`)
Normalize the zero-free disk radius to `r` (or use `r=r0` distance to nearest complex zero of `Z(h)=E e^{hX}`). Define `M(r)=max_{|h|≤r}Re log Z(h)=log max(E e^{rX},E e^{-rX})` (for real `X`, `|Z(x+iy)|≤E e^{xX}≤max(Z(r),Z(-r))`). Analytic Carathéodory gives `Var(X) r²/M(r)≤4` (sharp abstractly by `h_pos=2Mz²/(1+z²)`, not a log-MGF). Tested:
- symmetric two-point `±a`: `Var=a²`, zero radius `π/(2a)`, ratio `C*=(π²/4)/log cosh(π/2)=2.682087739965488`;
- Gaussian `e^{σ²h²/2}`: ratio exactly `2`; symmetric compound Poisson `exp(λ(cosh(ah)-1))`: `x²/(cosh x-1)≤2`;
- beta densities `(1-x²)^a` on `[-1,1]`: ratios `2.527` (`a=0`), `2.488` (`a=.5`), `2.459` (`a=1`), `2.420` (`a=2`);
- deterministic random two-scale discrete search: `26` laws, max `2.680995`;
- two-scale test case `P(±3)=.3, P(±.2)=.7`: imaginary-axis first zero `6.950946` (fake ratio `6.9533`, impossible vs `4`); true complex zero `0.4905854257−1.0549552115i`, modulus `1.163445125`, true ratio `2.133924`; residual `2.78×10^{-17}`. Normative warning: search complex zeros.
No tested counterexample to `C_real≤C*`; `C*` attained by two-point; `[2.682088,4]` is the proven sandwich for the real-MGF sharp constant (upper `4` analytic, lower `C*` attained). `OPEN`.

---

## 3. Zero-free strip/disc and single-plaquette Wilson exact gap

- **Finite-torus positivity strip/disc (`PROVED`, sharp in measure class):** `Z_Λ(β)=∫e^{βE}dU`, `E∈[-P,P]`. `Re Z_Λ(x+iy)=e^{-xP}∫e^{xE}cos(yE)dU>0` for `|y|<π/(2P)`; disc `|β|<π/(2P)`; sharp by `μ=(δ_P+δ_{-P})/2` giving `cosh(Pβ)`, zeros `±iπ/(2P)` (residual `6.1×10^{-17}` for `P=1,4,24,96`). Transport width ratios `δ*/[π/(192n^4)] = 570.65` (`n=2`), `9130.4` (`n=4`), `2.337×10^6` (`n=16`), `3.741×10^{13}` (`n=1012`); old `log2`/disc `4.532` weaker. `δ*` ratios to v4 discs `0.09`/`0.0026` remain `6.48`/`224`.
- **Single-plaquette SU(2) Wilson (`PROVED`):** `Z_0(β)=2I_1(β)/β`; `I_1(iz)=iJ_1(z)`, `J_1` has only real zeros, so `Z_0` is zero-free on `|Imβ|<j_{1,1}=3.8317059702075...` (zeros at `±i j_{1,k}`), sharp; improves `π/(2P)=π/2` by `2.439340×`; residual at `i j_{1,1}` `=2.83×10^{-17}`. This is finite-volume Wilson, **not** a 4D volume-uniform strip. 2D exact pinch theorem `ZEROS` Thm 2.1 and the report real-PF-gap/wide-strip transfer toy remain the standing obstructions for generic routes.

---

## 4. Status ledger

| Item | Status | Where |
|---|---|---|
| Higher-order Carathéodory-Schwarz `|G(z)|≤2M|z/r|^m/(1-|z/r|^m)`, sharp `G_m=-2Mz^m/(1-z^m)` | `PROVED` | §1.1, checks §B |
| Sharp transport `|D(β_1;S)|≤8s|P_{2S}|ω^m/(1-ω^m)`; dominates old/`ρ*`; threshold `δ*` unchanged | `PROVED-CONDITIONAL` | §1.2, checks §C |
| Exact `N_closure` table; shifts `<1` from prefactor/order; leading formula dominates; effectivity `10^8-10^9` | `NUMERICAL` algebra | §1.3, checks §C |
| General Herglotz multi-index constants; mixed `2M`, diagonal `4M` sharp | `PROVED` (reproduced) | §2.1 |
| Centered-source pointwise bound `|F|≤2Mρ²/(1-ρ²)` | `PROVED` | §2.1 |
| Real log-MGF `C* = 2.682087739965488` attained by symmetric two-point; real-MGF sharp `C_real∈[C*,4]` | `PROVED` lower / `OPEN` sharp | §2.2, checks §B |
| Two-scale imaginary-axis fake ratio `6.953>4` resolved by complex zero `|z|=1.163445`, ratio `2.134` | `NUMERICAL`/`COUNTEREXAMPLE` (heuristic) | §2.2, checks §B |
| Finite-torus strip/disc `π/(2P)` sharp in measure class; width ratios | `PROVED`/`NUMERICAL` | §3, checks §A |
| Single-plaquette exact strip `j_{1,1}=3.831706` (factor `2.43934`) | `PROVED` | §3, checks §A |
| Actual 4D Wilson strip `δ>δ*`; source-polydisc for `(BL)`; `(H2)`; `B°`; `E`; mass gap | none closed | `OPEN` |

---

## 5. External status, comparators, and credit lines

- **Clay:** unsolved (fetched 2026-12-23T03:06Z, `[internal archive]`); no proof of the mass gap is known.
- **KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25):** existence Lean validated under standard statements; no unique infinite-volume limit and no mass gap; release not an endorsement. Committee M. R. Douglas, D. J. Gross (chair), A. Jaffe, I. R. Klebanov, N. Nekrasov.
- **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 isolated/second-party rerun) and #11 (V-5 Alpöge-Sussman replay ~9h54m, standard axioms, SU(2), one observable, subsequential, no gap): open verification project, not a proof.
- **OpenAI October package:** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission`, Apache-2.0; Wightman QFT from lattice for compact simple G; no unique infinite volume, no mass gap. **Alpöge-Sussman:** `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, no files copied) - SU(2), subsequential, one observable, no gap. **Humanise/informalisation:** `hairer/humanise-yang-mills` PR #339 CC-BY-4.0 free-field control; `scottnarmstrong/yang-mills-informalization` Apache-2.0 map, 8 parts/32 units/989 statements.
- **Adjacent lower-dimensional / conditional reductions (not 4D input):** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0, 3D abelian Higgs/scalar QED3 (Balaban/`balaban-lean`); Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0. Francescato 3D SU(2) Hexagon `2612.00919v3`, `2612.03348v2` CC-BY-4.0. Smith Zenodo `24094979` (CC-BY-4.0, Hypothesis 10.16 open); One Cube/Hexagon `2610.00341v7`; v4 Preprints `202611.1282.v4` MIT repo `anaxia-research/4Y-M`; da Silva Jr Zenodo `25508176` (MIT); Rémondière `24287758`, Maloney `24628312`, George `23227070` (CC-BY-4.0); Agience/Sessford conditional OS-form. All `CLAIMED`/unrefereed, no weak-coupling seed.
- **Purity-bootstrap lineage (method template only):** OpenAI Haldane gap (Sept 24, 2026, `openai/math`), Grover arXiv:2611.07400, rStation #2/#4/#10/#11/#20 <https://rstation.ai/problems/yang_mills/papers> (AI-generated by `claude_ospina_2`/`whitelok`/`zobrist_bot`; no explicit licence found; cite only; unverified). Claimed fixed-spacing strong-coupling windows compared in §0.7: `β_W<1/8` (#2), `β_W<9/56≈0.1607` (#11), `β_W<1/9≈0.1111` (#10), vs SZZ (CMP 2023) `β_W<1/12`; all `CLAIMED`, not proof inputs.
- **Other external:** Piazza-Shen arXiv:2610.35286 (2D all-coupling LSI), Shen arXiv:2611.39042 (anisotropic semi-strong), Nissim arXiv:2510.22788 (U(N) 't Hooft), Misumi arXiv:2612.00849 (R²×T² flux), Yi Yu Zenodo `25530047` (certified β=6 SU(3) plaquette bounds, no licence; cite only), Meurice arXiv:2612.06189 (TRG roadmap). None closes 4D pure-YM weak coupling.
- **Internal inputs:** `research/E_ANALYTIC.md` (report), `research/ZEROS.md` (report), `research/ZERO_FREE_GAP_LEMMA.md` (report), `research/report.md`, `research/report.md`, `[internal archive]`, `research/H2_TRANSPORT.md`, `[internal archive]` (external survey). No shared files edited; no the public repository edits.

---

## 6. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` → `checks.log`, `checks_results.json` - Sections A-D: strip/disc/Bessel, higher-order Carathéodory & real-MGF/adversarial search, transport/n_closure, rStation comparator arithmetic. Run `python3 checks.py`; captured `checks.log` ends `ALL CHECKS PASSED` (exit 0; ~55 s).
- `explore_mgf*.py`, `explore_convex.py` - exploratory provenance for MGF extremal search; not needed for final checks.

**Open / blockers.** Actual 4D SU(2) Wilson zero-free strip of half-width `δ>δ*` through the crossover (and hence `E` via transport) is `OPEN`; block/Fisher-zero evidence points against it. Source-polydisc covariance for `(BL)` is `OPEN` and obstructed in the zero-free-analytic class by Gaussian models. Real-MGF sharp constant in `[2.682088,4]` is `OPEN`. `(H2)`, `B°`, `(BL)`, mass gap remain `OPEN`. No breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
