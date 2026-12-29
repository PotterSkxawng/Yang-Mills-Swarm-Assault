# SU(2) non-Abelian Griffiths and beta-monotonicity counterexample on the 4D lattice via an embedded Möbius-band Wilson loop

## Integrator card

- **Exact claims / labels:**
  1. **Geometry of the witness loop `C_2` - `PROVED` (exact finite integer arithmetic; exhaustive computation).** The explicit 16-plaquette set `Sigma_2` in `Z^3 ⊂ Z^4` is a connected embedded non-orientable Möbius band (`chi = V - E + F = 32 - 48 + 16 = 0`, edge multiplicities `{1:32, 2:16}`); its `Z_2` boundary `C_2` is a single simple embedded 32-link closed loop (32 distinct vertices, degree 2, connected). Inside the box `B_2 = [-1,3] × [-1,2] × [0,2]` (98 plaquettes, 24 unit cubes), exact `F_2` chain-complex ranks `rank d_2 = 74`, `rank d_3 = 24` give `H_2(B_2;Z_2) = 0`, so every filling of `C_2` is `Sigma_2 + d_3 q`; exhaustive enumeration of all `2^24 = 16,777,216` cube subsets gives minimum `Z_2` area **16**, exactly **4** minimal fillings, all four non-orientable Möbius bands sharing a 9-plaquette core `Q_2`. Coordinate-clamp retraction proves the same minimal-surface classification on every periodic 4D torus `M >= 24` and on `Z^4`.
  2. **Exact SU(2) Haar integrals and leading strong-coupling coefficient - `PROVED` (exact rational arithmetic).** Each of the four minimal Möbius bands has exact character integral
     `I(S) = ∫ u(U_{C_2}) ∏_{P∈S} u(U_P) dU = -2^{-33} = -1/8,589,934,592`.
     Consequently, for `u(U) = (1/2) Tr U` and Wilson action `S = Σ_P β_P u(U_P)`, the multi-coupling expansion of the fundamental Wilson loop on any torus `M >= 24` satisfies
     `E[u(U_{C_2})] = -2^{-33} Σ_{S∈{Sigma^{(1)},...,Sigma^{(4)}}} ∏_{P∈S} β_P + O(||β||^{17})`.
     At uniform coupling: **`E[u(U_{C_2})] = -2^{-31} β^{16} + O(β^{17})`**, i.e. `[β^{16}] = -2^{-31} = -1/2,147,483,648 = -4.656612873077393×10^{-10}`.
     For any plaquette `Q` in the 9-plaquette core `Q_2`: **`Cov_β(u(U_{C_2}), u(U_Q)) = ∂_{β_Q} E[u(U_{C_2})] = -2^{-31} β^{15} + O(β^{16})`**; the uniform coupling derivative is **`d/dβ E[u(U_{C_2})] = -2^{-27} β^{15} + O(β^{16})`**. Leading-term positivity controls: single plaquette integral `+1/4`; oriented `1×2` rectangle integral `+1/16`; reversing any trace or the loop leaves the Möbius integral `-2^{-33}` invariant.
  3. **Finite-torus SU(2) counterexample - `PROVED` (leading exact coefficients + analyticity at `β=0`); `COUNTEREXAMPLE` to Griffiths I, Griffiths II and beta-monotonicity.** On every periodic 4D torus `(Z/MZ)^4` with `M >= 24`, there exists `ε_M > 0` such that for all `0 < β < ε_M` simultaneously:
     (i) `E_β[u(U_{C_2})] < 0` (Griffiths I fails for a simple embedded fundamental Wilson loop);
     (ii) `Cov_β(u(U_{C_2}), u(U_Q)) < 0` for every `Q ∈ Q_2` (Griffiths II fails);
     (iii) `d/dβ E_β[u(U_{C_2})] < 0` (beta-monotonicity fails).
     Proof of existence of `ε_M`: on a finite lattice `Z(β)` and `N(β)` are entire functions of `β` with `Z(0)=1`, hence `E = N/Z` is analytic in a disk around `0`; the displayed exact leading coefficients are nonzero with the stated signs. No explicit numerical `ε_M` is asserted here; the external explicit bound `β <= 10^{-43}` (paper cited below) is **not** independently audited. Finite-volume only; no infinite-volume Gibbs-state, continuum, mass-gap, or Clay claim.
  4. **C09-L4/L7 positivity scope clarification - `PROVED` / `COUNTEREXAMPLE` to an open-loop positivity reading.** The closed-sheet partition-function gas of prior C09 reports remains positive-term (`w_0(K) > 0`, `L(kvec) > 0` for closed sheet cycles). However, the **Wilson-loop expectation's surface expansion is signed**: the minimal non-orientable Möbius sheets carry exact negative weight `-2^{-33}` each, giving `-2 a^{16} + O(a^{17})` with `a = I_2/I_1 = β/4 + O(β^3)`. Any blanket claim that SU(2) strong-coupling Wilson-loop sheet weights/expectations are nonnegative is refuted. The negative sign arises from the pseudoreal Frobenius-Schur indicator `ν_2(1/2) = -1`; on `Sigma_2` it appears with **only degree-2 link incidences** (16 interior rungs + 32 boundary links), requiring no degree-3/4/6 seam link.
  5. **Line-lock guard - `PROVED` (source audit).** No proof step in the C09/earlier working reports C09 reports uses non-Abelian Griffiths I/II or SU(2) beta-monotonicity; the only Griffiths/GKS use in the audited earlier working reports/report material is restricted to ferromagnetic `Z_2` gauge theory (`earlier report` Lemma 3.2), which is unaffected. The guard is now sharpened: non-Abelian Griffiths/β-monotonicity is false for 4D SU(2) fundamental Wilson loops at small strong coupling on finite tori `M >= 24`.
  6. **Open:** explicit certified `ε_M` via a self-contained remainder bound; infinite-volume Gibbs state / uniqueness; behavior at moderate or crossover coupling (`0.539-2.2`); actual 4D SU(2) Wilson weak-coupling mass gap, continuum and Clay.
