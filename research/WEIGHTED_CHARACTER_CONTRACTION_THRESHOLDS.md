# earlier report (C10-L5, X3) - Sharp weighted character-basis contraction, boundary counterexample to `Σw²≤1`, and SU(2) weight thresholds

## Integrator card

- **Ledger item moved:** C10-L5 - UCA*/nonabelian character-basis and weight thresholds; exact norm contraction.
- **Opening/seed exploited:** earlier report weighted character-norm theorem `‖f‖_{CF,w} ≤ (Σw_ρ²)^{1/2}‖f‖_2 ≤ (Σw_ρ²)^{1/2}‖f‖_∞`, its claim that normalized weights `w_ρ=(m−1)^{−1/2}` give "exact contraction constant 1" and that any weights with `Σw_ρ²≤1` make `(UCA*) ⇒ weighted (CF)_SN` "at the same KP budget"; earlier report Q8 `φ`; earlier report `Z_7`; earlier report basis dependence; earlier report rerun.
- **Result (all finite-group/single-site model class; no actual 4D Wilson claim):**
  1. **`PROVED` (exact finite-group theorem + certified enumeration):** for any finite group `G` and weights `w_ρ≥0` on nontrivial irreps, the **sharp** contraction constant is the finite maximum over class sign functions
     `C(G,w) = max_{ε∈{±1}^{cl(G)}} Σ_{ρ≠1} w_ρ |(1/|G|) Σ_j |C_j| ε_j χ_ρ(C_j)|`.
     Exact values: `Q8` unweighted `C=7/4` (vs Cauchy-Schwarz `√4=2`; earlier report's `φ` attains only `3/2`), Q8 normalized uniform `w=1/2`: `C=7/8` (not `1`); `S3` unweighted `C=4/3` (vs `√2`), normalized `C²=8/9<1`; `D4` same as Q8; `Z2` is the only checked group with `C=√(m−1)=1` equality; `Z3: 4/3`, `Z4: 3/2`. Uniform-weight exact `C≤1` threshold is `c*=1/C_unw`, with `Σw²` at threshold `64/49` (Q8/D4), `9/8` (S3/Z3), `4/3` (Z4), `1` (Z2): `Σw²≤1` is sufficient but **not necessary** for `C≤1` except in the trivial `Z2` case.
  2. **`PROVED` (exact KP-budget/log theorem):** converting the KP activity `w=f/g−1` to `W=−log(f/g)` costs the sharp factor `Ω = atanh(ε₀)/ε₀ = 1.002833881185041178…`, `ε₀=1/(4e)`. In the single-site model, `(UCA*) ⇒ weighted (CF)_SN` at the same budget holds whenever `Ω C(G,w) ≤ 1` (sufficient; sharp for this transfer); simple sufficient condition `Σw_ρ² ≤ 1/Ω² = 0.9943562395647447…`. Q8 normalized uniform weights have `Ω·C = 1.00283388…·7/8 = 0.877480… < 1`, so the repaired normalized-weight case survives with slack.
  3. **`COUNTEREXAMPLE` (exact rational, Q8 single-site model class):** the earlier report claim "any weights with `Σw_ρ²≤1` make `(UCA*) ⇒ weighted (CF)_SN` at the same KP budget" is false at the boundary. With one-hot weights `w_χ=1` on a nontrivial 1D character (`Σw_ρ²=1`, `C=1`), `f_±=1±ηχ`, `η=919/10000`, `a=1`, `θ*=1/4`: `(UCA*)` holds (`eη<1/4`), but for every fixed reference `g` and every `a>0, θ_0+θ_W≤θ*≤a/4`, `W_+−W_-=−2 atanh(η)χ` forces `2 atanh(η)≤(a/2)e^{−a}≤1/(2e)`, contradicted by `2 atanh(η)>1/(2e)` (certified with rational `e` bounds). Thus the boundary claim needs `Ω C(G,w)≤1` (or `Σw²≤1/Ω²`), not `Σw²≤1`.
  4. **`PROVED`/`NUMERICAL` SU(2) threshold note:** C-S gives contraction `≤(Σ_{j≥1}w_j²)^{1/2}` for any `w∈ℓ²` (irreps `d_j=2j+1`, coefficients `a_j=∫f\barχ_j`). Finite-group normalized profile `w_j=(m−1)^{−1/2}` degenerates to `0` on every fixed spin as `m→∞`, so it gives no uniform SU(2) contraction; an explicit nondegenerate profile is `w_j∝d_j^{−1}` with `Σ_{j≥1}d_j^{−2}=π²/8−1≈0.23370` (certified rational bracket). Whether `ℓ²` is necessary for finite weighted contraction on SU(2) is not claimed (`OPEN`).
- **Constants:** `C_unw(Q8/D4)=7/4`, `C_norm=7/8`, `c*_Q8=4/7`, `Σw²=64/49`; `C_unw(S3/Z3)=4/3`, `C_norm²(S3)=8/9`, `Σw²=9/8`; `C_unw(Z4)=3/2`; `Ω=atanh(1/(4e))/(1/(4e))=1.002833881185041178…`, `1/Ω²=0.9943562395647447…`; counterexample `η=919/10000`, `eη<1/4`, `2atanh(η)>1/(2e)`; `π²/8−1=0.233700550136…`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `code/checks.py`, `checks.log` (`SUMMARY: PASS=107 FAIL=0`).
- **One-line public summary:** The weighted character-norm constant is a finite polytope maximum (Q8: 7/8 not 1; unweighted 7/4 not 3/2), the boundary `Σw²≤1` same-budget transfer fails by an exact one-hot Q8 counterexample once the log factor `Ω≈1.00283` is included, and the sharp criterion is `Ω C(G,w)≤1`.
- **Ledger status change:** C10-L5 moves from `OPEN` to finite-model-class resolved (sharp exact contraction theorem, exact weight threshold, certified boundary counterexample, SU(2) ℓ² threshold note); actual-Wilson `(CF)_SN`/`(UCA*)`/`E` remain `OPEN`.

---

## 1. Sharp contraction constant theorem (`PROVED`)

Let `G` be a finite group with conjugacy classes `C_1,…,C_c`, sizes `n_j`, order `N`, irreps `ρ` with characters `χ_ρ`. For a real-valued class function `f` with class values `x_j=f|_{C_j}`, define character coefficients `a_ρ(f)=(1/N)Σ_j n_j x_j \barχ_ρ(C_j)` and weighted character norm `‖f‖_{CF,w}=Σ_{ρ≠1} w_ρ |a_ρ(f)|`, `w_ρ≥0`.

**Theorem 1 (`PROVED`).** With `C(G,w):=sup{‖f‖_{CF,w}: f real class function, ‖f‖_∞≤1}`,
`C(G,w) = max_{ε∈{±1}^c} Σ_{ρ≠1} w_ρ |(1/N) Σ_j n_j ε_j \barχ_ρ(C_j)|`.
In particular `C(G,w)` is a finite maximum of exact linear forms in `w` (on each coefficient orthant), and the Cauchy-Schwarz bound `(Σ_{ρ≠1}w_ρ²)^{1/2}` from earlier report is sharp only when some sign class function `h∈{±1}^c` has zero mean, `|a_ρ(h)|=w_ρ/‖w‖₂` for `w_ρ>0`, and `a_ρ(h)=0` where `w_ρ=0`.

**Proof.** The unit ball of `‖·‖_∞` on the `c`-dimensional space of real class functions is the hypercube `[−1,1]^c`. Each summand `w_ρ |a_ρ(x)|` is convex in `x` (modulus of a complex-linear form), so `Φ_w(x)=Σ w_ρ|a_ρ(x)|` is convex. Every `x∈[−1,1]^c` is a convex combination of vertices `ε∈{±1}^c`, giving `Φ_w(x)≤max_ε Φ_w(ε)`; vertices are admissible class functions, so equality holds. Equality in earlier report's chain requires simultaneously `‖f‖₂=‖f‖∞` (iff `|f(g)|=1` a.e.), trivial coefficient `a_1(f)=0`, and equality in Cauchy-Schwarz. ∎

### 1.1 Exact certified table (`code/checks.py` §A)

| group `G` | nontrivial irreps | `C_unw=C(G,1)` | `√(m−1)` | uniform `c*` with `C(G,c*)=1` | `Σw²` at `c*` | normalized uniform `C²` |
|---|---:|---:|---:|---:|---:|---:|
| `Q8` | 4 | `7/4` | `2` | `4/7` | `64/49=1.3061…` | `49/64=0.765625` |
| `D4` | 4 | `7/4` | `2` | `4/7` | `64/49` | `49/64` |
| `S3` | 2 | `4/3` | `√2` | `3/4` | `9/8=1.125` | `8/9=0.888…` |
| `Z3` | 2 | `4/3` | `√2` | `3/4` | `9/8` | `8/9` |
| `Z4` | 3 | `3/2` | `√3` | `2/3` | `4/3=1.333…` | `3/4=0.75` |
| `Z2` | 1 | `1` | `1` | `1` | `1` | `1` (only equality) |

- **Q8 (`PROVED`, exact `Fraction`):** enumeration of all `2^5=32` class sign vertices gives distribution `{7/4:12, 3/2:8, 1:6, 5/4:4, 0:2}`. Maximum `7/4` is attained at `h=(1,−1,1,1,−1)` with character coefficients `(trivial 1/4; nontriv 1/4,1/4,−3/4,1/2)`, absolute sum `7/4`. earlier report's `φ=(−1,1,−1,0,1)` has coefficients `(0; −1/2,0,1/2,−1/2)`, unweighted norm `3/2 < 7/4` (so `φ` is valid but non-extremal; its normalized-weight value is `3/4`). With normalized weights `w=(1/2,1/2,1/2,1/2)`, `C(Q8,w)=7/8`, **not** the "exact contraction constant 1" of earlier report; the Cauchy-Schwarz upper bound `1` has a strict `1/8` slack and is unattained (zero-mean sign class functions on Q8 are exactly the six `±` nontrivial 1D characters, each with a single coefficient `±1`, not flat).
- **S3 (`PROVED`, exact):** character rows `[1,1,1]`, `[1,−1,1]`, `[2,0,−1]`, class sizes `(1,3,2)`; max at `(1,1,−1)` gives `4/3`. Normalized weights `1/√2`: `C²=8/9<1` (`C=2√2/3`).
- **D4 (`PROVED`, exact):** same table values as Q8 (`C_unw=7/4`, normalized `7/8`) with verified orthogonality.
- **Abelian `Z2,Z3,Z4` (`PROVED` finite exact):** `Z2` admits the flat zero-mean sign function `(1,−1)` and attains Cauchy-Schwarz equality `C=1=√(1)`; `Z3` max `4/3` (six patterns), `Z4` max `3/2` at `(1,1,1,−1)` certified algebraically (`2√n₁+√n₂≤3/2` squared twice into exact rational inequalities).
- **Consequence:** the earlier report finite-group statement should replace "exact contraction constant 1" by `C(G,w)` above; in particular Q8/D4 normalized constants are `7/8` and S3/Z3 are `2√2/3`.

---

## 2. Exact budget/log theorem and boundary counterexample (`PROVED`/`COUNTEREXAMPLE`, single-site model class)

Work in the earlier report/476 single-site finite-group model: fixed positive normalized reference `g`, densities `f_N`, activity `w_N=f_N/g−1`, `(UCA*)` KP clause `e^a sup_x|w_N|=θ_W≤θ*≤a/4`, and weighted character connected-cumulant target `e^a Σ_{ρ≠1}w_ρ|a_ρ(W_N)|≤θ_W` with `W_N=−log(f_N/g)` and `θ_0+θ_W≤θ*`.

**Theorem 2 (`PROVED`, model class).** Let `ε=e^{−a}θ_W≤max_{a>0}(a/4)e^{−a}=1/(4e)=:ε₀` and `Ω:=atanh(ε₀)/ε₀=1.002833881…`. Then
`e^a ‖W_N‖_{CF,w} ≤ C(G,w) · [atanh(ε)/ε] · θ_W ≤ Ω C(G,w) θ_W`.
Hence `Ω C(G,w)≤1` implies `(UCA*) ⇒ weighted (CF)_SN` at the same KP budget for every reference and every admissible `(a,θ_0,θ_W)`; `Σw_ρ²≤1/Ω²=0.994356…` is a simple sufficient weight threshold. The factor `Ω` is sharp: for `C(G,w)>1/Ω` choose `ε<ε₀` close to `ε₀` and an extremal class sign function `h` attaining `C(G,w)`; with `f_±=1±ε h` (`a=1,θ*=1/4`) `(UCA*)` holds while `W_+−W_-=−2atanh(ε)h` violates the same-budget CF bound.

**Proof.** `|w|≤ε≤ε₀<1`. The map `x↦−log(1+x)` on `[−ε,ε]` has values in `[−log(1+ε), −log(1−ε)]`. Since `x↦Σ w_ρ|a_ρ(x)|` is convex in the class values `x`, its maximum over the box is at a vertex where `x(g)∈{−log(1+ε),−log(1−ε)}`, i.e. `x=c+atanh(ε)h` with `h∈{±1}^c` (because `(−log(1+ε))−(−log(1−ε))=2atanh(ε)`). Nontrivial coefficients annihilate `c`, so `‖x‖_{CF,w}≤atanh(ε)C(G,w)`. Multiplying by `e^a=θ_W/ε` gives the first inequality; `atanh(ε)/ε` is increasing on `(0,ε₀]`, giving `≤Ω`. Sharpness is the difference argument below with `ε` near `ε₀` since `atanh(ε₀)C>ε₀` iff `ΩC>1`. ∎

**Explicit boundary counterexample (`COUNTEREXAMPLE`, exact rational certificates).** Take `G=Q8`, `w_χ=1` on one nontrivial 1D character `χ` (e.g. `χ_{1,−1}` with values `(1,1,1,−1,−1)`) and `w=0` on the other three nontrivial irreps. Then `Σw_ρ²=1` and `C(G,w)=1` (attained by `h=χ`). Put `η=919/10000`, `f_±=1±ηχ`, Haar reference `g=1`, `a=1`, `θ*=1/4=a/4`, activity `w_±=±ηχ`. Then:
- `1−η=9081/10000>0`, `mean χ=0`, so `f_±` are positive normalized densities (a common one-site activity family `±ηχ`).
- `eη < 2.72·0.0919 = 0.249968 < 1/4` (rational `e<68/25`), so the `(UCA*)` KP clause holds.
- For **every** fixed positive reference `g` and every `a>0`, `θ_0+θ_W≤θ*≤a/4`, `W_+−W_-=−log((1+ηχ)/(1−ηχ))=−2atanh(η)χ` (exact since `χ²=1`), so `|a_χ(W_+)−a_χ(W_-)|=2atanh(η)`. The CF bounds force
  `2atanh(η) ≤ e^{−a}(|a_χ(W_+)|+|a_χ(W_-)|) ≤ 2e^{−a}θ_W ≤ 2e^{−a}θ* ≤ (a/2)e^{−a} ≤ 1/(2e)`.
  But `atanh(η) > η+η³/3` and `4·(27182/10000)·(η+η³/3) > 1` (exact `Fraction` check; equivalently `2atanh(η)>1/(2e)`), contradiction. Certified lower margin: `2(η+η³/3)≈0.184317` vs `1/(2e)≈0.183940` (`3.78×10^{-4}`).
Thus `(UCA*)` holds with `Σw²=1` yet weighted `(CF)_SN` fails at the same budget for every reference and every admissible `a`. Repairs: use `Ω C(G,w)≤1`, or `Σw²≤1/Ω²`, or retain `Σw²<1` with explicit slack; the uniform Q8 normalized weights `w=1/2` satisfy `ΩC=0.877480…<1` and are safe.

---

## 3. SU(2)/compact weight thresholds (`PROVED` inequality + `NUMERICAL` constant)

For `SU(2)` with irreps `j=0,1/2,…`, `d_j=2j+1`, normalized characters `χ_j` (`∫χ_j\barχ_k=δ_jk`), class function `f`, coefficients `a_j=∫f\barχ_j dU` (Haar probability): Plancherel `∫|f|²=Σ_{j≥0}|a_j|²` and for any `w∈ℓ²`, `Σ_{j≥1}w_j|a_j| ≤ (Σ_{j≥1}w_j²)^{1/2}‖f‖_2 ≤ (Σ_{j≥1}w_j²)^{1/2}‖f‖_∞`. Thus `ℓ²` weights give finite contraction; the `Ω` log factor applies identically to the same-budget conversion from `(UCA*)`.

- **Finite-group normalized profile does not lift uniformly:** `w_j=(m−1)^{−1/2}` on the first `m−1` nontrivial irreps tends to `0` at every fixed spin as `m→∞` (`j=1`: `1/2,1/√10,1/10,1/√1000,…`), so a uniform SU(2) statement on low-spin coefficients needs a nondegenerate profile.
- **Explicit ℓ² profile:** `w_j = d_j^{−1}/(Σ_{k≥1}d_k^{−2})^{1/2}` has `Σw_j²=1` and `C≤1`, with `Σ_{j≥1}(2j+1)^{−2}=π²/8−1=0.23370055…`; `checks.py` certifies this by a rational bracket (`J=2000` partial sum plus telescoping tail `1/(2(2J+1))`).
- Necessity of `ℓ²` for finite contraction on `SU(2)` is not claimed (`OPEN`); for finite groups the exact `C(G,w)` theorem replaces all such questions.

---

## 4. Files, checks, and scope

- `the working archive report/CLAIM.md`; `the working archive report/REPORT.md`; `the working archive report/code/checks.py`; `the working archive report/checks.log` (`SUMMARY: PASS=107 FAIL=0`; pure stdlib, deterministic, no file reads).
- Reproduce from `[redacted]/yang-mills`: `python3 the working archive report/code/checks.py > the working archive report/checks.log`.
- **Scope/labels:** all results are finite-group / single-site model-class algebra; `PROVED` = Theorem 1, exact table, Theorem 2, rational certificates, `Z2-Z4` exact enumerations; `COUNTEREXAMPLE` = one-hot Q8 boundary failure of the `Σw²≤1` same-budget claim; `NUMERICAL` = Decimal value of `Ω` and the `π²/8−1` bracket; `OPEN` = SU(2) `ℓ²` necessity, actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and the mass gap. This slot makes no actual-Wilson theorem claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
