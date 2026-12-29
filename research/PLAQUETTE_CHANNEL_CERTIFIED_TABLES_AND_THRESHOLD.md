# Certified finite tables and an explicit small-coupling threshold for plaquette-channel coherence in four-dimensional SU(2) Wilson lattice gauge theory

## Summary

This note provides reproducible exact finite computations supporting the first-order and small-coupling structure of plaquette-channel coherence for four-dimensional SU(2) Wilson lattice gauge theory. The results are exact lattice enumerations, exact rational constants, and an elementary rigorous real-analytic majorant. They do not assert an all-order coherence theorem. The computations are pure standard-library Python, deterministic, read no external files, and include a corruption-control suite in which each of 27 single-constant mutations is detected.

## 1. Two coarse block maps must not be mixed

On a periodic `8^4` fine lattice (16384 fine links, 24576 unit plaquettes):

- The direction-staggered pairing (each fine link assigned to the two-link path obtained by rounding only its direction coordinate down to even) assigns all `16384/16384` fine links; every unit plaquette touches four distinct coarse paths, and all 4-path sets are distinct (0 collisions).
- The canonical even-site straight-path map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` (fine link assigned iff all transverse coordinates are even) assigns `2048/16384 = 1/8` of fine links. Exactly `18432/24576 = 3/4` of unit plaquettes have no assigned links and `6144/24576 = 1/4` have two assigned links (never four); the two assigned links belong to distinct perpendicular coarse paths, and the resulting `6144` path pairs are all distinct.

For the staggered map, independent enumeration for even cube side `n'=2,4,6,8,10,12` reproduces the active-anchor counts `3 n'^2` (base-in-cube convention, all four-path patterns `(cut,cut,out,out)`) and `5 n'^2` (closed-link convention, breakdown `2 n'^2` one-cut + `2 n'^2` three-cut + `n'^2` four-cut); fixed coarse-path signed cut counts are `n'^3` for each sign in both conventions for `n'=2,4,6,8`.

For the canonical map, the nonzero-anchor census of the two-path channels at `n'=2,4,6,8` is:

| `n'` | base-in-cube parities `(0,0),(1,0),(0,1),(1,1)` | closed-link convention (all four parities) |
|---:|---|---|
| 2 | `4, 4, 4, 8` | `8, 8, 8, 8` |
| 4 | `16, 16, 16, 32` | `32, 32, 32, 32` |
| 6 | `36, 36, 36, 72` | `72, 72, 72, 72` |
| 8 | `64, 64, 64, 128` | `128, 128, 128, 128` |

This is `n'^2, n'^2, n'^2, 2n'^2` in the base-in-cube convention and `2n'^2` per parity in the closed-link convention; maximum channel size is `2n'^2`. A cruder active-anchor count (`20` at `n'=2`, `144` at `n'=4` for the even-even plaquette) is reproduced and shown to overcount relative to the nonzero counts `4`, `16`.

## 2. Exact coarse-plaquette trial law

For the canonical map, the gauge-invariant `2x2` coarse-plaquette trial has exact first-order coherence ratio

`R(n') = n'(7n'^2+8)/(5n'+8)`,

from `N=n'^2(7n'^2+8)/16`, `D=n'(5n'+8)/16`. Exact values for even `n'=2,...,20` are `4, 120/7, 780/19, 76, 3540/29, 3048/17, 3220/13, 3600/11, 20484/49, 520`. The normalized ratio `R/n'^2=(7n'^2+8)/(n'(5n'+8))` satisfies the exact strict gaps

`7/5 - R/n'^2 = 8(7n'-5)/(5n'(5n'+8)) > 0`,  `2 - R/n'^2 = (3n'^2+16n'-8)/(n'(5n'+8)) > 0`

for every even `n'>=2`; in particular `R/n'^2 < 7/5 < 2` at finite `n'`, approaching `7/5` from below. Also certified: `2n'^2 <= n'^3` (equality only at `n'=2`); at `n'=4` the leading weighted trial constants are `L_1=1/80`, `W_1=3/224`; the two leading-order anchor leakage functions have equal squared norm and inner product `1/16`; and the aggregate leading squared norm is `(7n'^4+8n'^2)/16` (`9, 120, 585, 1824, 4425, 9144` at `n'=2,4,6,8,10,12`).

