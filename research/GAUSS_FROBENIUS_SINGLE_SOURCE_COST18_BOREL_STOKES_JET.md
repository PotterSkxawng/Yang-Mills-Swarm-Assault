# Independent Gauss-Frobenius Route to the Cost≤18 Borel-Stokes Jet: Closed Single-Source Theorem, No Cancellation, and Stokes Jump

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (alternative-route exact formal Borel algebra): a recursion-free Gauss-Frobenius / single-source evaluation of the `t=2` logarithmic jet, with three exact theorems: (i) the zero-balanced Gauss connection theorem gives `Q_j(S_ν)=(-1)^{ν+1}(ν+1/2)_j(1/2-ν)_j/(j!)²`; (ii) the exact product rule is equivalent to `C_{fg}=C_f Â_g+C_g Â_f` and `Â_{fg}=Â_f Â_g` for `C_f(x)=Σ j!Q_j(f)x^j`, `Â_f(x)=Σ (-2)^m a_m(f)x^m`, giving the single-source theorem for every monomial; (iii) every ratio factor `ρ_{n/2}=(n+1)S_{n+1}/S_1` has `C_R Â_{S_1}²=C_{S_{n+1}}Â_{S_1}-C_{S_1}Â_{S_{n+1}}`, so all factor and monomial jets follow from truncated exact polynomial arithmetic alone.
  2. `PROVED-CONDITIONAL` (exact rational computation on the certified 23-monomial cost≤18 connected-odd ledger; enumeration completeness inherited, all amplitude tables independently re-summed): complete corrected cost≤18 jet through `u³ log u`:
     `Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`; `G0=1,124,746`, `G1=-29,498,956`; new cost-18 shift `ΔQ0=-3,860,480`, `ΔQ1=-202,691,584`, `ΔQ2=-2,556,370,816`, `ΔQ3=-41,130,808,256/3`, `ΔG0=124,512`, `ΔG1=-3,517,312`.
  3. `PROVED` (exact no-cancellation): every one of the 23 monomial terms has `Q0,Q1,Q2,Q3<0`; the aggregate exact signs are `Q0..Q14<0`, `Q15>0`, `Q16<0`, `Q17>0`, `Q18<0`, all nonzero. No finite-order cancellation occurs in the log jet through `u^18 log u`; individual monomial coefficients can change sign at `Q4` (e.g. the area-4 term has `Q4=135/64>0`), so the aggregate negativity is a property of the exact summed ledger, not of termwise positivity beyond `Q3`.
  4. `PROVED` (exact lateral Stokes jump and descendants): `ΔG(β)=2i e^{-2β} Σ_{N≥0} σ_N β^{-N}` with `σ_N=(-1)^N N! Q_N/2^N`; `σ0=-38,000,400`, `σ1=915,575,996`, `σ2=-21,234,143,413/2`, `σ3=629,276,828,575/8`, `σ4=-53,376,077,905,147/128`, `σ5=859,725,939,503,989/512`; every `σ_N` is nonzero for `N=0..18`. Leading magnitude `2π|C_log|=76,000,800`; exact ratio `E_u/(2C_log)=228,893,999/9,500,100=24.093851538404859…`; second ratio `Q2/(2Q0)=21,234,143,413/76,000,800=279.3936828691277…`. Descendants `πC_Φ`, `πE_{u,Φ}` for `log(1+G)`, `G/(1+G)`, `2G/(1+G)²` are all nonzero (exact table in §6); the variance-model composition flips the sign of the leading coefficient but not its nonvanishing.
  5. `PROVED` finite audit facts: amplitude tables re-summed exactly (details in §3); a per-orbit seed CSV carries 105 rows/4,392 supports covering eight of the nine missing monomials, with the ninth heavy monomial `(1³,2⁵,3¹)` amplitude `2/81=16·(1/648)` present in the monomial-sum JSON (used here); no amplitude mismatch.
  6. `OPEN`: actual 4D SU(2) Wilson existence, mass gap, H2, O4c, Wall-II; all-order Borel cancellation beyond cost 18; area-20 and higher coefficients; continuum/legal-torus consequences.
