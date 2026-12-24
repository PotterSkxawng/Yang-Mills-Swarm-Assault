# The blocked principal-box route is not a coarse spatial-link transfer problem: exact obstruction and partition-level repair

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | **Theorem 1 (`PROVED` in finite groups; `COUNTEREXAMPLE` to the general coarse spatial-link transfer-spectrum claim):** the naive blocked spectrum identity `spec_{!=0}(T_{B_L A}(S)) = spec_{!=0}(T_A(LS)^L)` on the coarse **spatial-link** Hilbert space is false in `d>=2`. For 4D `Z_2` Wilson with straight-path blocking `L=2,S=1`, the fine `2^3` spatial-link transfer operator is invertible on a `131072`-dimensional space while the coarse `1^3` spatial-link space has dimension `8`; independently, the exact `2+1D Z_2` `e^beta=4` blocked partition trace sequence has linear-recurrence order `11` (sector orders `(5,5,5,3)`) and nonzero Hankel determinants, whereas the naive coarse `1x1` spatial-link space has dimension `4` (sector dimension `1`). **Corollary/Erratum (`PROVED`):** the leading-route identity `||R_{K,e}||_p^p = delta_{e,0}+L_{e,N_K}(p/N_0)` and `(SCH_p)<=>(U)_ray` for `R_{K,e}=Pi_e T_{A_K}Pi_e/lambda_1` on the fixed coarse spatial-link torus is invalid in `d>=2`; **Theorem 2 (`PROVED` dichotomy):** the one-slice analytic kernel `K_K(U,U')=int dV exp(-A_K(U,V,U'))` on the spatial-link manifold is not the transfer kernel of the blocked coarse action, so the analytic-tube proof does not apply to either the spatial-link or the fibre/OS operator as written. **Theorem 3 (repaired route, `PROVED-CONDITIONAL` on open actual-Wilson inputs):** (a) `(ALIM-mod-C)` alone (uniform local action convergence mod constants, uniform range) implies convergence at every fixed integer time `M>=1` and every sector/twist of the blocked normalized partition ratios, hence of `L_{e,N_K}^{(s)}(M)` along every floor-compatible ray; (b) adding `(U)_ray` gives full all-`t>0` ray `(CTL)_s` by Muntz-Laplace integer-time propagation, with real-analytic finite limit; no Schatten bound, analytic tube, injectivity or coarse spatial-link transfer operator is needed for trace convergence. **Theorem 4 (`PROVED` conditional placement):** the correct Schatten statement is on the fibre/OS operator, `(SCH_p)_fib <=> (U)_ray`, and any analytic-tube hypothesis must be imposed on the fibre kernel on a fixed boundary-memory space. |
| **Scope** | Exact finite-group transfer matrices and recurrence certificates, abstract positive-spectrum/partition-function analysis, and a conditional repair of the principal-box reduction. **Not actual 4D SU(2) Wilson theory.** Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain **OPEN**. No finite-group/2D/toy result is promoted to a Wilson theorem. |
| **Constants** | `c=1/8192=2^{-13}`; `delta=e^c-1=1.220777633837710765...e-4`; `a*=log(1/delta)=9.010852311502157...`; 4D `Z_2` dims `131072=2^17`, `8=2^3`; 2+1D dim `32`, coarse dim `4`, blocked recurrence order `11`, sector orders `(5,5,5,3)`, exact `Z_{2x2x1}=288102715688449/262144`, 5x5 Hankel determinant `62542 mod 1000003`, sector 2x2 Hankel determinants `(851736,941573,941573,164135) mod 1000003`. |
| **Files** | `REPORT.md` (this note), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (`SUMMARY PASS=34 FAIL=0`, `ALL CHECKS PASSED`). |
| **One-line public summary** | The principal-box blocked route cannot be run on the coarse spatial-link transfer operator (exact dimension and recurrence obstruction); at the correct partition/fibre level uniform coarse-action convergence already gives all integer-time blocked traces, leaving uniform tightness as the exact tail input. |
| **Opening exploited** | The finite-group straight-path block-spin transfer-spectrum counterexample; the landed principal-box route's exact Schatten/analytic-kernel reduction; all-`L` partition-function/twisted-sector block equivariance; the Muntz-Laplace integer-time (`(U)+(I)`) propagation theorem; the floor-compatibility criterion for exact rays. |
| **Ledger item moved** | Principal-box leading route (fixed coarse torus Schatten/analytic bounds): refuted as formulated on the coarse spatial-link transfer operator and repaired at the partition/fibre level; supports `(RG-LIM)`/`(CTL)_s` ray analysis. Actual-Wilson items remain `OPEN`. |

