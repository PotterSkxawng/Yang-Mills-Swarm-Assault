# Integrator card

- **Exact claims / labels:**
  1. **Independent Lean lock audit (`PROVED`, exact text scan of the 1,077-file snapshot).** Confirms **14** non-strict `0 ≤ βB`/`0 ≤ c.βB` sites in **12** files (10 binder hypotheses + 4 statement/body sites, including `Main10_1.lean:93`), **3** strict `0 < ...βB` sites in 2 files, **0** `βB ≤`/`βB <` upper-bound sites, and **4** `7 ≤ κs`/`7 ≤ c.κs` sites in 4 files. A broader regex sweep finds no overlooked qualified form. Eleven `βB` tokens in `CH1_4_2.lean`/`CH2_4_1.lean` are complex/error-term variables, not coupling positivity locks. The `β_B=0` finite-depth collapse witness is exact: `γ_B=1, θ_B=1, κs=7, g_j=1/2` satisfies the summation bound through `n=63` (`64·g^7=1/2`) and fails at `n=64` (`65·g^7=65/128>1/2`).
  2. **Sharp band criterion with a new separate second-comparison threshold (`PROVED`, exact band algebra).** On Smith-admissible histories with `u_N=h≥h_1=γ^{-2}+2E`, `4Eγ^2≤1`, `G=1/(γ^{-2}+δ)`, `δ=min(A_L/2,2E)`, `D'=3A_L/2+2E`, `E_*=max(2E-A_L/2,0)`: (i) the first comparison holds for every such history iff `D'G≤R_1(β)` (inherited criterion, independently swept over 147 parameter sets); (ii) **new:** the second comparison alone holds for every such history iff `E_*G≤R_1(β)`. Since `E_*≤D'`, (i) implies (ii), but the converse fails in a nonempty region: `A=1, E=1, β=1/10, γ^2=1/10` gives `E_*G=1/7≤R_1=21/100<D'G=1/3`, with Smith-admissible witness `(14,21/2,12)` that satisfies the second comparison and violates the first. Exhaustive `N=2, h=12, step 1/2` enumeration in this region gives **101** admissible histories, **33** first-comparison failures, **0** second-comparison failures.
  3. **Ambient-hypothesis wording erratum (`PROVED` exact counterexample to the unqualified definition).** The inherited two-bound `band_ok` definition omits the third Smith band inequality `u_m≥(u_n+A_L(n-m))/2` and the ambient condition `4Eγ^2≤1`. Under `4Eγ^2≤1` the third inequality follows from the lower difference bound and floor `u_n≥γ^{-2}`; without it, `A=1,E=2,q=1`, witness `(7,3/2,5)` satisfies the two difference bounds and floor but fails the third inequality. The sharp-criterion statements must state the ambient `4Eγ^2≤1`/third Smith inequality explicitly. No mathematical change under the actual Smith setting; scope repaired.
  4. **Extended finite-state enumeration (`PROVED`, exact rational exhaustion).** Reproduces the inherited `q=1/26` count **789** admissible histories with **0** comparison failures and the `q=1/25` count **289** with exactly **2** failures, first `(31,51/2,29)`; under the `4Eγ^2≤1` test parameters the strict and two-bound band definitions agree on every enumerated history. Adds **3,630** extended admissible histories (`q=1/26, N=4 h=h_1 step 1`; `N=2 h=h_1+1/2 step 1/2`) with **0** failures.
  5. **Exact `κ=6` sharp allowance (`PROVED` exact rational bracket).** For `κ=6` the sharp uniform allowance is `Θ_6^{sharp}=h_1^{-3}+(2/A_L)^3 ζ(3,1+2γ^{-2}/A_L)`, since `S_6(h)=h^{-3}+Σ_{i≥1}(h-2E+A_L i/2)^{-3}` is strictly decreasing in `h≥h_1`, so the supremum is attained at `h_1`. At `A=1,E=1,γ=1/2,h_1=6`: `Θ_6^{sharp}∈[0.059802467,0.059803343] < 17/64=0.265625` (ratio 4.4416); at `A=2,E=1,γ=1/2`: `[0.029024437,0.029024553]`. Factorization checked for `κ=5,6,7,8,10`. `κ=6` is the least integer for a bounded allowance (`κ-6=0`); `κ=5` gives unbounded `g_n^{-1}=h^{1/2}`; printed `κ_0≥7` and `κ_*>6` are sufficient, not sharp.
  6. **`β_B`/`E_±` arithmetic (`PROVED` exact rational).** Reconfirms `R_1(1/7)=15/49`, `R_2(1/7)=15/64`, `R_2(1/1000)=2001/1002001`; `β_B=100` witness `A=1/3,E=1/4,D'=1,C_8=16,γ^2=10^{-10},θ_B=1` satisfies all three `(4.28)` inequalities and `4Eγ^2≤1`; order-lock cap equivalence `γ^2≤15/(49D')`; `E_±` defect endpoint `±512` at `S=2,E_+=E_-=1`, ratio to seed `2/137` exactly `35072`.
  7. **New finite-group finite-box defect testbed (`PROVED` exact integer/rational; model scope only).** Exact transfer-matrix partition functions for 2D `Z_2` gauge (`w(0)=2,w(a≠0)=1`) on `L=2,3,4` tori: `Z_2(2×2)=1312` (agrees with direct brute-force torus sum), `Z_2(3×3)=10078208`, `Z_2(4×4)=2821109972992`; defect `D=16 log Z(2)-log Z(4)` certified in `[86.200775981,86.200775981]` (rational interval width `<10^{-6}`), certifiably `>2/137`. For 2D `Z_3` gauge (`w(0)=3,w(a≠0)=1`): `Z_3(2×2)=53217` (brute-force agrees), `Z_3(3×3)=38463514767`, `Z_3(4×4)=6568413997932705537`; `D` certified in `[130.785326693,130.785326693]` (width `<10^{-6}`), also `>2/137`. Also reproduces the inherited 4D free-scalar defect bracket `[11.9011973,11.9012764]` tightly at `11.901211327`. These are low-dimensional finite-group/model illustrations of the extensive-bound defect no-go, **not** 4D SU(2) Wilson.
  8. **Publisher-PDF text-layer provenance audit (`QUOTE (PUBLISHER PDF TEXT LAYER)`; explicitly not page images).** Server-side text extraction of the Project Euclid open-access publisher PDFs confirms LF2 (CMP 122, pp. 355-392, 38 pages) p. 355 Theorem 1, the statement that the proof of Theorem 2 "has not been published yet", p. 356 `E_-, E_+` independent of `k, T_η, U_k`, and p. 389 "take β0 = 1/7"; confirms RG1 (CMP 109, pp. 249-301, 54 pages) p. 259 header and `(0.30)`. Local LF2/RG1 wayback files remain HTML/XML shells, so direct page-image verification remains `OPEN` in this lane; the new extraction upgrades those passages from OCR-only to publisher-PDF text-layer evidence without claiming page-image closure.
