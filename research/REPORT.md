# R12 non-KP cube polymer frontier: exact independence polynomial, local ceilings, G2-rest audit

**Slot:** report (E2 Exploit-Bridge, Opening 11 - R12 non-KP polymer frontier) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope discipline:** this is fixed-coupling strong-coupling polymer/combinatorial work. It makes **no** actual 4D SU(2) Wilson mass-gap or continuum claim; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Exact 78-neighbour cube compatibility polynomial reproduced independently** (`PROVED`; `src/cube_graph.py`): 78 link-sharing cube neighbours, 1062 edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, 12 link-cliques of size 11 (link-clique 12 with `C`), clique number 11 among neighbours (12 with `C`), independence number 8, exact independence polynomial
   \[
   1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8
   \]
   (total 532,956 independent sets; `i_2=binom(78,2)-1062=1941`).
2. **Exact Sturm proof that all 8 roots are simple and real negative** (`PROVED`; `src/exact_thresholds.py`): report reported this numerically; we certify 8 sign changes in `(0,∞)` of `P(-w)` by an exact Sturm chain (square-free), isolate rational brackets for every root, and bracket the smallest modulus
   `r_min ∈ [27889462301638531069/1152921504606846976000, 2788946230163853107/115292150460684697600] ≈ 0.02419025249`.
3. **Exact local-refinement ladder (new, `PROVED` interval arithmetic)**:

   | local criterion | activity `w` | β_W ceiling |
   |---|---:|---:|
   | Kotecký-Preiss, degree 78 (`78 e w=1`) | `≈0.004715` | **1.40259554** |
   | Shearer `w_S=77^77/78^78` | 0.00474686 | **1.40434815** |
   | Dobrushin uniqueness `w_D=1/77` (`78w/(1+w)<1`) | 0.01298701 | **1.71788965** |
   | exact local independence zero `4u^6=r_min` | 0.02419025 | **1.96162046** |
   | hard-core tree uniqueness `w_U=77^77/76^78` | 0.03600192 | **2.14494025** |
   | physical crossover `β_W=2.2` | 0.04016582 | 2.2 |

   All β brackets are exact rational enclosures in `tables/thresholds.json`. **Local ceiling:** any argument requiring the local independence polynomial of the exact 78-neighbour graph to be zero-free in a disc containing the physical activity stops at **β_W=1.96162 < 2.2**; even the regular-tree hard-core uniqueness threshold stops at 2.14494 < 2.2. Shearer/clique degree refinements move the KP ceiling only by `+0.00175`.
4. **Hybrid `(G2-rest)` β_W=0.539 certificate independently re-certified** (`PROVED` arithmetic, `PROVED-CONDITIONAL` overall): exact `Fraction` Bessel enclosures reproduce report's `total=0.0148206456... < F_s=61/4000=0.01525`, margin `4.29354e-4`, exact first `T0=11613` (and the β=0.534 row: total `0.014776257 < 0.01525`, first `T0=911`). **But** report's two multi-sheet counterexamples to the `3·5^{F-1}` map-count tail are independently reproduced:
   - doubled cube (`F=6` face count / 12 sheets): `49,152` components through a link vs `3·5^5=9,375` (ratio `5.24288`);
   - tripled cube (`F=18`): `12·(6·3·2^5)·6^{12}=15,045,919,506,432` vs `3·5^{17}=2,288,818,359,375` (ratio `6.5737`).
   Their v4 positive weights with markers at β=0.539 are `≤1.54e-6` (A family) and `≤1.58e-8` (B family), far below the `4.29e-4` margin. Hence the literal `0.539` statement remains **`PROOF SKETCH WITH GAPS`** on an all-order multi-sheet tail bound, not numerically in doubt.
5. **Corrected-prune support search n≤11 reproduced** (`PROVED` finite enumeration): removing report's extra `+1` in `n+1+⌈e/4⌉>N` reproduces the **17 prime n=11 classes**, all link-degree profile `(16×deg2, 4×deg3)` and minimum admissible sheet weight `F=12` (witness `(1,1,2)`). report's full total 26 adds 9 non-prime classes containing a 10-plaquette box (box + internal face); those are outside the minimal-support BFS.
6. **Transferable multi-sheet lemma (`PROVED` algebra)** for downstream `(G2-rest)` repair:
   \[
   \sum_{\mu} w_0(K)=2^{V-E}\prod_p\frac{(k_p+1)a_{k_p/2}}{k_p!}\prod_\ell c(m_\ell),\qquad
   \sum_{\pi,\mu} w_0(K)\le 4\prod_p \rho(k_p)\prod_\ell C_{m_\ell},
   \]
   with `ρ(k)=(k+1)a_{k/2}(2k-1)!!/(k!2^k)`, `C_m=(2m-1)!! c(m)=binom(2m,m)/(m+1)`, `m_ℓ=½Σ_{p∋ℓ}k_p`. At β=0.539 the embedded all-`k` per-plaquette ratios `(ρ(k)/u)C_k^2` are `0.4018, 0.1873, 0.0864, 0.0376, 0.0153, ...` for `k=2..7` (`tables/multisheet_data.json`), so pure multi-sheet embedded sectors are strictly suppressed; a uniform link-degree≤4 allocation can close the all-order multi-sheet tail, while degree-5/6 seam links remain **`OPEN`**.
