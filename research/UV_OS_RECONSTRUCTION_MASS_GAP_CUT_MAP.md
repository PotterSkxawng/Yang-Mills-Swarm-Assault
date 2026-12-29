# Exact actual-Wilson UV-OS to Wightman/OS to mass-gap chain: shortest cut map, isolated failing lemmas and formal-statement repairs

## Summary card

| Claim | Label | Scope |
|---|---|---|
| Exact actual-Wilson theorem `T_W` and quantifier/uniformity register `Q1-Q7` | `PROVED` specification; actual theorem `OPEN` | 4D SU(2) Wilson lattice gauge theory; no actual-Wilson existence or gap proved |
| Shortest chain/cut map: full constructive RG/Wightman route has unique minimal leaf bundle `B_ex` of size 8 (7 if printed Balaban package accepted), 8 singleton cuts; Card-M gap graph has 2 minimal routes and 5 minimal cuts; cutoff-scaling Route C has 3 leaves and 3 cuts | `PROVED` finite graph logic, independently enumerated | finite consumer graph only |
| Isolated failing lemmas: `R47` (proof sketch with gaps, first open `OS_BASE` source cut), `E_WILSON` finite-volume gap leaf (`exists ell_0 exists K for all N>=K`), `I2_STRESS`/frame/`SHARP_TIME` leaves, `O4c/LOC2` conditional on printed Balaban trust base, Route-C analytic wall `(UG-W)_sub(c)` and independent `(NT-W)` | `OPEN` actual Wilson; `PROVED-CONDITIONAL` O4c on printed source | actual-Wilson leaves unproved; no actual-Wilson counterexample known |
| Formal-statement gap G1: explicit clauses of `(E-OS)_sub` control only one- and two-point convergence and omit all-n convergence, uniform OS0/tightness and bounded-local cyclicity; exact finite-distribution counterexamples and repair `(E-OS)_sub^+` | `PROVED` formal-statement audit plus `COUNTEREXAMPLE` finite model class | formal statement gap, not a refutation of the conditional theorem read with full-strength regularity; actual Wilson `OPEN` |
| Scope caveat G2: the full public target also requires short-distance asymptotic-freedom agreement, stress tensor and operator-product expansion with prescribed singularities; these are outside the graph's existence-plus-gap bundle `B_ex` | `OPEN` scope/leaf gap | no actual-Wilson theorem promoted |
| Exact rational trivial-limit two-state transfer family proving `(NT)` cannot be dropped from Route C; companion nontrivial family shares the same eigenvalues and gap | `COUNTEREXAMPLE` finite-state 0+1D rational transfer class; `PROVED` abstract companion | not actual 4D Wilson |
| Actual 4D SU(2) Wilson existence, UV-OS continuum, Wightman reconstruction, mass gap and Clay statement | `OPEN` | no actual-Wilson proof or counterexample claimed |

**Constants.** `c=1/8192`; `2c=1/4096>1/4097` with difference `1/16781312`; `delta=e^c-1` in `(1.220703125e-4, 1.220777648996e-4)`; `9.0108<a_*=log(1/delta)<9.0109`; `D*=2/137`; `C*=1708/25`; `q_max=C*D*=3416/3425`; `log(3425/3416)` in `(0.002631195,0.002631196)`; `delta_10^max=25/1708*(3416/3425)^1024=9.8926626483e-4>1/8192`; `delta_11^max=6.6861213784e-5<1/8192`; exact finite-n H2 rate `q_n=(2+1/n)^4` in `(16,625/16]`, baseline `16/625`, improved limit `1/16`, ratio `625/256`; one-box trace bound `r_N^(10N)<e^-10<4.54e-5<1/8192`.

**One-line summary.** The shortest actual-Wilson UV-OS, reconstruction and mass-gap chain reduces to an explicit eight-leaf open bundle or a three-hypothesis cutoff-scaling theorem; exact finite counterexamples show nontriviality and formal convergence/regularity clauses cannot be dropped, and the full Clay short-distance and operator-product obligations lie outside the graph's existence-plus-gap bundle.

