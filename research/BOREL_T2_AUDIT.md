# report - E3 Exploit-Computation: Opening 36 (Borel `t=2` / worldsheet cancellation)

**Slot:** report (E3 Exploit-Computation, Opening 36) · **Wave:** report
**Status:** COMPLETE for this slot's computational scope. No proof of 4D SU(2) mass gap or of `(H2)`; no counterexample to `(H2)`.
**Local artefacts (all pure stdlib, reproducible):**
- `the working archive` - this report.
- `the working archive` - exact/float checks, **55 PASS / 0 FAIL**, runtime <1 s.
- `the working archive` - captured `python3 checks.py` output (exit 0).
(`check_hyper.py` is an exploratory scratch script, superseded by `checks.py` §A7.)

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` as in the report rules; quoted internal tables are marked `QUOTE` in prose. No external unverified claim is upgraded here.

---

## 0. Verdict at a glance

1. **Stale-constant audit (`PROVED`, exact Fractions; §1).** The old area≤10 value `-5008/π` belongs to the superseded earlier working reports polynomial `2R^4+32R^8+224R^10` (`G'(1)=2504`). The corrected report area-10 coefficient `672` gives `G_{\le10}=2R^4+32R^8+672R^10`, `G'(1)=6984`, **`C=-13968/π`**. Exact cumulative checks reproduce every table entry: bulk `-16,-512,-13440,-14784,-637952` → `-666704/π`; `4^4` `-663132/π`; mixed cost-16 A `-11520/π`, B `-10752/π`; totals `-688976/π` (bulk) and `-685404/π` (`4^4`). Lateral jumps `2|C_num|e^{-2β}`: `10016→27936` (area≤10), `1333408` (bulk≤14), `1377952`/`1370808` (plus mixed). All numbers independently recomputed from exact series and rational arithmetic; support-count/amplitude inputs `224→672` are `QUOTE` report (not re-enumerated here).
2. **Exact hypergeometric log coefficients (`PROVED`; §2).** For `B S_ν(t)={}_2F_1(ν+½,½-ν;1;t/2)=C_ν log u+D_ν u log u+O(u² log u)`, `u=1-t/2`, exact `C_ν=(-1)^{ν+1}/π`, `D_ν=-(ν²-¼)C_ν` verified from the zero-balanced DLMF connection formula for `ν=0..11`; direct series vs connection formula agrees to `1.55e-15` (`ν=0..3`, `u=0.5,0.2`). The chain-rule `E_u(R_m)=+3/π` (`m=2j` odd) and `-8j(j+1)/π` (`m` even) verified exactly for `m=1..12`; landmark `E_u(I_3/I_1)=-16/π`. The monomial formula `C_Φ=-(2/π)(∏(2j+1)^{m_j})∑_{2j odd}m_j` reproduces mixed A/B `-11520/π`, `-10752/π` exactly.
3. **Constrained spin-sum cancellation (`PROVED` + one inherited-model erratum; §3).** For the shared-holonomy model of report §4.3, a **SU(2) Haar** holonomy has `∫_{SU(2)}e^{mβcosθ}dU=2I_1(mβ)/(mβ)` (not `I_0(mβ)` used there). Its weak-coupling Borel transform is `{}_2F_1(3/2,-1/2;1;t/(2m))`, nearest singular **`t=2m`** with **`C=+1/π`** (the circle/U(1)-measure toy `I_0(mβ)` has `C=-1/π`; location and cancellation unchanged, sign of `E_lim` flips: `-1/π` for SU(2), `+1/π` for circle). For every `m≥2` the Borel transform is analytic in `|t|<2m`, so `t=2` cancels; the actual SU(2) two-face constraint is exactly `m=2`, giving `I_1(2β)/β` and nearest branch `t=4`. A new exact **six-face cube-convolution** spin-sum testbed is recorded: `Z_cube(β)=Σ_{n≥0}(n+1)²[2I_{n+1}(β)/β]^6`; its `{0,π}` critical values are `0,4,8,12` (counts `1,15,15,1`), so the local `t=2` single-`π` saddle is absent in the real `{0,π}` sector; full complex-saddle classification of this toy is `OPEN`.
4. **Sectorial/consumer quantifier repairs (`PROVED` logic; §4).** Six repairs issued: (i) the `t≤2` obstruction forbids **lateral** Borel-Laplace approximation at rate `>t0`; for real series the leading lateral jump is purely imaginary `2πiCe^{-t0β}` and the **median** average cancels it, so no claim may be extended to median/sectorial resummation without a new analysis; (ii) disk analyticity `(B1)` must be stated for a zero-mode/log-subtracted renormalised series or on a punctured lateral sector (report `t=0` logs); (iii) chain-rule `C_Φ` requires a **finite** spin/rational expression and is not a termwise all-spin theorem; every nonconstant finite rational `Φ({R_j})` analytic at `1` keeps exponential rate `2` even when the leading log cancels; (iv) `(C2)` must quantify over all finite Minkowski sums including Borel-denominator zeros/poles; (v) `(2,2,1,1)` action-2 lift formula is for shapes `(2,2,L3,L4)`, not general legal shapes; (vi) constrained-model measure must be specified.
5. **Complex-saddle connectivity (`PROVED` restricted statement; §5).** On `X=(SL_2(C))^E`, critical values are constant on irreducible components of `{dA_C=0}` (report Prop. 1.1). Exact Gaussian-integer matrix arithmetic verifies the `(2,2,1,1)` action-2 saddle (`C=iσ_1,D=iσ_3,[C,D]=-I`, one `-I` and three `I` plaquettes) and its lifts `(2,2,2,1)` action `4`, `(2,2,2,2)` action `8`; the replicated lift defines a component of action `2L3L4`, disjoint for `L3L4≠1` from any action-2 component. It cannot be transported to legal `L^4` (`2·8·8=128`). This does not exclude other action-2 components on legal tori (`OPEN`).
6. **Legal-torus `a=2` membership (`PROVED` restricted exclusions/table; legal question `OPEN`; §6).** Complete 2D U(1) complex classification checked for `L=2..8` (values 14,51,146,339,686,1251,2114): no critical value equals `2/L²`; minimum positive values times `M` range `16.0,18.95,19.49,...,19.72` (>2). Constant abelian 4D flux `>2` for `L=2,4,8,16,32` (`16,19.48684,19.72336,19.73822,19.73915`); minimal real `{0,π}` cocycle link-star action `12`; wrapping plane `2L²≥128`; constant-link real action `≥2L^4≥8192` on `L=8`. Non-`{0,π}` real or nonunitary complex critical values at `A_C=2` on legal `L≥8` remain `OPEN`.
7. **External integration (report).** report's verified survey finds **no external estimate closing `E`, `(H1)`, `(H2)` or `P`**; all conditional reductions (Smith, One Cube/v4, da Silva, arhancanli, Agience, etc.) have open inputs and none supplies a `t=2` cancellation or legal-torus `a=2` exclusion. Strong-coupling `rStation`/LSI windows and 3D results (Francescato, Goldstein-Guevara) are comparators only, not 4D weak-coupling inputs. No external claim is used as a premise here.

---

## 1. Exact stale-constant and table audit (`PROVED`, exact Fractions)

**Conventions (earlier working reports):** `z=1/β`, `b_k^{(ν)}=(ν+½)_k(½-ν)_k/(k!2^k)`, `S_ν(z)=Σ b_k^{(ν)}z^k`, `R_m=S_{m+1}/S_1=I_{m+1}/I_1` (`m=2j`), `R=I_2/I_1`. Exact series coefficient ratio `b_k/b_{k-1}=((2ν+2k-1)(2k-2ν-1))/(8k)` implemented with `Fraction`.

Verified exact values:
- `R(z)=I_2/I_1=1-3z/2+3z²/8+3z³/8+...` (`R_1=-3/2`, `R_2=3/8`), `I_3/I_1=1-4z+6z²+...` (`R_1=-4`).
- `G_old=2R^4+32R^8+224R^{10}`: `G(0)=258`, `G_z(0)=-3756`, `G'(1)=2504`, `C=-5008/π` (**superseded earlier working reports value**, kept only for provenance).
- `G_{≤10}=2R^4+32R^8+672R^{10}`: `G(0)=706`, `G'(1)=6984`, `C=-13968/π` (**current corrected value**, report final).
- `G_{bulk,≤14}=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}`: `G(0)=24106`, `G_{z}(0)=-500028`, `G'(1)=333352`, `C=-666704/π`.
- `G_{4^4,≤14}` with `c_{12}=1233/2`, `c_{14}=22656`: `G(0)=47957/2`, `G'(1)=331566`, `C=-663132/π`.
- Cumulative table terms: `-16,-512,-13440,-14784,-637952`; partial sums `-16,-528,-13968,-28752,-666704`; `4^4` through 12 `-28764`, through 14 `-663132`.
- Mixed cost-16: A `(10/81)ρ_{1/2}^4ρ_1^6`, `ρ_{1/2}=2R` (`C=-4/π`), `ρ_1=3Q` (`C=0`): `∂_RΦ(1)=5760` (`∂_{ρ_{1/2}}=2880`), `C=-2·5760/π=-4·2880/π=-11520/π`. B `(3/256)ρ_{1/2}^{13}ρ_{3/2}`, `ρ_{3/2}=4R_{3/2}` (`C=-8/π`): derivatives `2496` and `96`, `C=-4·2496/π-8·96/π=-10752/π`.
- Totals + mixed: `-688976/π` bulk, `-685404/π` on `4^4`; lateral jumps `2π|C|e^{-2β}=2|C_num|e^{-2β}`: old `10016`, corrected area≤10 `27936`, bulk≤14 `1333408`, bulk+mixed `1377952`, `4^4`+mixed `1370808` (`C_num=πC`; consistent conventions earlier working reports).
- report two-plaquette rational model: `g'(1)=166676/12053`; `Cov(δ=1)` derivative `-2/125`, `C=666704/(1506625π)`; `Var(δ=1)` derivative `-18/125`, `C=6000336/(1506625π)`; `R^4` truncation `Cov C=16/(125π)`, `Var C=144/(125π)` - all exact Dual-number checks pass.

