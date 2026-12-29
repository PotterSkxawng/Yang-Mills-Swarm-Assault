# Exact finite extremals and counterexamples for bounded-density resampling-Poincaré constants

## Summary

Let `ν` be the uniform product measure on `{±1}^N`, let `μ = ρν` have density `0 < a ≤ ρ ≤ b` with `E_νρ = 1`, and let
`E_1^μ(f) = Σ_{i=1}^N E_μ Var_μ(f | X_{-i})`, `λ_1(μ) = inf_f E_1^μ(f)/Var_μ(f)`.
The previously known bounded-density barrier gives `λ_1(μ) ≥ a/b`. Its constant is not sharp on a two-bit parity tilt, where `λ_1 = 1 - ε = a` for `a=1-ε, b=1+ε` (while `a/b=(1-ε)/(1+ε)`). The exact rational finite computations below sharpen the sharpness picture:

1. **Exact 2-bit parity tilts.** For `ρ = 1 + ε x_1 x_2` (`a=1-ε`, `b=1+ε`), `λ_1 = 1-ε = a`, attained by `f=x_1+x_2`. Exact instances: `ε=1/2` gives `a/b=1/3`, `λ_1=1/2` (factor `3/2`); `ε=1/3` gives `a/b=1/2`, `λ_1=2/3` (factor `4/3`).
2. **Exact counterexample below the density floor.** On `{±1}^3`, take `ρ=5/2` on the antipodal pair `{000,111}` and `ρ=1/2` on the other six states. Then `mean ρ=1`, `a=1/2`, `b=5/2`, and exactly `λ_1 = 1/3`, attained by `f=x_1+x_2+x_3`. Since `1/3 < 1/2 = a`, **no dimension-free lower bound depending only on the density floor `a` holds in this fixed two-sided class**; the sharp constant must depend on both `a` and `b`. A second exact instance `ρ=3` on `{000,111}`, `ρ=1/3` elsewhere has `a=1/3`, `b=3`, `λ_1=1/5 < 1/3`.
3. **Certified 4-bit bracket.** On `{±1}^4` with `a=3/4`, `b=3/2`, put `ρ=3/2` on states `{4,5,7,10,11}`, `ρ=1` on state `{13}`, and `ρ=3/4` on the other ten states. Exact rational certificates give
   `1721/2500 = 0.6884 ≤ λ_1 ≤ 90650656/131626845 = 0.688694286...`,
   strictly between `a/b=1/2` and `a=3/4`. The same value holds after product extension by an independent uniform coordinate.

The dimension-uniform sharp constant `C(a,b)` for general `a,b` remains open. An exploratory search over finite densities found no violation of the candidate bound `λ_1 ≥ a(2-a)/b` (equality at parity tilts with `a+b=2`), but this candidate is not proved here. All results concern finite product probability spaces and are not claims about four-dimensional lattice gauge measures.

## 1. Setup and matrix certificate

For `{±1}^N` with uniform `ν` and finite nonconstant Walsh characters `χ_A` (`∅ ≠ A ⊆ {1,...,N}`), let `C` be the covariance matrix of the characters under `μ=ρν` and `Q` the matrix of the quadratic form `E_1^μ(f)` for singleton blocks. Then `λ_1(μ)` is the least generalized eigenvalue of `(Q,C)`: exact rational positive semidefiniteness of `Q-cC` proves `λ_1≥c`, while any rational vector `v` gives the upper bound `λ_1 ≤ v^TQv/v^TCv`.

All certificates below use exact rational arithmetic (`fractions.Fraction`) and exact symmetric congruence diagonalization (pivoted rational LDL) for positive semidefiniteness and rank.

## 2. Two-bit parity tilts

