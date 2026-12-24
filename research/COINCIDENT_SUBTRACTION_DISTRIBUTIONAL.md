# E1 Certified Computation: Distributional Coincident Subtraction in R^4, Exact Finite Parts/Residues for OPE Channels d_C ≤ 7, and Channel/DAG Certification

**Role:** E1 Computation/Certification 1 (Campaign C19). **Files:** `REPORT.md`, `checks.py` → `checks.log` (**1301 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files).

## 0. Result card

1. **Exact distributional finite-part theorem for OPE channel homogeneity (`PROVED`).** For a channel of dimension `d_C`, the position-space OPE coefficient has homogeneity `λ = d_C − 11` in `R^4`. Let `ψ_φ(u)` be the spherical average of a smooth test φ at radius `r = u^{1/2}`, `ψ_φ(r^2) = Σ_{k≥0} a_k r^{2k}`. The canonical (analytic-continuation) finite part of `∫_{|x|≤s} |x|^λ φ(x) dx` is
   `FP = π² Σ_k a_k · 2 s^{λ+2k+4}/(λ+2k+4)`.
   A pole occurs iff `λ + 2k + 4 = 0`, i.e. `d_C = 7 − 2k ∈ {7,5,3,1,...}`; the residue at `k` is `2π² a_k`. Among the Smith allowed low channels `{0,4,5,6,7,8,...}` the **only poles are `d_C = 5` (`k=1`, residue `2π² a_1`, a `Δδ` contact) and `d_C = 7` (`k=0`, residue `2π² a_0`, a `δ` contact)**. Channels `d_C = 0,4,6` are non-poles (unique analytic-continuation finite parts modulo the corresponding local contacts). Exact coefficients excluding `π²`: `d=0: (-2/7)s^{-7}+(-2/5)s^{-5}+...`; `d=4: (-2/3)s^{-3}+(-2)s^{-1}+2s+...`; `d=5: -s^{-2}+2a_1 log s+a_2 s^2+...`; `d=6: -2s^{-1}+2s+...`; `d=7: 2a_0 log s+a_1 s^2+...`.

2. **Sharpened reading of `d_C≤5` coincident subtraction (`PROVED` distributional computation; conditional on the open `R_ν`-frame dictionary/OPE).** The leading `k=0` exponent is `λ+4 = d_C−7`, reproducing exactly `σ = 7−d_C` for the shell/smearing count: `d_C=4 → s^{-3}` (`σ=3`), `d_C=5 → s^{-2}` (`σ=2`), `d_C=6 → s^{-1}` (`σ=1`), `d_C=7 → log s` (`σ=0` + critical log), `d_C=0 → s^{-7}` (`σ=7`). The new distributional point is that `d_C=5` has **in addition** a logarithmic `Δδ`-contact ambiguity from the `r^2` test jet; a local counterterm or finite-order `g(r)^n` accuracy cannot remove the leading `s^{-2}` power, and exact subtraction must kill the full `d_C=5` channel (power and contact) or leave `σ=2`. After exact subtraction of all `d_C≤5`, only `d_C=6` remains at `s^{-1}`, giving the required strict margin `σ=1<2`.

3. **Certified channel-sum / subtraction / window arithmetic (`PROVED` algebra).** `checks.py` verifies 756 exact rational channel sums for `L∈{2,3,4,5,7,16}`, `N=1..6`, `w∈{6,7,8}`, `d∈{0,4,5,6,7,8,9}` against `Raw=a^{w-7}Σ_j s_j^{d-w}`, the formula `σ=max(7-w,7-d)=7-min(w,d)`, `σ<2 ⇔ w≥6 and d≥6`, the unique inclusion-minimal subtraction set `{0,4,5}` at `κ=0`, and `m_min(κ)=floor(5+κ)`. The `(IB_η)` endpoint arithmetic is checked: at `η=1−κ` the power ratio is `≤1` for `Q=0`; for `Q>0` the `j=0` term grows with `N`. Ward/F3/scalar-Wightman DAG (16 edges) is acyclic, with subtraction → `(IB_η)` → `(FT1)` → Ward → `F3` → scalar `E1` → scalar Wightman; `E` enters only at scalar `E1`/reconstruction, not in `(I2)`.

4. **Adversarial audit notes.** (i) prior reports agree on `σ` after sign-convention reconciliation; our distributional finite parts give an independent analytic derivation of the same exponents and identify the exact pole/contact structure not tracked by scale-sum alone. (ii) Current `checks.log` ends `TOTAL 157 PASS, 0 FAIL`, not the stale `225 PASS/8 FAIL` note in the the prior campaign final synthesis; a prior report's `14,839/0` is consistent with its own log. (iii) No claim of actual 4D SU(2) Wilson `(I1)`, `(I1')_varpi`, density floor, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)` or `E` is made; actual Wilson inputs remain `OPEN`.

## 1. Distributional finite-part theorem (proof)

Write `r=|x|`, `u=r²`. For a smooth test φ on a ball, rotation invariance of `r^λ` means only the spherical average `ψ_φ(u)=⟨φ⟩_{S^3}(r)` enters. In `R^4`, `dx=2π² r³ dr = π² u du` (surface `|S^3|=2π²`), so for `Re λ > −4−2k` and a monomial `u^k`,
`∫_{|x|≤s} |x|^λ r^{2k} dx = π² ∫_0^{s²} u^{λ/2+1+k} du = 2π² s^{λ+2k+4}/(λ+2k+4)`.
Meromorphic continuation in `λ` gives the stated finite part and simple pole at denominator zero. The residue at `λ=−4−2k` is `2π² a_k`; at `k=0` the residue functional is `a_0=φ(0)` (`δ` contact), at `k=1` it is the coefficient of `r²` in the spherical average (`Δδ` contact, since `Δ(r²)=8` in `R^4`). For radial test `ψ=1` at `d=5`, the finite part is `−π² s^{-2}`, no `log`; a generic nonharmonic test adds `2π² a_1 log s`. Exact spherical averages use `E_{S^3}[x^{2a}]=∏(2a_i−1)!! / ∏_{j=0}^{|a|−1}(4+2j)`, certified exactly over all multiindices `|a|≤5`.

## 2. Consumer bridge and constants

`exact subtraction of d_C≤5` (including `d_C=0` connectedness or its vanishing) + residual order `w≥6` + `(H-I1-ext)+(H-OPE-ext)` ⇒ `σ=1<2` ⇒ `(IB_η)` for every `η∈(0,1)` at `κ=0` (or `(0,1−κ]` iff `Q=0`, else `(0,1−κ)`) ⇒ `(FT1)` ⇒ `Ward/F3` (`thm:ward`, scalar sector) ⇒ scalar `E1` with `E` ⇒ scalar-`D_0` Wightman on `H_0`. Constants: `d_C=6` raw `a^{-1}L(1-a)/(L-1)`, lattice `β_N a L(1-a)/(L-1)≤2β_N a`; unremoved `d_C=5` gives `σ=2`, `d_C=4` `σ=3`, `d_C=0` `σ=7`; `κ<1` is the exact floor-loss threshold. Labels: distributional theorem and finite algebra `PROVED`; consumer chain `PROVED-CONDITIONAL` on named open inputs; actual 4D SU(2) Wilson density floor/OPE/`(I2)`/`E`/mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