- **Scope.** Exact finite/rational band algebra, finite-state enumeration, Lean/TeX text-lock audit, publisher-PDF text extraction, and low-dimensional finite-group/free-scalar model testbeds. **No actual 4D SU(2) Wilson UV-OS transfer, existence, mass-gap, `(I1)`, `(I2)`, or seed `E` claim.** `(3.132)` remains printed without proof; `βB≤1/7` is still absent from Lean; no Lean build is claimed.
- **Constants.** `R_1(β)=β(2+β)`, `R_2=R_1/(1+β)^2`; `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `D'=3A_L/2+2E`; `E_*=max(2E-A_L/2,0)`; `G=γ^2/(1+δγ^2)`; `Θ_6^{sharp}(A=1,E=1,γ=1/2)∈[0.059802467,0.059803343]`; separation region `E_*G=1/7≤21/100<D'G=1/3`; Lean counts `14/12`, `4/4 κs`, `3` positive, `0` upper; `Z_2` defect `86.200775981...`, `Z_3` defect `130.785326693...`; `±512`, `35072`.
- **Files.** `certify.py` (pure Python 3 stdlib, deterministic; **99 PASS / 0 FAIL**), `certify.log`, `seed_rerun.log` (inherited suite rerun 92 PASS / 0 FAIL), `work/lfr2_jina.txt`, `work/rg1_jina.txt`, `work/lfr2_jina_pages.json`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary.** Independent exact L3 certification: Lean/TeX lock audit, refined sharp band thresholds with a new second-comparison separation region and ambient-hypothesis erratum, exact κ=6 optimal allowance, new 2D Z_2/Z_3 finite-group finite-box defect testbed, and publisher-PDF text-layer confirmation for LF2/RG1 with direct page-image residual explicitly open.
- **Opening exploited.** Inherited L3 certification and page-image audit package; residual LF2 pp. 355-356, 389 and RG1 p. 259 text locks; the unexamined separate second-comparison threshold on the Smith-admissible band class; lack of finite-group gauge-box defect computations tied to `B4/E_±`.
- **Ledger item moved.** **L3** (B4/`β_B`/`E_±`/`κ_*≥7`/band criterion/print locks and page-image audit): added exact separate second-comparison threshold and separation region; repaired ambient `4Eγ^2≤1` statement scope; certified `κ=6` optimal allowance bracket; confirmed corrected 14/12 Lean lock register with broader audit; added exact 2D `Z_2`/`Z_3` finite-group finite-box defect certificates; upgraded LF2/RG1 to publisher-PDF text-layer evidence while keeping direct page-image verification `OPEN`. Actual Wilson remains `OPEN`.

---

## 1. Opening exploited and result map

The inherited L3 state left four live openings relevant to computation/certification: (a) the band criterion had a single joint threshold `D'G≤R_1`, without isolating the second comparison; (b) the `band_ok` finite-state definition omitted the third Smith band inequality and the ambient hypothesis `4Eγ^2≤1`; (c) the `κ=6` sharp allowance was bounded only at one point without an explicit optimal formula; (d) LF2/RG1 remained OCR-only while finite-group lattice-gauge computations were absent. This slot addresses all four with pure-stdlib exact certificates and adds a toy-to-Wilson scope audit. The inherited certification suite was rerun independently (`seed_rerun.log`, 92 PASS / 0 FAIL) before building the new suite.

