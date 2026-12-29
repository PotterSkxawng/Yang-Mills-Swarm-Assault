# Shortest Proof Chain and Exact Minimal Missing Lemma for the Actual-Wilson Tuned/Principal-Box Transfer Threshold

## Summary

For the actual 4D SU(2) Wilson transfer operator on principal boxes (spatial torus side `2T_N`, time extent `T_N=⌊Ns⌋`, normalized positive transfer operator `R_{N,s}`), the tuned-box trace criterion is

```
X_N(s) = log Tr R_{N,s}^{T_N} - log λ_max(R_{N,s})^{T_N} = log(1+θ_T) ≤ c = 1/8192,
θ_T = Σ_{j≥1} r_j^T,   δ = e^c - 1,   a_* = log(1/δ) = 9.010852311502157...
```

We isolate the single exact missing lemma on the shortest proof chain to the actual-Wilson tuned/principal-box threshold. All actual-Wilson threshold statements remain open; no actual-Wilson proof or counterexample is claimed here.

## 1. Shortest-chain equivalence

Let `(FL_princ)` be the pinned-slope statement: there exists `s>0` such that for all sufficiently large `N`, `X_{β_N}(⌊Ns⌋)≤c`. Let `(B_tun)` be the moving-box statement: there exist `t_0>0` and `N_0` such that for all `N≥N_0` there is an integer `T_0∈[3,N t_0]` with `X_{β_N,(2T_0)^3}(T_0)≤c`.

- `(FL_princ) ⇒ (B_tun)` is elementary (take `t_0=s` and `T_0=⌊Ns⌋≤Ns`).
- `(B_tun) ⇒ (FL_princ)` holds at the rescaled slope `s=R t_0`:
  - with `R=15` (`u^{15/2}/64=9.7138e-5<c`, `u^7/64>c`, `u=32/63`) under the quoted v4 Theorem 13(a) pinning inequality;
  - with minimal integer `R=5` under the positive-symmetric-torus-transfer ascent envelope `X(T)<(1/28) q^{T/(2T_0)}`, `q=28(e^{27c}-1)=0.092437404720...`, floor-safe for `N t_0≥5` (certificates `q^5<(28c)^2`, `q^2>28c` at `R=4`, and `q^{12}<(28c)^5` for the floor loss). At `R=5`, `(1/28)q^{5/2}=9.27815e-5=0.7601c<c`; at `R=4`, `(1/28)q^2=3.0517e-4>c`.
- Combining with the exact finite-box trace identity `θ_T=e^{-q_T}M_eff`, `q_T=-T log r_1`, `M_eff=Σ_{j≥1}(r_j/r_1)^T`, gives
  `X_T≤c ⇔ q_T - log M_eff ≥ a_*`
  and, by the exact energy-shell identity
  `M_eff = m_1 + s_N∫_0^∞ e^{-s_N u} G(u) du`
  (`G` the excited-state Weyl counting function, `m_1` the edge multiplicity), the existential chain
  `(B_tun) ⇔ (FL_princ) ⇔ (FL_shell)`.

## 2. Exact minimal missing lemma

The unique non-proved leaf of the shortest chain is the uniform actual-Wilson shell/edge bound at one fixed slope:

```
(FL_shell)  ∃s>0 ∃N_0 ∀N≥N_0:
   m_{1,N}(s) + s_N ∫_0^∞ e^{-s_N u} G_N(s,u) du ≤ e^{-(q_{T,N}(s)-a_*)}
⇔ ∃s>0 ∃N_0 ∀N≥N_0: q_{T,N}(s) - log M_eff,N(s) ≥ a_*
⇔ ∃s>0 ∃N_0 ∀N≥N_0: X_{β_N}(⌊Ns⌋) ≤ c.
```

All other nodes of the shortest dependency DAG are proved algebra or named quoted positive-symmetric-torus-transfer inputs; deleting this heap leaf makes the target underivable (machine-checked acyclicity, unique open leaf, and reachability).

Why inherited inputs do not close it: fixed-slice ceilings are fixed-box statements; the exact two-sided class infimum is below `c` at time extent `T≥2`; fixed polynomial/exponential Weyl majorants are not implied by the criterion; the ascent envelope only transfers a passing box to larger boxes; consumer/pinning maps are downstream of a passing box. None supplies the first uniform actual-Wilson bound at a fixed slope.

## 3. Floor-corrected Laplace-Stieltjes majorant theorem

For every nondecreasing right-continuous `H:[0,∞)→[0,∞)` with `H(0)=0` and finite `s∫e^{-su}H(u)du`, and every positive transfer spectrum with `G≤H`,

```
M_eff ≤ m_1 + s∫_0^∞ e^{-su} ⌊H(u)⌋ du,
```

and this constant is exact: the supremum over `G≤H` is the right side, approached by atomic spectra. Indeed `G` is integer-valued, so `G≤H ⇔ G≤⌊H⌋`, and floor preserves monotonicity and right-continuity. This corrects the general real-valued sharpness clause of the energy-shell majorant theorem (example: `H(u)=u/(2(1+u))` has `0<H<1/2`, forcing `G≡0` and exact supremum `m_1`, while the un-floored integral is positive) and gives the exact staircase constant for non-integer additive constants in polynomial/exponential majorants. Soundness and the exact shell identity used on the chain are unaffected.

## 4. Corrected constant audits

In the seed convention `n=2j` (spin `n/2`, dimension `n+1`, `r_n=I_{n+1}(β)/I_1(β)`):

- the exact gauge-invariant multiplicity table for `n_i≤1` on the one-site slice is `1,3,6,5` (15 states), using the step-2 tensor rule `V_{n/2}⊗V_{m/2}=⊕_{k=|n-m|,step 2}^{n+m} V_{k/2}`;
- the single-link trace sum is `S_T(β)=Σ_{n≥0}(n+1)^2 r_n(β)^T`. At `β=1`: `S_1=2.404881925511...`, `S_2=1.245000694077...`, `S_3=1.055974999215...`; `A_2=e^{-12}(S_2^3-1)=5.71279250e-6=0.046796δ`, `A_3=e^{-18}(S_3^3-1)=2.70332110e-9`;
- the low-sector exponent is `e^{-6}(1+3r_1+6r_1^2+5r_1^3-1)=23.0667δ` with `r_1=0.240193723870...`;
- fixed-slice block trace bounds `2e^3c_1^2c_0=3.34687061...` and `5e^3c_1^3=2.00974329...` lie below the neutral block bound `6.279606331`.

## 5. Reproduction and scope

All constants above are certified by deterministic exact rational interval arithmetic (Taylor enclosures for exponentials and positive Bessel series with geometric tails) with corruption controls rejecting the superseded `(2n+1)^2` weights, the erroneous step-1 multiplicity table, the ceiling-instead-of-floor correction, and old constant values; the proof DAG is checked for acyclicity, a unique open leaf, and underivability without it.

**Scope.** Exact finite-box transfer algebra, quantifier/floor arithmetic, and constant audits. Actual 4D SU(2) Wilson `(B_tun)`, `(FL_princ)`, `(FL_shell)`, Smith `E`, `(P)`, `(H2)`, mass gap and Clay remain open. No toy, finite-slice, abstract-class, or conditional result is presented as an actual-Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
