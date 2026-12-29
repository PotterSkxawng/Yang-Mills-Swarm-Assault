# Frame-list Ward identity: exact divergence test-function form, literal-contact route and contact blindness of the scalar increment bound

**Scope.** Exact source-locked statement and test-function identity for the actual four-dimensional SU(2) Wilson frame-list Ward hypothesis; an alternative conditional proof route; exact finite representation and rational certificates. No actual-Wilson continuum theorem or counterexample is proved; all actual-Wilson leaves remain open.

## 1. Exact divergence identity with test functions

Let `S_n` be the continuum Schwinger distributions of the dictionary (scalar curvature density `S` and derivatives; the 21-component curvature frame `J_C`, `C in F = Sym^2 Lambda^2 R^4`; stress tensor `T` and derivatives). Let `E_n=(R^4)^n`, `Delta_n = union_{i<j}{x_i=x_j}`, `D_n=E_n minus Delta_n` (`D_1=R^4`). Let `K: so(4) -> End(F)` be the `B_4`-equivariant frame contact with `K(F_0)=0` and `K(V_19) subset V_19` (`F_0=span{s,omega}`, `dim F_0=2`, `dim V_19=19`), let `K^{(n)}(X)=sum_i K(X)_{[i]}`, and let `Q_i(chi,f)` be the allowed local higher-jet contacts.

The frame-list Ward identity `(W_{K,Q})` on lists of length `n` states that for every `chi in C_c^infty(R^4;R^4)` and every `f in C_c^infty(D_n; V^{tensor n} tensor C)`:
```
sum_{mu,nu} S_{1+n}( T_{mu nu} (d_mu chi_nu) tensor f )
  = - sum_i S_n( d_{x_i,nu}( chi_nu(x_i) f ) )
    + sum_i S_n( K(Skew grad chi(x_i))_{[i]} f )
    + sum_i S_n( Q_i(chi,f) ),
```
with `T_{mu nu} = x A_{mu nu} + y delta_{mu nu} A_{mu mu} + z delta_{mu nu} S` and `Skew grad chi = (grad chi - grad chi^T)/2`. Integrating the `x_0`-derivative by parts gives the exact distributional divergence identity on `E_{n+1}`:
```
d_{x_0,mu} S_{1+n}( T_{mu nu}(x_0) tensor Phi_1(x_1)...Phi_n(x_n) )
 + sum_i delta(x_0-x_i) d_{x_i,nu} S_n(Phi_1,...,Phi_n)
 + C^{K,Q}_nu(x_0;x_1,...,x_n) = 0,
```
where the contact distribution `C^{K,Q}_nu` is fixed by
`C^{K,Q}_nu(f)[chi_nu] = sum_i S_n(K(Skew grad chi(x_i))_{[i]} f) + sum_i S_n(Q_i(chi,f))`.
For a list with one frame insertion and copies of `S`, `K` acts nontrivially only on the frame slot; at `n=1` with a `V_19`-valued test and `Q=0`, one-point functions of `V_19` vanish by `B_4` covariance, so the identity is pure conservation of the `T`-`J_C` two-point distribution. At `n=2` the full contact on the `T`-frame diagonal remains.

## 2. Premise audit against the scalar increment-birth bound

The printed increment-birth input `(IB)` is
`|Cov_{mu_a}(F_pi,D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_infty`, `0<=j<N`,
and by the printed Scope restriction it is quantified only over probes whose list consists of scalar-sector fields; the stress-tensor Ward theorem is likewise stated only on scalar-sector probes.

Premise ledger for the frame-list identity: P0 exact finite-lattice Ward identity (unconditional for every polynomial probe, all finite lattices and couplings); P1 the scalar-sector `(IB)` above; P2 one-frame separated source bounds for frame/Ward/derivative words plus scalar spectators (unconditional); P3 two-frame source condition with scalar spectators (separate open leaf); P4 identification/extension of the `T`-slot two-frame distribution across the `T`-frame diagonal (open); P5 Ward-word local-limit identification on one-frame lists (open); P6 frame-probe increment-birth bound (not in printed `(IB)` scope); P7 two-frame square bound for a one-frame probe; P8 non-scalar marked-source birth extension; P9 scalar calibration and large-field bounds; P10 the frame contact `K` on `V_19` (10 free parameters); P11 annular condition on one-frame lists (separate open leaf). Only P1 is supplied by `(IB)`.

## 3. Alternative literal-contact / Taylor-Ward-word route

