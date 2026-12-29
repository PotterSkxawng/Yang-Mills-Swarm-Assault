# Group-Uniformity Audit of the SU(2) Yang-Mills Chain and Exact Failing Lemma for the All-Groups Lift

## Integrator card

- **Question.** Does every hypothesis and step of the SU(2) Yang-Mills bootstrap chain transfer uniformly to every compact connected simple gauge group, or is there an exact non-uniform step?
- **Labels and exact claims:**
  1. **PROVED (chain-uniformity audit).** A 28-step audit of the SU(2) chain into the conditional all-groups theorem classifies every step: group-uniform `U` (10), group-uniform but dimension-4/lattice-specialized `U+D4` (5), fundamental-representation-specialized `FR` (6), both `FR+D4` (2), group-dependent range or centre-vacuous `G-DEP` (4), and open reconstruction hypotheses `OS-G` (1).
  2. **PROVED (exact classification theorem).** For a compact connected simple Lie group `G` and faithful irreducible unitary representation `ρ:G→U(D)`, the following are equivalent: every sum of two elements of `ρ(G)` is a scalar multiple of a unitary; every sum of six elements is; every finite nonempty sum is; and `(G,ρ)` is `(SU(2),` the standard 2-dimensional representation `)`. Thus every SU(2) sum is `sW`, while for every compact simple pair with `D≥3` both the 2-sum and 6-sum identities fail.
  3. **PROVED-CONDITIONAL (group-uniform structural core).** For every compact simple `G` and faithful unitary `ρ`, the chain `(H1)+(H2) ⇒ BP(n_k,ϖ) ⇒ BP_loc(n_k,ϖ) ⇒` transfer gap `≥16ϖ/(625e²n_k)` and continuum `σ(H)⊂{0}∪[16ϖ/(625e²ℓ),∞)` (`0` simple), plus the OS conclusions under `(BP^G_loc),(Gs),(Ws),(Us)`, uses no SU(2)-fundamental identity and no group-specific numerical constant. All hypotheses remain open.
  4. **COUNTEREXAMPLE (exact failing step).** The SU(2) proof of Lemma 158 and Theorem 161 uses the identity that a sum of SU(2) elements is a real multiple of a group element, reducing the one-link density to a translate of a central class density with scalar Bessel multipliers `I_d(B)/I_1(B)`. For `G=SU(3)` in the defining representation, with `ζ=e^{iπ/3}` and `U_j=diag(1,ζ^j,ζ^{-j})∈SU(3)`, `j=0..5`, the six-staple sum is `S=6E_11`, with `S†S=diag(36,0,0)` not scalar; no `λ,W` with `S=λW` exists. A second exact witness is `U=diag(1,e^{2πi/3},e^{4πi/3})`, where `(I+U)†(I+U)=diag(4,1,1)`. The density `p_{rE11}∝e^{r Re U_11}` is right-SU(2)-invariant with a rank-one, non-scalar Fourier multiplier `m(r)|e_1⟩⟨e_1|`, `m(r)=I_3(r)/I_2(r)`, not the SU(2) Bessel list; an exact rational enclosure gives `m(20)∈(0.8799,0.8800)`.
  5. **PROVED (kill-when evaluation).** The group-uniform/verbatim-SU(2)-chain lift is obstructed with the single compact simple group `G=SU(3)` and the single scalar-staple step above. Branch “group-uniform transfer theorem closing the all-groups lift” is not achieved. Actual all-groups Wilson existence, reconstruction, and mass gap remain **OPEN**; the SU(2) Clay target is unaffected.
