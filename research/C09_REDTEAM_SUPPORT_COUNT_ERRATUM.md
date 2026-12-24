# Exact refutation of the 6*5^{n-1} support-exploration count in the degree-2 weighted multi-sheet tail

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and proof-architecture audit. No actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, continuum, or Clay theorem is claimed.

## Result

The degree-2 weighted multi-sheet tail bound for strong-coupling SU(2) lattice gauge theory uses the statement that the number of connected plaquette supports of size `n` through a fixed lattice link in `Z^4` is at most `6*5^{n-1}`. That statement is false as written.

Represent a plaquette by its four `Z^4` vertices and fix the link `[(0,0,0,0),(0,0,0,1)]`. Exactly six plaquettes contain this link. Exhaustive canonical enumeration of connected plaquette supports through the fixed link gives:

| `n` | exact count | claimed `6*5^{n-1}` |
|---:|---:|---:|
| 1 | 6 | 6 |
| 2 | **105** | **30** |
| 3 | **2282** | **150** |
| 4 | **53928** | **750** |

Already at `n=2`: each root plaquette has four links, each link has five other incident plaquettes, and the six root plaquettes yield `4*5=20` second plaquettes per root; subtracting the fifteen double-counted root-root pairs gives `6*20-15=105`. The claimed proof's "at most 5 new choices" ignores that a plaquette has four links and that the growing support exposes multiple links. With a fixed root plaquette the exact counts are `1,20,458,11132` for `n=1,2,3,4`, versus the claimed `5^{n-1}=1,5,25,125`.

## Consequence and survival

The written derivation of the degree-2 weighted-tail bound `B_deg2 <= 1.538812106e-5` at `beta=539/1000` is therefore not a complete proof and must be downgraded to a proof sketch with gaps until a valid closed-support growth bound replaces the false lemma. The numerical value is not refuted: independent exact rational Bessel enclosures reproduce `sum_{k=2}^{24} h_k = 0.02846224101231507`, `5*sum h_k = 0.14231120506157535`, and `B_deg2 = 1.538812106141575e-5`, with the `k=2` term contributing `99.99799%`. On the explicitly enumerated closed shells through `n=22`, actual through-link support counts are far below `6*5^{n-1}` (for example `1,654,224` versus `2.86e15` at `n=22`), so the numerical conclusion is expected to survive; the all-order growth bound remains open. Any convergence or no-go argument that explicitly invokes the uniform `6*5^{n-1}` support count inherits the same gap.

## Independent checks

- Exact link-matching weights from `L(kvec)=2^m/(m+1)! * nadm(kvec)` (`2m=sum k_i`): `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(1,1,1,1,2)=4`, `L(1,1,1,1,1,1)=5`; degree-2 formula `L(k,k)=2^k/(k+1)`.
- Seam normalized-factorization obstruction: `R(t)=L(2t,2t,2t)/L(2t,2t)^{3/2}` has `R(1)^2=3`, and `R(t+1)/R(t)>2` follows from the positive-coefficient polynomial `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`, with ratio limit `64/27`.
- Cap aggregates: `4056` one-doubled-plaquette caps give through-link connected coefficient `11491264/27`, split `670784/9` (`L=32`), `8467712/27` (`L=31`), `1011200/27` (`L=30`); lower cap aggregates `5200/3` and `538720/9`. Local cap multipliers `4/3` (`b=2`) and `2` (`b=4`) follow from `L(1,1,2)/L(1,1)` and `L(1,1,1,1,2)/L(1,1,1,1)`.
- Unweighted multi-sheet family `N_k=12(k!)^{12}((k-1)!)^6`: `N_4 > 3*5^{23}` (ratio `5.717e5`) and `N_7 > 3*5^{41}` (ratio `3.292e33`), confirming that no unweighted exponential count bound holds.
- Minor label correction: in one report the `F=18` cap profiles were swapped; the base link profile is `{2:32}` and the full link-degree profile is `{2:28,3:4}`. The weights `3` versus `260/27` and the aggregate `11491264/27` are unaffected.

## Scope audit

The conditional fixed-coupling lattice-gap certificate at `beta=0.55615` is non-circular only in the sense that it takes the sheet-to-support tree identities, finite-support completeness, and a valid weighted all-order multi-sheet tail as explicit premises; the last remains open and cannot be replaced by the false support-count lemma. Actual 4D SU(2) Wilson weak-coupling, crossover, and mass-gap claims remain open. Positive local loop-gas/FK obstructions in the literature are class-scoped to the stated local pairing basis; spin-channel positivity is not excluded by them.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
