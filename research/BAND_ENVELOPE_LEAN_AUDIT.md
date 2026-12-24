# X3 Red-Team: Sharp band envelope repairs the UV-stability `g_*²` relaxation, and exact Lean print-lock audit

**Role:** Campaign C18, Adversarial/Red-Team 3 · **Date:** 2026-12-23

---

## 0. Bottom line

1. **New sharp theorem in the UV-transfer band system (`PROVED` algebra; `PROVED-CONDITIONAL` in Smith via the Remark 4.7 reading).** Along any band-admissible history ending at `u_N ≥ h_1 := γ⁻²+2E`, every `k ≤ N` satisfies the sharp universal envelope
   `u_k ≥ U := γ⁻² + min(A_L/2, 2E)`, equivalently `g_k² ≤ G := 1/U = γ²/(1 + γ² min(A_L/2, 2E))`.
   Equality is attained in the band system (at `k=N` if `2E ≤ A_L/2`; at `k=N−1`, `N≥2`, if `A_L/2 ≤ 2E`). Hence a prior report §2.2's universal claim `g_n² ≤ g_*² := 1/h_1` for all `n` is false whenever `A_L < 4E` and `n < N`.
2. **Exact small rational counterexample (`COUNTEREXAMPLE`, band system).** `A_L=1, E=1, γ²=1/4` (`γ=1/2`), `h_1=6`, `β_B=1/7`: `u=(8, 9/2, 6)` is band-admissible (`min u = U = 9/2`), yet `g_1²=2/9 > 1/6 = g_*²`; the comparison at `(m,n)=(0,1)` fails (`u_0/u_1 = 16/9 > 64/49 = (1+β_B)²`). This is a 3-term simplification of a prior report's large rational witness; it isolates the same mechanism (`A_L < 4E`, intermediate dip).
3. **Sharp comparison criterion (`PROVED`, band system).**
   - For **all** admitted histories: both Smith comparison inequalities `(s03:eq:compare)` hold iff `D'γ² ≤ R_1 := (1+β_B)²−1`. Thus Smith's second condition `(4.28b)` `2Eγ² ≤ R_2 := 1−(1+β_B)⁻²` is **redundant** (implied for the conclusion by `(4.28a)` + admissibility + band lower); a witness where `(4.28a)` holds and `(4.28b)` fails is `A_L=1, E=2, β_B=3/10, γ²=3/25` (`D'γ²=33/50 ≤ 69/100`, but `2Eγ²=12/25 > 69/169`).
   - For histories with `u_N ≥ h_1` (in particular the trajectory `β_N(h)`, `h≥h_1`): both comparisons hold for every such history iff `D'G ≤ R_1` (`D' = 3A_L/2+2E`). This is **strictly weaker** than Smith's `(4.28a)` because `G < γ²`; explicit witness `H_slack` below satisfies the repaired criterion while Smith's first condition fails, and all comparison inequalities hold. Sharpness is proved by explicit band histories when `D'G>R_1`.
