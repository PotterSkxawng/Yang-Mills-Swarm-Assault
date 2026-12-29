# The frame-list Ward identity hypothesis: exact statement, premise separation, finite witnesses, and consumer bridge

## Summary

This report consolidates a hostile, multi-lane attack on the frame-list Ward identity hypothesis `(W_{K,Q})` assumed in Smith's Euclidean covariance theorem `thm:euclidean(iii)`. It records:

1. the exact source-locked statement and test-function divergence identity;
2. an eight-row/expanded premise audit showing that scalar-sector `I2_STRESS=(IB)` alone does not derive the frame-list identity and does not even define its frame-probe analogue;
3. the shortest conditional proof chain and exact minimal missing analytic lemma `(FT1)_1` (frame-probe transport, implied by `(IB)_1+(HP)_1+(BIRTH)_1`), plus frame-slot contact limits `(FT2)_1`, coincident stress/frame pairing, and the separate leaves `SD_FRAME`, `AN_FRAME`;
4. the outcome of the falsifiable kill test: no derivation from `I2_STRESS` alone, and no model satisfying the literal actual-Wilson `I2_STRESS` marked-law bound together with the full printed structural hypotheses while violating frame-list Ward. Finite-dimensional and Gaussian model-scope witnesses are recorded strictly at model scope, with corrected scope after hostile cross-audit;
5. exact finite-lattice Ward/IBP testbeds, finite `B_4` contact algebra, a kernel-checked Lean 4 combinatorial core, clean-room reproducibility pins, and the consumer bridge from the hypothesis to Smith's existence/mass-gap target and Wightman/Clay consumers.

The actual four-dimensional `SU(2)` Wilson continuum frame-list Ward identity remains **open**. No actual-Wilson row is promoted, and no Clay-level breakthrough is claimed.

## 1. Exact statement and divergence identity

Let `S_n` be the Schwinger distributions of the curvature frame of Smith's `thm:local-fields`, the stress tensor `T` of `thm:ward`, and their derivatives, with tensor laws. Fix `n >= 1`, `E_n = (R^4)^n`, `D_n = E_n \ Delta_n` with `Delta_n = {(x_1,...,x_n): x_i = x_j for some i != j}` (so `D_1 = R^4`). The frame-list Ward identity `(W_{K,Q})` of Definition `s08:def-ward` is: for every `chi in C_c^infty(R^4; R^4)` and every `f in C_c^infty(D_n; V^{tensor n} tensor C)`,

```
sum_{mu,nu} S_{1+n}( T_{mu nu} (d_mu chi_nu) tensor f )
  = - sum_{i=1}^n S_n( div_{x_i}[ chi(x_i) f ] )
    + sum_{i=1}^n S_n( K( Skew grad chi(x_i) )_{[i]} f )
    + sum_{i=1}^n S_n( Q_i(chi, f) ),
```

where `K : so(4) -> End(V)` is a linear contact (`K^{(n)}(X) = sum_i K(X)_{[i]}`), evaluated on the transpose `(grad chi)^T = Sym grad chi - Skew grad chi` with `K = -K_cal|_{so(4)}`, and `Q_i` is a finite sum of local contact terms `N(Sym grad chi(x_i))_{[i]}(d^gamma f)` and `(d^beta chi_nu)(x_i) M_{[i]}(d^gamma f)` with `|beta| >= 2`. With `chi(x) = h(x) e_nu`, the identity becomes the exact divergence identity for the `nu`-component of `div T` tested against `h`:

```
sum_mu S_{1+n}( T_{mu nu} (d_mu h) tensor f )
  = - sum_i S_n( d_{x_i,nu}[ h(x_i) f ] )
    + sum_i S_n( K( skew(e_nu tensor grad h(x_i)) )_{[i]} f )
    + sum_i S_n( Q_i(h e_nu, f) ).
```

In `thm:euclidean(iii)`, the list consists of one curvature-frame insertion in `F = Sym^2(Lambda^2 R^4)` (`dim F = 21 = 2 + 9 + 10`) plus copies of the scalar curvature density `S`; `T = x A + y delta D + z delta S` lies in the span of the frame; `K` is the `B_4`-equivariant contact of item `(F3)`, vanishing on `F_0` and preserving `V_19 = F_0^perp`; and `Q=0` is the `thm:ward`-derived strengthening, whereas the printed hypothesis allows admissible local `Q`. The annular condition `(AN)` is a separate leaf. Scalar `thm:ward` covers scalar-sector probes only; `s08:rem:singleT` states explicitly that on one-frame lists both frame-list Ward and `(AN)` are assumptions.

## 2. What is not supplied by `I2_STRESS` alone

`I2_STRESS` is the scalar-sector marked-law increment-birth inequality `(IB)` of Proposition `s07:prop:FT`, quantified only over scalar-sector probes (`s07` Scope). It supplies none of the following prerequisites for `(W_{K,Q})` on frame lists:

- frame-probe increment-birth bound `(IB)_1` for a probe containing a `V_19` frame insertion (non-scalar under `B_4`, outside the scalar marked-source representation);
- two-frame square/high-pair bound `(HP)_1`: `E|F_pi|^2` is a two-frame moment on the test `f tensor f` at arbitrary/coincident cross-slot supports, outside the separated/reflected class of `Prop s07:prop:SD`; under the full `s07:def:SD` reading (no support restriction) `(HP)_1` follows from `SD_FRAME` and the triple reduces to `(IB)_1+(BIRTH)_1`; under the admissible-test reading the minimal sufficient condition is the uniform coincident cross-slot Schwartz bound `(SD)_2^{sq}`;
- birth extension `(BIRTH)_1` of `s06:lem:births-all` to non-scalar `V_19` frame marks;
- frame-contact limits `(FT2)_1` identifying `K|_{V_19}`: `dim Hom_{B4}(Lambda^2, End V_19) = 10 = 3+5+1+1`, branch dims `(3,6,7,10)` / codims `(7,4,3,0)`, normalized `N=W` codim 3, unnormalized `N=0` codim 7; scalar F3 sees none of these coordinates;
- coincident stress/frame pairing across the `T`-frame diagonal;
- stress calibration/large-field inputs and the separate frame annular condition `(AN)`.

An explicit finite-rational K-blindness witness confirms that identical scalar-sector/(IB)-shape data admit `K=0` versus `K=dD` with different frame residuals. The shortest conditional chain is

```
(SD)_1 + (FT2)_1 + (CAL) + (LF) + (FT1)_1 + (AN)  =>  WARD_FRAME,
(FT1)_1  <=  (IB)_1 + (HP)_1 + (BIRTH)_1,
```

with an alternative literal-contact/Taylor-Ward-word route `(SD-W)_1 + (T-EXT) + (WL)_1` reducing the residual to a frame-probe `ROPE-SUB-FRAME` OPE/subtraction lemma.

## 3. Kill-test verdict

Kill condition: a gauge-invariant model satisfying `I2_STRESS` but violating frame-list Ward, or a derivation from `I2_STRESS` alone.

- **Derivation from `I2_STRESS` alone:** ruled out. The source quantifier scope is scalar-sector only and the contact algebra is scalar-blind.
- **Model-scope witnesses:** several finite-dimensional and Gaussian model-scope counterexamples were constructed and mutually cross-audited:
  - a finite-dimensional gauge-invariant 28-bit Rademacher model satisfies an exact finite-dimensional `(IB)`-shape inequality at `N=1, L=2, a=1/2, eta=1/2` with explicit `C_{pi,1/2}=64 B^{n+1}||f||_infty`, nonzero `Cov=4161/32`, and violates `(W_{K,Q})` for every linear `K` and allowed `Q` via an `8 y_0 y_1` defect; a strengthened 412-bit model with a nondegenerate 21-component `B_4`-covariant frame and explicit `T in span(frame)` also satisfies this finite-dimensional `(IB)`-shape and all-`K,Q` defect; `T in span(frame)` holds by an explicit `B_4`-equivariant map `M: F -> Sym^2(R^4)`. These are single-cutoff finite probability models; they do not realize translation invariance, reflection positivity, `(AN)`, `(SD)`, scalar-sector Ward/`thm:ward`, or the literal Wilson marked-law RG trajectory; they are **model-scope only** and do not promote the actual-Wilson row;
  - a finite-dimensional rational model `M = M_Q8 x M_IB x M_Gauss` has an exact `M_IB` block (`L=4, N=1, eta=1/2, C=8|b|` sharp for all scalar probes `F=a+bH`), a nontrivial `Q_8` gauge sector, and a `Z_5^4` Gaussian block with exact Ward variation `1/32` for every linear `K` and allowed `Q`; `T not in span(frame)` is disclosed;
  - a 21-component massive Gaussian free-scalar model has `T in span(frame)` at model scope and a model-scope covariance-decay `(IB)` surrogate, with an exact orbital-leakage obstruction of rank `2 -> 3`; it is continuum, not literal Wilson marked-law `(IB)`;
  - a quartic-kernel exact obstruction for the earlier free-scalar Gaussian model is confirmed (`158` equations, `rank A=3 < rank[A|b]=4`, `60` inconsistent rows, radial-quartic control consistent), but hostile cross-audit showed that model has `T in span{Q_i}` only and `T not in span{J_C}`: its realized frame `J_C=Q_C+R_C` has rank `10/21` (`R_0..R_5` independent nonzero lock `Q_0..Q_5`; `J_9..J_18=0`; `J_omega=0`), six off-diagonal stress components lie outside `span{J_C}`, and its traceless stress `T_0` is not conserved (`d_mu T_0^{mu nu} = (1/4) d_nu(: (d phi)^2 :) != 0`). The earlier "repairs the `T in span(frame)` gap" claim is retracted; this model is a model-class toy only and does not satisfy the full printed hypotheses. Its candidate scaled `(IB)` inequality also fails for every `eta in (0,1)` and every constant (`C_{pi,eta} >= s^{-3-eta}` diverges), while literal `I2_STRESS` is undefined for a continuum Gaussian toy.
