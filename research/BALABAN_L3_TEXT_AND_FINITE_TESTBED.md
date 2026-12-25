# Integrator card

- **Exact claims / labels.**
  1. **Publisher-PDF text-layer verification of the residual Balaban print locks (`PROVED` source text-level; page-image lock remains `OPEN`).** Clean full text of Bałaban, *Large field renormalization. II* (Comm. Math. Phys. **122** (1989) 355-392; 38 pages in the reader) and *Renormalization group approach to lattice gauge field theories. I* (Comm. Math. Phys. **109** (1987) 249-301; 54 reader pages) was retrieved from the Project Euclid open-access PDFs through a public text-extraction reader. The previously OCR-only statements are confirmed verbatim at publisher-PDF text level: LF2 p.355 states Theorem 1 under the coupling interval `]0,γ]`, says the proof of Theorem 2 “has not been published yet”, and cites inequality `(0.31)[II]`; LF2 p.356 reads `(0.1)` “with the constants `E_-, E_+` independent of `k, T_η, U_k`”; LF2 p.389 has “(for example, take `β_0 = 1/7`, then this means … before we had stronger restrictions on `p_0(g_k)`)” ; RG1 p.259 carries the heading, Theorem 1, Theorem 2 (`G = SU(2)`, bare coupling `θ_0`), and inequality `(0.31)`. Direct publisher/third-party PDF access was blocked (Project Euclid Incapsula HTML, SciSpace CloudFront 403 and CAPTCHA, no Wayback snapshot, blank screenshot), so this is **not** a page-image verdict; the residual human page-image locks LF2 pp.355-356,389 and RG1 p.259 remain `OPEN`.
  2. **Sharpened Smith-admissible order-lock endpoint (`PROVED` exact rational arithmetic).** On band histories with terminal `h ≥ h_1 = γ^{-2}+2E`, put `δ = min(A_L/2, 2E)`, `D' = 3A_L/2 + 2E`, `G = γ²/(1+δγ²)`. The sharp criterion is `D'G ≤ R_1(β)`; hence for fixed `γ` the exact lower endpoint is `β_min = sqrt(1+D'G) − 1`. The older endpoint `sqrt(1+D'γ²) − 1` (from the unconstrained-band condition `D'γ² ≤ R_1`) is strictly stronger. Exact separator at `A_L=1, E=2, γ=10/51`: with `β=1/10`, the old condition fails by `D'γ² − R_1 = 379/260100 > 0` (`D'γ²=550/2601`, `R_1=21/100`), while the sharp condition holds with margin `R_1 − D'G = 61/24100 > 0` (`D'G=50/241`). The band history `(3201/100, 2651/100, 3001/100)` is admissible at `h=h_1=3001/100` and satisfies both comparisons for every pair.
  3. **Multi-regime exhaustive finite-state grid testbed (`PROVED` finite enumeration, band model).** Exact `Fraction` enumeration over half-/quarter-integer grids gives:
     - `A_L=1,E=2,β=1/10,γ²=1/26,h=30`, half-integer grid, `N=2`: **289** admissible histories, **0** comparison failures, all at or above the sharp floor `U=53/2`; the old criterion `D'γ²=11/52>21/100` fails while `D'G=11/53≤21/100` holds.
     - `A_L=1,E=2,β=1/10,γ²=1/25,h=29`, half-integer grid, `N=2`: **289** admissible histories, exactly **2** failures, `(31, 51/2, 29)` and `(63/2, 26, 29)`; floor `U=51/2` holds on every admissible history. At `β=1/9` (`R_1=19/81>11/51`) the same 289 histories have **0** failures; at `N=3`, integer grid, **481** histories have **0** failures.
     - Regime I (`2E≤A_L/2`), `A_L=2,E=1/4,γ=1/2,h=9/2,β=1/3` (`D'G=R_1=7/9` equality), quarter-integer grid, `N=2`: **163** histories, **0** failures, floor `U=9/2`; the equality witness `(8,9/2)` is admissible and passes at equality; at `β=1/4` it fails (`4/13` histories at `N=1`, `60/163` at `N=2`).
  4. **Finite-group low-dimensional exact toy model (`PROVED` finite-group enumeration; non-Wilson model only).** For `Z_2` lattice gauge theory on the periodic `2×2` two-dimensional torus with rational weight `q=e^β=2`, brute-force summation over all `2^8=256` edge configurations gives `Z_{2×2}=706`, independently confirmed by the exact character expansion (`(q+q^{-1})/2=5/4`, `t=3/5`, sum over the 4 closed plaquette subsets). With the one-site torus `Z_{1×1}=4`, the finite-width defect analogue has `Z_{2×2}/Z_{1×1}^{16}=353/2147483648<1`, i.e. `16 log Z_{1×1} − log Z_{2×2} > 0`. This is a two-dimensional finite-group toy illustrating finite-size sensitivity, **not** a 4D Wilson or `B4` result.
  5. **Independent exact rechecks (`PROVED` arithmetic).** `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `R_2(1/1000)=2001/1002001` (not `2001000/1002001`); `R_1,R_2>0` iff `β_B>0`; `g^κ+Cg^{κ−2}=g^{κ−6}(g^6+Cg^4)` for `κ∈{6,7,8,10}` with `κ=6` giving the uniform `g^0=1` form, `κ≥7` positive decay, and `κ<6` a diverging exponent; `C_4=C_6=4`, `C_8=16/3`; `E_±` extensive endpoint `±16(E_++E_-)S^4=±512` at `S=2,E_±=1`, ratio `35072` to the seed `2/137` (log 2 > 2/3 > 2/137).
- **Scope.** Exact band-system algebra, finite-state enumeration, finite-group two-dimensional toy enumeration, and publisher-PDF text-layer source certification. **No actual 4D SU(2) Wilson UV-OS transfer, existence, continuum, `(I1)`, `(I2)`, seed `E`, mass gap or Clay claim; no page-image claim.**
- **Constants.** `δ=min(A_L/2,2E)`; `D'=3A_L/2+2E`; `G=γ²/(1+δγ²)`; `D'G=50/241`; `D'γ²=550/2601`; `R_1(1/10)=21/100`; margins `61/24100` and `379/260100`; witness `(3201/100,2651/100,3001/100)`; failure list `(31,51/2,29)`, `(63/2,26,29)`; counts `289/0`, `289/2`, `289/0`, `481/0`, `163/0`, `13/4`, `60/163`; `Z_{2×2}=706`, `Z_{1×1}=4`, ratio `353/2147483648`.
- **Files.** `REPORT.md`; `certify.py` (pure Python 3 stdlib, deterministic; **115 PASS / 0 FAIL**); `certify.log`.
- **One-line public summary.** Publisher-PDF text-layer confirmation of Balaban LF2 pp.355-356,389 and RG1 p.259 (page-image residual still OPEN), a sharpened exact `β_min` order-lock separator, a multi-regime exhaustive finite-state band testbed, and a finite-group 2D toy defect check; actual 4D SU(2) Wilson remains OPEN.
- **Opening exploited.** Residual OCR-only locks LF2 pp.355-356,389 and RG1 p.259 left by the preceding page-image audit; the sharp Smith-admissible criterion `D'G≤R_1`; and the single-point finite-state testbed, extended here to both `2E≤A_L/2` and `2E>A_L/2` regimes and exact endpoint arithmetic.
- **Ledger item moved.** **C13-L3** (B4 / `β_B` / `E_±` / `κ_*≥7` / band criterion / print locks and page-image audit): residual publisher-PDF text layer closed for LF2/RG1 with page-image hard-status documented; exact order-lock endpoint `β_min=sqrt(1+D'G)−1` separated from the old endpoint; multi-regime finite-state counts and second failure history certified; finite-group toy and overclaim flags recorded.

