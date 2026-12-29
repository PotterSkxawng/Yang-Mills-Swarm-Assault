# this audit - Adversarial/Red-Team 1 (X1), Campaign C16: gauge-invariant operator errata and audit of the gauge-invariant E4 obstruction

## Integrator card

- **Exact claims / labels (scope-marked):**
  1. **C16-L1 erratum E1-RT (`PROVED`, exact rational counterexample; abstract finite `Z_2` gauge model, not Wilson).** The equality `lambda_n(mu) = (M/n^4)(1 - ||Pbar_n||_{L^2_0(mu)})` of the inherited operator report Theorem 1, with `lambda_n` defined as the infimum over bounded **gauge-invariant** `f`, is **false**. Exact counterexample: the 4-edge single-plaquette `Z_2` gauge model (`Omega=F_2^4`, gauge-gradient subspace = even-weight vectors of rank 3, two gauge orbits = plaquette parity `chi`), uniform measure, four singleton blocks (`M=4`, `n^4=1`). Every gauge-invariant function is `a+b chi`; `Pbar chi=0`, so `lambda_1^{gi}=4`. The non-gauge-invariant edge character `f=(-1)^{e_0}` has exact eigen/Rayleigh ratio `1` (`Pbar f=(3/4)f`), and the exact full spectrum is `Pbar chi_S=(4-|S|)/4 chi_S`, so `||Pbar||_{L^2_0}=3/4`, full-space `lambda_all=1 <4=lambda_1^{gi}` (strict gap `3`). The failure is **not** non-preservation of the gauge-invariant subspace: here `Pbar chi=0` preserves it. **Corrected identity (`PROVED`):** `lambda_n^{gi}(mu)=(M/n^4)(1-||Pi_gi Pbar_n Pi_gi|_{H_gi,0}||)`, where `Pi_gi` is the orthogonal projection onto gauge-invariant functions and `H_gi,0` its mean-zero subspace. Along the UV wing the correct equivalence is `(GC*_1) <=> ||Pi_gi Pbar_k Pi_gi|_{H_gi,0}|| = 1-o(n_0^4 2^{-2k})`, not the full-`L^2_0` norm.
  2. **C16-L1 erratum E2-RT (`PROVED`, general operator fact + exact finite check; abstract scope).** The opening premise of the the companion operator-identity lane CLAIM that `P_x` (conditioning on raw exterior links) does not preserve gauge-invariant functions, and that a non-invariance counterexample is the mechanism, is **refuted**: for any gauge-invariant measure `mu` and any gauge transformation `g`, `P_x f(U+g)=P_x f(U)` for every gauge-invariant `f` (change variables `W -> W-g`, use `mu` invariance and `f(W+g)=f(W)`), hence every `P_x`, `Pbar_n` preserves the gauge-invariant subspace. Exact check: on the 2D `2x2 Z_2` torus with plaquette-tilted gauge-invariant measure `rho ∝ 3/1`, `Pbar` maps all 32 gauge-orbit indicator basis functions into gauge-invariant functions (exact spread `0`); the earlier exploratory numerical output had spreads `<=2.2e-16`, i.e. zero. The the inherited operator report identity nevertheless fails by **restriction of the variational set** (S0 exact gap), not by non-invariance.
  3. **C16-L4 / the audited E4 report Theorem 1 audit (`PROVED` survival, with explicit errata; abstract finite `Z_2` gauge-invariant model only).** The gauge-invariant E4 obstruction construction `C=G+pi^{-1}(W)` survives hostile audit: quotient dimensions `D=3L^4+1`, target `N'=3L_0^4+1`, `K'=4L_0^4`, cube weight `d=4n_k^4`; `B(G)=G_0` has rank `L_0^4-1` in general (`15` at `L_0=2`, verified exactly in 4D `L=4`, `M=1024`), with `B(G)=0` the special `L_0=1` surrogate case; coarse product law, gauge-invariant exterior determination at all `1<=n<=n_k`, positive averaged-loop variance, and the analytic Fourier identity `Var(hat g(m))=M nu({m})<=MV` all check. **Erratum E3-RT (`ERRATUM` in the audited check script/report):** the audited `checks.py` S0 implements `E4_ind=12k+logV+2K'-D+5`, omitting the dependent-pair term `K'-L^4`; this is not a valid upper bound for event A4. The audited REPORT line 77 formula with `max(2K'-D+3, K'-L^4+2)` is the correct dominant-term form, is what its quoted `k=12,n_0=2` value `-4721970166102369500983` equals, but `checks.log` prints `E4=-14166703131841592819509`; the strict summed bound is `E4_strict=12k+logV+max(2K'-D+3, K'-L^4+3)=E4_corr+1` (still negative at all sampled points). **Erratum E4-RT (`ERRATUM`/scope correction):** the correct A4 bound is not negative for all Cor.166-legal `n_0` at fixed `k`: at `k=12` legal `n_0<=30`, `E4_strict>0` for `n_0=28,29,30` (max negative `27`); at `k=14`: max negative `55` vs legal max `62`; `k=16`: `111/126`; `k=18`: `222/254`; positive bands lie near maximal legal `n_0≈L_0/2`. The theorem's main quantifier (fixed `n_0>=2`, `k` sufficiently large, e.g. `n_0=2` for all even `k>=12`; all `k=12..60` for `n_0 in {2,3,5,10}`) survives. The sentence "same exact check holds for all legal even `k=12..60`" must be restricted to those `n_0` values (or `n_0/L_0` below the negative-margin threshold). **Erratum E5-RT (minor notation):** the exact finite surrogate uses `K'=6` (as its log/report section 2.5 says), while the general choice at `L_0=1` would be `K'=4L_0^4=4` and the CLAIM says `K'=4`; the `K'=6` surrogate is a separate existence witness, not an instance of the general `K'` formula.
  4. **Inherited C16-L1/L4 constants (`PROVED`/exact checks unless stated; model scope).** Gaussian sharpness `N/(3N-2)` and `N/(2N-1)` with excess `1/[2(2N-1)]` exact; bounded-density `a/b` valid but non-sharp on `N=2` tilted parity where exact `lambda_1=1-eps` (witness `x_1+x_2`, `Var=2(1+eps)`, `E_1=2(1-eps^2)`), and the older `(3-sqrt(1+8eps^2))/2` formula is confirmed wrong (at `eps=1/2` it exceeds `1/2`; already adjudicated as the prior Chief adjudication and still printed in the inherited operator report section 7, not propagated into the audited the audited E4 report); smooth non-Gaussian counterexample survives bounded-test repair `f_2=clip(x_1,-2,2)` (analytic conservative lower `0.890835` at `eps=1/4`); Wilson density gate `6L^4<=S_max<=12L^4` verified by exact quaternion multiplication of constant links `i,j,k,1` giving `S=6L^4`; averaged-loop caps `32*2^-k`, `16*2^-k/2` exact; random-walk `P^2=(1/2)I_4`, `(P^k)_{AB}=0` for `k=1..15` and truncated resolvent entry `0` at `t=1/3` exact.
  5. **Actual 4D SU(2) Wilson status (`OPEN`, unchanged).** No actual-Wilson UV-wing witness, covariance lower bound, or E4 ratio decision is claimed. All new results are finite abstract `Z_2` gauge/probability models, operator identities, or inherited-constant audits. `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, E4 ratio witness for actual Wilson, and the Clay problem remain `OPEN`.