- **Scope:** fixed-coupling 4D SU(2) pure Wilson lattice gauge theory on periodic tori `M >= 24` (and the equivalent `Z^4` minimal-surface classification), strong-coupling Taylor expansion at `β -> 0+`. Not a crossover, weak-coupling, infinite-volume, or Clay theorem. The C09 local-method ceiling `<= 2.1449402492 < 2.2` and the C09 finite-shell constants are unchanged.
- **Constants:** `|C_2| = 32` links; `|Sigma_2| = 16` plaquettes; core `|Q_2| = 9`; box `B_2` 98 plaquettes / 24 cubes / `2^24` subsets; `I(S) = -2^{-33}`; `[β^{16}]E[u(U_{C_2})] = -2^{-31}`; core covariance `[β^{15}] = -2^{-31}`; uniform derivative `[β^{15}] = -2^{-27}`; controls `+1/4`, `+1/16`.
- **Files:** `checks.py` (pure Python 3 stdlib, exact `int`/`Fraction`, no external code), `checks.log`, `run.out`, `checks_summary.json`, `certificate.json`, `REPORT.md`; external coordinate source archived as `refs/eriksson.pdf` / `refs/eriksson.txt` (CC-BY-4.0, cite-only; no code copied). Current run: **SUMMARY PASS=43 FAIL=0**, ~19.5 s (Python 3.12; a 3.9-compatible popcount fallback is included).
- **One-line public summary:** An explicit 32-link simple embedded Wilson loop on the 4D SU(2) lattice has negative leading strong-coupling coefficient `-2^{-31} β^{16}`, realized by four minimal non-orientable Möbius-band surfaces of area 16 with exact character integral `-2^{-33}` each; this disproves SU(2) Griffiths I/II and beta-monotonicity on periodic tori `M >= 24` at sufficiently small `β > 0` and shows that open Wilson-loop surface expansions are signed even at degree-2 links.
- **Opening exploited:** the unoccupied "Nonabelian Griffiths/beta-monotonicity guard and SU(2) extension test" attack of the report C09 scout (C09-L2/L4/L7; recommended for the wildcard slot); Tanaka's SU(3) 62-link loop (`Hexagon 2612.04204v1`) as the SU(3) guard; Eriksson's explicit embedded lattice Möbius-band construction (`AIRR ARR-2026-1F8QB3DZFZ8HEVF9 v1`, CC-BY-4.0) as a cite-only coordinate lead; the earlier report/earlier report negative SU(2) seam-tensor obstruction. The geometry, chain ranks, exhaustive minimal-filling census, and all SU(2) Haar integrals were independently recomputed from scratch here.
- **Ledger item moved:** **C09-L2 / C09-L4 / C09-L7** positivity guard: the SU(2) extension question is closed positively with an explicit finite-torus counterexample (Griffiths I, Griffiths II and beta-monotonicity all fail at small `β>0`); C09-L4's positive-term statement is sharpened to closed-sheet components, with open Wilson-loop surface weights demonstrated negative (`-2^{-33}` per minimal Möbius band) even without seam links. No change to C09-L2's `0.539-0.60` profile/local-method constants or to C09-L1/L3/C09-L5/crossover.

