# report (C08 P4) - Cubical seam-tree spin-network factorization, exact cycle amplitudes, and shortest constructive-RG chain

**Slot:** report (Campaign C08, Proof/Breach 4 - synthesis) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement about actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, and the mass gap remains `OPEN`; no a Clay-level result/a candidate result/Clay claim is made.

---

## 0. Verdict at a glance

1. **New exact theorem (`PROVED`): seam-tree cube factorization.** Let `{c}` be a finite family of unit 3-cubes in `Z^4` whose pairwise intersections are contained in edges (no shared faces), let `S` be the union of their six faces, and let the seam graph (cubes adjacent when they share an edge) be a tree. If every cube `c` carries one common twice-spin `k_c≥1` on all six faces (equivalently its face-adjacency graph minus its seam edges is connected, which holds in particular for all leaves), then the exact SU(2) spin-network amplitude factorizes:
   `Amp_S({k_c}) = ∏_c (k_c+1)^{-4} > 0`.
   Proof by leaf peeling: a leaf cube has one marked edge; its cut-boundary tensor lies in `End(V_{k})`, is invariant under conjugation, hence equals `c_k I` by Schur (`dim Inv(V_k⊗V_k^*)=1`); closing the edge gives `(1/(k+1))Tr(c_k I)=c_k=(k+1)^{-4}` (single-cube amplitude), and gluing lower-order exact index contraction replaces the shared degree-4 link by the degree-2 closure with the same kernel and the factor `c_k`, so induction removes leaves. This proves a genuine all-spin positivity class on lattice-embeddable supports (seam trees of arbitrary size), extending the single-cube/chain observations to arbitrary tree geometries.

2. **Exact cyclic seam networks (`PROVED` finite exact): cycles also factorize in all computed cases.** Exact `Fraction` amplitudes (all link degrees 2 or 4):
   - 3-cube **triangle** (three cubes pairwise sharing one distinct edge each; 18 faces, 3 seams, stats `{2:30, 4:3}`): `Amp(1,1,1)=1/4096=16^{-3}`; mixed `Amp(1,1,2)=1/20736=(2^4·2^4·3^4)^{-1}`.
   - 4-cube **tetrahedron** `K_4` (six seams; 24 faces, stats `{2:36, 4:6}`): `Amp(1,1,1,1)=1/65536=16^{-4}`; mixed `Amp(1,1,1,2)=1/331776=(16^3·81)^{-1}`.
   - Two-seam central cube with **opposite / skew / parallel** seam-edge pairs (18 faces, `{2:32, 4:2}`): each `Amp(1,1,1)=1/4096`.
   All equal `∏_c(k_c+1)^{-4}`, i.e. the edge-glued factorization persists around cycles in every case tested. General cycle proof (`cube with ≥2 seams has rank-one boundary tensor`) is left `OPEN`; the finite cycle computations are `PROVED`.

3. **Boundary of the class / no overclaim.** Face-sharing cube clusters are *not* seam-tree edge complexes: the `2×1×1` face-box (10 faces, all degree 2) has `Amp(1,1)=1/256` and mixed `Amp(1,2)=0`; the `2×2×1` box (16 faces) has `1/16384 ≠ 16^{-4}` (`COUNTEREXAMPLE`, independently report, to the naive `16^{-#cubes}` extrapolation). All checked lattice-embeddable amplitudes remain positive; the only negative amplitude remains the non-lattice-embeddable abstract 4-plaquette support `Amp=-1/8` (recomputed here). Global `I(A)≥0` for every connected lattice-embeddable support, general multi-seam cube tensors, odd-degree-link supports, and the all-spin full activity remain `OPEN`.

4. **Shortest rigorous constructive-RG chain after report audit (`PROVED-CONDITIONAL` on standard KP/Ursell; actual Wilson `OPEN`).**
   `(REF)_KP(a,θ_0) + (CF)_SN_fixed-basis(a,θ_W) ⇒ (UCA*) ⇒ E ⇒ (B_*) ⇒ Smith gap`,
   with repaired hypotheses: (i) **fixed orthonormal recoupling basis** or basis-independent norm for absolute-value `(CF)_SN` (report: same seam tensor has absolute coefficient sums `4/3` vs `1`); (ii) **composite budget** `θ_0+θ_W+θ_0θ_W≤η≤a/4` (report `u=v=9/200` counterexample to linear-only budget); (iii) **one fixed translation-invariant compatible activity family** on both `n_0,2n_0` tori with `n_0≥n_0^{crit}` inside the existential order; wrapping constant `32 C n_0^4 e^{-c a n_0}` universally (sharper `17` only if `e^{-c a n_0}≤1/16`); (iv) no equivalence `(UCA*)⇒(CF)_SN`: report's finite-group `Z_7` counterexample `f_±=1±(1/20)h` (`COUNTEREXAMPLE` in model class) refutes report D7's `⇔`; keep only one-way plus `(REF)_KP`. Literal `(UCA)` without common family fails by `D=16n_0^4 log(1.01)>2.5472>2/137` (`COUNTEREXAMPLE`, inherited).