- **Constants:** `M=4`, `n^4=1` (4-edge model); `lambda_gi=4`, `lambda_all=1`, top `||Pbar||=3/4`; `D=3L^4+1`, `N'=3L_0^4+1`, `K'=4L_0^4`, `d=4n_k^4`, `d/M=n_0^4 2^{-2k}`; `E4_corr=12k+logV+max(2K'-D+3,K'-L^4+2)`, `E4_strict=E4_corr+1`; `k=12,n_0=2`: `E4_corr=-4721970166102369500983`, `E4_ind=-14166703131841592819509`; UV-wing `L_k^4/n_k^4=n_0^{-4}2^{2k}`, `c_G=11/(3pi^2)`; `32*2^-k`, `16*2^-k/2`; `N/(3N-2)`, `N/(2N-1)`; `3eps^2+eps^4`.
- **Files:** `audit work directory/CLAIM.md`, `REPORT.md`, `PUBLIC_REPORT.md`, `checks.py`, `checks.log` (**42 PASS / 0 FAIL**, exit 0, pure stdlib), `e4_audit_rerun.log` (replication of audited 101 PASS / 0 FAIL script), scratch `explore_margins.py`, `explore_s1.py`.
- **One-line public summary:** A red-team audit gives an exact finite gauge counterexample to the full-`L^2_0` operator identity for the gauge-invariant resampling constant, corrects the non-invariance premise (projections always preserve gauge invariance), and confirms the gauge-invariant E4 obstruction while fixing its union-bound check-script, dominant-term, and legal-`n_0` scope errata.
- **Opening exploited -> result -> ledger change:** exploited the inherited operator report Theorem 1 gauge-invariant operator identity and the companion operator-identity lane CLAIM opening, plus the audited E4 report gauge-invariant E4 obstruction report/checks and prior red-team baseline red-team baseline -> exact erratum E1 with corrected compression formula, exact erratum E2 on the non-invariance premise, survival of the audited E4 report Theorem 1 with errata E3-E5 and independent `B(G)=G_0` verification, inherited constant audit -> **C16-L1 moves to: operationally corrected gauge-invariant rate identity `||Pi_gi Pbar_k Pi_gi|_{H_gi,0}||=1-o(n_0^4 2^{-2k})` (full-`L^2_0` equality refuted, actual Wilson still `OPEN`); C16-L4 moves to: gauge-invariant E4 obstruction survives as abstract `COUNTEREXAMPLE` with corrected margins, actual-Wilson E4 minimal missing lemma remains `OPEN`.**

