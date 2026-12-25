# Positivity-gated reconciliation of the two-sided defect handoff with Smith's fixed-box seed split

## Summary

Two formulations of the finite-box seed at the heart of the UV-stability/continuum construction have been used with different inequalities: a one-sided fixed-box bound `D_N(S)≤2/137` (Smith's Lemma 10.75, Proposition 10.76, and the fixed-box cutoff comparison) and a two-sided handoff `|D_N(S)|≤2/137` with a two-box perturbation bound `|D_N-D_K|≤17ε`. This note reconciles them exactly. For reflection-positive/Wilson transfer families the finite-box defect `D_N(S)=16 log Z_N(S)-log Z_N(2S)` is nonnegative, so the one-sided, two-sided and nonnegative formulations coincide. The two-sided form is genuinely necessary only in the larger abstract class of positive partition functions where negative defects are allowed; the explicit family `log Z_r(S)=-1/15` (`D=-1`) is a sharp separator in that abstract class but violates transfer positivity. Exact rational witnesses further show that the adaptive all-side handoff strictly dominates the printed `(3/274,1/274)` fixed split whenever the strict continuum limit exists, while the fixed split covers the critical boundary; that the two-box constant `17` is sharp even among nonnegative-defect sequences; and that raising the target seed from `2/137` to any rational `s<s_opt≈0.01465816575` scales all handoff budgets linearly at an explicit cost in the certified gap rate.

## 1. Positivity gate and equivalence of seed variants

Let `Z_N(S)>0` be the partition function at cutoff `N` on a box of side `S`, and define
`D_N(S)=16 log Z_N(S)-log Z_N(2S)`, `D_∞(S)=lim_{N→∞}D_N(S)`.

Consider three seed conditions for all `N≥K` at one admissible side `ℓ_0`:
- `E_abs: |D_N(ℓ_0)|≤2/137`;
- `E_+: D_N(ℓ_0)≤2/137`;
- `E_+^pos: 0≤D_N(ℓ_0)≤2/137`.

**Theorem 1 (positivity gate).** For a reflection-positive torus family whose four coordinate doublings have positive self-adjoint transfer operators with nonnegative spectra and partition functions `Z_i` (`i=0` at side `S`, `i=4` at side `2S`),
`D_N(S)=Σ_{i=0}^3 2^{3-i}(2 log Z_i - log Z_{i+1}) ≥ 0`.
Consequently, on this class, for every `s>0`,
`E_abs ⇔ E_+ ⇔ E_+^pos`.

**Proof.** For one coordinate doubling write `Z_i ∝ Tr A_i` and `Z_{i+1} ∝ Tr A_i^2` with `A_i` positive. If `a_j≥0` are its eigenvalues, then
`(Tr A_i)^2 = (Σ_j a_j)^2 ≥ Σ_j a_j^2 = Tr A_i^2`,
so `2 log Z_i - log Z_{i+1} = log((Tr A_i)^2/Tr A_i^2) ≥ 0`. Iterating the four coordinate doublings gives the displayed identity with coefficient `16` on `log Z_0`, `-1` on `log Z_4`, and zero on `i=1,2,3`. On `D_N≥0`, `|D_N|=D_N`, so the three inequalities `|D_N|≤s`, `D_N≤s`, and `0≤D_N≤s` are equivalent. ∎

For Smith's lattice Wilson family, positivity is strict (`D_N>0`) because the row quantities `p_μ(v)` are positive. Reflection positivity alone gives `0≤D_N(S)≤16(E_++E_-)S^4` under the two-sided extensive envelope `e^{-E_-|T|}≤Z_T≤e^{E_+|T|}`. The upper seed is not implied: a two-sector reflection-positive constant model has `D=15 log 2>2/137`.

**Sharp abstract separator.** On an abstract class of positive partition functions with no transfer positivity, `log Z_r(S)=-1/15` gives `F_r=0`, `ρ≡0`, `D_r(S)=-1` for all `r,S`. Then `D_∞=-1<2/137`, all residual/defect bounds `(R_p)`,`(R_p^D)` hold with constant zero, yet `|D_N|=1>2/137`. Thus one-sided `D_∞<2/137` does not imply `E_abs` in that abstract class. The family has negative defect and makes `q=C_*D_N<0`, so Lemma 10.75 Step 7 (where `q>0`) does not apply; it is not a counterexample on the Wilson/reflection-positive class.

## 2. All-side handoff and the one-cutoff split

### 2.1 Adaptive all-side handoff

Assume `D_N(ℓ_0)≥0`, the defect convergence bound
`|D_N(ℓ_0)-D_K(ℓ_0)|≤C_p^D ℓ_0^p L^{-γK}` (`N≥K`)
with all-box consequence `|D_N(ℓ_0)-D_∞(ℓ_0)|≤C_p^D ℓ_0^p L^{-γN}`, and `D_∞(ℓ_0)<2/137`. Put `ε=2/137-D_∞(ℓ_0)>0`. For every integer
`K_0 ≥ (1/γ) log_L(C_p^D ℓ_0^p/ε)`
one has, for all `N≥K_0`,
`0≤D_N(ℓ_0)≤D_∞(ℓ_0)+C_p^D ℓ_0^p L^{-γK_0}≤2/137`.
Thus all three seed variants hold. Because `D_N≥0`, the absolute value in the two-sided hypothesis is redundant on physical families.

The strict limit hypothesis is sufficient but not necessary. The sequence `D_N=2/137-(1/137)2^{-N}` (`N≥1`) satisfies `D_N<2/137` for all `N≥1` and the defect bound with `C_p^D=1/137,ℓ_0=1,p=0,L=2,γ=1`, but `D_∞=2/137`. At `K=1` it has `D_1=3/274` and decay term `(1/137)2^{-1}=1/274`, so the fixed one-cutoff split below catches it exactly.

### 2.2 Fixed one-cutoff split and exact dominance

Smith's fixed-box cutoff comparison gives
`|D_N(h;S)-D_K(h;S)|≤C_B(S,h)e^{-dK}` (`N≥K`),
with `C_B(S,h)=16ℓ_{S,h}^{-1}C_S+ℓ_{2S,h}^{-1}C_{2S}`. Since `D_N≥0`, the upper seed follows from
`D_N(h;ℓ_0)≤D_K(h;ℓ_0)+C_B(ℓ_0,h)e^{-dK}`.
For any `η∈(0,2/137)`, the exact sufficient split is
`D_K(ℓ_0)≤2/137-η` and `C_B(ℓ_0,h)e^{-dK}≤η`.
The printed pair `(3/274,1/274)` is the equal split `η=1/274`, since `3/274+1/274=2/137`.

The adaptive handoff strictly dominates this fixed split whenever a strict continuum limit exists. Let
`D_N=3/250+(1/4)2^{-N}` (`N≥0`).
Then `D_∞=3/250<2/137`, `ε=2/137-3/250=89/34250`, and `|D_N-D_K|≤(1/4)2^{-K}`, so the defect bound holds with `C_p^D=1/4,ℓ_0=1,p=0,L=2,γ=1`. At `K_0=7`, `(1/4)2^{-7}=1/512≤89/34250` (whereas `1/256>89/34250` at `K=6`), so for all `N≥7`
`D_N≤3/250+1/512=893/64000=0.013953125<2/137`.
Yet `D_K>3/250>3/274` for every `K≥0`, so the fixed split condition `D_K≤3/274` fails at every cutoff. The two routes are therefore complementary at the critical boundary `D_∞=2/137`.

## 3. Two-box handoff and sharpness of `17`

Let `G_r(S)=log Z_r(S)-F_r S^4`, `ρ_{N,K}=G_N-G_K`. Then
`D_N-D_K=16ρ_{N,K}(ℓ_0)-ρ_{N,K}(2ℓ_0)`.
Writing `a=ρ_{N,K}(ℓ_0)`, `b=ρ_{N,K}(2ℓ_0)`, one has
`|D_N-D_K|=|16a-b|`, and `|a|≤ε_1`, `|b|≤ε_2` gives the exact asymmetric bound `|D_N-D_K|≤16ε_1+ε_2`.
For `ε_1=ε_2=ε`, `max_{|a|,|b|≤ε}|16a-b|=17ε`, attained at `(a,b)=(ε,-ε)` and `(-ε,ε)`. At `D_K=0` the seed `D_N≤2/137` permits exactly `ε≤(2/137)/17=2/2329`; and `2/137-17/4097=5865/561289>0`.

Nonnegative defects do not lower `17`. Take `ε=2/2329` and define, for sides `1,2,4,...` with `ℓ_0=1` and `F_r=0`,
`G_K(1)=ε/16`, `G_K(2)=ε`, `G_K(S)=0` for `S≥4`;
`G_N(1)=17ε/16`, `G_N(2)=0`, `G_N(S)=0` for `S≥4`.
All `G` are nonnegative and vanish for `S≥4`, so `G_r(S)=o(S^4)` and `Z_r(S)=exp(G_r(S))≥1`. Then
`ρ(1)=ε`, `ρ(2)=-ε`;
`D_K(1)=0`, `D_K(2)=16ε`, `D_K(S)=0` (`S≥4`);
`D_N(1)=17ε=2/137`, `D_N(2)=0`, `D_N(S)=0` (`S≥4`).
Thus every defect is nonnegative, the two-box maximum `17ε` is attained at `(ε,-ε)`, and the seed bound holds at exact equality `D_N(1)=2/137`. This is an algebraic nonnegative-defect witness; whether this particular two-cutoff family lifts to a reflection-positive transfer operator is not asserted.

## 4. Seed-threshold trade-off

For Smith's scalar envelope at seed threshold `s`, define `y(u)=u(6+u)/(6-2u)`, `g(u)=y(u)^2/(2-y(u)^2)`, `phi(u)=2u+g(u)`, greedy iterates `b_k=phi^k(s)/s`, `c_k=g(phi^k(s))/s^2`, `C_opt(s)=Σ_{k=0}^3 2^{3-k}c_k`, and `q(s)=s C_opt(s)`. The function `q(s)` is strictly increasing with a unique root `s_opt`, bracketed exactly by
`14658165750861829/10^18 < s_opt < 14658165750861830/10^18`.
For any rational target seed `s∈(2/137,s_opt)`, the greedy tuple is admissible, `q(s)<1`, and the dyadic doubling yields
`δ_{j+1}≤C_opt(s) δ_j^2`, and gap `≥ℓ_0^{-1}log(1/q(s))>ℓ_0^{-1}(1-q(s))`.
All handoff budgets scale linearly with `s`: adaptive `ε=s-D_∞`; fixed split `D_K≤3s/4`, decay `≤s/4`; two-box ceiling at `D_K=0`: `s/17`.

Exact rational examples:
- `s_*=2/137`: greedy tuple admissible, `q<1`, `1-q>463/100000`, gap bound `x+x^2/2>29/6250`.
- `s_mid=293/20000`: admissible, `q<1`, `1-q>3/5000` (gap `>3/5000`), and all fixed/two-box budgets strictly exceed the `2/137` budgets (`3s_mid/4=879/80000>3/274`, `s_mid/4=293/80000>1/274`, `s_mid/17=293/340000>2/2329`).
- `s_lo=14658165750861829/10^18`: admissible, `q<1`, `1-q>1/10^17`, all budgets larger; `s_hi=14658165750861830/10^18` is admissible and has `q(s_hi)>1`.

Thus raising the target seed slightly increases the handoff error tolerance but sharply reduces the guaranteed gap rate: at `s_mid` the fixed budgets rise by about 0.35% while the gap floor falls from about `0.00464` to `0.0006`; near `s_opt` the handoff gain is about 0.4% while `1-q(s_lo)≈7.67×10^{-17}`.

## 5. Scope and verification

All statements above are exact transfer/sequence algebra, finite-box conditional implications, or explicit model-class witnesses. They do not prove actual four-dimensional SU(2) Wilson existence, the continuum measure, or a mass gap; those remain open. The unconditional physical inputs (the convergence bound for the defect, the two-box response bounds, and the actual Wilson seed) are not proved here.

A pure-standard-library exact-rational check suite (43 checks, 0 failures) verifies every identity, inequality, witness and threshold listed above, including the cutoff certificate `2^57<137^10≤2^76`, the adaptive witness `D_N≤893/64000`, the critical-boundary sequence, the nonnegative two-box witness at `17ε=2/137`, and the `s_mid`/`s_lo`/`s_hi` greedy-tuple computations. A read-only source-anchor check (26 checks, 0 failures) locks the quoted statements of Smith's Lemma 10.75, Proposition 10.76, the fixed-box cutoff comparison and fixed-box seed remark.

**Credits.** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), for Lemma 10.75, Proposition 10.76, the fixed-box cutoff comparison and the fixed-box seed remark; T. Balaban (Comm. Math. Phys. 85/86/99/102/109/116/119/122) via the audited Smith source chain. No external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