---

## 0. Verdict at a glance

1. **The blocked route was written on the wrong operator (`PROVED` obstruction).** Exact straight-path blocking in spatial dimension `d>=2` does not produce a nearest-neighbour-in-time coarse action on the coarse torus. Consequently the blocked partition traces are not the power traces of any operator on the coarse spatial-link Hilbert space. In 4D `Z_2` Wilson at `L=2,S=1` the fine spatial `2^3` transfer operator is invertible on a `131072`-dimensional space, whereas the coarse spatial-link space on `1^3` has dimension `8`; in `2+1D Z_2` at `e^beta=4` the exact blocked trace sequence has minimal linear-recurrence order `11` while the naive coarse `1x1` spatial-link space has dimension `4` (and each flux sector has dimension `1`, versus sector recurrence orders `(5,5,5,3)`). Therefore the claimed identity `||R_{K,e}||_p^p=delta_{e,0}+L_{e,N_K}(p/N_0)` for `R_{K,e}=Pi_e T_{A_K}Pi_e/lambda_1` on the coarse spatial-link torus fails in the finite-group class covered by the general block-spin statement. The exact general theorem is false; for SU(2) the proof step is still invalid because the same non-Markov mechanism is present.
2. **The analytic-kernel proof cannot repair this on the spatial-link side (`PROVED` dichotomy).** The spatial-link kernel `K_K(U,U')=int dV exp(-A_K(U,V,U'))` is defined only when the action `A_K` is a two-slice (Markov order-one) interaction. The blocked action is a torus-level effective action with temporal range `>1`, so that kernel is not its transfer kernel. If one instead defines `T_{A_K}` abstractly by partition functions (the fibre/OS operator), its state space is an enlarged boundary-memory Hilbert space, not the spatial-link manifold `X_s`; the Taylor/finite-rank proof on `X_s` therefore bounds a different operator. Either reading leaves the landed corollary unproved.
3. **Repaired route, statement level (`PROVED-CONDITIONAL`).** At the correct level the reduction simplifies. On a floor-compatible ray `N_K=L^K N_0` (`N_0 s in Z`), `(ALIM-mod-C)` alone-uniform convergence of local coarse actions modulo constants with uniform range-implies convergence of the normalized twisted partition functions for every fixed integer time `M>=1` and every sector, because the additive constant cancels against the pressure `log lambda_1`. Hence all blocked integer-time traces `L_{e,N_K}^{(s)}(M)` converge to finite limits. Adding uniform exponential tightness `(U)_ray` at positive times lets Muntz-Laplace propagation (`(U)+(I) => (CTL)`, with `I` at integer times) upgrade this to all real `t>0`, with a finite real-analytic limit. Thus **`(ALIM-mod-C) + (U)_ray => ray (CTL)_s`**, with no `(SCH_p)`, `(ANL)`, injectivity, or spatial-link transfer operator.
4. **Correct placement of Schatten/analyticity.** The valid identity is `(SCH_p)_fib <=> (U)_ray` for the fibre/OS operator, and an analytic-tube hypothesis `(ANL)_fib` must be imposed on the blocked action/fibre kernel on a fixed boundary-memory configuration space. Under a `K`-uniform temporal range `r`, that boundary space is the fixed compact manifold of `r` spatial slices and the analytic-kernel lemma applies there. An analytic estimate for a one-slice spatial-link kernel is not the required hypothesis.
5. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** `(ALIM-mod-C)`, `(U)_ray`, fibre analyticity, injectivity of the limit, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap are all unproved for principal-tuned Wilson. The two missing inputs on the repaired ray route are exactly `(ALIM-mod-C)` and `(U)_ray` (or a sufficient fibre analyticity bound implying `(U)_ray`).

---

## 1. Setting: two inequivalent transfer objects

Fix `s>0`, `N_0>=1`, `L>=2`, `N_K=L^K N_0`, `T_N=floor(Ns)`, and the floor-compatible ray condition `N_0 s in Z` so `T_{N_K}=L^K T_{N_0}` (exact arithmetic; `s=p/q` in lowest terms allows `N_0` multiples of `q`; irrational `s` has no compatible positive `N_0`). Let `Q_b` be the straight-path block map
\[
(V_{y,\mu})=\prod_{j=0}^{L-1}U_{Ly+j e_\mu,\mu},\qquad \mu=0,1,2,3,
\]
and let the exact pushforward action on the coarse torus be defined by
\[
e^{-(\mathcal B_L A)(V)}=\int_{Q_b^{-1}(V)}e^{-A(U)}\,d\nu_V(U).
\]
The partition-function identity `Z_{\Lambda_{Lm}}(A)=Z_{\Lambda_m}(\mathcal B_L A)` and its twisted-sector version at aligned centre planes hold for every `L>=2`, every positive gauge-invariant action and the same twist label; these are `PROVED` and are the only blocked identities used in the repaired route.