## 1. Exact actual-Wilson theorem `T_W` and uniformity register

There exist a subsequence with lattice cutoff `N_k -> infinity`, physical box scale `s_k -> infinity`, coupling `beta_k -> infinity` on one principal tuning trajectory, renormalization constants independent of test functions, and tempered distributions `S_n` on `(R^4)^n` such that:

1. For every `n>=1`, gauge-invariant local fields `O_1,...,O_n` and test functions `f_1,...,f_n`, `S_n(f_1 tensor ... tensor f_n)` is the limit along the single sequence `k -> infinity` of the rescaled lattice correlators.
2. `(S_n)` satisfies the Osterwalder-Schrader axioms: tempered growth OS0, Euclidean covariance OS1, reflection positivity OS2, permutation symmetry OS3 and clustering OS4.
3. The limit state is nontrivial: some bounded local gauge-invariant observable has positive variance and some connected Schwinger function is nonzero.
4. The OS reconstruction has a unique translation-invariant vacuum and Hamiltonian spectrum contained in `{0} union [Delta, infinity)` for some `Delta>0`.
5. Wightman reconstruction gives a Poincare-covariant Wightman quantum field theory of gauge-invariant local curvature polynomials and covariant derivatives, with locality, spectrum condition and cyclic unique vacuum.
6. The full public target additionally requires short-distance agreement with asymptotic freedom and perturbative renormalization, a stress tensor and operator-product expansion with prescribed local singularities, and an interacting non-free theory.

Uniformity blocks: `Q1` one sequence for all `n` and all test functions; `Q2` compatible cutoff and box geometry; `Q3` Balaban/Smith constants uniform in block scale and volume (`UV_FEAS`: choose `beta_B=1/7`, then `0<gamma^2<=15/(49D')`); `Q4` one fixed physical `ell_0` with `exists ell_0 exists K for all N>=K` in `E_WILSON`, not `for all N exists ell_N`; `Q5` uniform rescaled gap along the same sequence; `Q6` one state with all OS axioms, regularity, cyclicity and nontriviality; `Q7` all compact simple group extension and short-distance/AF/OPE obligations.

`T_W` remains `OPEN` for actual 4D SU(2) Wilson.

## 2. Shortest proof chain and exact cuts

Full constructive RG/Wightman route: finite-volume Wilson Gibbs measure and reflection-positive transfer operator; Balaban multi-scale package plus `B5/B6` readings and Smith one-loop/UV-transfer chain; `R47` reading of Remark 4.7; constructible `UV_FEAS`; `OS_BASE`; `E_WILSON` gap leaf `exists ell_0 exists K for all N>=K: D_N(h;ell_0)<=2/137` with gap floor `ell_0^-1 log(3425/3416)>0.002631195/ell_0`; `I2_STRESS` plus `AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME` for full Wightman fields; OS/Wightman reconstruction.

Exact independent enumeration gives the unique minimal open bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves, 8 singleton cuts; 7 leaves and 7 cuts if the printed Balaban package is accepted). The earlier claimed eight-leaf existence bundle omits `R47`, `E_WILSON` and the frame/sharp-time leaves and is insufficient. `I1_OPE` only feeds the OPE word branch and is not in `B_ex`.

The Card-M gap graph has exactly two inclusion-minimal routes, `{E, existence, OS/Wightman}` and `{H2_diag, Def44, AC_regularity, existence, OS/Wightman}`, and five minimal cuts: the two singleton existence/Wightman cuts, and `{E,H2_diag}`, `{E,Def44}`, `{E,AC_regularity}`. The six-leaf open set is complete but not inclusion-minimal.

The cutoff-scaling Route C has the three-leaf bundle `{EOS_sub, UGW_sub, NT_W}` and three singleton cuts. Its exact theorem is: if there is a sequence `N_k,s_k -> infinity` with a reflection-positive OS-admissible scaling-limit state `(E-OS)_sub`, a uniform rescaled gap `Delta_k=N_k(-log lambda_1k)>=c>0` eventually `(UG-W)_sub(c)`, and a uniform positive local variance `(NT-W)`, then the limit is a nontrivial theory with unique vacuum and mass gap at least `c`. All three hypotheses are open for actual Wilson.