7. **External bridge (report, verified survey):** no external 4D weak-coupling input exists; external strong-coupling frontiers are far below: machine-checked strong-coupling Wilson area law/exponential clustering `4n|β_W|<1` (bharathsrivats, Apache-2.0; Lean 4 664 theorems, zero sorry), rStation LSI windows `β_W<9/56≈0.1607` (rStation #2/#11, unrefereed, no explicit licence), Osterwalder-Seiler/Shlosman-Zhu-Zhu `β_W<1/12`; random-cluster/Higman literature has **no** Yang-Mills mass-gap input (report §5.4). Our local cube-gas ceiling 1.9616/2.1449 and the fixed-window certificate 0.539 are method/strong-coupling numbers, not continuum results.
8. **OPEN:** all-order multi-sheet tail repair (degree-5/6 link allocation); support search correction/audit through n=14-16 not re-enumerated here (we rely on earlier working reports `(FC≤16)` for the 0.539 certificate); no push beyond 0.539 toward 0.600203; profile ceiling remains `≈0.5403` (report) and crossover `≈2.2` untouched.

---

## 1. Exact local cube graph and independence polynomial (`PROVED`)

`src/cube_graph.py` represents a unit 3-cube by `(axis, base)` in `Z^4`; links are `(v,e)`. Starting from `C=(0,(0,0,0,0))` and enumerating all 12 cubes through each of its 12 links yields exactly 78 distinct neighbours (60 sharing 1 link, 18 face-sharing 4 links). Building the induced link-sharing graph:

- edges 1062; degree distribution `{22:12, 24:48, 34:6, 42:12}`;
- 12 link-cliques of 11 neighbours each; clique number 11 among neighbours (12 with `C`);
- exact independence polynomial by memoised vertex-deletion recursion (checked total 532,956, independence number 8).

This independently reproduces report §1.1; all integer assertions are in `checks.py` (38 PASS / 0 FAIL).

## 2. Exact roots and local ceilings (`PROVED` / `NUMERICAL` table)

`src/exact_thresholds.py` forms `Q(w)=P(-w)` with exact `Fraction` coefficients and computes its square-free Sturm chain. `Q` has **8 positive roots** in `(0,∞)`, hence all 8 roots of `P` are simple negative real; rational brackets for all 8 are stored in `tables/thresholds.json` (smallest modulus bracket `[0.02419025249..., 0.02419025250...]`). This upgrades report's numerical Durand-Kerner root statement to `PROVED`.

Using exact rational Bessel series enclosures `I_n(β)` (positive terms + geometric tail, `Fraction`), we solve `4u^6(β)=w` for each local threshold `w` and store certified brackets:

| threshold | exact `w` definition | β_W bracket centre |
|---|---:|---:|
| `β_KP` | `1/(78e)` | 1.40259554 |
| `β_S` | `77^77/78^78` | 1.40434815 |
| `β_D` | `1/77` (Dobrushin: `78w/(1+w)<1`) | 1.71788965 |
| `β_loc` | `r_min` (smallest zero modulus of `P`) | 1.96162046 |
| `β_U` | `77^77/76^78` (tree uniqueness) | 2.14494025 |

`w_cube(2.2)=0.040165819655...` (`4u(2.2)^6`) exceeds both `r_min` (factor `1.660`) and `w_U` (factor `1.116`); local polynomial `Z_{78}(w_cube(2.2))=8.786124232...`, `log Z=2.17317...` (matches report). **Interpretation:** the exact local compatibility polynomial, its exact zero radius, and even the optimistic regular-tree uniqueness threshold all fail before 2.2; degree-only/Shearer/clique-tree refinements cannot reach crossover by local criteria alone. This is a method ceiling, not a no-go for nonlocal exact Gibbs blocks.

## 3. Hybrid `(G2-rest)` β_W=0.539 audit and the refuted multi-sheet tail

`src/audit_g2rest.py` implements exact `Fraction` enclosures (`M=16`, `u_hi=0.1331479008...` at β=539/1000) for the report hybrid formula
`S_emb^hyb + R_non^hyb ≤ F_s`, `x = u q_eff Ψ²`, `q_eff=q_s/(1-F_s)^2`, `Ψ=(1-(2/3)F_s)^{-1}`, with even-`n≥18` Lemma-117 tail and the exact low terms (`F=12` doubled cube, `F=12,16` seams, `F≥18` tail `(12/5)(5x)^18/(1-5x)`).

- **β=539/1000, `F_s=61/4000`, `q_s=1001/1000`**: total `0.014820645613 < 0.01525`, margin `4.2935438e-4`; exact first `T0=11613` (wrapping `128·4097·F_s·T^4 ≤ q_s^{4T}` holds at 11613, fails at 11612); `S_emb=0.00125498`, `R_low=2.15115e-7`, `R_tail=0.01356545`. Reproduces report to displayed precision.
- **β=267/500=0.534, `F_s=61/4000`, `q_s=101/100`**: total `0.014776257128 < 0.01525`, margin `4.7374287e-4`; `T0=911`.

**Multi-sheet counterexamples (`COUNTEREXAMPLE` to `3·5^{F-1}`)** - exact integer counts independently recomputed:
- A: doubled unit cube, `k_p=2` on all 6 faces, `2!` pairings per link: `12·2^{12}=49,152` components through a fixed link with face count `F=6` vs `3·5^5=9,375` (`ratio 5.24288`).
- B: tripled unit cube, `k_p=3` on all 6 faces, one transposition `μ` + five 3-cycles, `3!` pairings per link: `12·(6·3·2^5)·6^{12}=15,045,919,506,432` components through a link at `F=18` vs `3·5^{17}=2,288,818,359,375` (`ratio 6.5737`).
- With markers at β=0.539, the v4 bound `4∏ρ(k_p)∏C_{m_l}` gives `≤1.54e-6` for the doubled-cube family and `≤1.58e-8` for the tripled-cube family, both far below the `4.29e-4` margin. Thus the literal `3·5^{F-1}` step is false but the certificate is numerically safe; the remaining repair is a rigorous all-order multi-sheet tail bound.

## 4. Transferable multi-sheet lemma and repair route (`PROVED` algebra; tail `OPEN`)

From v4 Prop. A26/Lemma A34-A37 bookkeeping (positive sheet variables `k_p=n_p=2j_p`, `a_j=I_{2j+1}/I_1`):
\[
w_0(K)=\prod_p\frac{t_{j_p}}{k_p!2^{\mathrm{cyc}(\mu_p)}}\prod_\ell c(m_\ell)\,2^{\chi(K)},\qquad
\sum_{\mu}w_0(K)=2^{V-E}\prod_p\frac{(k_p+1)a_{k_p/2}}{k_p!}\prod_\ell c(m_\ell),
\]
because `2^{\sum_p\mathrm{cyc}(\mu_p)} 2^{-\sum_p\mathrm{cyc}(\mu_p)}=1`; summing pairings and using `2^\chi≤4` and `(2m-1)!!c(m)=C_m` gives
\[
\sum_{\pi,\mu}w_0(K)\le 4\prod_p\rho(k_p)\prod_\ell C_{m_\ell},\quad
\rho(k)=\frac{(k+1)a_{k/2}(2k-1)!!}{k!2^k},\quad C_m=\frac{\binom{2m}{m}}{m+1}.
\]
At β=0.539 (`tables/multisheet_data.json`, exact `Fraction` endpoints): `u=0.1331479`, and `(ρ(k)/u)C_k^2` for embedded all-`k` supports is `0.4018, 0.1873, 0.0864, 0.0376, 0.0153, 0.00577, 0.00202` for `k=2..8`; `(ρ(k)/u)` alone is `0.1005, 0.00749, 4.41e-4, 2.13e-5, 8.78e-7, ...`. Paired with the support exploration count `≤6·5^{n-1}` through a link (each added plaquette image one of ≤5 through the chosen odd link), this gives a convergent weighted multi-sheet tail for link-degree≤4 patches: choose per-plaquette `B(k)` satisfying local link inequalities `C_{m_ℓ}≤∏_{p∋ℓ}B(k_p)` and verify `5x·sup_k(ρ(k)/u)B(k)^4<1` (for `k=2`, `B(2)∈[√2,1.78]` suffices at d=2; degree≤4 requires `B(2)≥14^{1/4}=1.934`, giving factor `0.1005·1.934^4≈1.40<1/(5x)=1.425`). **OPEN:** degree-5/6 seam links (e.g. `(1,1,2)`-type links in n=11 supports and higher) need a degree-aware support count or a separate allocation; we did not close that case, and we did not prove any push past β_W=0.539.

## 5. Corrected support search n≤11 (`PROVED` finite enumeration)

`src/support_search.py` fixes report's unsound prune (the correct lower bound on remaining plaquettes is `⌈exposed/4⌉`, not `1+⌈exposed/4⌉`; report Finding 1). Minimal-support BFS rooted at the `(0,1)` plaquette gives:
- n=6: 2 translation classes, all degree-2 links (cube);
- n=10: 26 translation classes, all degree-2 links (boxes/10-spheres);
- n=11: **17 prime classes**, all profile `(16 links deg2, 4 links deg3)`, minimum admissible sheet weight `F=12` (witness `(k_A,k_B,k_C)=(1,1,2)`).
report's total 26 n=11 classes includes 9 non-prime classes containing a 10-plaquette box (box + internal face), which minimal-support BFS deliberately does not extend; we did not re-enumerate those separately. All 26 (per report) have min `F=12`, so Lemma 2's `F≥12` survives; this does not touch the separate multi-sheet Lemma-3 gap.

## 6. Bridge to adjacent openings / downstream consumers / external credits

- **Downstream consumer:** the `(G2-rest)` fixed-window certificate and the multi-sheet repair target (Opening 6/11 consumers; supporting earlier working reports/report/050/053/054). The exact local ceiling ladder (to 2.14494) and the local Lee-Yang zero at 1.96162 feed any non-KP local-polymer attempt and the debate on whether local methods can reach crossover 2.2.
- **Exact local data consumer:** report/053 finite-count audits; `checks.py` gives an independent 38-assertion regression suite.
- **External context (from report, 2026-12-23 survey):**
  - **Shoal** (`shoal/yang-mills-mass-gap`, issues #8/#11, https://shoal.club/shoal/yang-mills-mass-gap); **OpenAI** October package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no mass gap); **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no files copied).
  - Strong-coupling Lean: `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; Wilson area law & exponential clustering, `4n|β_W|<1`, `d≥2`, 664 theorems, zero `sorry`; explicitly not Clay); not weak-coupling.
  - LSI/strong-coupling: **rStation** #2/#11 (AI-generated, no explicit licence; 4D SU(2) LSI/uniqueness up to `β_W<9/56≈0.1607`), Shen-Zhu-Zhu (CMP 2023) `β_W<1/12`; 2D all-coupling LSI Piazza-Shen arXiv:2610.35286; 3D scalar QED3 Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) - 3D abelian Higgs, not 4D pure YM.
  - **Random-cluster/Higman:** report §5.4 finds no Yang-Mills paper by/using Higman and no 4D weak-coupling theorem in loop-gas/random-cluster/Potts gauge literature (e.g. arXiv:2607.02434, arXiv:2507.13503 are statistical-mechanics analogies only).
  - External conditional reductions (Smith Zenodo 24094979; One Cube Hexagon 2610.00341v7; v4 Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176; arhancanli - no licence, cite only) all leave their seed/one-box input OPEN and provide no estimate for `(G2-rest)`.

## 7. Files, reproduction, and submission status

| file | content |
|---|---|
| `src/cube_graph.py` | exact 78-neighbour cube graph, clique/independence data (→ `tables/cube_graph.json`) |
| `src/exact_thresholds.py` | Sturm root proof, exact Bessel enclosures, β thresholds (→ `tables/thresholds.json`, `logs_thresholds.txt`) |
| `src/audit_g2rest.py` | exact β=0.539/0.534 hybrid audit + counterexample A/B counts/weights (→ `tables/g2rest_audit.json`, `logs_g2rest.txt`) |
| `src/support_search.py` | corrected n≤11 support search, min admissible F (→ `tables/support_search_11.json`, `logs_support_search_11.txt`) |
| `src/multisheet_data.py` | exact `ρ(k)`/`C_m` suppression table and `w_cube(2.2)`/local-Z brackets (→ `tables/multisheet_data.json`, `logs_multisheet_data.txt`) |
| `checks.py` / `checks.log` | 38 PASS / 0 FAIL aggregate exact checks |

Reproduce from `[redacted]/yang-mills/[internal archive]`:
`python3 src/cube_graph.py; python3 src/exact_thresholds.py; python3 src/audit_g2rest.py; python3 src/support_search.py 11; python3 src/multisheet_data.py; python3 checks.py`.
All decisions use Python `fractions.Fraction`/integers; no floating-point decisions in inequalities; no third-party packages.

**Public submission:** via `the release process/submit_public.py --wave report --slot report` to the private integrator inbox only; `the public repository` was never edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
