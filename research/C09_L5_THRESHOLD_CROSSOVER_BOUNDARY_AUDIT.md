# Threshold-to-crossover and actual-Wilson tuning boundary audit (Campaign C09-L5)

## Integrator card

- **Exact claims / labels:** (1) **PROVED** finite exact arithmetic: independently rebuilt Sturm root count (8 simple negative roots), exact Bessel enclosures, threshold ladder and crossover margins at β=2.2; all local/KP/Shearer/clique/tree criteria stop below 2.2 only for crossover β_c > 2.144940249228… (tightest margin 2.50%, tree uniqueness); local-zero margin 10.84%, KP margin 36.25%. (2) **PROVED** exact interval certificate: at β=11/10 with corrected through-plaquette shells `N_p(10,12,16)=(60,80,2728)`, the explicit finite-low entropy-profile sum exceeds `F_s` for every `F_s∈(0,1)`, `q_s>1` (89 certified intervals), so no profile of this form reaches crossover ≈2.2. (3) **PROVED arithmetic + ERRATUM (non-breaking):** thresholds are in standard Wilson/Smith coupling `β_W=β_N(h)`, not `β_N/4`; the sharp homogeneous trajectory separation `β_N/β_*` is 4× the conservative "effective" column (e.g. vs crossover 2.2: `≥1.1026×10^8` vs `≥2.7566×10^7`), so all separation conclusions survive and sharpen. (4) **COUNTEREXAMPLE** finite arithmetic: the claim "none for `k≥12` if `c≥0.05` for `β_*=0.600203`" is false at `c=0.05` (`β_12=0.6≤0.600203`); sharp condition is `c>β_*/12=0.0500169166…`. (5) **PROVED arithmetic / quantifier clarification:** on `(H2)_diag` at k=12, `[0,β_*]` covers 14.01% (`β_loc`), 4.29% (`0.600203`) or 3.97% (`0.55615`) of `[0,14]`; local zero-free fails on the upper 85.99% `(β_loc,14]`, with `w_cube(14)≥2.054804=84.94×r_min`. (6) **PROVED-CONDITIONAL / OPEN:** exact constructive-RG and actual-Wilson gate ratios (e.g. `2.2/0.55615>3.95`, `2.2/β_loc>1.12`, `14/β_loc>7.13`, `β_N/2.2>1.10×10^8`); no fixed-β strong-coupling result reaches mass-gap route/II or constructive-RG tuning; actual 4D SU(2) Wilson crossover, `E`, `(B°)`, `(H2)_diag` remain **OPEN**.
- **Scope:** finite exact strong-coupling polymer/combinatorial arithmetic, boundary/quantifier audit, and method-ceiling comparison only. No actual 4D SU(2) Wilson mass-gap, crossover, or continuum theorem is claimed; the heuristic crossover value 2.2 is a quoted numerical input, not a theorem.
- **Constants:** `β_KP∈[1.402595540094,1.402595540095]`, `β_Shearer∈[1.404348147437,1.404348147438]`, `β_clique∈[1.948815232292,1.948815232293]`, `β_localzero∈[1.961620460494,1.961620460495]`, `β_tree∈[2.144940249228,2.144940249229]`, `r_min∈[0.024190252493510,0.024190252493512]`, `w_cube(2.2)>0.0401658` (`/r_min>1.66`, `/w_tree>1.11`), `w_cube(14)≥2.054804` (`/r_min>84.94`), `β_N(h)≥e^{20}/2=2.425825977×10^8`, sharp ratios `β_N/β_*` table below, `β_*/12` counterexample boundary.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `logs/checks.log` (relative files; pure Python 3 stdlib, exact `fractions.Fraction`, **55 PASS / 0 FAIL**).
- **One-line public summary:** Boundary audit of the strong-coupling threshold-to-crossover and actual-Wilson tuning comparison: exact margins, corrected coupling normalization, a sharp linear-tuning counterexample at `c=0.05`, and robustness of the no-profile and wall-separation gates.
- **Opening explored:** prior-wave threshold ladder and wall-separation theorems (β ladder and crossover 2.2; mass-gap route portal/separation table `β_eff=β_N/4`; `(H2)_diag` k=12/β=14 endpoint and `c≥0.05` sentence; profile zero-tail infeasibility at β=11/10; corrected shell count conflict `(90,2772)` vs `(80,2728)`), plus the exact Smith-Wilson trajectory identity and coupling conventions.
- **Ledger item moved:** Campaign C09-L5. Status remains **OPEN** for actual 4D Wilson crossover/tuning, but is moved from an unqualified open comparison to a line-locked boundary verdict with one exact boundary counterexample, one normalization erratum, one `(H2)_diag` quantifier correction, exact crossover-sensitivity margins, and an exact corrected-count robustness proof for the profile no-go.