There are two different objects that the phrase "transfer operator of the blocked action" can denote.

- **Spatial-link operator `T_A^{sl}`.** For a nearest-neighbour-in-time action on a slab, one defines an operator on functions of the spatial link configuration `U` on one time slice,
  \[
  (T_A^{sl} f)(U)=\int dU'\,K_A(U,U')f(U'),\qquad K_A(U,U')=\int dV\,e^{-A(U,V,U')}.
  \]
  Its Hilbert space is `L^2(X_s)` with `X_s=G^{m_s}`, `m_s=3(2T_0)^3` spatial links on the fixed coarse torus. This is the operator used by the landed analytic-kernel proof: `X=G^{m_s}` spatial links, complex tube around `X_s`, and Taylor finite-rank bounds on `K_A`.
- **Fibre/OS operator `T_A^{fib}`.** For a blocked action with temporal interaction range `r>=1`, one chooses a boundary-memory window of `r` consecutive spatial slices (equivalently the OS/fibre Hilbert space of the blocked Gibbs measure) and defines the positive transfer operator there. Its power traces equal the torus partition functions (and twisted versions) for all large `M`; by Fredholm determinant it has the same nonzero spectrum as `T_A^{L}` on the fine spatial-link space.

The blocked identity `spec_{!=0}(T_{\mathcal B_L A}) = spec_{!=0}(T_A^L)` is a statement about `T^{fib}`, not about `T^{sl}` in spatial dimension `d>=2`. The two coincide only when `B_L A` remains Markov of order one in coarse time, e.g. in `d=1` space (2D gauge) where the action factorizes over coarse plaquettes, or for a single-step unblocked nearest-neighbour action. Exact straight-path blocking in `d>=2` leaves transverse/interior fibre links unconstrained, and fine temporal plaquettes crossing a coarse time boundary couple interior fibre variables of adjacent coarse time slabs. Thus the blocked action has temporal memory `>1` (range `>1`) and no one-slice spatial-link transfer operator.

**Proposition 1.1 (partition/twist identities; `PROVED`).** For every compact gauge group, every positive gauge-invariant action `A`, every `L>=2` and every coarse torus,
\[
Z_{\Lambda_{Lm}}(A)=Z_{\Lambda_m}(\mathcal B_L A),\qquad
Z^{k}_{\Lambda_{Lm}}(A)=Z^{k}_{\Lambda_m}(\mathcal B_L A)
\]
with the same aligned centre-twist label `k`. Sector projections are obtained by Fourier transform over the twist group. Consequently, at the partition-function level, the blocked sector trace `L_{e,N_0}^{(s)}(t;A_K)` equals the fine `L_{e,N_K}^{(s)}(t)` for every `t>0` at which both are defined (in particular at every positive integer `t=M`), and the free-energy normalization shifts by the constant `c_K` times the number of sites per time slice.

---

## 2. Theorem 1: exact obstruction to the coarse spatial-link operator

### 2.1 4D `Z_2` Wilson dimension/rank obstruction (`PROVED`)

Consider 4D `Z_2` Wilson gauge theory on the periodic 4D torus with spatial side `S` and time extent `M`. In the electric-flux (Walsh) basis, the spatial Hilbert space consists of divergence-free `Z_2` electric fields on the spatial torus `S^3`: `E_s=3S^3` links, `V_s=S^3` vertices, and the Gauss-law incidence matrix has rank `V_s-1` (one global relation), so
\[
\dim\mathcal H^{sl}(S^3)=2^{E_s-(V_s-1)}=2^{2S^3+1}.
\]
For `S=1`: `dim=2^3=8`. For `S=2`: `dim=2^{17}=131072`. The standard transfer operator is `T=DWD`, with
`W` diagonal with entries `2cosh beta>0` or `2sinh beta>0` on every divergence-free electric configuration, and `D=prod_{spatial plaquettes p}(c I+s F_p)`, `c=cosh(beta/2)>s=sinh(beta/2)>0`, where `F_p` flips the four electric links on plaquette `p`. Each `F_p` is an involution preserving the divergence-free subspace (every vertex on a plaquette is incident to exactly two flipped links). Since `c I+s F_p` has eigenvalues `c+-s=e^{+-beta/2}>0`, `T=DWD` is invertible for every `beta>0` and has `131072` nonzero eigenvalues counted with algebraic multiplicity, as does `T^L` for any `L>=2`.

On the coarse spatial torus `S=1` (three spatial links, one vertex on which abelian conjugation acts trivially), the coarse spatial-link gauge-invariant space is all functions on `Z_2^3`, of dimension `8`. Any operator on that space has at most `8` nonzero eigenvalues counted with algebraic multiplicity. The partition-function identity gives
\[
2^{V_s L M}\operatorname{Tr} T_{\rm fine}^{LM}=Z_{\Lambda_{L S}\times LM}(A)=Z_{\Lambda_S\times M}(\mathcal B_L A)
\]
(the scalar temporal-link factor `2^{V_s LM}` does not change the eigenvalue count). If the right side were `Tr(T_{\rm coarse}^{sl})^M` for an `8 x 8` spatial-link operator `T_{\rm coarse}^{sl}`, equality for all `M>=1` (or the Fredholm determinant at `z`) would force `spec_{!=0}(T_{\rm coarse}^{sl})` to equal a scalar multiple of `spec_{!=0}(T_{\rm fine}^L)`, which has `131072` nonzero eigenvalues, contradicting `131072>8`. This is exact and independent of any numerical approximation. In particular, for `L=2,S=1` the blocked action cannot have an `8 x 8` spatial-link transfer operator satisfying the spectrum identity. The same dimension formula gives `2^{2S^3+1}` for every `S>=1`.

### 2.2 Independent exact `2+1D Z_2` recurrence/Hankel certificate (`PROVED` exact arithmetic)

To exhibit the non-Markov mechanism in a fully explicit rational example that does not rely on a dimension count alone, take `2+1D Z_2` Wilson gauge theory on spatial torus `2x2`, time extent `M`, at the rational point `e^beta=4` (`u=e^{beta/2}=2`, `cosh(beta/2)=5/4`, `sinh(beta/2)=3/4`, `2cosh beta=17/4`, `2sinh beta=15/4`), blocked by `L=2` to the coarse spatial torus `1x1`.

- Spatial `2x2` `Z_2` gauge-invariant Hilbert space: `E_s=8`, `V_s=4`, rank `3`, dimension `2^5=32`, split into four electric-flux sectors of dimension `8` each.
- The fine transfer matrix `T=DWD` at `e^beta=4` has exact rational entries with denominator powers of `2`; its rank over `F_1000003` is `32`, so `det T != 0` over `Q` and `T` is invertible. Direct enumeration of all `2^{12}` link configurations on the `2x2x1` torus gives
  \[
  Z_{2x2x1}=2^4\operatorname{Tr}T=\frac{288102715688449}{262144}
  \]
  exactly (independent normalization check).
- The blocked coarse partition trace sequence is `Z_{\rm coarse}(M)=2^{8M}\operatorname{Tr} T^{2M}`. Modulo `p=1000003` its Berlekamp-Massey minimal recurrence order is `11` (stable using `46` and `35` terms), and its `5x5` Hankel determinant is `62542 mod 1000003 != 0`. Any sequence `Tr((T_0)^M)` of a `4x4` matrix (the naive coarse spatial `1x1` space has two `Z_2` links, dimension `4`) has recurrence order `<=4`; impossible.
- Sectorwise, the four coarse flux sequences have minimal orders `(5,5,5,3)` and nonzero `2x2` Hankel determinants `(851736, 941573, 941573, 164135) mod 1000003`; a scalar (`1x1`) operator on each one-dimensional coarse flux sector would give a geometric sequence with vanishing `2x2` Hankel determinant.

Since all rational denominators are powers of `2` (invertible modulo `p`), nonvanishing of a determinant modulo `p` proves nonvanishing over `Q`. Thus the blocked `2+1D` trace sequence is not the power-trace sequence of any operator on the naive coarse spatial-link space, even sectorwise. The honest coarse object has effective dimension at least `11` (at least `5` in each flux sector), namely the fibre/OS operator.

### 2.3 Corollary: the landed spatial-link identities are false as stated

In the landed leading-route report, `A_K=B_L^K A_{W,\beta_{N_K}}` is treated as an action on the fixed coarse torus with `R_{K,e}=Pi_e T_{A_K}Pi_e/lambda_1(A_K)` on the coarse spatial-link Hilbert space, and it is claimed that
\[
r^{\rm coarse}_{K,e,j}=(r^{\rm fine}_{N_K,e,j})^{L^K},\qquad
\|R_{K,e}\|_p^p=\delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0),\qquad
(SCH_p)\iff(U)_{\rm ray}.
\]
The right-hand sides are fine blocked data, while the left-hand sides are spectral quantities of the coarse **spatial-link** operator. The finite-group counterexamples of §2.1-2.2 show that no such operator satisfies the first equality in spatial dimension `d>=2`; the general identity (stated for "any positive gauge-invariant action with trace-class transfer operators") is false. The later line-by-line audit approved this identity as "exact"; that approval must be corrected. For actual `SU(2)` Wilson the rank dimension argument is infinite-dimensional on both sides and does not by itself produce a counterexample, but the proof step is still invalid: the blocked weight is non-Markov of order one in coarse time, so its power traces are not traces of powers of a single-slice spatial-link operator. The exact identity holds only with `T^{fib}` (equivalently, directly at partition-function level).

