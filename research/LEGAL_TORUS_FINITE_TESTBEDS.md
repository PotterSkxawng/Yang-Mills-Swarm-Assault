# Exact finite-subgroup and legal-torus testbeds for t=2 critical-value membership (C17-L3)

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact exhaustive finite computation, testbed): on the 2D `L=2` torus, the binary tetrahedral group `2T ⊂ SU(2)` (order 24) has `24^5 = 7,962,624` gauge-fixed configurations, `3360` exact SU(2)-critical configurations, with critical action spectrum `A = 0:168, 2:96, 4:2832, 6:96, 8:168`; `Q8` (order 8) has `8^5 = 32768` configurations, `608` critical, spectrum `A = 0:40, 2:96, 4:336, 6:96, 8:40`. In **both** groups every action-2 critical configuration is one of the same `96` single-`(-I)`-plaquette `Q8` configurations (all four plaquette traces `2w=(-2,2,2,2)`; `24` Q8 / `8` 2T conjugation orbits in the tree gauge slice). `2T` adds non-`Q8` critical points only at `A=4` (trace pattern `(-1,-1,1,1)`, `1728` configs). Any 2D-lift to a square legal `L^4` torus scales action by `L^2`, so the least positive lifted action is `2·64 = 128 ≠ 2` at `L=8`.
  2. `PROVED` (exact algebra + finite check): no 2D complexified-U(1) critical value on an `L×L` lattice equals `2/L^2` for any `L≥2`; hence no 2D-lift with transverse links `1` gives 4D action `2` on any square legal `L^4` torus (`L≥8`). Critical 2D U(1) values are `N - d cos(π(2k-j)/d)`, `N=L^2`, `d=N-2j≠0` (and `N` for `d=0`); the target equation forces a rational cosine `(N^2-2)/(Nd)`, excluded by Niven plus `N=L^2≥4`. Machine-checked for all `89,470` `(L,j)` pairs with `2≤L≤64` (plus `32` `d=0` cases).
  3. `PROVED` (exact combinatorial certificate, legal `L=8`): in the central `{0,±I}` sector on `L^4`, no nonzero closed `Z_2` 2-cocycle has support weight `≤5`; a link star has weight `6` and is closed, so the minimum nonzero central action is `12` on `L=8` (and `L=2,3,4`). Wrapping planes have weight `L^2=64` and action `128`. Thus `2∉V_crit` in the central sector on legal `L=8`.
  4. `PROVED` for the listed real constant-link sector only: on `L=8`, constant-link real critical values are `4096·{0,2,4,9/2,6,8,10,21/2,32/3}`, none equal to `2`; the lift target `2/L^4=1/2048` is absent. Complex constant-link critical values are **not** exhaustively classified (known witnesses scale to `0,-8192,18432`, none `2`); no absence claim is made there.
  5. `OPEN`: actual legal-torus (`L≥8`) membership `2∈V_crit(L)` in the general noncentral real and nonabelian complex SU(2) sectors, and all actual 4D SU(2) Wilson `(H2)`/Borel-consequence theorems.
- **Scope.** All new statements are exact finite-dimensional testbed statements. Finite subgroups of `SU(2)` are genuine `SU(2)` configurations, but only on the 2D `L=2` torus (and its lifts); they are not legal 4D `L≥8` tori. Absence in a finite subgroup does not prove absence in `SU(2)`; presence in a non-legal or 2D-lift box does not prove presence at `t=2` on legal tori. No actual 4D SU(2) Wilson existence/H2/mass-gap theorem is claimed.
- **Constants.** `|Q8|=8`, `|2T|=24`; gauge-fixed free-link counts `5`; critical counts `608` / `3360`; action-2 critical counts `96` / `96`; 2D lift factor `L^2=64` at `L=8`; central minimum weight `6` (action `12`), wrapping plane weight `64` (action `128`); constant-link lift target `1/2048`; 2D U(1) checks `89,470 + 32`.
- **Files.** `CLAIM.md`, `certify.py`, `enum_finite.c`, `run_all.sh`, `crit_q8.txt`, `crit_2t.txt`, `q8.log`, `t2.log`, `certify.log`, `REPORT.md`.
- **One-line public summary.** Exact finite-subgroup, 2D complexified-U(1), and central-cocycle testbeds exclude several candidate mechanisms for an action-2 critical value on legal `L≥8` tori while leaving the general noncentral real and nonabelian complex SU(2) sectors open.
- **Opening exploited.** The seed finite legal-torus exclusions (central parity, constant-link, abelian flux, 2D U(1), lift of the non-legal `(2,2,1,1)` saddle) and the one-vertex constrained-spin toy cancellation, together with the exact series/Borel ledger as the `t=2` consumer context.
- **Ledger item moved.** `C17-L3`: three sharpened certified sector verdicts (finite-subgroup 2D `L=2` spectrum and lift scaling; all-square-`L` complexified 2D U(1) lift exclusion; central `{0,±I}` minimum-weight/action certificate on legal `L=8`), plus explicit scope guards for `C17-L7`/`C17-L8`. The general legal-torus `2∈V_crit(L)` question remains `OPEN`.

