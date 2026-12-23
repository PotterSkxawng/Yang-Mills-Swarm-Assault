# Exact β¹⁸ coarse-activity coefficient, first signed area-18 worldsheet amplitudes, and cost-18 Borel/legal-torus consumer audit

**Campaign C09 bridge report (consumer-ready finite-series, Borel and legal-torus statements).**
All positive results below are exact finite-support strong-coupling character-series algebra, exact rational spin-network integrals, or exact finite-lattice arithmetic. None is an actual 4D SU(2) Wilson existence, mass-gap, `(H2)`, `(BL)` or continuum theorem.

## 0. Verdict at a glance

1. **Cost-18 mixed-spin sector is empty (exact classification theorem).** On every connected 4D fine-plaquette support with boundary the straight `2×2` coarse loop, every admissible spin assignment with total activity cost `≤18` and cost `>area` occurs already at cost 16: precisely area 10 `(10,16)` and area 14 `(14,16)`. Areas are even, and the patch/constraint census of all 20,413 supports of area `≤16` shows no admissible assignment at cost 18 (area 16 would need extra cost 2 but all its free patches have size `6,10,12`; area 14's only small free patch gives `n=3` cost 16 or violates the triangle inequality for `n=5`; area 10's 6-face patch gives 6,12,…). Hence every β¹⁸ term comes from area-18 all-fundamental supports plus the lower-area series tails.
2. **Certified area-18 all-half inventory (101,616 supports) and first signed amplitudes.** Correct boundary filtering of the area-18 closure data gives support counts `4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616` (total 122,029). The area-18 amplitude distribution is exactly
   \[
   73696\!\times\!\frac1{32768}+26880\!\times\!\frac1{131072}+880\!\times\!\frac1{16384}
   +32\!\times\!\frac1{524288}+128\!\times\!\Bigl(-\frac1{262144}\Bigr),
   \]
   with sum \(A_{18}=41081/16384\). **This is the first area with negative all-fundamental amplitudes** (128 supports, total `−1/2048`, cross-checked by a second independent exact quaternion-\(S^3\) evaluator).
3. **Complete β¹⁸ coarse-activity coefficient.**
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}
   \]
   \[
   \boxed{\ -\frac{5694677477}{547930452787200}\,\beta^{18}+O(\beta^{20})\ }
   \]
   (`−1.0393066214941×10⁻⁵`). Decomposition: lower-area/cost-16 expansion `−2733896513/136982613196800` plus `A18/2^18 = 41081/4294967296`.
4. **t=2 Borel leading-log coefficient through cost 18.** Every admissible spin assignment has at least one odd face spin (`N_odd≥1`) by boundary-link fusion parity. For a monomial `c∏ρ_{n_f/2}` the leading `t=2` log coefficient is `−(2/π)c N_odd ∏(n_f+1)`. Area 18 contributes `E_lim/π = 9·2^20 A18 = 23,662,656` (positive net), so the cumulative cost-18 value is
   \[
   \boxed{\ C_{\log}(t=2)=-\frac{32,035,216}{\pi}\ }\qquad
   (E_{\lim}=32,035,216/\pi\approx1.01965\times10^7),
   \]
   versus `8,372,560/π` through cost 16. The 128 signed area-18 terms reduce the net by only `4608` in the numerator; there is **no leading-log cancellation**, and `t=2<c_*=3π²/11=2.6917102912` remains strictly below the one-loop threshold.
5. **Legal-torus `t=2` decision status (unchanged open core, sharp PROVED obstructions).** On legal `L^4`, `L≥8`: `{0,π}` real critical values start at action 12; constant abelian fluxes have action `>19.7`; 2D U(1) critical values cannot lift to 4D action 2; an explicit action-2 critical point exists only on `(2,2,1,1)` and lifts to action 128 on legal transverse sizes. Membership of a non-`{0,π}` real or complex critical value at `A=2`, atypical values at infinity at 2, and H2-specific convolution/zero coincidences at 2 remain unproved. The finite-support graph series does not decide this: its all-spin sum is nonuniform at weak coupling and has signed terms starting at area 18.

## 1. Exact cost-18 mixed-spin emptiness

For a connected support `S` with boundary `B0` (the 8-link `2×2` loop), expand every face in a spin `n_f=2j_f∈Z_{\ge1}` with activity `ρ_{n_f/2}`. Total activity cost is `Σ_f n_f = area(S)+Σ_f(n_f−1)`; every face of a degree-2 link is forced equal to its neighbour; boundary links carry one external `n=1` strand. At every link the sum of incident `n_i` (including boundary strands) must be even and satisfy the polygon inequality.

