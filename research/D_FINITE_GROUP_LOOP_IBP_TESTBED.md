# Exact 4D finite-group finite-box testbed for Schwinger-Dyson / IBP loop-moment truncation

## Summary

We build and run an exact rational testbed for the loop-equation / Schwinger-Dyson / integration-by-parts (IBP) moment bootstrap in **four-dimensional** `Z_2` lattice gauge theory on the open `2×2×2×2` hypercube box at coupling `q = e^β = 2`. All computations use pure standard-library exact arithmetic (integers and `fractions.Fraction`; no floating point, no network or file reads) and are reproducible from `certificate.py` (`certificate.log`, 31 checks, 0 failures).

Two exact finite-model results are obtained:

1. **All 4D Schwinger-Dyson / IBP loop identities hold exactly on the finite box.** The box has `V=16` vertices, `E=32` links, `P=24` plaquettes, and `F=17` free links after spanning-tree gauge fixing, giving `N=2^17=131072` gauge-invariant loop characters. Each link lies in exactly 3 plaquettes, producing an exact integer eight-term relation among loop expectations. All `32 × 131072 = 4,194,304` (link, loop) identities hold exactly (and all `147,616` retained rows through loop length 10 hold exactly) on the true Gibbs expectations.
2. **Finite-length truncation of loop data plus SD/IBP is non-identifiable in 4D, even when rows outnumber loop moments.** At loop-length cutoff `ℓ=4` the truncated system has 825 rows and exact rational rank 825 over the 131,072 unknown loop moments, so its exact nullity is `131072 − 825 = 130247`. At cutoff `ℓ=10`, the truncated system has `33 × 4613 = 152,229` scalar rows - more equations than unknowns - yet we construct an explicit positive normalized non-Gibbs measure `4W'(U) = 4W(U) ± 1` on all 131,072 gauge orbits that reproduces all 4,613 loop expectations of length ≤ 10 and satisfies all 147,616 retained SD/IBP rows exactly, while changing the length-16 loop `z* = 85` expectation by the exact nonzero rational `ε = 32768/769554812890625`.

**Scope.** The results are exact statements about abelian `Z_2` lattice gauge theory on the open `2×2×2×2` four-dimensional box at fixed `q = 2`. This is a finite-group, finite-volume, open-boundary testbed, not actual 4D `SU(2)` Wilson lattice gauge theory; it has no nonabelian color/split/multi-loop structure and does not address existence, uniqueness, continuum limit, mass gap, or the Clay problem. The failure demonstrated is a finite-truncation effect; the spurious measure satisfies only the truncated system and is not a Gibbs measure of a nearby action.

## 1. Setup

Let `Λ = {0,1}^4`: `V=16` vertices, `E=4·2^3=32` links (one positive-direction link per vertex per coordinate direction), and `P = C(4,2)·2^2 = 24` elementary square plaquettes. Link variables are `U_e ∈ Z_2 = {±1}`; each plaquette has sign `χ_p(U) = ∏_{e∈p} U_e`; the exact Gibbs weight is `w(U) = 2^{S(U)} / Z` with `S(U) = Σ_p χ_p(U)`. Multiplying by `2^P = 2^24` gives positive integer weights `W(U) = ∏_p 2^{1+χ_p(U)} = 4^{#{p: χ_p=+1}}`; `W_min = 1`, `W_max = 4^24 = 281474976710656`.

Every edge of the 2-wide open box belongs to exactly **3** plaquettes (choose one of the other 3 coordinate directions, giving a unique parallel edge inside the box). This is the open-boundary incidence, not the 6-plaquette incidence of a periodic 4-torus of side at least 2.

A spanning tree has `V−1=15` edges; setting tree links to +1 leaves `F = E − (V−1) = 17` free links. For `Z_2` the gauge action has kernel equal to the center `Z_2`, and each gauge orbit meets the tree-fixed slice once. Since weights and loop characters are gauge invariant, averages over the `2^17` slice configurations equal full Gibbs averages exactly. The closed mod-2 1-chains form the 17-dimensional `F_2` cycle space; restriction to free links is an isomorphism. Thus the loop characters `χ_z(U) = (-1)^{z·U}` (`z ∈ F_2^17`, `|z|` = Hamming length) are exactly the characters of the free-link configuration group and span all gauge-invariant functions. Exact expectations are `E[χ_z] = S[z]/Z`, where `S = WHT(W)` is the integer Walsh-Hadamard transform and `Z = S[0] = 769554812890625`. The single-plaquette expectation is `E[χ_p] = 7335438171/9850301605 ≈ 0.744692`.

