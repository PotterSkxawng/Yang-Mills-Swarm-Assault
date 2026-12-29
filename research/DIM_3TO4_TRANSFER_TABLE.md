# Three-dimensional lattice-gauge proofs do not transfer to four dimensions: exact replay and dimension-transfer table

## Summary

We independently re-checked the three-dimensional SU(2) Wilson lattice-gauge cohort and asked which of its constants and proof steps survive dimension transfer to four dimensions. The supplied verification scripts replay cleanly, and the 2+1D coarse-grid overlap bound reproduces exactly, including its rational value and exponent. However, every 3D-specific constant and proof step changes in four dimensions, and the final flatness/compactness geometry used in the 3D papers is obstructed in 4D by instantons. Only one general-dimension block-joining bound has an exact 4D translation, with changed constants; it bounds finite-volume transfer eigenvalues and is not a mass-gap or continuum theorem.

## Source cohort (CC-BY-4.0, unrefereed, AI-assisted)

- Four Yates 3D records (Zenodo terminal ids 25556499, 25558085, 25562170, 25565711; concept twins 25556498, 25558084, 25562169, 25565710 are aliases of the same payload), each with a PDF and a scripts.zip.
- Francescato, Hexagon 2612.00919v3 and 2612.03348v2 (three-dimensional Wilson SU(2) transfer-matrix gap/area law), CC-BY-4.0.

## Replay results

- MD5/size of all 8 twin-pair files match Zenodo metadata and the earlier manifest: 4 twin pairs, one payload each.
- Four supplied `verify.py` scripts (fixed RNG seeds 1808/1220/1820/5; pinned Python 3.12.15 + numpy 2.2.6 + scipy 1.15.3) pass 13/13, 9/9, 4/4, 13/13 = 39/39 checks, exit 0.
- The 2+1D comparator script (25585794) passes 12/12, exit 0.

## Exact 2+1D comparator

With `F(x)=sum_{m>=0} x^m/(m!(m+1)!)`, `v_4=l(2)^2/l(4)=F(1)^2/F(4)` lies in the exact rational bracket `[0.51849677487093907881, 0.51849677487093907882]`. Hence `v_4^300` lies in `(1e-86,1e-85)` and equals `2.653e-86` (`300 log10 v_4 = -85.57618`), the lower-bound base `96^-300` has `log10 = -594.68136`, `8 sqrt(2/pi)=6.383076<6.39`, and `k(4)=0.71500335`. Formal substitution of a 3D-spatial plaquette count `20^3-10^3=7000` gives `v_4^7000<1e-1996` (log10 -1996.78); this is a count substitution on the 2+1D theorem, not a 4D theorem.

## Exact dimension-transfer table (d = spatial dimension)

| Quantity | d=3 | d=4 |
|---|---:|---:|
| plaquettes per link | 4 | 6 |
| neighbours of a link | 12 | 18 |
| links at a vertex / further endpoint links | 6 / 5 | 8 / 7 |
| Hessian norm bound | 16 | 24 |
| force constant in `|tau| <= c lambda` | sqrt(35) | sqrt(63) |
| rotated-link positive index / counterexample threshold | 16 / m>=16 | 24 / m>=24 |
| force support links | 13 | 19 |
| staples per link | 4 | 6 |
| Sobolev exponent / max bound | 6 / h^-1/2 | 4 / h^-1 |
| boundary threshold | d(x)^-3/2 | d(x)^-2 |
| scale-invariant energy exponent | 1 | 0 |
| Green / heat-kernel exponents | -1 / -3/2,-3/4 | -2 / -2,-1/2 |
| force exponents `T2`, `T-1` | `T2^{4/3}`, `T-1^4` | `T2^2`, `O(1)` |
| electric centre sectors / parity colours | 4 / 4 | 8 / 8 |
| cube defect factor / cube plaquette planes | 8 / 3 | 16 / 6 |
| purity threshold (spacetime D) | 1/19 | 1/69 |
| closed-form `delta*`, `K`, `K delta*` | 1/128, 28, 7/32 | 1/512, 120, 15/64 |
| block-joining constants (general-D theorem) | 3, 12, 4 | 5, 20, 6 |

All integer entries are verified by brute-force enumeration at d=3 and d=4 and exact formulas; the `sqrt(35)->sqrt(63)` change follows from the exact minimax value `sqrt(4d^2-1)`.

## 3D-only steps and obstruction

- Francescato 2612.00919v3 fixes `d=3`, uses `2^d=8` and `4d=12`, four electric centre sectors, three-sided tori/cubic group and the cube identity `8*3l^3=3(2l)^3`. Its certified seeds are 3D cell computations only.
- Francescato 2612.03348v2 states explicitly that "Four dimensions and other gauge groups are not treated" and that no continuum statement is made.
- All four Yates papers are stated on `Z^3`. Their final `lambda=0` flatness step uses a continuum theorem on `R^3` (nonzero semisimple curvature gives infinite Morse index) and stable Yang-Mills geometry on `R^3`. In 4D this is false: BPST instantons are finite-action nonzero-curvature stable critical points. 4D is also the critical Sobolev dimension (6->4), so the 3D subcritical compactness step does not transfer.
- The only clean exact 4D translation is the general-`D>=2` block-joining eigenvalue bound of Zenodo 25585853: its constants change `2D-3: 3->5`, `4(2D-3)|h|: 12|h|->20|h|`, `2D-2: 4->6`. It is a finite-volume eigenvalue comparison, not a gap or continuum result.

## Verdict

Direct 3D-to-4D transfer of the Francescato and Yates gap, area-law, Hessian and compactness results is blocked by 3D-specific constants and named 3D-only steps. The exact 4D translation of the general-D block-joining bound is finite-volume only. No result here is a 4D SU(2) Wilson mass-gap proof.

## Reproducibility and credits

Deterministic pure-stdlib checker: 84 PASS / 0 FAIL, including corruption controls (mutated MD5, replay log, comparator constants, dimension constants and line-locks). Sources: B. Yates, Zenodo records 25556499, 25558085, 25562170, 25565711, 25585794, 25585853 (CC-BY-4.0, unrefereed/AI-assisted); A. Francescato, Hexagon 2612.00919v3 and 2612.03348v2 (CC-BY-4.0, unrefereed/model-refereed). External theorems are cited as external claims; only the replay, exact arithmetic, combinatorics and line-locks are verified here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
