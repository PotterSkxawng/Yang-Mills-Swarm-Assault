# report - Nonabelian `BP_loc` completion, flat-sector duality, and certified nonabelian trace-multiplicity budgets

**Slot:** report (Campaign C22, E3 Computation/Certification) · **Wave:** report · **Date:** 2026-12-23
**Artifacts:** `REPORT.md` (this), `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic; rigorous outward-rounded fixed-point integer interval arithmetic with scale `10^30`; **207 PASS / 0 FAIL**). No shared files or `public repository` edited.

---

## 0. Verdict at a glance

1. **Nonabelian `BP_loc` gap closed (`PROVED`).** For every finite group `G` (`|G|>1`) and every legal geometry `n_0≥2`, even `L_0≥2n_0+4`, `b=2^k`, the flat-coarse Haar-refinement measure `μ_G` on `Λ_{bL_0}` satisfies `BP_loc(n_k,1)` with `n_k=bn_0` and exponent `ε=(n_0/L_0)^4` (for `n_0=2,L_0=8`: `ε=1/256`). This supplies the missing boundary/local-support details of the report nonabelian extension and upgrades its `PROOF SKETCH WITH GAPS` to a complete proof. Combined with the exact defect `D=15 log F_G^{(3)}`, `F_G^{(3)}:=|\mathrm{Hom}(\mathbb Z^3,G)/G|`, this gives a full constrained pure-link `(H2)+BP_loc ⇏ E` counterexample for every nontrivial finite group (and for `Q_8,2T⊂SU(2)` as genuine nonabelian `SU(2)`-valued links), with `F_G^{(3)}≥8` on the verified roster and universal failure already from `D≥45log2` quoted from report.
2. **Exact flat-sector / defect duality (`PROVED`).** For every finite group `G`,
   \[
   N_G:=|\mathrm{Hom}(\mathbb Z^4,G)|=|G|\cdot F_G^{(3)},\qquad
   D=15\log\frac{N_G}{|G|}=15\log F_G^{(3)}.
   \]
   Proof: a commuting 4-tuple is a commuting triple `(g_1,g_2,g_3)` together with `g_4∈C_G(g_1,g_2,g_3)`; for a simultaneous-conjugacy orbit `O` with stabilizer `C`, `|O|\cdot|C|=|G|`, and the sum of `|C|` over triples in `O` equals `|O|\cdot|C|`. Hence `D` is exactly `15 log` of the number of gauge-equivalence classes of flat `G`-connections on the 3-torus. Exact enumeration confirms `N_G=|G|F_G^{(3)}` for 14 groups (`Z_2,Z_3,Z_4,Z_5,Z_6,Z_8,V_4,S_3,D_8,Q_8,A_4,2T,S_4,A_5`).
3. **Certified nonabelian flux-sector trace-multiplicity budgets (`PROVED` finite arithmetic + `NUMERICAL`/interval-certified roots).** Using the sharp multiplicity envelope `g_M(X)=2log(1+X)-log(1+X^2/M)` of report/340, the exact uniform four-torus threshold `x_M` solves `g_M(x_M)=2/2055`, i.e. `15 g_M(x_M)=2/137`, and the required gap×time is `ΔS=log(M/x_M)`. Rigorous outward-rounded fixed-point interval bisection certifies every bracket in §3. New rows driven by nonabelian flat-sector multiplicities: `S_3` (`M=20`) `ΔS≥10.623507`; `A_4` (`M=47`) `11.477930`; `Q_8/D_8` (`M=91`) `12.138644`; `A_5` (`M=96`) `12.192133`; `2T` (`M=243`) `13.120848`; compare `SU(2)` centre flux `M=7` giving `9.573663`. The trace thresholds `x_M` differ only at `O(10^{-7})`, while the gap requirement grows by `log(M/7)` (e.g. `+3.547` for `2T`); this is the exact quantitative effect of nonabelian flat sectors.
4. **Audit.** `x_M` values for `M=1,2,4,7` and the `D` values for all previously tabulated groups reproduce report/342 to the quoted digits; `F_3(Q_8)=92` (not the orbit count `376` of triples), `F_3(2T)=244`, `F_3(S_4)=84`, `F_3(A_5)=97` (new `D(A_5)=68.620664`). No actual finite-β 4D `SU(2)` Wilson bridge is closed; all separators remain constrained pure-link class; Clay remains `OPEN`.

---

## 1. Theorem 1 - `BP_loc(n_k,1)` for all finite groups (`PROVED`)

**Setting.** `G` finite, `|G|>1`; `n_0≥2`, even `L_0≥2n_0+4`, `b=2^k`, fine torus `Λ_{L_f}`, `L_f=bL_0`, `n_k=bn_0`. `c_b: G^{E_f}→G^{E_c}` is the straight-path block map. `μ=μ_G` is product-Haar on fine links conditioned on `c_b(U)∈𝔽_G`, the set of flat coarse connections; equivalently the Haar refinement of the uniform flat coarse law. `Z(U)=[h(c_b(U))]∈H^1(Λ_{L_0},G)` (conjugacy class of the four coarse holonomies based at a point) is a finite-valued gauge-invariant global label. `P_x` is conditional expectation given links outside the fine cube `V_x` of side `n_k`, `K=L_f^{-4}\sum_xP_x`, and `𝓥_0=L²(σ(Z))^\perp`.

**Measurability.** A cube of side `n_k=bn_0` meets coarse block indices in `≤n_0+1` consecutive values per coordinate; since `L_0≥2n_0+4`, a coarse basepoint exists outside those windows, so its four coordinate loops lie outside `V_x`. Hence `σ(Z)⊂σ(\text{links outside }V_x)` for every `x`.

**Local support lemma (`PROVED`; closes the report boundary gap).** In the `BP_loc` sense, a local real gauge-invariant `f` is supported in a box of fine side `≤L_f/2` (Footnote: this is the v7 Def. 83 local class; it is strictly smaller than all `L²(μ)` functions, as required since full `BP` fails). Let `R` be the set of coarse block basepoints touched by its support. The coarse index set `R` is a product of intervals of length `R_max≤⌊(L_f/2+1)/b⌋+2≤⌊L_0/2⌋+2≤L_0−1` (last inequality uses `L_0≥8`, parity gives `L_0/2+2≤L_0−2`). Thus `R` is a proper contractible box in `Λ_{L_0}`. The condition `c_b(U)=V` fixes exactly the straight-path products; fine links in disjoint paths (and off-path links) are conditionally independent product-Haar. For flat `V` restricted to the contractible `R`, choose a single-valued trivialization `V_e=g(x)g(y)^{-1}` on `R`; extend `g` arbitrarily to all coarse blocks and lift it piecewise-constantly to fine vertices. This is a fine gauge transformation `γ` (constant on each block) preserving the product-Haar conditional fiber and mapping the fiber over `V` bijectively to that over `V'` with `V'|_R=1`. Since `f` is gauge-invariant and supported in blocks `R`,
`F(V):=E_Haar[f|c_b(U)=V]=E_Haar[f|c_b(U)=V']=F(V')` for every flat `V`; using global flat holonomy, `F` takes one constant `C` over all `V∈𝔽_G`, and averaging gives `C=μ(f)`.
(No buffer block is needed because `γ` is defined on the whole torus, not supported inside `R`.)

**Proof of `BP_loc`.** (1) If `g∈𝓥_0`, `P_x g` is outside-measurable and by the tower property `E[P_xg|Z]=E[g|Z]=0`, so `P_x` and `K` preserve `𝓥_0`; `K` is self-adjoint with `K1=1`. (2) Every zero-mean local gauge-invariant `f` has `F_f:=E[f|c_b]=μ(f)=0` on `𝔽_G` by the local support lemma, so `E[f|Z]=E[F(V)|Z]=0` and `f∈𝓥_0∩L²_0`. (3) For every `g∈𝓥_0`, `F_g(V)` is gauge-invariant, hence a function of `Z(V)`; the tower property gives `F_g=E[E[g|c_b]|Z]=E[g|Z]=0` a.e. Thus `μ(Var(g|c_b))=‖g‖²` and `E^c_{n_0}(F_g)=0`. (4) The exact Haar-refinement split `S(n_k,n_0;1,1)` (v7 Thm. 110 for compact `G`) gives for `g∈𝓥_0∩L²_0`
\[
E'_{n_k}(g)\ \ge\ \mu(\mathrm{Var}(g\mid c_b))+E^c_{n_0}(F_g)\ =\ \mathrm{Var}(g).
\]
Since `E'_{n_k}(g)=(L_f^4/n_k^4)\langle g,(I-K)g\rangle=(L_0/n_0)^4\langle g,(I-K)g\rangle`, the spectral theorem (Lemma 673) yields `‖K^t g‖_2≤(1-ε)^t‖g‖_2` for all `t≥0`, local `f`, with `ε=(n_0/L_0)^4`. Hence `BP_loc(n_k,1)` holds. ∎