4. **Repaired feasibility conditions.** With `G` replacing `γ²`, the power-sum allowance `(g_n²+C_{κ_*})g_n⁴ ≤ θ_B` is implied by `(G+C_{κ_*})G² ≤ θ_B` (strictly weaker than Smith's `(γ²+C_{κ_*})γ⁴ ≤ θ_B`), and the window bounds `(s03:eq:031)` are unchanged (their `n_0=⌈8E/A_L⌉` sharpness is independently reproduced). Conditional on the Remark 4.7 source reading, Smith Prop. 4.30 / Thm 4.8(v) hold under the strictly enlarged criterion; no new analytic input is created.
5. **Lean print-lock count adjudicated exactly (`PROVED` text count over 1077 files):** there are **14** occurrences of `0 ≤ βB` in **12** files (4 existential statements: `BalabanB4.lean:80`, `Main10_1.lean:93`, `UVStability.lean:262`, `Extensive1.lean:339`; 10 downstream lemma hypotheses: `Admission2.lean:369`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179`). There are 3 strict `0 < βB` (`Main10_1.lean:184,238`, `MGw_8.lean:123`) and no `βB ≤ 1/7` in the Existence tree. This confirms a prior report (14) and corrects prior reports (13 occurrences / 11 files). A prior report's `lean_betaB_lock.diff` patches only 4 files / **6** occurrences, leaving **8** occurrences in 8 files unfixed (`Admission2`, `Extensive1`, `GEOx_5`, `GEOx_6`, `GEOx_8`, `GEOy_3`, `RUNx_1`, `TLw_2`).
6. **Quantifier audit of a prior report's witnesses.** W_1 is a valid strict witness under the corrected `G`-criterion. W_2 uses `g_*²` for the **first** comparison; under the correct universal envelope its claimed global sharp-first bound fails (`D'G = 11/51 = 0.21569 > 21/100`, whereas `D'g_*² = 11/58 ≤ 21/100`), and it survives only as an **`N=1`** witness where `g_N² = g_*²` legitimately applies. A prior report's table reproduces W_1/W_2 without this distinction.
7. **Actual 4D SU(2) Wilson status unchanged.** These are exact band-system/UV-transfer algebra, rational witnesses, and text-locator counts. The actual Wilson mass gap, `E`, `(I1)`, `(I2)`, page-image verification of Balaban displays, and whether Smith's actual shooting trajectory dips below `h_1^{-1}` remain `OPEN`; no breakthrough or Clay claim is made.

---

## 1. Sharp band-envelope theorem (band-system algebra)

Work in the exact setting of Smith `sec03.tex` Lemma 4.29 (`s03:lem:band`, lines 2495-2517) and Prop. 4.30 (`s03:prop:uv`, lines 2679-2730): `u_k = g_k^{-2}`, `A_L>0`, `E>0`, `β_B>0`, `D'=(3/2)A_L+2E`, `h_1=γ^{-2}+2E`, `R_1=β_B(2+β_B)=(1+β_B)²−1`, `R_2=R_1/(1+β_B)²=1−(1+β_B)⁻²`. A finite sequence `u_0,…,u_N` is *band-admissible* if `u_k≥γ^{-2}` for all `k` and, for all `0≤m<n≤N` with `t=n−m`,
`(A_L/2)t−2E ≤ u_m−u_n ≤ (3A_L/2)t+2E`. (The upper bound `≤ D't` for all `t≥1` follows since `(3A_L/2)t+2E ≤ D't`.)

**Theorem 1 (envelope; `PROVED`).** If `u_N ≥ h_1`, then for every `0≤k≤N`,
`u_k ≥ U := γ^{-2} + min(A_L/2, 2E)`, hence `g_k² ≤ G := 1/U`.
*Proof.* For `k=N`: `u_N ≥ γ^{-2}+2E ≥ U`. For `k<N`: put `t=N−k≥1`; the lower band gives `u_k ≥ u_N + (A_L/2)t − 2E ≥ (γ^{-2}+2E)+A_L/2−2E = γ^{-2}+A_L/2 ≥ U`. ∎

**Sharpness of the envelope (`PROVED`).** If `2E≤A_L/2`, take `N=1`, `u_1=h_1=U`, `u_0=U+D'`; all band inequalities and admissibility hold, and `u_1=U`. If `A_L/2<2E`, take `N=2`, `u_2=h_1`, `u_1=U=γ^{-2}+A_L/2`, `u_0=U+D'`. Then `u_1−u_2=A_L/2−2E` (lower equality), `u_0−u_1=D'` (upper equality), `u_0−u_2=(u_0−u_1)+(u_1−u_2)=D'+A_L/2−2E=2A_L`, and `A_L−2E ≤ 2A_L ≤ 3A_L+2E`; all `u_k≥γ^{-2}`; so `u_1=U`. Thus no larger universal lower bound on `u_k` is valid for all histories ending `u_N≥h_1`.

**Theorem 2 (sharp comparison criterion; `PROVED`).**
(i) For all band-admissible histories (without `u_N≥h_1`), both inequalities
`g_n ≤ (1+β_B)√(n−m) g_m` and `g_m ≤ (1+β_B) g_n` (`0≤m<n≤N`)
hold iff `D'γ² ≤ R_1`.
(ii) For all band-admissible histories with `u_N ≥ h_1`, both inequalities hold iff `D'G ≤ R_1`.

*Proof of (ii), sufficiency.* Assume `D'G≤R_1`. First inequality: `u_m−u_n≤D't` and `g_n²≤G`, so
`u_m/u_n = 1+(u_m−u_n)/u_n ≤ 1+D't g_n² ≤ 1+D'G t ≤ 1+R_1 t ≤ (1+R_1)t = (1+β_B)² t`
(the penultimate step uses `1≤t`).

Second inequality: put `E_eff := (2E−A_L/2)^+`. If `A_L≥4E`, then `E_eff=0` and the lower band gives `u_m−u_n ≥ A_L/2−2E ≥0` for all `t≥1`, so `u_m≥u_n` and `g_m≤g_n≤(1+β_B)g_n`. If `A_L<4E`, then `U=γ^{-2}+A_L/2`, `h_1=U+E_eff`; from `D'G≤R_1` and `E_eff≤D'` we get `E_eff/U≤R_1`, hence `E_eff/(U+E_eff)≤R_1/(1+R_1)=R_2`. Fix `m<n` and let `δ:=u_n−u_m`. If `δ≤0`, `g_m≤g_n` and we are done. Assume `δ>0`. The lower band on `(m,n)` gives `δ≤2E−(A_L/2)t≤E_eff`.
- If `n=N`, then `u_n≥h_1=U+E_eff`, so `u_m=u_n−δ≥u_n−E_eff>0` and `u_n/u_m = 1/(1−δ/u_n) ≤ 1/(1−E_eff/(U+E_eff)) ≤ 1/(1−R_2) = (1+β_B)²`.
- If `n<N`, put `s=N−n≥1`; then `t+s≥2`. The lower band from `m` to `N` gives `u_m ≥ u_N+(A_L/2)(t+s)−2E ≥ (γ^{-2}+2E)+A_L−2E = γ^{-2}+A_L`. Hence `u_n=u_m+δ ≥ γ^{-2}+A_L+δ`, and
`δ/u_n ≤ δ/(γ^{-2}+A_L+δ) ≤ E_eff/(γ^{-2}+A_L+E_eff) ≤ E_eff/(U+E_eff) ≤ R_2`
(using `γ^{-2}+A_L = U+A_L/2 ≥ U`). Thus `u_n/u_m≤1/(1−R_2)=(1+β_B)²`.

*Necessity.* If `D'G>R_1`, the sharpness histories of Theorem 1 satisfy `u_0=U+D'`, `u_1=U`, with `n=1` an index where `u_n=U`; then `u_0/u_1 = 1+D'G > 1+R_1 = (1+β_B)²`, so the first comparison fails at `t=1`. Part (i) is the same proof with `G` replaced by `γ²` (always valid as `u_k≥γ^{-2}`), and necessity takes `N=1`, `u_1=γ^{-2}`, `u_0=γ^{-2}+D'`. In part (i), the second comparison is already controlled by the sharper band estimate: if `δ>0`, admissibility gives `u_n≥γ^{-2}+δ`, so `δ/u_n≤2E/(γ^{-2}+2E)`; `D'γ²≤R_1` implies `2Eγ²≤D'γ²≤R_1`, and `x/(1+x)≤R_1/(1+R_1)=R_2` for `x=2Eγ²`. ∎

**Remarks (`PROVED`).**
- Smith `(4.28b)` (`2Eγ²≤R_2`) is redundant for the conclusion once `(4.28a)` holds, and is not a boundary: exact witness `A_L=1, E=2, β_B=3/10, γ²=3/25` has `D'γ²=33/50≤R_1=69/100` while `2Eγ²=12/25=0.48>69/169=0.40828…=R_2`; Theorem 2(i) still gives both comparisons. (This corrects the framing in prior reports that both `(4.28)` inequalities are jointly load-bearing; they matter for the *sufficient* proof as written, but `(4.28b)` is implied by a sharper use of the same band lower bound.)
- For the trajectory class `u_N=h≥h_1`, Theorem 2(ii) strictly relaxes Smith's criterion: `D'G≤R_1` permits points with `D'γ²>R_1`. Exact witness **`H_slack`**: `A_L=1, E=1/2, β_B=1/7, γ²=1/8` (`γ=1/(2√2)`), `h_1=9`, `U=17/2`, `G=2/17`, `D'=5/2`. Smith first fails: `D'γ²=5/16=0.3125 > 15/49=0.30612…`; repaired first holds: `D'G=5/17=0.29412… ≤ 15/49`. History `u=(11, 17/2, 9)` is band-admissible, `u_2=h_1`, and all comparisons hold exactly (`u_0/u_1=22/17 ≤ 64/49`, `u_1/u_2=17/18 ≤ 64/49`, `u_0/u_2=11/9 ≤ 2·64/49`; second ratios `≤64/49`).
- Power-sum allowance: if `g_k²≤G`, then `Σ_{j≤n}g_j^{κ_*} ≤ g_n^{κ_*}+C_{κ_*}g_n^{κ_*−2} = g_n^{κ_*−6}(g_n^6+C_{κ_*}g_n^4) ≤ (G+C_{κ_*})G² g_n^{κ_*−6}` for `κ_*>6`; hence `(G+C_{κ_*})G²≤θ_B` replaces `(γ²+C_{κ_*})γ⁴≤θ_B` (strictly weaker). The `(s03:eq:031)` window bounds depend only on the band lower bound and `h≥h_1`; the `n_0=⌈8E/A_L⌉` sharpness sequence of a prior report is independently reproduced by `checks.py` (`u_{10−m}` fails for `m=1..7`, equality at `m=8`, deficit `1/4` at `m=7`).
- The band counterexample `H_shift` (`A_L=1,E=1,γ²=1/4,β_B=1/7,u=(8,9/2,6)`) satisfies all band inequalities, `u_2=h_1=6`, `u_k≥γ^{-2}=4`, and `g_1²=2/9>1/6=g_*²`, while the `(0,1)` comparison fails (`16/9>64/49`). It refutes any universal implication `bands + global g_*² bound`; it does **not** refute Smith's `(4.28)` under the corrected criterion (here `D'G=7/9>15/49`, so Theorem 1 predicts the failure).
- Endpoint second-comparison threshold is also sharp (`H_second`): `A_L=1, E=2, β_B=1/20, γ²=1/9` gives `h_1=13`, `E_eff=7/2`, `U=19/2`, `R_2=41/441`; the band-admissible history `u=(19/2, 13)` has `u_0=h_1−E_eff≥γ^{-2}=9` and `E_eff/h_1=7/26>41/441=R_2`, and fails `g_0≤(1+β_B)g_1` since `u_1/u_0=26/19>441/400=(1+β_B)²`. Thus the endpoint criterion `E_eff/h_1≤R_2` (equivalently `E_eff G≤R_1`) cannot be relaxed; it is implied by `D'G≤R_1` because `E_eff≤D'`.

---

## 2. Lean print-lock audit and the prior campaign count reconciliation

Exact enumeration over all 1077 `.lean` files under `the working archive` (`checks.py` §A; full register printed in `checks.log`):

| Class | Count | Files / lines |
|---|---:|---|
| `0 ≤ βB` existential statements | 4 | `BalabanB4.lean:80`; `Main10_1.lean:93`; `UVStability.lean:262`; `Extensive1.lean:339` |
| `0 ≤ βB` downstream lemma hypotheses | 10 | `Admission2.lean:369`; `GEOx_5.lean:136`; `GEOx_6.lean:117`; `GEOx_8.lean:47`; `GEOy_3.lean:61`; `RUNx_1.lean:361`; `TLw_2.lean:186`; `TrajectoryVI.lean:517`; `UVStability.lean:71,179` |
| **Total `0 ≤ βB`** | **14 in 12 files** | (UVStability has 3; other 11 files have 1 each) |
| `0 < βB` strict occurrences | 3 in 2 files | `Main10_1.lean:184,238`; `MGw_8.lean:123` |
| `βB ≤ 1/7` statements in tree | 0 | (none) |

**Adjudication.** A prior report's count (14 occurrences: 4 statement/body copies + 10 lemma parameters) is exact. A prior report and a prior report reports `13 occurrences in 11 files` (`3 existential + 10 downstream`), missing `Main10_1.lean:93` (`B4C.body`) from the existential set; a prior report's patch (`patches/lean_betaB_lock.diff`) changes only `BalabanB4.lean`, `Main10_1.lean`, `UVStability.lean` (3 lines), `TrajectoryVI.lean` = 4 files / 6 occurrences, leaving **8 occurrences in 8 files** unpatched: `Admission2.lean`, `Extensive1.lean`, `GEOx_5.lean`, `GEOx_6.lean`, `GEOx_8.lean`, `GEOy_3.lean`, `RUNx_1.lean`, `TLw_2.lean`. A prior report `print_locks.md` and a prior report's 13-count text should not be used as a complete patch source; the 14-occurrence register above is the certified target.

**Quantifier check on a prior report witnesses (`checks.py` §C).**
- **W_1** (`A_L=1,E=2,β_B=3/10,γ²=1/9`): `2Eγ²=4/9>69/169=R_2` (Smith second fails), but `D'G=11/19≤69/100=R_1` and `E_eff/h_1=7/26≤69/169=R_2` (both repaired conditions hold; `G=2/19`). Valid strict witness.
- **W_2** (`A_L=1,E=2,β_B=1/10,γ²=1/25`): Smith first fails (`D'γ²=11/50=0.22>21/100`). The valid universal envelope gives `G=1/(25+1/2)=2/51`, so `D'G=11/51=0.21569>21/100`: the claimed *global* sharp first condition fails. The end-point bound `D'/h_1=11/58=0.18966≤21/100` is valid only for `N=1` (where `n=N` and `g_n²=g_*²`); it does not justify `g_n²≤g_*²` for intermediate `n<N`. A prior report's reproduction of W_2 should carry this `N=1` quantifier caveat.

---

## 3. Consumer bridge and red-team verdict

- **Smith Prop. 4.30 / Thm 4.8(v):** replacing `(4.28a,b)` and the third condition by the weaker `D'G≤R_1` and `(G+C_{κ_*})G²≤θ_B` (with `u_N=h≥h_1`) is a strict feasibility enlargement, proved within the band system. It does not remove the Remark 4.7 source-reading gap, the `E_±` OCR caveat, or the page-image lock; it sharpens the formal condition that the reading must deliver. The Lean structural lock is exactly the 14-occurrence `0 ≤ βB` set (plus the absent `βB≤1/7` and TeX `(B4)` literal `(0.31)` statement, already logged by prior reports).
- **No actual-Wilson theorem is claimed:** the band system is the abstract inequality package of Smith's Prop. 4.30; every statement here is exact algebra/band-admissible finite rational history. Whether the actual shooting trajectory dips below `h_1^{-1}` at intermediate steps is not decided (and is unnecessary once the corrected criterion is used).
- **Reproducibility:** `cd the working archive && python3 checks.py > checks.stdout 2>&1`; `checks.log` ends `TOTAL PASS=117 FAIL=0`.

**Labels (final, once):** `PROVED` - Theorem 1, Theorem 2, envelope sharpness, redundancy of `(4.28b)`, repaired feasibility and witness checks, Lean occurrence counts/locator checks, exact rational algebra (pure stdlib, 117/117 PASS). `COUNTEREXAMPLE` - band-system `H_shift` to universal `g_*²` and `H_second` to the second-comparison threshold; W_2 global-envelope failure. `PROVED-CONDITIONAL` - application to Smith Prop. 4.30 / Thm 4.8(v) conditional on the Remark 4.7 reading and OCR-level Balaban prose. `OPEN` - actual 4D SU(2) Wilson mass gap, `E`, `(I1)`, `(I2)`, human page-image check of Balaban displays, and actual trajectory dip below `h_1^{-1}`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
