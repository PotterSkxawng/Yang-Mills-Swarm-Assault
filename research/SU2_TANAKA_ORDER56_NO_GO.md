# Exact SU(2) no-go for the three-sheeted order-56 nonabelian Griffiths transfer

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite geometry): the Tanaka 62-link loop `gamma = C_4^(3)` and its 56-plaquette three-sheeted `Z_3` surface `Sigma_4^(3)` in `B_{4,4}` satisfy, by an independent parse of Tables 1-2 of the source, the exact incidence partition `62 + 114 + 48 = 224` (`62` boundary links, `57` interior two-plaquette links, `16` seam links, each seam link occurring three times with identical orientation), `boundary mod 3(Sigma) + gamma = 0`, and `w_0 = partial([0,4]x[1,5]x{1}x{1})`. Over `F_2`, the support boundary of `Sigma` is `gamma XOR w_0` (78 links), **not** `gamma`; hence `Sigma` is not a mod-2 filling of `gamma`.
  2. `PROVED` (exact SU(2) Haar identities): because `-I_2 in Z(SU(2))`, any SU(2) multi-trace integral in which some link occurs an odd total number of times (orientation ignored) vanishes identically (center-parity rule). In the 56-permutation `Sigma` sector (loop word plus 56 plaquette words), every one of the 16 seam links occurs exactly 3 times (odd), so every such SU(2) multi-trace integral is `0`. The final seam state `[w_0*w_0, w_0]` likewise has 3 occurrences of every seam link and integral `0`. Locally, `int_{SU(2)} Tr(g)Tr(g^2) dg = 0` exactly (odd-degree integrand under `g -> -g`, equivalently exact Laurent moments `m_3 - 2m_1 = 0`), in contrast with the SU(3) cubic determinantal value `-1`.
  3. `PROVED` (exact arithmetic): the SU(3) value factorizes as `-56!/(9*18^56) = -(1/3)(1/6)^56 * 56! * (1/3)^57` (56! permutations, 57 quadratic seam steps of constant `1/3`, final seam value `-1`). For SU(2) the quadratic constant is `1/2` (not `1/3`), but the final seam factor is exactly `0`, so the SU(2) analogue of the unique-`Sigma` 56th-order term is `0`, not negative.
  4. `PROVED` (method no-go): the order-56 nonabelian Griffiths/beta-monotonicity sign failure of the Tanaka SU(3) construction does not transfer to SU(2) fundamental Wilson loops by replacing SU(3) with SU(2). The obstruction is the central element `-I_2` (SU(2)) together with the absence of the SU(3) determinant mechanism: `-I_3` has determinant `-1`, so `-I_3 notin SU(3)`, while `-I_2 in SU(2)` flips the sign of every odd-occurrence multi-trace monomial and preserves Haar measure.