---

## 1. Opening → result

The C09-L5 comparison chain has five load-bearing boundary claims:

1. *Local-method ceiling:* every local/KP/Shearer/clique/tree criterion stops below the crossover `β_W≈2.2`.
2. *Profile ceiling:* at `β_W=11/10` the finite low terms alone exceed `F_s` for all `(F_s,q_s)`, so no entropy-profile majorant reaches crossover 2.2.
3. *mass-gap route separation:* along Smith's trajectory `β_N(h)≥e^{20}/2`, `β_eff=β_N/4` exceeds every C07 threshold by billions, e.g. `β_eff/β_*≥2.76×10^7` at crossover.
4. *Linear-tuning obstruction:* for `β_k≥c k`, a window `[0,β_*]` touches no `k≥12` endpoint if `c>β_*/12`, "e.g. `c≥0.05` for `β_*=0.600203`".
5. *mass-gap routeI endpoint:* at `k=12`, `β_k≤14`; at `β=14`, `w_cube/r_min=84.94`, and fixed-β C07 covers none of the `k≥12` upper endpoints.

We reconstructed every inequality from exact rational Bessel/Sturm arithmetic and attacked its boundary cases. Results below distinguish surviving robustness from one literal counterexample and two non-breaking corrections.

## 2. Exact local ladder, crossover margins, and sensitivity

Rebuilding the 78-neighbour independence polynomial
`P_78(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`
gives `P_78(1)=532956` independent sets. Its Sturm chain for `P(-s)` proves exactly 8 positive simple roots, i.e. 8 simple negative roots of `P`; signs isolate the nearest root `r_min∈[0.024190252493510,0.024190252493512]`. Exact outward Bessel enclosures of `u(β)=I₂(β)/I₁(β)` and `w_cube(β)=4u(β)^6` verify the thresholds (using the monotonicity of `u(β)`: `u=(β/4)A/B` with `A_m/B_m=(m+1)/(m+2)` strictly increasing, so `A/B` is an increasing exponential-family expectation and `w_cube` is strictly increasing):

| threshold | certified β bracket | margin `2.2−β` (lower bound) | relative margin |
|---|---:|---:|---:|
| cube-KP `1/(78e)` | `[1.402595540094, 1.402595540095]` | `>0.79740446` | `>36.25%` |
| Shearer `77^77/78^78` | `[1.404348147437, 1.404348147438]` | `>0.79565185` | `>36.17%` |
| clique surrogate `(12/11)^12/121` | `[1.948815232292, 1.948815232293]` | `>0.25118477` | `>11.42%` |
| exact local zero `w_cube=r_min` | `[1.961620460494, 1.961620460495]` | `>0.23837954` | `>10.84%` |
| regular-tree uniqueness `77^77/76^78` | `[2.144940249228, 2.144940249229]` | `>0.05505975` | `>2.50%` |

At `β=2.2`, exact bounds give `w_cube(2.2)>0.0401658`, hence `w_cube/r_min>1.66`, `w_cube/w_tree>1.11`, and `P_78(w_cube)>0`: every listed local criterion has failed. **Sharp sensitivity:** the statement "every local criterion stops below β_c" holds iff `β_c>β_tree=2.1449402492…`; the tree uniqueness link has only a 2.50% (0.05506) margin, and the local-zero link 10.84%. Thus the claim is robust only against crossover revisions staying above 2.145; a downward revision of the heuristic 2.2 below 2.145 reverses the tree link. It is *not* "far below" for local methods (KP is 36% below; local-zero/tree are 2.5-10.8% below). Only the all-order weighted-tail certificates (0.539-0.600203) are far below (factor 3.67-4.0×). No counterexample exists at the quoted 2.2.

At the mass-gap routeI endpoint `β=14`, exact bounds give `u(14)>0.8949217`, `w_cube(14)≥2.0548040006`, `w_cube(14)/r_min≥84.94`; monotonicity makes all local zero-free criteria fail on `[14,∞)`.