---

## 1. C16-L1: exact counterexample to the inherited operator report Theorem 1 and corrected identity

### 1.1 What the inherited operator report Theorem 1 claims

For any finite family of `M` coordinate blocks with normalizing weight `n^4`, `P_x=E_mu[.|F_{V_x^c}]`, `Pbar_n=M^{-1}sum_x P_x`, the inherited operator report Theorem 1 states `E_n(f)=(M/n^4)(<f,f>-<f,Pbar_n f>)`, then sets `lambda_n(mu)=(M/n^4)(1-||Pbar_n||_{L^2_0(mu)})` where `lambda_n` was defined as the infimum over bounded **gauge-invariant** `f`, asserting "Infima over bounded gauge-invariant `f` and over `L^2_0(mu)` coincide." The first identity `(2.1)` is correct for every real `f`; the second equality is false because `L^2_0(mu)` contains non-gauge-invariant functions whose `Pbar_n` Rayleigh quotient can be strictly larger than the gauge-invariant supremum. The proof sentence "centering removes the mean, so the infimum may be taken over bounded gauge-invariant `f`" does not justify removing the gauge-invariance constraint.

### 1.2 Exact counterexample (S0, `PROVED`)

Take the 4-edge single-plaquette `Z_2` gauge model:
- `Omega=F_2^4` (edge bits `e_0,...,e_3` of a 4-cycle; plaquette parity `p(s)=sum_i s_i mod 2`, character `chi(s)=(-1)^{p(s)}`).
- Gauge gradients: vertex transformations generate the even-weight subspace `G={s: p(s)=0}` of dimension `3`; there are two gauge orbits (`p=0`, `p=1`) of size `8`. Gauge-invariant functions are exactly `span{1,chi}`.
- Uniform product measure `mu` on the 16 configurations: gauge-invariant, strictly positive, finite (`beta=0` pure `Z_2` gauge measure on the single-plaquette torus).
- Four singleton blocks `V_i={i}` (`M=4`, each coordinate in one block, `n^4=1`). Then `E_1(f)=4(||f||^2-<f,Pbar_1 f>)`.

