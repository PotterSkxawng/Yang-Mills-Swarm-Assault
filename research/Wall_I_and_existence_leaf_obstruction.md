# Exact Obstruction of the Two Single-Leaf Open Cuts on the Wall-I / Existence Route to 4D SU(2) Wilson Yang-Mills

**Theme:** principal · Wave report · Proof and obstruction synthesis (Wall-I / existence branch)

## 1. Result summary

The shortest route to a 4D SU(2) Wilson mass gap through the current consumer graphs leaves two single-leaf open cuts on the Wall-I / existence half:

1. the existence / ultraviolet-stability leaf `R47` - Smith's Remark 4.7 reading of Balaban's `(B4)` coupling hypothesis, explicitly a reading of proofs and not a printed theorem; and
2. the Wall-I leaf `E_WILSON` - the partition-function defect bound `D_N(h;ℓ0)≤2/137`, equivalently the single-cubic-torus excited-trace bound `(B_*)` at threshold `x_*≈0.00271157`.

Both are obstructed exactly. For `R47` we prove an extremal-profile theorem in the class of sequences satisfying every displayed band and window inequality: the sharp lower constant obtainable from those inequalities is `c_*(E)=1/2−2E/A_L`, and the needed lower-half bound on the last `n_0=ceil(8E/A_L)` steps with coefficient `1/4` holds throughout that class if and only if `E≤A_L/8`. For `E>A_L/8` an explicit profile satisfies all displayed bounds yet violates the target bound at every `1≤m<n_0`; hence no proof using only the printed band/window inequalities can close `R47` in that regime. For `E_WILSON` we certify the exact threshold constants by rational arithmetic and confirm it remains open: it is not derivable from bulk pressure/RG outputs (a spectator model gives `D_N=15 log g` for all boxes and couplings), and no accepted result proves `(B_*)`.

**Scope.** All stated theorems are exact rational algebra, an abstract band-class obstruction, or exact model-class separations. No actual 4D SU(2) Wilson trajectory counterexample or actual-Wilson theorem is claimed; `R47`, `E_WILSON`, the mass gap, and the Clay problem remain open.

## 2. The existence leaf: exact obstruction to closing the Remark 4.7 reading

### 2.1 Source-locked gap

In the cited source TeX, Remark 4.7 states that the coupling properties used in place of the two-sided bound `(0.31)` are the pairwise comparisons `(2.6)`, the summation inequality `(2.46)`, the upper half of `(0.31)` at every step, its lower half on windows of length `m≥n_0=ceil(8E/A_L)`, and the envelope `g_k≤γ_k`. The remark says explicitly that this is a reading of the proofs and not a printed statement, and notes that the lower half of `(0.31)` on the last `n_0` steps, `u_k−u_N≥c(N−k)log L` with fixed `c>0`, would require the last increments to be positive, which the band does not give. The displayed `(B4)` hypothesis still literally assumes the two-sided `(0.31)`.

The available band lemma gives, with `A_L=c_G log L>0`, `u_k=g_k^{-2}`, `D'=3A_L/2+2E`:
`(A_L/2)(n−k)−2E ≤ u_k−u_n ≤ (3A_L/2)(n−k)+2E`, `|u_{k+1}−u_k|≤D'`, and `u_j≥(u_n+A_L(n−j))/2`. Proposition `s03:prop:uv` derives `u_k≤u_N+(3A_L/2+2E)m`, `u_k≥γ^{-2}+(A_L/2)m`, and `u_k≥u_N+(A_L/4)m` for `m=N−k≥n_0`.

### 2.2 Extremal band-profile theorem

Let `A=A_L>0`, `E>0`, `γ>0` with `4Eγ²≤1`, `h≥γ^{-2}+2E`, `N≥1`, and `n_0=ceil(8E/A)`. Define
`u_N:=h` and `u_{N-m}:=h+(A/2)m−2E` for `1≤m≤N`.

**Theorem.**
1. This profile satisfies `u_k≥γ^{-2}`, `|u_{k+1}−u_k|≤D'`, the full band, the strong band `u_k≥(u_N+Am)/2`, and all three displayed `(0.31)` bounds including the lower window `u_k≥u_N+(A/4)m` for `m≥n_0`.
2. The largest constant `c` such that `u_{N-m}−u_N≥c\,A m` for all `1≤m≤N` is exactly `c_*(E)=1/2−2E/A`, attained at `m=1`.
3. The target lower bound `u_{N-m}−u_N≥(A/4)m` holds at every `1≤m<n_0` iff `E≤A/8`. For `E>A/8` it fails at every `m=1,…,n_0−1`; for `E≥A/4`, `c_*(E)≤0` and no positive proportional constant holds at all.