- **Scope.** Exact finite-dimensional algebra over `Q(ζ_6)` and `Q(i)`, exact rational series enclosures, exact arithmetic, finite proof-graph enumeration, and source-faithful step audit. No actual-Wilson theorem, counterexample, or continuum construction is claimed.
- **Constants.** `h∨/(2ℓ_ρ)=κ_G`; `β_W=D²β`; `(2/29)Dκ_G`; `2/137=30/2055`; `C_*=1708/25`; `q=3416/3425`; `1−q=9/3425`; `1/548=(2/137)/8`; `1/4097 < 16381/67108864 = 2/8192−3/8192²`; `16/625`; `625/16`; `625/256`; `0.002631195 < log(3425/3416) < 0.002631196`; at block parameter `k=12`: `4k+9=57`, `6(k+2)=84`, `2^12/(17·12)=4096/204`, `q_W(14)=56/57`; SU(3) `S†S=diag(36,0,0)`, `(I+U)†(I+U)=diag(4,1,1)`; `m(20)=I_3(20)/I_2(20)≈0.87992789487`.
- **Checks.** A deterministic pure-Python standard-library checker with 63 assertions and 8 corruption controls passes 63/0 with exit 0; exact cyclotomic matrices, quaternion sums, Bessel-series interval, log bracket, group table, 28-step audit, proof-graph bundles/cuts (`CLAY_SU2` 8 leaves/8 cuts; all-groups lift adds one leaf and one cut, 9/9; gap target 7 bundles/18 cuts), and kill-when evaluation.
- **One-line summary.** The SU(2) Yang-Mills bootstrap does not lift verbatim to all compact simple groups: its soft structural core is group-uniform, but its scalar-staple/Bessel smoothing step is a fundamental-representation identity that fails for SU(3) via six unitaries summing to the rank-one matrix `6E_11`, while the actual all-groups existence and mass-gap problem remains open.

---

## 1. What transfers and what does not

The SU(2) chain behind the conditional mass-gap theorem splits cleanly into two layers.

**Group-uniform structural layer (`U` / `U+D4`, valid in 4D for every compact simple `G`).**
- `BP/BP⁰/BP_loc` definitions and centre sectors.
- `BP` covariance decay and transfer/continuum gap with constants `16/(625e²)` and `q_n=(2+1/n)^4≤625/16`.
- Block-spin descent, upward step, tower bootstrap `ϖ=min(ϖ₀,1/C_A)/Γ`, Haar-refinement exact split.
- Coarse-to-fine `(H1)+(H2) ⇒ BP ⇒ BP_loc` implication and the conditional gap/OS conclusions.
- Smith deterministic defect algebra: weights 8,4,2,1; `2/137`; `C_*=1708/25`; `q=3416/3425`; gap `log(3425/3416)/ℓ₀`.

The dimension-4 specializations are numerical only (six plaquettes per link, `n⁴` cubes, `4L⁴` links, four-dimensional shell count, `q_n`); they do not distinguish gauge groups.

**SU(2)-fundamental layer (`FR` / `FR+D4`, fails outside the 2-dimensional representation).**
- Lemma 158: scalar Bessel eigenvalues `a_d(B)=I_d(B)/I_1(B)` and contraction `2B/(2B+3)`.
- Lemma 159: `su(2)` square identity `X²=−I/2` and explicit derivative/amplitude constants.
- Theorem 160: class-density product bounds `48(1+B)²` and `2B/(2B+3)`.
- Theorem 161: replacement of the six-staple matrix by `sW_S` and identification of the one-link density with a translate `f_{sβ_W}(·W_S)`.
- Corollary 166: finite-torus `(H1)` window `k≥12`, `b=2^k`, `0≤β_W≤k+2`, `L≤exp(2^k/(17k))`, built from the above.
- Sharp quarter `Λ_{SU(2)}(r)=1/2`: SU(2)-only, used in other strong-coupling/H2 estimates but not in Corollary 166’s smoothing proof.

## 2. Classification theorem and exact witnesses

**Theorem.** Let `G` be compact connected simple and `ρ:G→U(D)` faithful irreducible unitary. Then the following are equivalent: (a) every two-element sum of `ρ(G)` is scalar×unitary; (b) every six-element sum is scalar×unitary; (c) every finite nonempty sum is scalar×unitary; (d) `(G,ρ)` is `(SU(2),` standard 2-dimensional `)`.

*Sketch.* For SU(2) standard, `A+B=A(I+A^{-1}B)`; `I+U` with `U∈SU(2)` has eigenvalues `1+e^{±iθ}`, equal modulus, hence is scalar×unitary; induction handles all finite sums. Conversely, if `(G,ρ)` is not SU(2)-standard then `D≥3`; a generic maximal-torus element has two eigenvalues with different real parts (using weight spanning for rank≥2 and explicit rank-1 reps for `SU(2)` higher spin and `SO(3)`). Then `I+ρ(g)` has unequal singular values, and the six-tuple `(g,g^{-1},e,e,e,e)` gives `ρ(g)+ρ(g^{-1})+4I` with diagonal eigenvalues `4+2Re λ` taking at least two values, so neither (a) nor (b) holds.