5. **Terminal landing `(CB0)/(CB1)` status.** `(CB0)_X` at scaled boxes equals the fine one-box bound; exact one-step 4D coarse marginal is non-Wilson at `β^8` (`a_1=β^4/128−β^6/768+β^8/1536+…`, `a_2=β^8/110592+…`, `a_2^{exact}/a_2^{Wilson}=8/27`, mismatch `19β^8/884736`); `(CB1)` needs an exact non-Wilson reference and summed free-energy errors `≤1/4097`. The `X_T`/`ψ_T` thresholds are not interchangeable at any finite rank: `X_T≤1/8192 ⇒ ψ_T≤1/4097` fails for every finite rank (report; rank-2 rational margin `50311169/1125899856515072>0`), sharp repairs are `X_T≤1/8194⇒ψ_T≤1/4097` or direct `ψ_T` bound. No proved strong-coupling/KP class reaches the crossover `β_eff≈1-2.2` (frontier `β≤0.3626`/`0.3633`, separation `≥2.75×`). Actual 4D Wilson `(CB0)/(CB1)` `OPEN`.

---

## 1. Seam-tree factorization: proof

**Setting.** Each cube boundary face carries the spin-`k/2` character; each cube link contributes the Haar integral of the product of incident representation matrices (degree 2 for an unshared edge, degree 4 for a seam edge). The closed single-cube amplitude with uniform label `k` is `d^{-4}`, `d=k+1` (exact: evaluator gives `1/16` at `k=1`, `1/81` at `k=2`; degree-2 links force uniform spin along the cube).

**Lemma 1 (one-seam cut tensor; `PROVED`).** Cut one cube along one edge. The cube with its remaining 11 edges contracted is a tensor `M` in `End(V_k)` (two strands from the two faces incident to the cut edge; all unmarked links are degree 2, so their Haar integrals are `(1/d)δ⊗δ` contractions). Gauge invariance under the residual action at the cut edge gives `M∈End_{SU(2)}(V_k)=C·I` by Schur. Closing the cut edge with the degree-2 link integral gives `d^{-4}=(1/d)Tr(M)=c`, hence `M=d^{-4}I`.

**Lemma 2 (leaf gluing; `PROVED` index contraction).** Gluing a cube leaf `M=d^{-4}I` across a degree-4 seam link to the remaining network equals `d^{-4}` times the contraction obtained by closing the remaining two strands with the degree-2 link integral. Both sides are gauge-invariant maps on the remaining strand pair and agree on the closed single-cube normalization; exact component contraction gives the identity. (Confirmed exactly at mixed spins: two-cube seam `Amp(1,1)=1/256`, `Amp(1,2)=Amp(2,1)=1/1296`, product `(k_a+1)^{-4}(k_b+1)^{-4}`.)

**Theorem 1 (`PROVED`).** For an edge-glued family of unit 3-cubes with seam graph a tree and common twice-spin `k_c` per cube (all faces of a leaf are forced equal by the connected degree-2 face graph; internal cubes may be restricted to uniform label), induction on leaves using Lemmas 1-2 gives `Amp=∏_c(k_c+1)^{-4}>0`. Removing a leaf turns its seam edge into an unmarked edge of the neighbor cube, so the induction hypothesis applies unchanged. ∎

*Cycle checks.* For cycles the neighbor after leaf removal is not a cube with uniform boundary unless the residual seam tensor is itself rank-one; exact evaluation confirms the same product for the triangle, tetrahedron, and all three two-seam position classes (`checks.py`), and report's 4-cube edge-touching ring gives `1/65536`. Whether every edge-glued cube complex satisfies the product formula is `OPEN` (`PROOF SKETCH WITH GAPS` for general cycles).

## 2. Exact table (all `Fraction`, `checks.log` 24 PASS / 0 FAIL)

| support (edge-glued cube complexes unless noted) | faces | link stats | labels `k` | exact Amp |
|---|---:|---|---|---:|
| single cube | 6 | `{2:12}` | `(1)` | `1/16` |
| single cube | 6 | `{2:12}` | `(2)` | `1/81` |
| two cubes, one seam | 12 | `{2:22, 4:1}` | `(1,1)` | `1/256` |
| two cubes, one seam | 12 | `{2:22, 4:1}` | `(1,2),(2,1)` | `1/1296` |
| 3-cube triangle (cycle) | 18 | `{2:30, 4:3}` | `(1,1,1)` | `1/4096` |
| 3-cube triangle (cycle) | 18 | `{2:30, 4:3}` | `(1,1,2)` | `1/20736` |
| 4-cube tetrahedron `K_4` (6 seams) | 24 | `{2:36, 4:6}` | `(1,1,1,1)` | `1/65536` |
| 4-cube tetrahedron `K_4` | 24 | `{2:36, 4:6}` | `(1,1,1,2)` | `1/331776` |
| central cube, opposite/skew/parallel seams | 18 | `{2:32, 4:2}` | `(1,1,1)` | `1/4096` |
| face-sharing `2×1×1` box (outside class) | 10 | `{2:20}` | `(1,1)` / `(1,2)` | `1/256` / `0` |
| abstract 4-plaquette support (non-lattice) | 4 | `{4:3,2:2}` | `(1,1,1,1)` | `-1/8` |