**Audit conclusion.** `-5008/π` is stale *only* for the area≤10 polynomial; no contradiction remains if provenance is stated. Every corrected number in earlier working reports that depends on report arithmetic checks exactly. Support counts/amplitudes behind `672`, `616`, `22784`, `1233/2`, `22656` are `QUOTE` from report final CSV/report; our checks verify arithmetic and series consistency (`G(0),G_z(0)`), not support enumeration.

---

## 2. Exact hypergeometric logarithm coefficients (`PROVED`)

For `ν=n+1`, `S_ν` and `B S_ν(t)={}_2F_1(a,b;1;t/2)`, `a=ν+½`, `b=½-ν`, `a+b=1`, `u=1-t/2`:
\[
\mathcal B S_\nu(t)=C_\nu\log u+D_\nu u\log u+O(u^2\log u),\qquad
C_\nu=-\frac1{B(a,b)}=\frac{(-1)^{\nu+1}}{\pi},\qquad
D_\nu=-ab\,C_\nu=-(\nu^2-\tfrac14)C_\nu .
\]
Checks: DLMF zero-balanced prefactor `P=(-1)^ν/π` gives `C=-P`, `D=-Pab`; exact for `ν=0..11`. Direct series `B(t)=Σb_k t^k/k!` vs connection formula agrees to `1.55e-15` at `u=0.5,0.2` for `ν=0..3`. Product/ratio rules: for `fg`, `C_{fg}=f_0C_g+g_0C_f`; `E_u(fg)=f_0E_g+g_0E_f-2C_gf_1-2C_fg_1`; ratio `C_{f/g}=C_f-C_g`. For `R_m=S_{m+1}/S_1`: `C_{R_m}=((-1)^m-1)/π` (`-2/π` for `m=2j` odd/half-integer spin; `0` for `m` even/integer spin), and
\[
E_u(R_m)=\begin{cases}+3/\pi,&m\ \text{odd},\\-8j(j+1)/\pi=-2m(m+2)/\pi,&m=2j\ \text{even},\end{cases}
\]
verified exactly for `m=1..12`; `E_u(I_3/I_1)=-16/π` (`m=2`). For powers, `C_{R^A}=A C_R` and `E_u(R_j^A)=A E_u(R_j)` when `C_{R_j}=0`; for half-integer `R` powers `C_{R^A}=-2A/π`, matching `C_{c_A R^A}=-2A c_A/π`.