Exact computations (`checks.py` S0, all `Fraction`):
- `Pbar chi=0`, so `E_1(chi)=4 Var(chi)=4`, `lambda_1^{gi}=4`. Since GI space is exactly `span{1,chi}`, this is the exact bounded GI infimum.
- On the non-GI edge character `f=(-1)^{e_0}`, `Pbar f=(3/4)f`, `Var(f)=1`, `E_1(f)=1`, ratio `1`.
- More generally, for every character `chi_S` (`S subset {0,1,2,3}`), `Pbar chi_S=(4-|S|)/4 chi_S`; the full `L^2_0` operator norm is `3/4` (at |S|=1), so the full-space infimum is `lambda_all=4(1-3/4)=1`.
- Therefore `lambda_1^{gi}=4 != 1=lambda_all`; strict gap `3`. `Pbar` here maps `chi` to `0`, hence preserves the GI subspace: the failure is restriction of the variational set, not loss of invariance.

### 1.3 Corrected gauge-invariant variational identity (`PROVED`)

Let `H_gi={f in L^2(mu): f gauge-invariant}`, `H_gi,0=H_gi ∩ L^2_0(mu)`, and `Pi_gi` the orthogonal projection onto `H_gi`. For gauge-invariant `mu` and gauge-invariant `f`, each `P_x f` is gauge-invariant (Section 2.1), so `Pbar_n|H_gi` is self-adjoint on `H_gi`; equivalently `Pi_gi Pbar_n Pi_gi = Pbar_n Pi_gi`. For `f in H_gi,0`, `<f,Pbar_n f>=<f,Pi_gi Pbar_n Pi_gi f>`. Hence

`lambda_n^{gi}(mu) := inf_{bounded GI nonconstant f} E_n(f)/Var(f) = (M/n^4)(1 - ||Pi_gi Pbar_n Pi_gi|_{H_gi,0}||)`.

Bounded GI functions are dense in `H_gi,0` in the graph norm of the bounded operator `I-Pi_gi Pbar_n Pi_gi` (standard `L^2` approximation by bounded truncations), so the infimum over bounded GI equals the operator formula. Along the UV wing `M/n^4=L_k^4/n_k^4=n_0^{-4}2^{2k}`, the corrected rate identity is `(GC*_1) <=> ||Pbar_k|_{H_gi,0}|| = 1 - o(n_0^4 2^{-2k})`. This changes no actual-Wilson theorem: actual-Wilson `(GC*_1)` remains `OPEN`.

## 2. C16-L1: correction of the the companion operator-identity lane non-invariance premise

the companion operator-identity lane's CLAIM treats the the inherited operator report equality as unsupported because "`P_x` (conditioning on raw exterior links) does not preserve the gauge-invariant subspace, so `Pbar_n` is not known to have its spectral radius attained on a gauge-invariant function", and proposes an exact finite-gauge counterexample to invariance. That premise is false.

**Lemma (`PROVED`).** If `mu` is invariant under all gauge transformations (affine translations by the gradient subspace) and `f` is gauge-invariant, then every conditional expectation `P_x f = E_mu[f | F_{V_x^c}]` is gauge-invariant.

*Proof.* Write the gauge action additively as `U -> U + g`, `g` a gauge gradient. For a gauge transformation `g`, `P_x f(U+g) = E_mu[f(W) | W_{V_x^c} = U_{V_x^c}+g_{V_x^c}]`. Set `W'=W-g`; invariance of `mu` gives `W' ~ W`, the conditioning event is `W'_{V_x^c}=U_{V_x^c}`, and gauge invariance of `f` gives `f(W)=f(W'+g)=f(W')`. Hence `P_x f(U+g)=E_mu[f(W') | W'_{V_x^c}=U_{V_x^c}]=P_x f(U)`. `square`

Exact check (`checks.py` S1): on the 2D `2x2 Z_2` torus with 32 gauge orbits of size 8 and plaquette-0 tilted gauge-invariant density `rho ∝ 3` if `p_0=0`, `1` if `p_0=1` (`Z=512`, exact mean `E chi_{p0}=1/2`), `Pbar` maps all 32 orbit-indicator basis functions of the gauge-invariant space into gauge-invariant functions (exact orbit spread `0`). The the companion operator-identity lane exploratory numerical script's printed spreads are `<=2.2e-16`, i.e. zero. Thus no non-invariance counterexample exists; the real erratum is the restricted-infimum equality refuted in Section 1, and corrected by the compression identity `Pi_gi Pbar_n Pi_gi`. This strengthens the red-team verdict: the companion operator-identity lane's claimed mechanism fails, while the the inherited operator report identity itself is still false (for the different restriction reason).

