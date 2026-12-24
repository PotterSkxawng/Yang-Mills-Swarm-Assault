# Integrator card

- **Exact claims / labels.**
  1. **Lean print-lock inventory (`PROVED`, exact text scan of the 1,077-file Lean snapshot).** There are **14** occurrences of `0 ≤ βB`/`0 ≤ c.βB` in **12** files (4 existential/body statements + 10 downstream hypotheses), not 13 in 11 files; the omitted site is `Main10_1.lean:93` (`0 ≤ c.βB`). There are **4** occurrences of `7 ≤ κs`/`7 ≤ c.κs` in the same 4 existential/body files (not 3), **3** strict `0 < βB` occurrences in 2 files (`Main10_1.lean:184,238`, `MGw_8.lean:123`), and **0** `βB ≤ ...` upper-bound sites. The 23 `β₀ ≤/= 1/7` sites are a distinct B6 variable and must not be counted as βB bounds.
  2. **Sharp band criterion on Smith-admissible histories (`PROVED`, band-system algebra; independent certification/extensions).** For `u_j=g_j^{-2}` with `u_N=h≥h_1=γ^{-2}+2E`, `A_L,E>0`, `D'=3A_L/2+2E`, `R_1(β)=β(2+β)=(1+β)^2−1`, `R_2=1−(1+β)^{-2}=R_1/(1+β)^2`, `δ=min(A_L/2,2E)`, and `G=1/(γ^{-2}+δ)=γ^2/(1+δγ^2)`, both Smith comparisons hold for every such history **iff `D'G≤R_1`**. The unconstrained-band condition `D'γ^2≤R_1` is sufficient but not necessary once `h≥h_1`; sharpness in both regimes (`2E≤A_L/2`, `2E>A_L/2`) is exact. New rational-`γ` witness: `A_L=1,E=2,β=1/10,γ=10/51,h=3001/100`, `u=(3201/100,2651/100,3001/100)` satisfies `u_1/u_2=2651/3001<1`, `u_0/u_1=291/241≤121/100=(1+β)^2`, all band inequalities, while `D'γ^2=550/2601>21/100=R_1` fails the old condition yet `D'G=50/241≤21/100` holds. At `γ=1/5` the sharpness witness is exactly `(31,51/2,29)`.
  3. **Consumer erratum (`PROVED` exact arithmetic).** The inherited consumer adjudication misquotes the sharp second-comparison band threshold as `εγ^2≤R_2`; the exact threshold is `εγ^2≤R_1`, `ε=max(2E−A_L/2,0)`. Separator: `A_L=1,E=3/4,β=1/10,γ=5/11` gives `εγ^2=25/121`, which is `>R_2=21/121` but `≤R_1=21/100`; the band history `(1/γ^2+ε,1/γ^2)` satisfies the second comparison. The inherited `D'γ^2≤R_1` "necessary and sufficient on band histories" statement remains true only for the class without `h≥h_1`.
  4. **Exact κ/β/E_pm checks (`PROVED` arithmetic).** `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `R_2(1/1000)=2001/1002001`; `g^κ+C g^{κ−2}=g^{κ−6}(g^6+C g^4)` for `κ∈{6,7,8,10}`, with `κ=6` giving the uniform non-decaying `g_n^0=1` form and `κ≥7` the positive decay exponent; even-`ν=6,8` power-sum bounds hold on certified histories; the `E_±` defect endpoint at `S=2,E_+=E_-=1` is `±512`, ratio `35072` to the seed `2/137`.
  5. **Finite-state exhaustive testbed (`PROVED` finite enumeration, band model).** Over half-integer/integer grids for `A_L=1,E=2,β=1/10`: at `γ^2=1/26` (new criterion holds, old fails) 789 admissible histories (`N=1,2,3`, `h=h_1`) have **0** comparison failures and 0 envelope violations; at `γ^2=1/25` (new criterion fails) 289 admissible `N=2` histories have exactly **2** failures, the first being `(31,51/2,29)`, with 0 envelope violations.
  6. **4D finite-box free-scalar defect testbed (`PROVED` rational-interval arithmetic; model scope only).** For a periodic 4D massive free scalar (`m=1`) at box sides `L=2` and `L=4`, `D=16log Z(2)−log Z(4)` is rigorously enclosed in `[11.9011973, 11.9012764]`, certifiably `>2/137`; this is a concrete 4D finite-box illustration of the `E_±` defect no-go, **not** a Wilson gauge result.
  7. **Page-image audit status (`PROVED` page-image reading for CRE; residual `OPEN` for LF2/RG1).** Local real scan of CRE (CMP 119, SHA-256 `c629e628…`) confirms on page images: p.246 cites equation `(0.33)` of paper [I] (not a CRE equation 0.33); p.255 prints (2.6) with `β_0>0` arbitrarily small; p.256 prints (2.8) and (2.9) with right factor `(L+1)`; p.262 Theorem 1 cites `(I.0.33)`; p.263 prints Theorem 2 and (2.43)-(2.46), including `|R_k|≤R_1∑|Γ_n|g_n^{κ_0−6}` **“for κ_0≥7 and g sufficiently small”**. The local LF2 and RG1 files are HTML/XML captures, not PDFs; LF2 pp.355-356,389 (`E_±` independence; `β_0=1/7`) and RG1 p.259 remain **OCR-only**, and Remark 4.7 remains a source reading (`PROOF SKETCH WITH GAPS`), not a page-image-verified theorem.
- **Scope.** Exact band-system algebra, finite-state enumeration, a 4D finite-box free-scalar model, and textual/Lean/page-image source certification. **No actual 4D SU(2) Wilson UV-OS transfer, existence, mass-gap, `(I1)`, `(I2)`, or seed `E` claim.**
- **Constants.** `R_1(1/7)=15/49`; `R_2(1/7)=15/64`; `δ=min(A_L/2,2E)`; `G=γ^2/(1+δγ^2)`; `D'=3A_L/2+2E`; witness `u=(3201/100,2651/100,3001/100)`; `14/12` Lean sites; `4` κs sites; `[11.9011973,11.9012764]` free-scalar defect; `±512`, `35072`.
- **Files.** `certify.py` (92 PASS / 0 FAIL, pure Python 3 stdlib, deterministic), `certify.log`, `REPORT.md`.
- **One-line public summary.** Exact L3 certification: corrected 14-site/12-file Lean lock register and 4 κs sites; sharp Smith-admissible band criterion with new rational-γ witness and consumer erratum; CRE pp.246-263 page-image audit (κ0≥7 confirmed) with LF2/RG1 residual; finite-state and 4D finite-box defect testbeds; actual Wilson remains OPEN.
- **Opening exploited.** Prior seed reports on the sharp band theorem, terminal envelope theorem, sharp counterexample witness, Lean lock manifest, and consumer adjudication table; the Smith TeX snapshot; local CRE page scans/renders; and Balaban OCR extracts.
- **Ledger item moved.** **C13-L3** (B4/beta_B/E_pm/kappa_*≥7/band criterion/print locks and page-image audit): lock register corrected and certified; band criterion sharpness scope and consumer R1/R2 erratum fixed; CRE page-image audit closed for five target pages with LF2/RG1 explicitly remaining OCR-only; exact finite-state and 4D finite-box certificates added.