**Theorem 1 (empty mixed cost-18 sector; exact computer-assisted).** *Among all 20,413 connected supports of area `≤16` with boundary `B0`, the only admissible spin assignments with total cost `≤18` and at least one `n_f>1` are:*
- *80 supports of area 10 with free 6-face patch spin `n=2`: cost 16, monomial `ρ_{1/2}^4 ρ_1^6`, sum of amplitudes `10/81`;*
- *24 supports of area 14 with free 1-face patch spin `n=3`: cost 16, monomial `ρ_{1/2}^{13} ρ_{3/2}`, sum `3/256`.*

*Consequently no mixed-spin term exists at total activity cost 18.*

Proof. Areas are even: the symmetric difference of any support with the area-4 block is a closed local 2-cycle, hence bounds a mod-2 3-chain in the contractible `L=8` local lattice, and every elementary 3-cube has 6 faces, so the parity is even. Thus area 17 does not occur. For cost 18:
- area 16 needs extra cost 2; the exhaustive patch census of all 16,568 area-16 supports (44 structures, 88 degree-6 supports included) shows free patch sizes are only `6,10,12`, so extra cost is a multiple of at least 6;
- area 14 needs extra cost 4; free-patch sizes in the census are `10,6,(5,5),1`. Size 10 or 6 cannot give extra 4; on `(1,5,5)` changing a size-5 patch costs at least 5, while the size-1 patch has allowed odd `n≤3` by the boundary link constraint `(1,n,1,1)`, giving only `n=3` (extra 2);
- area 12 has no free patch (all 308 supports one fixed patch); area 10's only free patch has size 6, so extra costs are 6 or 12; area 4/8 have no free patch.
This proves the list and emptiness. ∎

## 2. Certified area-18 support/amplitude computation and data audit

The area-18 support list is the closure of irreducible first-closure cores under elementary 3-cube symmetric differences, filtered by exact mod-2 boundary `B0` and link-connectivity. Two raw-data defects were found and corrected:

- Raw closure output has 126,859 supports with area counts `4:1,8:16,10:96,12:316,14:3481,16:17103,18:105846`. Exact boundary checking shows exactly one bad-boundary area-14 core; its cube-closure orbit produces **4,830 spurious supports** with wrong boundary: `8` at area 12, `57` at area 14, `535` at area 16, and `4,230` at area 18. These counts must not be used.
- Removing that orbit leaves 122,029 supports with the exact certified counts `1,16,96,308,3424,16568,101616`; rebuilding closure from the filtered cores reproduces exactly 122,029 with zero bad boundary and zero disconnected supports. The area-18 count is therefore **101,616**, not 105,846.

Exact oriented-epsilon spin-network evaluation of all 101,616 filtered supports gives the distribution in §0.2 and sum `A18=41081/16384`. Selected negative (`−1/262144`) and tiny positive (`1/524288`) supports were independently re-evaluated with an unrelated exact quaternion-\(S^3\)-moment evaluator: all matched exactly. The negative amplitudes are genuine signed spin-network evaluations, not orientation artifacts. (The area-18 support set's completeness relies on the first-closure core DFS; boundary/connectivity/closure and all area≤16 counts match the independent certified enumeration.)

## 3. Exact series and Borel algebra

Writing `ρ_n=(n+1)I_{n+1}/I_1` (`n=1,2,3`), the exact series through β²⁰ from area≤16 plus the cost-16 mixed terms was recomputed with exact rational arithmetic:
\[
\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}+\frac{509\beta^{10}}{1105920}
-\frac{165277\beta^{12}}{849346560}+\frac{1515833\beta^{14}}{11890851840}
-\frac{3427667\beta^{16}}{11415217766400}
-\frac{2733896513}{136982613196800}\beta^{18}+\frac{214536061307}{21917218111488000}\beta^{20}+\cdots
\]
(the β¹⁸ and β²⁰ entries here are the lower-area/cost-16 partial series only; the full β¹⁸ adds `A18/2^18`). Combining with `A18` yields
\[
[\beta^{18}]E_{c1}=-\frac{2733896513}{136982613196800}+\frac{41081}{4294967296}
=-\frac{5694677477}{547930452787200}.
\]

**Borel lemma (PROVED).** Let `c∏ρ_{n_f/2}` be an admissible finite-support monomial with coefficient `c`. Using the zero-balanced hypergeometric Borel transform of `I_{n+1}/I_1`, its `t=2` leading log coefficient is
\[
C_{\log}= -\frac{2}{\pi}\,c\,N_{\rm odd}\prod_f(n_f+1),\qquad
N_{\rm odd}=\#\{f:n_f\text{ odd}\}.
\]
Boundary fusion gives `N_odd≥1` for every admissible assignment (a boundary link carries one `n=1` external strand plus face spins whose sum must be even, hence odd; at least one is odd). For all-positive terms `c>0`, `C_log<0`; signed terms flip sign individually. Through cost 16 all amplitudes are positive, giving cumulative `E_lim/π=8,372,560`. At area 18 the net `A18>0` adds `E_lim/π=2·18·2^18·A18=23,662,656`, while the 128 negative supports subtract only 4,608; total `E_lim/π=32,035,216`, no leading-log cancellation. If a finite-support rational observable `Φ({ρ_j})` is analytic at the origin ratios, the chain rule gives `C_Φ=−(2/π)Σ_{odd j}∂_{R_j}Φ(1)`; if the first derivative vanishes the branch persists at higher order `(t−2)^{m−1}\log`, so finite-support normalization/ratios/logs do not automatically cancel `t=2`.