## 3. Isolated failing lemmas

- `R47`: Remark 4.7 reading of the Balaban inequality chain. The first open audit cut of `OS_BASE` is `{B5_B6_READ, SMITH_4_5, SMITH_5_11, R47}`. Status: proof sketch with gaps; no actual-Wilson counterexample known.
- `E_WILSON`: `exists ell_0 in 2M_B N, exists K, for all N>=K: D_N(h;ell_0)=16 log Z_N(ell_0)-log Z_N(2ell_0)<=2/137` on the exact-shooting trajectory. Equivalent to `B_*(x)` for `x` in `[delta_10^max, x_*]` under quoted Smith inputs, with `x_*=0.002711571818314...` the root of `Phi_*(x)=2/137`. The quantifier swap `for all N exists ell_N` versus `exists ell_0 for all N>=K` is a model-class trap. Actual-Wilson `OPEN`.
- `I2_STRESS`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`, `I1_OPE`: open actual-Wilson leaves with the roles above.
- `O4c/LOC2`: proved conditional on printed Balaban Theorem 4.1 and primary self-avoiding/lift-walk lemmas; self-contained unconditional actual-Wilson `O4c` is open at the printed trust base. If the printed base is refused, the unmet clause is the added-family hypotheses of Lemma 4.5 (quadratic growth at most one eighth theta norm squared, and Gaussian domination). It hardens the printed Balaban node and is not the first open consumer leaf.
- Route C wall `(UG-W)_sub(c)`: `exists c>0, exists k_0, for all k>=k_0, Delta_k>=c`, equivalently a uniform one-step Poincare inequality `C_{f,k}(1)<=exp(-c/N_k) Var(f)` for all large `k` and all bounded local gauge-invariant `f`. It is weaker than all-boxes uniformity and stronger than any fixed-box estimate. Actual-Wilson `OPEN`.
- `(NT-W)`: uniform variance lower bound along the same sequence; independent of the previous two by the counterexample below.

## 4. Counterexamples and formal-statement repairs

### 4.1 Trivial-limit two-state family

For `N>=2`, take `p_N=2(N-1)/(N(2N+1))`, `q_N=2/(N(2N+1))`, `K_N=[[1-p_N,p_N],[q_N,1-q_N]]`, stationary `pi_N=(1/N,1-1/N)`. The family is stochastic, reversible and positive, with eigenvalues `1` and `r_N=(2N-1)/(2N+1)`. Its rescaled gap `Delta_N=N log((2N+1)/(2N-1))` satisfies `1<Delta_N<=2N/(2N-1)` and tends to `1`. For every observable `f=(f_1,f_2)`, the variance is `((N-1)/N^2)(f_1-f_2)^2`, positive at each finite `N` but tending to zero; all limiting correlations factorize to evaluation at state 2, the trivial one-dimensional state with `H=0`. It satisfies the one-box trace bound `log(1+r_N^(10N))<1/8192` yet violates `(NT)`. The companion symmetric family `p_N=q_N=1/(2N+1)` has uniform stationary weights, the same eigenvalues and rescaled gap, variance `1/4`, and limit mass gap exactly `1`. Spectral data alone do not determine nontriviality.

### 4.2 Formal-statement gap G1 and repair `(E-OS)_sub^+`

The formal `(E-OS)_sub` clauses state (a) convergence of expectations of fixed bounded local observables, (b) time-separated convergence of two-point functions at physical time `t_k/N_k -> tau`, and (c) a bundled standard OS regularity and Euclidean invariance assumption. They do not explicitly assert all-n time-separated convergence, uniform OS0 growth/tightness, or cyclicity of the bounded local observable algebra; the spectral-gap proof uses cyclicity/density.

Exact finite counterexamples: (i) the probability measures on `{-1,0,2}` with weights `(1/3,1/2,1/6)` and its reflection both have mean `0` and second moment `1`, while third moments are `+1` and `-1`; two-point data do not determine three-point functions. (ii) The variables `X_k` taking `-k,0,k` with probabilities `1/(2k^2), 1-1/k^2, 1/(2k^2)` have mean `0` and second moment `1` but fourth moment `k^2` tending to infinity, so uniform degree-two OS0 bounds fail. (iii) The abstract functions `D_N(ell)=|N-ell|` satisfy `for all N exists ell` with `D_N(ell)=0`, but no fixed `ell` works for all `N>=K`; this matches the `exists ell_0 exists K for all N>=K` quantifier shape of `E_WILSON`. (iv) Without cyclicity of bounded local observables, the vacuum projection conclusion only holds on the closed span of centered local vectors.

Repair: replace `(E-OS)_sub` by `(E-OS)_sub^+` adding (b_n) all-n joint convergence on a countable local algebra, uniform OS0 moment/tightness bounds, and cyclicity of the bounded local gauge-invariant algebra. The abstract gap proof goes through unchanged with the same constant `c`. This is a formal-statement repair, not an actual-Wilson obstruction. An editorial slip placing the word nontrivial inside `(E-OS)_sub` in one section is superseded by the formal hypothesis list where `(NT)` is separate.

### 4.3 Scope caveat G2

The full public target specification also requires short-distance agreement with asymptotic freedom and perturbative renormalization, a stress tensor and operator-product expansion with prescribed local singularities, and a non-free interacting theory. The consumer graph's eight-leaf bundle covers OS/Wightman existence plus finite-volume gap only; it has no asymptotic-freedom/short-distance or prescribed-OPE-singularity node, and the OPE input leaf lives only on a separate OPE branch. A full-target sufficient leaf set must add those obligations. Actual-Wilson existence, continuum, mass gap and Clay remain `OPEN`.

## 5. Deterministic checks and corruption controls

A pure Python 3 standard-library checker was run deterministically with exact rational arithmetic and exact rational series bounds, reading only local source text for line locks. It produced `SUMMARY PASS=69 FAIL=0 TOTAL=69`: 20 constant/inequality checks; 7 exact two-state family checks; 8 moment/quantifier counterexample checks; 15 finite-graph enumeration checks; 15 source lock checks; and 6 corruption controls, all correctly rejected (altered `D*`, deleted `R47`, false `Delta_2>=2`, tampered cut count, false third-moment equality, false uniform variance bound). The checker and transcript are stored with the report submission.

## 6. Final labels and open frontier

`PROVED`: exact `T_W` specification and uniformity register; finite consumer-graph enumeration; exact constants; formal-statement gap G1 as a statement about the explicit clauses; scope gap G2 as a statement about the graph versus the full target.

`COUNTEREXAMPLE` (model class or finite distribution only): trivial-limit two-state family proving `(NT)` necessity; its nontrivial companion; third-moment alternation; unbounded fourth moment; abstract quantifier-swap witness.

`PROVED-CONDITIONAL`: `OS_BASE`, `WIGHTMAN_ALL`, existence-plus-gap graph consequences on named leaves; `E_WILSON` equivalence to `B_*(x)`; `O4c/LOC2` on printed Balaban trust base; cutoff-scaling theorem under repaired `(E-OS)_sub^+ + (UG-W)_sub(c) + (NT)`.

`OPEN`: actual 4D SU(2) Wilson existence, UV-OS continuum, Wightman reconstruction, nontriviality, mass gap, short-distance asymptotic-freedom/OPE/stress-tensor agreement, full Clay statement, every actual-Wilson leaf of `B_ex` and Route C. No actual-Wilson proof or counterexample is claimed.

Sources credited: Balaban, Comm. Math. Phys. 85-122; Smith, Zenodo 24094979 (CC-BY-4.0); Jaffe-Witten Clay problem statement and the local target specification. No external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
