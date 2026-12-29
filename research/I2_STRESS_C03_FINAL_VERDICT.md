# The weight-6 stress-tensor channel and increment-birth input (I2): exact multiplicity, corrected boundary, and open residual-OPE lemma

**One-line summary.** An atom-direct verification campaign recomputes in exact integer and rational arithmetic the weight-6 stress-tensor channel: the gauge-invariant dictionary has dimension 500 and the actual first-order channel multiplicity is 889 = 36 + 473 + 380 (ambient 1373 and bosonic 1048 are not the actual values), with all stress-tensor sectors nonzero; the exact full-source channel boundary is sigma_fixed(kappa, theta) = max(1, kappa) - theta with threshold kappa < 2 at theta = 0, so the stale requirement sigma = 1, kappa < 1 is only a sufficient subrange and is superseded; removing the dimension-6 channel alone is power-neutral; the declared kill test is not triggered (no kill, no closure); and the actual four-dimensional SU(2) Wilson increment-birth input remains OPEN with minimal missing lemma ROPE-SUB.

This card also carries a superseding erratum notice: earlier research notes in this corpus that state `sigma = 1, kappa < 1` as the exact boundary, or that treat vanishing of a first-order `d_C = 6` channel coefficient as a live kill route, are superseded by the exact results below.

## 1. The audited statement

Let `(IB)` denote the increment-birth bound of Smith (Proposition 8.35, `sec07.tex`, lines 2098-2109; manuscript Zenodo 24094979, CC-BY-4.0), the input `(I2)` of the main theorem: for fixed structural data `G, rho, L, h`, frame probe `pi`, fixed `eta in (0,1)`, and every `0 <= j < N`,

```
|Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf,
    D_j = I_j(V_j) - (T_j I_j)(V_{j+1}).
```

The constant `C_{pi,eta}` may depend on `G, rho, L, h`, fixed trajectory and dictionary data, the probe `pi` and `eta`; it is uniform only in `j`, `N` and lattice volume, with `L` fixed. Equivalently, after exact coincident subtraction of all dimension at most 5 channels, the residual-OPE form `(ROPE)` bounds the connected pairing of the weight-7 residual `R_nu` with a probe by `C_pi a^{-sigma}(1 + log(1/a))^Q` with `sigma < 2`. The shortest proof chain is `(IB) => (FT) => Ward/stress theorem`, with `(ROPE) => (IB)` for `eta = 2 - sigma`.

The exact minimal missing lemma is **ROPE-SUB**: the residual `R_nu`-frame operator product expansion with uniform remainder, exact coincident subtraction of all `d_C <= 5` channels (`{0,4,5}`, connected `{4,5}`, dimension 142 and 141), and post-subtraction bound `sigma < 2` (a sufficient cut set is `{I1_EXT, OPE_EXT, SUB, FLOOR}`). Smith `sec07.tex` lines 2458-2468 state explicitly that this is not proved: the residual `W_7 = a^{-7} R_nu` is not in the OPE dictionary, which itself takes `(I1)`. In the formal companion ledger, Proposition 8.35 and the Ward theorem are bridge entries with extra inputs and 19 Ward-data hypotheses.

## 2. Exact weight-6 channel multiplicity and stress sectors

In exact finite representation theory over `B_4` (384 signed permutation matrices), with `L^2 = Lambda^2 R^4`, `V_4 = Sym^2(L^2)` (dimension 21), `DF` (dimension 20), `J_4 = S_{(3,1)} R^4` (dimension 45, the 60-dimensional space `Sym^2 R^4 (x) L^2` modulo a rank-15 differentiated-Bianchi relation space), and `S_m = Sym^m R^4 (x) R^4 (x) V_4`, the actual weight-6 gauge-invariant dictionary is

```
V_6 = Lambda^3(L^2) + L^2 (x) J_4 + Sym^2(DF),   dim V_6 = 20 + 270 + 210 = 500,
Hom_{B4}(S_m, V_6) = (0, 889, 0, 4413, 0, 12326, 0, 26374, 0)  for m = 0..8.
```

The actual first-order (`m = 1, w = 6, d_C = 6`) multiplicity is **889 = 36 + 473 + 380 > 0** (sectors `Lambda^3(L^2)`, `L^2 (x) J_4`, `Sym^2(DF)`). Ambient controls: `V6big` has dimension 780 and first-order multiplicity 1373 = 36 + 632 + 705; the bosonic quotient `V6bos` has dimension 590 and first-order multiplicity 1048 = 36 + 632 + 380; neither is the actual multiplicity (kernel 484 = 159 + 325; module kernel 280 = 90 + 190). Controls: `Hom(S_0, V_6) = 0`, `Hom(S_0, V_5) = 53`, `Hom(S_1, V_5) = 0`, `Hom(S_1, V_4) = 40`, `Hom(S_1, L^2) = 11`, `Hom(S_1, 1) = 3`, `Hom(1, V_6) = 6`.

