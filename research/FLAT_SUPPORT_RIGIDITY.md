# Flat-support rigidity for the Wilson measure: no lift of restricted-flat phase-boundary separators

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite-volume finite-group lattice Wilson). For every nontrivial finite group `G`, side `L >= 2`, and every `beta in (0,infty)`, the Wilson measure `mu_beta` on `Lambda_L = (Z/LZ)^4` satisfies `0 < mu_beta(F) < 1` for the flat-connection set `F`; the conditional law `mu_beta(. | F)` is uniform on ALL of `F`, independent of `beta`; and its flat-sector defect is `D_full = 15 log(N_G/|G|)` with `N_G = |Hom(Z^4,G)| = #` pairwise commuting 4-tuples, satisfying `N_G >= 15|G| - 14 >= 8|G|` (equality in the second inequality iff `G = Z_2`). Hence `D_full >= 45 log 2 = 31.1916... >> 2/137 = 0.01459854...`.
  2. `PROVED` (compact connected `G = SU(2)`, finite lattice). For `L >= 2`, `F` is Haar-null (one plaquette solves one link uniquely); the Wilson density is positive, so `mu_beta(F) = 0` for every finite `beta in (0,infty)`. Hence no flat-conditional law exists at finite `beta` for SU(2).
  3. `PROVED` (dynamical crossing). For finite `G`, `D_beta(L) = 16 log Z_L(beta) - log Z_{2L}(beta)` is continuous on `[0,infty)` with `D_0 = 0` and `lim_{beta->infty} D_beta = 15 log(N_G/|G|) >= 45 log 2 > 2/137`; therefore there is `beta_c in (0,infty)` with `D_{beta_c} = 2/137`. For actual finite-group Wilson the threshold is a `beta`-dependent crossing, not the combinatorial `1027/1028` group-size boundary.
  4. `PROVED` (sharp quantitative separation). Any flat-refinement layer that satisfies `D_Omega <= 2/137` must have `N_Omega/|G| <= exp(2/2055) < 1001/1000`, hence retains less than `1001/8000 = 0.125125` of the full flat mass (`N_G >= 8|G|`) and excludes more than `6999/8000 = 0.874875` of it. For `G = C_1027` the full flat sector has `D_full = 45 log 1027 > 310.5`, versus the tuned value `D(1027) = 15 log(1028/1027) >= 0.014598541298` (ratio `> 20000`).
  5. `NO-GO`. The proposal to lift the exact restricted-flat `1027/1028` phase-boundary separator (or any proper flat-layer separator) to the actual finite-`beta` Wilson measure is invalid: for SU(2) the event `F` has probability zero; for finite `G` the Wilson flat conditional law is forced to the full flat union, never a tuned proper layer, and lies far on the wrong side of the threshold.
- **Scope.** Finite-volume lattice gauge theory on the 4-torus `Lambda_L`, `L >= 2`, finite `beta`; finite gauge groups and compact `G = SU(2)`. Nothing here is a continuum 4D SU(2) Wilson theorem, a mass-gap theorem, or a Clay claim; those remain `OPEN`.
- **Constants.** `2/137 = 0.0145985401459854`; `45 log 2 = 31.191623...`; `exp(2/2055) = 1.000973709758...`; `D(1026) = 0.0146127629677`; `D(1027) = 0.0145985412983`; `D(1028) = 0.0145843472841`; table of `N_G`: `Z2:16, Z3:81, Z4:256, V4:256, C6:1296, S3:126, D8:736, Q8:736, A4:576, 2T:5856`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, 94 PASS / 0 FAIL); companion check script in the public submission at `research/code/flat_support_rigidity_checks.py`.
- **One-line public summary.** The tuned `1027/1028` flat-layer phase boundary cannot be lifted to the actual Wilson measure: finite-`beta` SU(2) Wilson gives flat connections probability zero, and for finite groups its flat conditional law is forced to the full flat sector with defect at least `45 log 2`, far above threshold; the Wilson threshold is a dynamical `beta_c`.
- **Opening exploited.** Exact `1027/1028` restricted-flat boundary and the restricted-`Omega` flat-refinement theorem (exact `(H2)(1,1,1)`, `BP_loc(n_k,1)`, `D_Omega = 15 log(N_Omega/|G|)`, `N_G/|G| >= 8`), together with the flat-layer tower identity.
- **Ledger item moved.** `C18-L6` (kills the proposal that restricted-flat refinement separators lift to actual Wilson; bridge/consumer ledger); secondary obstruction for `C18-L2` via the `1027/1028` opening (measure-theoretic route, no Ritz/local-chart duplication). Status change: "lift flat-layer separator to Wilson" moves from an informal open hope to a proved `NO-GO`; the actual-Wilson defect is relocated to a dynamical `beta_c` problem.