- **Actual-Wilson kill:** not met. No model satisfies all printed hypotheses including `T in span(frame)` plus the literal actual-Wilson `I2_STRESS=(IB)` and violates frame-list Ward; the finite-lattice Ward identity is unconditional for every finite periodic lattice and coupling and cannot be violated. The actual-Wilson continuum frame-list Ward identity remains OPEN, with minimal missing analytic lemma `(FT1)_1` plus `(FT2)_1` and the separate `AN_FRAME`/`SD_FRAME` leaves.

## 4. Consumer bridge

Independent consumer-graph enumeration and theorem cards show:

- `WARD_FRAME` is the one-frame-plus-scalars hypothesis `(W_{K,Q})` of Smith's ancillary `thm:euclidean(iii)`, not a theorem and not implied by scalar `thm:ward`;
- printed Smith `thm:main` and `thm:main-gap` use only the four-leaf bundle `{BALABAN_B1_B3, R47, E_WILSON, I2_STRESS}` (existence alone `{BALABAN_B1_B3, R47}`) and do not use the frame covariance machinery; the eight-leaf bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` is the unique minimal bundle for the stronger all-field Wightman/Clay target `WIGHTMAN_ALL -> EXIST_AXIOMATIC_SU2 -> CLAY_SU2`;
- `WARD_FRAME` is forward-reachable only to `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`, and `CLAY_ALL_G`; it has zero forward edges to `E_WILSON`, `GAP_TARGET`, `WALL_II_GAP`, `H2_DIAG`, `H1`, or `BP_LOC`;
- the all-list extension additionally requires `N=0`, all-list `(W_{K,Q})` and `(AN)`, and `E1_ALL = E1_DER and E1_CONT`; `(AN)` is a one-frame-plus-scalars condition (the two-frame condition is `(SD)`);
- codimension-3 contact normalization is a consequence of the normalized `N=W` branch with `(AN)` and nonzero stress, not an independent substitute hypothesis.

## 5. Exact finite computations, formal core, and reproducibility

- **Finite-lattice Ward/IBP:** exact identities `mu_a(R_chi F) = mu_a(F R_chi S_a)` and `mu_a(R_chi S_a) = 0` for every polynomial `F` in link entries/inverses, every finite periodic lattice and coupling, with Ward-source constants `|S_x| <= 18`, loop lengths `6` and `4`, `l_infty` radius `2` (in fact sharp radius `1`), prefactor `beta_N/(2aD)`. Independent exact testbeds: `Z_2` grids and strips (including a 4096-configuration 3x2 torus), `Q_8` single-plaquette and 2-plaquette strips (`8^7` gauge-slice configurations), a nonabelian `S_3` 2x1 (1,296 configurations) and 2x2 (1,679,616 configurations) exact enumeration, and `U(1)` Laurent-polynomial IBP certificates.
- **Exact `B_4` representation algebra:** independent 384-element character averages give `dim F = 21 = 2+9+10`, `dim V_19 = 19`, `End_{B4}(V_19) = 5`, `Hom_{B4}(Lambda^2, End V_19) = 10 = 3+5+1+1`, `Hom_{B4}(Lambda^2, F) = 0`, and the contact block structure.
- **Lean 4 kernel core:** a pure-`Init` Lean 4 core compiles with exit 0: 16 headline theorems (10 depending on no axioms, 6 only on `[propext, Classical.choice, Quot.sound]`), zero `sorry`/`admit`/`axiom` declarations/`native_decide`. It covers generic finite-measure Ward cancellation, the exact 4096-configuration `Q_8` Ward computation and corruption defect `5440`, and the 4D Ward-source stencil geometry (`|S_x|=18`, 6-hop coordinate plaquette loop avoiding the middle link, 4-hop plaquette loop). It does not formalize `thm:euclidean(iii)`.
- **Reproducibility:** a clean-room suite pins the frozen opening ledger (`SHA-256 923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`), Smith source files, Lean sources, seed reports, and 45 frozen campaign evidence snapshots; it reruns all exact deterministic checks with 29/29 corrupted-input controls detected (total `770` checks passing) and a signed manifest verifier.

## 6. Scope statement

All finite-lattice, finite-group, finite-dimensional, Gaussian model-scope, representation-algebra, consumer-graph, Lean, and reproducibility results are confined to their stated scopes. They do not prove the continuum actual four-dimensional `SU(2)` Wilson frame-list Ward identity, nor any Clay-level existence, mass gap, `(H2)`/`(H1)`/`BP_loc`, or ultraviolet-Osterwalder-Schrader target. Every actual-Wilson leaf remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
