# CORRECTIONS_MASTER - consolidated errata and checkpoint patch list

**Labels:** **CORRECTION** = false/withdrawn/misstated claim or stale cross-reference requiring a text patch; **VERIFIED** = independently recomputed, already-correct text, or clean reference artifact.

**On “DEC?”:** there is **no** `DEC*.md` / decision / declaration file in `research/` (or at repo root). A case-insensitive search finds only `research/WATCH_DEC21.md`, which is a watch log, not a decisions record. No correction entry is derived from a DEC file. **VERIFIED**.

**Snapshot fingerprints (research copies; mirror copies under the internal archive are byte-identical unless noted).**

| file | md5 |
|---|---|
| `research/E_WILSON_LOOPS.md` | `8aa9e83ad8d9c9b093a02fa3c1263cc8` |
| `research/INSTANTON_TAIL_LEMMA.md` | `6265a9055b658921994eb99853f29b6b` |
| `research/WILSON_BRIDGE_IMPLICATIONS.md` | `6928517852ba488c2754fa31d9566280` |
| `research/SU3_SC_WINDOWS.md` | `2934df649228061d413af0edfe867036` |
| `research/V4_STRONGCOUPLING_AUDIT.md` | `a6662694dd2b06b2dd563aa822c5b1c5` |
| `research/FVC_THEOREM.md` | `e1987954a10ec1fc43d47ea59a0adbad` |
| `research/SC_WINDOW.md` | `82a102c2b66ec92179283d0bee28ef0d` |
| `research/SC_WINDOW_VERIFY.md` | `ec02f53677ff2d25c383ea834ce358bc` |
| `research/ALL_G_CONSTANT_CHECK.md` | `662c84fcfe5ec23da250bf4d4570355f` |

All line numbers are 1-based against these snapshots. `verify_corrections.py` re-derives the constants quoted in §1, §2.2, §6, §7 (`verify_corrections.log`).

---

## 0. Master index

| ID | Topic | Label | Primary locations | Replacement in |
|---|---|---|---|---|
| **C1** | Factor-7 flux gap `8.9435` → `log(m_f/q_i)` (generic `6.998509`) | **CORRECTION** | `E_WILSON_LOOPS.md` (13 matched lines + table L161-166), `FVC_THEOREM.md` (11 lines), `report/checks.py` L62-63; downstream docs in §1.6 | §1 |
| **C2** | IT witness `D=30log2−15log(1+e^{-15})≈20.7944`, not `15log2`; `K_N=e^{15}` does not violate uniform Θ; take `K_N→∞` | **CORRECTION** | `INSTANTON_TAIL_LEMMA.md` L25, L287-291; `instanton_tail_checks.py` L132-139, log L84 | §2 |
| **C3** | RSB “terminal zero-flux RG law” is wrong: Smith `Z_N` is the raw full-trace Wilson partition function; exact identity `D_N(h;S)=D_W(β_N(h)/D²; S L^N)`; RSB/measure-sector bridge removed | **CORRECTION** | `WILSON_BRIDGE_IMPLICATIONS.md` L48, L78, L321-348, L389, L399; `V4_CORE_AUDIT.md` L518-521, L532-533, L559, L583; stale `ESTIMATE_RELATIONS_ROUND4.md` L105-106, L117 | §3 |
| **C4** | Reversed `Sp(n)` inequality `(n+1)/(58n) < 1/58` → `> 1/58` (and `< 1/29`) | **CORRECTION** | `SU3_SC_WINDOWS.md` L164-165 | §4.1 |
| **C5** | v4 Table 3 row count `11` → `8` family rows (v7 Table I has `9`, adds `SO(3)`) | **CORRECTION** | `SU3_SC_WINDOWS.md` L129; `[internal archive]` L188, `checks.log` L3 | §4.2 |
| **C6** | Rounded constants / stale cross-refs M1-M7 + C016 (0.515 row, `B` last digit, Table 4 gaps, Table 5 B, `T₁(1/3)`, stale `β_s`, `log(3425/3416)`) | **CORRECTION** | `SU3_SC_WINDOWS.md` L246, L360-361; `WILSON_PSTS_AUDIT.md` L46, L505, L752; `V4_STRONGCOUPLING_AUDIT.md` L75-77, L371, L385, L393-394, L447, L449-452, L540-543, L622; `V4_CORE_AUDIT.md` L525 | §5 |
| **C7** | SC gap display `≥ 2.2684e-7` false as strict inequality; worst-cell fraction typo; Theorem 5 stated range `0<β_W` false for small β | **CORRECTION** | `SC_WINDOW.md` L12-14, L23-33, L230-259, L417, L533-536; `SC_WINDOW_VERIFY.md` L23-27, L128-132, L139-153, L207-209 (reference) | §6 |
| **C8** | Appendix D.6 / Lemma 55 caveat: external 96-bit ball enclosure not re-run; `PROVED-CONDITIONAL` required; float quadrature only `NUMERICAL`, not a proof | **CORRECTION** (wording) | `SC_WINDOW.md` L34-40, L176-186, L591-596, L695-697; `V4_STRONGCOUPLING_AUDIT.md` L565 | §7 |
| **C9** | Minor referee-artifact corrections: `3log` → `15log` in REFEREE table; `8.944811` context (weight 8 vs weight 15) | **CORRECTION** | `REFEREE_NEW_RESULTS.md` L25, L67 | §8.1 |
| **C10** | Related stale claims: mixed-tori explanation, box-pinning overstatement, Round-4 ABW/terminal framing, nonzero-flux sufficient vs necessary direction in downstream docs | **CORRECTION** | `ESTIMATE_RELATIONS_ROUND3.md` L103-111; `WILSON_BRIDGE_ROUND2.md` L199, L255; `ESTIMATE_RELATIONS_ROUND4.md` L23, L36, L94-106, L117; `E_FLUX.md`, `E_TOYS_ROUND2.md`, `EXTRA_ASSUMPTIONS_IMPLY_H2.md`, `CENTRE_VORTEX_GAP.md`, `R4_TO_BPLOC.md` | §8.2-8.5 |

---

## 1. C1 - Factor-7 flux gap `8.9435` → `log(m_f/q_i)`

### 1.1 Canonical corrected statement (**VERIFIED**)

Let `q_i = f^{-1}(2/(137 w_i))`, `f(q)=2log(1+q)−log(1+q²)`, `w=(8,4,2,1)`, `q_*=q_0=0.000913242517134`, and let `Δ_flux` be the lowest nonzero electric-centre-flux energy on the all-`ℓ_0` torus, with total degeneracy `m_f` of that lowest level across all seven nonzero sectors. The correct consequence of `E` is
\[
\ell_0\Delta_{\rm flux}^{(i)}\ \ge\ \log\frac{m_f}{q_i}\ \ge\ \log\frac1{q_i},\qquad m_f\ge1.
\]
The summation direction is: `θ_flux(n)=Σ_{e≠0}Σ_j λ_{e,j}^n ≥ m_f λ_{\min}^n = m_f e^{-ℓ_0Δ_flux}` and `θ_flux≤θ_0+θ_flux=θ_tot≤q_i`. The old line `θ_flux ≥ Σ_{e≠0}λ_{e,0}^n ≥ 7e^{-ℓ_0Δ_flux}` is backwards: every `e` has `λ_{e,0}^n ≤ e^{-ℓ_0Δ_flux}`, so only sectors attaining the minimum contribute a lower bound.

| `i` | `w_i` | `q_i` | universal `log(1/q_i)` | conditional 3-orbit `log(3/q_i)` | conditional all-7 `log(7/q_i)` | withdrawn `log(7/[q_i(1+q_i)])` |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 8 | 0.000913242517 | **6.998509086** | 8.097121375 | 8.944419235 | 8.943506409 |
| 1 | 4 | 0.001828157642 | **6.304446572** | 7.403058861 | 8.250356721 | 8.248530233 |
| 2 | 2 | 0.003663036489 | **5.609462834** | 6.708075122 | 7.555372983 | 7.551716639 |
| 3 | 1 | 0.007353207196 | **4.912618708** | 6.011230996 | 6.858528857 | 6.851202553 |

- **CORRECTION:** `8.9435`, `8.943506`, `8.944419`, `8.2503…`, `7.5553…`, `6.8585…`, `σ_ℓℓ_0²≥8.9435`, and `W_2pt≤e^{-8.9435 t/ℓ_0}` are **not** universal consequences of `E`. Universal generic values at `i=0` are `ℓ_0Δ_flux≥6.998509086`, `σ_ℓℓ_0²≥6.998509086`, and `W_2pt≤e^{-6.998509086 t/ℓ_0}`. `8.944419235=log(7/q_*)` requires `m_f=7` (e.g. all seven nonzero sectors degenerate); `8.097121375=log(3/q_*)` requires the minimiser to be a cubic 3-orbit (hypercubic symmetry guarantees only orbit sizes `1,3,3`).
- **VERIFIED exact sharp boundary (one all-`ℓ_0` torus, weight 8):** `8[2log(1+7q)−log(1+7q²)]=2/137` gives `q=1.304121015e-4`, gap `8.944811110` - the value quoted in `REFEREE_NEW_RESULTS.md` L67. With all four identical tori (weight sum 15) and 7 degenerate states per torus, `15[2log(1+7q)−log(1+7q²)]=2/137` gives `q=6.953619348e-5`, gap **`9.573663171`** (not `8.944811`). Single rank-one flux state per torus with weight 15 gives `q=4.868549942e-4`, gap `7.627544232`; 3-orbit per torus gives `q=1.622586445e-4`, gap `8.726318925`.
- `q_*` and all twist/zero-flux/KT constants (`r≥0.9981751815`, `Q_n−1≤q_*`, `ℓ_0Δ_0≥6.998509`, `F_el≥6.999421912`, KT exponent) are **unaffected** (**VERIFIED**).