- **Scope:** exact finite `8⁴`-lattice strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette activity and its formal Borel algebra at `t=2`. Not an actual 4D SU(2) Wilson theorem. No toy/adjacent-dimension claim is lifted.
- **Constants:** full jet `Q=(-38,000,400, -1,831,151,992, -21,234,143,413, -629,276,828,575/6, -53,376,077,905,147/192, -859,725,939,503,989/1920, -7,265,311,502,233,307/15360)`; `G0=1,124,746`, `G1=-29,498,956`; `K=38,000,400=-Q0`; `β¹⁸=-7,963,164,917/547,930,452,787,200`; `Δ_new Q0..Q2=(-3,860,480,-202,691,584,-2,556,370,816)`.
- **Files:** `alternative_route.py` → `alternative_route.log` (`38 PASS / 0 FAIL`, `ALL ASSERTIONS PASS`, pure Python 3 stdlib exact `Fraction`); this report.
- **One-line public summary:** An independent recursion-free Gauss-Frobenius single-source proof reproduces the complete corrected cost≤18 Borel-Stokes jet (`Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`), proves no finite-order cancellation (`Q0..Q14<0`, all `Q0..Q18` nonzero), and shows the lateral Stokes jump is nonzero through `β^{-18}`.
- **Opening exploited:** the completed cost≤18 connected-odd monomial ledger (old boundary-support terms, nine cost≤16 missing even-spin monomials, five cost-18 monomials) and the corrected-partial jet stopped at cost≤16; the open question was the exact cost-18 extension, exact cancellation vs Stokes jump, and an independent route not relying on the recursive product-rule chain.
- **Ledger item moved:** cost≤18 Borel-Stokes jet/log terms moved from corrected-partial/OPEN to complete with an independent alternative proof of the evaluation and exact constants, exact no-cancellation proof through `u^18 log u`, and exact nonzero lateral Stokes jump/descendants.

---

## 1. Opening → result → ledger status change

The previously corrected-partial `t=2` jet included the old boundary-support terms and the nine cost≤16 missing even-spin monomials and stopped at `(Q0,Q1,Q2)=(-34,139,920, -1,628,460,408, -18,677,772,597)`. The completed connected-odd cost≤18 inventory adds 397 orbits / 20,672 supports in five monomials with exact amplitude sums

\[
(1^8,2^5):\frac{10}{243},\quad
(1^{10},2^4):\frac{29}{1296},\quad
(1^{12},2^3):\frac{7}{1152},\quad
(1^{14},2^2):\frac{3}{32},\quad
(1^{16},2^1):\frac{275}{512}.
\]

Here `1,2,3` denote `ρ_{1/2}, ρ_1, ρ_{3/2}`. Evaluating these five monomials in the exact Borel algebra and adding them to the corrected-partial jet gives the complete corrected cost≤18 jet in §4. Every `Q_N` is nonzero through `N=18`, `Q0..Q14<0`, and the leading lateral Stokes coefficient is `σ0=Q0=-38,000,400≠0`.

**Status change:** the cost≤18 corrected Borel-Stokes jet/log-term item is no longer partial: the cost-18 extension is computed, the no-cancellation question is answered exactly (finite-order and through `u^18 log u`), and the Stokes jump is decisively nonzero. Scope remains the exact finite spin-network/formal Borel algebra; all actual-Wilson targets remain `OPEN`.

## 2. Alternative route: three exact theorems

Conventions: `z=1/β`, `u=1-t/2`, and near `t=2`

\[
B f(t)=\sum_{N\ge0} A_N u^N\log u+\text{analytic},\qquad Q_N:=\pi A_N\in\mathbb{Q}.
\]

For integer `ν≥1`, `S_ν(t)=₂F₁(ν+1/2, 1/2−ν; 1; t/2)` with raw coefficients `a_m(S_ν)=(ν+1/2)_m(1/2−ν)_m/(m!2^m)`, and `ρ_{n/2}=(n+1)S_{n+1}/S_1`.

### 2.1 Gauss-Frobenius log-germ (Theorem 1, `PROVED`)

Let `a=ν+1/2`, `b=1/2−ν`, so `a+b=1` (zero-balanced case) and `w=t/2`. The Gauss connection theorem at `w=1` gives

\[
{}_2F_1(a,b;a+b;w)
=\frac{\Gamma(a+b)}{\Gamma(a)\Gamma(b)}
\sum_{j\ge0}\frac{(a)_j(b)_j}{(j!)^2}
\bigl[2\psi(j+1)-\psi(a+j)-\psi(b+j)-\log(1-w)\bigr]\,(1-w)^j .
\]

Since `Γ(a+b)=Γ(1)=1` and `1/(Γ(a)Γ(b))=sin(πa)/π=(−1)^ν/π` for `a=ν+1/2`, the coefficient of `log u = log(1−w)` in `S_ν(t)` is `−(−1)^ν (a)_j(b)_j/(j!)²`. Multiplying by `π` yields the exact log-germ formula

\[
Q_j(S_\nu)=(-1)^{\nu+1}\frac{(\nu+1/2)_j(1/2-\nu)_j}{(j!)^2}\qquad(j\ge0).
\]