---

## 1. Setting and conventions

Let `Λ_M = (Z/MZ)^4` be the 4D periodic hypercubic torus and `U_l ∈ SU(2)` the link variables with normalized Haar measure `dU_l`. For a unit plaquette `P` and `u(U) := (1/2) Re Tr U = (1/2) Tr U` (the trace of an SU(2) matrix is real), the pure Wilson action is

`S_Λ(U; β) = Σ_{P∈P_Λ} β_P u(U_P)`,  `E_β[F] = (1/Z) ∫ F(U) e^{S_Λ(U;β)} ∏_l dU_l`.

For a closed loop `C`, `u(U_C) = (1/2) Tr ∏_{l∈C} U_l^{±1}` is the normalised fundamental Wilson loop. The inequalities under test are

- **(Griffiths I)** `E_β[u(U_C)] ≥ 0`;
- **(Griffiths II)** `Cov_β(u(U_C), u(U_Q)) = ∂_{β_Q} E_β[u(U_C)] ≥ 0` for every plaquette `Q`;
- **(beta-monotonicity)** `d/dβ E_β[u(U_C)] ≥ 0` at uniform coupling.

For `SU(2)`, Peter-Weyl gives `∫ u(U) χ_j(U) dU` proportional to `I_{2j+1}(β)/I_1(β)`; in particular the single-plaquette expectation is `I_2(β)/I_1(β) = β/4 - β^3/96 + ...`. We write `a(β) := I_2(β)/I_1(β) = β/4 + O(β^3)`.

## 2. The witness loop `C_2` and its minimal Möbius fillings (`PROVED`)

Represent a vertex of `Z^3 ⊂ Z^4` by `(x,y,z)`. A unit plaquette `(x,y,z; μ,ν)` (`0 ≤ μ < ν ≤ 2`) is the unit square with vertices `p, p+e_μ, p+e_μ+e_ν, p+e_ν`. The 16 plaquettes of `Sigma_2` are

```
(0,0,0;0,1), (1,0,0;0,1), (2,0,0;0,1), (2,1,0;0,1),
(2,2,0;0,2), (2,2,1;0,2), (1,2,1;0,2), (0,2,1;0,2),
(-1,2,1;0,2), (-1,1,1;1,2), (-1,0,1;1,2), (-1,-1,1;1,2),
(-1,-1,1;0,2), (0,-1,1;1,2), (0,0,1;1,2), (0,0,0;1,2).
```

Exact recomputation (`checks.py`, Section A) verifies:

