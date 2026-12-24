# earlier report (C10 E1) - Sharp Q8 character-norm constants, weight thresholds, and a tightened Q8 `(UCA*) ⇏ (CF)_SN` certificate

**Integrator card**

- **Exact claims/labels:** (1) `PROVED` exact dual/operator-norm formula for weighted character-basis norms on finite groups with real characters; (2) `PROVED` Q8 sharp unweighted constant `C_Q8(1)=7/4` (not Hilbert-Schmidt `√4=2`), explicit extremizer `f*`, and sharp weighted contraction region for symmetric weights `α` (three nontrivial 1D irreps) and `β` (2D irrep): `C(α,β)=max(3α/2, 5α/4+β/2)`, `C≤1 ⇔ α≤2/3 and 5α+2β≤4`, equal-weight threshold `c*=4/7>1/2=c_HS`; (3) `PROVED` mean-zero sharp constant `3/2`, attained by the earlier report class function `φ`, so `φ` is extremal in the normalized perturbation class; (4) `PROVED` exact rational certificate `COUNTEREXAMPLE` in the finite-group model class: Q8 `(UCA*)⇏(CF)_SN` already at `a=1, θ*=1/4=a/4, ε=1/11` with `w_±=±φ/11`, `f_±=1±φ/11` (previously `a=5/2, θ*=5/8, ε=1/20`).
- **Scope:** finite group `Q8 ⊂ SU(2)` (order 8, real character table) and finite-group class-function model class only. No actual 4D SU(2) Wilson estimate, no lattice-embeddable spin-network theorem, and no `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass-gap, or Clay statement is proved; all remain `OPEN` for actual 4D SU(2) Wilson.
- **Constants:** `C_Q8(1)=7/4=1.75 < 2=√(m−1)`; mean-zero sharp `3/2`; symmetric region `α≤2/3, 5α+2β≤4`; equal-weight `c*=4/7` vs `c_HS=1/2`, `4·(4/7)²=64/49>1`; tightened certificate `a=1, θ*=1/4, ε=1/11, L=log(6/5)`, `27/100 ≤ ||W_+−W_-||_1 ≤ 1/(2e) < 5/27` (rational `e` bounds `65/24>27/10`, `68/25<11/4`); `log(6/5)>9/50`.
- **Files:** `the working archive report/checks.py`, `the working archive report/checks.log` (`SUMMARY: PASS=93 FAIL=0`, exit 0, pure Python stdlib, deterministic), `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`.
- **One-line public summary:** Exact enumeration on Q8 sharpens the weighted character-norm contraction threshold (unweighted constant 7/4 instead of 2; equal-weight threshold 4/7 instead of 1/2) and certifies the nonabelian `(UCA*) ⇏ (CF)_SN` obstruction at smaller rational constants `a=1, θ*=1/4, ε=1/11`.
- **Opening exploited:** earlier report (`the working archive report/REPORT.md`) weighted character-norm theorem (`‖f‖_{CF,w} ≤ (Σ w_ρ²)^{1/2}‖f‖_∞`, equal weights `w_ρ=(m−1)^{−1/2}`) and Q8 class function `φ` with `‖φ‖_{CF}=3/2`; earlier report/135 exact threshold/rerun context; earlier report/456 sign ledger read-only.
- **Ledger item moved:** C10-L5 (`UCA*/nonabelian character-basis and weight thresholds; exact norm contraction`) moved from generic Hilbert-Schmidt threshold to exact certified finite-group sharp constants and weight region; feeds C10-L1 (weighted norms and Q8/SU(2)-subgroup counterexample certification). Actual-Wilson C10-L1/L5 remain `OPEN`.

---

## 1. Problem and inherited state

earlier report proved, for a finite group `G` with `m` irreps and class function `f=Σ_ρ a_ρ χ_ρ` (`a_ρ=(1/|G|)Σ_g f(g)\bar χ_ρ(g)`), the weighted character norm bound

```
‖f‖_{CF,w} := Σ_{ρ≠1} w_ρ |a_ρ|  ≤  (Σ_{ρ≠1} w_ρ²)^{1/2} ‖f‖₂  ≤  (Σ w_ρ²)^{1/2} ‖f‖∞ ,
```

with equal weights `w_ρ=(m−1)^{−1/2}` giving `Σw²=1`. Together with the Q8 class function `φ=(-1,1,-1,0,1)` on classes `({1},{-1},{±i},{±j},{±k})` (`sup=1`, `mean=0`, `‖φ‖_{CF}=3/2`), earlier report obtained `(UCA*)⇏(CF)_SN` at `a=5/2, θ*=5/8, ε=1/20`.

Two questions were left open by that finite-group analysis: (i) is the Hilbert-Schmidt constant `(Σw²)^{1/2}` sharp, and what is the exact weight region where contraction holds? (ii) is `φ` sharp among normalized mean-zero perturbations, and can the counterexample constants be reduced? Both are answered exactly on Q8 below.

## 2. Exact operator-norm formula (`PROVED`)

For a finite group `G` with real irreducible characters `χ_ρ` and weights `w_ρ≥0` (ρ≠1), define

```
C_G(w) := sup { ‖f‖_{CF,w} : f class function on G, sup_g |f(g)| ≤ 1 }.
```

**Theorem 1 (dual formula).** `C_G(w) = max_{s∈{±1}^{m−1}} (1/|G|) Σ_{g∈G} |h_s(g)|`, where `h_s(g)=Σ_{ρ≠1} s_ρ w_ρ χ_ρ(g)`. The maximum is attained: if `s*` maximizes and `h_{s*}` has no zero, then `f*(g)=sign(h_{s*}(g))` is a class function with `||f*||∞≤1` and `||f*||_{CF,w}=C_G(w)`.

**Proof.** `Σ w_ρ |a_ρ| = max_s Σ s_ρ w_ρ a_ρ`. Since `a_ρ=(1/|G|)Σ_g f(g)χ_ρ(g)` (real characters), `Σ s_ρ w_ρ a_ρ = (1/|G|)Σ_g f(g) h_s(g)`. Sup over `|f(g)|≤1` (with no loss of generality on class functions, as `h_s` is a class function) equals `(1/|G|)Σ_g |h_s(g)|`; then maximize over the finite set of `2^{m−1}` sign vectors. ∎

`checks.py` §C evaluates the 16 sign vectors for unweighted Q8 and independently maximizes over all `2^5=32` class-value vertices of `[-1,1]^5`; both return `7/4`.

## 3. Q8 sharp constants and weight thresholds (`PROVED` exact)

Let the three nontrivial 1D characters each carry weight `α` and the 2D character weight `β` (weights invariant under the `GL(2,2)` automorphism symmetry permuting the three nontrivial 1D characters; unweighted is `α=β=1`).

**Theorem 2 (symmetric-weight formula).** For Q8,

```
C_Q8(α,β) = max( 3α/2,  5α/4 + β/2 ).
```

**Proof.** The four nontrivial characters take on the four 1D character values `(1,1,±...)` such that for any sign vector `(s_1,s_2,s_3)` on the 1D parts and `s_5` on `χ_2`, the four linear forms `S=s_1+s_2+s_3`, `D_1=s_1−s_2−s_3`, `D_2=−s_1+s_2−s_3`, `D_3=−s_1−s_2+s_3` have absolute values `{3,1,1,1}`. On classes `{1},{-1}`, `h=αS ± 2s_5β`; on `{±i},{±j},{±k}`, `h=αD_i`. Hence

```
(1/8)Σ_g |h(g)| = (1/8)[ |αS+2β| + |αS−2β| + 2α(|D_1|+|D_2|+|D_3|) ]
                = (1/4) max(|αS|, 2β) + (α/4) Σ|D_i| .