## 2. Lean / TeX lock audit

Read-only scan of all 1,077 `.lean` files in the audited snapshot:

- Non-strict `0 ≤ βB`/`0 ≤ c.βB`: **14 occurrences in 12 files**. The 14-site set is exactly: `Admission2.lean:369`, `BalabanB4.lean:80`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `Main10_1.lean:93`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71`, `UVStability.lean:179`, `UVStability.lean:262`. The four statement/body sites are `BalabanB4.lean:80`, `Extensive1.lean:339`, `Main10_1.lean:93` (`0 ≤ c.βB`), `UVStability.lean:262`; the other ten are binder hypotheses.
- A broader regex for `0 ≤ <any-binder-prefix>.βB` and `0 < <any-prefix>.βB` finds no additional positivity site. The eleven `βB` tokens in `CH1_4_2.lean`/`CH2_4_1.lean` are complex/error-term variables, not B4 coupling locks.
- Strict `0 < ...βB`: **3 occurrences in 2 files**: `Main10_1.lean:184`, `Main10_1.lean:238`, `MGw_8.lean:123`.
- Upper-bound `βB ≤` or `βB <`: **0 occurrences**.
- `7 ≤ κs`/`7 ≤ c.κs`: **4 occurrences in 4 files**: `BalabanB4.lean:80`, `Extensive1.lean:339`, `Main10_1.lean:93`, `UVStability.lean:262`. No other qualified `7 ≤ ...κs` form exists.
- `β0` (the distinct B6 variable, e.g. `B6_3.lean:545`, `B6_4.lean:486`, `LFRx_1.lean:352`) has 23 `≤/= 1/7` sites in 8 files and is not the B4 `βB`.
- Raw lines containing `βB` total 123; containing `κs` total 257, which explains why broader raw counts do not change the lock inventory.
- `β_B=0` collapse witness: with `γ_B=1, θ_B=1, κs=7, g_j=1/2`, the comparisons hold trivially at `β_B=0`; the summation condition is `(n+1)/128 ≤ 1/2`, i.e. `n≤63`. It holds at `n=63` and fails at `n=64` (`65/128>1/2`).

Smith `sec03.tex` anchors: SHA-256 prefix `513bc045c7911986`; line 213 `(B4)`; line 215 `(0.31)`; line 618 `h_1=γ^{-2}+2E`; lines 2673-2674 `β_B∈(0,1/7]`, `κ_*>6`; line 2682 `D'γ^2≤(1+β_B)^2-1`; lines 607-611 contain `4Eγ^2≤1`; Remark 4.7 contains the "This is a reading ... not a printed statement" disclaimer. `κ_*≥7` is absent from TeX.