## 3. Profile infeasibility at β=11/10 - corrected-count robustness

Let `x(F_s,q_s)=u(β)\,q_s(1-F_s)^{-2}(1-\tfrac23F_s)^{-2}` and
`L(F_s,q_s)=12\sum_{n\in\{6,10,12,14,16,18,20,22\}}N_p(n)x^n`.
For `q_s>1`, `F_s∈(0,1)`, `x≥x(F_s,1)`. Using the corrected boundary-deduplicated through-fixed-plaquette shells `N_p(10,12,16)=(60,80,2728)` (which supersede the inherited `(90,2772)`), an exact rational adaptive-interval certificate on `[0,1)` proves `L(F_s,1)>F_s` for every `F_s∈[0,1)`: on `[a,b]`, monotonicity gives `L(F_s,1)≥L(a,1)`, and every cell closes once `L(a,1)≥b` (89 certified cells; output `logs/checks.log`). Hence no majorant of this entropy-profile form is feasible at `β=11/10`, and by monotonicity in β none reaches crossover 2.2.

*Sharp boundary notes.* (i) The proof survives the corrected-shell reduction: the old `(90,2772)` values only make `L` larger (83 cells before; 89 with corrected shells), so the conclusion is robust to that correction. (ii) The margin is small: numerically `min_{F_s}(L-F_s)≈+8.1×10^{-4}` near `F_s≈0.042` (display only; the exact cell certificate is rigorous). (iii) The through-plaquette normalization is load-bearing: replacing `N_p(10)=60` by the embedded-class count 36 opens a feasible pocket near `F_s≈0.04`; the quoted through-fixed-plaquette count is 60, so the theorem holds. (iv) This is a statement about the named entropy-profile functional, not a universal no-go for non-KP resummations or Wilson.

## 4. Coupling normalization: erratum and 4× sharpened separation

The exact Smith-Wilson identity is `D_N(h;S)=D_W(β_N(h)/D²;n)` with `D²=4`; the standard Wilson coupling entering the single-plaquette weight `e^{β_W\cos\theta}` is `β_W^{std}=β_N(h)`, while the v4 action coupling is `β_v4=β_N(h)/4`. The threshold ladder above is in the standard `β_W` coupling (same weight). Therefore the homogeneous comparison is `β_N(h)/β_*`, not `β_N(h)/(4β_*)`.

With exact `e^{20}` enclosures (`β_N≥e^{20}/2=242582597.7…`):

| C07 ceiling `β_*` | sharp standard ratio `β_N/β_*` (lower bound) | previous "effective" `β_N/(4β_*)` |
|---|---:|---:|
| local-zero `1.96162…` | `≥1.236644×10^8` | `≥3.09161×10^7` |
| cube-KP `1.40260…` | `≥1.729526×10^8` | `≥4.32382×10^7` |
| first strip `0.600203` | `≥4.041676×10^8` | `≥1.01042×10^8` |
| conditional `0.55615` | `≥4.361820×10^8` | `≥1.09045×10^8` |
| crossover `2.2` | `≥1.102648×10^8` | `≥2.75662×10^7` |

The previous `β_eff=β_N/4` column is a **valid conservative lower bound** (all entries exceed `2.75×10^7`), so no separation conclusion is refuted; but its gloss that `β_N/4` is the coupling entering `D_W` mismatches the standard-`β_W` threshold units (in matched v4 units both `β_N` and `β_*` scale by 1/4 and the ratio is unchanged). **ERRATUM (non-breaking, sharpening):** use the 4× larger standard ratios; the minimum separation over all C07 ceilings is `>1.09×10^8` (not `2.76×10^7`), and versus crossover `>1.10×10^8`.

## 5. Sharp counterexample to the linear-tuning `c≥0.05` boundary

Take `β_*=600203/1000000` and `c=1/20=0.05` (the advertised example for "none for `k≥12`"). At `k=12`, `β_12=c·12=3/5=0.6≤0.600203=β_*`, and `0≤β_12≤14=k+2`. Hence the C07 window `[0,β_*]` **does touch** the `k=12` endpoint, contradicting "none for `k≥12` if `c>β_*/12`, e.g. `c≥0.05` for `β_*=0.600203`".