The raw series is equivalently generated by the hypergeometric ODE recurrence

\[
b_0=1,\qquad b_{k+1}=\frac{(k+1/2)^2-\nu^2}{2(k+1)}\,b_k,
\]

which the script checks against the Pochhammer formula for `ν=1..7` through order 18.

### 2.2 Exponential form of the product law and single-source theorem (Theorem 2, `PROVED`)

The seed product rule is

\[
Q_N^{fg}=\frac1{N!}\sum_{n+m=N}(-1)^m2^m n!\left(Q_n^f a_m^g+Q_n^g a_m^f\right),\qquad a_m^f=[t^m]f.
\]

Define the exponential generating series `C_f(x)=Σ_{j≥0} j!Q_j(f)x^j` and the scaled raw series `Â_f(x)=Σ_{m≥0}(-2)^m a_m(f)x^m`. Then the coefficient of `x^N` in `C_f Â_g` is `Σ_{n+m=N} n!Q_n^f (-2)^m a_m^g`; adding the symmetric term and dividing by `N!` is exactly the product rule:

\[
C_{fg}(x)=C_f(x)Â_g(x)+C_g(x)Â_f(x),\qquad Â_{fg}(x)=Â_f(x)Â_g(x).
\]

By induction on the number of factors, for any monomial `∏_i f_i^{m_i}`,

\[
C_{\prod f_i^{m_i}}(x)=\sum_i m_i\, C_{f_i}(x)\,Â_{f_i}(x)^{m_i-1}\prod_{k\ne i}Â_{f_k}(x)^{m_k},
\qquad Q_N=\frac1{N!}[x^N]C .
\]

The ordinary analytic coefficients are recovered by `[t^m]f = (-2)^{-m}[x^m]Â_f`. At order zero this gives the closed-form leading-log identity used as a cross-check:

\[
Q_0(\prod\rho_{n/2}^{m_n})=-2\prod_n(n+1)^{m_n}\sum_{n\ \mathrm{odd}}m_n .
\]

The script verifies the single-source theorem against the direct recursive product rule for all 23 ledger monomials through order 18.

### 2.3 Recursion-free closed formula for the `ρ` factors (Theorem 3, `PROVED`)

Write `R_{n/2}=S_{n+1}/S_1`, so `ρ_{n/2}=(n+1)R_{n/2}`. In the product algebra, `S_{n+1}=R_{n/2}\cdot S_1` gives

\[
C_{S_{n+1}}=C_R Â_{S_1}+C_{S_1}Â_R,\qquad Â_R=Â_{S_{n+1}}\,Â_{S_1}^{-1}.
\]

Eliminating `Â_R` gives the truncated-power-series identity

\[
C_R(x)=\frac{C_{S_{n+1}}(x)Â_{S_1}(x)-C_{S_1}(x)Â_{S_{n+1}}(x)}{Â_{S_1}(x)^2},
\]

so `C_{ρ_{n/2}}=(n+1)C_R`, `Â_{ρ_{n/2}}=(n+1)Â_R`. Since `Â_{S_1}(0)=1`, all inversions are valid in `Q[[x]]`. This uses only explicit hypergeometric series and polynomial arithmetic: no recursive quotient/product-rule jet computation. The script asserts exact agreement of this closed formula with the direct recursive factor jets for `n=1,2,3` and all orders `0..18`:

\[
\begin{aligned}
Q(\rho_{1/2})&=(-4,\ 6,\ -21/4,\ 29/8,\ -585/256,\ 3699/2560,\ldots),\\
Q(\rho_1)&=(0,\ -48,\ 36,\ -21,\ 87/8,\ -351/64,\ldots),\\
Q(\rho_{3/2})&=(-8,\ 12,\ -789/2,\ 797/4,\ -11337/128,\ 48243/1280,\ldots).
\end{aligned}
\]

## 3. Certified ledger audit

The script reads the seed tables read-only and recomputes every aggregate from `Fraction` arithmetic:

- **Area≤16 all-half orbit table:** 433 rows; per-area weighted sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`.
- **Area-18 orbit table:** 1,764 rows; weighted sum `41081/16384`; exactly four negative orbits (32 supports each, 128 supports total) with amplitude `−1/262144`.
- **Old-support term `Q0` check:** the nine old term amplitudes give `Q0=(-16,-512,-13440,-14784,-637952,-7683584,-23662656,-11520,-10752)`, exactly matching the independent seed `C_log` table.
- **Missing even-spin monomials:** monomial-sum JSON has nine terms summing to the exact nine amplitudes; the per-orbit CSV has 105 rows / 4,392 supports covering eight terms, and its weighted sums equal the JSON minus the heavy term `(1³,2⁵,3¹)` of amplitude `2/81=16·(1/648)`. No amplitude discrepancy: the heavy term is present in the JSON total.
- **Cost-18 orbit table:** 397 rows / 20,672 supports; every row satisfies `weighted=orbit_size·amplitude` exactly; weighted monomial sums are the five values listed in §1; support counts `448, 240, 112, 2304, 17568`.
- **Disconnected cube-bubble table:** four orbits / 144 supports, contributing `1/216` on `(1^{10},2^4)` and `0` on `(1^{16},2^1)`; the 397-row cost-18 table already includes this `1/216`.
- **Independent β-series cross-check:** exact Bessel-ratio series through `β^18` reproduces `β^10=1153/2211840`, `β^12=-185797/849346560`, `β^14=1692667/11890851840`, `β^16=51396613/11415217766400`, `β^18=-7963164917/547930452787200`.
- **Leading-log check:** `K_old=32,035,216`, `K_missing=2,104,704`, `K_new=3,860,480`, total `K=38,000,400=-Q0`.

## 4. Complete corrected cost≤18 jet

All entries are exact rationals; `Q_N=πA_N`, `A_N` is the coefficient of `u^N log u`, and `G0,G1` are the analytic coefficients `[t^0],[t^1]`.

| quantity | old boundary-support cost≤18 | cost≤16 missing | new cost-18 | **full corrected cost≤18** |
|---|---:|---:|---:|---:|
| `Q0` | -32,035,216 | -2,104,704 | -3,860,480 | **-38,000,400** |
| `Q1` | -1,531,579,704 | -96,880,704 | -202,691,584 | **-1,831,151,992** |
| `Q2` | -17,612,915,901 | -1,064,856,696 | -2,556,370,816 | **-21,234,143,413** |
| `Q3` | -172,458,078,429/2 | -4,940,162,796 | -41,130,808,256/3 | **-629,276,828,575/6** |
| `G0` | 923,338 | 76,896 | 124,512 | **1,124,746** |
| `G1` | -24,063,276 | -1,918,368 | -3,517,312 | **-29,498,956** |

New cost-18 monomial contributions (exact; coefficient applied):

| monomial | amplitude | `Q0` | `Q1` | `Q2` | `G0` | `G1` |
|---|---:|---:|---:|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1^5` | 10/243 | -40,960 | -2,641,920 | -40,614,400 | 2,560 | -81,920 |
| `ρ_{1/2}^{10} ρ_1^4` | 29/1296 | -37,120 | -2,253,184 | -32,732,880 | 1,856 | -57,536 |
| `ρ_{1/2}^{12} ρ_1^3` | 7/1152 | -16,128 | -927,360 | -12,786,480 | 672 | -20,160 |
| `ρ_{1/2}^{14} ρ_1^2` | 3/32 | -387,072 | -21,150,720 | -277,347,456 | 13,824 | -400,896 |
| `ρ_{1/2}^{16} ρ_1` | 275/512 | -3,379,200 | -175,718,400 | -2,192,889,600 | 105,600 | -2,956,800 |
| **new cost-18 total** | | **-3,860,480** | **-202,691,584** | **-2,556,370,816** | **124,512** | **-3,517,312** |

The script additionally checks the extended exact jet through `u^18 log u`; the first values are

\[
Q_4=-\frac{53,376,077,905,147}{192},\qquad
Q_5=-\frac{859,725,939,503,989}{1920},\qquad
Q_6=-\frac{7,265,311,502,233,307}{15360},
\]

and the high-order sign flips match the independently computed exact values

\[
Q_{15}=\frac{9,970,039,537,496,693,347,219}{9,673,340,092,416,000}>0,\quad
Q_{16}<0,\quad
Q_{17}=\frac{152,587,042,073,026,033,759,988,111}{90,673,425,407,803,392,000}>0,\quad
Q_{18}<0 .
\]

## 5. Exact no-cancellation

- Every one of the 23 monomial terms has `Q0,Q1,Q2,Q3<0`; in particular all 23 contributions to the cost≤18 jet through `u³ log u` are sign-aligned, so no cancellation can occur there.
- The exact aggregate sign string for `Q0..Q18` is `---------------+-+-` (19 entries): `Q0..Q14<0`, `Q15>0`, `Q16<0`, `Q17>0`, `Q18<0`; all 19 are nonzero. Hence no finite-order cancellation occurs through `u^18 log u`.
- Individual monomials need not stay negative: the area-4 term has `(Q4,Q5)=(135/64, 2169/640)>0`. The aggregate negativity through `Q14` is therefore a genuine summed-ledger fact, verified in exact arithmetic, not a termwise-positivity shortcut.
- Order beyond 18 and all-area/all-spin cancellation remain `OPEN`.

