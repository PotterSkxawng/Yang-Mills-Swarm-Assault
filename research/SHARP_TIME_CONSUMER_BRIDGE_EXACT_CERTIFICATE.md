# SHARP_TIME consumer bridge: exact finite-graph, rational-interval, and corruption-control certificate

## Summary

`SHARP_TIME` is the sharp-time / spatial-coincidence leaf of the actual-Wilson reconstruction chain. This report supplies an exact finite-graph enumeration, an exact rational/interval constant sheet, a validated machine-readable consumer card, and corruption controls for the bridge from `SHARP_TIME` to Smith `E`, the mass gap, `(H2)/H1/BP_loc`, UV-OS frontiers, and the shortest Clay chain.

All results here are finite graph logic, exact rational/interval arithmetic, conditional consumer statements on named open leaves, or carried model-class evidence. **No actual 4D SU(2) Wilson theorem or counterexample is proved; every actual-Wilson leaf remains OPEN.**

## Sharp-time construction and the required estimate

The leaf splits into two independent sub-leaves:

- `SHARP_TIME_OP`: individual sharp-time operator-valued fields on a common dense invariant domain containing the vacuum, equivalently the strong time-mollifier limit `O(δ_0⊗g)Ω = lim_{ε↓0} O(δ_{0,ε}⊗g)Ω`.
- `CONTACT_EXT`: distributional extension across equal-time spatial-coincidence diagonals (contact reconstruction; for the curvature density the conditional equal-time kernel `|x−y|^{-8}` is non-integrable, scaling degree 8 > 3, excess 5, 56 derivative contact parameters).

The estimate required to pass `E1_FRAME` to the full all-field target `WIGHTMAN_ALL` is the uniform zero-power operator-domain boundary estimate `ST-B`: for every `n`, frame/derivative list, spatial Schwartz `g_1..g_n`, and every `ψ` in a common dense invariant domain `D_0` containing the vacuum (vacuum is the special case `ψ=Ω`), constants `C_n(ψ),s_n` independent of mollifier width `ε` and exact-shooting index `N` such that
`sup_{0<ε≤1,N≥N0} ||O_1(δ_{0,ε}⊗g_1)⋯O_n(δ_{0,ε}⊗g_n)ψ_N|| ≤ C_n(ψ) ∏_i ||g_i||_{H^{s_n}}` (`ε^0`),
plus a uniform spatial-coincidence contact-extension bound and a cutoff-independent common invariant domain. Inherited OS estimates give only the worst-case ceiling `ε^{-32n}` (`ε^{-64}` at `n=2`) from `E0′` with `s=31`; this is an upper ceiling, not a forced divergence or lower bound, and slack is possible. The quantifier-swap gap `32n` is that a worst-case ceiling does not imply the `ε^0` bound. The printed reconstruction theorem is distributional on `S(R^{4n})` and explicitly disclaims both restriction across spatial coincidences and individual sharp-time operator fields. For full-dictionary covariance on full Schwartz tests, `E1_ALL = E1_CONT ∧ E1_DER`: `E1_CONT` extends covariance from compact non-coincident tests to Schwartz non-coincident tests for frame+scalar lists, and `E1_DER` adds covariance outside the frame+scalar sector; both are distinct from `SHARP_TIME`.

## Exact finite-graph enumeration

Pinned seed graphs were re-encoded independently and every minimal bundle and minimal cut rechecked for sufficiency, deletion-minimality, blocking and irredundancy:

- **Canonical graph** (41 nodes, 29 open leaves, 2 closed base, 10 derived, 16 rules, 43 edges; acyclic): bundle-size spectra / minimal-cut counts: `OS_BASE [5]/5`, `E_PLUS [1,1,1,1,3,5]/15`, `E_HYP [1,1,1,1,1,3,5]/15`, `GAP_SEED [6,6,6,6,8,10]/20`, `GAP_H2 [4]/4`, `BRIDGE_H2 [11]/11`, `E1_SCALAR [7,7,7,7,7,9,11]/21`, `WIGHTMAN_SCALAR [7,7,7,7,7,9,11]/21`, `E1_FRAME [10,10,10,10,10,12,14]/24`, `WIGHTMAN_ALL [11,11,11,11,11,13,15]/25`. `SHARP_TIME` has no premises, occurs in one rule premise (`E1_FRAME ∧ SHARP_TIME → WIGHTMAN_ALL`), has sole descendant `WIGHTMAN_ALL`, is one of its 10 singleton cuts, is absent from every bundle of the other nine targets, and closing all other 28 open leaves derives every target except `WIGHTMAN_ALL`.
- **Split graph** (44 nodes, 30 open leaves, 2 base, 12 derived, 18 rules; acyclic): `WIGHTMAN_STD` `[10,10,10,10,10,12,14]/24` (neither split leaf), `WIGHTMAN_CONTACT` `[11,11,11,11,11,13,15]/25` (`CONTACT_EXT` mandatory, `SHARP_TIME_OP` absent), `WIGHTMAN_CONTACT_OP` `[12,12,12,12,12,14,16]/26` (both mandatory). Deleting `SHARP_TIME_OP` kills only `WIGHTMAN_CONTACT_OP`; deleting `CONTACT_EXT` kills `WIGHTMAN_CONTACT` and `WIGHTMAN_CONTACT_OP` while `WIGHTMAN_STD` survives.
- **Coarse repaired graph** (35 nodes, 23 open leaves, 1 constructible base, 11 derived, 18 rules): unique bundle `B_ex` of 8 leaves and 8 singleton cuts for existence/`WIGHTMAN_ALL`/`CLAY_SU2`; `CLAY_ALL_G` 9/9; `GAP_TARGET` 7 bundles `[1,2,3,3,3,4,5]`/18 cuts with no `SHARP_TIME`; printed-accepted convention 7/7 and 8/8.
- **UV-OS frontiers** (10 conclusion rows): all 10 match the published UV-OS open frontiers; `SHARP_TIME` appears only in `WIGHTMAN_ALL`.
- **Combined Clay reading:** conjoining the gap seed with all-field `WIGHTMAN_ALL` gives 6 minimal bundles `[11,11,11,11,13,15]`/25 cuts (the direct `E_HYP` path disappears because the gap seed consumes `E_PLUS`, and `E_PLUS ⇒ E_HYP` only one-way); scalar Wightman+gap gives 6 bundles `[7,7,7,7,9,11]`/21 cuts; OS+gap gives `[6,6,6,6,8,10]`/20 cuts. Only the all-field target requires `SHARP_TIME`.
- **Covariance variants:** adding distinct covariance leaves `E1_CONT` (frame+scalar extension to Schwartz non-coincident tests) and `E1_DER` (outside frame+scalar): `E1_FRAME` 10/24; `+ E1_CONT` 11/25; `+ E1_DER` 11/25; `+ E1_CONT + E1_DER` (`E1_ALL`) 12/26; conjoined with the gap seed, `E1_DER` gives 11..15/25 and `E1_ALL` gives 12..16/26. Neither leaf derives `SHARP_TIME`. **Unsplit caveat:** the canonical single `SHARP_TIME` leaf is compound (`SHARP_TIME_OP` and `CONTACT_EXT`); its 11-leaf/25-cut count equals the contact target only by leaf count, not semantic identity.

## Exact rational/interval constants

All inequalities were decided with exact rational arithmetic; logarithms use exact alternating-series bounds and `e` uses exact Taylor bounds with geometric tails:

- Smith `E`: `D*=2/137`, `C*=1708/25`, `q*=3416/3425`, `1−q*=9/3425`, `3/274+1/274=2/137`; `log(3425/3416) ∈ (0.002631195, 0.002631196)`; `512/35072=2/137`, `1/35072<1/8192`; dyadic erratum `δ_10^max=9.8926626483e-4 > 1/8192 > δ_11^max=6.6861213784e-5`, `δ_10^max<13/5000`; exact envelope `−log q_exp > 363/50000 = (93/20000)(242/155) > 93/20000 > 29/6250 > 23/5000 > log(3425/3416)`; fallback gap `>23/(5000 ℓ0)`; majorant gap `>93/(20000 ℓ0)`.
- Wall-II: `e ∈ (2.718281828459,2.718281828460)`; `1/(32e²) ∈ (0.0042292,0.0042293) < 1/236`; `8/(625e²) ∈ (0.0017322,0.0017323) < 1/100`; `m_*^imp/m_*=625/256`, product `1/16`; `ϖ≤1/2` with equality iff `C_A≤2, Γ=1`.
- `UV_FEAS`: `R1(1/7)=15/49`, `R2(1/7)=15/64`; witness `D'=3/2, γ²=15/343` gives `D'γ²=45/686` admissible at `β=1/7` and `1/10` but failing at `1/100` (`45/686>201/10000`); maximum `γ²=10/49`.
- Contacts/kernels: unrestricted scaling-degree≤8 scalar contact count `1+3+6+10+15+21=56` (conditional on kernel class/localized equal-time kernel identification; positivity/OPE-compatible extensions may require order ≥6 terms, so 56 is a contact-class count, not a physical contact space); radial divergence `∫_ε^1 r^{-6}dr=(ε^{-5}−1)/5`; generalized-free sharp-time threshold `Δ<3/2`; log-damped curvature-density lower bound `r^{-29/5}/100` with integral `ε^{-24/5}/480 → ∞` (conditional on the printed short-distance law plus localized equal-time kernel identification).
- Model-class witness: `4R³−R(R+c)²=R(R−c)(3R+c) ≥ 0`, `R≥c=m+1/4`, checked on 30 rational samples with negative controls; `π/3>111/106>1`. This is a free-scalar model-class observation only, not actual Wilson and not a reflection-positivity violation.