---

## 1. Source verification: LF2 and RG1 publisher-PDF text layer

**Retrieval method and status.** The open-access Project Euclid PDFs were requested through a public text-extraction reader, which returned clean extracted text with page headers and full page counts: LF2 (`CMP 122`, pp.355-392) 38 pages; RG1 (`CMP 109`, pp.249-301) 54 reader pages (one cover plus 53 printed pages). SHA-256 of the saved text captures: LF2 `e8bcc93481c73c1c…`, RG1 `df6dc10b9da5f5ff…`. Direct PDF retrieval was not available from this environment: Project Euclid returned an Incapsula block page; SciSpace returned CloudFront 403 to direct requests and a CAPTCHA page through the reader; the Wayback API reported no snapshot; reader screenshot output was blank. These failure captures are retained as evidence. Therefore the following are **publisher-PDF text-layer readings, not human page-image readings**; the page-image locks remain `OPEN` with a certified reproducible status.

**LF2 p.355 (Theorem 1 and unpublished Theorem 2).** The extracted text prints:
- Theorem 1: if the sequence of effective coupling constants is contained in an interval `]0,γ]` with sufficiently small positive `γ`, then the effective densities `ρ_k` have the stated form and bounds;
- “Theorem 2 of [I] allows us to remove the assumption on the effective coupling constants in the above theorem, because this assumption follows from the basic inequality `(0.31) [II]`, which is the result of Theorem 2. The proof of Theorem 2, which is based on second order perturbative calculations, is very awkward and long … and has not been published yet, so we have Theorem 1 with the assumption.”

