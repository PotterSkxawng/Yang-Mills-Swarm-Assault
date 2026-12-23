# report Campaign C07 - Non-KP polymer positivity and the sharp multi-sheet obstruction

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet expansions and method ceilings. No actual 4D SU(2) Wilson mass-gap, uniqueness, or continuum theorem is claimed; Clay remains **OPEN**. Labels are stated once at the end.

## 1. Main results

### Theorem 1 (unweighted multi-sheet entropy explosion; `PROVED` / `COUNTEREXAMPLE`)

Take the unit-cube plaquette support (6 faces), sheet number `k_p=k≥2` on every face, and a `k`-cycle monodromy on each face. Through a fixed lattice link there are exactly
\[
N_k=12\,(k!)^{12}\,((k-1)!)^6
\]
connected closed sheet components with `F=Σ_p k_p=6k` and face count `F_K=6` (`12` cubes through the link, `(k!)^{12}` admissible link pairings, `((k-1)!)^6` monodromies; the octahedral face graph is connected for every pairing). For `k=4`, `N_4=20\,446\,719\,959\,719\,867\,318\,272 > 3\cdot5^{23}=35\,762\,786\,865\,234\,375` (ratio `5.72×10^5`); for `k=7`, `N_7=4.49×10^{62}` vs `3\cdot5^{41}` (ratio `3.29×10^{33}`). Since `N_k^{1/(6k)}→∞`,
\[
\sum_{k\ge2}N_k x^{6k}=\infty\qquad\text{for every }x>0.
\]
**Consequence.** The `3·5^{F-1}` count underlying the 0.45-0.5402 hybrid tail is false at every order, and **no** all-order multi-sheet tail built from the Lemma-1 bound `w_0(K)≤4x^F` times any unweighted component count can converge at any coupling. A valid repair must retain the exact factorial/Bessel/link-pairing weights.

**Weighted control of the same family (`PROVED` arithmetic).** With `g_k=(β/2)^k/(2(k!)^2)` and `c(k)=2^k/(k+1)!`, the exact weighted bound for the family through a fixed link is
\[
\sum K \le 48\,(k!)^{12}((k-1)!)^6\,g_k^6\,c(k)^{12}.
\]
At `β=539/1000`, summing `k=2..12` gives `≤8.485×10^{-10}` (dominated by `k=2`, `8.485×10^{-10}`; exact doubled-cube term `3.94×10^{-10}`); at `β=0.54`, `≤8.68×10^{-10}`. Thus the weighted family is negligible, sharply separating unweighted divergence from weighted convergence.

### Theorem 2 (exact degree-2 link matching and embedded multi-sheet bound; `PROVED`)

At a link carrying incident sheet numbers `k_1,…,k_r` (total `2m=Σ k_i`), let `nadm(k)` be the number of perfect matchings of the `2m` coloured corners with no pair of equal colour. The exact link weight is
\[
L(k_1,\dots,k_r)=\frac{2^m}{(m+1)!}\,\mathrm{nadm}(k_1,\dots,k_r).
\]
For a degree-2 link (`r=2`), `nadm(k_1,k_2)=0` unless `k_1=k_2`, and
\[
L(k,k)=\frac{2^k}{k+1}\quad(k\ge1)
\]
(`L(1,1)=1`, `L(2,2)=4/3`, `L(3,3)=2`, `L(4,4)=16/5`; compare the loose Catalan bound `C_2=2,C_3=5,C_4=14`). Therefore every connected support all of whose links have degree 2 has one common sheet number `k` on all plaquettes, and its summed multi-sheet weight satisfies
\[
\sum_{\pi,\mu}w_0(K)\le4\prod_p\rho(k)\prod_\ell L(k,k)
=4\,h_k^{\,n},\qquad h_k:=\rho(k)\Bigl(\frac{2^k}{k+1}\Bigr)^2,
\]
with `n=#plaquettes` and `ρ(k)=(k+1)(I_{k+1}/I_1)(2k-1)!!/(k!2^k)`. The number of connected plaquette supports of size `n` through a fixed link is at most `6\cdot5^{n-1}`, and closed supports have `n≥6`. Hence the embedded degree-2 multi-sheet (`k≥2`) activity per link is bounded by
\[
B_{\mathrm{deg2}}(\beta)=\frac{24}{5}\sum_{k\ge2}\frac{(5h_k)^6}{1-5h_k},\qquad 5h_k<1.
\]
**Certified at `β=539/1000`** (`degree2_certificate.py`, exact `fractions.Fraction` Bessel enclosures, `M=28`):
- `Σ_{k=2}^{24} h_k = 0.0284622410123…`, `5Σh = 0.142311205<1`;
- `B_deg2 ≤ 1.538812106×10^{-5}` (exact rational upper; tail `k>24` bounded by `1.404×10^{-148}` via `a_{k/2}≤2(β/2)^{k+1}/((k+1)!I_1)` and ratio `<0.08`).
This is two orders below the `0.539` certificate margin `4.29×10^{-4}` and far below the even-parity tail margin; it proves a weighted repair is numerically viable for the embedded degree-2 sector.