### 1.2 `research/E_WILSON_LOOPS.md` patches (**CORRECTION**)

| line(s) | current (abbreviated) | proposed replacement |
|---:|---|---|
| 25 | `\Delta_{\rm flux}^{(0)}\ell_0\ge \log\frac{7}{q_*(1+q_*)}=8.943506\ldots` | `\Delta_{\rm flux}^{(0)}\ell_0\ge \log\frac{m_f}{q_*}\ \ge\ \log(1/q_*)=6.998509\ldots` |
| 27 | `gives \sigma_\ell\ell_0^2\ge 8.9435 ... 8.9435 is the sharp version ...` | `gives \sigma_\ell\ell_0^2\ge\log(m_f/q_*)\ge6.998509\ldots (generic m_f=1). The previously quoted 8.25 used the weaker e^{1/548}-1 bound; 6.998509 is the sharp universal flux-gap lower bound from E via f^{-1}. The former 8.9435 used an invalid factor-7 sum and is withdrawn; 8.944419=log(7/q_*) holds only if m_f=7, and 8.097121=log(3/q_*) only for a 3-orbit minimiser. Smith's sufficient split threshold remains 11.65+log m.` |
| 45 | `the explicit E⇒ Kovács-Tomboulis ... and the 8.9435/\ell_0 electric-flux gap bound.` | `the explicit E⇒ Kovács-Tomboulis area-law bound and the corrected electric-flux gap bound \log(m_f/q_*)/\ell_0 (universal generic 6.998509/\ell_0; 8.944419/\ell_0 only if m_f=7).` |
| 161 | header last column `\ell_0\Delta_{\rm flux}^{(i)}\ge\log\frac{7}{q_i(1+q_i)}` | `\ell_0\Delta_{\rm flux}^{(i)}\ge\log(m_f/q_i)` `(universal m_f\ge1:\ \log(1/q_i))` |
| 163-166 | flux column `8.94351, 8.24853, 7.55172, 6.85120` | `6.99851, 6.30445, 5.60946, 4.91262` (same as zero-flux column). Add after table: `For m_f=3 use \log(3/q_i)=(8.09712,7.40306,6.70808,6.01123); for m_f=7 use \log(7/q_i)=(8.94442,8.25036,7.55537,6.85853). Both are degeneracy-conditional; \log(7/[q_i(1+q_i)]) was invalid.` |
| 168 | `... table gives the necessary sharp bound from E alone.` | `... the universal flux column gives the necessary sharp bound from E alone (log(1/q_i)); log(3/q_i) and log(7/q_i) require the stated degeneracy hypotheses.` |
| 176 | `\Delta_{\rm flux}\ge\frac{1}{\ell_0}\log\frac{7}{q_*(1+q_*)}=\frac{8.943506\ldots}{\ell_0}.` | `\Delta_{\rm flux}\ge\frac{1}{\ell_0}\log\frac{m_f}{q_*}\ \ge\ \frac{1}{\ell_0}\log\frac{1}{q_*}=\frac{6.998509\ldots}{\ell_0}.` |
| 181 | `\sigma_\ell\,\ell_0^2\ge8.943506\ldots .` | `\sigma_\ell\,\ell_0^2\ge\log(m_f/q_*)\ge6.998509\ldots .` |
| 184 | `If the lowest nonzero flux energy ... the 7 is replaced by m; no multiplicity assumption is needed for (2.5).` | `If the lowest nonzero flux energy \Delta_{\rm flux} has total degeneracy m_f across all nonzero sectors, the bound sharpens to \ell_0\Delta_{\rm flux}\ge\log(m_f/q_*). No multiplicity assumption is needed for the universal bound \ell_0\Delta_{\rm flux}\ge\log(1/q_*), because m_f\ge1.` |
| 186 | proof `θ_flux≥Σ_e λ_{e,0}^n≥7e^{-ℓ0Δ_flux}` | `For flux, let m_f be the total degeneracy of the lowest nonzero-flux level. Then \theta_{\rm flux}(n)=\sum_{e\ne0}\sum_j\lambda_{e,j}^n\ge m_f e^{-\ell_0\Delta_{\rm flux}}. On the other hand \theta_{\rm flux}\le\theta_0+\theta_{\rm flux}=\theta_{\rm tot}\le q_*. Taking logs of m_f e^{-\ell_0\Delta_{\rm flux}}\le q_* gives \ell_0\Delta_{\rm flux}\ge\log(m_f/q_*). There is no factor 7: sectors above the minimum contribute strictly less than e^{-\ell_0\Delta_{\rm flux}}.` (delete the old final two sentences of proof) |
| 188 | `... (each T_i still has seven nonzero flux sectors) (PROVED).` | `... replacing q_* by q_i in \log(m_f/q_i) (the number of nonzero sectors is always seven, but only the minimising sector(s) enter the lower bound).` |
| 190 | `so (2.6) is \sigma\ell_0^2\ge8.94, i.e. a box of about three string lengths` | `so (2.6) is \sigma\ell_0^2\ge\log(m_f/q_*)\ge6.9985 (≥8.9444 only if m_f=7), i.e. \ell_0\sqrt{\sigma}\ge\sqrt{6.9985}\approx2.65 (≈2.99 if m_f=7)` |
| 216 | `\le e^{-8.943506\,t/\ell_0}.` | `\le e^{-6.998509\,t/\ell_0}\quad(\text{or }e^{-(\log(m_f/q_*))t/\ell_0}\text{ with degeneracy}).` |
| 313 | `\sigma_\ell\ell_0^2\ge8.9435` | `\sigma_\ell\ell_0^2\ge\log(m_f/q_*)\ge6.9985` `(8.9444 only if m_f=7)` |
| 480 | `l0*Delta_flux>=8.9435` | `l0*Delta_flux>=log(m_f/q*)>=6.9985` `(8.9444 if m_f=7)` |
| 485 | `2-pt <= exp(-8.9435 t/l0)` | `2-pt <= exp(-6.9985 t/l0)` |
| 506 | `\ell_0\Delta_{\rm flux}\ge8.94351` | `\ell_0\Delta_{\rm flux}\ge\log(m_f/q_*)\ (\ge6.99851\text{ universal};\ 8.94442\text{ only if }m_f=7)` |
| 531 | `\ell_0\Delta_{\rm flux}^{(0)}\ge\log(7/(q_*(1+q_*)))` \| `8.94350641` \| `PROVED` | `\ell_0\Delta_{\rm flux}^{(0)}\ge\log(m_f/q_*)\ge\log(1/q_*)` \| `6.99850909 (8.94441924 if m_f=7)` \| `PROVED (universal); degeneracy-conditional for 8.944419` |
| 539 | `electric-flux gap/string tension 8.9435/\ell_0` | `electric-flux gap/string tension \ge\log(m_f/q_*)/\ell_0 (generic 6.9985/\ell_0; 8.9444/\ell_0 only if m_f=7)` |

Mirror copy `[internal archive]` is byte-identical; apply same patches. Root-cause lines **186** and **184** must be fixed together with display lines or the error will recur.

### 1.3 `research/FVC_THEOREM.md` patches (**CORRECTION**)

Mirror `[internal archive]` identical. Also patch `[internal archive]` L62-63 (`log(7/t)`, `log(7/(t(1+t)))`).