The `K_4` tetrahedron is the first lattice-embeddable cube complex with seam graph containing `K_4` and cube seam degree 3 at a cube vertex; all six pair intersections are edges, and its amplitude factors exactly. Additional exploratory exact runs (not in the fast `checks.py`) gave triangle `(1,2,2)=1/104976`, `(2,2,2)=1/531441`, `(1,1,3)=1/65536`, `(1,2,3)=1/331776`, all equal to `∏(k_c+1)^{-4}`.

## 3. Synthesis: shortest chain and red-team adjudications

- **Chain:** `(REF)_KP + (CF)_SN_basis-fixed ⇒ (UCA*) ⇒ E ⇒ (B_*) ⇒ Smith Prop. 10.76 gap`. `(UCA*)⇒E` uses common bulk cancellation `16n_0^4−(2n_0)^4=0`, wrapping bound `≤32 C n_0^4 e^{-c a n_0}≤2/137`, and exact defect transport `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)`. `(UPT)⇒(UCA*)⇒E`; `(CB0)/(CB1)` are separate sufficient routes; `(UCA*)` is two fixed tori and implies neither `(R_0)` nor all-torus `(CB0)`.
- **Adjudications accepted into the chain:** report Theorem 1 (`(UCA*)⇏character-basis (CF)_SN`, `Z_7` finite-group model class; downgrade report `⇔`); report Theorem 2 / report Theorem 1 (rank-dependent `X_T,ψ_T` envelope; `X≤1/8194⇒ψ≤1/4097` sharp; no finite-rank repair; `x_spec=0.1220479662e-3` distinct from `x_B=2.711571818e-3`); report basis-dependence `4/3` vs `1` and quadratic KP budget; report `2×2×1` box `1/16384` vs `16^{-4}`; report/109/110/111 wrapping `32` vs conditional `17`.
- **Errata / stale claims not used:** report `(CF)_SN⇔(UCA*)` (false in model class); report `S_8=98/6561` (stale orientation-bug value; correct `1/648`); naive `16^{-#cubes}` for face-sharing clusters; `X_T≤1/8192⇒ψ_T≤1/4097` at finite rank.
- **Consumer bridge (C07/C16/C17/C18/C19/C23):** seam-tree positivity is a `PROVED` finite spin-network class but has **no arrow** to `(CF)_SN` or `(UCA*)`: absolute cumulants are basis-dependent and stronger than signed positivity; global sign `I(A)≥0` even if proved would not bound absolute values. O4/L10/O4c feeds only the conditional pinning/literal-L10 branch, never Smith existence targets; `(CF)_SN/(UCA*)` is the only Wall-I terminal bridge to `E`. Actual Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, gap, Clay all `OPEN`.

## 4. Reproduction and credits

`cd the working archive && python3 checks.py > checks.log` → **24 PASS / 0 FAIL**, ~10 s, pure-stdlib `Fraction`; imports only internal `the working archive` (campaign code, no external source). Sources read/credited: report/104/106/107/109/110/111; report/376/417; report `TERMINAL_LANDING`; report/187; report, report; internal evaluator report. External context only (from report verified survey; none supplies a C08 input): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpöge-Sussman (cite only, no licence); KITP statements 3-4; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0, 3D); `scottnarmstrong/balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Smith/One Cube/v4/da Silva conditional items (CC-BY-4.0/MIT) as context; no unlicensed material copied.

**Final labels:** Theorem 1 (seam-tree cube factorization), exact cube/triangle/tetrahedron/two-seam/face-box amplitudes, abstract `-1/8` recomputation, threshold/constant arithmetic, and the conditional implication logic = `PROVED` / finite exact; `(CF)_SN+(REF)_KP⇒(UCA*)⇒E⇒(B_*)⇒gap` and `(UCA*)⇒E` = `PROVED-CONDITIONAL` on standard KP/Ursell; `(UCA*)⇏(CF)_SN`, basis-dependence, linear KP-budget crossing, naive `16^{-#cubes}` = `COUNTEREXAMPLE` (model/finite/formulation classes); general cycle seam factorization and global lattice sign `I(A)≥0` = `OPEN`; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