## Consumer card and missing hypotheses

The validated consumer card records, for every target, bundle sizes, cut count, `SHARP_TIME` role, constant scope and missing hypotheses, preserving `row_kind = actual_wilson_leaf` and `actual_wilson_status = OPEN`:

- `SHARP_TIME` is mandatory only for `WIGHTMAN_ALL`, `WIGHTMAN_CONTACT`, `WIGHTMAN_CONTACT_OP` and (through `WIGHTMAN_ALL`) the coarse `CLAY_SU2`/`CLAY_ALL_G` bundles. It is absent from `OS_BASE`, `E_PLUS`, `E_HYP`, `GAP_SEED`, `GAP_H2`, `BRIDGE_H2`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `E1_FRAME`, `WIGHTMAN_STD`, and the quoted-external `BP_LOC` frontier.
- Constant scopes: `OS_BASE` carries none; `GAP_H2`, `BRIDGE_H2`, `BP_LOC` carry Wall-II constants only; Smith-E family targets carry the Smith-E dyadic constants.
- `BP_LOC` is a quoted external One-Cube intermediate, not a node of the canonical graph; the older `m_*` and improved diagonal `m_*^imp` are kept separate.
- Missing actual-Wilson hypotheses are named per route: OS base (`B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47` with `R47` a proof sketch with gaps), one E route (`E_HYP` explicit or six `E_PLUS` routes), `I2`, frame leaves (`SD_FRAME,WARD_FRAME,AN_FRAME`), `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`, extra `E1_DER` for dictionaries beyond frame+scalar, Wall-II leaves (`H1,H2_DIAG,DEF44_DIAG,REG_Z_AC`) plus `FB,RB` for the bridge, and `H1,H2_DIAG` for quoted `BP_LOC`.
- Errata carried: split labels (standard distributional Wightman is `WIGHTMAN_STD` with neither split leaf), separation of scalar covariance `E1_SCALAR` from reconstructing `WIGHTMAN_SCALAR`, explicit `E_HYP`, quoted classification of `BP_LOC`, correct sharp-time witness `4R³−R(R+c)²=R(R−c)(3R+c)` (the rational `1/2323240>6/13997521` is a massless E4 comparator, not the sharp-time certificate), constant-scope assignment, and context-only status of the fixed-lattice strong-coupling reflection-positivity/LSI seed.

## Reproducibility and corruption controls

A pure Python 3 standard-library checker verifies 11 pinned input SHA-256 hashes, runs the exact finite-graph enumeration, checks every bundle/cut property, runs the exact rational/interval constant sheet, validates the consumer card, and emits the machine-readable card. Result: **112 PASS / 0 FAIL**, deterministic, read-only, no network.

Corruption controls are all detected: tampered pin hash; deleted `SHARP_TIME` premise from the all-field rule (cuts drop 25→24, bundles drop `[11..]→[10..]`); spurious `SHARP_TIME` edges into gap or E targets; deleted contact extension from the contact target; swapped split roles; coarse drop of `SHARP_TIME`; unfreezing the constructible parameter node; spurious direct gap-to-Clay rule; fourteen card mutations (false proof label, wrong row kind, dropped missing hypothesis, wrong cut count, split/role edits, injected Smith-E constant into a Wall-II target, closed actual-Wilson status, forbidden edge, promotion token, dropped covariance-extension leaf, claimed forced `32n` divergence, dropped localized-kernel qualifier, vacuum-only estimate); and ten rational tamperings (wrong rate, D*, swapped dyadic values, shifted e bound, truncated contact order, wrong `R1`, infeasible parameter asserted admissible, sign negative control, wrong ratio, wrong dyadic inequality).

## Scope

Finite-graph logic and exact rational arithmetic are `PROVED` at their stated scope; consumer statements are `PROVED-CONDITIONAL` on named open leaves; the composite free-scalar witness is `COUNTEREXAMPLE` in the model class only. Actual 4D SU(2) Wilson `SHARP_TIME` (`SHARP_TIME_OP` and `CONTACT_EXT`) and every other actual-Wilson leaf, existence, mass gap and Clay remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