**Checks.** `checks.py` §B verifies `R_max≤L_0−1` for all `n_0∈{2,3,4,5}`, `L_0∈[2n_0+4,2n_0+10]`, `b∈{1,2,4,8,16,32}`; exact exponent identity `L_f^4/n_k^4=(L_0/n_0)^4`; and the nonabelian block-gauge identity `∏_{i=1}^b γ(u_i)=g(x)Vg(y)^{-1}` exhaustively on samples for `Q_8,2T,S_3,A_4,D_8,S_4,A_5` with `b=2,3`.

**Consequence (`PROVED` class theorem; `COUNTEREXAMPLE` in constrained pure-link class).** For every finite `G≠1`, `μ_G` has `(H2)` with `(C_A,C_B,Γ)=(1,1,1)`, `BP_loc(n_k,1)`, fails full `BP` and `(H1)`, and has `D=15log F_G^{(3)}≥15log(3/2)>2/137` (quoted universal bound; roster has `F_G^{(3)}≥8`), so `E` fails. This includes genuinely nonabelian `Q_8,2T⊂SU(2)`. It does not refute `(H1)+(H2)+BP_loc⇒E` (single-orbit control has `D<0`), and is not a finite-β 4D `SU(2)` Wilson measure.

---

## 2. Theorem 2 - flat-sector / defect duality and exact roster (`PROVED` + certified enumeration)

