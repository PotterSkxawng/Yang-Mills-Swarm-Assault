# report - C07 Bridge/Consumer 1: consumer-chain bridge for non-KP polymer positivity, transfer constants, and sharp mass-gap route/II obstructions

**Slot:** report (Campaign C07, role B1 Bridge/Consumer 1) · **Wave:** report · **Date:** 2026-12-23
**Code/logs:** `checks.py` → `logs/checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic, `ALL CHECKS PASSED`); exact rational enclosures in `tables/certificates.json`.

**Labels used (once, strictly):** `PROVED` = exact finite arithmetic/algebra or exact implication here; `PROVED-CONDITIONAL` = exact implication conditional on explicitly named quoted inputs; `QUOTE` / `NUMERICAL` = inherited statements; `OPEN` = actual-Wilson wall inputs. None of the bridge theorems below is an actual 4D SU(2) Wilson existence or mass-gap theorem; Clay remains `OPEN`.

---

## 0. Verdict at a glance

1. **Consumer verdict.** The C07 non-KP polymer positivity programme is a **fixed-lattice-coupling** theory: it proves analyticity/zero-free/lattice-gap statements for `0≤β_W≤β_*` with finite `β_*`. It reaches mass-gap route or mass-gap routeI **only through a further weak-coupling/β-uniform input**, and we state that input exactly as a portal theorem (Theorem 1). For every fixed-β ceiling currently in C07 (`β_loc=1.961620460494…` local hard-core zero ceiling; `β_0=0.600203` first-strip endpoint; exact16 hybrid profile ceiling `≈0.556737`; conditional certificates `0.5402/0.556`) the portal hypothesis fails by a certified factor `>10^7` along the Smith trajectory.
2. **Theorem 1 (C07→mass-gap route portal, `PROVED-CONDITIONAL`).** Let `D_W(β;n)=16 log Z_{T_n}(β)−log Z_{T_{2n}}(β)`. If the Wilson character polymer gas at every `β_N(h)/D²` (`D²=4` for SU(2) fundamental) satisfies the Kotecký-Preiss condition with constants `λ_N>α_N>0`, `r_N=λ_N−α_N`, and
   \[
   224\,\alpha_N\, n_N^4 e^{-r_N n_N}\le\frac{2}{137}\qquad(n_N=S L^N,\ \forall N\ge K),
   \tag{0.1}
   \]
   then Smith's `E` holds. In particular uniform constants `α_N≤α_*<∞`, `r_N≥r_*>0` suffice for all sufficiently large `K`; the exact SU(2) KP constants at `β_W≤0.09` give the certified portal threshold **`n_crit=783`** (`U(783)<2/137<U(782)`, verified). Thus the *only* missing C07→mass-gap route lemma is a uniform-in-`N` polymer/KP-or resummed multiscale-bound along `β_W=β_N(h)/4→∞` with `inf r_N>0`, `sup α_N<∞` (or an independent wall input).
3. **Theorem 2 (sharp mass-gap route coupling separation, `PROVED` arithmetic + quoted Smith bound).** Smith's exact shooting gives `β_N(h)≥e^{20}/2=2.425825977×10^8`; the effective coupling entering `D_W` is `β_eff=β_N/4≥e^{20}/8=6.064564943×10^7`. Exact ratios (conservative, denominator = upper threshold bracket):
   | C07 ceiling `β_*` | `β_N/β_* ≥` | `β_eff/β_* ≥` |
   |---|---:|---:|
   | local-zero `β_loc=1.96162046` | `1.236644×10^8` | `3.091610×10^7` |
   | FP `β_FP=1.45408614` | `1.668282×10^8` | `4.170705×10^7` |
   | cube-KP `β_KP=1.40259554` | `1.729526×10^8` | `4.323816×10^7` |
   | first-strip `β_0=0.600203` | `4.041676×10^8` | `1.010419×10^8` |
   | crossover `2.2` | `1.102648×10^8` | `2.756620×10^7` |
   At `β≥14` (already far below `β_N/4` and equal to the mass-gap routeI `k=12` top edge), exact `w_cube(β)=4u(β)^6≥2.054804001`, exceeding the nearest local zero `r_min` by `84.943471×`, the Fernández-Procacci radius `R_FP` by `362.109017×`, and the cube-KP radius by `435.671837×`. All local zero-free criteria fail there (`PROVED`).
4. **Theorem 3 (mass-gap routeI quantifier obstruction, `PROVED` arithmetic).** `(H2)_diag` quantifies over all `k≥12`, all `0≤β_k≤k+2`, and all intermediate non-Wilson laws. At the smallest edge `k=12`, the top allowed coupling is `β_k=14`: `14/β_loc=7.136957`, `14/β_0=23.325442`, `14/2.2=6.363636`. For any asymptotically free linear tuning `β_k≥c k`, a C07 window `[0,β_*]` touches at most the finitely many `k≤β_*/c` (none for `k≥12` if `c>β_*/12`, e.g. `c≥0.05` for `β_*=0.600203`). C07 can at best strengthen the *reference-layer* expansion at small `β`, not the missing intermediate tower split. The already-proved v7 Cor. 166 supplies `(H1)=BP(n_0,1/2)` on coarse blocks for all `0≤β_k≤k+2`; the missing lemma remains `(H2)_diag`.
5. **Red-team / replication.** Independently rebuilt the 78-neighbour cube graph, exact independence polynomial `(1,78,1941,19624,88479,183258,170107,62136,7332)` (532,956 independent sets), Sturm proof of 8 simple negative roots, all threshold brackets, `R_FP=0.005674545247`, `β_loc=1.961620460494`, and `n_crit=783`. No arithmetic discrepancy found in report/096/098/100's cube data; one convention note: report quotes raw `β_N/β_*` ratios without the `D²=4` normalization; those are conservative by factor 4. Exact fractions are in `tables/certificates.json`.

---

## 1. What C07 currently delivers, and the two exact consumer contracts

### 1.1 C07 fixed-coupling frontier (inherited; report proof teams parametric)

Inherited exact local ladder for the unit-3-cube polymer gas in `Z^4` (independently rebuilt here):

| local criterion | activity `w` | certified `β_W` bracket |
|---|---:|---:|
| cube-KP degree 78, `78 e w=1` | `0.004716403092` | `[1.4025955400942465, 1.4025955400942500]` |
| Shearer `77^77/78^78` | `0.004746864429` | `[1.4043481474377728, 1.4043481474377764]` |
| Fernández-Procacci neighbourhood | `R_FP=0.005674545247` | `[1.4540861437883486, 1.4540861437883520]` |
| Dobrushin `1/77` | `0.012987012987` | `[1.7178896466061850, 1.7178896466061886]` |
| exact local-zero modulus `r_min` | `0.024190252494` | `[1.9616204604940215, 1.9616204604940250]` |
| tree uniqueness `77^77/76^78` | `0.036001918164` | `[2.1449402492283056, 2.1449402492283090]` |
| physical crossover | `w_cube(2.2)=0.040165819655` | `2.2` |

The local-zero ceiling is the sharpest local polynomial criterion: `P_78(w)=Σ_{k=0}^8 c_k w^k` has 8 simple negative roots; nearest modulus `r_min` (`Sturm` square-free chain degrees `[8,7,6,5,4,3,2,1,0]`). At the crossover `β=2.2`, `w_cube/r_min=1.660413` (`>1`, so all local zero-free criteria fail), and `w_cube/R_FP=7.078…`.

The only beyond-local positivity attempts are the hybrid `(G2-rest)` / `(M°)` surface-polymer profiles: report `β_W=2701/5000=0.5402` conditional (`T_0=52439`, gap `≥log(63/32)/T0=1.291784×10^-5`); report even-`F` tail + caps conditional `β=0.556` with margin `5.3337×10^-5`; exact16 profile ceiling `≈0.556737` (`q_s→1`, `NUMERICAL`), `≈0.551084` at `q_s=1.01`. All remain conditional on a valid all-order multi-sheet tail (report counterexamples to `3·5^{F-1}`) and `(FC≤16)` completeness (report's 36 cap classes refute `S16` as stated). We denote by `β_*` any C07 threshold actually delivered; all current candidates satisfy `β_*≤0.600203` (first-strip endpoint), and the sharpest *local* ceiling is `β_loc=1.96162046`. This slot's bridge is parametric in `β_*` and plugs in both numbers.

### 1.2 mass-gap route contract (exact)

From `MASTER_IMPLICATION_GRAPH` A2/§3.1: Smith's `E` is
```
E:  ∃ admissible ℓ0, K :  D_N(h;ℓ0) ≤ 2/137   for all N ≥ K,
```
with exact identity `D_N(h;ℓ0)=D_W(β_N(h)/D²; n)` (`n=ℓ0 L^N`, `D²=4` for SU(2) fundamental), and exact-shooting lower bound `β_N(h)≥e^{20}/2` (Smith; `QUOTE`, `PROVED-CONDITIONAL` on trajectory admissibility). Thus mass-gap route is a statement at effective inverse coupling `β_eff=β_N(h)/4≥6.064565×10^7`, box side `ℓ0 L^N→∞`. `E` is equivalent to `FVC` up to dyadic dilation; `E⇔(B°)` along tuning; all are `OPEN` for actual Wilson.

### 1.3 mass-gap routeI contract (exact)

From `MASTER_IMPLICATION_GRAPH` §3.5 / `BTUN_CUBE` / `H1_DOBRUSHIN`:
`(H2)_diag`: for all `k≥12`, all `0≤β_k≤k+2`, all diagonal even `L_{0,k}` in the Cor. 166 range, the straight-path dyadic tower (including intermediate non-Wilson pushforwards `μ^(j)`) satisfies the split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for all `j=1..k` with uniform `C_{A,j}≤C_A<∞` and `∏_{i=j}^k C_{B,i}≤Γ<∞`. With `(H1)` (coarse `BP(n_0,1/2)`, already supplied by v7 Cor. 166 for all `0≤β_W≤k+2`), `(H1)+(H2)_diag` gives diagonal `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`, and repaired Theorem A′/B2 gives continuum gap `m_*^{imp}=min(1/2,1/C_A)/(16e²Γℓ)` conditional on Def. 44 diagonal limit/nontriviality/AC regularity. All these inputs are `OPEN` for actual Wilson.

The missing layer is precisely the **reference-layer mixing at weak coupling** identified in `H1_CLUSTER_ATTEMPT` §6: along `β_k=O(k)` the tilt layer is harmless (`η_{b-2}≈1.2×10^-26` at `k=12,β=14`), while the bare Wilson marginal `ζ` has no convergent fixed-radius polymer expansion (`β_k=14` is far outside every local zero-free radius). C07 attacks exactly this reference-layer expansion, but only at fixed bounded `β`.

---

## 2. Theorem 1 - exact portal from polymer positivity to mass-gap route (`PROVED-CONDITIONAL`)

**Setup.** On the 4D torus `T_n`, write the Wilson character polymer gas
`Z_{T_n}(β)=c_0(β)^{6n^4} Ξ_{T_n}`, `Ξ=Σ_{compatible}\prod z(P)`, as in `SU2_KP_CONSTANTS` §1. KP condition: there exist `λ>α>0` with
`Σ_{P'≁P}|z(P')| e^{λ|P'|} ≤ α|P|` for every polymer `P`, and `r:=λ−α`.

**Lemma 1.1 (`QUOTE`/`PROVED` standard KP + SU(2) bookkeeping; `SU2_KP_CONSTANTS` (0.4)-(0.5)).** Under the KP condition, on every `T_n`, `n≥3`,
\[
|D_W(\beta;n)|=|16\log Z_{T_n}(\beta)-\log Z_{T_{2n}}(\beta)|
\le 224\,\alpha\, n^4 e^{-r n}.
\tag{1.1}
\]
(The same bound holds for `|D_W|`; the `224α` coefficient is `32·7α` in the quoted derivation; `SU2_KP` verifies it exactly at `(λ,α,r)=(77/200,17/50,9/200)` for `β_W≤0.09`.)

**Theorem 1 (portal).** Suppose for some `K`, for every `N≥K`, the Wilson polymer gas at `β=β_N(h)/4` satisfies KP with constants `λ_N>α_N>0`, `r_N=λ_N−α_N`, and with `n_N=ℓ0 L^N`:
\[
224\,\alpha_N\,n_N^4 e^{-r_N n_N}\le \frac{2}{137}.
\tag{1.2}
\]
Then `|D_N(h;ℓ0)|=|D_W(β_N(h)/4;n_N)|≤2/137` for all `N≥K`, hence Smith's `E` holds.
*Proof.* Direct substitution of (1.1) into the exact Smith-Wilson identity `D_N(h;ℓ0)=D_W(β_N(h)/4;n_N)` (`QUOTE` report r2/report Lemma 1.1). ∎

**Corollary 1.2 (uniform constants).** If there exist `α_*<∞`, `r_*>0` such that eventually `α_N≤α_*`, `r_N≥r_*`, then (1.2) holds for all sufficiently large `N` (any `α_*,r_*>0`), because `n_N=ℓ0 L^N→∞`. The portal threshold is
`n_crit(α_*,r_*):=min{n: 224 α_* n^4 e^{-r_* n}≤2/137}`; with the exact `β≤0.09` SU(2) constants `α_*=17/50`, `r_*=9/200`, exact rational arithmetic (`checks.py`) certifies `U(783)=0.014269472333<2/137=0.014598540146<U(782)=0.014850159882`, so **`n_crit=783`**.

**Consumer reading.**
- This is a *positive* bridge with explicit transfer constants: it converts any uniform-in-`N` C07 polymer theorem into mass-gap route `E`, with no extra wall lemma.
- It also proves the exact **missing lemma (M1)**: a C07→mass-gap route closure requires `α_N,r_N` bounded above/below along `β_N/4→∞`-not merely a better fixed-`β` certificate. No fixed-radius local cube expansion can supply this: exact activity at `β≥14` is already `w_cube=2.054804`, `84.94×` past the nearest local zero `r_min` (Theorem 2), while the actual trajectory has `β_N/4≥6.06×10^7`.
- A hybrid `(G2-rest)` `(M°)` certificate at fixed `β` does **not** by itself imply (1.1) (it controls a wrapping-sector functional, not the finite-torus free-energy defect uniformly in `N` at unbounded `β`); an extra lemma `(M°)⇒(1.1)` or direct `D_W` majorant would be needed. We record this as missing lemma **(M1′)**.

---

## 3. Theorem 2 - sharp mass-gap route coupling separation (`PROVED` arithmetic + `QUOTE` Smith bound)

**Inputs.** `β_N(h)≥e^{20}/2` (Smith exact shooting, `QUOTE`/`PROVED-CONDITIONAL`; `e^{20}` rational enclosures in `tables/certificates.json`), and `D²=4` for SU(2) fundamental (an earlier working report). Hence `β_eff:=β_N/4≥e^{20}/8`.

**Monotonicity lemma (`PROVED`).** `u(β)=I_2(β)/I_1(β)` is strictly increasing on `(0,∞)`. *Proof:* with `z=β²/4`,
`I_1=(β/2)B(z)`, `B(z)=Σ_{m≥0} z^m/(m!(m+1)!)`, `I_2=(β²/8)A(z)`, `A(z)=Σ_{m≥0} z^m/(m!(m+2)!)`, so `u=(β/4)A(z)/B(z)`. The coefficient ratios `A_m/B_m=(m+1)/(m+2)` are strictly increasing; `A/B` is the expectation of this increasing sequence under the exponential-family weights `B_m z^m/B(z)` (monotone likelihood ratio in `m`), hence increasing in `z`; `β/4` is increasing. ∎ Therefore `w_cube(β)=4u(β)^6` is strictly increasing.

**Certified values (exact Fraction enclosures).**
- `u(2.2)=0.464479025270420…`, `w_cube(2.2)=0.040165819655187…`, `w_cube(2.2)/r_min=1.660413`.
- `u(14)=0.894921760983146…`, `w_cube(14)=2.054804000622781…`, `w_cube(14)/r_min=84.943471`, `w_cube(14)/R_FP=362.109017`, `w_cube(14)/w_KP=435.671837`.
- `β_loc∈[1.9616204604940215,1.9616204604940250]`, `β_FP∈[1.4540861437883486,1.4540861437883520]`, `β_KP∈[1.4025955400942465,1.4025955400942500]`, `β_0=0.600203`, `β_cross=2.2`.

**Theorem 2 (obstruction table).** For any `β≥14`, `w_cube(β)≥w_cube(14)=2.054804001>r_min`, so no local zero-free disk criterion containing the physical cube activity can hold. Along the Smith trajectory the raw coupling satisfies `β_N/β_*` and effective coupling `β_eff/β_*` lower bounds as in §0 item 3: minimum over all C07 ceilings is `>3.09×10^7`. Even if C07 reached the crossover `β=2.2`, the gap would remain `β_N/β_cross≥1.10×10^8` (`β_eff/β_cross≥2.76×10^7`).

**Consumer reading.** mass-gap route `E` is not a large-box statement at fixed `β`: at any fixed `β≤β_*` the KP defect (1.1) can be made `≤2/137` by taking `n` large, but Smith's `E` evaluates `D_W` at `β=β_N/4` growing without bound. Hence fixed-β strong-coupling positivity is logically orthogonal to mass-gap route unless upgraded by (M1).

---

## 4. Theorem 3 - mass-gap routeI quantifier obstruction (`PROVED` arithmetic)

**Quantifier.** `(H2)_diag` (MASTER §3.5, report §5.2) requires for all `k≥12`, all `0≤β_k≤k+2`, all diagonal even `L_{0,k}` in the Cor. 166 range, the split inequality at every intermediate step `j=1..k` with uniform `C_A,Γ`. At `k=12` the endpoint `β_k=14` is admissible; for all larger `k`, `β_k` reaches `k+2≥14` and is unbounded.

**Obstructions.**
1. *Window mismatch:* every fixed-β C07 result covers `β≤β_*`; with `β_*=β_loc` it covers `0` of the `k≥12` upper endpoints (`14/β_loc=7.136957`); with first-strip `β_0=0.600203`, `14/β_0=23.325442`; with the hybrid exact16 ceiling `≈0.556737`, `14/0.556737≈25.15`. Along `β_k=c k`, only `k≤β_*/c` can lie in the window (none with `k≥12` once `c>β_*/12`; e.g. `c≥0.05` for `β_0`).
2. *Activity blow-up at the edge:* at `β=14`, exact `w_cube=2.054804001` exceeds `r_min` by `84.943×`, `R_FP` by `362.109×`, `w_KP` by `435.672×`. Every local criterion and the cube-KP bootstrap are already invalid there.
3. *Intermediate laws:* C07 statements concern the bare Wilson measure (the tower level `j=k` in the straight-path notation, or a single block-map reference law); `(H2)_diag` constrains all intermediate non-Wilson pushforwards `μ^(j)`, `j=1..k`. Even a hypothetical all-β fine-level polymer theorem would not supply the split constants for these intermediate laws; that is missing lemma **(M2)**. The v7 coarse `(H1)` is already proved for all `0≤β_k≤k+2` (Cor. 166), so C07 adds nothing at the coarsest level either.
4. *Uniformity:* `(H2)_diag` constants `C_A,Γ` must be independent of `k,j,L_{0,k}`. Any fixed-β cluster expansion has constants degrading as `β→β_*` (at `β=14` it is already outside the convergence domain); no uniform extraction is possible from the C07 data. Missing lemma **(M3)**: volume- and scale-uniform split constants along `β_k=O(k)`.
5. *Separate mass-gap routeI existence clauses:* diagonal Def. 44 limit/nontriviality, observable renormalization/AC regularity remain separate `OPEN` inputs **(M4)** even if `(H2)_diag` were supplied.

Thus C07 cannot discharge mass-gap routeI either. Its legitimate mass-gap routeI consumer role is narrower: if report C07 extends the *reference-layer* polymer expansion to larger fixed `β_*`, it tightens the small-`β` slice of the tower and serves as a benchmark/negative control at `β_k≥14`; converting it into `(H2)_diag` requires the multiscale/RG bridge of `H1_CLUSTER_ATTEMPT` §6.3 (a resummed representation of `ζ` convergent at `β_k=O(k)` uniformly in `L,V`).

---

## 5. Positive consumer inventory and campaign wiring (C01-C25)

**What C07 can deliver to consumers now.**
- Exact local cube-graph data, Sturm root certificates (`r_min=0.024190252494`), exact local ceiling `β_loc=1.961620460494`, FP radius `R_FP=0.005674545247`, and the exact wall-obstruction table in `tables/certificates.json` - reusable by C24 (replication), C06 (tail-majorant engine), C09 (series/singularity comparison), C22 (bridge audits).
- Fixed-β conditional `(M°)` lattice-gap certificate at `β=0.5402` (`T0=52439`, gap `≥1.291784×10^-5`) and `β=0.556` (conditional); these are lattice-unit fixed-spacing consequences only, not continuum gap inputs.
- The portal theorem (1.1)-(1.2) and `n_crit=783` as the exact consumer contract for any future uniform polymer theorem.

**Campaign bridge table.**

| campaign | relation to C07 bridge |
|---|---|
| C01 (toron/principal box), C02 (fixed-box spectrum/trace), C03 (`(CTL)_s,(P)`), C04 (flux/twist), C05 (`B°` tuned box), C06 (adaptive truncation) | mass-gap route / principal-box weak-coupling inputs at `β=β_N/4→∞`; C07 fixed-β polymer results cannot substitute; C02/C04 can test `(B°)`/`FVC` at crossover directly. |
| C08 (constructive RG, `(CF)_SN`), C16 (`O4c/LOC2`), C17 (L10/`(SI+)`), C18 (UV-OS), C19 (OPE/Ward), C20 (dilation defect) | Existence/UV chain; orthogonal to C07 fixed-coupling positivity; a multiscale representation from C08 is the natural candidate to supply (M1)/(M2). |
| C09 (series/Borel), C10 (coherence), C11 (fibre margin), C12 (SDPI), C13 (`X_avg/H2/BL`), C14 (chaos), C15 (gauge compression) | mass-gap routeI weak-coupling/coherence inputs; C07 supplies only small-`β` reference-layer calibration; C13 holds the direct `(H2)_diag` obligation; C09 exact series can diagnose local zero-free radius vs physical activity. |
| C21 (UV-wing), C22 (wall bridges SC-W/FT-W, finite groups, `BP_loc`) | C22's strong-coupling `BP_loc` bridge already uses v7 Cor. 166/165 at `β<2/9` etc.; C07 extends the *local* ceiling to `1.96162` but not uniform (H2); C21 covariance witnesses remain independent. |
| C23 (Lean), C24 (certified computation) | C24 replicates exact certificates here (`checks.py`, `tables/certificates.json`); C23 can formalize the cube polynomial/Sturm rational core `r_min` if desired. |
| C07 own P/E/X teams | Any report C07 result yields a window `β_*`; plug into Theorem 2/3 ratios: mass-gap route bridge needs `β_*≥β_N/4≈6.06×10^7` (impossible for local/polymer criteria), mass-gap routeI needs methods at `β_k∈[14,∞)` and intermediate towers. If C07 proves a uniform-in-N polymer bound with `inf r_N>0`, Theorem 1 immediately yields mass-gap route `E` (the only currently visible C07→mass-gap route positive path). |

---

## 6. Red-team audit, reproducibility, and exact labels

**Independent checks (`checks.py` → `logs/checks.log`, `ALL CHECKS PASSED`).**
1. Rebuilt the 78 cube neighbours from `Z^4` link incidence (`{1:60,4:18}`), 1062 edges, degrees `{22:12,24:48,34:6,42:12}`; independence polynomial exactly `(1,78,1941,19624,88479,183258,170107,62136,7332)`, total `532,956`, `α=8`.
2. Exact Sturm chain `[8,7,6,5,4,3,2,1,0]`, 8 positive roots of `P(-s)` (hence 8 simple negative roots); nearest modulus `r_min∈[223115698413108245/9223372036854775808, 111557849206554125/4611686018427387904]` (`0.024190252493511…`).
3. Exact Bessel positive-series enclosures (`Fraction`; geometric tail `q<1`; `M=80`): all `β` brackets match report/096/100 to displayed precision; FP radius `μ*=0.018948699847377…`, `R_FP=0.005674545247…`, `β_FP=1.454086143788…`; `β_loc=1.961620460494…`.
4. Exact alternating-series enclosure of `e^{-rn}` checks `U(783)<2/137<U(782)` for `(α,r)=(17/50,9/200)`; exact positive-series `e^{20}` bracket gives `β_N/β` ratios.
5. Monotonicity of `u(β)` proved analytically (Lemma §3), so `β≥14` comparisons follow from exact `β=14` enclosures.

**Errata/scope flags.** (i) report's table compares raw `β_N/β_*`; under the `D²=4` normalization entering `D_W` the effective ratios are smaller by factor 4 (`β_eff/β_*` column above); both raw and normalized are valid separation statements and the raw ratios are the conservative ones. (ii) The `0.556737` exact16 profile ceiling and `0.556` conditional certificate are `NUMERICAL`/`PROVED-CONDITIONAL` inherited from report, not independently re-run here; all conclusions use them only as upper envelopes `≤0.600203`. (iii) report/100 already flag the `P`/multi-sheet tail gaps and `(FC≤16)`/`S16′` repairs; we do not upgrade those. (iv) `H1_CLUSTER_ATTEMPT` §6.3 already records local-smallness counterexamples (`Prop. 133(ii)`, `H1_POSTERIOR Prop. 4.1`) and the missing weak-coupling `ζ` mixing; our Theorem 3 adds the explicit coupling-quantifier separation at `k=12, β=14`.

**Final labels.**
- `PROVED`: exact cube graph/polynomial/Sturm/root brackets, threshold brackets, monotonicity lemma, exact ratio table, mass-gap routeI quantifier arithmetic, `U(783)`/`U(782)` portal threshold.
- `PROVED-CONDITIONAL`: Theorem 1 portal (quoted Smith exact-shooting identity + standard KP defect bound); Theorem 2/3 consumer obstructions conditional on quoted Smith lower bound `β_N(h)≥e^{20}/2` (`QUOTE`) and v7/One-Cube quantifier definitions.
- `QUOTE`/`NUMERICAL`: v7 Cor. 166 `(H1)`, report `0.556737` exact16 ceiling and `0.556` conditional certificate, report `0.5402` certificate, crossover `2.2`.
- `OPEN`: actual 4D SU(2) Wilson `E`/FVC/`(B°)` (mass-gap route), `(H2)_diag`/`BP_loc` (mass-gap routeI), uniform-in-`β` C07 polymer theorem (M1), multiscale `ζ` mixing along `β_k=O(k)` (M2), uniform split constants (M3), Def. 44 existence/nontriviality/AC (M4); Clay problem `OPEN`.

**Files.** `REPORT.md`, `checks.py`, `logs/checks.log`, `tables/certificates.json`. Reproduce: `cd the working archive && python3 checks.py > logs/checks.log` (`python3` ≥3.8; pure stdlib).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