## 4. Legal-torus `t=2` consumer statement

**PROVED package (consumer-ready, no circularity):** (i) the set of finite critical values of the complexified 4D action `A_C` on `(SL_2(C))^E` is finite (affine algebraic critical locus, `A_C` constant on each component); (ii) real `{0,π}` critical configurations on `L^4`, `L≥3`, satisfy cube parity, cannot have a single `−I` face, and have minimal nonzero action 12; (iii) constant abelian fluxes have action `L^4(1−cos(2πn/L^2))>19.7`; (iv) a complete 2D U(1) classification shows no 2D critical value `A=2/L^2` for `L≥2`; (v) an explicit real SU(2) action-2 critical point exists on `(2,2,1,1)`, with legal transverse lift action `2L_3L_4` (`=128` at `8×8`).

**OPEN core (must remain stated as such):** on legal `L^4`, `L≥8`, absence or presence of a non-`{0,π}` real or complex critical value `A_C=2`; atypical values/pinches at infinity at 2; H2-specific convolution/zero coincidences at 2. Under no `a=2` density singularity and no lower-singularity convolution to 2, exact finite-torus H2 forms have no `t=2` branch; conversely any nonzero such Stokes/convolved singularity yields lateral ambiguity `≍e^{-2β}` and blocks any uniform Borel-Laplace rate `c_r>c_*`. The finite-support graph expansion cannot decide this: it is nonuniform at weak coupling, has a `t=2<c_*` branch of both signs now at area 18, and its termwise sum is not the exact weak-coupling Borel transform.

**Consumer bridge / constants (no circularity):**

| Item | Value / statement | Consumer |
|---|---|---|
| full coefficient | `−5694677477/547930452787200` at β¹⁸ | strong-coupling/truncation datasets (not continuum) |
| area-18 all-half | `A18=41081/16384`; 101,616 supports; 128 signed `−1/262144` | worldsheet/spin-network positivity tests (positivity fails at area 18) |
| Borel `t=2` | `C_log^{≤18}=−32,035,216/π`, `2<c_*=2.6917102912` | Borel remainder / H2 obstruction; uniform `c_r>c_*` fails for termwise graph series |
| dyadic budget | `2^{40(1−2/c_*)}=1240` (fail at `c_r=2`) | H2/mass-gap routeI dyadic tuning; only a resummed transform cancelling `t=2` could pass |
| legal-torus `t=2` | PROVED finite set/parity/flux/2D-lift obstructions; legal complex/atypical membership OPEN | Existence/UV/OPE only conditional; no actual Wilson input |
| Lean/formal | exact rational arithmetic identities suitable for kernel checking; not formalized here | formalization queue |

No circularity: every constant above is computed from finite area≤18 support/series algebra; none uses `(H2)`, `(BL)`, `(X_avg)`, `E`, or a Wilson mass-gap input; none is promoted to a 4D continuum claim.

## 5. Files and reproducibility

All files live in the campaign slot working directory: `classify_cost18.py` (support/patch/spin census), `series_beta18.py` (exact β-series and Borel coefficients), `aggregate18.py` (area-18 distribution/sum arithmetic), `eval_chunk.py`/`crosscheck18.py` (exact amplitude evaluation and independent evaluator cross-check), `audit_area18.py` (boundary/closure audit), `checks.py` → `checks.log` (50 PASS / 0 FAIL, pure stdlib, deterministic), and logs `classify_cost18.log`, `series_beta18.log`, `audit_area18.log`, `aggregate18.log`, `chunk*.log`. Input data read-only: the certified 20,413-support area≤16 list, exact oriented-epsilon DSU evaluator, independent quaternion-\(S^3\)-moment evaluator, and area-18 closure dataset; all credited to their originating campaign artefacts. Exact code is pure Python 3 stdlib except the read-only evaluator imports; no external unlicensed material is copied.

**Labels (final, exact):** cost-18 mixed-sector emptiness, area-18 filtered classification/amplitude distribution, exact β¹⁸ and Borel cumulative coefficients, parity/chain-rule statements and raw-data boundary audit are **PROVED** (computer-assisted exact arithmetic/enumeration; area-18 completeness conditional on the first-closure core DFS, with boundary/closure/count audit). The explicit area-2 `(2,2,1,1)` saddle and raw-data defects are **PROVED/COUNTEREXAMPLE** respectively. Full resummed 4D Borel cancellation and legal-torus complex/atypical `t=2` membership are **OPEN**; actual 4D SU(2) Wilson `(H2)`/mass gap remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
