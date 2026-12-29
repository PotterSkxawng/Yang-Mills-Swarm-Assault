# Exact finite testbed and constant table for the curvature-frame source condition (SD)

## Summary

We give an exact, deterministic, reproducible certificate (pure Python 3 standard library; integer and rational arithmetic only; no file or network reads; no floating point in any assertion) for three finite pieces of the curvature-frame source condition `(SD)` used in the Euclidean-covariance theorem for lattice Yang-Mills:

1. **B4 curvature-frame representation constants.** For the 21-dimensional curvature-frame index space `F = Sym^2(Lambda^2 R^4)` and the hypercubic group `B4` (signed permutation matrices):
   - `|B4|=384`, `|B4+|=192`;
   - orthogonal B4-invariant decomposition `F = F0 ⊕ A ⊕ W` with `dim F0=2` (`S`, pseudoscalar `omega`), `dim A=9` (image of `Sym^2_0 R^4`), `dim W=10`, and `dim V19 = dim(A⊕W) = 19 = dim F0^perp`;
   - `F` is multiplicity-free with seven irreducible components of dimensions `1,1,3,2,6,6,2`; `dim End_{B4}(F)=7`;
   - `omega` transforms by `det(R)`; `Hom_{B4}(R^4,F)=Hom_{B4}(Lambda^2,F)=Hom_{B4}(Lambda^2⊗det,F)=0`; `dim Hom_{B4}(Sym^2 R^4,F)=3`, spanned by the explicit maps `A`, `deltaD`, `deltaS`;
   - contact maps `K: Lambda^2 -> End F`: `dim Hom_{B4}(Lambda^2,End F) = dim Hom_{B4}(Lambda^2,End V19) = 10`, while `Hom_{B4}(Lambda^2,End F0)=0` and the mixed `F0↔V19` terms vanish, so every B4-equivariant `K` annihilates the scalar part and preserves `V19`;
   - `Tr D(-1)|V19 = 19`, `Tr D(3-cycle)|V19 = -2`; `Fix(B4+) = F0` (dim 2), `Fix(B4) = span{S}` (dim 1).

2. **Exact 4D finite-group open-box frame/two-frame cumulant testbed with positive non-Gibbs perturbation.** On the 4D `Z_2` lattice-gauge open hypercube box `{0,1}^4` at `q=2` (`V=16, E=32, P=24`, 17 free links after spanning-tree gauge fixing, `N=2^17=131072` orbits):
   - exact integer weights `W(U)=4^{#positive plaquettes}`, `W_min=1`, `W_max=4^24`, partition sum `Z=769554812890625`; every plaquette expectation equals `7335438171/9850301605`;
   - all `32·4613 = 147,616` retained `ell=10` link-flip Schwinger-Dyson rows and all `32·131072 = 4,194,304` (link,loop) dual identities hold exactly;
   - the curvature-frame field `J_{PQ}(x)=chi_{P(x;P)⊕P(x;Q)}` gives 336 insertions (21 components at each of 16 vertices; 145 distinct characters, max cycle length 8). Exact frame means are diagonal `1`, adjacent plane pairs `1203310881/1970060321 ≈ 0.610799`, complementary plane pairs `28284608313/49251508025 ≈ 0.574289`;
   - the exact `336×336` two-frame cumulant matrix is symmetric and positive semidefinite. Exact finite-volume maxima `C2(d)` of `|Cov|` for distinct vertices at Hamming distance `d`:

     | d | max \|Cov\| (exact) | decimal |
     |---|---|---|
     | 1 | `2433180592045626880/3881137668378623041` | 0.6269245773 |
     | 2 | `584768183801580665856/2425711042736639400625` | 0.2410708339 |
     | 3 | `922637944152656640/3881137668378623041` | 0.2377235808 |
     | 4 | `5621577244422248448/97028441709465576025` | 0.0579374165 |

     (separated maximum `0.6269245773`; all-pair/same-vertex maximum `0.6701919341`);
   - exact B4 covariance: the 384 signed permutations act on the box and induce bijections on all 131,072 loop characters preserving all exact expectation numerators, and permute the frame components compatibly;
   - all `32·145 = 4,640` distinct frame-insertion SD rows hold exactly;
   - the length-16 loop `z*=85` is a genuine closed 1-cycle and misses all `32·4613·8 = 1,180,928` retained row-support triples. The positive non-Gibbs measure `4W'=4W+chi_{z*}` (`4W'≥5>0`, `sum 4W'=4Z`) reproduces all 4613 loop moments of length `≤10`, all 147,616 retained `ell=10` SD rows, all 4,640 frame SD rows, and all frame means and frame second moments, while shifting the physical loop `z*` by exactly `eps=32768/769554812890625 ≈ 4.2580462692×10^-11`.

