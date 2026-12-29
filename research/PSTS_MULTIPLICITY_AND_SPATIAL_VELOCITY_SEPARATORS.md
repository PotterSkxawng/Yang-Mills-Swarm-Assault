# PSTS multiplicity and spatial-velocity separators for the tuned-box criterion

**Scope.** All statements below concern exact finite-dimensional transfer algebra, the abstract positive symmetric torus system (PSTS) class, or explicit local 4D lattice Gaussian/spin testbeds. They do **not** prove or refute the actual 4D SU(2) Wilson tuned-box criterion `(B_tun)`, `(B°)`, `(P)`, Smith `E`, the mass gap, or `(H2)`; those remain open. Labels: `PROVED` for exact model-class theorems and rational certificates; `OPEN` for the connected single-field spin frontier.

Recall `c = 1/8192`, `δ = e^c − 1`, and
`(B_tun)`: there exist `t_0 > 0` and `N_0` such that for every `N ≥ N_0` there is an integer `T_0` with `3 ≤ T_0 ≤ N t_0` and `X_{N,T_0} ≤ c`, where `X_{N,T} = log Tr R_{N,T}^T` for a normalized transfer operator `R_{N,T}` on spatial torus `(Z/2T Z)^3`.

## 1. Abstract PSTS separator with unbounded low-energy multiplicity (`PROVED`)

For `N ≥ 2`, set `α_N = 1/(108N)` and `m_N = ceil(exp(N^5))`, and define
`Z_N(n) = 1 + m_N exp(−α_N n_1n_2n_3n_4)` for `n_μ ≥ 3`.

**Theorem A.**
1. `Z_N` is a PSTS: `Z_N(n) ≥ 1`, `Z_N(πn) = Z_N(n)` for all permutations; and for every spatial torus `s = (s_1,s_2,s_3)` there is a finite-dimensional symmetric, entrywise strictly positive, stochastic, positive semidefinite matrix `T_s` (dimension `d = m_N+1`, eigenvalues `1` simple and `λ_s = exp(−α_N V(s))` with multiplicity `m_N`, where `V(s)=s_1s_2s_3`) with `Tr T_s^M = Z_N(s,M)` for all `M ≥ 1`. Thus the top eigenvalue `1` is simple (unique vacuum) and the kernel is strictly positive.
2. The physical gap is uniformly positive: for every `N ≥ 2` and every box `s=(2T)^3`, `T ≥ 3`,
   `N(1−λ_s) = N(1−e^{−α_N V(s)}) ≥ 1`.
3. Nevertheless, for every fixed `t_0 > 0`, every integer `N` with `N² > 2 + (2/27)t_0^4`, and every integer `3 ≤ T ≤ N t_0`,
   `X_{N,T} = log Z_N((2T,2T,2T,T)) > log 2 > c`.
   Hence this PSTS with strict positivity, unique vacuum and uniform positive physical gap fails `(B_tun)` for every `t_0 > 0`.

*Proof.* The spectral claim follows from `T_s = λ_s I_d + (1−λ_s)J_d/d`. For the gap use `1−e^{−x} ≥ x/(1+x)` and `α_N V ≥ 2/N`. For failure, `α_N (2T)^3 T = (8/(108N))T^4 ≤ (2/27)t_0^4 N^3`; since `m_N ≥ e^{N^5}`, `m_N e^{−α_N(2T)^3T} ≥ e^{N^3(N²−(2/27)t_0^4)} > 1`, so `X_{N,T} > log 2 > c`.

**Consequence.** PSTS exchange symmetry plus strict positivity, simple Perron eigenvalue, unique vacuum and uniform physical gap does **not** force `(B_tun)` without a uniform bound on the low-energy excited multiplicity/rank. Constant or `log m_N = O(N^4)` multiplicity is defeated by taking `t_0` large; super-quartic growth `log m_N/N^4 → ∞` defeats every fixed `t_0`. This is an abstract PSTS (its operator dimension grows with `N`), not a local lattice model.

## 2. Local Gaussian spatial-coupling family: exact velocity dichotomy (`PROVED`)

Fix `γ>0`, temporal coupling `c_0>0`, spatial coupling `c_s = v_N² c_0 > 0` in all three spatial directions, and `m_0² = 2c_0(cosh(γ/N)−1)`. On fields `φ_t:(Z/2T Z)^3 → R`, take the nearest-neighbour 4D action
`S_N(φ) = ∑_t [ (c_0/2)∑_x(φ_{t+1,x}−φ_{t,x})² + ½∑_x(m_0²φ_{t,x}² + c_s∑_{i=1}^3(φ_{t,x+e_i}−φ_{t,x})²) ]`.
Its symmetric transfer kernel is entrywise strictly positive, reflection-positive (symmetric positive semidefinite Mehler kernel), local, translation- and rotation-invariant, with a unique Gaussian vacuum.