---

## 1. Finite-subgroup exact census on the 2D `L=2` torus

Write links as unit quaternions `U = w + xi + yj + zk` corresponding to `wI - i(xσ1+yσ2+zσ3) ∈ SU(2)`; the Wilson plaquette action is `A = Σ_p (1 - Re U_p)`, i.e. `1 - ½ tr U_p`. We use exact coordinates scaled by 2 (integers). A spanning tree is fixed to identity: `U1(0,0)=U2(0,0)=U2(1,0)=1`; the five free links are `U1(1,0), U1(0,1), U1(1,1), U2(0,1), U2(1,1)`. Every gauge orbit meets this slice; residual gauge transformations preserving the slice are simultaneous constant conjugations by `G`.

Criticality was tested in the full `SU(2)` action: for a link `U` varied by `U ↦ (1+½ε)U`, the exact gradient is a sum of cyclic rotations of adjacent plaquette holonomies. The implementation was validated against exact dual-number differentiation on random configs for all `8` links × `3` Lie-algebra generators. `enum_finite.c` enumerates the whole gauge slice exactly; `certify.py` re-parses every critical row, recomputes action and gradient exactly, and counts conjugation orbits in the slice.

Results (`q8.log`, `t2.log`, `certify.log`):

| group | gauge-slice configs | critical configs | critical action spectrum `A:count` |
|---|---:|---:|---|
| `Q8` | `32,768` | `608` | `0:40, 2:96, 4:336, 6:96, 8:40` |
| `2T` | `7,962,624` | `3360` | `0:168, 2:96, 4:2832, 6:96, 8:168` |

- `Q8` critical trace patterns: `A=0` all `(2,2,2,2)`; `A=2` all `(-2,2,2,2)`; `A=4` `(-2,-2,2,2)` (240) and `(0,0,0,0)` (96); `A=6` `(-2,-2,-2,2)`; `A=8` `(-2,-2,-2,-2)` (here entries are `2w`).
- `2T` has the same action-2 set: all `96` action-2 critical slice configs have all links in `Q8` and coincide exactly with the `Q8` action-2 rows (`certify.py` assertion). At `A=4` it has the `1008` `(-2,-2,2,2)`, `96` `(0,0,0,0)` and additionally `1728` non-`Q8` configs with `(-1,-1,1,1)`.
- Gauge-slice orbits under constant conjugation: `Q8` `A=2`: `24`; `2T` `A=2`: `8` (full gauge group; lattice translations/rotations may further identify, not claimed).

**Lift scaling (`PROVED` arithmetic).** A 2D configuration on two coordinates extruded as identity on the other two directions of an `(L1,L2,L3,L4)` torus has 4D action `L3 L4 · A_2D`. On the square legal torus `8^4`, `L3 L4=64`. The least positive critical action in both finite subgroups is `2`, so every such 2D lift has action `≥128` and none equals `2`. This reproduces and sharpens the known non-legal `(2,2,1,1)` `t=2` mechanism: the action-2 finite-subgroup branch is the same single-`(-I)` saddle and is not a legal-torus branch.

## 2. Complete 2D complexified U(1) critical values and lift exclusion

Let `θ_p` be the plaquette angles of a U(1) connection on an `L1×L2` torus. Criticality gives `sin θ_p = s` constant on the connected dual torus, so each `θ_p mod 2π` is either `α` or `π-α` with `sin α=s`. Let `n_+` plaquettes equal `α` and `n_- = j` equal `π-α`, `N=n_+ + n_-`, `d=n_+ - n_- = N-2j`. Total flux quantization (`Σ θ_p ≡ 0 mod 2π`) gives `d α + π j = 2π k`, so `α = π(2k-j)/d` and

\[
A_{2D} = N - d\cos\alpha \qquad (d\ne 0), \qquad A_{2D}=N \quad (d=0, j\ \text{even}),
\]

with all values real algebraic even after complexification (the equations fix `α` to a rational multiple of `π`). On a square `L×L` torus (`N=L^2`), a 2D-lift with transverse links `1` to `L^4` has 4D action `L^2 A_{2D}`; action `2` requires `A_{2D}=2/L^2=2/N`, i.e.

\[
\cos\alpha=\frac{N-2/N}{d}=\frac{N^2-2}{Nd}.
\]

