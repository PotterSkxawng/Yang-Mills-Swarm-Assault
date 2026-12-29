# Hostile audit of local reflection-positive / PSTS separators for the tuned-box criterion

## Summary

This note reports an independent adversarial audit of the leading finite-model separator claims for the tuned-box criterion `(B_tun)` in the class of local reflection-positive transfer systems. Three results are established.

1. **A claimed exact phase boundary for the spatially ultralocal product-Markov family is false as stated; the corrected criterion is `liminf γ_N / log N > 0`.**
2. **Three smaller domain/quantifier slips are repaired, and the exact two-sided operator-class extremum and its certified `β=1` constants are confirmed.**
3. **A four-field line-factor PSTS separator and an anisotropic Gaussian spatial-coupling separator are both valid finite-model counterexamples to the literal kill test, but neither is an actual four-dimensional SU(2) Wilson statement; the line-factor model's spatial coupling is carried by Euclidean-time-static spectator fields.**

All actual 4D SU(2) Wilson targets-`(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap, and continuum existence-remain open. No finite-model or abstract-class result here is promoted to a Wilson theorem.

---

## 1. Corrected phase boundary for the product-Markov family

Consider `q ≥ 2`, `0 < r_N < 1`, the symmetric stochastic kernel `T(r_N) = r_N I + (1-r_N) J/q` on `q` states, and the spatially ultralocal four-dimensional transfer operator on the principal box
\[
R_{N,T}=T(r_N)^{\otimes(2T)^3},\qquad X_{N,T}=\log\operatorname{Tr} R_{N,T}^T=(2T)^3\log\bigl(1+(q-1)r_N^T\bigr).
\]
Put `r_N = 1 - γ_N/N` with `0 < γ_N < N`, so the physical edge gap is `-N log r_N = γ_N + O(γ_N^2/N)`. The tuned-box criterion is
\[
(B_{\rm tun}):\quad \exists t_0>0\ \exists N_0\ \forall N\ge N_0\ \exists T_0\in\mathbb Z:\quad 3\le T_0\le Nt_0,\quad X_{N,T_0}\le c=\frac1{8192}.
\]

A prior claim that `(B_tun)` holds iff `γ_N→∞` is **false**. Its proof used `r_N^{T_0} ≤ e^{-γ_N T_0}` instead of the correct `r_N^{T_0} ≤ e^{-γ_N T_0/N}`, and its displayed witness `T_0 = ceil((\log((q-1)/\delta)+4\log N)/\gamma_N)` fails; for `q=2`, `N=10^8`, `γ_N=13/4`, it gives `T_0=25` with `X_{N,25}>4.4\times10^4`.

**Corrected theorem.** For this family,
\[
(B_{\rm tun})\quad\Longleftrightarrow\quad \liminf_{N\to\infty}\frac{\gamma_N}{\log N}>0.
\]

*Failure when the lower limit is zero.* Along a subsequence with `γ_N/\log N\to0`, fix `t_0>0` and let `3≤T≤Nt_0`. If `T≤N/(2γ_N)`, Bernoulli gives `r_N^T≥1/2`, so `X_{N,T}≥216\log(1+(q-1)/2)>c`. If `T>N/(2γ_N)`, use `log(1+(q-1)r)≥r\log q` and `(1-u)^T≥e^{-2uT}` for `0≤u≤1/2`:
\[
X_{N,T}\ge (2T)^3\log q\,e^{-2\gamma_N T/N}
>\Bigl(\frac{N}{\gamma_N}\Bigr)^3\log q\,e^{-2\gamma_N t_0}.
\]
The logarithm of the right side is `3\log N-3\log γ_N+O(1)-2γ_N t_0=(3-o(1))\log N\to\infty`. Hence `X_{N,T}>c` for every admissible `T` and all large `N` on the subsequence, for every `t_0>0`; thus `(B_tun)` fails. In particular `γ_N=ceil(√log N)→∞` still fails.

*Passage when the lower limit is `L>0`.* Choose `t_0>12/L` and `T_N=floor(Nt_0)`. For large `N`, `γ_N≥(L/2)\log N` and `T_N≥Nt_0/2`; hence
\[
r_N^{T_N}\le e^{-\gamma_N T_N/N}\le e^{-\gamma_N t_0/2}\le N^{-Lt_0/4},
\]
so `X_{N,T_N}\le 8t_0^3(q-1)N^{3-Lt_0/4}\to0<c`. Thus `(B_tun)` holds. The witness is linear in `N`, not logarithmic in `N`.

Surviving parts of the earlier analysis: bounded `γ_N` along a subsequence fails `(B_tun)` for every `t_0`; the explicit rational witnesses `q=2, r_N=1-1/N, t_0=1` (`X_{N,T}≥216\log(5/4)>43.2>c`) and `r_N=1-1/N, t_0=2` are valid; a uniform normalized gap `r_N≤1-γ_0` gives `(B_tun)` with a logarithmic witness.

---

## 2. Three additional repairs and one confirmation

- **PSTS axiom domain.** For a four-torus `n=(n_1,n_2,n_3,n_4)`, the PSTS permutation axiom is stated on all `n_μ≥3`. A prior non-PSTS witness comparing `(2,2,2,3)` with `(3,2,2,2)` lies outside this domain. The conclusion remains true with the admissible witness `(3,3,3,4)` versus `(4,3,3,3)`:
  \[
  Z((3,3,3),4)=\Bigl(\frac{17}{16}\Bigr)^{27}\ne\Bigl(\frac98\Bigr)^{36}=Z((4,3,3,3),3).
  \]
- **Small-`N` arithmetic slip.** In the `t_0=2` rational witness chain, the displayed inequality `8N^3/17≥216/17` fails at `N=2` (`64/17`). Since `T>N≥2` forces `T≥3`, one has `(2T)^3≥216` directly, and the conclusion `X_{N,T}>216/17>c` still holds.
- **Fixed-`t_0` critical boundary.** For the abstract product-exponential PSTS `Z_N(n)=1+(q-1)e^{-\alpha_N|n|}`, the condition at fixed `t_0` is `liminf \alpha_N N^4 > \log((q-1)/\delta)/(8t_0^4)` (strict), not `≥`. At exact equality with non-integer `t_0` (e.g. `t_0=3/2`), the floor loss `floor(Nt_0)^4/(Nt_0)^4<1` on odd `N` makes `X_{N,T}>c` for every admissible `T`. The critical constant `(\log(1/\delta)+\log(q-1))/8` (equal to `\log(1/\delta)/8≈1.1263565389` for `q=2`) and the rational witnesses `A=113/100` (passes at `t_0=1`) and `A=112/100` (fails at `t_0=1`, passes at `t_0=2`) are confirmed.
- **Two-sided operator-class extremum confirmed.** For `D` with decreasing positive eigenvalues `d_0≥d_1≥…>0`, `T_D=D^{1/2}KD^{1/2}`, `mI≤K≤MI`,
  \[
  \min_{mI\le K\le MI}X_T=\log\Bigl(1+e^{-2\beta PT}\sum_{i\ge1}\bigl(d_i/d_0\bigr)^T\Bigr),
  \]
  attained at `K_*=mI+(M-m)P_0`. At `β=1` on the one-site spatial torus, exact rational interval computations confirm `S_1≈4.4239253179`, `S_2≈1.5588706503`, `S_3≈1.1262319002`, and `A_T=e^{-6T}(S_T^3-1)` with `A_2≈1.71311504×10^{-5}<0.141δ`, `A_3≈6.52620806×10^{-9}<6×10^{-5}δ`, while the invariant low-sector exponent gives `e^{-6}Q_1>δ` (ratio `23.0667`). Consequently, at `β=1` and spatial geometry `(1,1,1)`, a proof based only on `mI≤K≤MI` and the spectrum of `D` cannot certify a tuned-box ceiling at `T=2` or `T=3`; for spatial side `L≥2` the same mechanism fails for every `T≥3`. This is a statement about the relaxed operator class, not about the actual Wilson multiplication operator `K`.

---

## 3. Four-field line-factor PSTS separator: verified, with spectator-field caveat

Take four independent `q`-state fields, one per coordinate direction, each coupled only along its own axis by `T(r_N)`. On a 4D torus with side lengths `n=(n_1,n_2,n_3,n_4)`,
\[
Z_N(n)=\prod_{\mu=1}^4\bigl[1+(q-1)r_N^{n_\mu}\bigr]^{\prod_{\nu\ne\mu}n_\nu}.
\]
This is an exact local 4D product-line Gibbs partition function. It satisfies the PSTS axioms: `Z_N(πn)=Z_N(n)` for every permutation of the four lengths and `Z_N≥1`; and for a spatial torus `s=(n_1,n_2,n_3)`, `M≥3`, with `V=n_1n_2n_3`,
\[
Z_N(s,M)=\Lambda(s)^M\bigl(1+(q-1)r_N^M\bigr)^V,\qquad
\Lambda(s)=\prod_{\mu=1}^3\bigl[1+(q-1)r_N^{n_\mu}\bigr]^{\prod_{\nu\in\{1,2,3\}\setminus\{\mu\}}n_\nu},
\]
so the finite-dimensional positive Hilbert-Schmidt operator `T_s=Λ(s)T(r_N)^{⊗V}` satisfies `Tr T_s^M=Z_N(s,M)` for all `M≥3`. The transfer kernel is symmetric, entrywise strictly positive, has a simple Perron eigenvalue, and reflection positivity holds. For `r_N=1-1/N`, the normalized gap is `1-r_N` on every spatial torus and the physical edge gap `-N log r_N≥1` is uniformly positive.

On the principal box `s=(2T)^3`, `M=T`, the scalar `Λ(s)` cancels from the normalized trace:
\[
X_{N,T}=(2T)^3\log\bigl(1+(q-1)r_N^T\bigr).
\]
For bounded `γ_N` (for example `r_N=1-1/N`), the bounded-`γ` two-case proof gives `X_{N,T}>c` for every fixed `t_0>0`, every `3≤T≤Nt_0`, and all large `N`; hence `(B_tun)` fails.

**Objection.** The three spatial fields are static in Euclidean time: their transfer kernels are rank-one, they have no excited temporal spectrum, and they appear only in the scalar factor `Λ(s)`, which cancels from the normalized transfer operator `R_s=T(r_N)^{⊗V}` and from `X_{N,T}`. They restore the PSTS permutation symmetry by spectator-field symmetrization while the dynamical sector remains the spatially ultralocal time field. Thus the model satisfies the *literal* kill test (local reflection positivity, strict positivity, simple Perron eigenvalue, uniform positive physical gap, PSTS `(P1)/(P2)`, and nonzero nearest-neighbour spatial interactions) and fails `(B_tun)`, but it does **not** refute a strengthened conjecture in which the dynamical transfer operator itself has genuine spatial coupling or an irreducible space-time sector. It should be described as a PSTS separator with time-static spectator spatial fields.

---

## 4. Anisotropic Gaussian spatial-coupling separator: independent confirmation

For `N≥2`, `L=2T`, a real field on `(Z/LZ)^3×Z/TZ` with action
\[
S_N(\phi)=\sum_t\Big[\frac{N^2}{2}\sum_x(\phi_{t+1,x}-\phi_{t,x})^2+\frac12\sum_x\Big(\phi_{t,x}^2+\sum_{i=1}^3(\phi_{t,x+e_i}-\phi_{t,x})^2\Big)\Big]
\]
has symmetric positive-definite nearest-neighbour transfer kernel, entrywise strictly positive, with simple Gaussian vacuum and reflection positivity. Fourier modes give
\[
\cosh\omega_k=1+\frac{q_k}{2N^2},\qquad q_k=1+4\sum_{i=1}^3\sin^2(k_i/2)\in[1,13],
\]
and Mehler's formula gives the exact normalized trace
\[
X_{N,T}=\sum_{k\in\Lambda_L^*}-\log\bigl(1-e^{-T\omega_k}\bigr).
\]
Exact rational cosh bounds verify `1/(2N)≤ω_0≤ω_k≤4/N` for all `N≥2`, so the physical edge gap `Nω_0` lies in `[1/2,1]` and tends to `1`. For every fixed `t_0>0` and every `3≤T≤Nt_0`, the two-case bound gives `X_{N,T}>c`:
- for `T≤N/8`, `Tω_k≤1/2` gives `X≥(2T)^3\log2≥216\log2>108>c`;
- for `N/8<T≤Nt_0`, `g(x)=-\log(1-e^{-x})` yields `X≥(2T)^3g(4t_0)>(N/4)^3g(4t_0)→∞`.
Hence `(B_tun)` fails for every `t_0>0`.

This family has genuine nearest-neighbour spatial coupling of order `1` in all three spatial directions inside the dynamical transfer operator; it is anisotropic between time (`N^2/2`) and space (`1/2`), hence not a PSTS. The not-PSTS claim is independently confirmed by exact modular determinants: for the integer matrix `M=2Q` (diagonal `4N^2+14`, time off-diagonal `-2N^2`, spatial off-diagonal `-2`),
\[
\det M(3,3,3,4)\equiv 404466317,\quad
\det M(4,3,3,3)\equiv\det M(3,4,3,3)\equiv 803832171\pmod{1000000007},
\]
so swapping time length `4` with a spatial length `3` changes the partition function, while a pure spatial swap preserves it. At `N=1` the time and space coefficients coincide and the determinants agree.

---

## 5. Scope and reproduction

The product-Markov, line-factor PSTS and Gaussian families are finite statistical-model transfer systems, not gauge theories and not actual 4D SU(2) Wilson. The first two are spatially ultralocal in their dynamical sector; the third is dynamically spatially coupled but anisotropic and not a PSTS. Whether a local isotropic PSTS with dynamically coupled spatial sector and uniform positive physical gap forces `(B_tun)` remains open, as do all actual Wilson targets.

Two deterministic pure-standard-library Python checkers using exact rational interval arithmetic reproduce all constants, identities, counterexample samples, modular determinants, and ten negative/corruption controls. No floating-point value enters any certified assertion.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
