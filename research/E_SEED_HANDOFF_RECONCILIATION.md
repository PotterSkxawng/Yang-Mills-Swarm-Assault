# E-seed handoff reconciliation: exact route atlas, dyadic kernel obstruction, and certified cutoffs

## Summary card

- **Deliverable:** exact implication/boundary atlas for the three fixed-box defect-seed handoffs (Smith one-cutoff split, two-sided continuum-rate handoff, two-box `17ε` handoff), a canonical dyadic inversion theorem, a sharp fixed-box kernel obstruction, explicit abstract counterexample families, and certified cutoff tables with pure-stdlib exact arithmetic.
- **Exact claims and labels:**
  1. `PROVED` (abstract route atlas): generalized one-cutoff split and the two-sided continuum-rate handoff share the triangle `d+η ≤ 2/137`; the two-box handoff is the triangle `d+17ε ≤ 2/137`, mapped into the first by `η=17ε`; Smith's fixed point `(3/274,1/274)` lies exactly on `3/274+1/274=2/137`.
  2. `PROVED` (canonical dyadic inversion): with `ρ_j=ρ(2^jS)`, `δ_j=16ρ_j−ρ_{j+1}`, `ρ_0=ρ_J/16^J+Σ_{j<J}δ_j/16^{j+1}`. Canonicality `ρ(S)=o(S^4)` kills the boundary term and yields `ρ_0=Σ_{j≥0}δ_j/16^{j+1}`, sharp forward constants `16+2^p = 17,18,20,24`, inverse constants `1/(16−2^p)=1/15,1/14,1/12,1/8`, resonance at `p=4`.
  3. `COUNTEREXAMPLE` (abstract positive-partition class): the fixed-box homogeneous mode `(ρ(ℓ_0),ρ(2ℓ_0))=(t,16t)` has zero defect difference at `ℓ_0` but two-box norm `16|t|`; the negative shift `log Z_r≡−1/15` satisfies the raw one-cutoff split but fails absolute `|D_N|≤2/137`; an oscillating family satisfies the two-box condition and `E` but has no `D_∞`; boundary equality `D_∞=2/137` satisfies `E` but not the strict continuum hypothesis.
  4. `PROVED-CONDITIONAL` (actual Wilson, inside the conditional chain): Smith's positivity `D_N>0` (Lemma 10.75 Steps 1/3/6) makes the one-sided Smith form and the two-sided absolute form equivalent on admissible boxes. The two-sided correction is nevertheless required in the abstract class.
  5. `PROVED / CERTIFIED`: exact rational/integer cutoff tables and margins (`2^57<137^10≤2^76`; `2/137−17/4097=345/33017>0`; `119/7500>2/137>7/500` separation).
- **Scope:** exact algebra, finite rational certificates, and abstract counterexample families for the fixed-box defect-seed handoff only. **No actual 4D SU(2) Wilson seed, UV-OS transfer, existence, continuum measure, mass gap, or Clay problem is proved; all remain `OPEN`.** No toy-to-Wilson promotion.
- **Constants:** `2/137`; `3/274+1/274=2/137`; `2/2055`; `17`, `16`; `2/2329`; `1/4658`; `345/33017=5865/561289`; `17/4097=1/241`; `329/137000`; `17,18,20,24,32`; `1/15,1/14,1/12,1/8`; `17/15,9/7,5/3,3`; `119/7500`.
- **Files:** `checks.py`, `checks.log` (46 PASS / 0 FAIL, pure Python 3 stdlib exact `Fraction`/integers, deterministic, no file reads). Line anchors in the deposited Smith TeX snapshot were verified read-only; the submitted arithmetic suite is self-contained.
- **One-line public summary:** Exact route atlas, dyadic kernel obstruction, and certified cutoff tables reconcile the one-cutoff, continuum-rate, and two-box fixed-box defect-seed handoffs.

---

## 1. Setting

For a doubling-closed side class `𝒮⊂(0,∞)`, positive partition functions `Z_r(S)>0`, pressures `F_r=lim_{S→∞}S^{-4}log Z_r(S)`, canonical remainders `G_r(S)=log Z_r(S)−F_rS^4=o(S^4)`, residuals `ρ_{N,K}=G_N−G_K`, and fixed-box defects

`D_r(S)=16 log Z_r(S)−log Z_r(2S)=16G_r(S)−G_r(2S)`,

the pressure cancels because `16F_rS^4=F_r(2S)^4`. With `(Tρ)(S):=16ρ(S)−ρ(2S)`, we have the exact identity

`D_N(S)−D_K(S)=16ρ_{N,K}(S)−ρ_{N,K}(2S)=(Tρ_{N,K})(S)`.

At fixed `ℓ_0`, write `D_r=D_r(ℓ_0)`. Let `E_abs` be `∃K ∀N≥K: |D_N|≤2/137`, and `E_up` the same with `D_N≤2/137`.

## 2. Route atlas