## 3. Sharp band criterion: new separate second-comparison threshold and scope repair

**Setting.** Let `A_L>0, E>0`, `D'=3A_L/2+2E`, `E_*=max(2E-A_L/2,0)`, `δ=min(A_L/2,2E)`, `β>0`, `R_1=β(2+β)`, `γ^2=q>0`, `4Eq≤1`, `h_1=q^{-1}+2E`, and let `(u_0,...,u_N)` be Smith-admissible: `u_N=h≥h_1`, `u_j≥q^{-1}`, and for all `m<n`, `A_L(n-m)/2-2E≤u_m-u_n≤3A_L(n-m)/2+2E` and `u_m≥(u_n+A_L(n-m))/2`. Define `G=(q^{-1}+δ)^{-1}`.

**Envelope and first comparison (checked).** For `k<N`, the lower difference bound gives `u_k≥h+A_L(N-k)/2-2E≥q^{-1}+A_L/2`; at `k=N`, `u_N≥q^{-1}+2E`; hence `u_k≥q^{-1}+δ=U` for every `k`, so `1/u_k≤G`. The upper difference bound gives `u_m-u_n≤3A_L t/2+2E≤D't`. Therefore `u_m/u_n≤1+D'tG`. If `D'G≤R_1`, then `1+D'tG≤1+tR_1≤(1+R_1)^t=(1+β)^{2t}` by Bernoulli, so the first comparison `g_n≤(1+β)√t g_m` holds. Conversely, if `D'G>R_1`, the witness `u=[U+D',U]` if `2E≤A_L/2`, or `u=[U+D',U,h_1]` if `2E>A_L/2`, is Smith-admissible under `4Eq≤1` and has `u_0/u_1=1+D'G>(1+β)^2`, violating the first comparison at `(0,1)`.

**New Theorem (separate second-comparison threshold).** The second comparison `g_m≤(1+β)g_n` (equivalently `u_n≤(1+β)^2u_m`) holds for every Smith-admissible history with `h≥h_1` iff `E_*G≤R_1`.

*Proof.* If `u_n≤u_m`, the ratio is at most 1. If `u_n>u_m`, the lower difference bound at `t=n-m` gives `u_n-u_m≤2E-A_L t/2≤2E-A_L/2=E_*`; hence `u_n/u_m≤1+E_*/u_m≤1+E_*G`. If `E_*G≤R_1`, this is `≤1+R_1=(1+β)^2`. Conversely, if `E_*G>R_1` (so `E_*>0`), the witness `[U,h_1]` has `h_1=U+E_*`; it is Smith-admissible: the lower bound at `t=1` is equality, `u_0=U≥q^{-1}`, and the third inequality holds because `4Eq≤1` gives `q^{-1}≥4E`, so `U-(h_1+A_L)/2=(q^{-1}-2E)/2≥0`. Its ratio `h_1/U=1+E_*G>(1+β)^2` violates the second comparison. ∎