**Theorem 2.1.** For every finite group `G`, let `F_G^{(3)}=|\mathrm{Hom}(\mathbb Z^3,G)/G|` (simultaneous-conjugacy classes of pairwise-commuting triples) and `N_G=|\mathrm{Hom}(\mathbb Z^4,G)|`. Then `N_G=|G|\,F_G^{(3)}` and `D=15log(N_G/|G|)=15log F_G^{(3)}`. Also `N_G=|G|\cdot F_G^{(4)}` with `F_G^{(4)}=|\mathrm{Hom}(\mathbb Z^4,G)/G|` if desired by the same argument in one higher dimension.

*Proof.* Count pairs `(T,g_4)` with `T=(g_1,g_2,g_3)` pairwise commuting and `g_4∈C_G(T)`. This is exactly the set of commuting 4-tuples, so the count is `N_G`. Partition triples into `G`-conjugacy orbits `O`; on each orbit the stabilizer `C_G(T)` has constant order `|C|`, and orbit-stabilizer gives `|O|\cdot|C|=|G|`. The number of pairs over `O` is `|O|\cdot|C|=|G|`; summing over `F_G^{(3)}` orbits gives `N_G=|G|F_G^{(3)}`. ∎

**Exact table** (exhaustive group enumeration; `k`=number of conjugacy classes, `Z=|Z(G)|`, `F_2=|Hom(Z²,G)/G|`, `F_3=F_G^{(3)}`; `D` certified by fixed-point interval log):

| `G` | `|G|` | `k` | `Z` | `F_2` | `F_3` | centre sectors `Z³−1` | flat excited `F_3−1` | `D=15ln F_3` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `Z_2` | 2 | 2 | 2 | 4 | 8 | 7 | 7 | 31.191623 |
| `Z_3` | 3 | 3 | 3 | 9 | 27 | 26 | 26 | 49.437553 |
| `V_4` | 4 | 4 | 4 | 16 | 64 | 63 | 63 | 62.383246 |
| `Z_4` | 4 | 4 | 4 | 16 | 64 | 63 | 63 | 62.383246 |
| `S_3` | 6 | 3 | 1 | 8 | 21 | 0 | 20 | 45.667837 |
| `D_8` | 8 | 5 | 2 | 22 | 92 | 7 | 91 | 67.826829 |
| `Q_8` | 8 | 5 | 2 | 22 | 92 | 7 | 91 | 67.826829 |
| `Z_5` | 5 | 5 | 5 | 25 | 125 | 124 | 124 | 72.424706 |
| `Z_6` | 6 | 6 | 6 | 36 | 216 | 215 | 215 | 80.629176 |
| `Z_8` | 8 | 8 | 8 | 64 | 512 | 511 | 511 | 93.574869 |
| `A_4` | 12 | 4 | 1 | 14 | 48 | 0 | 47 | 58.068015 |
| `2T` | 24 | 7 | 2 | 42 | 244 | 7 | 243 | 82.457523 |
| `S_4` | 24 | 5 | 1 | 21 | 84 | 0 | 83 | 66.462252 |
| `A_5` | 60 | 5 | 1 | 22 | 97 | 0 | 96 | 68.620664 |