### Theorem 3 (exact parity-profile ceilings; `PROVED` arithmetic / `CEILING`)

Using the parity lemma (`H_2(Z^4;Z_2)=0`; for a closed sheet boundary `{p:k_p odd}` is a mod-2 cycle, hence `F=Σk_p` is even), outward-rounded integer interval arithmetic (`S=10^{35}`, monotonicity in `q_s>1` and `F_s∈(0,1)`, lower Bessel enclosures at `q_s=1`) proves the even-`F` hybrid profile infeasible for every `F_s∈(0,1)`, `q_s>1` at:
- `β_W=0.5541` with the Lemma-117 embedded tail from 18 (`1085` certified cells): profile ceiling bracket `[0.553,0.5541]` (`NUMERICAL` max `0.5540031`);
- `β_W=0.5568` with quoted `N_p(18,20,22)=(23508,80480,551408)` and embedded tail from 24 (`1100` cells): bracket `[0.556,0.5568]` (`NUMERICAL` max `0.5567367`).

Exact `Fraction` feasible certificates pass at `β=0.553` (`F_s=1544/100000`, `q_s=1001/1000`, total `0.015213469311<0.01544`, margin `2.27×10^{-4}`, `T_0=11616`, gap `≥5.83×10^{-5}`) and at `β=0.556` with quoted shells (`F_s=1519/100000`, `q_s=1001/1000`, total `0.015104475137<0.01519`, margin `8.55×10^{-5}`, `T_0=11612`). Both are strictly below the first-strip endpoint `β_0=0.600203`: reaching it needs parity plus controlled non-embedded shells through `F≤22`, tail start `≥24` (zero margin numerical `0.60021`), or a growth bound `μ≤~4.47` (observed `~2.43`, unproved).

### Theorem 4 (local graph/ladder; `PROVED` finite/`CEILING`)