| line(s) | proposed replacement |
|---:|---|
| 33 | Replace the sentence `the sharp electric-flux gaps are ... improving report's 8.943506 ...` with: **the universal electric-flux gaps are `\ell_0\Delta_{\rm flux}^{(i)}\ge\log(m_f/t_i)\ge\log(1/t_i)=(6.998509,6.304447,5.609463,4.912619)`, where `m_f` is the total degeneracy of the lowest nonzero-flux level. Values `\log(7/t_i)=(8.944419,8.250357,7.555373,6.858529)` require `m_f=7`; report's `\log(7/[t_i(1+t_i)])` and `8.943506` used the invalid factor-7 sum and are withdrawn. For general compact simple G with `M=\lvert Z(G)\rvert^3` (number of nonzero sectors `M−1`), the universal bound is still `\log(m_f/t_i)\ge\log(1/t_i)`; `\log((M−1)/t_i)` requires all `M−1` lowest states degenerate. The twist formula `q_i^*=(M−1)\delta_i/[M−(M−1)\delta_i]` in (2.7) is unaffected.** |
| 181 (eq. 2.4) | `\Delta_{\mathrm{flux},i}\ge \frac1{\ell_0}\log\frac{m_f}{t_i}\ \ge\ \frac1{\ell_0}\log\frac1{t_i}` (define `m_f` in the sentence before). |
| 186 | `For SU(2), (2.4) gives the universal bound \ell_0\Delta_{\mathrm{flux},i}\ge\log(m_f/t_i)\ge\log(1/t_i). The value \log(7/t_i) holds only if m_f=7 and is not a consequence of E alone.` |
| 188-189 (proof) | Replace `for the flux gap, there are M−1 nonzero flux sectors ... giving the bound. (If a sector were empty, replace M−1 ...)` with: `for the flux gap, each nonzero sector trace satisfies a_{i,e}=\sum_j\lambda_{e,j}^n \le \varphi_i(\ell_0)\le t_i, so every nonzero-flux energy E_{e,j}\ge\ell_0^{-1}\log(1/t_i); equivalently, if m_f is the total degeneracy of the lowest nonzero-flux level, \theta_{\rm flux}\ge m_f e^{-\ell_0\Delta_{\rm flux}} and \theta_{\rm flux}\le t_i, giving \Delta_{\rm flux}\ge\ell_0^{-1}\log(m_f/t_i). The product (M−1)\max_e\lambda_{e,\max}^n\le\sum_e a_{i,e} is false in general and is deleted.` |
| 263 | `3. \ell_0\Delta_{\mathrm{flux},i}\ge\log(m_f/t_i)\ge\log(1/t_i); for SU(2), \log(7/t_i) only if m_f=7.` |
| 271 | `\ell_0\Delta_{\mathrm{flux}}^{(0)}\ge\log(m_f/t_0)\ge6.998509086\ldots\ (\text{and }8.944419235\ldots\text{ only if }m_f=7).` |
| 276 | `The universal bound is 6.998509086=\log(1/t_0), or \log(m_f/t_0) with m_f the total degeneracy of the lowest flux level. The old values 8.944419235=\log(7/t_0) and 8.943506409=\log(7/[t_0(1+t_0)]) both require seven degenerate lowest states and are not E consequences; the factor-7 derivation was invalid (see corrected proof of (2.4)).` |
| 346-351 (table) | Replace last two columns with a single column `\ell_0\Delta_{\rm flux}^{(i)}\ge\log(m_f/t_i)\ (\ge\log(1/t_i))` with values `6.998509086, 6.304446572, 5.609462834, 4.912618708`. Add note: `Conditional values: \log(3/t_i)=(8.097121375,7.403058861,6.708075122,6.011230996) for a 3-orbit; \log(7/t_i)=(8.944419235,8.250356721,7.555372983,6.858528857) for m_f=7. The report column \log(7/[t_i(1+t_i)]) is withdrawn.` |
| 355 | Replace whole paragraph with: `**Flux gap (corrected).** The universal E consequence is \ell_0\Delta_{\rm flux,i}\ge\log(m_f/t_i)\ge\log(1/t_i), not \log(7/t_i). The factor 7 came from bounding \sum_{e\ne0}a_{i,e} below by 7 times its maximum; each summand is at most the maximum. The log(7/t_i) column is valid only under the extra hypothesis that all seven nonzero sectors share a lowest eigenvalue; report's 8.943506 used the same invalid step. Correspondingly \sigma_\ell\ell_0^2=\Delta_{\rm flux}\ell_0\ge\log(m_f/t_0)\ge6.998509 (8.944419 only if m_f=7).` |
| 554 | `- Sharp necessary consequences of E: t_i, gap bounds, twist bounds; flux gap \log(m_f/t_i)\ge\log(1/t_i)=6.998509 (8.944419 only if m_f=7; withdrawn factor-7 claim) (Thm 2.4).` |
| 590-591 | Replace two rows with `\| \ell_0\Delta_{\rm flux}^{(0)}\ge\log(m_f/t_0)\ge\log(1/t_0) \| 6.99850908596 \| PROVED (universal) \|` and `\| conditional all-7 value \log(7/t_0) \| 8.94441923502 \| requires m_f=7; not an E consequence \|`; keep `8.94350640925` only as `withdrawn invalid bound`. |

`checks.py` L62-63 patch:
```python
"gap_flux_log1_over_t": math.log(1.0 / t),
"gap_flux_log3_over_t": math.log(3.0 / t),
"gap_flux_log7_if_mf7_over_t": math.log(7.0 / t),  # conditional, NOT universal
```
Regenerate `checks.out` (currently L29-30, 41-42, 53-54, 65-66 hold `gap_flux_log7_over_t` / `gap_flux_old`).

### 1.4 `research/ZERO_FLUX_TRACE.md` and `report` status (**VERIFIED**)

- `research/ZERO_FLUX_TRACE.md` L31, L225-227 (Remark 1.3a), L233, L569 already state the correction: universal `SΔ_flux≥log(1/q_i)`, conditional 3-orbit `8.097120`, factor 7 not implied. No patch needed.
- `[internal archive]` L61-65 now computes `gapflux = log(1/q)` and `gapflux3 = log(3/q)` (the earlier referee citation to line 61 `log(7/(q(1+q)))` was fixed before 20:27; `checks.out` mtime 20:27). No patch needed.
- `research/E_WILSON_LOOPS_ROUND2.md` L65-70, L103-108, L243-250 already withdraw factor 7 and state `log(m_f/q_*)`; **VERIFIED** reference wording.

### 1.5 Other already-correct or conditional references (**VERIFIED**)

- `research/CHESSBOARD_GAP.md` L33-38, L226-248, L462-463, L490-500 correctly labels `8.944419` as all-7 conditional and refuses `8.943506` as universal. No patch.
- `research/MASTER_IMPLICATION_GRAPH.md` L18, L22, L254, L302 correctly lists factor-7 as dead/error. No patch.
- `research/CENTRE_VORTEX_GAP.md` formula with total multiplicity `G_flux` is structurally valid but uses the weaker `q_*(1+q_*)`; see §8.3 for update to `log(G_flux/q_*)` and removal of “minimal 7”.

### 1.6 Downstream shared-doc propagation sweep (**CORRECTION**; non-targeted docs)

These docs still assert the invalid factor-7 value as an `E` consequence (or use it in downstream arithmetic). Apply the universal replacement `8.943506/8.944419 → 6.998509` (or `log(m_f/q_i)`, `8.944419` only with explicit `m_f=7`); recompute any numbers derived from it.

| file | exact lines | proposed replacement / action |
|---|---:|---|
| `research/AREA_LAW_IMPLICATIONS.md` | 73-74, 88, 131, 426 | L73-74: `\ell_0\Delta_{\rm flux}\ge\log(m_f/q_*)\ge\log(1/q_*)=6.998509086`, `\sigma_\ell\ell_0^2\ge\log(m_f/q_*)\ge6.998509086`. L88 last col: `6.99851`. L131: `\ell_0\Delta E\ge\log(m_{\rm deg}/q_*)-type` (or use actual multiplicity). L426: `\ell_0\Delta_{\rm flux}\ge6.9985` generic (8.9444 only if `m_f=7`). Lines 181, 423, 441 with explicit `M` bounds are sufficient conditions and may stay, with wording `sufficient`. |
| `research/CENTRE_VORTEX_GAP.md` | 35-39, 155-160, 177-181, 343-346, 381 | Replace (0.4)/(2.6)/(4.2) with `\ell_0\Delta_{\rm flux}\ge\log(G_{\rm flux}/q_*)` (use `\theta_{\rm flux}\le\theta_{\rm tot}\le q_*`; old `q_*(1+q_*)` is weaker). Table row: `\log(G_{\rm flux}/q_*)=6.998509+\log G_{\rm flux}` values `6.99851, 7.69166, 8.38480, 8.94442, 9.07795, 9.63757, 11.02296`. Delete L181 “G_flux=7 is the minimal SU(2) nonzero-flux content”: generic is `G_flux=1`; 7 requires all seven sectors degenerate. L381 target: `\ge6.9985/\ell_0` (8.9444 conditional). |
| `research/E_FLUX.md` | 34-39, 275-282, 377, 582 | **Direction error:** item 3 / §2.4 item 7 states a sufficient flux-trace hypothesis as an `E`-only necessary consequence. Replace L34-39 heading/text with: `3. **SU(2) electric-flux energy (corrected).** The universal necessary consequence of E is \ell_0\Delta_{\rm flux}\ge\log(m_f/t_0)\ge\log(1/t_0)=6.998509... (m_f = total lowest-flux-level degeneracy; 8.94442 only if m_f=7). Under the additional sufficient hypothesis \sum_{e\ne0}\sum_j e^{-\ell_0(E_j-E_0)}\le M e^{-\ell_0\Delta}, E follows whenever M e^{-\ell_0\Delta}\le t_0; this is a sufficient condition, not an E consequence.` Replace L275-282 with the same corrected statement and drop “rigorous E-only consequence” / “restores 8.945”. L377: `from E alone (necessary), \sigma S^2\ge\log(m_f/t_0)\ge6.998509`; L582 summary likewise. Line 373 (`15η+30log(1+7m e^{-SΔ})`) is a sufficient criterion and may remain. |
| `research/E_TOYS_ROUND2.md` | 46-55, 349-355, 386 | L51-55: replace flux-energy bullet by `for SU(2), the universal necessary bound is \ell_0\Delta_{\rm flux}\ge\log(m_f/x)=\log(1/x)+\log m_f\ge6.998509...` (8.94442 only if `m_f=7`); the displayed `\log(7m/x)` is the sufficient threshold under a per-sector trace bound. L349-355: rewrite as `if ... total flux trace \le m e^{-\ell_0\Delta E}, then E follows when m e^{-\ell_0\Delta E}\le x_0` (sufficient); the necessary statement is `\ell_0\Delta_{\rm flux}\ge\log(m_f/x_0)`, generic 6.998509. L386: remove “general ... flux-energy \ell_0ΔE≥8.9444+\log m”; replace with `\ge6.998509+\log m_f`. |
| `research/EXTRA_ASSUMPTIONS_IMPLY_H2.md` | 19, 183-188, 403 | L19: after `and SU(2) flux-energy threshold` replace with `actual flux gap \ell_0\Delta_{\rm flux}\ge\log(m_f/t_0)\ge6.998509 (8.944419 only if m_f=7)`; the separate `\log(7m/t_0)` is a sufficient threshold under the stated per-sector trace hypothesis, not an E consequence. L183-188: state the trace bound as sufficient; necessary form is `\ell_0\Delta_{\rm flux}\ge\log(m_f/t_0)`, generic `6.998509`, delete claim `E requires ... 8.944419+\log m`. L403: change ledger to `checks \log(1/t_0)=6.998509` and note `\log(7/t_0)=8.944419` only as conditional all-7. |
| `research/R4_TO_BPLOC.md` | 273, 287-288 | L273: `flux threshold (universal) \ell_0\Delta_{\rm flux}\ge\log(1/t_0)=6.99850910` (not `\log(7/t_0)`); add `8.94441925 only if m_f=7`. L287-288: recompute sizes with `\log(1/t_0)` for one state / total trace multiplicity `M=1`; keep `\log(7/t_0)` only if sevenfold degeneracy is explicitly assumed. Recheck the labels `M=1` vs `M=7`. |
| `research/FLUX_GAP_STRING_TENSION.md` | 28, 46, 162, 173, 179, 198, 372, 390, 407-410, 457-459, 486, 489 | Many derived claims depend on `8.94351`; **replace universal bound by `6.998509` (or `log(m_f/q_*)`; `8.944419` only if `m_f=7`) and recompute**. L28: `0.783` and difference `log7−2log(1+q*)=1.94408` are invalid; Δ_flux and F_el are distinct (`F_el=nΔ_k+log(1+θ_tot)−log S_k`); no universal ratio/difference. L46/407-408: `8.94351+π/3=9.99070` and the “crosses” conclusion change under the corrected bound: `6.998509+π/3=8.04574<9.57370`, so the naive Lüscher-shifted value no longer crosses the sufficient thresholds; redo the comparison. L162, L372, L410: remove allowed range `Δ_fluxℓ0=8.9435` with `F_el=6.9994` and difference `1.944`. L173, L198, L390, L457: winding rate `6.99851/\ell_0`; L486: `6.99850909`; L489: `6.99851` (conditional `8.944419` if m_f=7). L459: margin comparison must use `6.9985` vs `9.5737-9.8614`, not `8.9435`; re-evaluate. |