Let `pi=(nu,chi,f)` be a probe of a list with one frame insertion `J_C` and `n-1` copies of `S`, `f in C_c^infty(D_n)`. The exact lattice Ward identity `mu_a(R_chi F_pi)=mu_a(F_pi A_0^chi)` and the exact Taylor decomposition `R_chi Phi = chi R_{e_nu}Phi + sum_rho (d_rho chi) W_{rho nu}Phi + a sum_e r_e D_e Phi` yield, exactly at every cutoff,
`mu_a(R_chi F_pi) = b_a(pi) + a sum_i sum_e S_a[(D_e Phi_i)_{[i]}(r_e(x_i) f)]`,
where `b_a(pi)` is the lattice contact built from the Ward words `R_{e_nu}Phi_i` and `W_{rho nu}Phi_i`. For one-frame-plus-`S` probes, every pairing in `b_a` is a one-frame-type word paired with scalar spectators or a single frame component paired with scalar-sector derivative/Ward words, all at separation `d_0>0` (compact support in `D_n`). The first kind is covered unconditionally by the one-frame source bounds; assuming the one-frame extension `(SD-W)_1` for the scalar-slot Ward words (their uniform joint Schwartz bounds and convergence), the literal contact converges along the common extraction to a Ward-word limit functional `B^{lit}(pi)`, and the lattice contact error `W_a-b_a` tends to zero, without using `(IB)`, the normal-product decomposition, calibration or the high-pair bounds.

Then the frame-list identity follows from two independent analytic inputs: `(T-EXT)`, identifying the `T`-slot two-frame distribution with the limit of the lattice Ward source pairings across the `T`-frame diagonal; and `(WL)_1`, the Ward-word local-limit lemma `R_{e_nu}Phi -> -d_nu Phi` and `W_{rho nu}Phi -> K(e_rho tensor e_nu)Phi` (modulo symmetric-gradient local Q-terms) with a probe-independent admissible contact `K`. The analytic core of `(WL)_1` is a residual-frame operator-product/subtraction bound: after subtracting channels of dimension at most 5, bound the connected pairing of the residual (weighted order at least 7, with the lattice `a^4 sum_x chi(ax) a^{-7} R_nu(x)` insertion) against a one-frame-plus-`S` probe by `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2`. Call this `ROPE-SUB-FRAME`; it is open for actual Wilson and is the frame-probe analogue of the scalar-sector residual OPE/subtraction bound.

Independently, if the Ward identity and the annular condition hold on length-`n` lists, the annular theorem gives `S_n((L_X - K^{(n)}(X)) f)=0`; taking commutators of two generators yields `S_n((K([X,Y]) - [K(X),K(Y)])_{[1]} f)=0`. On a nondegenerate frame-slot pairing this forces the contact compatibility `K([X,Y])=[K(X),K(Y)]`: `K` must be a Lie algebra homomorphism on the quotient, matching the rigidity classification of frame representations.

## 4. Exact finite certificate: contact space and blindness of the scalar bound

Exact rational character averages over the 384 signed permutation matrices give: `dim F=21`; `dim F_0=2`; `dim V_19=19`; `dim F^{B_4}=1`; `dim V_19^{B_4}=0`; `dim End_{B_4}(F)=7`; `dim End_{B_4}(V_19)=5`; `dim Hom_{B_4}(Lambda^2, End V_19)=10`; `dim Hom_{B_4}(R^4,F)=0`; `dim Hom_{B_4}(Lambda^2,F)=0`; `dim Hom_{B_4}(Sym^2 R^4,F)=3`; `dim Hom_{B_4}(R^4 tensor Sym^2 R^4,F)=0`; `dim Sym^2(F)^{B_4}=7`. An explicit rational orthogonal basis of `V_19` and the canonical contact `K=dD_F|_{V_19}` are constructed; it annihilates `F_0`, is nonzero on `V_19`, is `B_4`-equivariant, and satisfies the nonlinear cocycle exactly on all 15 bracket pairs. The zero contact and `dD` are distinct admissible contacts satisfying the compatibility condition.

Because `(IB)` is scalar-sector-only, is an inequality with unspecified constants, and contains no occurrence of `K|_{V_19}`, adding any of the 10 contact parameters changes the frame residual `sum_i S_n(delta K(Skew grad chi(x_i))_{[i]} f)` while leaving every scalar-sector and `(IB)`-shaped datum unchanged. An exact finite rational witness with `K=0` versus `K=dD`, identical scalar-sector data and identically zero increment covariances, gives frame residuals `0` and a strictly positive rational pairing. Hence no function of the scalar-sector Schwinger family and `(IB)`-shaped covariances can decide the frame-list identity. Relatedly, a finite-dimensional model "satisfying `(IB)`" is vacuous unless the constants `C_{pi,eta}` are pinned uniformly across a family, since any finite covariance is absorbed by choosing the constants large.

## 5. Verification and scope

A pure-standard-library exact-arithmetic checker verifies pinned source hashes and line anchors, the `B_4` character dimensions, the explicit `V_19` basis, the `dD` invariance and nonlinear cocycle, an exact Taylor/Ward-word decomposition in a one-dimensional rational testbed (quadratic remainder scaling linearly in `a`, cubic remainder scaling quadratically), the finite contact-blindness witness, the 12-premise ledger, and corruption controls. All finite-algebra and toy checks are labelled finite-algebra/finite-rational only. The actual-Wilson frame-list Ward identity, the two-frame source condition, the `T`-slot extension, the Ward-word local-limit lemma, `ROPE-SUB-FRAME`, the annular condition and all continuum/gap/Clay targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