```

If `|S|=3` (then `Σ|D_i|=3`): value `(1/4)max(3α,2β)+3α/4 = (1/4)[max(3α,2β)+3α]`.
If `|S|=1` (then one `|D_i|=3`, others `1`, so `Σ|D_i|=5`): value `(1/4)max(α,2β)+5α/4 = (1/4)[max(α,2β)+5α]`.
The second dominates the first termwise, giving `C=(1/4)max(6α, 5α+2β) = max(3α/2, 5α/4+β/2)`. ∎

`checks.py` §E verifies this formula against direct 16-sign enumeration on a `7×7` rational grid.

**Corollaries (Q8, exact).**
1. **Unweighted constant `7/4`:** `C_Q8(1,1)=max(3/2,7/4)=7/4`. The Hilbert-Schmidt upper bound `√(m−1)=√4=2` is **not sharp**: `(7/4)²=49/16<4`.
2. **Explicit extremizer:** `f*=(1,-1,1,1,-1)` on classes `({1},{-1},{±i},{±j},{±k})` has character coefficients `(1/4,1/4,−3/4,1/2)` and `‖f*‖_{CF,1}=7/4`; `mean(f*)=1/4`.
3. **Exact contraction region:** `C_Q8(α,β)≤1 ⇔ α≤2/3` and `5α+2β≤4`. This polytope strictly contains the Hilbert-Schmidt ellipsoid `3α²+β²≤1`: e.g. `(α,β)=(2/3,1/3)` and `(0,2)` lie on the exact boundary with `3α²+β²=13/9>1` and `4>1`. Conversely the ellipsoid is sufficient: `3α²≤1 ⇒ α<2/3`, and Cauchy-Schwarz gives `(5α+2β)² ≤ (25/3+4)(3α²+β²) ≤ 37/3 < 16 ⇒ 5α+2β<4`.
4. **Equal-weight threshold:** with `w_ρ=c` for all four nontrivial irreps, contraction holds iff `c≤4/7`; the Hilbert-Schmidt prescription gives only `c_HS=1/2` (at `c=1/2` the exact constant is `7/8`, not `1`). At `c*=4/7`, `Σ w_ρ²=64/49>1`, so the square-sum condition `Σw²≤1` is sufficient but **not necessary**.

## 4. Mean-zero normalized perturbation constant (`PROVED` finite exact)

For the `(UCA*)⇏(CF)_SN` counterexample one uses normalized positive functions `f_±=1±εφ`, so the perturbation must have `mean(φ)=0`.

**Theorem 3 (Q8 mean-zero sharp constant).** `max { ‖f‖_{CF,1} : sup_g|f(g)|≤1, mean(f)=0 } = 3/2`, attained by earlier report's `φ=(-1,1,-1,0,1)`.

**Proof/check.** The feasible polytope `{f∈[-1,1]^5 : Σ_C |C| f_C=0}` has exactly `18` vertices (enumerated exactly in `checks.py` §D: all choices of four active box coordinates and the determined fifth coordinate inside `[-1,1]`; vertices with all five active are included in the list). The convex objective `‖f‖_{CF,1}` attains its maximum at a vertex; exact evaluation of all 18 gives maximum `3/2`, attained by `φ` (and its symmetry images). ∎

Thus earlier report's `φ` is **extremal** in the mean-zero `sup≤1` class: no normalized perturbation of that class gives a larger character-ℓ¹ norm than `3/2`. The unconstrained `7/4` extremizer `f*` has nonzero mean and is not admissible for normalization; after centering and rescaling to `sup=1, mean=0`, it gives `7/5<3/2`.

## 5. Tightened Q8 `(UCA*)⇏(CF)_SN` certificate (`COUNTEREXAMPLE`, finite-group model class)

**Theorem 4 (sharpened certificate).** In the Q8 class-function model class, `(UCA*)` does not imply unweighted character-basis `(CF)_SN` already for

```
a = 1,   θ_* = 1/4 = a/4,   ε = 1/11,   φ = (-1,1,-1,0,1),
w_± = ± ε φ,   f_± = 1 ± ε φ,   L = log((1+ε)/(1−ε)) = log(6/5).
```

**Proof with exact rational certificates.**
- *Positivity/normalization:* `φ∈{-1,0,1}`, so `f_±∈{10/11, 1, 12/11}⊂(0,∞)`; `mean(φ)=0` gives `mean(f_±)=1`.
- *`(UCA*)` KP clause:* `sup|w_±|=ε=1/11`. Using `e<68/25<11/4`, `e^a ε = e/11 < 68/275 < 1/4 = θ_*`. Both parities share the activity family `±εφ`.
- *Exact log difference:* since odd powers of `φ` equal `φ` and even powers are `φ²∈{0,1}`, `W_+−W_- = −log(f_+/f_-) = −L φ` with `L=log((1+1/11)/(1−1/11))=log(6/5)`.
- *Lower bound:* alternating series gives `log(6/5)=log(1+1/5) > 1/5−1/50=9/50`, so `‖W_+−W_-‖_{CF,1}=(3/2)L > (3/2)(9/50)=27/100`.
- *Upper bound under `(CF)_SN`:* the triangle inequality and `θ_W≤θ_*≤a/4=1/4` give `‖W_+−W_-‖_{CF,1} ≤ 2θ_W e^{-a} ≤ 2(1/4)e^{-1}=1/(2e)`. Using `e>1+1+1/2+1/6+1/24=65/24>27/10`, `1/(2e)<5/27`.
- *Contradiction:* `27/100 ≤ ‖W_+−W_-‖_{CF,1} ≤ 5/27`, but `27/100>5/27` (`729>500`). ∎

Compared with earlier report (`a=5/2, θ*=5/8, ε=1/20`), this reduces the KP exponent to `a=1`, the budget to `θ*=1/4=a/4`, and uses the small rational `ε=1/11`. It changes no actual-Wilson target: the model is a finite-subgroup class-function model, and actual Wilson `(CF)_SN`/`(UCA*)` remain `OPEN`.

## 6. Checks, reproduction, and scope guards

- Reproduce: `python3 the working archive report/checks.py > the working archive report/checks.log` → `SUMMARY: PASS=93 FAIL=0`, exit 0, pure stdlib (`fractions`, `itertools`), no file reads, no network.
- Sections: A group table + all 25 character orthogonality pairs; B `φ` coefficients/Plancherel/mean; C dual 16-sign and independent 32-vertex computations of `7/4`, explicit `f*`, non-sharpness `49/16<4`; D 18-vertex mean-zero polytope maximum `3/2`; E symmetric weight formula/region/equal-weight `4/7` vs `1/2`/strict HS inclusion; F tightened rational certificate chain and sanity controls; G corrupted-input sensitivity checks (`β=0` gives `3/2`; wrong class vector does not give `3/2`).
- Independently confirms earlier report's `φ` coefficients `(0,-1/2,0,1/2,-1/2)`, `mean(φ)=0`, `sup|φ|=1`, `‖φ‖_{CF,1}=3/2`, its ratio `21/19`, and its positive conclusion; only the norm-contraction constant/threshold and the counterexample constants are sharpened.
- **Final labels:** Theorems 1-3 and 4's exact certificate: `PROVED` (finite/finite-group exact arithmetic). Q8 `(UCA*)⇏(CF)_SN` failure: `COUNTEREXAMPLE` in the finite-group class-function model class. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