---

## 2. C2 - IT witness: `D=30log2−15log(1+e^{-15})≈20.7944`, not `15log2`

### 2.1 Canonical corrected witness (**VERIFIED**)

For the positive-diagonal family with vacuum `1`, `K_N` neutral excited states at rate `e^{-m}`, `S=15/m`, `t_ref=S/2`, no flux states:
- `θ_0(t_ref)=K_N e^{-7.5}`; `θ_0(S)=K_N e^{-15}`; `θ_0(2S)=K_N e^{-30}`.
- For `K_N=e^{15}`: `θ_0(S)=1`, `θ_0(2S)=e^{-15}`,
  `b=2log(2)−log(1+e^{-15})`, and
  `D=15 b = 30log2 − 15log(1+e^{-15}) = 20.794410828…`, not `15log2=10.397207708…`.
- `K_N=e^{15}` is a fixed constant; `θ_0(t_ref)=e^{7.5}` is finite, so this single member does **not** violate a uniform-in-`N` bound `Θ`. The intended counterexample takes `K_N→∞`; then `θ_0(t_ref)→∞`, IT-T fails, and `D=15[2log(1+K_N e^{-15})−log(1+K_N e^{-30})]→∞`, so E fails too. The no-implication conclusion is correct; only the printed witness was wrong.
- `REFEREE_NEW_RESULTS.md` L25 prints `30log2−3log(1+e^{-15})`; this is a typo for `15log(1+e^{-15})` (see §8.1).

### 2.2 `research/INSTANTON_TAIL_LEMMA.md` patches (**CORRECTION**)

Mirror `[internal archive]` identical.

Replace L287-291 by:
```text
> **Counterexample 7.1 (positive-diagonal transfer family).** `COUNTEREXAMPLE` (abstract reflection-positive transfer operators). On each of the four tori take a positive diagonal transfer operator with eigenvalues \(1\) (vacuum), \(K_N\) neutral excited states at rate \(e^{-m}\) (so the zero-flux gap is \(m\) for every \(N\)), and no nonzero-flux states (so FG is vacuous). It is reflection positive (positive self-adjoint/positive-definite diagonal). At \(S=15/m\), \(t_{\rm ref}=S/2\), the neutral reference trace is \(\vartheta_0(t_{\rm ref})=K_N e^{-7.5}\); for \(K_N\to\infty\) this diverges, so no uniform \(\Theta\) exists and IT-T fails. At full time \(\vartheta_0(S)=K_N e^{-15}\) and \(\vartheta_0(2S)=K_N e^{-30}\), hence for equal four-torus spectra
> \[
> D=15\bigl[2\log(1+K_N e^{-15})-\log(1+K_N e^{-30})\bigr]\longrightarrow\infty
> \quad(K_N\to\infty),
> \]
> so E fails as well. (At the single value \(K_N=e^{15}\), \(\vartheta_0(S)=1\), \(\vartheta_0(2S)=e^{-15}\), and \(D=15[2\log 2-\log(1+e^{-15})]=30\log2-15\log(1+e^{-15})\approx20.7944108\gg2/137\), not \(15\log2\); moreover fixed \(K_N=e^{15}\) gives only finite \(\vartheta_0(t_{\rm ref})=e^{7.5}\) and does not by itself violate uniform \(\Theta\). The no-implication conclusion requires \(K_N\to\infty\).)
> This is a transfer-operator counterexample, not a 4D gauge construction.
```
Replace L25 (item 6) by:
```text
6. **Provability of IT itself.** IT-T is not a consequence of gap+flux+positivity: explicit reflection-positive positive-diagonal transfer operators with fixed gap and flux gap but unbounded neutral degeneracy \(K_N\) violate any uniform \(\Theta\) and violate E (Counterexample 7.1). Qualitative finiteness of IT-T at Smith's actual weak-coupling trajectory is `PROVED-CONDITIONAL` on the rectangular fixed-box comparison for Smith Prop. 4.32 (Lemma R of `E_ATTACK_ROUND2`; see `INSTANTON_TAIL_ROUND2.md` §0.1/§1, with non-effective \(\Theta_{\rm auto}=\exp(O_h(S^4))\)). What remains open is quantitative small-\(\Theta\) IT-T at a physical box (`GAP`/`CONJECTURE`); the semiclassical instanton route is obstructed (one-loop size integrand \(\rho^{7/3}\) IR divergent, \(nS^4\sim25\), truncated tails give \(D<0\)). No inconsistency of IT is known. `COUNTEREXAMPLE` (abstract) for non-implications; `PROVED-CONDITIONAL` (qualitative at Smith trajectory, on Lemma R); `GAP` (quantitative 4D SU(2)).
```
Update `[internal archive]` L132-139:
```python
print("\n(d) Degenerate neutral family: gap=m=1 fixed, K excited states at energy 1, S=15, t_ref=7.5")
for K in (1.0, 100.0, math.exp(15.0), 1.0e8):
    th_ref = K * math.exp(-7.5)
    th_S = K * math.exp(-15.0)
    th_2S = K * math.exp(-30.0)
    b_i = 2.0 * math.log1p(th_S) - math.log1p(th_2S)
    D = 15.0 * b_i
    print(f"  K={K:12.3e}: theta(t_ref)={th_ref:9.3e}, theta(S)={th_S:9.3e}, D={D:8.4f}, E? {D <= E_T}")
print("  For K=e^15: D=30log2-15log(1+e^-15)=20.7944108 (NOT 15log2=10.3972).")
print("  As K_N -> infinity, no uniform Theta exists even though gap m=1 and flux gap irrelevant.")
```
Regenerate `instanton_tail_checks.log` (currently L84 reports `D=10.3972` from the erroneous `theta(2S)=theta(S)^2` step). `research/INSTANTON_TAIL_ROUND2.md` L14-15, L75-77 and its `instanton_tail_round2_checks.py` use the corrected family and are **VERIFIED** (no change).

---

## 3. C3 - RSB raw-trace correction

### 3.1 Canonical facts (**VERIFIED**)

Direct quotes (`research/E_ROUTES.md` §0, `research/SMITH_AUDIT.md` §3, `research/WILSON_BRIDGE_ROUND2.md` Lemma 1.1):
- Smith `Z_N(S)=Z_{Λ_N(S),β_N(h)}` is the **raw full-trace Wilson partition function** on the periodic 4-torus at spacing `a_N=L^{-N}`, normalized Haar, **no sources**, Wilson action. It is **not** a terminal RG-law zero-flux partition function; the zero-flux/centre split is an auxiliary spectral reading of `D_N` (`E_ROUTES` §2.2), not a changed measure.
- Exact identity: with `β_{v4}=β_N(h)/D²`, `n=S/a_N=S L^N`, `|P(n)|=6n^4`, `|P(2n)|=16|P(n)|`,
  `D_N(h;S)=D_W(β_N(h)/D²; n)` exactly (`PROVED` in report Round 2 Lemma 1.1; `e^{-β_N|P|}` cancels `16(−β_N|P(n)|)−(−β_N|P(2n)|)=0`).