---

## 3. Theorem 2: the analytic-kernel proof is on the wrong space

The landed analytic-kernel theorem asserts that on `X=G^{m_s}` (spatial link variables on the fixed coarse torus, `m_s=3(2T_0)^3`), if `A_K-c_K` and `A_infty` extend holomorphically to a fixed complex tube with uniform bound, then the temporal transfer kernels
\[
K_K(U,U')=\int_{G^{m_t}}dV\,\exp(-A_K(U,V,U'))
\]
are uniformly holomorphic on a fixed tube, hence their singular values satisfy a stretched-exponential bound and `sup_K ||T_{A_K}||_p^p <= C_p` for all `p>0`; combined with uniform kernel convergence and Lemma S this is claimed to prove ray `(CTL)_s`.

There are two exhaustive readings, and both fail to give the claimed blocked conclusion.

1. **`T_{A_K}` is the spatial-link operator on `X_s`.** Then the kernel `K_K(U,U')` requires `A_K` to be a function of one time step `(U,V,U')`, and the proven trace limit is for `Tr(T_{A_K}^{tN_0})`. By §2, this operator's traces are not the blocked traces `L_{e,N_K}^{(s)}(t)` in `d>=2`; the identity in the route's first theorem fails. A beautiful Schatten bound for the wrong operator proves nothing about `(CTL)_s`.
2. **`T_{A_K}` is the fibre/OS operator whose traces are the blocked partition functions.** Then its state space is not `X_s` but the boundary-memory space of `r` consecutive spatial slices (or a larger OS space); its kernel is not the one-slice kernel `K_K(U,U')` written above, because the blocked action couples more than two coarse time slices. The Taylor finite-rank estimate on `X_s` therefore does not bound its singular values. To prove the desired Schatten bound one must formulate uniform holomorphy on the correct boundary space and redo the analytic-kernel lemma there.