**Quantifier repair:** the chain rule `C_Φ=-(2/π)∑_{2j\ \mathrm{odd}}∂_{R_j}Φ(1)` is for a **finite** rational expression in finitely many `R_j` analytic at `1` (or a convergent finite linear combination). It is not a theorem for the all-spin sum; O-C1 (earlier working reports) proves the termwise coefficient series has non-decaying terms `(2j+1)` and is nonuniform at `β→∞`.

---

## 3. Constrained spin sums: exact cancellation and an inherited-model erratum

### 3.1 Shared-holonomy model `C_m` (`PROVED`; erratum to report §4.3)

Let `m` SU(2) plaquettes be constrained to the same holonomy `U∈SU(2)` with the SU(2) Haar measure. Using the Weyl class measure `dμ(θ)=(2/π)\sin²θ\,dθ` (`θ∈[0,π]`) and `∫_0^π e^{z\cosθ}\sin²θ\,dθ=π I_1(z)/z`:
\[
\widetilde Z_m(β)=\int_{SU(2)}e^{-mβ(1-\cosθ)}dμ(θ)=e^{-mβ}\frac{2I_1(mβ)}{mβ}
\sim e^{mβ}\frac{2}{(mβ)\sqrt{2πmβ}}\,S_1(mβ).
\]
Hence
\[
\mathcal B S_1(mβ)\big|_{\text{formal }z=1/β}(t)
=\sum_{k\ge0}\frac{b_k^{(1)}}{m^k}\frac{t^k}{k!}
={}_2F_1\!\Big(\tfrac32,-\tfrac12;1;\frac{t}{2m}\Big),
\]
analytic for `|t|<2m`, with a single log branch at **`t=2m`**, coefficient **`C=+1/π`**, subleading `D=-3/(4π)` in `u=1-t/(2m)`. For `m≥2`, `t=2` is **not** a singularity; the nearest nonzero branch is `t=2m` (`m=2→4`, `m=6→12`). The `m=2` model is exactly the two-face constraint `U_1U_2=I` (and equals the pair convolution at identity): `Z=∫_{SU(2)}e^{2β\cosθ}dμ=I_1(2β)/β`, Borel `{}_2F_1(3/2,-1/2;1;t/4)`, nearest `t=4`.