The 78-neighbour unit-cube compatibility graph has 1062 edges, degrees `{22:12,24:48,34:6,42:12}`, 12 link-cliques `K_11`, 356 maximal cliques, independence number 8, and
\[
P_{78}(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8
\]
(532,956 independent sets). Exact Sturm proves all 8 roots are simple real negative; nearest modulus `r_min=0.024190252493511…`. Certified activity/`β_W` ladder: cube-KP `1.402595540094…`, Shearer `1.404348147438…`, Fernández-Procacci `1.454086143788…`, Dobrushin `1.717889646606…`, clique surrogate `1.94881523…`, exact local-zero `1.961620460494…`, regular-tree uniqueness `2.144940249228… < 2.2`. At crossover `β=2.2`, `u=0.464479025270…`, `w_cube=4u^6=0.0401658196552`, `w_cube/r_min=1.660413` and `P_{78}(w_cube)=8.786124232`; at `β=14` (the `k=12` top edge of `(H2)_diag`), `w_cube=2.05480400062` exceeds `r_min` by `84.943×` and the FP radius by `362.109×`. Every local/KP/Shearer/clique/local-zero/regular-tree criterion stops below crossover `2.2`.

### Theorem 5 (C07→mass-gap route portal and mass-gap route/II separation; `PROVED-CONDITIONAL`)

Let `D_W(β;n)=16 log Z_{T_n}(β)−log Z_{T_{2n}}(β)`. If the SU(2) Wilson character polymer gas at `β_N(h)/4` satisfies KP for every large `N` with constants `λ_N>α_N>0`, `r_N=λ_N−α_N`, and
\[
224\,\alpha_N\,n_N^4 e^{-r_N n_N}\le\frac{2}{137}\qquad(n_N=\ell_0L^N),
\]
then Smith's `E` holds. Uniform `α_*<∞`, `r_*>0` suffice; the exact `β≤0.09` SU(2) constants `(α_*,r_*)=(17/50,9/200)` give certified `n_crit=783` (`U(783)=0.01426947<2/137=0.01459854<U(782)=0.01485016`). Along the trajectory `β_N(h)≥e^{20}/2`, `β_eff=β_N/4≥e^{20}/8`; for every current C07 ceiling (`≤1.96162`, and for `0.600203`, crossover `2.2`), `β_eff/β_*≥2.76×10^7`. At `β=14` every local zero-free criterion fails (`w_cube/r_min=84.94`), and fixed-`β` C07 covers none of the `k≥12` upper endpoints `β_k≤k+2`; intermediate non-Wilson tower laws/mixing remain open. Thus fixed-`β` polymer positivity is logically orthogonal to mass-gap route/II without a new uniform-in-`β`/multiscale input.

## 2. Exact constants table

| Quantity | Certified value |
|---|---|
| 78-cube graph | 1062 edges; degrees `{22:12,24:48,34:6,42:12}`; 356 max cliques; α=8; 532,956 indep. sets |
| `P_78` roots | 8 simple negative; nearest `r_min=0.024190252493511…` |
| Thresholds `β_W` | KP `1.402595540094…`; Shearer `1.404348147438…`; FP `1.454086143788…`; Dobrushin `1.717889646606…`; local zero `1.961620460494…`; tree `2.144940249228…` |
| `β=2.2` | `u=0.464479025270…`; `w_cube=0.0401658196552`; `w_cube/r_min=1.660413`; `P_78=8.786124232` |
| `β=14` | `u=0.894921760983…`; `w_cube=2.05480400062`; /`r_min`=84.943471; /`R_FP`=362.109017 |
| Unweighted multi-sheet | `N_k=12(k!)^12((k-1)!)^6`; `ΣN_kx^{6k}=∞` ∀`x>0` |
| Weighted cube family | `≤8.485×10^{-10}` at β=0.539 (`k=2..12`); `≤8.68×10^{-10}` at β=0.54 |
| Degree-2 exact link | `L(k,k)=2^k/(k+1)`; `h_k=ρ(k)(2^k/(k+1))^2` |
| Embedded deg-2 multi-sheet | `Σ_{k=2}^{24}h_k=0.0284622410123`; `B_deg2≤1.538812106×10^{-5}` at β=0.539 |
| Parity profile | ceilings `[0.553,0.5541]` (R18,S18) and `[0.556,0.5568]` (quoted shells-22, R24); feasible `0.553`, `0.556`; `0.539/0.5398/0.5402` `PROOF SKETCH WITH GAPS` |
| Portal | `U(783)<2/137<U(782)`; `n_crit=783`; `β_eff/β_*≥2.76×10^7` |
| `0.539` exact old-row replay | total `0.014820645613`, margin `4.29354×10^{-4}`, `T_0=11613`, gap `≥5.83311×10^{-5}` (now `PROOF SKETCH WITH GAPS`) |

## 3. Red-team and errata ledger

- **Tail count refuted at all orders:** `N_4>3·5^{23}`, `N_7>3·5^{41}`; unweighted repair impossible (`COUNTEREXAMPLE`). The old `3·5^{F-1}` derivation is valid only for single-sheet square-face maps (`all k_p=1`), not multi-sheet components.
- **`0.539-0.5402` downgrade:** inherit both the refuted unweighted tail and open `(FC≤16)` completeness; must not be cited as `PROVED-CONDITIONAL`. The `0.556` exact16/caps row is conditional on quoted shell/seam data and a full weighted seam multi-sheet tail (not supplied).
- **Degree-2 vs seam:** the per-plaquette factor `h_k=ρ(k)(2^k/(k+1))^2` is valid only for all-degree-2 supports. For degree≥3 seam links it fails: `L(2,2,2)=8/3` while `∏(2^{k}/(k+1))^{?}` is smaller; seam/mixed-`k` multi-sheet supports remain open. A draft `tailtest.py` using this factor globally crashes/undercounts and is not used.
- **Support-count reconciliation:** a boundary-deduplicated k≤4 cube-animal recount gives class totals `{6:4,10:36,12:160,14:468,16:3927}` vs the inherited `4810`-row aggregation (`12:165`, `16:4137`) and finds duplicate canonical-boundary witnesses; do not update `(FC≤16)` counts until independently replicated. Treat `N_p(12,14,16)=(90,1092,2772)` and `N_p(18,20,22)` as quoted/conditional inputs.
- **n=11 caps:** 36 capped n=11,F=12 classes (`16×deg2,4×deg3`, witness `(1,1,2)`) are missing from the older `F≤16` list; add `(5200/3)a_1u^{10}q_eff^{11}Ψ^{20}` where used. Corrected n≤11 profile survives; old `R_tail` does not.
- **Factor-4 normalization:** raw `β_N/β_*` and effective `β_eff=β_N/4` ratios differ by 4; both separation statements hold; use effective in `D_W`.
- **report `8328`** raw n=16 through-link count (not printed `8322`) is non-load-bearing.

## 4. Consumer bridge / open blockers

C07 delivers exact local graph/Sturm data, parity ceilings, the weighted degree-2 multi-sheet certificate, and the exact C07→mass-gap route portal contract (`n_crit=783`). The single missing fixed-`β` lemma is a **weighted seam/mixed-`k` multi-sheet all-order tail** at `β≈0.539-0.556`; the finite blockers are boundary-dedup support completeness through `F≤24` and the growth bound `μ≤~4.47`. Even closing these reaches at most the first-strip endpoint `0.600203`, far below crossover `2.2`; crossover/frontier gaps remain `2.2/0.556≈3.96` and mass-gap route `β_eff/β_*≥2.76×10^7`, with intermediate tower/multiscale inputs M1-M4 open. External context: fixed-spacing strong-coupling/LSI windows and 3D/2D Lean packages remain far below/unrelated; no external 4D weak-coupling input.

## 5. Reproduction

`the working archive` → `degree2_certificate.log`/`degree2_certificate.json` (pure stdlib; exact `Fraction`; `B_deg2` certification). Independent supporting scripts/logs: report `exact_checks.py`, `feasible_checks.py`; report `checks.py`; report `core_exact.py`, `hybrid_exact.py`; report `audit_local.py`. No the public repository edits.

**Final labels:** local graph/Sturm/root brackets, parity lemma, link-matching/degree-2 certificate, unweighted `N_k` theorem, parity ceilings `PROVED` (or `CEILING` for named profiles); portal/separation `PROVED-CONDITIONAL` on quoted Smith identity and finite enumeration inputs; `0.539-0.5402` profile `PROOF SKETCH WITH GAPS`; weighted seam/mixed multi-sheet all-order tail, `(FC≤16)`/`S24`, growth `μ≤4.47`, actual 4D SU(2) Wilson `E`/mass gap/crossover `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