---

## 1. Setting and definitions

Let `Lambda_L = (Z/LZ)^4` have `V = L^4` sites and `E = 4V` oriented links. For a finite group `G` (or compact `G = SU(2)`), a connection is `U in G^E` with product Haar measure `m_G^E`. Let `S(U) >= 0` be a gauge-invariant lattice action whose zero set is exactly the flat connections:
`F = {U in G^E : every plaquette holonomy U_p = e}`, `S(U) = 0 iff U in F`.
For finite subgroups of `SU(2)` one may use `S(U) = sum_p (1 - (1/2) tr U_p)`; for a general finite group one may use `S(U) = sum_p (1 - 1_{U_p = e})`. Both have the stated zero set and are gauge invariant. For `L >= 2` there exist non-flat configurations, so `S_max > 0`.

Define the normalized Wilson partition function and measure

`Z_beta(L) = E_{Haar} e^{-beta S(U)} in (0,1]`, `mu_beta(dU) = Z_beta(L)^{-1} e^{-beta S(U)} dHaar(U)`.

The defect associated with a torus and its side-doubling is

`D_beta(L) = 16 log Z_beta(L) - log Z_beta(2L)`.

This is the normalized partition-function form used to derive the flat-layer defect
`D_Omega = 15 log(N_Omega/|G|)` (see Section 2.2). Define the flat-conditional ("restricted-flat") law `mu_F(. ) = mu_beta(. | F)` when `mu_beta(F) > 0`.

For a finite group `G` put
`N_G = |Hom(Z^4,G)| = #{(g_1,g_2,g_3,g_4) in G^4 : g_i g_j = g_j g_i for all i,j}`.

## 2. Theorem A: finite-group Wilson flat-sector rigidity

**Theorem A.** Let `G` be a nontrivial finite group, `L >= 2`, `beta in (0,infty)`.
1. `0 < mu_beta(F) < 1`.
2. Given `F`, `mu_beta` is the uniform law on `F`, independent of `beta`.
3. The defect computed from the flat conditional law is
   `D_full = 15 log(N_G/|G|)`.
4. For every nontrivial finite `G`,
   `N_G >= 15|G| - 14 >= 8|G|`, with equality `N_G = 8|G|` iff `G = Z_2`.
   Consequently `D_full >= 15 log 8 = 45 log 2 > 2/137`.

**Proof.**
*(1)* Flatness imposes `S(U)=0`, so every `U in F` has weight `1`. Since `F` is nonempty (trivial or any flat connection), `mu_beta(F) >= |F|/|G|^E > 0`. For `L >= 2` pick a non-flat `U_0` with `S(U_0)>0`; its weight `e^{-beta S(U_0)}` is strictly below `1`, while flat configurations have weight `1`, hence `Z_beta(L) > |F|/|G|^E` and `mu_beta(F) < 1`.

*(2)* On `F`, `e^{-beta S(U)} = 1` for every `U in F`; therefore `mu_beta(U | F) = 1/|F|` for all `U in F`, for every `beta`. No `beta`-dependence remains.

*(3)* The standard flat count is `|F| = |G|^{V-1} N_G`. One way to see this: gauge transformations `G^V` act on `F`; flat connections modulo gauge correspond to diagonal-conjugation classes `[h]` of commuting 4-tuples `h in Hom(Z^4,G)`. The gauge orbit of a tuple `h` has size `|G|^V / |C_G(h)|`, and a class `[h]` contains `|G|/|C_G(h)|` tuples, so the total number of flat connections is

`|F| = sum_{[h]} |G|^V / |C_G(h)| = |G|^{V-1} sum_{[h]} (|G|/|C_G(h)|) = |G|^{V-1} sum_{[h]} |[h]| = |G|^{V-1} N_G`.

Hence `Z_beta(L) -> |F_L|/|G|^{4V} = N_G/|G|^{3V+1}` as `beta -> infty`. For the doubled side `2L` (volume `16V`) one gets `Z_beta(2L) -> N_G/|G|^{3(2L)^4+1} = N_G/|G|^{48V+1}`. Therefore