3. **Exact SU(2) colour algebra, single-plaquette series and interval table.**
   - Symbolic 6-variable polynomial identities: `Num Num^dag = D^2 I`, `det Num = D^2` for `Num=(1−rho²)I+2iK`; Fierz `Σ_a tr(T_a M)tr(T_a N) = 1/2 tr(MN) − 1/4 tr(M)tr(N) = 1/4[tr(MN)−tr(M^{-1}N)]`; `tr(M)tr(N)=tr(MN)+tr(M^{-1}N)`; `Σ_a T_a^2=3/4 I`; `tr(M^2)=tr(M)^2−2`; leading-beta check `(3/4)(1/2)=3/8=(1/8)(2−(−1))`.
   - Exact SU(2) Haar trace moments `h_{2m}=Catalan_m` (`1,1,2,5,14,42,132,429,1430,4862`), `h_{odd}=0`; exact single-plaquette IBP recurrence `4k m_{k−1}−(k+3)m_{k+1}+x(4m_k−m_{k+2})=0` coefficient-wise in `Q[[x]]` for `k=0..6`, degree `≤10`; `m_1(x)=x−x^3/6+x^5/24+…`, parity `m_k(−x)=(−1)^k m_k(x)`.
   - Exact sharp `x=1,N=4` interval: `alpha∈(866001/10^6,866002/10^6)` unique root of `13s^3+23s^2−62s+28`; `beta∈(866387/10^6,866388/10^6)` unique root of `−s^4+342s^3+648s^2−1944s+976`; winding-6 loop `W_6(s)=2882−3327s` exactly, with `[2882−3327·beta, 2882−3327·alpha] ⊂ [−118219/250000, 814673/1000000]=[−0.472876,0.814673]`; Gibbs value `s_G(1)=2I_2(2)/I_1(2)` strictly inside `(alpha,beta)` via exact Bessel rational brackets; rational interior witness `s_0=4331/5000` with all leading principal minors of the moment matrices strictly positive.
   - Inherited consumer constants re-certified exactly: `C*=1708/25`, `q=3416/3425`, `1−q=9/3425`, `0.002631195<log(3425/3416)<0.002631196`, `delta_10^max>1/8192>delta_11^max`, `R1(b)=2b+b^2`, `625/256·16/625=1/16`.

## Checks and corruption controls

The single deterministic script runs to `SUMMARY PASS=67 FAIL=0 CORRUPTION_PASS=22 CORRUPTION_FAIL=0 TOTAL=67` in about 12 seconds. Every block has corruption controls: deliberately corrupted inputs (dropped group element, perturbed irreducible character, wrong sign, wrong dimension, wrong trace, shifted partition sum, wrong SD kernel sign, wrong RHS, non-positive weights, wrong normalization, broken box covariance, flipped perturbed numerator, shifted bracket, wrong Catalan value, wrong constant, etc.) are fed to the same detectors and must be rejected; all 22 are rejected. All arithmetic is exact integers/Fractions.

## Scope

- The representation certificate is exact finite-group linear algebra over the rationals.
- The 4D box testbed is `Z_2` finite-group lattice gauge theory on an open `2^2×2^2` box with 3 plaquettes per link, not the 6-plaquette periodic-torus incidence, and max loop length 32. The `Z_2` reduction of the curvature frame has sign-valued components and is orientation-insensitive; only the S4 plane permutation acts on component labels. It is **not actual 4D SU(2) Wilson theory**.
- The single-plaquette results are 0D SU(2) class-sector / symbolic algebra statements.
- The source condition `(SD)` for actual 4D SU(2) Wilson-uniform signed cumulant bounds, joint Schwartz bounds uniform in cutoff and volume, convergence along the common extraction, translation/B4 covariance and the derivative rule for the curvature-frame field set, in particular for lists with two frame insertions plus scalar spectators-remains **OPEN**. Nothing here proves or refutes actual Wilson existence, uniqueness, mass gap, continuum limit, or OS axioms.

## Reproducibility

Run `python3 certificate.py > certificate.log` with Python 3; expected final line `SUMMARY PASS=67 FAIL=0 CORRUPTION_PASS=22 CORRUPTION_FAIL=0 TOTAL=67`. No external packages, files, or network access are used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