Loop-length distribution: `0:1, 4:24, 6:128, 8:876, 10:3584, 12:13160, 14:28032, 16:39462, 18:28032, 20:13160, 22:3584, 24:876, 26:128, 28:24, 32:1` (sum 131072; maximum loop length 32; all cycles even because the box graph is bipartite).

## 2. Exact 4D Schwinger-Dyson / IBP identities

Flipping one link `U_e ↦ −U_e` flips the signs of its 3 incident plaquettes. At `q=2`, `q^{S(U^e)−S(U)} = ∏_{p∈P(e)} (17 − 15 s_p(U))/8` with `s_p(U)=χ_p(U)`. Testing the finite-group IBP identity `E[f(U^e) q^{S(U^e)−S(U)}] = E[f]` on `f = χ_z` gives the exact integer relation

`c_e(z) Σ_{S⊆P(e)} 17^{3−|S|} (−15)^{|S|} E[χ_{z⊕s_S}] = 512 E[χ_z]`,

where `s_S = ⊕_{p∈S} p` is the symmetric-difference cycle of the plaquette subset `S ⊆ P(e)`, `c_e(z) = (−1)^{[e∈z]}`, and `E[χ_{z⊕s}] = S[z⊕s]/Z`. Equivalently on integer numerators: `c_e(z) Σ_S k_S S[z⊕s_S] = 512 S[z]` with `k_S = 17^{3−|S|}(−15)^{|S|}` (`4913` once, `−4335` three times, `3825` three times, `−3375` once).

- **Direct check:** all `32 · 4613 = 147,616` rows for links `e` and test loops `|z| ≤ 10` hold exactly (`bad = 0`).
- **Full all-loop check:** in the Walsh basis, the row identity for link `e` on all 131,072 loops is equivalent to `k̂_e(η) W(η) = 512 W(η⊕ℓ_e)` for all configurations `η`, where `ℓ_e` is the linear functional `z ↦ [e∈z]` and `k̂_e(η) = ∏_{p∈P(e)} (17 − 15 s_p(η))`. Verified exactly on all `32 · 131072 = 4,194,304` pairs (`bad = 0`).

The full-hierarchy rank on the 131,072-dimensional 4D loop space is not computed here (the exact statements are the identities above and the truncation results below).

## 3. Truncated bootstrap: exact ranks and explicit positive spurious measure

For cutoff `ℓ`, the truncated system `C_ℓ` consists of (i) `E'[χ_z] = E_μ[χ_z]` for all `|z| ≤ ℓ`, and (ii) all SD/IBP rows above for every link `e` and every test loop `|z| ≤ ℓ`. Rows can involve longer loops `z ⊕ s_S` of length up to `ℓ + 10`, which are kept as genuine boundary variables.

**Cutoff `ℓ=4`.** `|D_4| = 25` (empty loop plus 24 plaquettes); the system has `25 + 32·25 = 825` rows over 131,072 unknowns, supported on 2429 columns `D_4 ⊕ T` where `T` is the union of all row-support directions (`|T| = 153`). Sparse elimination modulo two independent primes gives rank 825 for both. An 825×825 minor nonzero modulo a prime is nonzero over the rationals, and rank cannot exceed the row count, so the exact rational rank is **825** and the exact nullity is **130247**. (At `ℓ=0`, 33 rows on 153 active columns have rank 33 modulo both primes.)

**Cutoff `ℓ=10`.** `|D_10| = 4613`, so the system has `33 · 4613 = 152,229` scalar rows - more than the 131,072 unknowns - yet remains non-identifiable. The length-16 loop `z* = 85` satisfies `z* ∉ D_10` and `z* ⊕ z ∉ T` for every `z ∈ D_10`; equivalently it is absent from the support of every retained row (direct check over all `32 · 4613 · 8 = 1,180,928` triples, hits `0`). Thus the unit moment defect `δ = e_{z*}` annihilates all retained data and SD rows. Since the Gibbs measure has full support, the character Gram matrix is invertible and `δ` has the explicit closed-form perturbation `h(U) = χ_{z*}(U)·Z/(N W(U))`, with `ε = 1/(4 max|h|) = W_min·2^{15}/Z = 32768/769554812890625`. Equivalently define the perturbed positive measure by integer-scaled weights

