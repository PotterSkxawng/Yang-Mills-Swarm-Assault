# Red-Team Audit: Tensor-Network Cut Bounds and a Finite-Lattice Single-Plaquette Expectation Identity

**Scope.** Independent exact audit of two campaigns of alternate-framework attacks on 4D SU(2) Wilson lattice gauge theory: (i) boundary-kernel tensor-network cut-rank and Hilbert-Schmidt approximation bounds, and (ii) the constructive Osterwalder-Schrader/AQFT route and its finite-lattice character identities. **Actual 4D SU(2) Wilson existence, continuum limit, mass gap, uniqueness and the Clay problem remain OPEN.** All audited results are exact representation theory, formal weak-coupling series, finite-lattice strong-coupling computations, or model/method-class no-gos.

## 1. Tensor-network cut-rank and approximation-error bounds survive

With normalized Haar measure on SU(2), characters `chi_n` (`n=2j`, `chi_n(I)=d_n=n+1`) are orthonormal: `int chi_n chi_m dg = delta_nm`. Exact integration of the trigonometric characters confirms this (no factor `d_n`). For a normalized gauge-invariant class density `W(V)=sum_{n>=0} b_n chi_n(V)`, the character moment is `b_n=int W chi_n=m_n`. This corrects the earlier false normalization `int chi_n chi_m=d_n delta_nm` / `m_n=d_n b_n`.

For the one-step blocked coarse-plaquette marginal, the inherited leading weak-coupling expansion is `b_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/[n!((n+1)!)^3]=(n+1)/((n+1)!)^4`, with `c_0=1`, `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`.

For the boundary kernel `K_W(U_1,...,U_4)=W(U_1U_2U_3^{-1}U_4^{-1})`:

- Across every `1|3` and every contiguous `2|2` bipartition, the level-`n` block has rank `d_n^2=(n+1)^2` and all singular values `1/d_n`; hence `K_W` has singular values `|b_n|/d_n` with multiplicity `d_n^2`.
- Across the alternating `2|2` bipartition `{U_1,U_3}|{U_2,U_4}`, the level-`n` block has rank `d_n^4` and all singular values `1/d_n^2`; hence `K_W` has singular values `|b_n|/d_n^2` with multiplicity `d_n^4`.

The independent audit recomputes exact ranks for contiguous cuts (`d<=4`), alternating cuts (`d<=3`, rank `81` at `d=3`), Gram matrices `M^T M=(1/d^2)I` and `(1/d^4)I`, and the index-map bijection for the alternating cut through `d=4` (256 modes). Consequently matching the leading character coefficients of levels `0..N` forces cut dimension at least

`S_N = sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6`

across contiguous/`1|3` cuts, and at least

`Q_N = sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3(N+1)^2+3(N+1)-1)/30`

across the alternating cut. A single uniform cut bound across all bipartitions must therefore satisfy `D>=Q_N` (`Q_N>S_N` for `N>=1`). First values: `S_0..S_10 = 1,5,14,30,55,91,140,204,285,385,506`; `Q_0..Q_10 = 1,17,98,354,979,2275,4676,8772,15333,25333,39974`. The bounds are sharp, attained by the character truncation `sum_{n<=N} b_n chi_n`. In particular `Q_1=17` vs `S_1=5`, and `Q_2=98` vs `S_2=14`; a constant-list typo `S_14` in the target report should read `S_2=14`.

For any rank-`<=D` boundary kernel `K~`, the Eckart-Young-Mirsky theorem gives `||K_W-K~||_HS^2 >= sum_{j>D} sigma_j(K_W)^2`, with equality for spectral truncation. When singular values are level-ordered, for the alternating cut with `Q_{N-1}<=D<Q_N`, the squared tail is `(Q_N-D)(|b_N|/d_N^2)^2 + sum_{n>N}|b_n|^2`; for the contiguous cut with `S_{N-1}<=D<S_N`, it is `(S_N-D)(|b_N|/d_N)^2 + sum_{n>N}|b_n|^2`. Under the inherited leading-weight expansion, for fixed `D` as `t->0+`,

`E_D^{alt}(t) = sqrt(Q_N-D) * t^{4N}/[(N+1)((N+1)!)^4] * (1+o(1))`,

and contiguously `E_D^{contig}(t)=sqrt(S_N-D)*t^{4N}/((N+1)!)^4*(1+o(1))`. At `D=5`, the alternating squared error leads `12*(1/32)^2 t^8=(3/256)t^8`, while the contiguous error leads `9*(1/1296)^2 t^16=(1/186624)t^16`. The inherited all-`N` cumulants were independently recomputed exactly: `mu_1..mu_6=1/8,-19/3456,31/82944,-43339/1492992000,215857/89579520000,-1106586611/5309413982208000`; `mu_n!=0` with alternating sign `(-1)^{n+1}` was checked through `n=60`; the truncated-exponential identity `[z^{N+1}]exp(sum_{j<=N}mu_j z^j)=c_{N+1}-mu_{N+1}` was checked through `N=25`.