Hence the corollary `(ALIM-mod-C)+(ANL) => ray (CTL)_s` is not established by the landed proof: its operator is either the wrong one (reading 1) or its analytic hypothesis is asserted on the wrong manifold/kernel (reading 2). This is a foundational formalization error, not merely a missing Wilson estimate.

**Where the analytic hypothesis belongs.** Suppose the blocked actions `A_K` have temporal range `r` uniformly bounded in `K` (as is included in the landed `(ALIM-mod-C)` formulation) and on the fixed coarse torus let `X_s^{(r)}` be the compact manifold of `r` consecutive spatial-link slices (boundary configurations of the memory-`r` transfer operator). If `A_K-c_K` extends holomorphically to a fixed complex tube around the corresponding `r`-slice configuration space with a uniform real-part bound, then the same Taylor finite-rank argument (dimension `D_r = r D_s` instead of `D_s`) gives a uniform stretched-exponential singular-value tail and `sup_K ||T_K^{fib}||_p^p <= C_{p,r} < infty` for every `p>0`. This is the correct hypothesis `(ANL)_fib`. It is stronger than `(U)_ray`, and it is not known (and not proved here) for actual Wilson.

---

## 4. Theorem 3: repaired partition-level route

We now work only at the level that is exact for blocked actions: coarse actions on a fixed coarse spatial torus, twisted partition functions on tori of time extent `M`, and normalized partition ratios. No spatial-link transfer operator is used.

**Hypotheses (as in the landed route, made explicit over time extents).** For a fixed floor-compatible ray `N_K=L^K N_0` (`N_0 s in Z`) and a fixed coarse spatial torus:

- `(ALIM-mod-C)` means there exist a continuous finite-range gauge-invariant positive action `A_infty` on the coarse lattice, constants `c_K in R`, and `epsilon_K -> 0`, such that `A_K - A_infty - c_K -> 0` uniformly on every compact local link cylinder (including twisted spatial boundary conditions), with a range `r` uniformly bounded in `K`.
- `(U)_ray` means `sup_K L_{e,N_K}^{(s)}(t) < infty` for every sector `e` and every `t>0`.
- `(SCH_p)_fib` means `sup_K ||T_K^{fib}||_p < infty` for every `p>0` for the fibre/OS operator `T_K^{fib}`.

### Lemma 4.1 (pressure and normalized partition convergence; `PROVED`)

Let a coarse spatial torus have `n_s` lattice sites per time slice (equivalently the constant shift acts on `n_s` sites; for links use the corresponding fixed number per slice). For a finite-range positive action `A` on tori of time extent `T`, the pressure (free energy per time slice)
\[
p(A):=\lim_{T\to\infty}\frac1T\log Z_T(A)
\]
exists (standard finite-range positive-interaction pressure; equivalently `p(A)=log lambda_1(T_A^{fib})` for the positive compact fibre transfer operator). If `|A_K - A_infty - c_K| <= epsilon_K` on all torus time extents, then
\[
\bigl|p(A_K)-p(A_infty)-c_K n_s\bigr|\le n_s\,\epsilon_K,
\]
and for every fixed integer `M>=1`,
\[
\Bigl|\bigl(\log Z_M^e(A_K)-M p(A_K)\bigr)-\bigl(\log Z_M^e(A_infty)-M p(A_infty)\bigr)\Bigr|\le 2 M n_s\,\epsilon_K\ \longrightarrow\ 0,
\]
simultaneously for every centre-twist sector `e` (twisted partition functions differ by phases of modulus one, so the same bound holds).

*Proof.* On a torus of time extent `T`, the total action difference satisfies `|A_K-A_infty-c_K|\le n_s T epsilon_K` (uniform range and number of sites proportional to `T`). Therefore
\[
e^{-n_s T(c_K+\epsilon_K)} \le \frac{Z_T(A_K)}{Z_T(A_infty)} \le e^{-n_s T(c_K-\epsilon_K)}.
\]
Taking `(1/T)\log` and `T\to\infty` gives the pressure bound. For fixed `M`, apply the same inequality at `T=M`, subtract `M` times the pressure bound, and use the triangle inequality. Twisted partition functions are finite linear combinations of untwisted torus partition functions with `+-1` twist phases, so the same estimate holds. `square`

### Lemma 4.2 (integer-time blocked trace convergence; `PROVED-CONDITIONAL` on `(ALIM-mod-C)`)

Under `(ALIM-mod-C)` on a floor-compatible ray, for every fixed integer `M>=1` and every sector `e`,
\[
L_{e,N_K}^{(s)}(M)\ \longrightarrow\ L_{e,\infty}^{(s)}(M):= \operatorname{Tr}_{e,\rm exc}(T_\infty^{fib})^M\in[0,\infty).
\]
No `(SCH_p)`, `(ANL)`, injectivity, or spatial-link transfer operator is required.

*Proof.* By the exact partition/twist identity (Proposition 1.1), `L_{e,N_K}^{(s)}(M)=L_{e,N_0}^{(s)}(M;A_K)=Z_M^e(A_K)e^{-M p(A_K)}-\delta_{e,0}`, where `Z_M^e(A_K)` is the centre-projected (twisted) partition function on the coarse torus with `M` time slices and `p(A_K)=log lambda_1(A_K)`. Lemma 4.1 says the right side converges to the same expression at `A_infty`, which is finite because `A_infty` is a bounded positive finite-range action on a finite torus. `square`

### Lemma 4.3 (all-time upgrade; `PROVED` conditional on integer convergence plus `(U)_ray`)

Assume `L_K(M):=L_{e,N_K}^{(s)}(M)` converges in `R` for every integer `M>=1`, and `sup_K L_K(t_0)<infty` for every `t_0>0` (or at least for `t_0=t/2` at the target `t`). Then for every `t>0`, `L_K(t)` converges in `[0,infty)`, the limit is real-analytic in `t>0`, and is given by the unique bounded holomorphic Laplace transform matching the integer moments.