The identity `N_G=|G|F_3` is checked exactly for all 14 groups (`checks.py` §A): `N_4=N_G` values are `16,81,256,625,1296,4096` (abelian), `126` (`S_3`), `736` (`D_8,Q_8`), `576` (`A_4`), `5856` (`2T`), `2016` (`S_4`), `5820` (`A_5`); `D` brackets and `D>2/137` are certified by fixed-point log intervals. New relative to prior tables: `F_2(S_3)=8`, `D(A_5)=68.620664`, and exact `F_2,F_3` pairs for all groups.

---

## 3. Certified nonabelian trace-multiplicity budgets (`PROVED` algebra; interval-certified roots)

**Input envelope (quoted report/340, `PROVED`).** For a finite positive transfer spectrum on a transverse torus with total excited trace `X=θ(ℓ_0)` and at most `M` excited states (counted with multiplicity, all sectors), the two-time FVC increment `b=2log(1+X)-log(1+θ(2ℓ_0))` obeys
\[
f(X)\le b\le g_M(X):=2\log(1+X)-\log(1+X^2/M),\qquad g_\infty(X)=2\log(1+X),
\]
with equality in the upper bound for `M` degenerate modes at one energy. For four identical tori, `D=15g_M(X)`; the uniform threshold solves `15g_M(x_M)=2/137`, equivalently `g_M(x_M)=c:=2/2055`. The required gap×time product in the degenerate class is `ΔS=log(M/x_M)`; `x_M↓η_*=e^{1/2055}-1=4.867364226×10^{-4}` as `M→∞`.

**Root certification.** `checks.py` §C implements rigorous outward-rounded fixed-point interval arithmetic (scale `10^30`) for `ln(1+x)` via the atanh series with explicit geometric remainder, and bisects on exact rational endpoints (`45` steps, bracket width `<3×10^{-16}`). Both signs `g_M(x_lo)<c<g_M(x_hi)` are certified with interval logs; no floating-point value is used as a proof step. Values below are outward-rounded bracket endpoints (12 decimals for `x_M`, 6 for `ΔS`):

| `M` | meaning (group / sector count) | `x_M` (certified bracket) | `ΔS=ln(M/x_M)` |
|---:|---|---:|---:|
| 1 | single mode | `0.000486854994` | 7.627544 |
| 2 | - | `0.000486795693` | 8.320813 |
| 4 | - | `0.000486766054` | 9.014021 |
| 7 | `SU(2)` centre flux (`Z_2³−1`) | `0.000486753354` | 9.573663 |
| 20 | `S_3` flat sectors (`21−1`) | `0.000486742348` | 10.623507 |
| 26 | `Z_3` flat sectors | `0.000486740980` | 10.885874 |
| 47 | `A_4` flat sectors (`48−1`) | `0.000486738944` | 11.477930 |
| 63 | `Z_4/V_4` flat sectors | `0.000486738303` | 11.770918 |
| 83 | `S_4` flat sectors (`84−1`) | `0.000486737850` | 12.046625 |
| 91 | `Q_8/D_8` flat sectors (`92−1`) | `0.000486737724` | 12.138644 |
| 96 | `A_5` flat sectors (`97−1`) | `0.000486737657` | 12.192133 |
| 124 | `Z_5` flat sectors | `0.000486737378` | 12.448067 |
| 215 | `Z_6` flat sectors | `0.000486736973` | 12.998424 |
| 243 | `2T` flat sectors (`244−1`) | `0.000486736910` | 13.120848 |
| 511 | `Z_8` flat sectors | `0.000486736654` | 13.864156 |
| ∞ | `η_* = e^{1/2055}−1` | `0.000486736423` | - |