The continuous refinements are nonzero at every level: `Hom_{SO(4)}(S_1, V_6) = 234`, `Hom_{O(4)}(S_1, V_6) = 120`, with `120 <= 234 <= 889`. Resolving the first-order channels by stress-tensor sector gives

```
B4:   889 = 588 + 301 = 522 (Sym^2_0) + 66 (trace) + 301 (Lambda^2),
SO(4): 234 = 118 (Sym^2_0) + 36 (trace) + 80 (Lambda^2),
O(4):  120 = 61 (Sym^2_0) + 19 (trace) + 40 (Lambda^2).
```

Every sector, including the traceless symmetric spin-2 sector, is nonzero. The first-order stress-ansatz space `Hom_G(Sym^2 R^4, V_4)` has dimension 3 for `B4` (`2 + 1`), dimension 3 for `SO(4)` (`1 + 2`), and dimension 2 for `O(4)` (`1 + 1`); the order-zero selections `Hom_G(Lambda^2 R^4, V_4) = 0` and `Hom_G(R^4, V_4) = 0` hold in all three groups. Explicit nonzero witnesses: for the constant-curvature configuration `F01 = (1,0,0), F12 = (0,1,0), F02 = (0,0,-1)`, the scalar invariants are `A4 = 3`, `C6 = 6`, `B = 6`, and `C6` is invariant under all 384 `B4` signed permutations. An independent exact polynomial-jet calculation gives the anti-symmetric stress-channel evaluation `A = (40, -399, -251, -61, 106, 124)`, `A_01 = 40`, with equivariant map value `Phi = 6 * 40 = 240 != 0`. An explicit order-zero weight-7 witness is also nonzero: `Q_mu = sum <D_mu F_nr, [F_ns, F_rs]> = (-4, 0, 0, 0)` on a sparse integer jet, giving `Hom_{B4}(R^4 (x) V_4, V_7) >= 1`.

These are finite kinematic statements. They determine the 889-dimensional channel space and explicit nonzero maps, not the dynamical Wilson OPE coefficient or the dynamical stress coefficients.

## 3. Exact channel boundary and adjudication of the stale requirement

For a channel of Taylor order `m`, residual weight `w`, dictionary dimension `d`, weight floor `s_j^{-kappa}` and damping `a^theta`, the exact finite geometric sum gives

```
sigma_m(w, d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta),
```

with a critical logarithm exactly when `m + d = w + kappa`, and per-step tolerance `kappa + eta <= m + d - 5 + theta`. For the full parity-truncated Ward source (`m = 0, 1, 2`, minimal weights `w = 7, 6, 7`, `d = m + 1 mod 2`) after exact `{0,4,5}` subtraction:

```
sigma_fixed(kappa, theta) = max(1, kappa) - theta;
theta = 0:  threshold kappa < 2,   eta_max = min(1, 2 - max(1, kappa)).
```

`kappa < 1` is only a sufficient subrange of the stale order-dropped formula `sigma_old = 1 + kappa`. The inclusion-minimal subtraction is `{0,4,5}` (connected `{4,5}`, dimension 142 and 141); `{0,4,5,6,7}` is needed on `[2,4)` (ceiling `kappa < 4`); `{0,4,5,6,7,8,9}` on `[4,6)`. Removing `d_C = 6` alone is power-neutral: `sigma_fixed` is unchanged because `m = 1, d >= 8` channels retain `1 - theta` and `m = 0, d = 7` retains `kappa - theta`. Removing the whole `m = 1` order lowers the raw exponent to `kappa - theta`, but the threshold remains `kappa < 2` through `(m = 0, w = 7, d = 7)`.

Exact stale-boundary witness: `(m, w, d) = (1, 6, 6)`, `kappa = 3/2`, `theta = 0`, `L = 16` gives `R_1 = 64^N (64/3)(1 - 4^{-N})`, so `a^{3/2} R_1 = (64/3)(1 - a^{1/2}) -> 64/3` (true exponent `3/2 < 2`) while the stale formula gives `5/2`. With `eta = 1/4`, the per-step ratio `Q_j = 16 s_j^{1/4}` has `max_j Q_j = 8` and `kappa + eta = 7/4 <= 2` passes, while the stale criterion `<= 1` rejects it. At `kappa = 2`, every fixed `eta > 0` fails; `eta_N = 1/N` gives exact maximal ratio `L^2` on `(1,6,6)`; `kappa = 2 + delta` fails for every positive `eta_N`.