This confirms, at publisher-PDF text level, the exact conditional qualification and the `(0.31)` reference previously read only from OCR.

**LF2 p.356 (`E_±` independence).** Immediately after `(0.1)` the text reads: “with the constants `E_-, E_+` independent of `k, T_η, U_k`.” The display itself is OCR-garbled in the text extract (`χ … exp[−g_k^{-2}A(U_k)−E_-|T_η|] ≤ ρ_k ≤ exp(E_+|T_η|)`), but the independence sentence and quantifier list are exact. This sentence is an extensive two-sided density bound; it does not produce a finite-size defect `D_N≤2/137` (as the exact `E_±` endpoint interval `±512` versus `2/137` shows).

**LF2 p.389 (`β_0=1/7`).** Under the page header `Large Field Renormalization 389`, the text reads: “(for example, take `β_0 = 1/7`, then this means that `−(1/4)p_0(g_k^2) + 1 + 2κ(100R_k)^d ≥ 0`, and before we had stronger restrictions on `p_0(g_k)`).” This confirms `1/7` is an explicit example value in the smallness check, not an algebraic boundary; the exact feasibility boundary is `β_B>0` (with `1/7` a convenient upper reading).

**RG1 p.259 (`(0.31)`).** Under the page header `Renormalization Group Approach to Lattice Field Theories 259`, the text contains Theorem 1 (same effective-coupling interval hypothesis), then Theorem 2: `d=4, G=SU(2)`, sufficiently small positive `γ`, for sufficiently small positive `g` there exists a bare coupling `θ_0=θ_0(ε,0)` such that the effective couplings lie in `]0,γ]`, with constants `β,β'` satisfying inequality `(0.31)`. This closes the OCR-only text layer for RG1 p.259; the printed inequality itself is OCR-damaged (`# 4 S K βg(y 1`), so the page image remains the only route to its exact typography and is still `OPEN`.

**Residual lock status.** `QUOTE (PUBLISHER PDF TEXT LAYER VIA READER)` for LF2 pp.355,356,389 and RG1 p.259; `QUOTE (PAGE IMAGE)` remains `OPEN` for those pages. The earlier CRE page-image audit (CMP 119 pp.246-263) is unaffected.

## 2. Sharp Smith-admissible criterion and order-lock endpoint

Let `A_L>0`, `E>0`, `D'=3A_L/2+2E`, `δ=min(A_L/2,2E)`, `h_1=γ^{-2}+2E`, and `u_0,…,u_N` satisfy the band inequalities and `u_N=h≥h_1`. The floor is `u_k≥U:=γ^{-2}+δ` for every `k`; put `G=U^{-1}=γ²/(1+δγ²)`. Both comparisons hold for every such history iff `D'G≤R_1(β)`.

**Proof sketch (exact).** Sufficiency: `u_m/u_n=1+(u_m−u_n)/u_n ≤ 1+D'tG ≤ 1+R_1 t ≤ (1+β)^{2t}` for the first comparison; the second follows from `u_n−u_m≤E_*:=max(2E−A_L/2,0)≤D'` and `E_*G<D'G`. Necessity: if `2E≤A_L/2`, the admissible one-step history `u_1=U=h_1`, `u_0=U+D'` has `u_0/u_1=1+D'G`; if `2E>A_L/2`, the admissible two-step history `u_2=h_1`, `u_1=U`, `u_0=U+D'` has the same ratio and violates the first comparison at `(0,1)` whenever `1+D'G>(1+β)^2=R_1+1`.

**New endpoint corollary.** For fixed `γ`, feasibility on the Smith-admissible class is
`β ≥ β_min := sqrt(1+D'G) − 1`
(with the upper bound `1/7` if one adopts the LF2 example as a convention). The older formula `β_old := sqrt(1+D'γ²)−1` follows from the unconstrained-band criterion `D'γ²≤R_1` and is strictly stronger. At `A_L=1,E=2,γ=10/51`, `β=1/10`: `D'γ²=550/2601` and `R_1=21/100`, so the old condition fails by `379/260100`; `D'G=50/241`, so the sharp condition holds by `61/24100`. Exact witness `(3201/100,2651/100,3001/100)` is band-admissible with `h=h_1=3001/100` and passes both comparisons for all pairs. This is a strict rational separation between the sharp admissible criterion and the older order-lock endpoint.

## 3. Multi-regime finite-state grid testbed