*Proof (Muntz-Laplace; quoted with proof).* Fix `t_0>0`. Put `y=e^{-E} in (0,1]` and let `rho_K` be the pushforward of the spectral measure `sum_j delta_{E_{K,j}}` on `(0,1]`. Let `d nu_K(y)=y^{t_0}d rho_K(y)`. Then `nu_K` is a finite measure of mass `L_K(t_0)<=C`, and for every integer `m>t_0`,
\[
\int_0^1 y^{m-t_0}\,d\nu_K(y)=L_K(m)
\]
converges. The exponents `{m-t_0: m in Z, m>t_0}` satisfy `sum_m 1/(m-t_0)=infty`; by the Muntz-Szasz theorem the linear span of `{y^{m-t_0}}` is dense in `C_0([0,1])={f in C[0,1]: f(0)=0}`. Every `y^s` (`s>0`) lies in `C_0([0,1])`, so for any weak subsequential limit `nu` of `(nu_K)`, the integrals `int y^s d nu` are determined by the convergent integer moments via approximation; hence they are the same for every subsequential limit. A bounded real sequence all of whose subsequential limits coincide converges; so `int y^s d nu_K` converges for every `s>0`. Taking `s=t-t_0>0` gives `L_K(t) -> int y^{t-t_0}d nu(y)` finite. Since `|y^z|<=1` on `Re z>=0`, `z -> int y^z d nu(y)` is bounded holomorphic on `Re z>0`, so the limit is real-analytic in `t`. `square`

### Theorem 3 (repaired ray route; `PROVED-CONDITIONAL`)

On every floor-compatible ray `N_K=L^K N_0` (`L>=2`, `N_0 s in Z`),
\[
\boxed{\ (ALIM\text{-}mod\text{-}C)\ +\ (U)_{\rm ray}\ \Longrightarrow\ \text{ray }(CTL)_s\ }
\]
for every sector `e` and every real `t>0`, with a finite real-analytic limit. If in addition the limiting fibre operator has infinitely many positive eigenvalues in every sector (e.g. is injective), then ray `(P)` also holds; injectivity is not needed for ray `(CTL)_s`.

*Proof.* Lemma 4.2 gives integer-time convergence at all `M>=1`; `(U)_ray` supplies the uniform bound at every `t_0>0`; Lemma 4.3 gives convergence at every real `t>0` and analyticity. The `(P)` addendum is the standard atom-dichotomy/Laplace reconstruction under `(CTL)_s` (quoted). `square`

**Remark 4.4 (comparison with the landed route).** The landed corollary assumed `(ALIM-mod-C)+(ANL)` and obtained `(SCH_p)` (purportedly equivalent to `(U)_ray`) plus a Schatten tail lemma. The repaired theorem shows that for trace convergence the Schatten/analytic-tube machinery was unnecessary: `(ALIM-mod-C)` already gives all integer-time trace convergence, and the exact minimal tail-side input is `(U)_ray`. This also removes the invalid spatial-link transfer operator from the proof. The remaining actual-Wilson inputs are `(ALIM-mod-C)` and `(U)_ray`; both remain `OPEN`. For `(P)` one still needs injectivity/infinite atoms of the limiting fibre operator, also `OPEN`.

### Theorem 4 (correct Schatten/analytic placement; `PROVED` conditional)

For the true fibre/OS operator `T_K^{fib}` along a floor-compatible ray,
\[
(SCH_p)_{\rm fib}\ \Longleftrightarrow\ (U)_{\rm ray},\qquad
\|T_K^{fib}\|_p^p = \delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0),
\]
because `r_{K,e,j}^{fib}=(r_{N_K,e,j}^{fine})^{L^K}` (Fredholm determinant / fibre spectrum identity). Consequently:
1. Any claimed equality `(SCH_p)<=>(U)_ray` must be stated for `T_K^{fib}` (or directly for blocked partition traces), not for a coarse spatial-link operator.
2. If the blocked actions have `K`-uniform temporal range `r` and extend uniformly holomorphically to a fixed tube around the fixed boundary-memory space of `r` slices, the Taylor finite-rank lemma yields `(SCH_p)_fib` and hence `(U)_ray`; by Theorem 3 this gives ray `(CTL)_s` (with `(P)` under injectivity).
3. The spatial-link analytic-kernel hypothesis `(ANL)` on `X_s` is neither necessary nor the right condition for blocked Wilson actions; it bounds a different operator.

---

## 5. Relation to the campaign ledger and scope