**Separation region and exact enumeration.** Choose `A_L=1,E=1,β=1/10,q=1/10`: `D'=7/2`, `E_*=3/2`, `δ=1/2`, `G=1/(10+1/2)=2/21`. Then `E_*G=1/7=0.142857≤R_1=21/100=0.21` while `D'G=1/3=0.3333>R_1`. The witness `u=(14,21/2,12)` is Smith-admissible, satisfies the second comparison for all pairs (`u_1/u_0=3/4<1`, `u_2/u_1=8/7<1.21`, `u_2/u_0=6/7<1.21`) and violates the first (`u_0/u_1=4/3>1.21`). Exhaustive enumeration of all half-integer grid histories with `N=2`, `h=h_1=12`, `step=1/2` under the floor and all three band inequalities gives **101** admissible histories, **33** first-comparison failures, and **0** second-comparison failures. This sharply separates the two comparison thresholds. Since `E_*≤D'`, the joint first threshold `D'G≤R_1` remains the exact threshold for both comparisons together.

**Ambient-hypothesis wording erratum.** Under `4Eq≤1`, `u_n≥q^{-1}≥4E` gives `u_m≥u_n+A_L t/2-2E≥(u_n+A_L t)/2`, so the third Smith inequality is automatic from the lower difference bound and floor. Without `4Eq≤1`, this fails: `A_L=1,E=2,q=1,h_1=5`, `U=q^{-1}+A_L/2=3/2`, witness `(7,3/2,5)` satisfies the two difference bounds (`u_0-u_1=11/2≤D'=11/2`, `u_1-u_2=-7/2=A_L/2-2E`) and floor `u_j≥1`, but fails `u_1≥(u_2+A_L)/2=3`. Thus statements of `band_ok`/sharp-criterion need the ambient `4Eq≤1` (or third Smith inequality) written explicitly. This is a scope/wording repair, not a change to the actual Smith theorem where (s03:eq:gamma) enforces `4Eγ^2≤1`.

**Systematic sweep.** The sharp first-criterion witness construction was checked over 147 rational parameter sets spanning both regimes `2E≤A_L/2` and `2E>A_L/2`, with `crit<=>witness comparisons pass` holding throughout and the second threshold witness `[U,h_1]` verified on every `E_*>0` case.

## 4. Finite-state enumeration and κ=6 sharp allowance

**Enumeration.** Using the exact Fraction code in `certify.py`:

- `A=1,E=2,β=1/10,q=1/26` (`D'G=11/53≤21/100<D'q=11/52`): `N=1,2` step `1/2` and `N=3` step `1` at `h=h_1=30` produce **789** admissible histories, **0** comparison failures, and no strict-vs-two-bound mismatch.
- Extended same `q`: `N=4,h=h_1,step=1` plus `N=2,h=h_1+1/2,step=1/2` produce **3,630** admissible histories, **0** failures.
- `q=1/25` (`D'G=11/51>21/100`): `N=2,h=29,step=1/2` gives **289** admissible histories, exactly **2** failures, first `(31,51/2,29)`.
- Separation region `A=1,E=1,β=1/10,q=1/10`: `N=2,h=12,step=1/2` gives **101** admissible, **33** first failures, **0** second failures.

**κ=6 optimal allowance.** For band-admitted histories with `u_n=h≥h_1`, `Σ_{j≤n}g_j^6≤h^{-3}+Σ_{i=1}^∞(h-2E+A_L i/2)^{-3}=:S_6(h)`. Every term is strictly decreasing in `h` for `h≥h_1`, so the supremum over `h≥h_1` is `S_6(h_1)`. Summing the series:

\[
\Theta_6^{\rm sharp}=h_1^{-3}+\Bigl(\frac{2}{A_L}\Bigr)^3\zeta\bigl(3,\ 1+\frac{2(h_1-2E)}{A_L}\bigr)
=h_1^{-3}+\Bigl(\frac{2}{A_L}\Bigr)^3\zeta\bigl(3,\ 1+\frac{2\gamma^{-2}}{A_L}\bigr).
\]

Exact rational bounds from partial sums plus integral tail:

- `A=1,E=1,γ=1/2,h_1=6`: `Θ_6^{sharp}∈[0.059802467,0.059803343]` (width `<10^{-6}`), strictly below the inherited displayed allowance `17/64=0.265625` (factor 4.4416).
- `A=2,E=1,γ=1/2,h_1=6`: `Θ_6^{sharp}∈[0.029024437,0.029024553]`, also below `17/64`.