- **Generalized split `S_gen(d,η)`:** `d=|D_K|`, `η≥0`, `|D_N−D_K|≤η`, `d+η≤2/137`. It implies `E_abs` by the triangle inequality. Its sharp region is the triangle `T_1` with vertices `(0,0)`, `(2/137,0)`, `(0,2/137)`.
- **Smith one-cutoff split:** `D_K≤3/274`, `η=C_B e^{-dK}≤1/274`, `|D_N−D_K|≤η`. Since `3/274+1/274=4/274=2/137`, this implies `D_N≤2/137` for all `N≥K`. The point `(3/274,1/274)` lies exactly on `∂T_1`. Without nonnegativity, only the upper bound follows; with `D_N≥0`, `E_abs` follows. The abstract negative shift `log Z_r≡−1/15` has `D≡−1`, `C_B=0`, satisfies the raw split, and fails `|D|≤2/137`.
- **Two-box handoff:** `d=|D_K|`, `ε=sup_{N≥K}max(|ρ_{N,K}(ℓ_0)|,|ρ_{N,K}(2ℓ_0)|)`, `d+17ε≤2/137`. This implies `E_abs`; the maximal universal region is the triangle `T_2` with vertices `(0,0)`, `(2/137,0)`, `(0,2/2329)`, `2/2329=2/(17·137)`. The map `η=17ε` embeds `T_2` into `T_1`. The factor `17` is sharp at `(ρ(ℓ_0),ρ(2ℓ_0))=(ε,−ε)`; with nonnegative residuals the sharp constant is `16` and the region is `d+16ε≤2/137` (zero-reference ceiling `1/1096`). Smith's fixed split uses only `ε≤1/4658=1/(17·274)`, a quarter of the two-box zero-reference ceiling `(2/2329)/(1/4658)=4`.
- **Continuum-rate handoff:** if `D_N→D_∞` at `ℓ_0`, `|D_∞|<2/137`, and `|D_N−D_∞|≤C_p^Dℓ_0^pL^{-γN}`, then `|D_N|≤2/137` for `N≥K` once `C_p^Dℓ_0^pL^{-γK}≤2/137−|D_∞|`. This is the same feasible triangle in `(d_∞,η)` with strict `d_∞<2/137`. Converting a limit bound `|D_N−D_∞|≤η_N=C e^{-dN}` to a reference-at-`K` split gives `|D_N−D_K|≤2η_K` and `|D_K|≤|D_∞|+η_K`, hence worst-case `3η_K≤2/137−|D_∞|`; a directly given Cauchy split `|D_N−D_K|≤η_K` needs worst-case `2η_K≤2/137−|D_∞|`. For `D_∞=0`, `η_K=2^{-K}`, the direct limit route needs `K=7`, the worst-case reference route `K=8`.
- **Direct continuum defect bound versus residual-then-two-box bound:** all-side `(R_p^D)` plus canonicality yields residual `(R_p)` with constant `C_p=C_p^D/(16−2^p)` (Section 3). Feeding that into the two-box handoff costs `17/(16−2^p)`, equal to `17/15` at `p=0`. Exact separation: `C_0^D=7/500` satisfies the direct continuum bound `7/500≤2/137`, while the residual-to-two-box route needs `(17/15)(7/500)=119/7500>2/137`.
- **Non-equivalence:** an alternating family with `ε=1/2329`, `D_K=0`, `(ρ(ℓ_0),ρ(2ℓ_0))=(±ε,∓ε)` has `D_N=±1/137`; the two-box handoff and `E_abs` hold, but `D_N` has no limit, so the continuum-limit hypothesis fails. Conversely `D_K=D_N=2/137`, `ρ≡0`, satisfies the two-box handoff and `E_abs` at equality but fails the strict `|D_∞|<2/137` and Smith's `D_K≤3/274`.
- **Boundary equality:** `D_K=3/274`, `D_N=2/137` for `N>K`, `|D_N−D_K|=1/274`, satisfies the Smith split and `E_abs` but has `D_∞=2/137`, outside the strict continuum hypothesis.

### Reconciliation of the one-sided versus two-sided seed forms

The abstract counterexample `log Z_r≡−1/15` shows one-sided control `D_∞<2/137` does not imply `|D_N|≤2/137`. In the conditional actual-Wilson setting, Smith's Lemma 10.75 proof gives `p_μ(v)≥log Ξ_1>0`, `D(v)≥8p_μ(v)>0`, and `δ_j≥8p_μ(j1)>0` (`sec09.tex:4190,4216,4286`). On such positive defects the one-sided and absolute forms are equivalent. Both the one-sided Smith statement and the two-sided abstract correction are therefore correct in their respective scopes.

## 3. Canonical dyadic inversion and the kernel obstruction

### Lemma (dyadic inversion; `PROVED`)

Let `ρ(S)=o(S^4)` and `δ(S)=16ρ(S)−ρ(2S)`. Put `ρ_j=ρ(2^jS)`, `δ_j=δ(2^jS)=16ρ_j−ρ_{j+1}`. For every `J≥1`,