**Erratum E-324-1 (`report §4.3`).** report wrote `e^{-mβ}I_0(mβ)` and `b_k^{(0)}`, `{}_2F_1(½,½;1;t/(2m))`, `C=-1/π`, numerical `E(t_0)→+1/π`. That is correct for a **circle/U(1)-like** measure `dθ` toy (`∫e^{mβ\cosθ}dθ∝I_0(mβ)`), not for SU(2) Haar measure. For SU(2) Haar the function is `2I_1(mβ)/(mβ)`, `C=+1/π`, and `E_k=k t_0^k[z^k]/k!→-C=-1/π` (opposite sign). The location `t=2m`, the absence of any `t=2` branch for `m≥2`, and the qualitative cancellation conclusion are unchanged. report's numerical extraction table is valid for the circle model; it should not be labelled SU(2) Haar.

### 3.2 Exact six-face cube-convolution spin sum (`PROVED` identity; branch location part `OPEN`)

Let `w_β(g)=e^{β\cosθ(g)}` be a class function on SU(2), expanded in orthonormal characters `χ_j` (`∫χ_jχ_k dg=δ_{jk}`):
`w(g)=Σ_{j≥0}d_j\hat w_j χ_j(g)` with `c_n=2I_{n+1}(β)/β`, `\hat w_j=d_j c_{2j}`, `d_j=2j+1`. Using `\widehat{f*g}_j=\hat f_j\hat g_j/d_j` and `χ_j(I)=d_j`:
\[
Z_{\mathrm{cube}}(β):=w_β^{*6}(I)=\int_{SU(2)^5}\prod_{i=1}^5 w_β(g_i)\,w_β((g_1\cdots g_5)^{-1})\,dg_i
=\sum_{n=0}^{∞}(n+1)^2\left(\frac{2I_{n+1}(β)}{β}\right)^6 .
\]
The normalization is checked exactly by the `m=2` identity `Σ_{n≥0}(n+1)^2 c_n(β)^2=I_1(2β)/β` through `β^6` (all coefficients exact Fractions: `1,1/2,1/12,1/144`), and by the direct small-`β` series of `c_n`: `c_0=1+β²/8+β⁴/192+...`, `c_1=β/4+β³/48+...`, `c_2=β²/24+...`. The cube series yields exact coefficients
`Z_cube=1+(3/4)β²+(17/64)β⁴+(185/3072)β⁶+...`.