## 3. C16-L4: audit of the gauge-invariant E4 obstruction (the audited E4 report)

### 3.1 What survives (`PROVED`, abstract finite `Z_2` model only)

The construction `C=G+pi^{-1}(W)` with `W` a random `K'=4L_0^4`-subspace of `Q=E/G`, `G` fine coboundaries, and `mu=L^{-4}sum_t (T_t)_* Unif(C)` is a sound gauge-invariant, translation-invariant singular model. Audit results (`checks.py` S2 and independent rerun `e4_audit_rerun.log`: 101 PASS / 0 FAIL):

- **Dimensions:** `M=4L^4`, `dim G=L^4-1`, `D=dim Q=3L^4+1`, `N=4L_0^4`, `N'=3L_0^4+1`, `K'=4L_0^4`, `d=4n_k^4`, `d/M=n_0^4 2^{-2k}`; exact.
- **Coarse gauge image:** `B(d alpha)_{z,mu}=alpha(bz)+alpha(bz+b e_mu)` depends only on `alpha` restricted to the coarse sublattice `b Z_L^4`, so `B(G)=G_0` has rank `L_0^4-1` for every `L_0>=1` (`0` at `L_0=1`). Independently verified at `L=4,b=2,L_0=2` (1024 edges): `dim G=255`, `rank B(G)=15=rank G_0`, with exact spans equal, and at `L=2,L_0=1`: `dim G=15`, `rank B(G)=0`. The audited report's quotient target `N'=3L_0^4+1` is correct; its surrogate `B(G)=0` is special to `L_0=1`, not general.
- **Bad events A1-A4:** counting and probability bounds (`Pr[q in W]<=2^{K'-D+1}`, `Pr[ell|_W=0]<=2^{-K'}`, pair-sum independent/dependent decomposition with `dim ker(I-R|Q)<=M/2=2L^4`) are sound. At `k=12,n_0=2` all corrected bounds are negative; gauge-invariant exterior determination at `1<=n<=n_k` follows from A4 plus `U-U' in G`; positivity of `Var(bar W_{j,k})` follows from A3 and the point evaluations at `0,w` with `bar W(0)=1>bar W(w)`; the coarse product law follows from `B(C)=B(G)+B(T_t W)=E_0`.
- **Fourier boundary:** for stationary `g_r` with spectral measure `nu(H)=V`, `c_r=M^{-1/2}conj(chi_m(r))` gives `Var(sum c_r g_r)=M nu({m})<=M V`, with equality for a rank-one pure mode; exact rational `M=4` check gives `Var=4`, constant-correlation uniform weights give `Var=V=1`. The script's floating checks for `M=2,4,8,16` are backed by this exact analytic identity; no overclaim to Wilson.

### 3.2 Erratum E3-RT: E4 check-script vs report formula

The A4 union bound in the audited report is (correctly, before the strict `+1`):

`Pr[A4] <= L^8 V(M,d) (4*2^{2K'-D}+3*2^{K'-L^4}) <= 2^{E4}`, `E4=12k+logV+max(2K'-D+3, K'-L^4+2)`.

Since `L^4=2^{6k}` is vastly larger than `K'=4L_0^4=4*2^{2k}` and `D=3L^4+1`, the dependent-pair term `K'-L^4+2` **dominates** the independent-pair term `2K'-D+3`. The audited `checks.py` S0 instead computes `E4_ind=12k+logV+2K'-D+5` (its comment adds `sum <= 2^{2Kp-D+5}`, treating the smaller term as dominant), so its logged `E4` is not an upper bound on the A4 probability. Exact comparison at `k=12,n_0=2`:
- correct report-form value (matches audited REPORT line 21): `E4_corr=-4721970166102369500983`;
- `checks.py`/`checks.log` value: `E4_ind=-14166703131841592819509` (difference `9444732965739223318526`).