`4W'(U) = 4W(U) + W_min χ_{z*}(U) = 4W(U) ± 1`.

Exact checks on all 131,072 orbits: `4W'(U) > 0` everywhere (minimum 5, lower bound 3); total mass `Σ_U 4W'(U) = 4Z = 3078219251562500`; the direct Walsh transform `Sp = WHT(4W')` equals `4S` on all 4613 loops of length ≤ 10; `Sp[z*] = 4S[z*] + 131072`, so `E'[χ_85] − E[χ_85] = 32768/769554812890625 ≠ 0`; and all 147,616 retained SD rows hold exactly on the perturbed moments (`bad = 0`).

Thus in a genuine 4D finite-group lattice gauge model, local loop expectations together with all Schwinger-Dyson/IBP equations imposed through a fixed loop-length cutoff do not determine longer Wilson-loop expectations, even when the truncated system has more equations than unknowns. This is a finite-truncation effect, not a failure of the full hierarchy; at `ℓ=32` loop data alone would fix all loops trivially in this box.

## 4. Independent check of inherited 2D finite-group constants

The certificate independently rebuilds the 2D `Z_2` tori `2×2` and `2×3` at `q=2` (spanning-tree gauge fixing, cycle-space loop enumeration, integer weights, and modular ranks of the analogous truncated loop+IBP system with 2 incident plaquettes per link, 4-term kernel, right-hand side 64). It reproduces exactly: `2×2` has `N=32`, slice partition `1412`, full scaled partition `Z_int = 2^{V−1}·1412 = 11296`, length distribution `{0:1,2:4,4:22,6:4,8:1}`, and truncation ranks `5, 19, 32` at `ℓ=0,2,4`; `2×3` has `N=128`, slice partition `32708`, full scaled partition `Z_int = 32·32708 = 1046656`, length distribution `{0:1,2:3,3:2,4:15,5:30,6:26,7:30,8:15,9:2,10:3,12:1}`, `|D_4|=21`, and `ℓ=4` rank `83` on 273 rows.

## 5. Scope and limitations

- The main results concern abelian `Z_2` lattice gauge theory on the open `2×2×2×2` four-dimensional box at fixed `q=2`. `Z_2` has scalar loop characters and no nonabelian color matrices, split terms, or multi-loop SU(2) source terms. This is not actual 4D `SU(2)` Wilson theory and makes no claim about its existence, mass gap, uniqueness, continuum limit, or Clay problem; those remain open.
- Open boundaries give 3 incident plaquettes per link and maximum loop length 32, unlike a periodic 4-torus of side at least 2 where each link lies in 6 plaquettes and length shifts can be `L → L+4`. No 6-plaquette torus identity or continuum loop-equation constant is verified or refuted here.
- The spurious measure satisfies only the truncated system `C_10`; it fails longer-loop SD rows and is not a Gibbs measure of any nearby action.
- The full 4D hierarchy rank on this box is not computed; ranks at `ℓ=4` are exact over the rationals (rank modulo two primes equals the row count), while no larger-cutoff rank is claimed.
- All finite-size facts (loop length cutoff 32, rank 825, nullity 130247, 152,229 rows) are specific to `V=16, E=32, P=24, F=17`; no uniform-in-volume or thermodynamic statement is made.

## 6. Files and reproducibility

- `certificate.py`: pure standard-library exact-arithmetic certificate, compatible with Python 3.9+, deterministic, no file or network reads. Run `python3 certificate.py`; final line `SUMMARY PASS=31 FAIL=0` (also in `certificate.log`).
- The certificate covers: box/graph/cycle-basis structure and loop-length distribution; positive integer weights and Walsh-Hadamard expectations; exact construction of the 8-term kernels; all 147,616 retained rows at `ℓ=10`; all 4,194,304 full SD identities via the exact Walsh dual; the explicit support check, positive perturbation, normalization, unchanged moments, changed length-16 loop, and retained rows on the perturbed measure; modular ranks at `ℓ=0` and `ℓ=4` over two primes; and the independent 2D `2×2`, `2×3` cross-check.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