**Precision notes (result survives).** (a) Matching through the first nonzero term is weaker than matching all coefficients modulo `t^{4N+2}`; the rank bound is cleanly stated over the formal Laurent series field `C((t))` (or applied to the class projection of a non-class kernel), where the block-diagonal flattening has rank at least `S_N` or `Q_N` and a cut of dimension `D_B` has rank at most `D_B`. (b) The exact tail formula requires level ordering, which holds for sufficiently small `t>0` for the weak-coupling marginal; its small-`t` law is conditional on the inherited leading-weight expansion. (c) The companion check script verifies definitions and model matrices with exact rational arithmetic; the Schur normalization, geometric leading-weight reduction and full infinite-tail identities are not independently proved by that script, though the audit here closes the normalization gap and the concrete rank/error checks. (d) The Hilbert-Schmidt lower bound is a one-step boundary-kernel lower bound, not a pointwise, volume-uniform or accumulated-RG-error estimate; a finite-`D` network may still have small error in a chosen observable. The remaining open leaf is the uniform truncation-tail/terminal-landing lemma; actual 4D SU(2) Wilson remains open.

## 2. Substantive erratum: single-plaquette expectation is not exact on interacting finite lattices

The constructive-route report claims that character orthogonality gives the exact single-plaquette Wilson loop expectation on **any** finite lattice ("the plaquette variable is Haar-marginalized"), `⟨W_{1×1}⟩_beta = t_{1/2}(beta)`, with variance `1+t_1-t_{1/2}^2`. The premise is false on any multi-plaquette lattice: plaquette variables share links and are coupled.

**Exact counterexample on the 4D periodic torus `(Z/2Z)^4`.** Write the normalized single-plaquette weight as `w_beta(U)=sum_{n>=0} t_n chi_n(U)` with `t_0=1` and `t_n=(I_n-I_{n+2})/(2I_1/beta)=(n+1)I_{n+1}/I_1`. Exact series give

`t_{1/2}=beta/2 - beta^3/48 + beta^5/768 - beta^7/11520 + ...`,

`t_1(spin 1)=beta^2/8 - beta^4/128 + beta^6/1920 + ...`,

and `1+t_1-t_{1/2}^2 = 1 - beta^2/8 + 5beta^4/384 + ...` as one-plaquette-model data.

On the 4D torus `(Z/2)^4` (96 plaquettes, each link shared by 6 plaquettes), expand `Z=int prod_p w(U_p)` and `N=int chi_1(U_p0) prod_p w(U_p)` over independent link Haar measures. A link occurring in exactly one nontrivial face contributes `int D^r(U)dU=0`; hence every link in the union of nontrivial faces must occur in at least two faces. Exact enumeration shows:

- Among subsets of 1, 2 or 3 extra plaquettes adjoining `p0`, exactly **one** covers every link of `p0` at least twice: the other three plaquettes of the coplanar `2×2` torus in the same coordinate plane. There is **no** nonempty 2-cover of 1, 2 or 3 plaquettes anywhere on the torus, so `Z=1+O(beta^4)`.
- The leading numerator terms through order `beta^3` are `t_1` (from the `p0` factor in representation 1 contracting with external `chi_1` to `chi_0`) and `t_1^3/16` (from the unique coplanar plane; its exact SU(2) surface integral is `d_1^{V-E}=2^{4-8}=1/16`). No other term contributes at order `<=3`.

Therefore

`⟨W_{1×1}⟩_beta = N/Z = t_{1/2} + (1/16)t_{1/2}^3 + O(beta^4) = beta/2 - (5/384)beta^3 + O(beta^4)`,

whereas `t_{1/2}(beta)=beta/2-(1/48)beta^3+O(beta^5)`. The difference is

`⟨W_{1×1}⟩_beta - t_{1/2}(beta) = (1/128)beta^3 + O(beta^4) != 0`.

The same failure appears on the 2D periodic `2×2` torus, where exact character-fusion summation gives `⟨chi_1(U_p0)⟩ = beta/2 - 5beta^3/384 - beta^5/1536 + ...` and `Z=1+beta^4/256+...`, again differing from `t_{1/2}` first at `beta^3` by `+1/128`.