The strict sum of the two display terms uses `max(...)+1`, so `E4_strict=12k+logV+max(2K'-D+3,K'-L^4+3)=E4_corr+1`; at sampled points it remains enormously negative (`E4_strict(k=12,n_0=2)=-4721970166102369500982`). **Repair:** update `checks.py` to the max formula with the strict `+1`; then the report's quoted value is reproduced and all sampled A4 checks remain PASS. The theorem conclusion is unaffected.

### 3.3 Erratum E4-RT: legal-`n_0` domain of A4 negativity

The audited report line 79 says "The same exact check holds for all legal even `k=12..60`"; this is only true for its tested `n_0 in {2,3,5,10}` (or for fixed `n_0` at sufficiently large `k`), not for every `n_0` satisfying the quoted Cor.166 legality `2n_0+4<=L_0`. Scanning all legal `n_0` with the corrected strict bound gives:

| k | L_0 | max legal n_0 | max n_0 with E4_strict<0 | first positive n_0 | positive count |
|---:|---:|---:|---:|---:|---:|
| 12 | 64 | 30 | 27 | 28 | 3 |
| 14 | 128 | 62 | 55 | 56 | 7 |
| 16 | 256 | 126 | 111 | 112 | 15 |
| 18 | 512 | 254 | 222 | 223 | 32 |

At `k=12,n_0=28` (legal: `2*28+4=60<=64`), `E4_strict=+121921449112241176793>0`. The positive band lies near maximal legal `n_0≈L_0/2`; if `n_0` scales proportionally with `L_0` near `1/2`, the A4 union-bound estimate fails at every `k`. The theorem quantifiers as stated in the report's main claim ("Fix even `k>=12` at `n_0=2`; more generally any fixed `n_0>=2` with `k` large enough") survive: for each fixed `n_0`, `n_0/L_0->0` and the bound is negative eventually; for all even `k=12..60` and `n_0=2,3,5,10` the corrected bound is negative (checks S2g), and fixed `n_0=2` is negative for all `k=12..60` (S2j). **Repair:** restrict the sentence to `n_0 in {2,3,5,10}` (or state the explicit `n_0/L_0` threshold); do not cite Cor.166 legality alone as sufficient for the union bound. This is a proof-margin scope correction, not a refutation of the theorem for fixed `n_0`.

### 3.4 Erratum E5-RT: finite-surrogate `K'`

The exact 4D `L=2,b=2,L_0=1` surrogate uses `K'=6` (report section 2.5 and checks header), whereas the CLAIM says `K'=4` and the general formula `K'=4L_0^4` evaluates to `4` at `L_0=1`. The `K'=6` subspace is a legitimate separate finite existence witness (101/0 rerun), not an instance of the general `K'` choice; **repair:** label it `K'=6` in the CLAIM/main claim or restrict the formula statement accordingly.

## 4. C16-L1/L4 inherited constants and source fidelity audit (`PROVED` exact unless stated)