- Hence no measure/sector comparison (RSB) remains. What remains genuinely open is the dynamical datum: **(M2)** trajectory identification with a v4 tuning, or **(M3)** pinned-box `(B°)` for the raw Wilson system at `β_N(h)/D²` and box `T_0(N)=ℓ_0 L^N/2` (then `D_N(h;ℓ_0)≤310547/33032192<2/137`).
- `research/WILSON_BRIDGE_ROUND2.md` L29-40, L45-75, L203-224, L252-260 already state all of this; **VERIFIED** reference.

### 3.2 `research/WILSON_BRIDGE_IMPLICATIONS.md` patches (**CORRECTION**)

Mirror `[internal archive]` identical.

- **L48** replace whole item 7 with:
```text
7. **Literal Smith `E`: exact raw-trace matching, one open dynamical datum.** `E` concerns Smith's raw full-trace Wilson partition function `Z_N(S)=Z_{Λ_N(S),β_N(h)}` (normalized Haar, no sources) at fixed admissible `ℓ₀` and `a_N=L^{-N}`; it is *not* a terminal RG-law zero-flux partition function (`SMITH_AUDIT` §3, `E_ROUTES` §0). Exact algebra gives `D_N(h;S)=D_W(β_N(h)/D²; S L^N)` with the bulk constant cancelling (`|P(2n)|=16|P(n)|`; `WILSON_BRIDGE_ROUND2` Lemma 1.1), so **no RG-sector-box bridge (RSB) and no measure/sector comparison is needed**. What remains open is dynamical: the raw Wilson system at `β_N(h)/D²` satisfies `(B°)` at the pinned box `T₀(N)=ℓ₀L^N/2` (`M3`), or its trajectory matches a v4 tuning (`M2`). Smith's twist bounds are necessary lower bounds on `D` and follow from `E`; they cannot replace `M2/M3`. No unconditional Wilson⇒Smith `E` implication is proved; it remains **OPEN**.
```
- **L78** replace sentence `Here Z_N is Smith's terminal RG-law ... see §4.4` with:
```text
Here `Z_N(S)=Z_{Λ_N(S),β_N(h)}` is the raw full-trace Wilson torus partition function at spacing `a_N=L^{-N}` and exact-shooting bare coupling `β_N(h)` (normalized Haar, no sources; `E_ROUTES` §0, `SMITH_AUDIT` §3). It is not a terminal RG-law zero-flux partition function; the centre-flux split is only an auxiliary spectral reading of `D_N`. See `WILSON_BRIDGE_ROUND2` Lemma 1.1 and correction in §4.4 below.
```
- **§4.4 L321-348**: replace the whole RSB block (heading through item 4 before `---`) with:
```markdown
### 4.4 Passage to literal Smith `E`: exact raw-trace identity, no RSB bridge

Smith's `E` is a statement about `Z_N(S)=Z_{Λ_N(S),β_N(h)}`, the raw full-trace Wilson partition function at depth `N` and spacing `a_N=L^{-N}` (normalized Haar, no sources). Our Wilson theorems concern the same raw Wilson object at action coupling `β_N(h)/D²`; the two are matched exactly.

**Lemma 4.8 (raw-trace identity; `PROVED`; `WILSON_BRIDGE_ROUND2` Lemma 1.1).** With `β_{v4}=β_N(h)/D²`, `n=S/a_N=S L^N`, and `ρ:G→U(D)` faithful,
\[
Z_N(S)=e^{-\beta_N(h)|P(n)|}Z_W^{\rho(G)}\!\left(\frac{\beta_N(h)}{D^2};n,n,n,n\right),\qquad |P(2n)|=16|P(n)|,
\]
so
\[
D_N(h;S)=D_W\!\left(\frac{\beta_N(h)}{D^2};\,n\right),\qquad n=S L^N.
\tag{4.5}
\]
The constant `e^{-β_N|P|}` cancels between `16 log Z_N(S)` and `log Z_N(2S)`. This identity includes all centre/twist sectors; there is **no** measure mismatch, **no** zero-flux projection in `E`, and **no** RSB comparison to prove. Smith's twist bounds are necessary consequences of `E` on the same traces.

**Remaining open datum (instead of RSB).**
- **(M2) Trajectory match:** a v4 PSTS/continuum tuning whose action coupling at inverse spacing `N_{v4}=L^N` equals `β_N(h)/D²` for all large `N`.
- **(M3) Pinned-box datum:** there is `K` such that for every `N≥K` the raw Wilson system at `β_N(h)/D²` satisfies `(B°)` at the exact integer box `T_0(N)=ℓ_0 L^N/2`; then `D_N(h;ℓ_0)≤310547/33032192<2/137`.

**What about `(B°)+twist bounds ⇒ E`?** Twist bounds are necessary lower bounds on `D` and do not prove the pinned-box `(B°)`/trajectory datum. Abstract counterexample A′ still shows `(B°)+(M°)+` all twist bounds do not imply same-box `D≤2/137`; counterexample B shows twist ratios alone say nothing about neutral multiplicity. Thus the open content is exactly M2/M3, not a sector/measure bridge.
```
- **L389** table row: replace with two rows:
```markdown
| Exact raw-trace identity `D_N(h;S)=D_W(β_N(h)/D²; S L^N)` | **`PROVED`** | `WILSON_BRIDGE_ROUND2` Lemma 1.1; constant cancellation `|P(2n)|=16|P(n)|` |
| Remaining dynamical datum: M2 trajectory match or M3 pinned-box `(B°)` at `T₀(N)=ℓ₀L^N/2` | **OPEN** | `WILSON_BRIDGE_ROUND2` §4.3; no measure/sector bridge remains |
```
- **L399** item 3: replace with:
```markdown
3. **Close the remaining dynamical datum (M2/M3).** Prove `(B°)` for the raw Wilson system at `β_N(h)/D²` at the pinned box `T₀(N)=ℓ₀L^N/2` (`M3`), or identify Smith's trajectory with a v4 tuning (`M2`). No sector/measure comparison is needed (`D_N(h;S)=D_W(β_N(h)/D²;S L^N)` exactly); handle the fixed-`ℓ₀` vs moving-`T₀` and `a_N=L^{-N}` vs `1/N` quantifiers in the pinned-box statement. A fixed admissible `ℓ₀≥32t₀` removes the earlier "box-pinning gap" (see §8.2).
```

### 3.3 `research/V4_CORE_AUDIT.md` terminal-law wording patches (**CORRECTION**)

- **L518**: replace `(terminal RG law, zero-flux torus; equivalently ...)` with `(raw full-trace Wilson partition function Z_{Λ_N(ℓ₀),β_N(h)} at exact-shooting β_N(h); equivalently 16 log I_{N,ℓ₀}−log I_{N,2ℓ₀} with bulk v_r(h) subtracted, 16·1⁴−2⁴=0)`.
- **L519**: replace `topological zero-flux sector` with `full trace (all centre-flux sectors); the zero-flux split is an auxiliary spectral reading only`.
- **L521**: replace `terminal effective law π_N of Balaban RG at depth N, coupling β_N(h) shooting to fixed h; zero-flux sector` with `raw Wilson measure at exact-shooting bare coupling β_N(h); full torus including all flux sectors`.
- **L532-533**: replace `measure (raw Wilson at bare β_N vs depth-N RG effective law), sector (full trace vs zero-flux)` with `geometry (temporal 2× on a fixed spatial cube vs isotropic 2× in all four directions), tuning/box parameters (β_{N,p} vs exact-shooting β_N(h)/D²), and scale coefficient; both are full-trace raw Wilson measures (exact identity D_N(h;S)=D_W(β_N(h)/D²;S L^N) up to n=S L^N), so there is no measure/sector mismatch (corrected 2026-12-21 per report Round 2)`.
- **L559**: replace `trajectory/terminal effective law/zero-flux sector (unlike Smith's E)` with `RG trajectory/terminal effective law; both v4 (M°) and Smith E are raw full-trace Wilson defects, differing in geometry/tuning/box quantifiers`.
- **L583**: replace `Smith's terminal RG law` with `Smith's raw Wilson partition function at exact-shooting β_N(h) (not a terminal RG law; report Round 2 Lemma 1.1)`.

### 3.4 Stale Round-4 RSB/ABW framing (**CORRECTION**)

`research/ESTIMATE_RELATIONS_ROUND4.md` (mirror `[internal archive]`, byte-identical md5 `1a32726208f2541e7411df16fb7d602a`):
- **L105-106**: replace both items with the raw-trace correction: `Smith Z_N(S) is the raw full-trace Wilson partition function (normalized Haar, no sources; SMITH_AUDIT §3, E_ROUTES §0); exact identity D_N(h;S)=D_W(β_N(h)/D²;S L^N) (report Round 2 Lemma 1.1). There is no terminal-law/zero-flux mismatch and no RSB measure/sector comparison; the remaining datum is M2/M3 (pinned-box (B°) or trajectory match).`
- **L117**: replace `Prove/refute RSB ...` with `M2/M3 sharpening: prove pinned-box (B°) for the raw Wilson system at β_N(h)/D², or identify Smith's trajectory with a v4 tuning; RSB itself is removed by the exact raw-trace identity.`
- **L23, L36, L94, L101-117**: mark RSB/ABW-status statements superseded by report Round 2 + report universal MAC(2) (`D_iso(2T₀)≤B(x₀)=2.30149e-4<2/137` for every PSTS; literal ABW(2) not needed; free-Maxwell ABW tests irrelevant to E). The stale “RSB remains OPEN” conclusion should read `remaining open datum is M2/M3, not RSB`.
- The same Round-4 content is in `[internal archive]`; apply the same patch. Also the mixed-tori **CORRECTION** in `ESTIMATE_RELATIONS_ROUND3.md` L103-111 (mirror byte-identical; see §8.2).