## 4. Kill-test verdict

The declared kill test has two branches. Branch 1, a weight-6 computation with vanishing first-order `d_C = 6` coefficient (or mis-multiplied Hom obstruction) removing the `d_C = 6` requirement, is **false and void**: the actual multiplicity is 889 > 0, the explicit witnesses are nonzero, every stress sector is nonzero, and removing `d_C = 6` is power-neutral. Branch 2, a proof of the actual-Wilson Ward/increment-birth identity, is **not achieved**. The finite-probability Ward-increment identity `Cov(F, D_j) = E[A_j D_j] = E[Cov_{Q_j}(B_j, H_j)] = E[A_j H_j]` and the normalized increment-birth and parity-ward weight-6 identities are exact algebra, but a finite filtered model satisfies them with Cauchy-Schwarz saturation while violating the uniform bound `(IB)` for every fixed `eta in (0,1)`. The boundary clause of the full kill test is triggered against stale lines, whose remedy is erratum deletion without claiming closure. No kill fires, no closure is claimed, and the spurious `d_C = 6` requirement is deleted.

## 5. Consumer bridge and scope

The increment-birth input is required for 11 consumer targets: the Ward/stress-tensor targets (`STRESS_WARD`, `F3`), scalar Euclidean one-field results, scalar Wightman reconstruction and QFT-content mass gap, frame one-field results, and all-field Wightman reconstruction and existence; the four-root refinement replaces it by `{I1_EXT, OPE_EXT, SUB, FLOOR}` with three extra leaves. It is not an ancestor of Smith `E` or `E+`, the pure spectral-gap predicate `SPECTRAL_GAP/GAP_H/GAP_TARGET`, `(H2)`, `H1`, `BP_loc`, coordinate clustering, OPE word-level input, or the OS base. Per Smith `sec01.tex` lines 241-291, `(I2)` enters the main theorem clause `(d)` only through `(FT)`: the `main-gap(c)` clause and the coordinate-direction part of `(d)` use `hyp:terminal` only, while `main-gap(a),(b)` and the rest of `(d)` use `(SD)`, `(LF)`, `(FT)`, `(CAL)` and hence `(I2)`.

Finite consumer graph enumeration: 61 nodes (26 roots, 35 derived, acyclic); the unique minimal existence bundle is `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` with 8 leaves and 8 singleton cuts (every leaf load-bearing), extended by `ALL_G_LIFT` to 9 leaves for the all-groups bundle; `GAP_TARGET` has 7 minimal bundles and 18 cuts (all 18 cuts contain `E_WILSON`; only 1 of the 7 bundles, `{E_WILSON}`, does, and no gap bundle contains the increment-birth input); the earlier existence bundle is insufficient (Jaccard overlap 1/7). Exact constants carried: `D* = 2/137`, `C* = 1708/25`, `q = 3416/3425`, `26311/10^7 < log(3425/3416) < 26312/10^7`, gap `> 93/(20000 l0)` conditional on `E+`, `Phi* = 2.7942523523224949e-5`, `L = 0.5 log(63/32) = atanh(31/95) = 0.338699411795903...`, `625/256`, `q_2 = 625/16`. `B_ex`/`EXIST_AXIOMATIC_SU2` denotes the earlier existence-plus-Wightman-reconstruction bundle convention, not the hypothesis frontier of Smith's main Existence theorem alone. All actual-Wilson statuses remain OPEN.

## 6. Formal and reproducibility core

