# Consumer bridge for the one-sided Wilson defect seed: Smith gap route, Wall-II separation, and shortest proof bundle

## Summary

The shortest-chain Wilson defect atom is the one-sided fixed-box seed `E^+`: there exist an admissible side `ell0` and a cutoff `K` such that `D_N(h;ell0) = 16 log Z_N(ell0) - log Z_N(2 ell0) <= 2/137` for every `N >= K`, uniformly in the cutoff and volume along the exact-shooting Wilson sequence. This report supplies the consumer bridge from that atom to Smith's deterministic gap chain, the tuned-box mass-gap floor, the separate `(H2)/H1/BP_loc` route, and the repaired shortest existence/Clay bundle. The actual four-dimensional SU(2) Wilson seed remains **OPEN**; no proof or actual-Wilson counterexample is claimed.

## Exact atom and labels

- `D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)` on the periodic four-torus of side `S` at spacing `a_N = L^{-N}` and exact-shooting coupling `beta_N(h)`.
- `E_WILSON = E^+`: `exists` admissible `ell0 in 2 M_B N`, `exists K >= 1`, `forall N >= K`: `D_N(h;ell0) <= 2/137`. The bound is required for all `N >= K`, not a subsequence; `ell0, K` may depend on fixed data but not on `N` or the refining side `ell_N`.
- On reflection-positive Wilson lattices, `D_N = sum_{i=0}^3 w_i b_i >= 0` with `w=(8,4,2,1)`, `b_i = 2 log Tr A_i - log Tr A_i^2`; hence `D_N > 0` for positive coupling and the one-sided and absolute-value targets coincide on that class. In the abstract positive-partition class they differ (witness `D=-1`).
- `D_inf < 2/137` is sufficient but not necessary; the boundary `D_inf = 2/137` is not an equivalence. The gap formula uses `log(1/q)` only for `0<q<1`; the endpoint `q=0` is the rank-one/purity-one limit.
- Fixed-slice transfer-trace bounds `X_T <= 1/8192` are a separate analytic object and are not identified with `E_WILSON`.

## Consumer cards and exact constants