---

## 4. C4/C5 - `Sp(n)` inequality and table row counts

### 4.1 `research/SU3_SC_WINDOWS.md` L164-165 (**CORRECTION**)

Current: `Sp(n) gives (n+1)/(58n) < 1/58; SO(N) gives (N−2)/(58N)<1/58; exceptions are far below.`
Replace with:
```text
* In `β_W/N²` units, the general curvature endpoint is `h∨/(29Nℓρ) ≤ 1/29`, equality only SU(N);
  Sp(n) gives `1/58 < (n+1)/(58n) < 1/29` for `n≥2` (tending to `1/58` from above; `Sp(2)`: `3/116=0.025862 > 1/58=0.017241`);
  SO(N) gives `(N−2)/(58N)<1/58`; exceptions are far below.
```
(**VERIFIED:** `(n+1)/(58n)=(1+1/n)/58>1/58` for all finite `n≥1`; `<1/29` for `n≥2` because `2(n+1)<4n` iff `n>1`.)

### 4.2 Row count: `research/SU3_SC_WINDOWS.md` L129 and companion artifacts (**CORRECTION**)

Current L129: `* v4 Table 3 has the same 11 rows (without SO(3)) with identical values; no discrepancy. v7’s`
Replace with:
```text
* v4 Table 3 has 8 family rows (without `SO(3)`) with identical values; no discrepancy (v7 Table I has 9 rows). v7’s
```
- `[internal archive]` **L188**: replace `its 11 rows are the same rows without SO(3)` with `its 8 rows are the same rows without SO(3)`.
- Regenerate `[internal archive]` (currently L3 repeats `its 11 rows…`).
- `research/SU3_SC_WINDOWS.md` L24 already says `9 families`; **VERIFIED**. **VERIFIED:** v4 Table 3 has 8 families (`SU(N), SO(N), Sp(n), G2, F4, E6, E7, E8`); v7 Table I has 9 adding `SO(3)`.

---

## 5. C6 - Rounded constants / stale cross-references (M1-M7, C016)

Aligns with `research/ALL_G_REPAIR.md` §4 (report). All items below are **CORRECTION**; none changes a theorem, certificate, window, or endpoint.

### 5.1 `research/SU3_SC_WINDOWS.md`

| line | current | replacement |
|---:|---|---|
| 246 | `\| 0.515=103/200 \| 1.359592 \| 0.667482 \| 0.992378 \| 0.007651 ≥ 0.0076 \| matches 0.9924, 0.0076 \|` | `\| 0.515=103/200 \| 1.359591166 \| 0.667481319 \| 0.992378 \| 0.007651 ≥ 0.0076 \| matches 0.9924, 0.0076 \|` (display-safe 9-dec outward upper values; exact `Z_*=1.359591166…`, `ε=0.667481319…`; nearest 6-dec are `1.359591`, `0.667481`; old `1.359592`, `0.667482` were looser 6-dec ceilings) |
| 360-361 | `6-12× gap to the crossover (λ≈35-58 vs λ_c≈3)` | `11.5-19.3× gap to the crossover (λ≈34.6-58 vs λ_c≈3; exact factor 150/13-58/3)` (**VERIFIED:** `(450/13)/3=11.5385`, `58/3=19.3333`) |

### 5.2 `research/WILSON_PSTS_AUDIT.md` L46, L505, L752 (**CORRECTION**)

Replace each `3.3547058586244304×10⁻⁵` with `3.3547058586244303×10⁻⁵` (17 s.f.; exact `3.354705858624430311235356e-5`, next digit 1; previous digit 4 was a one-unit last-digit slip). L753 already has `T₁(1/3)=4965.05` (**VERIFIED**).
Downstream same last-digit occurrences (also **CORRECTION**): `research/V4_STAR_AUDIT.md` L17, L197; `research/V5_AUDIT.md` L149 (replace `…4304` → `…4303`; `V4_STRONGCOUPLING_AUDIT.md` L394 `3.354705858624430e-5` is 16 s.f. and **VERIFIED**).

### 5.3 `research/V4_STRONGCOUPLING_AUDIT.md` (**CORRECTION**)

| line(s) | replacement |
|---:|---|
| 75-77 | Change parenthetical to: `(the flattened fraction was initially misread in V4_CORE_AUDIT.md; current V4_CORE_AUDIT.md lines 285/503 already carry the correction, and WILSON_PSTS_AUDIT.md has no 38 r_KP / 0.20482 claim; 38 r_KP > r_KP is outside the zero-free disc and makes Lemma 109's ω=1/2 check impossible; with (3/8)r_KP, s=(3/4)r_KP gives exactly the paper's 5.93×10⁻⁶)`. |
| 371 | `\| 1/3 \| 0.866667 \| 0.133333 \| 4,965.05 \|` (exact `750 ln 750=4965.054904898`, nearest 2-dec `4,965.05`) |
| 385 | Replace `all listed gap values match.` with: `all listed gap values agree within one display step. Six of the eleven printed gaps are truncated rather than nearest-rounded (v4 prints them so): (1/100,21) 3.22e-2 [exact 3.225709e-2, nearest 3.23e-2]; (1/5,117) 5.78e-3 [5.789734e-3, nearest 5.79e-3]; (1/4,191) 3.54e-3 [3.546591e-3, nearest 3.55e-3]; (1/3,981) 6.90e-4 [6.905187e-4, nearest 6.91e-4]; (7/20,2781) 2.43e-4 [2.435810e-4, nearest 2.44e-4]; (9/25,42205) 1.60e-5 [1.605020e-5, nearest 1.61e-5]; locations preprints_v4_extracted.txt lines 8881, 8889, 8891, 8895, 8897, 8899. No inequality affected.` |
| 393-394 | Replace `computed values match listed to 3-4 digits:` and list with: `Computed values are 2.590688e-5, 2.600294e-5, 3.354705858624430e-5, 3.343270e-5. Rows 1 and 3 match the paper's printed 4 s.f. (2.591e-5, 3.355e-5); rows 2 and 4 are printed 1 unit high in the 4th s.f. (printed 2.601e-5 vs exact 2.6002944034e-5, nearest 2.600e-5; printed 3.344e-5 vs exact 3.3432704451e-5, nearest 3.343e-5) and are conservative upper bounds (preprints lines 20481, 20489).` |
| 447 | notation nit: `ω=β₁/s_D=1/2` → `ω=β_s/s_D=1/2`. |
| 449-452 | Replace `**Shared-file correction needed** ... transcription error, not a v4 mathematical error).` with: `**Already resolved in shared files:** current V4_CORE_AUDIT.md lines 285/503 carry β_s=(3/8)r_KP≈0.00202125; WILSON_PSTS_AUDIT.md contains no occurrence of r_KP, β_s, 38 r_KP, or 0.20482. This was a transcription error, not a v4 mathematical error.` |
| 540-543 | Replace `(fix V4_CORE_AUDIT.md, WILSON_PSTS_AUDIT.md)` with `(already fixed in V4_CORE_AUDIT.md; WILSON_PSTS_AUDIT.md is clean)`. |
| 622 | Replace `in shared audits` with `(already fixed in V4_CORE_AUDIT.md and absent from WILSON_PSTS_AUDIT.md)`. |

Also add D.6 caveat in §7 item 3 (L565): see §7.3.

### 5.4 `research/V4_CORE_AUDIT.md` L525 (**CORRECTION**)

Replace `0.002632/ℓ₀` with `0.002631/ℓ₀` (exact `log(3425/3416)=0.002631195787865…`; `0.00263/ℓ₀` at L523 is **VERIFIED**). This is C016 in `CONSTANTS_VERIFICATION.md`.

### 5.5 Remaining stale `38 r_KP` quotes (**CORRECTION**; historical/quotation cleanup)

- `research/P_BOOTSTRAP.md` L170 (`β_s=38 r_KP≈0.20482` inside quoted Def. 19) and L202 (`+Z*(T,38r_KP)`): add `[sic; flattened 3/8 read as (3/8)r_KP≈0.00202125]`, or correct to `(3/8) r_KP`.
- `research/V4_STAR_AUDIT.md` L44 (quoted v4 conventions `β_s = 38 r_KP`): add `[sic; =(3/8)r_KP]`.
- `research/V4_ZEROS_AUDIT.md` L37, L220, L512 (`38 r_KP`, `38r_KP`, `β1=0.205`; also `34 r_KP` in the L220 quote): add `[sic; flattened 3/8 read as (3/8)r_KP≈0.00202125 and flattened 3/4 as (3/4)r_KP≈0.0040425; β1≈0.00202]` and do not propagate `0.205`.
- Current `V4_CORE_AUDIT.md` L285, L503 and `WILSON_PSTS_AUDIT.md` are clean (**VERIFIED**).

---

## 6. C7 - SC window: gap display, worst cell, Theorem 5 range

All in `research/SC_WINDOW.md` (mirror `[internal archive]` identical). Cross-checked by `research/SC_WINDOW_VERIFY.md` L23-27, L128-132, L139-153, L207-209 and `[internal archive]` L10-11.