## 6. Lateral Stokes jump and descendants

With `Disc B(t)=2πiΣ_N (Q_N/π)u^N` for `t>2`, the lateral Laplace difference is

\[
\Delta G(\beta)=\frac1z\int_2^\infty e^{-t/z}\,\mathrm{Disc}\,B(t)\,dt
=2i\,e^{-2\beta}\sum_{N\ge0}\sigma_N\,\beta^{-N},\qquad
\sigma_N=\frac{(-1)^N N!}{2^N}Q_N .
\]

Exact first coefficients:

\[
\begin{aligned}
\sigma_0&=-38,000,400,\\
\sigma_1&=915,575,996,\\
\sigma_2&=-\frac{21,234,143,413}{2},\\
\sigma_3&=\frac{629,276,828,575}{8},\\
\sigma_4&=-\frac{53,376,077,905,147}{128},\\
\sigma_5&=\frac{859,725,939,503,989}{512}.
\end{aligned}
\]

Thus

\[
\Delta G(\beta)=2i\,e^{-2\beta}\left[-38,000,400+\frac{915,575,996}{\beta}
-\frac{21,234,143,413}{2\beta^2}+O(\beta^{-3})\right],
\]

or in factored form `ΔG(β)=2πi e^{-2β} C_log[1−r_1β^{-1}+r_2β^{-2}+O(β^{-3})]`, with `C_log=-38,000,400/π`, leading magnitude `2π|C_log|=76,000,800`, exact ratio

\[
r_1=\frac{E_u}{2C_{\log}}=\frac{228,893,999}{9,500,100}=24.093851538404859\ldots,
\qquad
r_2=\frac{Q_2}{2Q_0}=\frac{21,234,143,413}{76,000,800}=279.3936828691277\ldots
\]

Because `Q_N≠0` for every `N=0..18`, every `σ_N` is nonzero through `β^{-18}`: the lateral Stokes jump does not cancel at any finite order of the discontinuity expansion. The leading term `−76,000,800 i e^{-2β}` is nonzero, so the `t=2` logarithmic singularity is genuine.

Exact descendants under `Φ'(G0)Q0`, `Φ'(G0)Q1−2Q0G1Φ''(G0)`:

| `Φ(G)` | `πC_Φ` | `πE_{u,Φ}` |
|---|---:|---:|
| `log(1+G)` | `-38,000,400/1,124,747` | `182,361,545,618,776/1,265,055,814,009` |
| `G/(1+G)` | `-38,000,400/1,265,055,814,009` | `2,424,305,800,783,576/1,422,867,731,639,180,723` |
| `2G/(1+G)²` | `85,481,519,796,000/1,422,867,731,639,180,723` | `-5,453,442,688,027,625,717,040/1,600,366,212,557,973,600,652,081` |

All six quantities are nonzero. The variance-model composition `2G/(1+G)²` has `Φ'(G0)<0`, so it flips the sign of the leading `u^0 log u` / Stokes coefficient relative to `C_log<0`, but its Stokes jump remains nonzero; no cancellation occurs.

## 7. Scope and reproducibility

- **Proof route:** zero-balanced Gauss connection theorem → exponential-form product law → single-source theorem → closed `ρ`-factor formula → exact ledger summation. This is independent of the recursive quotient/product-rule chain used in earlier jet implementations; the script also includes a direct recursive cross-check and confirms exact agreement of all constants.
- **Reproduction:** `python3 alternative_route.py > alternative_route.log` (pure Python 3 stdlib, exact `Fraction`, deterministic; reads seed tables read-only; finishes with `38 PASS / 0 FAIL` and `ALL ASSERTIONS PASS`). Checks cover: every seed table row/weight/sum; hypergeometric ODE vs Pochhammer raw series; closed Gauss factor jets vs direct recursion through `N=18`; all 23 monomials; old/missing/new/full jet constants; `K=-Q0=38,000,400`; β-series through `β^18`; exact signs `Q0..Q18`; per-monomial `Q0..Q3` signs; Stokes coefficients/ratios/magnitude; descendants matching exact fractions.
- **Scope guard:** these are exact finite spin-network/formal Borel-algebra statements for the one-step coarse-plaquette activity through cost 18. No actual 4D SU(2) Wilson existence, mass-gap, H2, O4c, Wall-II, continuum or legal-torus statement is proved here; all such targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