**Real `{0,π}` sector (`PROVED` exact combinatorics):** if all six face holonomies are central `±I`, the ordered product constraint is `(-1)^{#(-I)}=+1`, so only even cardinalities occur: actions `A=2k` with counts `C(6,k)`: `k=0,2,4,6 → A=0,4,8,12`, counts `1,15,15,1`. Thus the single-`-I` face (`A=2`, source of the `t=2` Bessel branch) is forbidden exactly as in the 4D cube-parity argument, and the minimal non-flat `{0,π}` action is `4` (pair constraint `t=4`). **Caveat (`OPEN`):** noncentral real or nonunitary complex critical points of the constrained product manifold are not classified; the exact identity above alone does not prove absence of complex critical values at `A_C=2` or of a `t=2` Borel branch of `Z_cube`. This is a clean new finite-spin constrained testbed, not a 4D proof.

---

## 4. Sectorial / consumer quantifier repairs (`PROVED` logic; propositions as restated)

- **R1 (measure in constrained models).** Insert “with SU(2) Haar measure” / distinguish circle toy; use `I_1(mβ)/(mβ)` for SU(2), `I_0(mβ)` for circle; state Stokes sign accordingly (E-324-1 above).
- **R2 (lateral vs median).** The exact obstruction “a positive singularity at `t0≤2` with nonzero Stokes coefficient forbids a Borel-Laplace remainder with rate `c_r>t0`” is correct for **lateral/one-sided** Borel sums, where the ambiguity is complex `2πiC e^{-t0β}`. For a real series on the positive real axis, `C` is real, the leading lateral jump is purely imaginary, and the **median average** `(F^+ + F^-)/2` cancels it exactly. Hence: (a) no statement about lateral Borel sums may be quoted as “no median/sectorial resummation can exceed `t0`”; (b) median/sectorial error is controlled by the next singularity or by a separate real-exponential contribution and is **OPEN**; (c) the dyadic-budget failure `2^{(1-2/c_*)k}` applies only when a lateral approximation with complex error of that magnitude is used.
- **R3 (disk analyticity `(B1)`).** On a fixed finite torus the weak-coupling expansion has `t=0` zero-mode/log/loglog sectors (report: `logZ=-(9V-3)/2 logβ+loglogβ+O(1/logβ)`). `(B1)` must either assume a renormalised/log-Borel-subtracted series or be stated for a lateral sector excluding `t=0`; quantifier order should read `∃c_1>c_*, C,η,… ∀n≥2, L≥2n+4, ∀real gauge-invariant f, ∀β≥β_0(c_r): …` (constants independent of `n,L,f,β`). Original earlier working reports mostly fix this informally; make it explicit in any public statement.
- **R4 (finite-spin chain rule vs all-spin tail).** `C_Φ` requires finite rational spin expressions; for every nonconstant finite rational `Φ({R_j})` analytic at `1`, the Borel radius stays `2` even if the leading log cancels (higher `(t-2)^k log` branch persists; rate remains 2). The all-spin log sum is nonuniform (O-C1) and cannot be used termwise at weak coupling.
- **R5 (`(C2)` quantifiers).** “No lower-singularity convolution hits 2” must quantify over all finite Minkowski sums of input singularities and all zeros/poles of analytically continued Borel denominators in ratios/variances/logs; an isolated off-axis critical value does not create a positive-axis Laplace jump but still violates disk `(B1)` unless a contour is specified.
- **R6 (shape quantifiers).** State the `(2,2,1,1)` action-2 saddle and `(2,2,L3,L4)` lift formula explicitly for all `L3,L4≥1`; do not quote it as “no critical value at 2 on any 4D torus” nor as covering general legal shapes `L1,L2,L3,L4≥8`.
- **R7 (stale constants).** Any text using `-5008/π` must say it is for the superseded report area≤10 polynomial `2R^4+32R^8+224R^{10}`; current corrected numbers are `-13968/π` (area≤10), `-666704/π` (bulk≤14), `-663132/π` (`4^4`≤14), totals `-688976/π` and `-685404/π`.
- **R8 (Stokes/observable coefficient).** Existence of a critical value at `2` does not by itself imply a nonzero `t=2` branch for a specific normalized H2 form; the quantifier is `∃` critical point **and** nonzero thimble/observable projection. Conversely a special normalization cancellation does not remove the branch generically (report finite-support counterexamples).
- **R9 (legal-torus scope).** All exclusion statements (`{0,π}` min `12`, abelian flux `>2π²`, 2D U(1) lift, constant-link real `≥2L^4`) are for stated sectors and real/unitary or specified complex sectors; no exclusion of all non-`{0,π}` real or nonunitary complex critical values at `A_C=2` on legal `L≥8` tori is proved.