Factorization `g^κ+Cg^{κ-2}=g^{κ-6}(g^6+Cg^4)` was checked exactly for `κ∈{5,6,7,8,10}`. For `κ=6` the RHS factor `g_n^{κ-6}=1` is bounded; for `κ=5` it is `g_n^{-1}=h^{1/2}` unbounded as `h→∞`; for `κ=7` it is `g_n=h^{-1/2}→0`. Thus `κ=6` is the least integer giving a bounded uniform allowance; printed `κ_0≥7` and `κ_*>6` are conservative sufficient choices.

## 5. β_B / E_± arithmetic checks

- `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `R_2(1/8)=17/81`, `R_1(1/8)=17/64`; `R_2(1/1000)=2001/1002001`.
- Order-lock cap equivalence `γ^2≤15/(49D')` verified exactly across 12 `(A_L,E,q)` combinations.
- `β_B=100` witness: `A_L=1/3, E=1/4` gives `D'=1`, `R_1(100)=10200`, `R_2(100)=10200/10201`; `γ^2=10^{-10}`, `C_8=16/(3A_L)=16`, `θ_B=1`; `D'γ^2≤R_1`, `2Eγ^2≤R_2`, `(γ^2+C_8)γ^4≤θ_B`, and `4Eγ^2≤1` all hold. Thus `1/7` is a source-normalization choice, not an algebraic ceiling.
- `E_±` defect bound endpoint: `16(E_++E_-)S^4=512` at `S=2,E_+=E_-=1`; ratio to `2/137` is exactly `35072`; `log 2>1/2>2/137` exact.

## 6. New finite-group finite-box defect testbed

For a finite abelian group `Z_n` in two spacetime dimensions, with lattice torus `L×L`, links `h_{t,x}, v_{t,x}∈Z_n`, plaquette holonomy `h_{t,x}+v_{t,x+1}-h_{t+1,x}-v_{t,x} mod n`, and weight `w(0)=n`, `w(a≠0)=1`, the partition function is `Z_n(L)=Tr(T^L)` for the transfer matrix

\[
T_{x,y}=\sum_{V\in Z_n^L}\prod_{i=0}^{L-1} w\bigl(x_i+V_{i+1}-y_i-V_i\bigr),
\]

whose size is `n^L×n^L`. Exact integer matrix exponentiation and direct brute-force torus enumeration for `L=2` agree.

| group | `L=2` `Z` | `L=3` `Z` | `L=4` `Z` | `D=16 log Z(2)-log Z(4)` certified bracket |
|---|---|---|---|---|
| `Z_2` | `1312` | `10078208` | `2821109972992` | `[86.200775981, 86.200775981]` (width `<10^{-6}`), `>2/137` |
| `Z_3` | `53217` | `38463514767` | `6568413997932705537` | `[130.785326693, 130.785326693]` (width `<10^{-6}`), `>2/137` |

All transfer matrices are symmetric and positive-entry; `Z_n(2×2)` matches the direct brute-force sum. The exact logs are certified by rational atanh-series intervals with binary range reduction. For comparison, the inherited 4D free-scalar defect recomputed here is bracketed at `11.901211327` (within its inherited `[11.9011973,11.9012764]`). The finite-group values are much larger than both the seed `2/137` and the free-scalar value, illustrating that a `B4`-type two-sided extensive envelope alone cannot force a small finite-size defect. This is a 2D finite-group lattice-gauge model, not 4D SU(2) Wilson.

## 7. Publisher-PDF text-layer audit for LF2 / RG1 (not page images)

Local wayback captures for LF2 (`lfr2_wayback.pdf`) and RG1 (`rg1_wayback.pdf`) remain HTML/XML shells, while CRE and PBG local scans are real PDFs and their rendered page images are present with hashes (`cre_p-13.png`, `cre_p-14.png`, `cre_p-20.png`, `cre_p-21.png`, `pbg31r100-31.png`, `avg-19.png`, `avg-24.png`).

New in this slot: server-side PDF-to-text extraction of the Project Euclid open-access publisher PDFs, stored read-only as local evidence:

- LF2 (CMP 122, 1989, pp. 355-392, DOI `10.1007/BF01238433`; URL `https://projecteuclid.org/download/pdf_1/euclid.cmp/1104178467`): `work/lfr2_jina.txt` (94,969 bytes, SHA-256 prefix `9416ca937f5564be`; 38 pages). Extracted text confirms p. 355 Theorem 1; the statement that the proof of Theorem 2 "has not been published yet"; p. 356 `E_-, E_+` independent of `k, T_η, U_k`; and p. 389 "take β0 = 1/7" in the example sentence.
- RG1 (CMP 109, 1987, pp. 249-301, DOI `10.1007/BF01215223`; URL `https://projecteuclid.org/download/pdf_1/euclid.cmp/1104116842`): `work/rg1_jina.txt` (132,551 bytes, SHA-256 prefix `12ab7bc1877e01a9`; 54 pages). Extracted text confirms the p. 259 running header `Renormalization Group Approach to Lattice Field Theories 259` and the `(0.30)` display context.

This is **publisher-PDF text-layer evidence, not a page-image read**. It upgrades those passages beyond the earlier OCR-only copy and finds no contradiction with inherited quotations, but direct page-image verification of LF2 pp. 355-356/389 and RG1 p. 259 remains `OPEN` in this lane. The PBG `(3.132)` page-image status is unchanged: printed without proof (`CLAIMED` as literal B2), bypass unchanged.

## 8. Toy-to-Wilson overclaim audit and final labels

1. **Band criterion / κ / β_B results** are exact finite/rational band-system algebra and finite-grid enumeration; none is an actual Wilson RG trajectory theorem, UV-OS transfer proof, or existence theorem.
2. **Finite-group `Z_2/Z_3` 2D gauge defect** is a 2D finite-group finite-box model; it is not 4D SU(2) Wilson, not a counterexample to Balaban/Smith, and does not instantiate `E_±` for Wilson. It only illustrates the limitation of extensive-bound arguments.
3. **4D free-scalar defect** is a non-gauge model; recomputation is an arithmetic check, not a gauge result.
4. **Publisher-PDF text extraction** is not a page image; no page-image closure is claimed for LF2/RG1. No Lean build was run; the `14/12` lock count includes `Main10_1.lean:93` and confirms `βB≤1/7` remains absent.
5. **Wording errata recorded:** (i) state ambient `4Eγ^2≤1`/third Smith band inequality with the sharp criterion; (ii) distinguish the joint first threshold `D'G≤R_1` from the separate sharp second threshold `E_*G≤R_1`; (iii) `κ=6` is the least integer for a bounded allowance, while printed `κ_0≥7` is sufficient not sharp; (iv) `βB≤1/7` is not an algebraic ceiling.
6. **Actual 4D SU(2) Wilson existence, UV-OS transfer, `(I1)`, `(I2)`, seed `E`, mass gap, and the Clay problem remain `OPEN`.** No toy, finite-group, finite-state, free-model, conditional, or source-text result is presented as an actual-Wilson proof.

## 9. Reproduction, files, credits

From this slot's directory, run:

```sh
python3 certify.py > certify.log
```

Result: `TOTAL PASS=99 FAIL=0`, pure Python 3 stdlib, deterministic, read-only on shared inputs. `seed_rerun.log` records the inherited L3 certification suite rerun: `TOTAL PASS=92 FAIL=0`.

External credits: T. Bałaban, Comm. Math. Phys. 122 (1989) 355-392, DOI `10.1007/BF01238433`, and Comm. Math. Phys. 109 (1987) 249-301, DOI `10.1007/BF01215223`, open-access publisher PDFs hosted by Project Euclid, text extracted server-side via `https://r.jina.ai/` (no publisher PDF bytes copied into this report; local text evidence only). A. T. Smith, Zenodo 24094979, CC-BY-4.0 (unrefereed) for the TeX/Lean snapshot. Prior campaign inputs: inherited L3 certification and page-image audit packages, Smith TeX/Lean snapshot, and existing CRE/PBG page-image renders; no external unlicensed material copied, no shared files edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