`ρ_0=ρ_J/16^J+Σ_{j=0}^{J−1}δ_j/16^{j+1}`.

Canonicality gives `ρ_J/16^J=o(1)`, so `ρ(S)=Σ_{j≥0}δ_j/16^{j+1}`. If `|δ(S)|≤C_p^D S^p x` with `p<4`, then

`|ρ(S)|≤C_p^D S^p x Σ_{j≥0}2^{pj}/16^{j+1}=C_p^D S^p x/(16−2^p)`.

The partial sum is `(1−(2^p/16)^J)/(16−2^p)`, tail `(2^p/16)^J/(16−2^p)`. Inverse constants at `p=0,1,2,3` are `1/15,1/14,1/12,1/8`; forward constants are `17,18,20,24`; products are `17/15,9/7,5/3,3`. At `p=4`, every term is `1/16`, the partial sum is `J/16`, and `16−2^4=0`. Without canonicality, `ρ_j=16^j t` has `δ_j≡0` and `ρ_0=t≠0`: canonicality is exactly what kills this `16`-eigenmode at infinity.

### Proposition (fixed-box kernel obstruction; `COUNTEREXAMPLE` abstract)

Let `t≠0` and set `ρ(ℓ_0)=t`, `ρ(2ℓ_0)=16t`, and `ρ(2^jℓ_0)=0` for `j≥2`, extended piecewise/zero off the dyadic orbit so `ρ=o(S^4)`. Then `δ(ℓ_0)=16t−16t=0` identically in `t`, while `max(|ρ(ℓ_0)|,|ρ(2ℓ_0)|)=16|t|` is unbounded. At the next box `δ(2ℓ_0)=256t`, so any all-side power bound forces `|t|≤C/256`.

Consequently a fixed-box defect Cauchy bound at `ℓ_0` cannot imply the two-box hypothesis `|ρ(ℓ_0)|,|ρ(2ℓ_0)|≤ε` for any finite `ε`; the implication runs only from the two-box hypothesis to the defect-difference bound `|δ|≤17ε`. Partial-control sharp constants: if `|ρ(ℓ_0)|≤e` and `|δ(ℓ_0)|≤η`, then `|ρ(2ℓ_0)|≤16e+η` (sharp at `ρ(ℓ_0)=e`, `δ=−η`); if `|ρ(2ℓ_0)|≤e_2` and `|δ(ℓ_0)|≤η`, then `|ρ(ℓ_0)|≤(η+e_2)/16`.

## 4. Certified cutoff tables

All entries are exact integer/Fraction comparisons; no floating-point decisions.

**Continuum-rate condition `Cℓ_0^pL^{-γK}≤ε`, `L=2`:**

| `C` | `ε` | `γ` | minimal `K` |
|---:|---:|---:|---:|
| 1 | `1/137` | `1` | 8 |
| 1 | `1/137` | `2` | 4 |
| 3 | `1/137` | `2` | 5 |
| 17 | `2/2329` | `1` | 15 |
| 1 | `1/137` | `19/10` | 4 |

The last row is certified by `2^57<137^10≤2^76` (`K=3` fails, `K=4` succeeds).

**Split condition `C_B2^{-mK}≤2/137−D_K`, `C_B=1`, `m=1`:**

| `D_K` | slack | minimal `K` |
|---:|---:|---:|
| `0` | `2/137` | 7 |
| `1/137` | `1/137` | 8 |
| `3/274` | `1/274` | 9 |
| `1/274` | `3/274` | 7 |

Inherited margins rechecked: `2/2329=2/(17·137)`, `17/4097=1/241`, `2/137−17/4097=345/33017=5865/561289>0`, `17/1000−2/137=329/137000>0`, `15·(2/2055)=2/137`.

## 5. Reproducibility and labels

`python3 checks.py` produces **46 PASS / 0 FAIL** across exact algebra, route triangles, LP extrema, counterexample families, kernel and canonicality checks, and cutoff tables. Source-line anchors in the deposited Smith TeX snapshot were additionally checked read-only (no FAIL).

**Labels.** `PROVED` (abstract): route atlas, dyadic inversion, cutoff tables, all checks. `PROVED-CONDITIONAL` (actual Wilson): positivity of the defect and equivalence of one-sided/two-sided seed forms on admissible boxes inside the conditional chain. `COUNTEREXAMPLE` (abstract positive-partition class): negative shift, fixed-box kernel, oscillation, boundary equality; none is an actual-Wilson counterexample. `OPEN`: actual 4D SU(2) Wilson seed, UV-OS transfer, existence, continuum measure, mass gap, uniqueness, Clay problem.

**Credit.** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; unrefereed preprint) for the deposited TeX snapshot, Lemma 10.75, Proposition 10.76, and the one-cutoff split. Prior reports are credited for opening the route reconciliation, the two-box region, and the one-sided counterexample by their mathematical content.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