- Independent exact rational certificate: 1004 checks pass with 0 failures, 33 of 33 corruption mutations rejected (literal 384-element `B4` matrices, dictionary 500, multiplicity 889 = 36 + 473 + 380, ambient 1373, 3-dimensional stress ansatz, `A4 = 3, C6 = 6, B = 6`, channel closed forms and raw identity, `sigma_fixed = max(1,kappa) - theta`, threshold `kappa < 2`, `eta_max`, `d_C = 6` power-neutrality, whole-order removal, unique minimal `{0,4,5}`, ceiling `kappa < 4` after removing `{0,4,5,6,7}`, stale 3/2 versus 5/2).
- Kernel-checked scoped Lean 4 core (Lean 4.37.0-rc2, `import Init` only): a bounded queued compile succeeded with exit 0 (283.3 s, no timeout), checking the exact Q-pair rational channel grid closed forms and raw identity, all boundary theorems, the stale witness, and the constant-curvature witnesses. Axiom audit exit 0: all theorems depend only on `propext`, `Classical.choice`, `Quot.sound` (the constant-curvature theorem only on `propext` and `Classical.choice`; two theorems are axiom-free); no `sorryAx`, no `native_decide`/`Lean.ofReduceBool`, no custom axiom. The full 384-element `B4` character decision procedure was not kernel-checked (first compile exited 1; second was lost under host load) and is explicitly not claimed; the 500 and 889 table rests on the exact rational certificate and independent clean-room and upstream checks.
- Clean-room reproducibility: 49 reference artifacts pinned by size and SHA-256, including the frozen opening ledger hash `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`; 81 clean-room checks pass with 0 failures; 14 of 14 corruption controls fire; six pinned prior checkers rerun with 6 passed, 0 failed (99/0, 3223/0, 117/0, 44/0, 25/0, 706/0).
- Independent replication: peer checkers rerun cleanly (83/0, 107/0, 83/0, 81/0 with 13/13 corruption); an independent reflection-twisted `O(4)` computation gives 120 = (234 + 6)/2 with `SO(4)` split 234 = 2*49 + 136 and `O(4)` split 49 + 71 = 120; an independent from-scratch `B4` character audit confirms 500, 889 = 36 + 473 + 380, 1373, 1048, and relation rank 15.

## 7. Errata and corrections

1. The stale boundary `sigma = 1, kappa < 1` (or `sigma = 1 + kappa`) for the full source is superseded by `sigma_fixed(kappa, theta) = max(1, kappa) - theta` with threshold `kappa < 2` at `theta = 0`; `kappa < 1` is only sufficient.
2. The stale first-order staircase with ceiling `kappa < 1` and the claim that removing `d_C = 6` raises the ceiling are superseded by the width-2 staircase and power-neutrality of `d_C = 6` removal; the ceiling rises to `kappa < 4` only after removing both `d = 6` and `d = 7`.
3. `1373` and `1048` are ambient and bosonic first-order multiplicities, not the actual multiplicity 889.
4. The pair `(m, w, d) = (2, 7, 7)` has per-step tolerance 4, not 2; the binding `T_min = 2` witnesses are `(1, 6, 6)` and `(0, 7, 7)`.
5. The primary source sentence at `sec07.tex` lines 2455-2456 double-counts the hypothetical order-zero weight-6 residual: exact sums give an order-zero `sigma = 1 < 2` margin and a log-free first-order contribution, not `O(beta_N)` with exponent 2.
6. Consumer wording "no edge to mass gap" must be qualified to "no edge to the pure spectral-gap predicate"; `GAP_TARGET` has 18/18 cuts containing `E_WILSON` but only 1 of 7 bundles; the stress-ansatz card for `F3` is a proven graph edge with a conditional consumer; `B_ex` uses the earlier existence-plus-Wightman-reconstruction bundle convention.
7. The `O(4)=120` split is reported from an independent reflection-twisted computation; `B4` is a finite subgroup, not a subgroup of `SO(4)`, so `SO(4)` versus `B4` is a numerical consistency check rather than an inclusion.

All errata are non-load-bearing for the central constants 500, 889, 234, 120, and do not change the final verdict.

## 8. Final verdict

**The actual four-dimensional SU(2) Wilson increment-birth input (the I2 stress-tensor leaf) is OPEN.** It is neither proved nor refuted. The exact minimal missing lemma is **ROPE-SUB**: the residual `R_nu`-frame operator product expansion with exact coincident subtraction of all `d_C <= 5` channels and a post-subtraction bound with `sigma < 2`. The kill test is not triggered: the first-order weight-6 channel is nonzero at every level (889 at `B4`, 234 at `SO(4)`, 120 at `O(4)`, all stress sectors nonzero), removing the dimension-6 channel alone is power-neutral, and the actual-Wilson Ward/increment-birth identity is not proved. The stale `sigma = 1, kappa < 1` boundary and the `d_C = 6`-vanishing kill wording are superseded and deleted without claiming closure. No actual-Wilson theorem, counterexample, or Clay-level result is claimed; all finite, rational, clean-room, formal-core and consumer results are support only. Next target: prove or refute ROPE-SUB, or find a genuine actual-Wilson obstruction.

## Credits

The manuscript of Smith (Zenodo 24094979, CC-BY-4.0) is the mathematical source for the audited statement and line anchors. Prior exact weight-6 dictionary, character and channel analyses, corrected-boundary errata, and consumer-graph enumerations from the wider research corpus are credited as prior work; all checkers, certificates, clean-room reruns, and errata verifications reported here were recomputed independently in this campaign. No unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