`D_beta(L) -> 16(log N_G - (3V+1) log|G|) - (log N_G - (48V+1) log|G|) = 15 log N_G - 15 log|G| = 15 log(N_G/|G|)`.

Because the conditional law is uniform on `F`, this is exactly the restricted-`Omega` defect formula `15 log(N_Omega/|G|)` for the full flat union `Omega_full` of all conjugacy classes of `Hom(Z^4,G)`, which has `N_Omega = N_G`.

*(4)* Lower bound on `N_G`. Fix `e != g in G` and let `S_g = {e,g}^4 subset G^4`. Since `{e,g}` is abelian (indeed cyclic), every tuple in `S_g` is a commuting 4-tuple, so `S_g subset Hom(Z^4,G)`; `|S_g| = 16`. For distinct `g,h != e`, the sets `S_g` and `S_h` intersect only in the all-identity tuple `{e}^4`: a tuple in `S_g \ {e}^4` has every nonidentity entry equal to `g`, while a tuple in `S_h \ {e}^4` has every nonidentity entry equal to `h`. Thus

`Hom(Z^4,G) supset {e}^4 union union_{g != e} (S_g \ {e}^4)`,
a disjoint union of size `1 + 15(|G|-1) = 15|G| - 14`.

For `|G| >= 2`, `15|G| - 14 - 8|G| = 7|G| - 14 = 7(|G|-2) >= 0`, with equality iff `|G|=2`. The unique group of order 2 is `Z_2`, for which every 4-tuple commutes and `N_G = 2^4 = 16 = 8|G|`. Finally `15 log 8 = 45 log 2 = 31.1916... > 2/137`, because `log 2 > 69/100` (certified by `exp(69/100)<2` in the checks) and `45*69/100 = 31.05 > 2/137`. QED.

**Remark A.5 (no proper layer selection).** A finite-group Wilson weight is constant on `F`, so it cannot favor a proper conjugation-invariant union `Omega subsetneq Omega_full` of flat classes. The exact `1027/1028` boundary tunes the size `N_Omega` of an externally imposed flat constraint; the Wilson conditional law fixes `N_Omega = N_G` and therefore lies at `D_full >= 45 log 2`, not near `2/137`. If `Omega` has at least two classes, the full-flat law also fails full `BP` and coarse `(H1)` (restricted-`Omega` theorem), and satisfies `BP_loc(n_k,1)`; it is the full-flat separator, never the near-threshold E-holding layer.

## 3. Theorem B: compact SU(2) Wilson has zero flat mass at finite beta

**Theorem B.** Let `G = SU(2)` (more generally any compact connected Lie group of positive dimension), `L >= 2`, and `beta in (0,infty)`. Then `F subset G^E` has Haar measure zero, the Wilson partition function `Z_beta(L)` is finite and positive, and

`mu_beta(F) = 0`.

**Proof.** Pick a plaquette `p` whose four links are distinct (possible for `L >= 2`; for `L=1` every connection is flat and the statement is vacuous). Write `E = {e} union (E \ {e})` with `e` one link of `p`, and write `U = (U_e, U_rest)`. For fixed `U_rest`, the flatness condition at `p` is a single group equation `W_p(U_e, U_rest) = identity` in `SU(2)`, linear in `U_e` (or its inverse). Solving for `U_e` expresses it uniquely as a continuous function `U_e = phi(U_rest)` (depending only on the three other links of `p` and the plaquette orientation). Hence `F subset { (phi(U_rest), U_rest) : U_rest in G^{E-1} }`. By Fubini and translation/rotation invariance of Haar measure, `Haar(F) <= integral_{G^{E-1}} m_G({phi(U_rest)}) dU_rest = 0`, since every singleton has Haar measure zero in a positive-dimensional compact group. The Wilson density `u -> Z_beta(L)^{-1} e^{-beta S(u)}` is bounded, nonnegative and absolutely continuous with respect to Haar (`0 < Z_beta(L) <= e^{beta ...} < infty`, in fact `Z_beta(L)` is bounded below by a positive constant, e.g. `e^{-beta S_max} > 0`). Therefore `mu_beta(F) = 0`. QED.

**Corollary B.1.** For finite-`beta` lattice `SU(2)` Wilson on `Lambda_L`, `mu_beta(. | F)` is undefined and no flat-restricted defect `D_Omega` can be assigned to `mu_beta`. The flat-refinement construction is a singular, externally constrained measure, not a conditional law of Wilson theory at any finite `beta`. (The `beta -> infty` limit concentrates near `F`, but every finite `beta` keeps `mu_beta(F)=0`.)