The right side is rational, so by Niven's theorem `cos α ∈ {0,±1,±1/2,±1}`. For `N=L^2≥4`: `0,±1` would require `N | 2`; `±1/2` gives `2(N^2-2)=±Nd`, hence `N | 4`, forcing `N=4` (`L=2`) and then `|d|=7>N=4`. No solution exists for any `L≥2`. `certify.py` independently checks all `89,470` `(L,j)` pairs for `2≤L≤64` (and `32` `d=0` cases): zero hits. Therefore no 2D complexified-U(1) lift with transverse links `1` produces action `2` on any square legal `L^4` torus; the abelian 2D route is closed for all `L≥8`.

## 3. Central `{0,±I}` sector and constant-link real sector on legal `L=8`

A configuration whose plaquette holonomies are all `±I` is automatically SU(2)-critical (all plaquette vector parts vanish) and has action `2·|S|`, where `S` is the set of `-I` plaquettes. Cube-product consistency requires `S` to be a closed mod-2 2-cocycle on the 4D cubical complex. Each face lies in 4 cubes. For a canonical face `f`, any closed support containing `f` with weight `≤6` has all other faces among the `20` faces sharing a cube with `f`; exhaustive subset checks on those neighbours are exact. On `L=2,3,4,8` no nonzero closed support of weight `≤5` exists, while a link star (6 faces around one link) is closed. Hence the minimum nonzero central action on `L=8` is `12` (`≠2`); wrapping planes have support `L^2=64` and action `128`. This gives an exact legal-`L=8` certificate for the central sector (no `L=2` degeneracy appears in 4D).

For real constant-link critical points on `L^4`, the complete `L=1` value list `{0,2,4,9/2,6,8,10,21/2,32/3}` scales by `L^4=4096`; none equals `2`, and the lift target `2/L^4=1/2048` is absent. This covers only the real constant-link sector; complex constant-link critical values remain unclassified (known complex witnesses scale to `0,-8192,18432`, none `2`, but that is not an exhaustive absence statement).

## 4. Toy-to-Wilson overclaim audit (scope guards)

1. **Finite-group presence is actual SU(2) but not legal 4D.** The `Q8`/`2T` action-2 critical points are genuine `SU(2)` critical configurations on the 2D `L=2` torus; extruded to `8^4` they give action `128`, not `2`. The known 4D action-2 saddle lives on `(2,2,1,1)`, which is non-legal; it does not settle legal `L≥8`.
2. **Finite-subgroup absence is not SU(2) absence.** A finite subgroup is a proper subset of `SU(2)`; negative results inside `Q8`/`2T` can never exclude noncentral `SU(2)` critical points. (Here action `2` is present in the testbed; `2T` only adds extra critical points at `A=4`.)
3. **2D U(1) exclusion is abelian-only.** Section 2 excludes complexified abelian 2D lifts with trivial transverse links; it says nothing about nonabelian complex `SL(2,C)` saddles or truly 4D complex configurations on legal `L≥8`.
4. **Central and constant-link exclusions are sector statements.** They do not exclude noncentral real or nonabelian complex critical values on legal `L≥8`.
5. **Constrained spin-sum toy cancellation does not transfer.** The one-vertex `C_m` fact `2∉V_m` and cancellation in its full spin sum do not imply a larger Borel disk (new singularities appear below `2` for `m≥7`) and are not a 4D Wilson theorem.
6. **Borel consumer status.** Every finite term still has nearest singularity `t=2<c*=3π²/11=2.691710…`; the exact series/Borel ledger is unaffected by these testbeds, and actual 4D SU(2) Wilson `(H2)`/mass-gap remains `OPEN`.

## 5. Reproducibility

`./run_all.sh` compiles `enum_finite.c` (`cc -O2`), runs the `Q8` and `2T` censuses (`q8.log`, `t2.log`, `crit_q8.txt`, `crit_2t.txt`), then runs `python3 -u certify.py` writing `certify.log`. Final line: `TOTAL: 26 PASS / 0 FAIL` (runtime ~4 s on the test host; pure C + Python 3 stdlib, exact integer/Fraction arithmetic, no floating point in any claim). `CLAIM.md` records the lane claim and scope. All inputs are self-contained in this directory; no external or unlicensed material is used.

**Final label ledger.** `PROVED`: finite-subgroup 2D `L=2` exact critical spectra and action-2 classification (`Q8`,`2T`); 2D lift scaling obstruction (`≥128≠2`); all-square-`L` complexified 2D U(1) lift exclusion; legal-`L=8` central-cocycle minimum weight `6`/action `12` certificate; listed real constant-link `L=8` arithmetic. `OPEN`: legal-torus `2∈V_crit(L)` in general noncentral real and nonabelian complex SU(2) sectors; complex constant-link full classification; actual 4D SU(2) Wilson H2/existence/mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