---

## 1. Lean print-lock register: 14 sites in 12 files (adjudicating 13 vs 14)

`certify.py` scans all 1,077 `.lean` files of the audited snapshot read-only. Exact hits (`0 ≤ βB` or `0 ≤ c.βB`):

```
Admission2.lean:369          (hβB : 0 ≤ βB)
BalabanB4.lean:80            ∃ ... 0 ≤ βB ... 7 ≤ κs
Extensive1.lean:339          ∃ ... 0 ≤ βB ... 7 ≤ κs
GEOx_5.lean:136              (hβB : 0 ≤ βB)
GEOx_6.lean:117              (hβB : 0 ≤ βB)
GEOx_8.lean:47               (hβB : 0 ≤ βB)
GEOy_3.lean:61               (hβB : 0 ≤ βB)
Main10_1.lean:93             0 ≤ c.βB ... 7 ≤ c.κs
RUNx_1.lean:361              (hβB : 0 ≤ βB)
TLw_2.lean:186               (hβB : 0 ≤ βB)
TrajectoryVI.lean:517        (hβB : 0 ≤ βB)
UVStability.lean:71          (hβB : 0 ≤ βB)
UVStability.lean:179         (hβB : 0 ≤ βB)
UVStability.lean:262         ∃ ... 0 ≤ βB ... 7 ≤ κs
```

This is **14 occurrences in 12 files**; the 13-site/11-file register omits `Main10_1.lean:93` (the `c.βB` body copy). The same omission accounts for the earlier “three existential `7 ≤ κs` files”: there are **4** (`BalabanB4.lean:80`, `Extensive1.lean:339`, `Main10_1.lean:93`, `UVStability.lean:262`). Strict positivity `0 < βB` occurs 3 times (`Main10_1.lean:184,238`; `MGw_8.lean:123`), and no `βB ≤ ...` site exists. Separately, 23 `β₀`/`K.β₀ ≤/= 1/7` sites involve the distinct B6 variable `β₀` (e.g. `B6_3.lean:545`, `B6_4.lean:486`, `LFRx_1.lean:352`), not `βB`.

## 2. Sharp band criterion on Smith-admissible histories

