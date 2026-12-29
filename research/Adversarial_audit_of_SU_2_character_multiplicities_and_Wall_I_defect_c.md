# Adversarial audit of the SU(2) character expansion and Wall-I defect-critical constants

## Summary

An independent adversarial audit of the fixed-box defect leaf for the 4D SU(2) Wilson mass-gap route confirms that the source-faithful leaf is the one-sided defect seed `E^+` (`∃` admissible `ℓ_0`, `∃K`, `∀N≥K`: `D_N(h;ℓ_0)≤2/137`), and that it remains **OPEN**. The audit settles the SU(2) character-multiplicity question, corrects a conservative over-count in a previously reported class-obstruction table, independently reproduces all Wall-I/Wall-II numerical constants with exact rational interval arithmetic, and separates finite-slice spectral ceilings from the defect seed.

## Exact SU(2) character expansion

For the single-link heat kernel `ω(g)=e^{β cos θ_g}=e^{(β/2)tr g}` on `SU(2)`, the character expansion is
`ω(g)=Σ_{n≥0}(n+1)c_n(β)χ_{n/2}(g)` with `c_n(β)=2I_{n+1}(β)/β`.
The transfer operator acts by `c_n(β)` on the Peter-Weyl block `End(V_{n/2})`, whose dimension is `(n+1)²`. Hence a factor `(2n+1)` is compatible only with integer-spin labels and eigenvalue `2I_{2n+1}/β`, not with `c_n=2I_{n+1}/β`.

On the one-site three-link torus the gauge-invariant multiplicity at link labels `(n_1,n_2,n_3)` is `dim_3(n)=#{(j_1,j_2,j_3): 0≤j_i≤n_i, |j_1−j_2|≤j_3≤j_1+j_2} ≤ ∏(n_i+1)`. The exact low-sector multiplicities are `(000),(100),(110),(111) = 1,3,6,5` (total 15), giving `Q(β)=1+3r+6r²+5r³`, `r=I_2(β)/I_1(β)`. Exact sums are: full link space `S_T^full=Σ_{n≥0}(n+1)²r_n^T`; gauge-invariant bound `G_T+1≤A_T³`, `A_T=Σ_{n≥0}(n+1)r_n^T`.

A previous class-obstruction table used `S_T=Σ(2n+1)²r_n^T` with `r_n=I_{n+1}/I_1`. This is an over-count: `A_T<S_T^full<S_T^{480}`. At `β=1`, the reported `S_1≈4.4239253` is reproduced by the over-count, while exact `S_1^full≈2.404882` and `A_1≈1.620097`. Because the over-count is conservative, the qualitative class no-go at time extent `T≥2` survives; corrected values are sharper: at `β=1`, `T=2` class upper exponent is `≈0.020399δ` (instead of `0.14033δ`), and the `T=1` class upper bound is `≈65.78c` (instead of `≈1576c`), with low-sector lower bound `≈23.0357c`. Here `c=1/8192`, `δ=e^c−1`.

## Independent exact constant table

Using pure-stdlib exact rational interval arithmetic, an independent checker (49 checks, 0 failures) verifies: `C*=1708/25`, `q=3416/3425`, `1−q=9/3425`, `log(3425/3416)=0.00263119578786518…`; `δ_10^max=9.892662648e−4>1/8192>δ_11^max=6.686121378e−5`; `Φ_*(0.0027115)<2/137<Φ_*(0.0027116)` and `Φ_*(13/5000)<2/137`; `512/35072=2/137`; exact-envelope `C_exp(2/137)∈(68.0041,68.00419)`, `q_exp=0.992761761875…`, `−log q_exp=0.007264561270…>363/50000` (factor `242/155`), and the sharp threshold bracket `q(s_lo)<1<q(s_hi)`; finite testbed `D=diag(1,1/2,1/4)`, `K*=diag(3,1,1)` attains the two-sided class extremum for `T=1,2,3`.

Normalized trace ceilings: at `β=1,T=1`, the fixed-slice ceiling gives `X(1)≥5733.27c` (endpoint arithmetic replay); at `β=19/100,T=1` the two-sided-class certificate gives `X_1≥403.26c`; at `β=1/6,T=1` it gives `X_1≥410.80c` (exact log lower bound, confirming `>408.6c`); at `β=1/6,T=2` it gives `X_2≥5.78c`; at `T=3` its upper exponent is below `δ`, so the two-sided bound cannot certify a ceiling for `T≥3`. These finite-slice spectral statements are distinct from the defect seed `E^+`; they neither prove nor refute it.

## Scope

All actual 4D SU(2) Wilson existence, continuum, mass-gap, defect-seed `E^+`, and Clay claims remain **OPEN**. The finite operator testbed, abstract families, and finite-slice spectral ceilings above are not promoted to actual-Wilson theorems. No full-class actual-Wilson counterexample to `E^+` is constructed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