| line(s) | current | label | proposed replacement |
|---:|---|---|---|
| 12-14 | `A sharper five-neighbour variance bound ... Var⟨B_b,e⟩ ≥ β_W² V_new(β_W), with V_new(0.3627) ≥ ...` (no range) | **CORRECTION** | `A sharper five-neighbour variance bound for 1/3≤β_W≤3627/10000, Var⟨B_b,e⟩ ≥ β_W² V_new(β_W) (proof requires β_W≥1/3; on 0≤β_W<1/3 the final contraction still holds via λ0≤13/15), with V_new(0.3627) ≥ 0.4833062 ...` |
| 23-28 | `Main certified inequality: for every 0 ≤ β_W ≤ 3627/10000, ... λ*=6θcs(c)≤0.99958502<1, θ=1−2gβ_W²V_new, ... Hence ε_min...` | **CORRECTION** | `Main certified inequality: for 1/3≤β_W≤3627/10000, λ*(β_W)=6θ(β_W)c s(c)≤0.99958502<1 with θ=1−2gβ_W²V_new(β_W), g=3/40. For 0≤β_W≤1/3, λ*≤λ0(β_W)≤λ0(1/3)=13/15<1 directly (no variance bound needed; the inequality (15) with V_new is false for small β_W>0). Hence uniformly on 0≤β_W≤3627/10000, ε_min=1−sup λ*≥4.14982×10^-4.` |
| 32-33 | `... periodic-cube transfer gap ≥ log(63/32)/T_uniform ≈ 2.2684×10^-7.` | **CORRECTION** | `... periodic-cube transfer gap = log(63/32)/T_uniform = 2.268385283…×10^-7 (so ≥ 2.26838×10^-7; the rounded display 2.2684×10^-7 must not be used with ≥).` |
| 230-233 | `### Theorem 5 ... Let 0<β_W≤3627/10000 (in fact the proof works whenever β_W≥1/3 and K=6β_W≤K_1).` | **CORRECTION** | `### Theorem 5 ... Let 1/3≤β_W≤3627/10000 (so K=6β_W≤K_1=109/50). Inequality (15) is false for 0<β_W<1/3: as β_W→0+, Var/β_W²→5/4=1.25 while V_new(0)=45/32=1.40625; the concavity step R(p)≤R(1) needs ∂_iR(1)=β_W deg(i)−1≥0, i.e. β_W≥1/3. The final window and main contraction on [0,1/3] are unaffected (see L23-28).` |
| 417 | `[3263419/9000000,3627/10000]` | **CORRECTION** | `[6527719/18000000,3627/10000]` (exact last cell of the 600-cell grid; `3263419/9000000=0.362602…` is a non-last cell; see `verify.log` L10) |
| 533-536 | `gap at least ... =2.26839×10^{-7}…>0.` | **CORRECTION** | `transfer-matrix gap ... =2.268385283…×10^{-7}>2.26838×10^{-7}>0.` |
| 578 | `\| Improved five-neighbour variance V_new, Theorem 5 \| PROVED \|` | **CORRECTION** | `\| Improved five-neighbour variance V_new, Theorem 5 (proved for 1/3≤β_W≤0.3627; statement (15) false for 0<β_W<1/3) \| PROVED \|` |

**VERIFIED:** exact gap `log(63/32)/2,986,260 = 2.2683852832365774e-7`; `2.2684e-7−gap=1.4717e-12`, `2.26839e-7−gap=4.7168e-13`; correctly rounded displays are `2.26839e-7` (6 s.f.) and `2.2684e-7` (5 s.f.), but any strict lower bound must be `≤2.268385…e-7`, e.g. `≥2.26838e-7`. `SC_WINDOW_VERIFY.md` already documents this; **VERIFIED**, no edit needed there.

---

## 7. C8 - Appendix D.6 caveat (canonical wording)

### 7.1 Facts (**VERIFIED**)

- Lemma 3 (= v4 Lemma 55) with `e_z=69/2500`, `e_x=79/5000`, `K_1=109/50`, `g=e_z+3e_x=3/40` has its explicit divergence-free flow reproduced, but the decisive scalar estimate in v4 **Appendix D.6** is a **96-bit ball-arithmetic enclosure on 78 κ-cells and 1600 t-cells** of `D(t)≥1.07ρ0(t)>0` and `A′+max(X1,X2)+2X1≤1/4−(e_z/2)κ²` (margin ≥6.3×10^-4; `e_z/2=0.0138`). That enclosure is **not in the repo and was not re-run by report or report**.
- `SC_WINDOW_VERIFY.md` §5 (L164-201) independently ran float quadrature (`NUMERICAL`, NOT a proof): at `κ=2.17`, bound coefficient `0.0150952` vs `e_z/2=0.0138`, margin `1.295e-3`; `min d=1.0904≥1.07`; scan `κ∈[2.00,2.18]`: worst margin `1.231e-3≥6.3e-4`, worst `min d=1.091≥1.07`; quadrature stable under refinement. This corroborates internal consistency but does not replace the ball enclosure.
- Therefore the `PROVED-CONDITIONAL` label on the 0.3627 extension (on Lemma 3 / D.6 and the quoted v4 cube/derivative reductions) is **required**. The new variance bound, 600-cell exact-rational certificate, `ε_min`, `T_uniform=2,986,260` and gap are independent of D.6. Unconditional certification at 0.3627 requires re-running or replacing v4 Appendix D.6 plus the v4 cube/derivative reductions.
- `research/STAR_A1_AUDIT.md` L15, L203, L235, L244, L255 correctly excludes D.5/D.6 from Theorem A1 scope (they affect only extension to 0.3626, not `(C)` at 1/3); **VERIFIED**. `RESULTS.md` L112-113 and `STATUS.md` L45 already say “real D.6 96-bit input remains”; **VERIFIED**.

### 7.2 `research/SC_WINDOW.md` patches (**CORRECTION** wording)

- **L34-40** replace with:
```text
- **Dependency and label (explicit D.6 caveat).** Everything in the new variance bound
  (on `1/3≤β_W≤3627/10000`), the seven-spin contraction, and the rational interval
  certificate is `PROVED`. The only imported analytic input is the combined-flow estimate
  **Lemma 3** (`= v4 Lemma 55`). Its proof is quoted (`QUOTE` + `PROOF SKETCH WITH GAPS`):
  the explicit divergence-free flow is summarised, but the decisive scalar enclosure in
  v4 Appendix D.6 is a **96-bit ball-arithmetic enclosure on 78 κ-cells and 1600 t-cells**
  (`D(t)≥1.07ρ0(t)>0`, `A′+max(X1,X2)+2X1≤1/4−(e_z/2)κ²`, margin `≥6.3×10^-4` at
  `e_z=69/2500`, `K_1=109/50`). That enclosure is not in the repo and was **not re-run**
  by report or report. report's independent float quadrature corroborates it at sample
  points (`κ=2.17`: coefficient `0.0150952` vs `e_z/2=0.0138`, margin `1.295e-3`,
  `min d=1.0904≥1.07`; scan worst margin `1.231e-3`, worst `min d=1.091`) but is
  `NUMERICAL`, not a proof. Accordingly the main theorem, star Poincaré inequality and
  Corollaries 10-11 remain **`PROVED-CONDITIONAL` on Lemma 3** (and on the quoted v4
  cube/derivative reductions); `ε_min`, `T_uniform`, the gap and the new algebraic
  bounds are independent of D.6. Unconditional certification at 0.3627 requires
  re-running or replacing v4 Appendix D.6 plus the v4 cube/derivative reductions.
```
- **L183-186** replace with:
```text
one obtains (7). The last scalar inequality was checked in v4 Appendix D.6 by a 96-bit
ball-arithmetic enclosure on 78 `κ`-cells and 1600 `t`-cells with positive margin
`>6.3×10^-4` at `e_z=69/2500` (at `κ=2.17` the bound coefficient is `0.0150952` vs
`e_z/2=0.0138`; independent float quadrature is corroboration only, not a proof).
**This appendix enclosure was not re-run in the present round (nor independently by
report); Lemma 3 is therefore `QUOTE`/`PROOF SKETCH WITH GAPS` and every theorem using
it is `PROVED-CONDITIONAL` on Lemma 3.** All other steps are proved here. The exact
algebraic check for `e_x` is repeated in `verify.py`.
```
- **L591-596** update item 2 of §7.2:
```text
2. **Flow lemma dependence (D.6 caveat).** Lemma 3 is quoted from v4 Lemma 55 /
   Appendix D.6. Appendix D.6 uses a 96-bit ball-arithmetic enclosure (78 κ-cells × 1600
   t-cells) that is not in the repo and was not re-run by report or report.
   report's independent float quadrature corroborates the quoted inequalities numerically
   (margin `1.23e-3>6.3e-4`, `min d≈1.086-1.09≥1.07` at sampled κ) but is NOT a proof.
   If one refuses v4's Appendix D.6 enclosure, the theorem is conditional on Lemma 3;
   the new variance/contraction calculations, `ε_min`, `T_uniform`, and the gap are
   independent of D.6. Unconditional certification needs D.6 re-run/replaced plus the
   quoted v4 cube/derivative reductions (Theorem 22, Proposition 43, Theorem 23,
   Theorem 12), which were likewise not line-audited here.
```
- **L695-697** structured summary dependency: replace `its scalar 96-bit enclosure was not re-run.` with `its 96-bit ball enclosure on 78 κ-cells × 1600 t-cells was not re-run (report float quadrature is only NUMERICAL corroboration); the 0.3627 theorem is PROVED-CONDITIONAL on Lemma 3/D.6 and the quoted v4 cube/derivative reductions.`