---

## 5. Complex-saddle connectivity: exact finite checks and a restricted lemma

**Lemma (restricted connectivity; `PROVED`).** Let `V_Λ={dA_C=0}⊂(SL_2(C))^{E}` for a finite periodic 4D torus shape `Λ`. On each irreducible component of `V_Λ`, `A_C` is constant (report Prop. 1.1). If `U_c` is a critical configuration on shape `(2,2,1,1)` replicated in directions `3,4` to shape `(2,2,L3,L4)`, the lift `U_c^{(L3,L4)}` is critical and lies in a component with `A_C≡2L3L4` by constancy; for `L3L4≠1` that component contains no critical point of action `2`. Hence no continuous critical-locus path inside that component can carry the nonlegal action-2 saddle to a legal shape while preserving the action. This does **not** rule out other components of `V_Λ` with action `2` at `(2,2,L3,L4)` or on general legal tori (`OPEN`).

Exact Gaussian-integer verification (`checks.py` §D):
- `C=iσ_1`, `D=iσ_3`; `C²=D²=-I`; `[C,D]=-I`; `A=-C`, `B=-I`, `E=D`.
- 2x2 torus links give plaquettes `{ -I, I, I, I }`, action `2`; all central ⇒ every link's traceless residual vanishes.
- Exact 4D periodic lifts: `(2,2,1,1)` has `24` plaquettes all central, `1` equal `-I`, action `2`; `(2,2,2,1)` has `48`, `2` equal `-I`, action `4`; `(2,2,2,2)` has `96`, `4` equal `-I`, action `8`. Formula `A=2L3L4`; legal `(2,2,8,8)` gives `128`.
- Constant-link `(1,1,1,1)` saddle `g_1=C,g_2=D,g_3=g_4=I`: one commutator `-I`, five `I`, action `2`, all central; `L^4` lift action `2L^4` (`32` at `L=2`, `8192` at `L=8`).

**No full connectivity claim.** For legal tori neither the number nor the arrangement of irreducible components of `V_Λ` at action `2` is known; the finite set `V_crit(Λ)` is guaranteed finite only for finite `Λ`, and the dependence on `L` is unclassified.

---