| Item | Status after this note | Evidence |
|---|---|---|
| Leading route `(ALIM-mod-C)+(SCH_p)` on the fixed coarse spatial-link torus | **Refuted as formulated (`COUNTEREXAMPLE` in finite-group `d>=2`; proof invalid for `SU(2)`)** | §2; 4D dims `131072>8`; exact 2+1D order `11>4`, sectors `(5,5,5,3)` |
| Analytic-kernel bound on spatial-link manifold `X_s` | **Not applicable to blocked actions (`PROVED` dichotomy)** | §3; blocked action is non-Markov order one in coarse time |
| Repaired ray route `(ALIM-mod-C)+(U)_ray => ray (CTL)_s` | **PROVED-CONDITIONAL** on open actual-Wilson inputs | §4, Lemmas 4.1-4.3, Theorem 3 |
| Correct Schatten/analytic statement `(SCH_p)_fib <=> (U)_ray`; `(ANL)_fib` sufficiency | **PROVED** (conditional/definitional); actual-Wilson `(ANL)_fib` OPEN | §4, Theorem 4 |
| All-`L` partition-function/twisted-sector equivariance | **PROVED** (quoted and used) | Proposition 1.1 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap | **OPEN** | unchanged |

**Credits (internal lineage, no external material used).** The straight-path block map and partition-function/twisted equivariance are inherited from the earlier block-spin/RG reports; the finite-group coarse spatial-link transfer-spectrum counterexample and its `2+1D Z_2` recurrence certificate are inherited and independently reproduced here; the analytic-kernel Taylor rank argument is inherited from the landed route report and re-evaluated on the correct space; the Muntz-Laplace integer-time propagation and atom dichotomy are inherited from the earlier principal-box tightness reports; floor compatibility (`T_{LN}=L T_N iff {Ns}<1/L`, all-`K` ray iff `N_0s in Z`) is inherited from the floor reports. No external data, code, or unlicensed material was copied.

---

## 6. Certified computation

From this directory:
```sh
python3 checks.py > checks.log
```
`checks.py` is pure Python 3 standard library, deterministic, reads no files, and writes `checks.log`. Output: **`SUMMARY PASS=34 FAIL=0`**, `ALL CHECKS PASSED`.

Coverage of `checks.log`:
- **S0 constants/floor:** exact `c=1/8192`, `delta` decimal, `a*` decimal, `c<2/137`; exact floor witness `s=7/10,L=3,N_0=2` (`T_6=4 != 3T_2=3`); single-step criterion `{Ns}<1/L` over `9840` rational cases; all-`K` ray criterion `N_0s in Z` over `2079` cases; rational `s=1/q` criterion `q|N_0`.
- **S1 4D `Z_2` obstruction:** exact GF(2) Gauss-law rank and dimension on spatial `1^3` and `2^3` (`dim 8` vs `dim 131072`), plaquette counts `3L^3` and plaquette-flip preservation of divergence-free subspace, symbolic invertibility/positivity of `T=DWD` for every `beta>0`.
- **S2 exact `2+1D Z_2` certificate:** divergence-free basis dimension `32`; rational `e^beta=4` point `(5/4,3/4,17/4,15/4)`; `rank_mod_p(T)=32` (`p=1000003`); direct enumeration of all `2^{12}` link configurations equals `2^4 Tr T = 288102715688449/262144`; blocked sequence BM order `11` (both 46 and 35 terms), `5x5` Hankel determinant `62542 mod p != 0`; four flux sectors dim `8`, BM orders `(5,5,5,3)`, sector `2x2` Hankel determinants `(851736,941573,941573,164135) mod p != 0`.
- **S3 repaired-route arithmetic:** Muntz harmonic block lower bound `sum_{k=K}^{2K}1/(k-t_0) >= K/(2K-t_0) > 1/2` for test `t_0=1/2,1,3/2,7/4`; exact constant-shift cancellation in normalized partition ratios and in `log Z_M - M log lambda_1` for spatial-site counts `{1,8,27}`, `M<=12`, integer shifts; integer-time moment positivity toy.

All theorem statements above are exact finite/analytic statements; no floating-point approximation is used in any proof step. The only numerical decimal values (`delta`, `a*`) are recorded for consistency with inherited constants and bracketed to many digits.

---

## 7. Final status

- **What changes.** The leading principal-box route's coarse spatial-link transfer operator formulation is refuted in spatial dimension `d>=2` by exact finite-group dimension/recurrence certificates, and its analytic-kernel proof is shown to address the wrong operator for blocked actions. The route is repaired at the partition/fibre level: `(ALIM-mod-C)` alone yields all integer-time blocked traces, and `(ALIM-mod-C)+(U)_ray` yields full ray `(CTL)_s` by Muntz-Laplace propagation. The correct Schatten equivalence lives on the fibre/OS operator, and `(ANL)` must be stated on its boundary-memory kernel.
- **What does not change.** Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`; no actual-Wilson theorem or obstruction is claimed. The repaired route still requires the two open actual-Wilson inputs `(ALIM-mod-C)` and `(U)_ray` (or a sufficient fibre analyticity bound).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