- `Sigma_2` is connected; its undirected edge multiplicities are exactly `{1: 32, 2: 16}`; it has `V = 32` vertices, `E = 48` edges, `F = 16` faces, so `χ = 0`; edge-consistent orientation propagation around its dual graph returns a contradiction, so `Sigma_2` is **non-orientable** (a lattice Möbius band).
- Its `Z_2` boundary `C_2` consists of 32 edges forming one simple closed loop: 32 distinct vertices, every vertex degree 2, connected; it lies tightly in `B_2 = [-1,3] × [-1,2] × [0,2]`.
- Toggling the `k = 0,1,2,3` consecutive unit cubes `(-1, y, 1)` with `-1 ≤ y ≤ k-2` (symmetric difference of their six faces with `Sigma_2`) produces four distinct 16-plaquette fillings of `C_2`; each is again a connected embedded non-orientable Möbius band with edge multiplicities `{1:32, 2:16}`. Their intersection is the 9-plaquette core `Q_2 = { (0,0,0;0,1), (1,0,0;0,1), (2,0,0;0,1), (2,1,0;0,1), (2,2,0;0,2), (2,2,1;0,2), (1,2,1;0,2), (0,2,1;0,2), (0,0,0;1,2) }`.

**Exhaustive minimal-area census in `B_2`.** `B_2` contains 98 plaquettes and 24 unit cubes. Over `F_2`, the boundary matrices of the cubical chain complex of `B_2` have exact ranks `rank d_2 = 74` and `rank d_3 = 24`; hence `dim ker d_2 = 98 - 74 = 24 = rank d_3`, i.e. `H_2(B_2;Z_2) = 0`, and every `Z_2` filling of `C_2` in `B_2` is uniquely `Sigma_2 + d_3 q` for a subset `q` of the 24 cubes. Gray-code enumeration of all `2^24 = 16,777,216` subsets `q` (`checks.py`, Section B, bitmask popcount) yields exactly:

- minimum area `|Sigma_2 + d_3 q| = 16`;
- exactly `4` fillings of area 16, and they are exactly the four toggled Möbius bands above (no other area-16 filling).