Let `A_L>0`, `E>0`, `D'=3A_L/2+2E`, `β>0`, `R_1=β(2+β)`, `R_2=R_1/(1+β)^2`, `h_1=γ^{-2}+2E`, and `u_0,…,u_N` be band-admissible with `u_N=h≥h_1`.

**Envelope.** For every `k`, `u_k≥U:=γ^{-2}+δ`, `δ=min(A_L/2,2E)`. For `k=N` this is `h≥γ^{-2}+2E`; for `k<N`, the lower band gives `u_k≥h+(A_L/2)(N−k)−2E≥γ^{-2}+A_L/2`.

**Sharp criterion.** Both comparisons `g_n≤(1+β)√(n−m)g_m` and `g_m≤(1+β)g_n` hold for all such histories iff

\[
D'G\le R_1,\qquad G:=U^{-1}=\frac{\gamma^2}{1+\delta\gamma^2}.
\]

Sufficiency: `u_m/u_n=1+(u_m−u_n)/u_n≤1+D'tG≤1+R_1t≤(1+β)^{2t}`; the second comparison follows from `u_n−u_m≤E_*:=max(2E−A_L/2,0)≤D'` and `E_*γ^2/(1+A_Lγ^2/2)<D'G` (when `E_*>0`, `δ=A_L/2`), or is trivial when `E_*=0`. Necessity: if `2E≤A_L/2`, take `N=1`, `u_1=h_1=U`, `u_0=U+D'`; if `2E>A_L/2`, take `N=2`, `u_2=h_1`, `u_1=U`, `u_0=U+D'`. In both cases all band inequalities and the floor hold, and `u_0/u_1=1+D'G>1+R_1=(1+β)^2` violates the first comparison at `(0,1)`. At `γ=1/5,A_L=1,E=2` the second witness is `(31,51/2,29)`, the exact sharpness sequence.

**Strict relaxation witness with rational `γ`.** `A_L=1,E=2,β=1/10,γ=10/51`, so `γ^2=100/2601`, `γ^{-2}=2601/100`, `h_1=3001/100`, `U=2651/100`, `D'=11/2`, `G=100/2651`. Then `D'γ^2=550/2601>21/100=R_1` (old condition fails), `D'G=50/241≤21/100` (new holds), and the band-admissible history `(3201/100,2651/100,3001/100)` satisfies every comparison (`u_0/u_1=291/241≤121/100`, the other ratios are `<1`). Thus `D'γ^2≤R_1` is not necessary on histories with `h≥h_1`; it remains the sharp criterion only for the larger class with `u_N` unconstrained.

**Consumer erratum.** The inherited consumer table prints `(C2) εγ^2≤R_2`; the exact band-only condition is `(C2) εγ^2≤R_1` (`ε=max(2E−A_L/2,0)`), implied by `(C1) D'γ^2≤R_1` since `ε<D'`. Exact separator: `A_L=1,E=3/4,β=1/10,γ=5/11` gives `εγ^2=25/121>21/121=R_2` but `≤21/100=R_1`; the band-admissible history `(146/25,121/25)` satisfies the second comparison. The single-condition criterion and its proof are unaffected; only the quoted second threshold is corrected.

## 3. Finite-state exhaustive testbed

`enumerate_band` enumerates all grid histories satisfying the band and floor, then tests exact squared comparison inequalities (no floating point). Results at `A_L=1,E=2,β=1/10`:

- `γ^2=1/26` (`h_1=30`, `U=53/2`, `D'G=11/53≤21/100=R_1`, old `D'γ^2=11/52>21/100=R_1`): `N=1,2` step `1/2` and `N=3` step `1` at `h=h_1` give **789** admissible histories, **0** comparison failures, **0** violations of `u_j≥53/2`; the maximum first-comparison ratio `u_m/(t(1+β)^2u_n)` is `6400/6413≤1`.
- `γ^2=1/25` (`h_1=29`, `U=51/2`, `D'G=11/51>21/100`): `N=2`, step `1/2`, `h=29` gives **289** admissible histories, exactly **2** failures, the first `(31,51/2,29)`; no admissible history dips below `U=51/2`.

## 4. κ, β, E_pm and the 4D finite-box testbed