## 6. Legal-torus `a=2` membership: checked exclusions and tables

### 6.1 Complete 2D U(1) complex classification (`PROVED`; table `NUMERICAL` exact enumeration)

With link phases `a_μ(x)∈C`, `z_p=e^{iθ_p}`, `s_p=sinθ_p`, stationarity gives `s_p=s_q` for adjacent plaquettes ⇒ `s_p=s` constant on the dual graph. Plaquette holonomies are the two roots `z_+=κ+is`, `z_-=-z_+^{-1}=-κ+is`, `κ²+s²=1`; `N_+`, `N_-=M-N_+`, `m=N_+-N_-`, torus integrability `(-1)^{N_-}z_+^m=1`, `A_{2D}=M-κm`, `M=L²`. Classification:
- flat `A=0`;
- `m=0`: requires `M` even and `N_-=M/2` even (`4|M`, i.e. even `L`), continuous family with fixed `A=M=L²`;
- `0<|m|<M`: `z_+^m=±1` root of unity, `κ∈[-1,1]`, `A≥M-|m|≥1>2/M`;
- `|m|=M`: roots `z_+^M=±1`, minimum `A≥2M\sin²(π/(2M))>2/M` for `M≥4` (using `\sin x>2x/π`).

Exact enumeration for `L=2..8` (`#values`, min positive critical value, `2/M`, product):
| L | M | #values | min positive | 2/M | min·M |
|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 14 | 4.0 | 0.5 | 16.0 |
| 3 | 9 | 51 | 2.1056 | 0.222222 | 18.9504 |
| 4 | 16 | 146 | 1.217927 | 0.125 | 19.48684 |
| 5 | 25 | 339 | 0.785421 | 0.08 | 19.635524 |
| 6 | 36 | 686 | 0.546921 | 0.055556 | 19.689152 |
| 7 | 49 | 1251 | 0.402289 | 0.040816 | 19.712177 |
| 8 | 64 | 2114 | 0.308177 | 0.03125 | 19.72336 |

No value equals `2/L²=2/M` for any `L=2..8`; `min·M>2` in every case. Thus no 2D U(1) critical configuration lifts by `L²` replication to 4D action `2` (`PROVED` for all `L≥2` via the analytic bounds; table is a consistency check).

### 6.2 4D exclusions and open status

- **Constant abelian flux (`PROVED` arithmetic):** `A=L^4(1-\cos(2πn/L²))`: `L=2,4,8,16,32` (n=1) → `16, 19.4868397, 19.7233596, 19.7382179, 19.7391469`, all `>2`; limit `2π²`.
- **Real `{0,π}` (`PROVED`/`QUOTE`):** cube parity forbids single `-I` face on tori with both transverse sides `>1`; minimal nonempty cocycle on `L≥3` is six-face link-star action `12`; wrapping `Z_2` plane cost `2L²≥128` at `L=8` (support search ≤5 quoted from report, not rerun).
- **Real constant-link translation-invariant sector (`PROVED`):** non-flat critical point requires active `α_i=π/2`, `f≥2`, so `A=L^4 f≥2L^4≥32` (`≥8192` on `L=8`).
- **Non-legal explicit value-2 points (`PROVED`/`COUNTEREXAMPLE` to dimension-only absence):** `(2,2,1,1)` lift action `2` and `(1,1,1,1)` constant-link action `2` (exact Gaussian arithmetic above); not legal tori.
- **Legal `L^4`, `L≥8` (`OPEN`):** neither existence nor absence is proved for (i) non-`{0,π}` real critical points with `A=2`; (ii) nonunitary complex critical points with `A_C=2`; (iii) atypical values/pinches at `a=2` on noncompact `SL_2(C)` fibers; (iv) H2-specific Borel zeros/convolution coincidences at `2`; (v) full H2 weak-coupling Borel branch.

---

## 7. Integration of verified report external findings