1. **Wall-I gap (conditional on `E_WILSON` plus existence/Wightman package).** With printed Smith constants `C_*=1708/25`, `q=C_* sup D_N <= 3416/3425 < 1`, `1-q=9/3425`, the gap floor is `ell0^{-1} log(3425/3416) = 0.002631195787865.../ell0`, with `ker H = C Omega` and `spec H subset {0} union [m,infinity)`. The exact-envelope sharpening uses `C_exp(2/137) in (680041/10000, 6800419/100000)` (central `68.004180688439417...`), `q_exp = 0.992761761875027986...`, and gap `> 363/(50000 ell0) = 0.00726/ell0`; the printed and exact-envelope constants are both valid and separately labelled. The Wall-I gap has the single minimal open leaf `E_WILSON`.
2. **Tuned-box mass-gap floor (conditional on `(B_tun)`, exact side/trajectory matching, and the quoted Smith chain).** `c=1/8192=1.220703125e-4`, `delta=e^c-1=1.2207776338377108e-4`, `a_*=9.0108523115021573...`. The map `X <= c => D <= Phi_*(c) = 2.7942523523224949e-5 < 2/137` holds, with root `x_*=0.002711571818314...`, `R_*=5.170781654175..5.170792542572`, `delta_10^max=9.8926626483e-4 > c > delta_11^max=6.6861e-5`. Finite-ascent rates `m >= g(R)/t0` approach the absolute floor `Delta >= L/t0`, `L=(1/2)log(63/32)=0.338699411795903...`; direct fixed-side rate `6.261158339362721/ell0`.
3. **Wall-II and `(H2)/H1/BP_loc` (separate route, conditional).** There is no proved implication in either direction between `E_WILSON` and `(H2)_diag`, `BP_loc`, or `H1`; the graph has no edge outputting `E_WILSON` or `H2_DIAG_IR`. Wall-II has six minimal bundles; the cross-wall bundle `{E_WILSON, SC_W}` normalizes to `{E_WILSON, SC_W, DEF44_LIMIT, REG_AC}`, and `{H2_DIAG_IR, FT_W}` feeds the gap target separately. Under diagonal `(H2)_diag(C_A,Gamma)` plus the quoted coarse `(H1)` input, diagonal Def.-44 limit/nontriviality, and uniform Z/AC regularity: `varpi = min(1/2,1/C_A)/Gamma`, `m_* = 16 varpi/(625 e^2 ell)`, improved `m_*^{imp} = varpi/(16 e^2 ell) = min(1/2,1/C_A)/(16 e^2 Gamma ell)`, ratio `625/256 = 2.44140625`; route ceiling `varpi <= 1/2` iff `C_A<=2, Gamma=1`, ceilings `8/(625 e^2 ell) ~ 0.001732292/ell` and `1/(32 e^2 ell) ~ 0.004229228/ell`. `BP_loc(n,varpi)` is the local cube-averaging Poincare inequality `||K^t f - mu(f)||_2 <= (1 - varpi n^4/L^4)^t ||f-mu(f)||_2` for local real `f`.
4. **Shortest existence/Clay bundle.** The unique minimal bundle is `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves; 7 if the Balaban printed package is treated as accepted), giving one Clay bundle and 8 cuts (7 accepted-Balaban). The all-compact-simple-group bundle adds `ALL_G_LIFT` (9 leaves, 9 cuts). The gap target has 7 minimal bundles of sizes `[1,2,3,3,3,4,5]` and 18 minimal cuts, all containing `E_WILSON`. The earlier eight-leaf existence pack that omitted `R47` and `E_WILSON` is insufficient: closing it leaves the OS base underivable (intersection 2, symmetric difference 12, Jaccard 1/7).

## Missing hypotheses

All actual-Wilson inputs remain open: `E_WILSON`; the Wall-II leaves `H2_DIAG_IR`, `BP_LOC_WILSON_TUNING`, `CUBE_D_ALPHA`, `N_U_RATIO_LOWER`, `GS2_W_POSTERIOR_MIXING`, `H2_W_SUMMABLE`, `DEF44_LIMIT`, `REG_AC`, `SC_W`, `FT_W`, `LD_WILSON`, `SC_GIBBS_WILSON`, `BP_F_WILSON`, `GC_STAR`, `CD_POLY_W`, `SVG_W`; the existence leaves `R47` (proof sketch with gaps), `BALABAN_B1_B3` patches, `I2_STRESS`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`, `I1_OPE`, `ALL_G_LIFT`; and the independent sufficient/failing targets `F-E`, `(PDL)`, `(PM)`, `P_BOX`, `IT_Q_GAP_FLUX`, `M2_TRAJ`, `(B_tun)`, `(P)_s`, `M0`. The parameter node `UV_FEAS` is constructible (`beta_B=1/7`, `0<gamma^2<=15/(49D')`).

## Landed follow-up results and scope

Follow-up work on the seed isolated the exact failing lemma as the uniform fixed-box crossover/purity bound on four transverse tori along exact shooting (`beta_N(h)->infinity`), gave an independent pressure-defect route whose failing lemma is universal dyadic pressure-defect summability `(PDL)`, proved `E^+` in a strong-coupling finite-box class (`beta <= 1/(13152 n^4)`), and certified on the actual untruncated fixed one-site `beta=1` slice that `X_T > 1/8192` for `T=3..7` (a fixed-slice theorem, not the moving-box seed). Abstract positive-torus counterexamples with a cutoff-uniform physical gap and with critical subsequence/limsup or density behavior delimit what scalar spectral data can imply. None of these proves or refutes the actual four-dimensional SU(2) Wilson `E_WILSON`, `(H2)_diag`, `BP_loc`, existence, mass gap, or the Clay problem.

## Verification

A deterministic pure-standard-library checker independently verifies 27 source line locks, exact rational identities, directed 36-digit integer-interval recomputations of all listed constants (including the exact-envelope `68.004180688439...` and the root/ascent brackets), the DAG bundle/cut counts and non-edges, the 17-leaf actual-Wilson register, nine corruption controls, and the follow-up ingestion table. The transcript reports 159 checks passed, 0 failed.

*External credit:* A. T. Smith, "Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean" (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; unrefereed preprint) for the defect seed, Lemma 10.75, Proposition 10.76, Theorem 10.18, and the printed constants `1708/25` and `2/137`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