Exact checks: `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `R_2(1/1000)=2001/1002001` (not `2001000/1002001`); `g^κ+Cg^{κ−2}=g^{κ−6}(g^6+Cg^4)` for `κ=6,7,8,10`; `ν=6,8` power-sum bounds with `C_6=4/A_L`, `C_8=(16/3)/A_L` hold on sample band histories; `E_±` endpoint `±16(E_++E_-)S^4=±512` at `S=2,E_±=1`, ratio `35072` to `2/137`.

For the 4D finite-box free scalar (`m=1`, periodic torus), `log Z(2)` and `log Z(4)` reduce to exact rational combinations of `log n` (`n=1,3,5,…,17`): the defect `D=16log Z(2)−log Z(4)=∑ c_n log n` has coefficients `{-15/2,4,-18,28,-13,28,-18,4,-15/2}` at `n=1,3,5,7,9,11,13,15,17`. With exact rational atanh-series bounds for `log n` (45 terms, certified remainder), `D∈[11.9011973,11.9012764]`, certifiably `>2/137`. This shows a concrete 4D finite-box measure with defect far above the seed scale; it is a free-scalar model, **not** 4D SU(2) Wilson and not a counterexample to Balaban/Smith hypotheses.

## 5. Page-image audit and residual source locks

Local real scan: CRE (CMP 119, 1988; `cre_wayback.pdf`, SHA-256 `c629e628…`, 44 pages, `%PDF-1.2`). Independently read rendered pages 246, 255, 256, 262, 263:

- **p.246:** equation `(1.1)`; text says the second choice of `ε_0` uses “the inequality (0.33) [I]”, i.e. a reference to paper [I], not a CRE equation numbered `(0.33)`.
- **p.255:** equation `(2.6)` prints `g_n≤(1+g_n^2β'(n−m))^{1/2}g_m≤(1+g_n^2β')^{1/2}(n−m)^{1/2}g_m≤(1+β_0)(n−m)^{1/2}g_m`, `g_m≤(1+β_0)g_n`, “where `n>m`, and `β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small.” (Smith's `D'` is not the printed `β'`.)
- **p.256:** equations `(2.8)` and `(2.9)`; `(2.9)` rightmost factor is visibly `(L+1)(n−m)^{β_0}`, confirming the page-image erratum to the earlier `L(1+β_0)` transcription.
- **p.262:** Theorem 1 assumes the coupling sequence satisfies “the inequalities (1.0.33)” (`(I.0.33)`), again a cross-reference to paper I.
- **p.263:** Theorem 2, equations `(2.43)-(2.45)` and `(2.46)`: `|R_k|≤R_1∑_{n=1}^k|Γ_n|∑_{j=1}^n g_j^{κ_0}<R_1∑_{n=1}^k|Γ_n|g_n^{κ_0−6}<∑_{n=1}^k|Γ_n|` **“for κ_0≥7 and g sufficiently small”**. This page-image confirms the printed `κ_0≥7` (and exponent `κ_0−6`).

OCR marker counts reproduce: CRE `0.31`=0, `0.33`=2 (both are `(0.33)`/`(I.0.33)` cross-references, not a CRE `0.31` display); LF2 `0.31`=1, `0.33`=0; RG1 `0.31`=1.

**Residual OPEN page-image locks.** The local LF2 and RG1 files (`lfr2_wayback.pdf`, `rg1_wayback.pdf`) are 32-33 KB XML/HTML captures, not PDFs; no local real scan exists. Hence LF2 pp.355-356 (`E_±` independent of `k,T_η,U_k`; proof of Theorem 2 unpublished) and p.389 (`β_0=1/7`), and RG1 p.259 remain **OCR-only**; Remark 4.7 remains a reading (`PROOF SKETCH WITH GAPS`). Smith TeX (SHA-256 `513bc045c7911986…`) still has literal `(B4)` two-sided `(0.31)` at lines 213-228, `κ_*>6` at line 2674 (no `κ_*≥7`), and `β_B∈(0,1/7]` at line 2673 after `γ` at line 606.

## 6. Toy-to-Wilson overclaim flags and final status

- Band histories, the exhaustive finite-state testbed, and the 4D free-scalar defect are **band/model/finite-box** results; none is an actual 4D SU(2) Wilson trajectory, UV-OS transfer proof, or mass-gap result.
- The corrected Lean count does not change the logical fact that `0≤βB` permits vacuous/βB=0 branches; the patch must touch all 14 sites and add `βB≤1/7` (or bundle it) if faithful.
- `κ_0≥7` is printed at CRE p.263 and `κ=6` suffices for the uniform `g_n^{κ−6}=g_n^0` power-sum form; `κ≥7` gives the strictly decaying exponent. This is not a new analytic input.
- `E_±` independence remains OCR-only at LF2 p.356 and, even if granted, gives only an extensive density bound; the 4D free-scalar defect testbed illustrates why that cannot force a small finite-size seed.
- **Actual 4D SU(2) Wilson existence, UV-OS transfer, `(I1)`, `(I2)`, seed `E`, all-field E1/Wightman, mass gap, and Clay remain `OPEN`.**

**Reproduction.** `python3 certify.py > certify.log` → `TOTAL PASS=92 FAIL=0` (pure Python 3 stdlib, deterministic; read-only on shared inputs).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