**Theorem B.** The exact eigenfrequencies satisfy
`cosh ω_N(k) = cosh(γ/N) + v_N² ∑_{j=1}^3 (1−cos k_j)`, `k_j = π n_j/T`, `n_j∈{0,…,2T−1}`,
with `ω_N(0)=γ/N ≤ ω_N(k)`. The normalized trace is `X_{N,T} = ∑_k −log(1−e^{−Tω_N(k)})`, and the physical edge gap is `N(1−e^{−γ/N}) ≥ γ/2` for `N≥γ`, uniformly in `T`.
1. **(Fail for vanishing velocity)** If `v_N → 0` (spatial coupling still strictly positive at every `N`), then for every fixed `t_0>0`, all sufficiently large `N`, and every integer `3≤T≤N t_0`, `X_{N,T}>c`. Hence `(B_tun)` fails.
2. **(Pass for uniform velocity)** If `v_N ≥ v_0 > 0` uniformly, then `(B_tun)` holds, with explicit witness `T_0 = floor(t_0 N)` and `t_0 = ceil((4/γ)(2·8192(4/v_0)^3−1))+1`.

*Proof sketch.* (1) Split at `T=4N/γ`: for smaller `T`, the zero mode gives `X≥−log(1−e^{−4}) > 1/81 > c`; for larger `T`, `Tω_N(k) ≤ (3/2)(γt_0+8)` on the `(2K_N+1)^3` lattice momenta with `|n_j|≤K_N`, `K_N=floor(4/(πv_N))→∞`, so `X ≥ (2K_N+1)^3 e^{−(3/2)(γt_0+8)} → ∞`. (2) `Tω_N(k) ≥ γt/2 + v_0|n|` with `t=T/N`, giving `X_{N,T} ≤ 2e^{−γt_0/4}((1+e^{−v_0})/(1−e^{−v_0}))^3 ≤ 2(4/v_0)^3/(1+γt_0/4) ≤ c`.

**Consequence.** Nonzero nearest-neighbour spatial coupling in all three directions is not enough for `(B_tun)`; a uniform propagation velocity / spectral-density bound is the sharp additional input in this solvable class. The isotropic single-field Gaussian PSTS has `v=1` and satisfies `(B_tun)`.

## 3. Hostile audit of the isotropic 4-field line-factor PSTS (`PROVED` axioms; factorized)

For four independent `q`-state fields per site, field `μ` coupled only along axis `μ` with `T(r)=rI+(1−r)J/q`, one has
`Z(n) = ∏_{μ=1}^4 [1+(q−1)r^{n_μ}]^{∏_{ν≠μ}n_ν}`.
This model satisfies every literal separator axiom: local 4D Gibbs weight (strictly positive), reflection positivity (transfer operator tensor product of PSD factors), entrywise strictly positive transfer kernel, unique vacuum/simple Perron eigenvalue, uniform physical gap (`1−r_N` normalized; `N(−log r_N)∈[1,2]` for `r_N=1−1/N`), PSTS (P1) and (P2), and nonzero spatial coupling in all three spatial directions. It fails `(B_tun)` for bounded `γ_N`, with `X_{N,T}=(2T)^3 log(1+(q−1)r_N^T)`. However, its normalized transfer operator is `T(r_N)^{⊗(2T)^3}` times rank-one projections: only the time-direction field is dynamical and it is spatially ultracold; the three spatial fields are static in time and their scalar factors cancel from `X_{N,T}`; they restore (P1) only. This is a factorized/direction-decoupled construction, not a fully connected single-field interacting PSTS.

The anisotropic Gaussian model with action `(N²/2)` temporal and `(1/2)` spatial/mass couplings is exactly the `v_N=1/N→0` case of Theorem B; its sample traces and modular determinant witness were independently reproduced (with a labeling note that the printed modular integers are `det(2Q)`, not `det(Q)`; the inequality witness is unchanged).

## 4. Exact open frontier

The single-field connected 4D Potts/`T(r)` local PSTS, `Z(n)=∑_σ∏_{edges}T(r)_{σ_xσ_y}`, is local, isotropic, reflection-positive, strictly positive, has unique vacuum and satisfies (P1)/(P2), but its `(B_tun)` status under a uniform physical gap is **OPEN**. No fully connected single-field local PSTS counterexample is known, and no implication is proved for it. The exact missing hypothesis for a forcing theorem is a uniform low-energy multiplicity/rank bound, equivalently a connected dynamical transfer with uniform spatial mixing or propagation velocity. Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(FL_princ)`, `(P)`, Smith `E`, `(H2)` and the mass gap remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