**Box confinement and torus extension (`PROVED`, coordinate-clamp retraction).** Let `B = [x_0,x_1] × [y_0,y_1] × [z_0,z_1] × {0}^{d-3}` and define the vertex map `ρ` clamping each of the first three coordinates to its interval and setting the remaining coordinates to `0`. Since `ρ` is coordinatewise 1-Lipschitz and maps adjacent vertices to either the same or adjacent vertices, it induces a cellular chain map `ρ_*` on `Z_2` (and integral) chains. For every unit plaquette `P`, `ρ_*(P)` is either `0` or a single unit plaquette in `B` (a square's image is a product of two point/unit intervals); this was also checked on all 504 plaquettes of a finite halo around `B_2`. Since `C_2 ⊂ B_2` and `ρ|_{B_2} = id`, `∂ρ_*(S) = ρ_*(∂S) = C_2`. If a filling `S` of `C_2` of area `≤ 16` leaves `B_2`, then the extreme-hyperplane argument forces `S` to contain a plaquette perpendicular to an outermost coordinate hyperplane outside `B_2`; that plaquette collapses to `0` under `ρ`, so `|ρ_*(S)| < |S| ≤ 16`, contradicting the certified minimum area 16 inside `B_2`. Thus every filling of `C_2` of area `≤ 16` in `Z^4` lies in `B_2` and is one of the four Möbius bands. On the torus `Λ_M` with `M ≥ 24`, let `K` be the connected component of a filling `S` of area `≤16` that contains `C_2`; `∂K = C_2` and `K` spans at most `diam∞(C_2) + |K| ≤ 4 + 16 = 20 < 24` hyperplanes along each coordinate, so one untouched hyperplane per direction cuts the torus open and lifts `K` isometrically to `Z^4`; the preceding argument confines `K` to `B_2`, and `S = K` (any extra closed component would raise the area above 16). Hence on every periodic torus `M ≥ 24` the fillings of `C_2` of area `≤16` are exactly the same four Möbius bands.

## 3. Strong-coupling parity support lemma (`PROVED`)

Expand `e^{βH}`, `H = Σ_P u(U_P)`, in the numerator `N_C(β) = ∫ u(U_C) e^{βH} dU`. A term indexed by a multiset of plaquette multiplicities `(m_P)` contributes

`∫ u(U_C) ∏_P u(U_P)^{m_P} dU`.

At every link, the integrand is a product of `k_l` copies of the fundamental matrix and its dual; since `SU(2)` has no invariant tensor of odd rank, the Haar integral vanishes unless `k_l` is even at every link. Modulo 2 this condition says

`∂_{Z_2} S_odd = C`,  `S_odd := { P : m_P is odd }`.

Therefore `Σ_P m_P ≥ |S_odd| ≥ 16` by the area-16 minimal-surface census. Equality holds iff every `m_P ∈ {0,1}` and `S_odd` is one of the four minimal Möbius bands. Consequently `N_C(β)` has no terms of degree `< 16`, and its degree-16 coefficient is

`[β^{16}] N_C(β) = Σ_{S ∈ {Σ^{(1)},...,Σ^{(4)}}} I(S)`,  `I(S) := ∫ u(U_C) ∏_{P∈S} u(U_P) dU`.

(At degree 16, the multinomial weight of 16 distinct plaquettes in `H^{16}/16!` is 1.)

## 4. Exact SU(2) Haar integrals (`PROVED`)

The exact fundamental SU(2) Haar contractions used are

`∫_{SU(2)} U_{ab} U_{cd} dU = (1/2) ε_{ac} ε_{bd}`,  `∫_{SU(2)} U_{ab} U^†_{cd} dU = (1/2) δ_{ad} δ_{bc}`

(with `U = [[a,b],[-b*,a*]]`, `|a|^2+|b|^2=1` uniform on `S^3`; e.g. `∫ U_{11}U_{22} = ∫ |a|^2 = 1/2`, `∫ U_{12}U_{21} = -∫ |b|^2 = -1/2`, `∫ U_{11}U_{11} = ∫ a^2 = 0`). Each trace `u(U_T) = (1/2) Tr(...)` contributes a factor `1/2`; each link carrying two trace occurrences contributes a factor `1/2` from its contraction. For a minimal Möbius band `S`, there are `17` traces (16 plaquettes + the loop) and `48` distinct links (32 boundary links + 16 rungs), so the integral equals `2^{-65}` times an exact integer index-diagram evaluation.

`checks.py` (Section C) evaluates the resulting 96-variable `δ/ε` index diagram exactly by decomposing it into 32 closed index cycles (each of value `±2`), without floating point. For each of the four minimal surfaces it obtains the same exact value:

`I(S) = -2^{-33} = -1/8,589,934,592`.

Sanity controls in the same script: a single plaquette and its boundary loop give `∫ u_C u_P = +1/4`; an oriented `1×2` rectangle gives `+1/16`; reversing any plaquette trace or the external loop orientation leaves `I(S)` invariant; corrupting the plaquette multiset changes the integral. In the natural character variable `a = I_2/I_1`, each Möbius band contributes `-(1/2) a^{16} + O(a^{17})`, and the four bands sum to `-2 a^{16} + ...`, in agreement with the exact closed-form Möbius-band law `E[u_{∂M_m}] = -(1/2) a^m` (derived via the quaternion identity `∫_{SU(2)} u(U A U B) dU = -(1/2) u(A^{-1}B)`; our calculation independently verifies its `m=16` lattice instance).

## 5. Leading coefficients and finite-torus counterexample (`PROVED`)

For any periodic torus `Λ_M` with `M ≥ 24`, combine Sections 2-4:

`[β^{16}] N_C(β) = 4 · (-2^{-33}) = -2^{-31}`.

At uniform coupling, `E[u(U_C)] = N_C/Z`, and `Z(0)=1`, `N_C` starts at order `β^{16}`; hence

`E[u(U_{C_2})] = -2^{-31} β^{16} + O(β^{17})`  (`β -> 0`).

More generally, writing the multi-coupling leading polynomial explicitly,

`E[u(U_{C_2})] = -2^{-33} Σ_{S∈{Σ^{(1)},...,Σ^{(4)}}} ∏_{P∈S} β_P + O(||β||^{17})`.

For any plaquette `Q ∈ Q_2`, all four minimal surfaces contain `Q`, so differentiating with respect to `β_Q` gives

`Cov_β(u(U_{C_2}), u(U_Q)) = ∂_{β_Q} E[u(U_{C_2})] = -2^{-31} β^{15} + O(β^{16})`.

The uniform coupling derivative is `Σ_Q ∂_{β_Q} E = 16 · (-2^{-31}) β^{15} + O(β^{16}) = -2^{-27} β^{15} + O(β^{16})`. (For any `Q` lying in at least one minimal surface, the leading coefficient is `-m_Q 2^{-33} β^{15} < 0`, with `m_Q ∈ {1,2,3,4}` the number of minimal surfaces containing `Q`; the core is the case `m_Q = 4`.)

**Analyticity step.** On a finite torus `Λ_M` (finitely many links), `Z(β) = ∫ e^{βH}` and `N_C(β) = ∫ u(U_C) e^{βH}` are entire functions of `β` because `H` is bounded and the integration domain is compact; `Z(0)=1 ≠ 0`. Therefore `E(β) = N_C(β)/Z(β)` and its `β`-derivatives are analytic in a disk `|β| < r_M`. A nonzero leading Taylor coefficient with negative sign dominates in a punctured neighbourhood of `0`: for all sufficiently small real `β > 0`, `E[u(U_{C_2})] < 0`, `Cov(u(U_{C_2}), u(U_Q)) < 0` for all `Q ∈ Q_2`, and `d/dβ E[u(U_{C_2})] < 0`. This proves the finite-torus counterexample in claim 3 of the Integrator card. It is a counterexample to the claimed "for all `β > 0`" inequalities; no statement is made about moderate/crossover `β`, and no explicit `ε_M` is extracted here.

## 6. Relation to the campaign ledger and external claims

- **C09-L2 (local positivity ceiling).** Unchanged: the 78-cube local criterion ceiling `<= 2.1449402492 < 2.2`, the formal profile ceiling `[0.55615,0.557]`, and the `0.539-0.60` local/profile constants stand. What changes is the positivity guard: no SU(2) argument in C09 may import non-Abelian Griffiths I/II or `β`-monotonicity outside the abelian/`Z_2`/exact-reflection-positive planar classes. The failure here occurs at `β -> 0+` on finite tori and therefore is far inside the strong-coupling region where C09's sheet-polymer framework operates.
- **C09-L4 / C09-L7 (representations and positivity).** Prior reports correctly prove positive local loop-gas/FK obstruction at the seam tensor (`(1/3,1/3,-1/6,-1/6)`, `6j = -1/3`) and establish a positive-term closed-sheet partition-function gas. Our exact calculation adds the global counterpart: for an open Wilson-loop boundary, the signed surface expansion includes non-orientable Möbius sheets with exact negative weight `-2^{-33}` per minimal band, yielding `E[u(U_{C_2})] = -2 a^{16} + ...`. Thus "positive-term" must be read as applying to closed sheet components / the partition function, not to Wilson-loop expectations with boundary. Notably this negative sign occurs with only degree-2 link incidences; no degree-3/4/6 seam link is needed. The sign is the pseudoreal Frobenius-Schur factor `ν_2(1/2) = -1` (`(1/3)§2` below).
- **C09-L1 / C09-L3.** No change: the weighted seam/mixed-`k` tail, `F=18` caps and the corrected 0.55615 conditional witness are untouched. The witness loop lives at `β` much smaller than `0.539`.
- **External claims audit.** The explicit coordinates of `Σ_2` and the statement of the Möbius-band law are taken from L. Eriksson, *Topological Disproof of Non-Abelian Griffiths Inequalities in 3D and 4D SU(2) and Sp(N) Lattice Yang-Mills Theory*, AIRR `ARR-2026-1F8QB3DZFZ8HEVF9` v1 (2026-12-09, CC-BY-4.0, URL `https://airr.science/papers/ARR-2026-1F8QB3DZFZ8HEVF9/versions/v1/`), cited as an external lead; no external code was copied or executed. We independently re-derived and machine-checked: the 32-link simple-loop geometry, the four minimal fillings of area 16, the exact Haar integrals `-2^{-33}`, and the leading coefficients `-2^{-31}`, `-2^{-27}`. We did **not** audit the paper's non-asymptotic Kotecky-Preiss remainder constants (`β <= 10^{-39}` in `d=3`, `β <= 10^{-43}` in `d=4`), its infinite-volume Gibbs-state uniqueness claim, its large-`β` free-energy floor, or its Lean 4 artifact. The SU(3) Tanaka loop (`Hexagon 2612.04204v1`, 62 links, leading `-β^{56}/(9·18^{56})`) remains an external line-locked comparator; our SU(2) witness is smaller and lower-order (`β^{16}`).

## 7. Line-lock guard audit

`grep` over the C09/earlier working reports C09 reports and report C09 claims finds no proof step that invokes non-Abelian Griffiths I/II, Kelly-Sherman, Ginibre, or `β`-monotonicity for SU(2). The only relevant prior use in the audited report material is `earlier report` Lemma 3.2, restricted to ferromagnetic `Z_2` lattice gauge theory; that use is valid and unaffected by this SU(2) counterexample. Recorded guard: any future C09/C10/C11 argument may cite Griffiths inequalities only for abelian/`Z_2` or exact cone/reflection-positive planar settings; SU(2) fundamental loop positivity/monotonicity must not be assumed on `Z^4` or tori `M >= 24`.

## 8. Reproduction and file map

Run `python3 checks.py` from this report's directory (pure Python 3 standard library; tested with Python 3.12 and compatible with 3.9 via a 16-bit popcount table). It prints the PASS/FAIL log, writes `checks.log`, `checks_summary.json` and `certificate.json`, and takes about 20 s (dominated by the `2^24` Gray-code exhaustion in `B_2`). Current result: **SUMMARY PASS=43 FAIL=0**.

- Section A: `Sigma_2`/`C_2` geometry, orientability, four toggled Möbius bands, core `Q_2`.
- Section B: `B_2` chain-complex ranks `rank d_2=74`, `rank d_3=24` (`H_2=0`), exhaustive `2^24` cube-subset census (`min_area=16`, `min_count=4`), clamp halo test (504 plaquettes), orientability sanity checks.
- Section C: exact SU(2) Haar-integral evaluator (96-variable `δ/ε` cycle contraction), controls (`+1/4`, `+1/16`), four Möbius integrals `-2^{-33}`, sum `-2^{-31}`, orientation/corruption controls, derivative coefficients.
- Section D: scope records (SU(3) Tanaka constant line-locked externally; SU(2) leading coefficient derived here).

**Final labels:** `PROVED` - exact finite geometry/minimal-filling census, exact SU(2) Haar integrals `I(S)=-2^{-33}`, exact leading coefficients `[β^{16}]E[u(U_{C_2})]=-2^{-31}`, `[β^{15}]∂_{β_Q}E=-2^{-31}` (`Q∈Q_2`), `[β^{15}]dE/dβ=-2^{-27}`, analyticity-at-`β=0` existence of `ε_M>0`, and the C09 line-lock audit. `COUNTEREXAMPLE` - to SU(2) Griffiths I, Griffiths II and `β`-monotonicity on periodic tori `M >= 24` for `0<β<ε_M`; to any open-loop positive-term reading of the SU(2) strong-coupling sheet expansion. `OPEN` - explicit certified numeric `ε_M`, infinite-volume Gibbs state, moderate/crossover `β`, actual 4D SU(2) Wilson weak-coupling mass gap, continuum and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