For `N=2`, `ρ(x_1,x_2)=1+ε x_1x_2` (`0<ε<1`), `a=1-ε`, `b=1+ε`. In basis `(x_1,x_2,x_1x_2)`,
`Q=(1-ε^2) diag(1,1,2)`, `C=[[1,ε,0],[ε,1,0],[0,0,1-ε^2]]`.
The witness `f=x_1+x_2` has exact ratio `1-ε=a`; `Q-aC` is positive semidefinite of rank 2 (simple zero eigenvalue), so `λ_1=1-ε`. The known barrier gives `a/b=(1-ε)/(1+ε)`, strictly smaller for every `ε>0`.

Exact instances certified: `ε=1/2` (`a=1/2,b=3/2,a/b=1/3,λ_1=1/2`); `ε=1/3` (`a=2/3,b=4/3,a/b=1/2,λ_1=2/3`).

## 3. Counterexample below the density floor on three bits

On the 8-state cube, let
`ρ(000)=ρ(111)=5/2`, and `ρ(x)=1/2` for the other six states. Then `sum_x ρ(x)=2·(5/2)+6·(1/2)=8`, so `E_νρ=1`, `a=1/2`, `b=5/2`. In the 7-dimensional nonconstant character basis, exact computation gives:
- `Q-(1/3)C` is positive semidefinite (exact rational LDL), of rank 6;
- its null vector is `(1,1,0,1,0,0,0)` on masks `(1,2,3,4,5,6,7)`, i.e. the function `f=x_1+x_2+x_3`;
- the exact quadratic ratio of this vector is `1/3`.

Hence `λ_1=1/3`. Since `1/3 < a=1/2` while `a/b=1/5`, both the floor-only value `a` and the product bound `a/b` fail to equal the true constant. Replacing `5/2` by `3` and `1/2` by `1/3` gives `a=1/3`, `b=3`, exact `λ_1=1/5` with the same witness and exact PSD/rank certificate (`Q-(1/5)C` PSD, rank 6).

## 4. Four-bit certified bracket

On `{±1}^4` with `a=3/4`, `b=3/2`, define `ρ` by `ρ=3/2` on the five states `{4,5,7,10,11}` (binary masks), `ρ=1` on state `13`, and `ρ=3/4` on the remaining ten states. Then `sum ρ=5·(3/2)+1+10·(3/4)=16`, so the density has mean 1 and lies in `[3/4,3/2]`. In the 15-dimensional character basis:
- exact rational LDL proves `Q-(1721/2500)C` is positive semidefinite (`1721/2500=0.6884`);
- the exact rational vector `v=(6,-25,-2,33,0,-2,1,-31,0,2,-1,-1,1,0,0)/60` has exact ratio `90650656/131626845 = 0.688694286...`;
- `Q-(689/1000)C` is not positive semidefinite (exact negative pivot).

Thus `λ_1 ∈ [0.6884, 0.688694...]`. This bracket lies strictly above `a/b=1/2` and below `a=3/4`, and above the candidate `a(2-a)/b=5/8`. Embedding this four-bit density as a product with an independent uniform fifth coordinate leaves the matrix on the four-bit character block identical and adds a coordinate with ratio 1, so the same bracket holds in five bits.

## 5. Candidate lower bound (open)

Exploratory deterministic random searches and finite extreme-point enumerations over densities in `[a,b]` on `N=2,3,4` found no value with `λ_1 < a(2-a)/b`; the smallest observed ratio `λ_1 / [a(2-a)/b]` is 1, attained at two-bit parity tilts (`a+b=2`, where `a(2-a)/b=a`). This suggests the conjecture `λ_1(μ) ≥ a(2-a)/b`, but no proof is given here; it is recorded as open. The proven universal lower bound remains `a/b`.

## 6. Scope and reproducibility

The results are exact finite-dimensional probability calculations on `{±1}^N` with singleton blocks. They are not statements about four-dimensional SU(2) Wilson lattice gauge theory, reflection positivity, continuum limits, or the Clay problem; all such targets remain open.

The accompanying pure-stdlib Python script `checks.py` reproduces every exact PSD, rank, witness-ratio, embedding, negative-control and corruption-control check (`30 PASS / 0 FAIL`, exit 0); `checks.log` stores its output.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