## 4. Corollary C: finite-group Wilson threshold is a dynamical beta_c, not 1027/1028

**Corollary C.** Let `G` be a nontrivial finite group and `L >= 2`. Then `D_beta(L) = 16 log Z_beta(L) - log Z_beta(2L)` is continuous on `[0,infty)`, satisfies `D_0(L) = 0`, and `D_beta(L) -> 15 log(N_G/|G|) >= 45 log 2` as `beta -> infty`. Hence for every nontrivial finite `G` there exists `beta_c in (0,infty)` with `D_{beta_c}(L) = 2/137`, and `D_beta(L) > 2/137` for all sufficiently large `beta`.

**Proof.** `Z_beta(L) = |G|^{-E} sum_U e^{-beta S(U)}` is a finite sum of exponentials, continuous and strictly decreasing in `beta` (since `S >= 0` and `S(U_0)>0` for some `U_0`), with `Z_0=1` and `lim_{beta->infty} Z_beta = |F|/|G|^E > 0`. Thus `D_beta(L)` is continuous; `D_0 = 16*0 - 0 = 0`; the limit is `15 log(N_G/|G|) > 2/137` by Theorem A(4). The intermediate value theorem gives `beta_c`. QED.

**Meaning.** The sharp `1027/1028` boundary is a statement about choosing a flat layer of size `M = n+1` for `G = C_n`. For the actual finite-group Wilson measure the flat sector has size `N_G >= 8|G|`, and when `beta` varies the normalized partition functions produce a genuine dynamical crossing. Therefore `|G| <= 1027` versus `|G| >= 1028` is not a phase boundary of the Wilson measure at fixed `beta`; using the combinatorial boundary as an actual-Wilson defect value is a category error.

## 5. Quantitative separation and the no-go statement

**Corollary D (retention bound).** In the restricted-`Omega` flat-refinement family, a layer satisfies `D_Omega = 15 log(N_Omega/|G|) <= 2/137` only if

`N_Omega/|G| <= exp(2/2055) < 1001/1000`.

Since every nontrivial finite group has `N_G/|G| >= 8`, such a layer retains at most

`N_Omega/N_G <= (1001/1000)/8 = 1001/8000 = 0.125125`

of the full flat mass and excludes at least `6999/8000 = 0.874875` of it. The exclusion is not generated by the Wilson action, which is identically zero on `F` and weights all flat configurations equally.

**Corollary E (C_1027 contrast).** For `G = C_1027`, `N_G = 1027^4`, so the full flat sector has

`D_full = 15 log(N_G/|G|) = 45 log 1027 > 45 * (10 log 2) > 310.5 >> 2/137`.

The tuned `1028`-element layer has `D(1027) = 15 log(1028/1027) >= 0.014598541298`, exceeding the threshold `2/137` by only about `1.152e-9`. The ratio `D_full / D(1027)` is `> 20000` (numerically about `21269`). Thus even for the exact group `C_1027` used to realize the razor-thin boundary, the actual Wilson flat sector sits nowhere near the boundary.

**No-go corollary (opening -> result -> ledger status change).** The opening was the exact `1027/1028` restricted-flat boundary together with the restricted-`Omega` separator theorem (`(H2)(1,1,1)`, `BP_loc(n_k,1)`, `D_Omega = 15 log(N_Omega/|G|)`, `N_G/|G| >= 8`). Result: (i) for compact `SU(2)` finite-`beta` Wilson the flat event is Haar-null, so no flat-restricted law or defect exists; (ii) for every finite group the Wilson flat conditional law is uniform on the full flat union, with `D_full >= 45 log 2 >> 2/137`, and cannot be a tuned proper layer; (iii) the actual finite-group Wilson threshold is a continuous crossing `D_{beta_c}=2/137`, not the group-order boundary. Therefore the proposed lift of the flat-refinement `1027/1028` separator to actual Wilson is **refuted as a no-go**; the bridge ledger item changes from an open hope to a proved obstruction. No Ritz, local-chart, or K=210/238 input is used.

## 6. Scope, limits, and what stays open