`certify.py` enumerates every history on an exact rational grid satisfying the band and floor, then tests the two squared comparison inequalities for every pair. Results (all exact `Fraction`, no floating point):

| Point | Regime | Grid / `N` | Admissible | Comparison failures | Floor |
|---|---|---:|---:|---:|---|
| `A=1,E=2,β=1/10,γ²=1/26,h=30` | `2E>A/2` | step `1/2`, `N=2` | 289 | 0 | `u_k≥53/2` |
| `A=1,E=2,β=1/10,γ²=1/25,h=29` | `2E>A/2` | step `1/2`, `N=2` | 289 | 2: `(31,51/2,29)`, `(63/2,26,29)` | `u_k≥51/2` |
| same, `β=1/9` | `2E>A/2` | step `1/2`, `N=2` | 289 | 0 | `u_k≥51/2` |
| same, `β=1/9` | `2E>A/2` | step `1`, `N=3` | 481 | 0 | `u_k≥51/2` |
| `A=2,E=1/4,β=1/3,γ=1/2,h=9/2` | `2E≤A/2` | step `1/4`, `N=2` | 163 | 0 | `u_k≥9/2` |
| same, `β=1/4` | `2E≤A/2` | step `1/4`, `N=1` / `N=2` | 13 / 163 | 4 / 60 | `u_k≥9/2` |

The `β=1/10,γ²=1/25` failure list has two elements; the first is the known sharp witness `(31,51/2,29)`, the second is `(63/2,26,29)`. No admissible history below the sharp floor `U` was found. The Regime I equality point `D'G=R_1=7/9` has zero failures including `(8,9/2)`, while `β=1/4` (where `R_1=9/16<D'G`) produces failures already at `N=1`, including `(8,9/2)`. These counts are finite-model evidence only; the theorem is the exact algebra of §2.

## 4. Finite-group low-dimensional exact toy

For `Z_2` gauge theory on a periodic `2×2` two-dimensional torus there are 8 edges and 4 plaquettes; with `q=e^β=2` the exact partition function from 256 edge configurations is `Z_{2×2}=706`. An independent character expansion (`(q+q^{-1})/2=5/4`, `t=(q-q^{-1})/(q+q^{-1})=3/5`, summing `2^8 t^{|S|}` over the four closed subsets of plaquettes) gives the same `706`. With the one-site torus `Z_{1×1}=4`, `Z_{2×2}/Z_{1×1}^{16}=353/2147483648<1`, hence the defect analogue `16 log Z_{1×1}−log Z_{2×2}>0`. This illustrates that a finite-group finite-volume partition function can produce an `O(1)` defect in a 2D toy; it has no implication for 4D SU(2) Wilson, Balaban `B4`, or the seed `E`.

## 5. Exact arithmetic rechecks and toy-to-Wilson flags

- `R_1(β)=β(2+β)`, `R_2(β)=1−(1+β)^{-2}=R_1/(1+β)^2`; at `β=1/7`: `15/49`, `15/64`; at `β=1/1000`: `R_2=2001/1002001` (confirming the inherited erratum); `R_1,R_2>0` iff `β>0`.
- `g^κ+Cg^{κ−2}=g^{κ−6}(g^6+Cg^4)` for `κ∈{6,7,8,10}`; `κ=6` gives the uniform `g^0=1` form, `κ≥7` gives positive decay, `κ<6` gives a diverging exponent as `g→0`. `C_4=C_6=4`, `C_8=16/3`. Thus `κ_*≥7` is a conservative printed/sufficient choice; `κ=6` suffices for the uniform bounded form, and `κ=7` is not a sharp algebraic threshold.
- `E_±` endpoint `±16(E_++E_-)S^4=±512` at `S=2,E_±=1`; ratio to `2/137` is `35072`; `log 2>2/3>2/137`.
- **Toy-to-Wilson audit.** Every item above is band-system algebra, finite-state enumeration, finite-group 2D toy, or publisher-PDF text-layer source evidence. None is an actual 4D SU(2) Wilson trajectory, UV-OS transfer proof, `E`, `(I1)`, `(I2)`, mass gap, or continuum construction. The page-image locks LF2 pp.355-356,389 and RG1 p.259 remain `OPEN`, as do all actual-Wilson frontier inputs (`E`, `I1`, `I2`, `R47` line sweep, `{B5,B6}` line audit, §4.5 verification).

## 6. Reproduction

Run `python3 certify.py` (pure Python 3 stdlib, deterministic) → `certify.log`: **115 PASS / 0 FAIL**. No shared files were edited; all writes are in this report's slot directory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