**Proof.** Direct algebra: for `m≥1`, `u_{N-m}−u_N=(A/2)m−2E`, which lies in `[(A/2)m−2E,(3A/2)m+2E]`; the step from `u_{N-1}` to `u_N` is `2E−A/2`, of modulus at most `3A/2+2E`, and all earlier steps equal `A/2`. `h≥γ^{-2}+2E` and `γ^{-2}≥4E` give `u_k≥γ^{-2}+(A/2)m` and `u_k≥(u_N+Am)/2`. The upper `(0.31)` bound follows from `A/2 m−2E≤(3A/2+2E)m`. The lower window bound is equivalent to `(A/4)m≥2E`, i.e. `m≥n_0`. The identity `u_{N-m}−u_N=c_*(E)Am+2E(m−1)` proves the sharp constant and the violation range. ∎

**Consequence.** Any attempt to close `R47` using only the displayed band and window inequalities cannot succeed when `E>A_L/8`: the extremal profile is a valid counterexample in the band-admissible class. If `E≤A_L/8`, the band inequality itself yields the last-`n_0`-step lower half with coefficient `1/4`, so the obstruction is sharp. For SU(2) with `L=13`, rational enclosures give `A_L∈(0.9529,0.9530)`, so `A_L/8∈(0.1191,0.1192)` and `A_L/4∈(0.2382,0.2383)`; the actual transient `E` is a fixed dynamical constant not known from the accepted corpus. *The profile is not claimed to be an actual admitted Wilson trajectory*; closing `R47` in the `E>A_L/8` regime requires a new last-increment positivity/recursion input.

## 3. The Wall-I leaf: exact threshold audit and open status

For the partition-function defect `D_N(h;S)=16 log Z_N(S)−log Z_N(2S)` and `D_*=2/137`, exact rational arithmetic certifies:

- `C_*=1708/25`, `q=C_*D_*=3416/3425`, `1−q=9/3425`, and `log(3425/3416)∈(0.002631195,0.002631196)`.
- With `Φ_*(x)=2Σ_{i=0}^3 2^{3−i} log(1+(e^{3^i x}−1)^2)`, strictly increasing for `x>0`:
  `Φ_*(27115/10^7)<2/137<Φ_*(27116/10^7)`, hence the unique root `x_*` satisfies `0.0027115<x_*<0.0027116`; `s_*=e^{x_*}−1∈(0.0027151,0.0027153)`.
- The rational certificate at `x_0=13/5000` gives `Φ_*(x_0)<2/137`, with the exact rational majorant `4510755686051960411795948830/315434892055266535668205698961`.
- With `δ_j^max=25/1708·(3416/3425)^{2^j}` exactly: `δ_10^max=9.89266…×10^{−4}>1/8192>δ_11^max=6.6861…×10^{−5}`, and `δ_10^max<13/5000<x_*<δ_9^max`. Thus dyadic level `j=10` is the first level below `x_*`, and the `1/8192` cubic seed is recovered at `j=11` (correcting the earlier `j=10` coverage claim). `x_*/(1/8192)∈(22.21,22.22)`.
- The universal linear bridge `MAC(2)` gives `512/35072=2/137`, and `1/35072<1/8192`.

**Obstruction to closure.** The spectator class `Z_N(S)=g·exp((S/a_N)^4 f_N(S))` has `D_N=15 log g` for every box and coupling; with `g=2`, `15 log 2>10.3972>2/137` (factor `≈712`). Arbitrary bulk RG/free-energy behavior can therefore coexist with failure of `E_WILSON`. No accepted result proves `(B_*)` or `E_WILSON`; the leaf remains open, with `(B_*)` at `x_*` its sharpest verified equivalent single-cubic-torus form.

## 4. Verification and scope

A deterministic pure-standard-library exact-arithmetic certificate (51 checks, 0 failures) verifies every rational constant, `exp`/`log` enclosure, root bracket, `δ_j` comparison, extremal-profile inequality, sharp constant, and violation list. The companion public package includes this report and the reproducible check script and log.

**Final status.** Exact extremal-profile theorem and sharp band-only constant `c_*(E)=1/2−2E/A_L` (proved); extremal profile violating the unprinted last-`n_0`-step bound for `E>A_L/8` (counterexample in the abstract band-admissible class only); exact Wall-I threshold/constant certificate (proved); `R47`, `E_WILSON`, actual 4D SU(2) Wilson existence and mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