**Exact SU(3) witness.** `ζ=e^{iπ/3}`, `U_j=diag(1,ζ^j,ζ^{-j})∈SU(3)`, `j=0..5`: `Σ_j U_j=6E_11`, `S†S=diag(36,0,0)`, not scalar. Also `U=diag(1,η,η²)` with `η=e^{2πi/3}` gives `(I+U)†(I+U)=diag(4,1,1)`. The density `p_S(U)∝exp((β_W/3)Re Tr(U S))` is right-SU(2)-invariant and not conjugation-invariant; its fundamental multiplier is `m(r)|e_1⟩⟨e_1|`, `m(r)=I_3(r)/I_2(r)=1−5/(2r)+O(r^{−2})`, `m(20)` enclosed exactly in `(0.8799,0.8800)`.

**Consequence.** The scalar-staple/Bessel smoothing proof of Lemma 158-Corollary 166 does not transfer verbatim to SU(3) defining or to any pair with `D≥3`, including SU(2) higher-spin representations. This is a false representation identity, not a harmless group-dependent constant.

## 3. Uniform core theorem and shortest chain

For every compact simple `G` and faithful unitary `ρ`, `(H1)+(H2)` implies `BP(n_k,ϖ)` with `ϖ=min(ϖ₀,1/C_A)/Γ`, hence `BP_loc(n_k,ϖ)`, transfer gap `≥16ϖ/(625e²n_k)`, continuum spectrum `{0}∪[m_*,∞)` with `m_*=16ϖ/(625e²ℓ)` and simple vacuum; adding `(Gs),(Ws),(Us)` yields the OS reconstruction conclusions (excluding the stated exception). Quantifiers: `∀G ∀ρ [(∃ϖ>0,ℓ>0: BP^G_loc) ∧ (Gs)_G ∧ (Ws)_G ∧ (Us)_G ∧ limit ⇒ conclusions]`; `(ϖ,ℓ,C_A,Γ)` may depend on `(G,ρ)`. Every hypothesis is open along the continuum tuning for every group.

The consumer graph has `CLAY_SU2` as an 8-leaf/8-cut bundle `B_ex`, and the all-groups target adds the single all-groups lift leaf (9 leaves/9 singleton cuts in the residual reading; 1 leaf/1 cut if the lift is read literally as the full `∀G` statement). Removing the lift leaves the SU(2) target unchanged; no reverse consumer edge exists.

## 4. Scope and open work

- The group-uniform/verbatim SU(2)-chain lift is obstructed by the exact SU(3) witness above.
- The literal actual-Wilson statement for every compact simple group (nontrivial continuum theory with OS/Wightman axioms and positive mass gap) is neither proved nor refuted; it remains open.
- For general `G≠SU(2)` the missing analytic inputs are a general one-link family smoothing estimate (`GS1`), posterior score-covariance decay (`GS2`), the weak-coupling split inequality (`H2`) at all scales, and the reconstruction inputs `(Gs),(Ws),(Us)`; the centre-twist lower bound is vacuous for trivial-centre groups `SO(3), SO(5), G2, F4, E8`.
- No actual-Wilson counterexample or proof is claimed.

---

## References and credits

1. D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, *One Cube Estimate Implies the Yang-Mills Mass Gap*, Hexagon preprint `hexagon:2610.00341v7` (4 November 2026, 385 pp.), CC BY 4.0, https://hexagonmath.org/2610.00341v7 (not arXiv:2610.00341). Cited for Lemma 158-159, Theorems 160-161, 164, 94, 100-101, Corollaries 102, 165-166, Propositions 168, 323, Theorems 120-121 and 321. Unrefereed preprint; no endorsement implied.
2. A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 November 2026), Zenodo record 24094979 (concept 24094978), DOI 10.5281/zenodo.24094979, https://doi.org/10.5281/zenodo.24094979, CC-BY-4.0. Cited for the deterministic defect constants 2/137, 1708/25, 3416/3425, 3425/3416 and Propositions 4.36/4.41 / Lemmas 10.75-10.80. Unrefereed preprint; no endorsement implied.

No external text or code was copied; both licences require attribution and do not imply endorsement. All theorem statements, derivations and checks in this report are paraphrased or independently recomputed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