`the working archive` (snapshot 2026-12-23 04:20Z, checks 97/0) is the verified external survey: no external source closes `E/H1/H2/P`; no 4D weak-coupling LSI/`H2`/SDPI theorem; an external public claim October package proves Wightman QFT from Wilson lattice but no unique infinite-volume limit and no mass gap; Shoal issues #8/#11 closed verification/statement checks, not a gap proof; Alpöge-Sussman cite-only, unlicensed, subsequential SU(2) one observable; strong-coupling `rStation` `β_W<9/56` and 3D Francescato/Goldstein-Guevara results are comparators only; arhancanli/Smith/One Cube/v4/da Silva etc. have open inputs. For Opening 36 the survey supplies **no direct input**; its conditional-reduction thresholds (e.g. `0.058`, `2/137`, `1/46`) and strong-coupling windows are unrelated to the `t=2` Bessel/complex-saddle question. Credit lines required by report for external material: Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only, no licence); rStation AI preprints (cite only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); scottnarmstrong/humanise-yang-mills (CC-BY-4.0); Yi Yu Zenodo 25530047 (cite only); Misumi 2612.00849; Shen 2611.39042; Piazza-Shen 2610.35286; Nissim 2510.22788. No external files were copied; only `the working archive` conclusions were integrated.

---

## 8. Status table and OPEN items

| Item | Result | Label |
|---|---|---|
| Stale `-5008/π` vs corrected `-13968/π` area≤10; full cumulative table | Exact arithmetic verified; `-5008` superseded; corrected bulk `-666704/π`, `4^4` `-663132/π`, totals with mixed `-688976/π`, `-685404/π` | `PROVED` arithmetic; counts `QUOTE` report |
| Hypergeometric `C_ν,D_ν`; chain-rule `E_u(R_m)` | Exact for `ν=0..11`, `m=1..12`; direct vs connection `1.55e-15` | `PROVED` |
| Shared-holonomy `C_m` | SU(2) Haar: `2I_1(mβ)/(mβ)`, Borel `2F1(3/2,-1/2;1;t/(2m))`, `C=+1/π`, nearest `t=2m`; circle toy `I_0`, `C=-1/π`; no `t=2` for `m≥2` | `PROVED` + erratum E-324-1 |
| Cube-convolution 6-face spin sum | Exact identity `Σ(n+1)²c_n^6`; `{0,π}` actions `0,4,8,12` (counts 1,15,15,1); full complex-saddle classification | identity/combinatorics `PROVED`; Borel branch `OPEN` |
| Sectorial/consumer quantifiers | 9 repairs R1-R9 (median vs lateral, `t=0` log-Borel, finite-spin, `(C2)`, shapes, stale constants, Stokes projection, legal scope) | `PROVED` logic repairs |
| Complex-saddle connectivity | Action-2 `(2,2,1,1)` saddle and lifts `2L3L4` exact; lifted component disjoint from action-2 for `L3L4≠1`; other components not excluded | restricted lemma `PROVED`; full `OPEN` |
| 2D U(1) classification / flux / `{0,π}` / constant-link exclusions | Tables L=2..8, no `2/L²`; flux `>2`; star 12; real constant-link `≥2L^4` | `PROVED` (+`NUMERICAL` table) |
| Legal `L≥8` `a=2` membership | non-`{0,π}`/complex critical values, pinches, H2 convolution/zeros | `OPEN` |
| Full 4D `(H2)` / mass gap | Neither proved nor refuted | `OPEN` |

**Blockers / next actions.** (1) Uniform absence/presence of legal-torus complex critical values at `A_C=2` requires a new localization/algebraic-geometry theorem or explicit legal-torus critical point; finite computations here cannot close it. (2) Median/sectorial Borel error for the actual H2 forms is not bounded by the lateral-jump argument; needs separate analysis. (3) Cube-convolution toy noncentral saddle classification remains open; if solved it would give a clean exact constrained spin-sum analogue of 4D cube parity. (4) Support enumeration `672/616/22784/1233/2/22656` remains quoted from report; re-enumeration was outside this slot's time budget.

## 9. Submission status

Public submission prepared via `the release process/submit_public.py --wave report --slot report` (theme `block`) to the private inbox for integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; `the public repository` untouched. Status line to be updated after submission.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