- Gaussian barrier sharpness: `C=I+eps uu^T`, `m/M=1/(1+eps)`; exact ratios `N/(3N-2)` (`m=1,M=3`), `N/(2N-1)` with excess `1/[2(2N-1)]` (`m=1,M=2`) at `N=4,8,16,32,1024` / `4,16,64,256`.
- Bounded-density barrier: `a/b=(1-eps)/(1+eps) <= lambda_1=1-eps` on `N=2` tilted parity; exact witness `f=x_1+x_2` gives `E_1/Var=1-eps` (`Var=3`, `Cov=1/2` at `eps=1/2`), confirming the accepted erratum to `(3-sqrt(1+8eps^2))/2`; the old formula at `eps=1/2` gives `(3-sqrt3)/2>1/2`. The old formula remains in the inherited operator report section 7 text (inherited erratum, already adjudicated the prior Chief adjudication) and is not used in the audited the audited E4 report report.
- Smooth non-Gaussian counterexample bounded repair: `f_2=clip(x_1,-2,2)` is bounded and 1-Lipschitz; at `eps=1/4` the conservative analytic bound `1-2 delta sqrt(1+eps^2)` with `delta^2<=sqrt(3) eps^2 sqrt(2 exp(-1/(2eps^2)))` equals `0.890835`, improved `1+eps^2-2delta sqrt(1+eps^2)=0.953335`, ratio bound `(3eps^2+eps^4)/Var_lb<=0.200775`; survives.
- Wilson density gate: exact quaternion multiplication for constant links `U_0=i sigma_1,U_1=i sigma_2,U_2=i sigma_3,U_3=I` gives `U_p=-I` (term 2) for pairs `(0,1),(0,2),(1,2)` and `U_p=+I` (term 0) for pairs involving 3, so `S=6` per site and `S=6L^4` total; `0<=S<=12L^4` and `exp(-12 beta L^4)<=a/b<=exp(-6 beta L^4)`; along the UV wing `12(k+2)2^{6k}` dominates `2k log 2` by an enormous margin (`k=12`: `7.9e23` vs `16.6`). Gate vacuity confirmed.
- Winding caps: `Var(bar W_0)<=8n_0^2 2^{-k}`, `Var(bar W_1)<=8n_0 2^{-k/2}`; at `n_0=2` exact `32*2^{-k}`, `16*2^{-k/2}` (all `k=12,20,40` exact).
- Random-walk cancellation: `P` symmetric with `P^2=(1/2)I_4`, `(P^k)_{AB}=0` for `k=1..15`, truncated resolvent entry at `t=1/3` equals `0`; confirms no termwise-positive random-walk lower bound.
- Source fidelity/circularity: the audited the audited E4 report report explicitly labels its new theorem and surrogate as abstract finite `Z_2` models and does not promote them to actual Wilson; it uses only the valid identity `(2.1)` from the inherited operator report, not the false full-`L^2_0` equality; quoted Cor.166 enters only `PROVED-CONDITIONAL` inherited lines, not the abstract unconditional obstruction proof. No new actual-Wilson proof or counterexample is present.

## 5. Ledger status change

| Item | Before (launch) | After this audit red-team audit |
|---|---|---|
| C16-L1 | OPEN; the inherited operator report operator identity / the companion operator-identity lane opening unrefuted | Operator identity `lambda_n^{gi}=(M/n^4)(1-||Pbar_n||_{L^2_0})` **REFUTED** by exact finite gauge counterexample (`lambda_gi=4 vs lambda_all=1`); corrected compression identity `||Pi_gi Pbar_n Pi_gi|_{H_gi,0}||`; non-invariance premise of the companion operator-identity lane **REFUTED** (projections always preserve GI); inherited barriers/constants survive; actual-Wilson UV-wing witness remains **OPEN**. |
| C16-L4 | OPEN; the audited E4 report gauge-invariant E4 obstruction claimed | the audited E4 report Theorem 1 **SURVIVES** with errata E3-E5: check-script E4 formula mismatch, strict `+1`, legal-`n_0` scope restriction, surrogate `K'=6`; `B(G)=G_0` rank `L_0^4-1` independently verified; Fourier boundary and line-locked sub-lanes survive; actual-Wilson E4 ratio witness remains **OPEN**. |

**Exact labels.** S0 exact counterexample and corrected compression identity: `PROVED` (finite abstract `Z_2` gauge model / all finite measures). S1 preservation lemma and exact finite check: `PROVED` (abstract finite model). S2 union-bound audit and `B(G)` rank/identity checks: `PROVED` exact arithmetic/combinatorics; errata E3-E5 are `ERRATUM`/scope corrections; the audited Theorem 1 remains `PROVED` as an abstract finite `Z_2` model. Inherited Gaussian/bounded-density/smooth/Wilson gate/winding/random-walk constants: `PROVED`/exact or inherited as stated. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, E4 ratio witness: `OPEN`; Clay problem: `OPEN`.

## 6. Reproducibility

- `cd audit work directory && python3 checks.py > checks.log 2>&1; echo $?` -> exit `0`, `SUMMARY: PASS=42 FAIL=0`.
- `cd audited E4 report directory && python3 checks.py` rerun logged in `e4_audit_rerun.log`: `SUMMARY: PASS=101 FAIL=0`.
- No shared files, `the public repository`, git, or `wave_integrator.py` touched; writes confined to `audit work directory/` plus the public submission inbox.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