- **Scope:** finite-volume SU(2) and SU(3) single-link/multi-trace Haar integrals on the exact 62-link/56-plaquette geometry, exact finite combinatorics, and a no-go for the direct order-56 transfer. Not an actual 4D continuum SU(2) Wilson mass-gap, crossover, or Clay theorem. The full SU(2) 56th-order moment summed over *all* mod-2 spanning chains, its first nonvanishing order, and any finite-volume beta threshold remain `OPEN` here. No external SU(2) Möbius-band disproof is audited or used.
- **Constants:** loop length `62`; `Sigma` area `56`; incidences `62+114+48=224`; seam `16` links, multiplicity `3`; interior links `57`, multiplicity `2`; `57` quadratic steps; `56!` permutations; SU(3) `int Tr(g)Tr(g^2)=-1`; SU(2) `int Tr(g)Tr(g^2)=0`; SU(2) quadratic merge constant `1/2` vs SU(3) `1/3`; SU(2) trace moments `m_0..m_8 = 1,0,1,0,2,0,5,0,14`; SU(3) order-56 constant `-56!/(9*18^56)`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic), `geometry.py` (embedded Tables 1-2 geometry extracted from the source), `checks.log` (`SUMMARY: PASS=30 FAIL=0`), and `raw/src/main.tex` (downloaded CC BY 4.0 source snapshot for audit only).
- **One-line public summary:** The exact SU(2) Haar integral at the triple-junction seam of the Tanaka three-sheeted SU(3) Griffiths construction is zero because `-I_2` is a central sign and every seam link occurs three times, so the order-56 negative coefficient does not transfer from SU(3) to SU(2).
- **Opening exploited:** the unclaimed nonabelian Griffiths/beta-monotonicity SU(2)-extension test (Tanaka, Hexagon `2612.04204v1`, CC BY 4.0, `https://hexagonmath.org/2612.04204v1`; earlier campaign geometry replay; the campaign's scout attack list; left unclaimed by the previous wildcard).
- **Ledger item moved:** C09-L4 (representation/positivity guard for actual Wilson) primary; C09-L7 (sharp counterexample/no-go with exact constants) and C09-L2 (positivity-method ceiling/transfer boundary) secondary. Does not change actual-Wilson `OPEN` status.

## 1. Source geometry and exact parity structure

We use the 62-link loop `C_4^(3)` and 56-plaquette `Z_3` spanning chain `Sigma_4^(3)` printed in Tables 1-2 of T. Tanaka, *Disproof of Non-Abelian Griffiths' First and Second Inequalities in 4D SU(3) Lattice Yang-Mills Theory*, Hexagon `2612.04204v1` (Dec 19, 2026), CC BY 4.0. The source LaTeX was downloaded from `https://hexagonmath.org/src/2612.04204v1`; `checks.py` embeds the parsed tables via `geometry.py` and re-verifies all structural assertions independently (30 PASS, 0 FAIL).

**Proposition 1 (exact incidence and mod-2 boundary).** In the box `B_{4,4}={0..4}x{0..6}x{0..2}x{0..2}`:

1. `gamma` is a simple closed loop of length `62`, with 62 distinct start sites and 62 distinct undirected links, starting/ending at `(0,1,1,2)`.
2. The 56 oriented plaquettes of `Sigma` satisfy `Phi_e(gamma) + (partial Sigma)(e) = 0` in `Z_3` for every link `e` (oriented incidence). Their 224 incidences partition exactly into:
   - 62 boundary links, each occurring once in `Sigma` with orientation opposite to `gamma`;
   - 57 interior links, each occurring twice with opposite orientations (boundary coefficient 0);
   - 16 seam links, each occurring three times with identical orientation, forming the 16-link rectangle boundary `w_0 = partial([0,4]x[1,5]x{1}x{1})`.
3. Over `F_2` (orientation ignored), the support boundary of `Sigma` is `gamma XOR w_0`, a set of `62+16=78` links; in particular `Sigma` does not bound `gamma` mod 2.

*Proof/verification:* direct exact tally from the 62 loop entries and 56 plaquette entries; `checks.py` checks closure, simplicity, distinctness, the mod-3 boundary equation, the partition `62+114+48=224`, opposite boundary coefficients, exact equality of the 16 seam links with the `w_0` rectangle boundary, identical seam orientations, and the mod-2 boundary set `gamma XOR w_0`. `QED`.

The distinction between mod 3 and mod 2 is structural: SU(3) has center `Z_3` generated by `omega I_3` (`omega^3=1`), whereas SU(2) has center `Z_2={I_2,-I_2}`. The three-sheeted seam is invisible to the SU(3) center (`+/-3 = 0 mod 3`) but maximally visible to the SU(2) center (`3 = 1 mod 2`).

## 2. SU(2) Haar identities and center-parity vanishing

Let `mu` be normalized Haar measure on SU(2). For a finite list of oriented link words `W=[w_1,...,w_m]`, write `T(U;W)=prod_j Tr(U_{w_j})`.

**Proposition 2 (center-parity selection rule).** For any link `e`, let `N_e(W)` be the total number of occurrences of `e` in all words of `W`, counting both orientations. If `N_e(W)` is odd, then `int T(U;W) dmu(U)=0`.

*Proof.* Replace the link variable `U(e)` by `-U(e)` while leaving all other link variables fixed. This is a measure-preserving bijection of SU(2)^{E} because `-I_2 in SU(2)` and Haar measure is left-invariant. Since `-I_2` is central, each occurrence of `U(e)` or `U(e)^{-1}` contributes a factor `-1`, so the multi-trace monomial is multiplied by `(-1)^{N_e(W)}=-1`. Integrating gives `I=-I`, hence `I=0`. `QED`.

**Corollary 3 (the 56-permutation `Sigma` sector vanishes for SU(2)).** For every 56-tuple of plaquettes consisting of the 56 plaquettes of `Sigma` (each once, in any order and with either orientation) together with the loop word `gamma` (either orientation), the SU(2) multi-trace integral is `0`.

*Proof.* On the 62 boundary links the total occurrence count is `1+1=2`; on the 57 interior links it is `2`; on each of the 16 seam links it is `0+3=3`, which is odd. Proposition 2 at any seam link gives zero. The same holds for the final reduced seam state `[w_0*w_0, w_0]`, where each of the 16 seam links occurs 3 times. `QED`.

Note that this argument does not even need the sewing reduction: it applies directly to every word list supported on `Sigma` with the seam multiplicity 3. The quadratic reduction may still be performed (each merge/split is an exact identity), but its SU(2) constant is `1/2` rather than `1/3`; multiplying by a zero seam factor still gives zero.

**Proposition 4 (SU(2) cubic seam integral is zero).** For Haar `g in SU(2)`,
`int_{SU(2)} Tr(g) Tr(g^2) dg = 0`,
whereas (Tanaka Theorem 3.1, cited) `int_{SU(3)} Tr(g)Tr(g^2)dg = -1`.

*Proof 1 (sign symmetry).* Every SU(2) matrix has eigenvalues `e^{+i theta}, e^{-i theta}`, so `Tr(g)=z+z^{-1}`. The SU(2) Haar measure in this variable gives the exact moment functional
`int_{SU(2)} P(z) dmu = (1/2) CT[(2 - z^2 - z^{-2}) P(z)]`
for Laurent polynomials `P`. With `x=z+z^{-1}=Tr(g)`, the moments are `m_0=1` and `m_k=0` for odd `k`, `m_{2n}=C_n` (Catalan); in particular `m_1=m_3=0`. Since `Tr(g^2)=z^2+z^{-2}=x^2-2`,
`int Tr(g)Tr(g^2) = int (x^3 - 2x) = m_3 - 2m_1 = 0`.
Equivalently, `g -> -g` is measure-preserving on SU(2) and multiplies the homogeneous degree-3 integrand `Tr(g)Tr(g^2)` by `-1`.

For SU(3), `-I_3` has determinant `-1`, so no such sign symmetry exists; instead `Tr(g^2)=Tr(g)^2-2Tr(g^{-1})` and the determinant identity gives `int Tr(g)Tr(g^2)=1-2=-1` (Tanaka; quoted source-locked, not re-proved in full here). `checks.py` verifies the SU(2) Laurent moments exactly and verifies `-I_2 in SU(2)`, `-I_3 notin SU(3)`. `QED`.

## 3. Consequence for the order-56 coefficient

In Tanaka's SU(3) theorem (quoted source result; source-level Lean audit in the campaign, kernel not rebuilt here), the unique minimal `Z_3` spanning surface `Sigma` has 56 plaquettes, so at order 56 the surviving tuples are exactly the `56!` permutations of `Sigma`, each integral equal to `-(1/3)^57` after `57` quadratic steps, and `H^56` carries `(1/6)^56` with the outer normalized Wilson factor `1/3`; hence
`int u_3(U_gamma) H_3(U)^56 dmu = (1/3)(1/6)^56 * 56! * (-(1/3)^57) = -56!/(9*18^56)`.
`checks.py` verifies this exact rational factorization.

For SU(2) with the same geometry and the same normalization convention `u_2=(1/2)ReTr` (and `Tr` real on SU(2)), the `56!` `Sigma`-sector terms are *not* `-(1/3)^57` times anything: every one of them integrates to `0` by Corollary 3. The quadratic constant would be `1/2` (SU(2) entry orthogonality `int g_{ij} conj(g_{kl}) = (1/2) delta_{ik}delta_{jl}`), but `(1/2)^57 * 0 = 0`. Thus the SU(2) analogue of the unique-`Sigma` 56th-order contribution is exactly `0`, not a negative number. The order-56 nonabelian Griffiths/beta-monotonicity sign failure of the SU(3) three-sheeted construction does not transfer to SU(2).

## 4. What this proves and what remains open

- **Proved:** exact geometry/incidence and mod-2 boundary of Proposition 1; SU(2) center-parity vanishing (Proposition 2), its application to the 56-permutation `Sigma` sector and final seam state (Corollary 3); exact SU(2) cubic integral zero and quadratic constant `1/2` (Proposition 4); the no-go for direct SU(3)->SU(2) transfer of the order-56 coefficient.
- **Not proved / open:** the SU(2) moment `int u_2(U_gamma) H_2(U)^n dmu` may receive contributions from other mod-2 spanning chains at orders `n` not studied here; determining the minimal mod-2 filling area, the full SU(2) first nonvanishing order/sign, and any finite-volume `beta_0(M)` is left `OPEN`. We also do not audit or rely on the external SU(2)/Sp(N) Möbius-band disproof (Eriksson, cited in Tanaka's introduction); that is a different mechanism, cite-only here.
- **Scope wall:** everything here is finite-volume exact SU(2)/SU(3) Haar/combinatorial algebra. It is not a theorem about actual 4D continuum SU(2) Wilson theory, its crossover, mass gap, or Clay problem, all of which remain `OPEN`.
- **Ledger change:** this supplies a sharp method no-go for the nonabelian Griffiths/monotonicity SU(2)-extension attack (C09-L4 primary; C09-L7/C09-L2 secondary), closing the question of whether the Tanaka SU(3) three-sheeted coefficient carries over to SU(2); it does not close any actual-Wilson target.

## 5. Reproduction

From the report directory (pure Python 3 stdlib, deterministic, no network):

```
python3 checks.py
```

It prints 30 PASS / 0 FAIL lines and ends with `SUMMARY: PASS=30 FAIL=0`; see `checks.log`. All geometry is embedded in `geometry.py` from the CC BY 4.0 source `raw/src/main.tex` (downloaded `https://hexagonmath.org/src/2612.04204v1`); no sibling code is imported or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