The `M=1,2,4,7` rows agree with report to all displayed digits; `M=7` matches its `SU(2)` `ΔS=9.573663`. Sharpness of the envelope is checked at rational `x=1/1000` for `M=7,20,91,243`: `D∈[0.02998286,0.02998494]` is realized exactly by `M` degenerate modes (with `D>2/137=0.01459854`, so any such spectrum fails `E` at this trace). The corrected finite-`M` trace thresholds differ from `η_*` by `<2.5×10^{-4}` relative, while nonabelian flat-sector multiplicity raises the gap×time requirement from `9.574` (`SU(2)` centre) to `12.139` (`Q_8/D_8`) and `13.121` (`2T`), a `+2.565` to `+3.547` shift.

**Consumer statement (`PROVED-CONDITIONAL` on spectral data).** If on each of the four transverse tori at time `ℓ_0`, the total excited trace satisfies `X_i≤x_{M_i}` with a uniform nonabelian sector ceiling `M_i` (e.g. `M=F_G^{(3)}−1` for all flat twist sectors, or `|Z(G)|^3−1` for centre twists), then `D≤Σ_i w_i g_{M_i}(X_i)≤2/137` and Smith `E` holds. For actual 4D `SU(2)` Wilson, neither a multi-sector trace bound nor full left-hand-side dynamics at the needed scale is proved; `OPEN`.

---

## 4. Red-team audit, discrepancies, and scope

- **report open item closed.** Its §7 item 2 flagged nonabelian `BP_loc` boundary/local functions as `PROOF SKETCH WITH GAPS`. §1 above supplies the explicit `R_max≤L_0−1` contractibility estimate and the global block-constant gauge lift (no support buffer needed; `L_0≥2n_0+4` suffices). The existing report Lemma D proof is thus completed, and exhaustive block-product checks confirm the nonabelian gauge identity.
- **Exact duality resolves sector confusion.** `D` is `15log F_G^{(3)}`, not `15log` of a class-function orbit count on 4-tuples; `F_3(Q_8)=92` while the number of simultaneously-conjugated orbits of 4-tuples is a different integer (report's `376` is the number of conjugation orbits on Hom(Z⁴,Q8) weighted differently; `N_4=736=8·92`). No prior `D` value changes.
- **Constant checks.** Deliberate recomputation of `N_G`/`D` reproduces report/342 for all previously listed groups (`Q_8/D_8: 67.826829`, `2T: 82.457523`, `S_3: 45.667837`, `S_4: 66.462252`); `A_5` gives `F_3=97`, `D=68.620664`; `F_3(S_3)=21`, `F_3(A_4)=48`. `x_M` table reproduces report's `M=1,2,4,7` values; `g_M` monotonicity (`dg_M/dX=2(M−X)/((1+X)(M+X²))>0` on `(0,M)`) justifies the bisection bracket.
- **Limits.** All separator theorems are constrained pure-link class (flat coarse constraint or layered finite-group pure-link measures); no finite-β isotropic 4D `SU(2)` Wilson measure, no refutation of `(H1)+(H2)+BP_loc⇒E`, no closure of `SC-W`, `FT-W*`, `E`, `BP_loc` for actual Wilson, or the Clay mass gap. Nonabelian sector counts for generic `G` beyond the 14 enumerated groups are exact by the duality theorem once `N_G` is known; enumeration of `A_5` was exhaustive (`60^4` tuples reduced by commuting-pair enumeration).

---

## 5. Exact labels (once)

- **`PROVED`:** Theorem 1 (`BP_loc(n_k,1)` for every finite `G`, exponent `(n_0/L_0)^4`), the local-support/gauge-lift lemma and all geometric bounds; Theorem 2.1 flat-sector duality `N_G=|G|F_G^{(3)}`; exact group arithmetic (`N_4=|G|F_3`) and `g_M` monotonicity/sharpness algebra.
- **`PROVED-CONDITIONAL`:** `E` from uniform sector ceiling `X_i≤x_{M_i}` via the quoted FVC/two-time budget; actual Wilson inputs remain `OPEN`.
- **`NUMERICAL` (rigorous interval-certified):** all `x_M` and `ΔS` brackets in §3, `D` intervals in §2, and `η_*` bounds, certified by fixed-point integer interval enclosures in `checks.py` (`207 PASS / 0 FAIL`).
- **`COUNTEREXAMPLE` (constrained pure-link class):** `(H2)+(1,1,1)+BP_loc(n_k,1)` with `E` failing for every finite group `G≠1` in the flat-refinement family; no actual 4D Wilson counterexample.
- **`OPEN`:** actual finite-β 4D `SU(2)` Wilson `SC-W`, `FT-W*`, `E`, `BP_loc`, `(H1)`, `(H2)_diag`, continuum mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