### 7.3 `research/V4_STRONGCOUPLING_AUDIT.md` L565-567 (**CORRECTION**)

Append to item 3 after `... (which I verified at the arithmetic level).`:
```text
   The Appendix D.6 ball-arithmetic enclosure behind Lemma 55 (78 κ-cells × 1600 t-cells,
   96-bit; `D(t)≥1.07ρ0(t)`, `A′+max(X1,X2)+2X1≤1/4−(e_z/2)κ²`, margin `≥6.3×10⁻⁴`)
   has not been independently re-run (neither by report nor by report); report's float
   quadrature is only `NUMERICAL` corroboration. See `SC_WINDOW_VERIFY.md` §5.
```

---

## 8. C9/C10 - Additional known corrections / clarifications

### 8.1 Referee artifact minor corrections (**CORRECTION**)

- `research/REFEREE_NEW_RESULTS.md` **L25**: `D=30log2-3log(1+e^{-15})≈20.7944` → `D=30log2-15log(1+e^{-15})≈20.7944108` (typo: factor 15, not 3; §2.2 L93 has the correct `15b≈20.7944`). **VERIFIED** exact value `15[2log2−log(1+e^{-15})]=20.794410828264…`.
- `research/REFEREE_NEW_RESULTS.md` **L67**: `only seven degenerate lowest states give >8.94 (exact root 8.944811, x=1.304121e-4)` - clarify context: `8.944811` solves the one-torus (weight 8) equation `8[2log(1+7q)−log(1+7q²)]=2/137`; for the four-identical-tori criterion (weight 15) the seven-degenerate root is `9.573663` (`q=6.953619e-5`). Both are `>8.94`; patch sentence to `... only seven degenerate lowest states give >8.94 (one-torus exact boundary 8.944811, x=1.304121e-4; four-torus weight-15 exact boundary 9.573663, x=6.953619e-5).`
- `research/REFEREE_NEW_RESULTS.md` **L19/L35/L156**: report `checks.py` has since been corrected (L61-65 now log(1/q), log(3/q)); only `report/checks.py` L62-63 and `FVC_THEOREM.md` remain to patch (see §1.3-1.4). Update this status if REFEREE is versioned.

### 8.2 Mixed-tori explanation and box-pinning overstatement (**CORRECTION**)

- `research/ESTIMATE_RELATIONS_ROUND3.md` **L103-111** (mirror `[internal archive]`): current L111 says mixed tori `2T_1<4T_1 ... lie outside (3.9)`. **CORRECTION:** condition (3.9) is `t_j≥2T`; for `T=T_1`, the mixed tori `(4T_1,2T_1,2T_1)` and `(4T_1,4T_1,2T_1)` have all sides `≥2T_1`, so they **do lie inside** Theorem 11. Replace L111 with:
```text
For `T=T_1`, all four spatial tori at side `S'=2T_1` have sides `≥2T_1`, so v4
Theorem 11 applies to the mixed tori too. The loss is quantitative, not membership:
Theorem 11 gives volume factors `2,4,8` (equivalently ABW `K=8` gives factors `16,32`
at the doubled step), yielding only `D(2T_1)≤1/16+2x_1` (or `3·8/512+…≈0.047`), which
misses `2/137`. What is missing is a factor-4 sharper mixed-aspect/volume comparison,
not access to (3.9).
```
- `research/WILSON_BRIDGE_ROUND2.md` **L199** and **L255**: box-pinning "gap" overstated (**CORRECTION**). Replace L199 last two sentences with:
```text
   Smith `E` requires one fixed `ℓ₀` for all `N`. This is not a genuine obstruction:
   choose fixed admissible `ℓ₀≥32 t₀`. With `N_{v4}=L^N` and pinned box
   `T=ℓ₀ N_{v4}/2`, any tuning box satisfies `T/T₀≥ℓ₀/(2t₀)≥16`; v4 Theorem 13(a)
   (valid for every integer `T≥T₀`) gives `X(T)≤u^{T/(2T₀)}/64≤u⁸/64=6.9230e-5<1/8192`,
   and report's universal bound gives `D_N(h;ℓ₀)≤7.3849e-5<2/137` at fixed physical side
   `ℓ₀` (with `ℓ₀` admissible/integer compatible). What remains genuinely open is M2
   (trajectory match) or M3 (pinned-box `(B°)` along Smith's trajectory) itself.
```
Replace **L255** row with:
```markdown
| v4 `(B°)` along tuning (moving box) + exact trajectory + fixed admissible `ℓ₀≥32t₀` ⇒ E at fixed `ℓ₀` | **`PROVED-CONDITIONAL` (no pinning gap)** | `T/T₀≥16`, v4 Thm 13(a) gives `X≤u⁸/64=6.923e-5`; report gives `D≤7.3849e-5`; remaining genuine input M2/M3 |
```
- `research/WILSON_BRIDGE_ROUND2.md` L224/WILSON_BRIDGE_IMPLICATIONS L48 already say M3 remains; keep "pinned-box `(B°)` is the genuine datum", not "box-pinning gap".

### 8.3 `research/CENTRE_VORTEX_GAP.md` multiplicity formula (**CORRECTION**)

See §1.6: change (0.4)/(2.6)/(4.2) to `log(G_flux/q_*)` (sharper than `q_*(1+q_*)`), table row values `6.99851, 7.69166, 8.38480, 8.94442, 9.07795, 9.63757, 11.02296`, and delete “G_flux=7 is the minimal SU(2) nonzero-flux content” (L181). The cumulative bound `N_flux(Δ)≤q_*e^{ℓ_0Δ}` (using `θ_flux≤q_*`) replaces `q_*(1+q_*)e^{ℓ_0Δ}`; or keep `q_*(1+q_*)` as the weaker valid form if only `Q_n≤1+q_*` is used. Both are **VERIFIED** algebraically; the `q_*` version is sharper.

### 8.4 Existing already-correct/unchanged docs (**VERIFIED**)

- `research/E_WILSON_LOOPS_ROUND2.md`, `research/ZERO_FLUX_TRACE.md`, `research/CHESSBOARD_GAP.md`, `research/MASTER_IMPLICATION_GRAPH.md`, `research/WILSON_BRIDGE_ROUND2.md` (except box-pinning §8.2 and V4_CORE wording), `research/INSTANTON_TAIL_ROUND2.md`, `research/ALL_G_CONSTANT_CHECK.md`, `research/ALL_G_REPAIR.md`, `research/SC_WINDOW_VERIFY.md`, `research/CONSTANTS_VERIFICATION.md` (C016/C139), `research/STAR_A1_AUDIT.md` (D.5/D.6 scope), `research/E_CONVEXITY.md` L280 (`M=7` in a sufficient criterion; valid), `research/AREA_LAW_IMPLICATIONS.md` L181/L423/L441 (explicit-`M` sufficient thresholds; valid if labelled sufficient).
- `RESULTS.md` errata (corrected factor-7 `ℓ0Δ_flux≥log(m_f/q*)`, withdrawn `8.9435`; `8.944811` needs rank 7; D.6 input remains); **VERIFIED** status summary, no edit needed.
- `research/FVC_THEOREM.md` L33-34's `C_opt=2054.50004055`, `η_*=e^{1/2055}-1`, thresholds, twist formula, and all other algebra are **VERIFIED** except the flux-gap items in §1.3.

### 8.5 One-line priority for the 22:00 patch window

**CORRECTION priority:** (1) remove all universal factor-7 claims (`E_WILSON_LOOPS`, `FVC_THEOREM` + checks, downstream table in §1.6); (2) fix IT witness text + script (`INSTANTON_TAIL_LEMMA`, `instanton_tail_checks.py`); (3) replace RSB/terminal-law description (`WILSON_BRIDGE_IMPLICATIONS`, `V4_CORE_AUDIT`, `ESTIMATE_RELATIONS_ROUND4`); (4) apply `SU3_SC_WINDOWS` E1/E2/M1/M2 and `V4_STRONG`/`WILSON_PSTS` rounding/M7 patches; (5) fix `SC_WINDOW` gap display, Theorem 5 range, worst-cell fraction, D.6 caveat wording. All other entries are downstream consistency.

---

## 9. Reproducibility

From `[internal archive]`:
```bash
python3 verify_corrections.py > verify_corrections.log 2>&1
```
`verify_corrections.py` (pure stdlib: `math`, `decimal`, `fractions`) re-derives: all `q_i`, universal/3-orbit/7-degenerate flux gaps and exact orbit thresholds; IT witness `D=20.794410828`, `15log2`, `30log2`, referee `3log` typo; SC gap `2.268385283e-7`, `T_uniform`, worst cell fractions; `B(1/3,1012,575769/500000)=3.354705858624430311235356e-5`, `T1(1/3)=4965.054904898`, `log(3425/3416)`; `Sp(n)` inequalities `3/116>1/58`, `<1/29`; row counts 8 vs 9; crossover ratio `11.538-19.333`; `e_z,e_x`, `β_s=(3/8)r_KP=0.00202125`; FVC `η_*`, `C_opt`, `log(7/t0)`, `log(1/t0)`. Output in `verify_corrections.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