Exact corrected boundary: `k≤β_*/c` is necessary and sufficient, so no `k≥12` is touched iff `c>β_*/12`. At `β_*=0.600203`, `β_*/12=0.0500169166…`: at `c=0.05` exactly `k=12` is touched (`k=13` gives `0.65>β_*`); at equality `c=β_*/12` the endpoint `k=12` is touched; for any `c>β_*/12` none is. For `β_*=β_loc=1.961620460494`, `c=0.05` touches `k=12..39`. **Label: COUNTEREXAMPLE** to the parenthetical/example only; the obstruction theorem itself (only finitely many `k` can lie in a fixed window) is correct and sharpened.

## 6. `(H2)_diag` at k=12: endpoint truth vs interval coverage

`(H2)_diag` quantifies over all `0≤β_k≤k+2`, so at `k=12` the admissible interval is `[0,14]`. The C07 window `[0,β_*]` intersects every such interval; the exact covered fractions of `[0,14]` are `β_*/14`:

- local-zero ceiling `β_loc`: `14.012%` covered; local zero-free fails on the upper segment `(β_loc,14]`, `85.988%` of the interval;
- first-strip endpoint `0.600203`: `4.287%` covered;
- conditional `0.55615`: `3.973%` covered.

On `(β_loc,14]`, exact bounds give `w_cube(β)≥w_cube(β_loc+)=r_min` up to `w_cube(14)≥2.054804=84.94×r_min`; all local criteria fail there. Thus "C07 covers none of the `k≥12` upper endpoints" is literally true for endpoints, but must not be read as zero coverage of the `(H2)_diag` parameter range. The actual obstruction is the ≥85.99% upper segment of the admissible interval (at k=12; larger k only shrink the covered fraction `β_*/(k+2)`). **Label: PROVED arithmetic / quantifier clarification.**

## 7. Constructive-RG and actual-Wilson gate verdict

Exact ratios checked: `2.2/0.55615>3.955`, `2.2/0.600203>3.665`, `2.2/β_loc>1.121`, `2.2/β_tree>1.025`, `14/β_loc>7.137`, `14/0.600203>23.325`, `14/2.2>6.364`; trajectory gate `β_N/2.2>1.1026×10^8`, `β_N/β_loc>1.2366×10^8`, `β_N/0.600203>4.0417×10^8`.

Verdict (line-locked):
- For **actual Wilson beta tuning**, fixed-β strong-coupling positivity is logically orthogonal to mass-gap route `E`/`(B°)`: along `β_N(h)≥e^{20}/2`, the coupling exceeds every C07 threshold by `≥1.09×10^8`, and at `β=14` every local zero-free criterion fails (`84.94×r_min`). A uniform-in-N polymer/KP bound or multiscale intermediate-law input (M1-M3) is still missing; `E`, `(B°)`, `(H2)_diag` remain **OPEN**.
- For **constructive RG comparison**, C09 supplies only fixed-`β` reference-layer polymer data; no current constructive-RG / spin-network theorem supplies the missing intermediate-tower or weak-coupling mixing estimates either. The two programs are separate routes to the same open weak-coupling wall; C09 results cannot be cited as a crossover or constructive-RG input.
- **Robustness caveat:** the gap to crossover is large (factor 3.67-4.0) only for the weighted-tail profile ceiling; for local polynomial/degree criteria the gap is tight (2.50% tree, 10.84% local-zero, 36.25% KP). Any crossover revision below 2.145 would remove the local tree link, and any improvement of the local graph polynomial root by 12% in β (or 66% in activity radius) would reach 2.2. These remain method ceilings, not Wilson no-gos.

## 8. Reproduction and labels

Reproduce: in the report directory run `python3 checks.py` (Python 3 stdlib; exact `Fraction`; writes 55 PASS / 0 FAIL, exits 0). Log: `logs/checks.log`. No floating-point value is used in any asserted inequality; floats in the log are display only.

**Labels:** threshold brackets/Sturm/Bessel/exact ratio table, profile interval certificate (with corrected shells), coupling-normalization erratum, `c=0.05` boundary counterexample, and `(H2)_diag` coverage arithmetic are **PROVED** finite arithmetic / **COUNTEREXAMPLE** / **ERRATUM** as marked; the portal/Wall separation uses the quoted Smith lower bound `β_N(h)≥e^{20}/2` and is **PROVED-CONDITIONAL** on that quote; actual 4D SU(2) Wilson crossover, `E`/`(B°)`/`(H2)_diag`, constructive-RG crossing, and the continuum/mass-gap problem remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