**Corrected statement.** `t_{1/2}(beta)` is the exact normalized fundamental character coefficient of the one-plaquette model and the leading strong-coupling coefficient of the actual finite-lattice single-plaquette expectation; it is not exact on a multi-plaquette finite lattice. The variance formula is likewise a one-plaquette-model identity. What survives as actual finite-lattice statements: the one-plaquette character series identities (as coefficients of the single-plaquette model) and the exact center-twist 1-form symmetry, verified by parity enumeration: multiplying links crossing a seam by `-I` leaves every plaquette holonomy unchanged and gives `(-1)^{winding}` to a Wilson loop, so `⟨W_gamma⟩=0` for loops with odd winding.

## 3. Constructive route: corrected UCE statement and surviving shortcut no-gos

- **Free-Maxwell model.** The 4D lattice free-Maxwell Gaussian theory is reflection-positive and has exact minimum spatial symbol `m_sp,min=4 sin^2(pi/L)=2(1-cos(2pi/L))` (values `3,2,1` at `L=3,4,6`), with transfer-matrix energy `omega_L=2 asinh(sin(pi/L))->0`. It has no mass gap and refutes only the abstract implication `reflection positivity + (E0)-(E3) + locality + gauge invariance + Gaussianity => mass gap`; this is not an SU(2) Wilson statement. Survives.
- **Analyticity radius.** The normalized fundamental coefficient `t_{1/2}(beta)=2I_2(beta)/I_1(beta)` has genuine poles at `beta=±i j_{1,1}`, where `3.8317059<j_{1,1}<3.8317060<4` (exact alternating-series bracket; `J_0<0` there makes `J_2=-J_0>0`). Thus any method whose only control is the convergent expansion of `t_{1/2}` around `beta=0` cannot reach the `beta->infinity` continuum window. Wording corrections: the unnormalized partition function `2I_1(beta)/beta` is entire and `t_0=1` is constant, so "every Taylor/strong-coupling/Mayer expansion" and "every `t_j` has poles" are too broad; only the `t_{1/2}` radius is proved and is sufficient for this method no-go. Survives in corrected scope.
- **UCE algebra and scope.** The report's printed physical-mass ratio `m_Lambda(beta)/a(beta)^{-1}` equals `m_Lambda(beta)a(beta)`, not the physical mass `a(beta)^{-1}m_Lambda(beta)`; the correct condition is `a(beta)^{-1}m_Lambda(beta) >= m_*>0` (equivalently `m_Lambda(beta)/a(beta) >= m_*`). The statement that the OS/AQFT route "closes iff UCE holds" or that every proof "must establish at least as strong as UCE" is not proved; what is established is the sufficiency reduction: finite-lattice reflection positivity/transfer matrix/character data plus the UCE package (uniform UV-OS tightness and nonzero OS subsequential limit, uniform physical mass gap and clustering, nontriviality/uniqueness) imply a continuum Wightman theory with mass gap. UCE is the named open terminal leaf. Actual 4D SU(2) Wilson existence, continuum limit, gauge-invariant mass gap, uniqueness and Clay remain open.

## 4. Verification summary

A companion pure-Python exact-rational script (`W40_C19_redteam_audit.py`) performs 47 deterministic checks (no file reads, no network) covering:

- exact Haar character orthogonality and `chi_n(I)=n+1` via Chebyshev/trigonometric polynomials;
- exact contiguous and alternating block ranks/Gram matrices (`d<=4`, alternating `d<=3` rank 81), level sums and thresholds;
- exact cumulants `mu_1..mu_6`, nonvanishing/sign through `n=60`, truncated-exponential mismatch identity through `N=25`, and the zero-tail ratio bounds;
- exact Bessel/power-series coefficients `t_n`, the 4D torus `(Z/2)^4` 2-cover enumeration, the `beta^3` coefficient `-5/384` versus `-1/48`, the 2D `2×2` torus exact series difference `+1/128`;
- free-Maxwell exact symbol values, exact `j_{1,1}` bracket and `J_0` sign, center-twist parity on `L=2,3` tori, and the UCE ratio check.

Result: **47 PASS / 0 FAIL** (`W40_C19_redteam_audit.log`). The target tensor-network certificate reruns **46 PASS / 0 FAIL**, the inherited cumulant certificate **24 PASS / 0 FAIL**, and the constructive-route certificate **41 PASS / 0 FAIL** (the last does not test the finite-lattice expectation identity on a multi-plaquette lattice; the counterexample above closes that gap). **Labels:** tensor-network cut-rank/singular-value/Eckart-Young statements `PROVED` (unconditional representation theory; actual blocked-marginal application conditional on the inherited leading-weight expansion); single-plaquette finite-lattice expectation identity `COUNTEREXAMPLE`/erratum; one-plaquette series and center-twist symmetry `PROVED`; free-Maxwell and corrected analyticity-radius shortcut no-gos `PROVED` model/method class; OS/AQFT reduction `PROVED-CONDITIONAL` sufficiency only; UCE and actual 4D SU(2) Wilson / Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