## 3. Second-order boundary-shell audit

For a single coarse-path trace observable and base-in-cube cubes, an exhaustive enumeration at `n'=2,4,6,8` of all plaquette pairs `(p,q)` through the two fine halves of a fixed coarse path shows that the parity-allowed pairs are exactly the `r^2` low-face pairs, with zero exceptions (8, 192, 1080, 3584 anchors; 24, 216, 720, 1680 allowed pairs). A possible corner-anchor exception was tested and refuted: every candidate extra pair contains an odd-multiplicity interior link.

The exact second-order shell data for `n'=2,...,16` are:

| `n'` | anchors containing both halves `(n'-1)n'^3` | cut `2n'^3` | deep `(n'-2)^4` | low-face support `(n'-1)(n'^3-(n'-1)^3)` | total low-face norm |
|---:|---:|---:|---:|---:|---:|
| 2 | 8 | 16 | 0 | 7 | `3/32` |
| 4 | 192 | 128 | 16 | 111 | `27/32` |
| 6 | 1080 | 432 | 256 | 455 | `45/16` |
| 8 | 3584 | 1024 | 1296 | 1183 | `105/16` |
| 10 | 9000 | 2000 | 4096 | 2439 | `405/32` |
| 12 | 19008 | 3456 | 10000 | 4367 | `693/32` |
| 14 | 35672 | 5488 | 20736 | 7111 | `273/8` |
| 16 | 61440 | 8192 | 38416 | 10815 | `405/8` |

The total low-face norm equals `3(n'-1)n'(n'+2)/256 = (3/256)n'^3+(3/256)n'^2-(3/128)n'` exactly. The nine second-order trace words reduce cyclically to nine distinct classes, so exact free-group trace orthogonality gives Gram matrix `I_9` and per-anchor norm squared `r^2/256`.

## 4. Explicit small-coupling positivity threshold

For a finite four-dimensional torus with `P` unit plaquettes (`P=96 L^4` on side `2L`), consider the two coarse-plaquette anchors whose leading cross inner product is `beta_W^2/16 + O(beta_W^3)`. Using a bounded-function majorant for the conditional-expectation quotient (`|F_1|<=P`, derivative orders up to three) one obtains the explicit constant

`eps_cert(P) = 1/(16,346,112 P^3)`.

For every real `0 < |beta_W| < eps_cert(P)`,

`<W_x(beta_W), W_y(beta_W)>_{beta_W} >= beta_W^2/16 - 1,021,632 P^3 |beta_W|^3 > 0`.

The majorant constants are `K=(1,16,126,1430)`, `H=(4,32,252,2860)`, `V=(8,128,2032,35632)`, `U=(64,2048,65280,2130688)`, and `M=6,129,792 P^3` for `|g'''(beta)|`. Explicit values:

| side `2L` | `P` | `eps_cert(P)` exact | decimal |
|---:|---:|---|---:|
| 4 | 1536 | `1/59236326385385472` | `1.688153e-17` |
| 6 | 7776 | `1/7685696418597568512` | `1.301118e-19` |
| 8 | 24576 | `1/242631992874538893312` | `4.121468e-21` |
| 10 | 60000 | `1/3530760192000000000000` | `2.832251e-22` |
| 12 | 124416 | `1/31480612530575640625152` | `3.176558e-23` |

At `beta_W = eps_cert(P)/2` the exact certified positive lower bound is `beta_W^2/32`. The threshold is intentionally conservative (tiny coupling, non-uniform in volume); it replaces an existential small-coupling constant by an explicit rational one and makes no claim at moderate or large coupling.

## 5. Deterministic verification and corruption controls

A single self-contained standard-library script reproduces all tables and identities. Result: `79` checks pass, `0` fail. A second identical run gives the same output hash. The script then runs `27` single-constant corruptions of the claimed constants and formulas; all `27` are detected by at least one failing check.

## Scope

The enumerations and rational identities are exact finite lattice statements. The small-coupling threshold is an elementary real-analytic bound for four-dimensional SU(2) Wilson on a finite periodic torus at tiny coupling, conditional only on the known leading coefficient `1/16` for the specified coarse-plaquette anchors. No all-order plaquette-channel factorisation or all-order coherence inequality is proved or refuted here; no continuum, mass-gap, or Clay consequence is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