- Theorems A-C are exact finite-volume lattice statements. They do not construct or bound a continuum 4D `SU(2)` Yang-Mills measure, do not prove a mass gap, and do not touch the Clay problem; actual 4D `SU(2)` Wilson existence, uniqueness and mass gap remain `OPEN`.
- The positive-probability statement for finite `G` requires `L >= 2` (for `L=1` every 4D link connection is flat, so `mu_beta(F)=1`). Theorems for `L >= 2` are the relevant ones for any non-trivial torus.
- The ultraviolet/continuum `beta -> infty` limit of lattice `SU(2)` Wilson is not addressed; Corollary B.1 only says every finite-`beta` finite-volume measure has zero flat mass. The restricted-flat phase-boundary results stand as exact theorems for externally constrained flat-layer laws; what is killed is their identification with, or lift to, the actual Wilson measure.
- No claim is made that `E` is necessary/sufficient for the continuum mass gap; only the finite-volume defect normalization `D=16 log Z_L - log Z_2L` is analyzed.

## 7. Exact checks

`checks.py` is pure Python 3 stdlib, deterministic, reads no files; run `python3 checks.py`. Summary: **94 PASS / 0 FAIL**.

- **S0 exact rational boundary.** Alternating-series rational enclosures for `log(1+u)` prove `D(1026) > 2/137`, `D(1027) > 2/137` (lower margin `1.152e-9`), `D(1028) < 2/137`; rational Taylor bounds prove `1 < exp(2/2055) < 1.001`; `1027 < q=1/(exp(2/2055)-1) < 1028`; `15*(2/2055)=2/137` exactly.
- **S1 exact finite-group enumerations.** Brute-force counts of pairwise commuting 4-tuples (orders up to 24, max `24^4 = 331,776`) give `N_Z2=16, N_Z3=81, N_Z4=256, N_V4=256, N_C6=1296, N_S3=126, N_D8=736, N_Q8=736, N_A4=576, N_2T=5856`. All satisfy `N_G >= 15|G|-14`, `N_G/|G| >= 8` with equality only `Z2`, and `D_full >= 45*69/100 > 2/137`. The inherited values `S3:126, D8:736, Q8:736, 2T:5856` are independently reproduced.
- **S2 tiny-torus flat counts.** Complete enumeration on 2D tori verifies `|F|=|G|^{V-1}|Hom(Z^2,G)|`: `Z2, L=2`: `32/256`; `Z3, L=2`: `243/6561`; `4D Z2, L=1`: all `16` configurations flat. These are sanity checks of the flat-count identity; the 4D theorem is proved algebraically in Theorem A(3).
- **S3 separation and scaling.** Rational bound `exp(69/100)<2` gives `log 2 > 69/100` and `45*69/100=31.05 > 2/137` (ratio `2126.9`); retention bound `1001/8000` and exclusion `6999/8000`; `C_1027` separation `>20000`; exact identity `16(3L^4+1)-(3(2L)^4+1)=15` for `L=2,3,4,8,16,32`; `D(0)=0` and the `beta=infty` limit.
- **S4 structural witnesses.** For every tested nontrivial `G`, `(e,e,e,e)` and `(g,e,e,e)` are distinct conjugacy classes of `Hom(Z^4,G)`, so the full flat union contains at least two classes (hence full `BP` and `(H1)` fail while `BP_loc` holds by the restricted-`Omega` theorem).

## 8. Final label ledger

- `PROVED`: Theorem A (finite-group flat conditional = uniform full flat, `D_full = 15 log(N_G/|G|) >= 45 log 2`); Theorem B (compact `SU(2)` finite-`beta` `mu_beta(F)=0`); Corollary C (continuous `beta_c` crossing); Corollary D (retention bound); exact arithmetic and finite-group counts in `checks.py` (94/94 PASS).
- `PROVED` (inherited, reused): exact `1027/1028` restricted-flat boundary `D(n)=15 log(1+1/n)` and crossing `D(1027)>2/137>D(1028)`; restricted-`Omega` flat-refinement theorem (`(H2)(1,1,1)`, `BP_loc(n_k,1)`, `D_Omega=15 log(N_Omega/|G|)`, `N_G/|G|>=8`); flat-layer tower identity.
- `NO-GO` / `COUNTEREXAMPLE` to the lift proposal: no finite-`beta` Wilson flat-restricted separator exists for `SU(2)`; for finite `G` the Wilson flat conditional law is forced to the full flat union, separated from the tuned boundary by at least `45 log 2` vs `2/137` and excluding `>87.4875%` of flat mass.
- `OPEN`: actual continuum 4D `SU(2)` Wilson existence, uniqueness, mass gap, and Clay problem; the dynamical `beta_c` value for any specific finite group; whether a genuinely different (non-flat-restricted) Wilson argument can reach `E`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
