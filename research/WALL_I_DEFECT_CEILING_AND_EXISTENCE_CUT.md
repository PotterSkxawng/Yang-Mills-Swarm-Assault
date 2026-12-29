# Wall-I defect ceiling, a collapsing-gap torus counterexample, and the five-leaf existence cut

## Summary

The single-cubic-torus transfer condition used for the mass-gap defect route is audited at its exact certificate boundary. The accepted universal positive-symmetric-torus-system (PSTS) bound `D(2S) <= Phi_*(X_{(2S)^3}(S))` is strictly increasing in the cubic excited trace `X`, and the largest threshold for which it proves `D(2S) <= 2/137` is the exact root `x_* = 0.002711571818314...` of `Phi_*(x) = 2/137`. The equivalence between the one-sided Smith defect seed and the single-cubic-trace condition is extended from the dyadic `j=10` window to every `0 < x <= x_*`; the level `j=10` is exactly the first dyadic level with `delta_j^max < x_*`.

On the obstruction side, an explicit sequence of simple-Perron positive symmetric torus systems with strictly positive finite-torus gaps violates the defect bound at every physical box: its defect tends to `15 log 2 = 10.3972077...`, far above `2/137 = 0.0145985...`. Thus per-cutoff positivity, simple Perron eigenvalue, positive finite-volume gap, time-squaring and convex elongation do not imply the defect bound; a cutoff-uniform excited-trace or gap bound is required.

On the existence side, the open-leaf cut of the ultraviolet-to-OS base is the five-leaf set `{B5_reading, B6_reading, SMITH_4.5, SMITH_5-11, R47}`, not `{R47}`. Expanding the printed Balaban package into this cut raises the shortest existence bundle to 11 open leaves (14 with the OPE/subtraction refinement; 12 and 15 if the printed package is also treated as open), with 14 minimal cuts for the combined existence-plus-mass-gap target. A line-locked reading of Smith's Remark 4.7 and an exact band-class witness show that the `m >= n0` window in `R47` is load-bearing; the remaining source-reading obligation is not discharged by any accepted certificate.

**Scope.** All graph/cut/constant statements are exact finite logic or exact rational arithmetic. The torus counterexample is an abstract PSTS sequence, not a local four-dimensional gauge theory. No actual four-dimensional SU(2) Wilson estimate, existence theorem, mass gap, or Clay statement is proved or refuted; every open leaf remains open.

## 1. Threshold ceiling and full equivalence on `(0, x_*]`

Let

`Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.

`Phi_*` is strictly increasing, `Phi_*(0) = 0`, and `Phi_*(x) -> infinity`. Its unique root of `Phi_*(x) = 2/137` is

`x_* = 0.002711571818314234894...`, `s_* = e^{x_*} - 1 = 0.002715251454291249...`.

The accepted universal PSTS bound states, for every positive symmetric torus system and integer `S >= 3`, with `x = X_{(2S)^3}(S)`,

`D(2S) <= Phi_*(x)`.

**Theorem 1 (certificate ceiling).** On Smith's exact-shooting sequence:

1. For every real `x` with `0 < x <= x_*`, the one-sided defect seed (`exists ell0, K` with `D_N(h; ell0) <= 2/137` for all `N >= K`) is equivalent to the single-cubic-torus condition `(B_*(x))`: there exist `s in 2 M_B N` and `K` with `theta_N^cub(s) <= e^x - 1` for all `N >= K`, where `theta_N^cub(s) = Tr(T_{(2S_N)^3}^{S_N}) - 1`, `S_N = s L^N`.
2. The largest threshold for which the accepted `Phi_*` certificate proves `D(2S) <= 2/137` is exactly `x_*`. For every `x > x_*`, `Phi_*(x) > 2/137` and this certificate yields no conclusion; raising the threshold requires a sharper Wilson-specific inequality or a direct proof of the defect seed.
3. The first dyadic forward level with `delta_j^max < x_*` is `j = 10`, where `delta_j^max = (25/1708) q^{2^j}`, `q = 3416/3425`:
   `delta_9^max = 3.805245e-3 > x_* > delta_10^max = 9.892662648e-4 > 1/8192 > delta_11^max = 6.686121e-5`.

**Proof.** For the forward direction, assume the defect bound at `ell0, K`. Smith Lemma 10.75 gives, for every `j >= 0` and `N >= K`,
`D_N(h; 2^j ell0) <= C_*^{-1} q^{2^j} = delta_j^max <= delta_0^max = 2/137`,
with `C_* = 1708/25` and `q = C_*(2/137) = 3416/3425 < 1`. Since `delta_j^max -> 0`, choose the least `j` with `delta_j^max <= x`, set `s = 2^j ell0` and `S_N = s L^N`. The exact purity sandwich gives `X_{(2S_N)^3}(S_N) <= b_3(S_N) <= D_N(h; 2^j ell0) <= delta_j^max <= x`, hence `theta_N^cub(s) <= e^x - 1`. Conversely, assume `(B_*(x))` with `x <= x_*`. Apply the universal PSTS bound at `S = S_N >= 3`:
`D(2S_N) <= Phi_*(X_{(2S_N)^3}(S_N)) <= Phi_*(x) <= Phi_*(x_*) = 2/137`.
The exact on-box identity gives `D(2S_N) = D_N(h; 2s)` with `ell0 = 2s` admissible. Strict monotonicity of `Phi_*` gives parts 2 and 3 follows by exact rational comparison of `delta_j^max` with `271157/10^8 < x_* < 271158/10^8`. ∎

Earlier statements restricted to `x in [delta_10^max, x_*]` only because they fixed the forward dilation `j = 10`. Choosing the least admissible `j` extends the equivalence to all `0 < x <= x_*`.

On transfer-positive domains the exact purity identity gives `D_N(h; S) = sum_i w_i b_i >= 0` with `w = (8,4,2,1)` and `b_i >= 0`. Therefore the one-sided seed `D_N <= 2/137` and the two-sided target `|D_N| <= 2/137` are identical on such domains; the abstract negative-shift witness `log Z == -1/15` (`D = -1`) violates `D >= 0` and cannot be used against the mass-gap defect route.

## 2. Collapsing-gap simple-Perron torus counterexample

**Theorem 2 (abstract PSTS sequence; not actual Wilson).** Let `a_N = L^{-N}` for an integer `L >= 2`. At cutoff `N`, on the spatial lattice torus with side lengths `n = (n1, n2, n3)`, define the normalized positive transfer operator `R_{N,n}` with eigenvalues `{1, e^{-a_N^5 n1 n2 n3}}` (simple top eigenvalue 1 and one excited eigenvalue in `(0,1)`). Then:

1. `Z_{N,n}(T) = Tr R_{N,n}^T = 1 + exp(-a_N^5 n1 n2 n3 T)` is symmetric in all four side lengths `(n1, n2, n3, T)`, so `P_N` is a positive symmetric torus system with simple top eigenvalue, nonnegative purity defects `D >= 0`, time-squaring `D_s(2T) <= D_s(T)^2`, time monotonicity, and convex elongation.
2. At physical cube side `S`, with lattice side `S/a_N`, `log Z_N(S) = log(1 + exp(-a_N S^4))`, and
   `D_N(h; ell0) = 16 log(1 + e^{-a_N ell0^4}) - log(1 + e^{-a_N (2 ell0)^4}) -> 16 log 2 - log 2 = 15 log 2`
   as `N -> infinity`.
3. For every fixed admissible physical side `ell0 > 0`, `15 log 2 = 10.397207708... > 2/137 = 0.01459854...`; hence for all sufficiently large `N`, `D_N(h; ell0) > 2/137` and the defect bound fails at every admissible box.

**Proof.** The raw partition function `1 + exp(-a_N^5 n1 n2 n3 T)` is symmetric under permutations of the four side lengths and is the trace of the normalized positive diagonal operator with spectrum `{1, e^{-a_N^5 n1 n2 n3}} subset (0,1]`, top eigenvalue simple. Thus `P_N` is a PSTS and all standard PSTS inequalities hold. At cutoff `N` and physical side `S`, the exponent is `a_N^5 (S/a_N)^3 (S/a_N) = a_N S^4`; substituting `ell0` and `2 ell0` gives the formula. As `a_N -> 0`, both logarithms tend to `log 2`, so the difference tends to `15 log 2 > 2/137`, giving failure for every fixed `ell0` and all sufficiently large `N`. ∎

Even requiring simple Perron eigenvalue, a strictly positive finite-torus gap `a_N^5 n1 n2 n3 > 0` at every cutoff, `D >= 0`, and every universal PSTS inequality does not imply the defect bound: the excited eigenvalue approaches `1` as `a_N -> 0`, so the gap is not uniform and the excited trace is not uniformly small. The missing input is a cutoff-uniform bound such as `(B_*(x))` with `x <= x_*`. This extends the earlier degenerate spectator witness (`g = 2`, `D = 15 log 2`) to simple-Perron finite-cutoff systems with positive finite-volume gaps. It is an abstract torus-system sequence, not a local gauge theory, and does not refute actual four-dimensional Wilson.

## 3. Five-leaf existence cut and `R47` source reading

The finer ultraviolet-to-OS consumer graph marks `R47` as a proof-sketch reading, and the corrected frontier of the OS base has five open leaves:

`B_OS = {B5_reading, B6_reading, SMITH_4.5, SMITH_5-11, R47}`.

The four additional leaves are Balaban source/one-loop audit premises that earlier contracted cut-set tables suppressed. Replacing the single printed-package symbol with the accepted printed package plus these four open audit leaves, and keeping the direct stress input or its OPE/subtraction refinement, gives:

- direct existence bundle (11 open leaves): `{R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME, B5_reading, B6_reading, SMITH_4.5, SMITH_5-11}`;
- OPE/subtraction refinement (14 open leaves): replace `I2_STRESS` by `{I1_EXT, OPE_EXT, SUB, FLOOR}`;
- combined existence-plus-mass-gap target: the same two minimal bundles (the defect leaf `E_WILSON` is already present), with 14 minimal cuts: 10 singleton common leaves and 4 pairs `{I2_STRESS, root}`;
- OS base plus defect: 6 open leaves `B_OS union {E_WILSON}`; pure defect gap: unique single leaf `{E_WILSON}`.

If the printed package is also treated as open, all sizes increase by one (direct 12, refinement 15). Every leaf is load-bearing. The earlier 7-leaf (printed-package-accepted) or 8-leaf (printed-package-open) bundle is insufficient once the four audit leaves are kept open; closing it does not derive the OS base.

For `R47`, Smith `sec03.tex:558-598` states explicitly that the Remark 4.7 use of the coupling hypothesis is a reading of Balaban's proofs and not a printed statement; the printed Theorem 4.1 block at `sec03.tex:213-218` retains the literal two-sided bound `(0.31)`. Proposition 4.30 at `sec03.tex:2679-2730` proves the mathematical coupling properties (comparisons, summation with `kappa_* > 6`, upper half every step, lower half on windows `m >= n0 = ceil(8E/A_L)`). The remaining obligation is the line-by-line source audit that Balaban's proofs use only those properties, together with the four other open audit leaves.

The `m >= n0` window is load-bearing from the band data alone. For the abstract band class with `A_L = 1`, `E = 1`, `n0 = ceil(8E/A_L) = 8`, `h = 2e10`, `u_N = h`, and `u_{N-m} = h + (A_L/2)m - 2E` for `1 <= m < n0`, every exact band inequality `(1/2)A_L m - 2E <= u_{N-m} - u_N <= (3/2)A_L m + 2E` holds at its lower edge, yet `u_{N-1} = h - 3/2 < h = u_N`, so the lower half of `(0.31)` fails at `m = 1`; at `m = n0`, the window bound `u_{N-n0} - h = 2 >= A_L n0/4 = 2` holds. This is not a Smith exact-shooting history and does not refute `R47`; it proves the last-`n0` exception cannot be removed from the band input.

## 4. Reproducibility

The deterministic standard-library check suite has 93 PASS / 0 FAIL and certifies: exact constants and dyadic levels (`C_* = 1708/25`, `q = 3416/3425`, `1 - q = 9/3425`, `3/274 + 1/274 = 2/137`, rational `Psi(13/5000) = 0.014300116441... < 2/137`, exact `delta_9 > x_* > delta_10 > 1/8192 > delta_11`, `Phi_*` root and monotonicity); the refined graph (five-leaf OS base, 11/14-leaf existence bundles, 14 cuts, every leaf load-bearing, earlier 7-leaf bundle insufficient); the abstract PSTS sequence (`15 log 2 > 2/137`, explicit `D_model > 2/137` at small `a`, limit `15 log 2`, positivity); the band-class window witness; and the one-sided/two-sided equivalence on `D >= 0` domains.

## 5. Scope and open items

- **Proved:** finite graph/cut counts; exact threshold ceiling `x_*` for the accepted `Phi_*` certificate; equivalence on `0 < x <= x_*`; dyadic level `j = 10`; one-sided/two-sided collapse on transfer-positive domains; exact constants.
- **Counterexample (abstract classes only):** simple-Perron PSTS sequence with positive finite-cutoff gaps violating the defect bound; band-class sequence violating the lower half of `(0.31)` on the last `n0 - 1` steps.
- **Open:** the actual four-dimensional SU(2) Wilson defect leaf, the `R47` source-reading obligation, `B5_reading`, `B6_reading`, `SMITH_4.5`, `SMITH_5-11`, stress and C14 inputs, frame and sharp-time inputs, all-group lift, existence, mass gap, and Clay. No open leaf is closed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
