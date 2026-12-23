# Opening 31 scout: weighted dilation defect, log loss, endpoint saturation and UPT state (final)

**Slot:** report (S Scout, Opening 31) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, with `QUOTE`/`ERRATUM` as ancillary flags. Everything about actual 4D SU(2) Wilson remains **OPEN**; abstract positive-partition, Gaussian, first-order, 1D/2D, and toy computations are explicitly **not** claims about the actual 4D Wilson measure. No breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Opening 31's verified internal core is the exact dilation-defect algebra, not an actual-Wilson estimate.** Let `T F(S)=16F(S)-F(2S)`. The verified results (report/247/248/249/250/252/251, independently rechecked here) are:
   - `T` is bijective on weighted spaces `X_p` (`p<4`) with exact norms `||T||=16+2^p`, `||T^{-1}||=1/(16-2^p)`; `p=4` is the unique resonance (`ker T` contains `cS^4`, range obstruction, inverse series grows linearly);
   - under canonical thermodynamic subtraction `G_r=log Z_r-F_rS^4=o(S^4)`, the residual bound `(R_p)` and defect-difference bound `(R_p^D)` are equivalent for `p<4`, with exact constants `16+2^p` and `1/(16-2^p)`;
   - exact-orbit cancellation (`Z_N=Q_{N,K}^{S^4}Z_K`) gives `rho^can=0` and `D_N=D_K`; conversely defect equality at all sides plus thermodynamic limits already forces `rho^can=0`; bare tuned Wilson pairs are **not** on an exact orbit (`W_{N,K}` generically nonzero);
   - standalone `(R_4)` at the endpoint `s=s_max(4)` does **not** force defect decay (canonical positive tower of report with unit defect); closure needs either the strict-contraction `H_vol^pure` margin (report, threshold `s<=s_max(p)` for `p>0`, all `s` for `p=0`) or a positive logarithmic gain;
   - local first-order/gauge coexistence models saturate `p=4` and violate every `p<4` (response `log cosh 1-1=-0.5662191695...`), so positivity/reflection-positivity/locality/exact-RG-compatibility cannot yield any `p<4` bound; an IR/unique-phase input is indispensable.
2. **The general weight criterion `K(w)<∞` (report) is correct with report's repairs and was not public.** `report` is only in `integration/rejected/` (its `error.txt` cites an unrelated low-dimensional overlap) and `research/` has no `report` file. Its Theorem 1 is independently rechecked here and completed by the report red-team: for `X_w` with `||F||_w=sup_S|F(S)|/w(S)`, `T` is bijective **iff** `K(w)=sup_S (1/16)sum_{i>=0} w(2^iS)/(16^i w(S))<∞`, with exact inverse norm `K(w)`; `T` is injective iff `inf_{j>=0} w(2^jS)/16^j=0` on every doubling orbit; if injective and `K(w)=∞`, `T` is not surjective. report also corrects report's `p>4` claim: monomial `T:X_p->X_p` for `p>4` is surjective (forward solution; quotient norm `<=1/(2^p-16)`) and non-injective (kernel contains `S^4`; on a general doubling-closed side class `ker T={F(2S)=16F(S)}={S^4 phi(log_2 S)}` with bounded 1-periodic `phi`, report erratum, while on a single dyadic orbit it is `span{S^4}`), while `p=4` is the unique non-surjective monomial case. This is a genuine strengthening of the monomial `p<4` theorem and should be public with credit to report and report. report/276/277/278 also independently give the q-general (`q>1`) version, the tail-domination characterization `K(w)<inf` iff `w_{j+m}<=C rho^m w_j` for all `j,m` for some `C<inf, rho<16` (so `union_{K<inf} X_w = union_{p<4} X_p`), and the exact one-log-loss operator norm `zeta(b)/16` for `w^{(b)}_j=16^j/(j+1)^b`, `b>1`.
3. **New scout exact result - curved-log weight boundary (`PROVED`, §3.1).** For `w_{a,c}(S)=S^4 2^{-c(log_2 S)^a}` (`S>=1`, `c>0`):
   - if `a>=1`, `K(w_{a,c})<inf` (hence `T` bijective); for `a>1`, `w_{a,c}=o(S^p)` for **every** `p<4` (super-polynomially sub-quartic), yet inversion holds with exact norm `K(w_{a,c})`;
   - if `0<a<1`, every pointwise sum `K_S(w_{a,c})<inf` but `K(w_{a,c})=inf` (`K_S>= (floor(S^{1-a})) const -> inf`); `T` is injective not surjective, and `G=w_{a,c}` has the pointwise solution `F(S)=w(S)K_S(w)` outside `X_w`;
   - if `a=0`, `w` is a positive multiple of `S^4` and `K=inf`.
   Thus `w=o(S^4)` is strictly weaker than `K(w)<inf` (report's tail criterion shows every `K(w)<inf` weight is dominated by some sub-quartic geometric weight `rho^j`, `rho<16`, equivalently by some `S^p` with `p<4`, so `union_{K(w)<inf} X_w = union_{p<4} X_p`; the curved-log example shows an individual `K(w)<inf` weight can also be `o(S^p)` for every fixed `p<4` as `S->inf`, while `S^4/(log S)^alpha` is above all such `S^p` and is not dominated by any, consistent with `K=inf`). The local-ratio test `M(w)=sup_S w(2S)/w(S)<16` is sufficient but not necessary (report exact example `w_0=1`, `w_j=16^j*2*2^{-(j-1)^2}` has `M=32>16`, `K<=5/16<inf`). For `a>1`, weighted transfer on `S_K=L^{(s-1)K}` works for **every** `s in R` because `w_{a,c}(S_K)x_K -> 0` super-polynomially; so `p=0` is unique only among monomial powers, not among `K(w)<inf` weights.
4. **New scout exact result - regularly varying index-4 weights and log-loss bookkeeping (`PROVED`, §3).** Every positive regularly varying weight `w(S)=S^4 L(log_2 S)` (any real index `rho`, including all slowly varying `L`) has `K(w)=inf`. For `rho<-1`, the inverse series of `G=w` converges pointwise to `F(S)~(S^4/16) log_2(S) L(log_2 S)/(-rho-1)`, which is `~ (const * log_2 S) w(S)` and lies outside `X_w`; for `-1<=rho<0` the series diverges while `w=o(S^4)`; for `rho>=0`, `w` is not `o(S^4)` and `K(w)=inf`; the kernel contains `S^4` on a general side class (orbitwise `span{S^4}`), and for monomial `w=S^p` with `p>4`, `G=w` actually has the explicit preimage `F=-w/(2^p-16) in X_w` (T surjective non-injective, report; so report's blanket sentence that `K=inf` always makes `G=w` have no preimage must be read with this exception). In particular a global defect bound `C w_alpha(S)`, `w_alpha=S^4/(1+log_2 S)^alpha`, yields at best residual weight `w_{alpha-1}` (one log lost) for `alpha>1` and no residual bound for `0<alpha<=1`; however the critical-line transfer `s=s_max(4)` closes with **any** `alpha>0` because transfer evaluates the defect bound directly at `S_K`, without inversion. This resolves the apparent tension between report's log-loss theorem and its critical-line log closure.
5. **Errata carried forward.**
   - report's BUG-4 is correct: report's claimed “defect-level transfer constant improvement” `(16+2^p)/(16-2^p) C_p^D` (`17/15` for `p=0`, `3` for `p=3`) is **not** an improvement; from `(R_p^D)` evaluated at `S_K` the direct constant is `1*C_p^D`. The inversion bound `C_p^D/(16-2^p)` is a **residual-level** constant. Do not cite `17/15` or `3` as defect-level transfer gains.
   - report's BUG-1/2/3 (`P0_SMITH` Remark 3.1 `p<1`, exact-RG compatibility of the abstract tower, canonical `p<4` converse) remain applicable to any reuse of `P0_SMITH`; the corrected canonical equivalence is the one in §1.
   - report's repairs to report are integrated here: `p>4` monomial surjectivity (not non-surjective); the critical positive tower must be extended to full dyadic rays `{2^j 3^{19m}:j<=0}` to satisfy `D_N in {0,1}` (the report single-side tower has `D_N(3^{19m}/2)=-1/16`); the formal `K_eta=3,6,9,14` values at continuous `S_K` are non-integral torus sides and the first admissible integral thresholds are `K=10,20,30,40` for `p=1,2,3,4`.
   - report/276/277/278/280 additionally: report tail-domination iff and `M(w)<16` non-necessity; report kernel erratum (`ker T` on general side classes is log-periodic quartic, not `span{S^4}`) and exact `q`-general constants; report exact log-loss norm `zeta(b)/16` for `X_{w^{(b)}}->X_{w^{(b-1)}}` (`b>1`), `b=1` harmonic endpoint, positive log-resonance tower; report slowly-varying stability below `p=4` and endpoint dichotomy. These agree with and extend report; none supplies an actual-Wilson input.
6. **Actual-Wilson status: OPEN.** No actual 4D SU(2) Wilson defect/residual bound of any `K(w)<inf` weighted form (including `p<4` or log-gain) is known; Smith Prop. 4.32(d)/Bałaban constants are volume-exponential (`C_B(S,h)>=C(A0+2)(1+16S^4)e^{32E_*S^4}`), which beats every `w(S_K)` and every `L^{-gamma K}`. Fixed-box seed `E`, terminal landing `(CB0)/(CB1)`, `(UPT)/(UCA)/(CF)`, and mass gap are all OPEN. No breakthrough and no breakthrough claim is made.

---

## 1. Verified state map for Opening 31

### 1.1 Exact dilation-defect algebra (`PROVED`)

For fixed cutoffs `N>=K`, define
`D_r(S)=16 log Z_r(S)-log Z_r(2S)`, `T F(S)=16F(S)-F(2S)`, and `rho_{N,K}(S)=log I_N(S)-log I_K(S)-c_{N,K}S^4` for side-independent `c_{N,K}`. Then exactly
`D_N(S)-D_K(S)=T rho_{N,K}(S)=16 rho(S)-rho(2S)`.
On a dyadic orbit, `T F=0` iff `F(S)=cS^4`; on all of `(0,inf)` the kernel is `F(S)=S^4 phi(log_2 S)` with `phi` 1-periodic (report Lemma 2), so thermodynamic normalization (`rho^can=o(S^4)`) is essential to remove orbit-dependent quartic constants.

Assume the fixed-cutoff thermodynamic pressures `F_r=lim_{S->inf} S^{-4} log Z_r(S)` exist and set `G_r=log Z_r-F_rS^4=o(S^4)`, `rho^can_{N,K}=G_N-G_K`. Then:
- `D_N-D_K=T rho^can` on every side class closed under `S->2S`;
- if `|D_N(S)-D_K(S)|<=C_p^D S^p x_K` for all `S` and `p<4`, then
  `rho^can_{N,K}(S)=sum_{i>=0} 16^{-(i+1)}(D_N-D_K)(2^iS)`, `|rho^can(S)|<= C_p^D/(16-2^p) S^p x_K` (`1/15,1/14,1/12,1/8` for `p=0,1,2,3`);
- conversely residual bound `C_p S^p x_K` gives defect bound `(16+2^p)C_p S^p x_K` (`17,18,20,24` for `p=0..4`);
- both constants are sharp in the weighted sup norm (alternating extremal sequence for `16+2^p`; `rho=S^p` for `1/(16-2^p)`);
- if `D_N=D_K` for all `S` and pressures exist, then `rho^can=0` (defect equality at all sides plus TL is enough; full partition identity `Z_N=Q_{N,K}^{S^4}Z_K` is sufficient but not necessary);
- exact orbit `Z_N=Q_{N,K}^{S^4}Z_K` implies `rho^can=0`, `D_N=D_K`, `(R_0)` with `C_0=0`; the converse holds under TL for the same `Q`, but gives no bound on `D_K` itself (e.g. critical 1D Ising `D=log 2`).

At `p=4`: `T(S^4)=0`, `T(S^4 log_2 S)=-16S^4`; the inverse series `sum_i 16^{-(i+1)}g(2^iS)` for `g=S^4` has partial sums `J/16` (linear divergence); `rho_j=16^j/j` is canonical `o(S^4)`, satisfies `T rho_j=16^{j+1}/(j(j+1))=O(S^4)` (with `C=8` on `S_j=2^j`), but violates every `(R_p)`, `p<4`. Finite-window matrix `T_J` has determinant `16^{J+1}` and inverse entries `16^{-(l-j+1)}` for `l>=j`, row sums `(1-(2^p/16)^L)/(16-2^p)` for `p<4` and `L/16` at `p=4`.

### 1.2 General weight criterion `K(w)<inf` (`PROVED`; report, rechecked here)

Let `S` be a side class closed under `S->2S`, `w:S->(0,inf)`, `X_w={F: sup_S |F(S)|/w(S)<inf}`, and
`K_S(w)=(1/16) sum_{i>=0} w(2^iS)/(16^i w(S))`, `K(w)=sup_S K_S(w) in (0,inf]`.

> **Theorem (report Theorem 1, independently rechecked).** (a) If `K(w)<inf`, then `T:X_w->X_w` is bijective with exact inverse `(T^{-1}G)(S)=sum_{i>=0}16^{-(i+1)}G(2^iS)` and exact norms `||T||=sup_S(16+w(2S)/w(S))`, `||T^{-1}||=K(w)`. In particular `w(2^jS)/16^j -> 0` along every orbit (proof: terms of `K(w)` summable), so `w=o(S^4)` and `T` is injective.
> (b) If `w=o(S^4)` and `K(w)=inf`, then `T` is injective but not surjective. For `G=w in X_w` there is no preimage in `X_w`: if some `K_S(w)=inf` the inverse series diverges at `S`; if all `K_S(w)<inf` but `sup_S K_S(w)=inf`, the pointwise limit `F(S)=w(S)K_S(w)` solves `TF=w` but is not in `X_w`.

Proof structure (rechecked): the algebraic identity `16 K_S(w)=1+ (w(2S)/(16w(S)))*16K_{2S}(w)` gives `16F(S)-F(2S)=G(S)`; injectivity uses `F(2^jS)=16^jF(S)` and `w(2^jS)/16^j->0`; non-surjectivity uses the boundary term `16^{-N}F(2^NS)->0` forced by `F in X_w` and `w=o(S^4)`, so any solution equals the divergent/out-of-space limit.

Specializations: `w_p(S)=S^p` gives `K(w_p)=1/(16-2^p)` for `p<4` and `K(w_p)=∞` for `p>=4`; at `p>=4` the kernel contains `S^4` (orbitwise `span{S^4}`; on a general doubling-closed side class `ker T={F(2S)=16F(S)}={S^4 phi(log_2 S)}` with `phi` 1-periodic, report erratum, not `span{S^4}`). For `p=4` the range obstruction `g=S^4` is explicit (non-injective and non-surjective); for `p>4`, report shows `T:X_p->X_p` is **surjective and non-injective** with forward solution `F_j=-sum_{l<j}16^{j-1-l}G_l` and quotient norm `<=1/(2^p-16)` (sharp), correcting report's blanket "not surjective for `p>=4`". Combined with report's argument, `T` is bijective on `X_w` **iff** `K(w)<∞`; injective iff `inf_{j>=0}w(2^jS)/16^j=0` on every orbit; if injective with `K(w)=∞`, `T` is not surjective. report's tail-sum criterion: `K(w)<∞` iff `w_{j+m}<=C rho^m w_j` for all `j,m>=0` for some `C<∞`, `rho<16` (so `union_{K(w)<∞}X_w=union_{p<4}X_p`); the local-ratio test `M(w)=sup_S w(2S)/w(S)<16` is sufficient (`K(w)<=1/(16-M)` if `M<16`) but not necessary (`M` can exceed `16` with `K(w)<∞`, e.g. `w_0=1`, `w_j=16^j*2*2^{-(j-1)^2}` has `M=32`, `K<=5/16`). Every positive `w(S)=S^4 L(log_2 S)` with `L(t+1)/L(t)->1` has `K(w)=∞` because each fixed-`i` term tends to `1`.

### 1.3 Endpoint closure, saturation, and coexistence (`PROVED`/`COUNTEREXAMPLE`/`PROVED-CONDITIONAL`)

- **Strict-contraction endpoint closure (report Lemma 2.1, `PROVED`).** Under `H_vol^pure(a,upsilon;p)` with strict contraction `eps(rho)<1`, pick `rho'<rho` close enough that `eps(rho')<1`; then `x_K<=A_0(rho') rho'^K` and `|D_N^{(q)}(S_K)-D_K^{(q)}(S_K)| <= (q^4+q^p)C_norm A_0(rho') L^{-Gamma_p(s)K}(rho'/rho)^K`. Thus the critical line `s=s_max(p):=1+(a-upsilon)/p` closes for `p>0` with rate `(rho'/rho)^K`; for `p=0` all `s` close at rate `rho'^K`. Earlier strict thresholds `s<s_max(p)` are superseded.
- **Sharpness above the endpoint (report §2.3, `PROVED` algebra / abstract `COUNTEREXAMPLE`).** For every `p in (0,4]`, `s>s_max(p)`, and `q,L` suitable, an explicit positive family satisfies `H_vol^pure` with `eps<1`, `D_N in [0,1]`, and unit defect `|D_N(S_K)-D_K(S_K)|=1` for all `N>=K+1`.
- **Plain `(R_4)` at the endpoint does not close it (report §4.1 as repaired by report, `PROVED`/`COUNTEREXAMPLE` canonical positive tower).** At `L=3,a=2,upsilon=1/10`, `s_max(4)=59/40`, `gamma=19/10`, sides `S_K=3^{19t}` at `K=40t` have `S_K^4 x_K=1`. On the pairwise disjoint dyadic orbits `O_m={2^j 3^{19m}:j in Z}` (`m>=0`), set `log Z_N(S)=log I_N(S)=(1/16)16^j` for `S=2^j 3^{19m}` with `j<=0` and `40m<N`, and `0` otherwise (`F_r=0`). Then `Z_N>0`, `G_N=o(S^4)`, `D_N(2^j 3^{19m}) in {0,1}` (equals `1` iff `j=0,40m<N`; so `D_N in [0,1]` globally), `(R_4)` with exact constant `C=1/16`, `(R_4^D)` constant `1`, but `D_N(S_K)-D_K(S_K)=1` for every `N>=K+1`; `|rho(S_K)|/(S_K^p x_K)=(1/16)3^{(19/10-19p/40)K}->inf` for every `p<4`. (report's single-side version `log I_N(3^{19m})=(1/16)` omitted negative dyadic sides and had `D_N(3^{19m}/2)=-1/16`, violating `D_N in [0,1]`; report's dyadic-ray extension repairs it while preserving all violations and the unit defect.) So the strict-contraction `H_vol` margin is genuinely stronger than standalone `(R_4)`; conversely any positive log gain at the endpoint closes it (§3.3).
- **Coexistence saturation (earlier working reports/report, `PROVED` two-state algebra / `COUNTEREXAMPLE` in local RP first-order class; not SU(2)).** With two phases and local coupling/field shift `delta_K` such that `y=delta_K (u_+-u_-)M_K^4/2=1`, the canonical finite-size excess changes by `log cosh 1 - 1 = -0.5662191695...`. At `a=2,upsilon=1/10,L=3,s=8/5`, `x_K=3^{-19K/10}`, the density norm `w_K L^{4K}=3^{-12K/5}<=x_K`, and `S_K^p x_K` has exponents `-19/10,-13/10,-7/10,-1/10,+1/2` for `p=0,1,2,3,4`: `(R_4)` holds while every `(R_p)`, `p<4`, fails. Realizations: 4D low-T Ising (Peierls; spin), 4D Potts gauge model with large finite group (Kotecky-Shlosman, CMP 83 (1982) 493-515; `QUOTE` via audited map), 4D `Z_2` gauge (`K_c=0.44068679...`; Creutz-Jacobs-Rebbi 1979, `NUMERICAL` first-order). Not actual SU(2).
- **Log-gain endpoint closure (report §3, `PROVED-CONDITIONAL`/exact).** If at the critical side `s=s_max(p)` a residual-level or defect-level bound has an extra factor `(1+log_2 S)^{-alpha}`, `alpha>0`, then `S_K^p x_K=1` and the transfer bound is `O(K^{-alpha})->0`. At `a=2,upsilon=1/10,L=3,alpha=2,C=1,eta=1/4`, the formal continuous-side thresholds are `K_eta=3,6,9,14` for `p=1,2,3,4`; report notes `S_K=3^{19K/(10p)}` is integral only when `10|K,20|K,30|K,40|K`, so the first admissible integral thresholds are `K=10,20,30,40` (certified bounds `<=0.018593,0.020659,0.024791,0.033054<1/4`), while formal `K_eta` values are valid only for continuous torus sides. At `s>s_max(p)`, the exponential factor `L^{[p(s-1)-gamma]K}` beats every `K^{-alpha}`.
- **`(R_p)` does not supply a seed; `(R_0)` and `E` are independent (report, `PROVED` abstract).** `(R_0)` with `C_0=0` and `D=log 2` everywhere (critical Ising shape) fails `E` (`log2>2/137`); a defect supported only on `S_K=3^K` with `log I_N=1/16` satisfies `E` at `ell_0=1` and `(R_3)` but fails `(R_0)`.

### 1.4 `(UPT)` bridge and exact-orbit separation (`PROVED-CONDITIONAL`/`OPEN`)

- **Generic exact orbit does not apply to bare Wilson pairs.** Exact shooting fixes one scalar coordinate `u_N(beta_N(h))=h`; the exact pushforward of a one-plaquette Wilson action generates multi-plaquette/higher-derivative terms, so `W_{N,K}:=B^{N-K}A_N^W-A_K^W` is generically nonzero (exact one-step `beta^8` non-Wilson mismatch `a_2^{exact}/a_2^{Wilson}=8/27`, `a_1` coefficient `1/1536`, mismatch `19/884736`; report/252 audit). The exact off-orbit identity is `rho^can_{N,K}(S)=G_{K,A_K^W+W_{N,K}}(S)-G_K(S)` (proved algebra), so actual-Wilson `(R_p)` is exactly a uniform terminal response `(T_p)`/`(FSR_p)` for `W_{N,K}`; `(T_p)` for `p<4` is OPEN.
- **`(CB0)` as written does not imply `(R_0)` (`PROVED` abstract).** `(CB0)` freezes the exact coarse action only on the two boxes `(2T_0)^3 x T_0`, `(2T_0)^4`; assigning a zero action there and placing the report defect profile on disjoint isotropic sides `3^K` satisfies the two-box data while violating `(R_0)`. `(CB0)` still directly implies `E` by exact propagation.
- **`(UPT)` is the named constructive bridge (`PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`; OPEN for Wilson).** Uniform Kotecky-Preiss control of `A_K^W` and `A_K^W+W_{N,K}` with `K,N,S`-independent constants on all admissible coarse tori `M=S L^K`, with `||W_{N,K}||_*<=x_K<=rho_0`, gives wrapping-polymer Lipschitz response `|G_{K,W}(S)-G_K(S)|<=C_poly x_K` uniformly in `S`, hence `(R_0)` with `C_0=C_poly A_0`, and directly gives `E` at fixed `ell_0` as `K->inf`. It is strictly stronger than `(CB0)` (fixed two boxes) and `(UCA)/(CF)` (fixed two tori, no `W` stability; gives `E` without `(R_0)`). Along exact shooting `beta_K(h)>=e^{20}/2` grows, so a small-beta strong-coupling KP class cannot be invoked on the bare Wilson action at depth `K`; `(UPT)` is not a reformulation of `(CB0)`. report's audit adds that `(UPT)` as stated requires the bare tuned Wilson action to admit a `K`-uniform KP class outside the known strong-coupling domain; a realistic bridge must instead land a **renormalized/terminal** action in the uniform unique-phase polymer class and separately control its comparison to `A_K^W`. As stated `(UPT)` is at least as strong as terminal landing; all of `(UPT),(CB0),(CB1),(R_p)` remain OPEN for Wilson.
- **Constants correction (report BUG-4).** If `(R_p^D)` holds at all sides, direct evaluation at `S=S_K` gives `|D_N(S_K)-D_K(S_K)|<=C_p^D S_K^p x_K`, constant `C_p^D` (factor 1), not `(16+2^p)/(16-2^p)C_p^D`. The inversion bound has constant `1/(16-2^p)` but is a residual-level bound; converting it back via forward inequality returns `(16+2^p)/(16-2^p)` times itself, strictly looser than the direct defect bound. report's `(T_p)`→`(R_p^D)` transfer already carries `C_p^D=A_0^{Sm}C_T`; do not cite report's `17/15`, `3` as "improvements" or claim a sharpening of report.

### 1.5 Actual-Wilson / external input status (`OPEN`)

`H_vol(a,upsilon;p)` for any `p<4` (in particular `p=0`), actual-Wilson `(R_p)/(R_p^D)`, any `K(w)<inf` weighted defect bound, `(T_p)`, `(FSR_p)`, `(CB0)/(CB1)`, `(UPT)/(UCA)/(CF)`, fixed-box seed `E`, direct seed, and the mass gap are all **OPEN**. Smith Prop. 4.32(d) gives `|D_N-D_K|` with volume-exponential constant `C_B(S,h)>=C(A0+2)(1+16S^4)e^{32E_*S^4}`; on growing boxes this defeats every `S^p` (`p<4`) and every `K(w)<inf` weight below `e^{32E_*S^4}` (in particular every `w_{a,c}` and every log-gain weight), and even its `L^{-gamma K}` transfer factor grows. No external source found by report supplies a sub-quartic finite-size defect/residual estimate for 4D Wilson.

---

## 2. External context relevant to Opening 31 (via report verified survey; no new fetch here)

- **Classic Balaban / constructive RG**: Balaban 1984-88 (DOI `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`), Balaban-Imbrie-Jaffe 1985, Dimock 2013; none supplies a side-uniform `p<4` or `K(w)<inf` finite-size defect bound; Smith/Balaban constants are volume-exponential as above. `QUOTE`/assessment.
- **OpenAI October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, 9,477 Lean files): Wightman QFT from Wilson lattice, explicitly no unique infinite-volume limit and no mass gap. Existence statement/consumer context only.
- **Alpoge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy): SU(2), subsequential, one observable, no gap. **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11: verification/statement-fidelity protocol; no gap input.
- **rStation forced-Hessian / LSI claims** (20 AI-generated unrefereed preprints, no licence; cite URLs only): #2 corner inequality `beta_W<1/8`, #11 gauge-orbit forced Hessian `Gamma_2>=K_inv Gamma` giving 4D SU(2) `beta_W<9/56≈0.161` volume-uniform LSI/uniqueness/clustering/gap, #4 total-purity recursion, #10 Dobrushin, #19 Kogut-Susskind all-coupling gap. These are **fixed-spacing strong-coupling** results, far below crossover (`beta~1-2.2`) and give no weak-coupling `p<4`/`K(w)<inf`/`(T_p)`/`(UPT)` input. They do not address the endpoint/weight problem of Opening 31; any citation must be `CLAIMED`, unrefereed, no licence.
- **Lower-dimensional/adjacent rigorous assets**: Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; full Lean reported; not pure 4D YM), Francescato 3D SU(2) Wilson (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0, unrefereed), Misumi arXiv:2612.00849 (`R^2 x T^2` with 't Hooft flux), Piazza-Shen arXiv:2610.35286 (2D LSI all couplings), Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Grover arXiv:2611.07400, OpenAI Haldane gap (purity bootstrap). None gives a 4D weak-coupling finite-size defect bound; method analogies only.
- **Conditional reductions** (Smith Zenodo 24094979, One Cube Hexagon 2610.00341v7, Preprints 202611.1282.v4, da Silva Jr Zenodo 25508176, arhancanli/yang-mills-mass-gap, Agience/Sessford, George Zenodo 23227070, Maloney Zenodo 24628312, SYLforge) all keep their seed/input OPEN; none has a `K(w)<inf` or log-gain defect estimate. `arhancanli` obstructions (non-uniformity, Higgs phase, `theta=pi`, odd topological charge) are `CLAIMED` only and not inputs. Full credits/licence details are in `[internal archive]` §7/§8; cite external work with URLs/commits/licences as recorded there and in `report/README.md`.
- **No external work** was found on the weighted-space dilation-defect criterion `K(w)<inf`, the log-loss threshold, the `(UPT)` bridge, or exact-orbit cancellation; those are internal-campaign results only.

---

## 3. New scout exact results (`PROVED`)

### 3.1 Curved-log weight boundary (`PROVED`)

For `a>=0` and `c>0`, on `S>=1` put `ell=log_2 S`, `w_{a,c}(S)=S^4 2^{-c ell^a}` (for `a=0`, `w_{0,c}=2^{-c}S^4`). Then
`w_{a,c}(2^iS)/(16^i w_{a,c}(S)) = 2^{-c[(ell+i)^a-ell^a]}`
and `K_{2^ell}(w_{a,c})=(1/16) sum_{i>=0} 2^{-c[(ell+i)^a-ell^a]}`.

> **Proposition A (`PROVED`).** Fix `c>0`. (i) If `a>=1`, then `K(w_{a,c})<= (1/16) sum_{i>=0} 2^{-c i^a}<inf` (for `a=1` the bound is `1/[16(1-2^{-c})]` and equals the exact norm); hence `T` is bijective on `X_{w_{a,c}}` with `||T^{-1}||=K(w_{a,c})`. (ii) If `0<a<1`, then `K_S(w_{a,c})<inf` for every `S` but `K(w_{a,c})=inf`: at `ell=m^2`, for `0<=i<=m` one has `(ell+i)^a-ell^a <= i/m <=1`, so each term is `>=2^{-c}`, giving `K_{m^2}>= (m+1)2^{-c}/16 -> inf`. (iii) If `a=0`, `K(w_{0,c})=inf` (`w` is a constant multiple of `S^4`, terms all equal `2^{-c}`).

**Proof.** (i) For `a>=1`, `(ell+i)^a >= ell^a+i^a` (superadditivity of `x^a` for `a>=1`, `x>=0`: `(1+t)^a>=1+t^a` for `t in [0,1]` by convexity, extend by rescaling), so the term is `<=2^{-c i^a}` and the series converges uniformly in `ell`. At `a=1` terms equal `2^{-ci}` and `K_S=1/[16(1-2^{-c})]=1/[16-2^{4-c}]` since `w_{1,c}(S)=S^{4-c}`. (ii) At `ell=m^2` and `0<=i<=m`, `(m^2+i)^a-m^{2a} <= (m^2+i)^{1/2}-m = i/((m^2+i)^{1/2}+m) <= i/m <=1`, so `2^{-c[(...)]}>=2^{-c}`; summing `m+1` terms proves the lower bound and `K=inf`. At `a=0`, terms are `1*2^{-c}`. `square`

**Consequences (`PROVED`).**
- For `a>1`, `w_{a,c}(S)=o(S^p)` for every fixed `p<4` (ratio `S^{4-p}2^{-c ell^a}->0`), and `w_{a,c}=o(S^4)`, yet `K(w_{a,c})<inf`, so `T` is bijective (with `sup_S K_S=K_0=(1/16)sum_i 2^{-c i^a}` actually attained at `ell=0`). For example `a=2,c=1` gives `K<= (1/16)(sum_{i=0}^{10}2^{-i^2}+2^{-10})<0.14` (exact rational bound in `checks.py`). By report's tail criterion this weight is still dominated by some sub-quartic geometric weight `rho^j` (`rho<16`, e.g. `S^3` with constant 1 here), consistent with `union_{K<inf}X_w=union_{p<4}X_p`; it is simply asymptotically smaller than every fixed `S^p`, `p<4`.
- For `0<a<1`, `K_S<inf` for all `S` (`sum_i 2^{-c((ell+i)^a-ell^a)}` converges since terms `~2^{-c i^a}` for large `i`) but `K(w)=inf`; this realizes report Theorem 1(b)'s second alternative: the pointwise solution `F(S)=w(S)K_S(w)` of `TF=w` exists but is not in `X_w` (here `F/w=K_S->inf`).
- `w=o(S^4)` does not imply `K(w)<inf` (`w_alpha=S^4/(1+ell)^alpha`, `alpha>0`, is `o(S^4)` yet `K=inf`), and `K(w)<inf` does not require any monomial `p<4` domination (`w_{a,c}`, `a>1`). The criterion is genuinely a uniform ratio-summability property along dyadic orbits.
- For any weight `w` with `K(w)<inf`, the canonical residual bound `|rho^can_{N,K}(S)|<=C K(w) w(S)x_K` follows from `|D_N-D_K|<=C w(S)x_K` under TL. In particular, on the growing box `S_K=L^{(s-1)K}` the weighted transfer closes for every `s` if `K(w)<inf` and `w(S_K)x_K->0`; for `w_{a,c}`, `a>1`, this holds for every `s in R` because `4(s-1)K log_2 L - c((s-1)K log_2 L)^a` is superlinearly negative. Thus among all `K(w)<inf` weights, `p=0` is not the unique exponent permitting unbounded box growth.
- **Limit for actual Wilson:** Smith/Balaban `C_B(S,h)>=C(1+16S^4)e^{32E_*S^4}` is vastly larger than every `w_{a,c}` (which decays faster than any polynomial in `S^{-1}` for `a>1`), and on growing boxes `C_B(S_K)>>w_{a,c}(S_K)`. Hence no existing Wilson constant gives a weighted defect bound with `K(w)<inf`; the weighted extension is exact algebra only, not an actual-Wilson gain.

### 3.2 Regularly varying index-4 weights and exact one-log loss

Let `L:(0,inf)->(0,inf)` be measurable and regularly varying at infinity of index `rho in R` (`L(lambda t)/L(t)->lambda^rho` for every `lambda>0`; `rho=0` is slowly varying). Put `w(S)=S^4 L(log_2 S)`, `ell=log_2 S`.

> **Proposition B (`PROVED` using Karamata; elementary for regularly varying sequences).**
> (a) `K(w)=inf` for every `rho in R`. Indeed for each fixed `i>=0`, `(ell+i)/ell->1`, so `L(ell+i)/L(ell)->1`; hence for every fixed `m`, `K_S(w)>= (1/16)sum_{i=0}^{m-1} L(ell+i)/L(ell)->m/16` as `ell->inf`; letting `m->inf` gives `sup_S K_S=inf`.
> (b) For `rho<-1`: `F(S):=sum_{i>=0}16^{-(i+1)} w(2^iS) = (S^4/16) sum_{i>=0} L(ell+i)` converges, solves `TF=w` with `G=w in X_w`, and `F(S) ~ (S^4/16) ell L(ell)/(-rho-1) = (ell/[16(-rho-1)]) w(S)` (Karamata's theorem for the sequence `L(ell+i)`). Hence `F/w ~ ell/[16(-rho-1)] -> inf`: `F not in X_w`, and `T^{-1}` gains exactly one log factor in the weight (residual weight `~(log_2 S)w(S)`).
> (c) For `-1<=rho<0`: `sum_{i>=0} L(ell+i)` diverges for every `ell` (terms not summable; for `rho=-1` diverges logarithmically, for `-1<rho<0` as `J^{rho+1}L(J)`), while `w=o(S^4)` and `K(w)=inf`: `T` is injective not surjective, and `G=w` has no preimage in `X_w`.
> (d) For `rho>=0`: `w` is not `o(S^4)`; if `w` grows at least like a positive multiple of `S^4` (`S^4 in X_w`) then `T` is not injective. When `w=S^p` (`p>=4`) is monomial, the classification is: `p>4` surjective non-injective (quotient norm `1/(2^p-16)`), `p=4` non-surjective non-injective (report). In all cases no regularly varying index-4 weight has `K(w)<inf`.

**Application to `p=4` log loss.** Taking `L(t)=(1+t)^{-alpha}` (`rho=-alpha`) recovers report:
- defect bound `|D_N-D_K|<=C S^4 x_K/(1+log_2 S)^alpha`:
  - `alpha>1`: canonical residual bound `<= C K_alpha S^4 x_K (1+log_2 S)^{1-alpha}` (exact one-log loss; `K_alpha` finite);
  - `0<alpha<=1`: `G=w_alpha` has no preimage in `X_{w_alpha}`; the inverse series diverges.
- Taking `L` slowly varying (e.g. `L=(log t)^{-beta}`, `L->0`) is case (c): `w=o(S^4)`, `K(w)=inf`, injective not surjective, no residual bound of the same weight.
- **Critical-line transfer does not lose a log.** At `s=s_max(4)`, `S_K^4 x_K=1`; a defect-level bound with extra `(1+log_2 S_K)^{-alpha}` (`alpha>0`) gives directly `|D_N(S_K)-D_K(S_K)|<=C_D(1+log_2 S_K)^{-alpha}->0`, and a residual-level bound gives `(16+2^p)C(1+log_2 S_K)^{-alpha}->0`. This is consistent with (b)-(c): inversion loses one log in the residual representation, but endpoint transfer only evaluates the original bound at `S_K` and never needs inversion. The apparent contradiction is only bookkeeping.

### 3.3 Endpoint/constant bookkeeping summary (`PROVED`)

| input hypothesis | direct transfer bound at `S_K` | canonical residual bound | notes |
|---|---|---|---|
| `(R_p)`: `|rho|<=C_p S^p x_K`, `p<4` | `(16+2^p)C_p L^{-Gamma_p K}` | `<=C_p S^p x_K` | sharp forward `16+2^p`; all `s` for `p=0`; `s<s_max(p)` for `p>0` |
| `(R_p^D)`: `|D_N-D_K|<=C_p^D S^p x_K`, `p<4` | `C_p^D L^{-Gamma_p K}` (factor 1) | `<=C_p^D/(16-2^p) S^p x_K` | sharp inverse; report "17/15/3 improvement" is ERRATUM (report BUG-4) |
| `(R_4^D)` at all `S` | `O(S_K^4 x_K)` | no same-order p<4 bound; canonical resonance `rho=16^j/j` | inverse constant `inf` |
| defect/residual `S^4 x_K/(1+log S)^alpha`, `alpha>0`, at `s=s_max(4)` | `O(K^{-alpha})->0` | defect->residual loses one log (`alpha>1` needed for same-order residual; `alpha<=1` no same-weight residual) | endpoint closes with any `alpha>0` at transfer |
| `K(w)<inf` weighted defect `C w(S)x_K` | `C w(S_K)x_K` | `<=C K(w) w(S)x_K` | exact weighted theorem; `w_{a,c}` with `a>1` gives all-`s` transfer but no Wilson estimate |
| exact orbit `Z_N=Q^{S^4}Z_K` | `D_N=D_K`, `rho=0` | `C_0=0` | no bound on `D_K` itself; not available for bare Wilson pairs |

---

## 4. Top three concrete attacks (actionable for report Opening-31 platoon)

### Attack 1 - Make the actual-Wilson obstruction to any `K(w)<inf`/log-gain input quantitative and test all candidate inputs

**Target:** Turn §3’s exact algebra into a sharp no-go/possibility boundary against every audited analytic input (Smith Prop. 4.32, Balaban, constructive-RG tail).
**Concrete steps:**
1. Formalize a “weight budget” criterion for a proposed estimate: an actual-Wilson defect bound of the form `|D_N(S)-D_K(S)|<=C w(S)x_K` with `K(w)<inf` yields `(R_0)`-type control only if `w=o(S^4)`; transfer on `S_K` works if `w(S_K)L^{-gamma K}->0`. For Smith’s displayed `C_B(S,h)>=C(1+16S^4)e^{32E_*S^4}`, prove exact inequality `C_B(S_K,h)L^{-gamma K}/w(S_K)->inf` for every `w=o(S^4)` that is eventually below `e^{(32E_*-eps)S^4}` (in particular all `w_{a,c}` and all `S^4/(log S)^alpha`), so no reading of Smith’s displayed bound can yield a weighted defect input. Check also the h-dependent fuller `ell_{S,h}^{-1}` factor (report §7): it is even larger.
2. Enumerate candidate new estimate shapes that would suffice: (i) `p<4` power defect bound; (ii) `p=4` log-gain `alpha>0` at all sides (closes transfer at `s<=s_max(4)` but not `s>s_max(4)`); (iii) `K(w)<inf` weight `w_{a,c}` with `a>1` (gives all-`s` transfer but requires `w=o(S^p)` all `p<4`); (iv) strict `H_vol^pure` contraction (closes endpoint `s<=s_max(p)`). Determine whether any known constructive-RG/gauge-fixing chain can plausibly output any one of them; label all as OPEN.
3. **Test to run:** audit the exact constants in `[internal archive]` / `P0_SMITH.md` for any place where a volume-exponential bound is silently combined with `L^{-gamma K}` or `S^{-p}`; produce a one-page “no finite-`p` from current constants” lemma with exact inequalities. If a new internal estimates report lands in report, compare its constant shape against the weight budget before claiming a `p<4`/log-gain step.

**Expected payoff:** prevents wasted effort trying to extract `(R_p)` from volume-exponential constants, and gives a precise checklist for recognizing a genuine new input.

### Attack 2 - Quantifier/weakening attack on the `(UPT)` bridge and coexistence towers

**Target:** Decide exactly which uniform all-torus constructive condition is minimal for `(R_0)` and `E`, separating it from fixed-box `(CB0)`/`(UCA)` and from pure-phase gappedness.
**Concrete steps:**
1. State three weakened hypotheses precisely: `(UPT_box)` control only on the two fixed `(CB0)` boxes; `(UPT_scale)` uniform KP only at a single growing scale `S=S_K` (not all `S`) with perturbations; `(UPT_orb)` one orbit with uniform KP constants. For each construct an explicit positive-partition-family counterexample satisfying it while violating `(R_0)`/`E` (extend report §5.3 disjoint-side profile; for `(UPT_scale)` put a defect profile on a disjoint scale/orbit; verify all requested KP/action-norm bounds hold on the constrained set while the target fails). This maps the exact quantifier dependence.
2. Test whether the wrapping-polymer Lipschitz step in `(UPT)=>(R_0)` can be made quantitative with explicit `C_poly` for a toy in which both `A` and `A+W` are in a KP class with `||W||<=x_K`; check whether the marked-wrapping-cluster sum is bounded by `C x_K` uniformly in `M`, including small tori `M=1,2`, and whether the bound produces `(R_0)` with weight `w=1` only or extends to `K(w)<inf` weighted defects (likely only uniform `x_K` is needed; precise statement needed). Deliver an exact toy verification (hard-core gas on cycles, already in `checks.py` §7: `|r|=0.08392...`, max Lipschitz slope `0.11821<0.122` for `M=2..29`) and an algebraic proof for general KP abstract polymer gas.
3. Compare the two-phase coexistence tower (gapped pure phases, exponential clustering within phases, unit defect saturation) against `(UPT)`: show explicitly which `(UPT)` hypothesis fails (unique-phase/KP analyticity in both `A` and `A+W` simultaneously, or the wall between phases not summable in the polymer norm). Identify whether `(UPT)` can be replaced by “exact coarse action has a unique gapped phase on every torus with uniform gap” - likely still needs uniform finite-size response; test by abstract near-critical identical-spectrum toy (report) and coexistence tower.
**Expected payoff:** sharpens the only named constructive bridge to the minimal correct quantifiers; prevents another `(CB0)=>(R_0)` overclaim; produces reusable counterexample templates.

### Attack 3 - Endpoint/weight constants and log-loss separation (abstract exact)

**Target:** Close the remaining abstract classification around `K(w)`, `H_vol^pure` strict contraction, and log-gain at the critical line.
**Concrete steps:**
1. Prove or refute: does `(log-4-alpha)` (defect-level bound `C S^4 x_K/(1+log S)^alpha`, `alpha>0`, all `S`) imply the strict-contraction `H_vol^pure` margin `x_K<=A_0(rho')rho'^K` at `s=s_max(4)`? And conversely does `H_vol^pure` imply some log-gain defect bound (possibly with `alpha` depending on `rho'/rho`)? Construct an explicit abstract positive-partition family separating the two mechanisms (e.g. a tower with defects only on a sparse subsequence of scales where `H_vol` V3 contraction fails but log-improved bound holds, or vice versa). This resolves whether report and report endpoint routes are equivalent or independent.
2. **Completed classification integrated from report (`PROVED`).** `T` is bijective on `X_w` iff `K(w)<∞`; injective iff `inf_{j>=0}w(2^jS)/16^j=0` on every doubling orbit (no nonzero `cS^4` in `X_w`); if injective and `K(w)=∞`, not surjective. Monomial `p>4` is surjective non-injective (quotient norm `1/(2^p-16)`); `p=4` is non-surjective non-injective; finite early spikes in `w` are compatible with `K(w)<∞` if the asymptotic tail is summable. **Remaining concrete check:** use the repaired dyadic-ray tower and report's `D_N in {0,1}` to verify the sharp `(R_4^D)` constant `1` is attained (ours and report's exact checks do this) and that no `p<4` residual or log-improved endpoint bound can hold in that exact model; propagate the repaired negative-side checks to any shared code.
3. Audit and publish a corrected constants/errata note: report BUG-4 (report defect-level transfer), report BUG-1/2/3 (`P0_SMITH`), canonical residual vs defect constants `(16+2^p, 1/(16-2^p))`, and direct defect transfer constant `1*C_p^D`. Add exact checks that report's `17/15` and `3` fail against the direct bound with `C_3^D=8` example `rho(S)=S^3 x` giving `D`-difference `8S^3x` and `3C_3^D=24>8`.
**Expected payoff:** completes the abstract operator theory of `T`, separates the two endpoint mechanisms, and removes remaining public misquotes.

---

## 5. Status ledger (Opening 31)

| Item | Status | Evidence |
|---|---|---|
| `T F=16F-F(2S)`; monomial eigenvalues `16-2^p`; kernel on orbit `cS^4`; global `S^4 phi(log_2 S)` | `PROVED` | report/247/248/252; `checks.py` §1 |
| `T:X_p->X_p` bijective for `p<4`, sharp norms `16+2^p`, `1/(16-2^p)`, explicit series; `p=4` resonance (`T(S^4 log_2 S)=-16S^4`, range obstruction, linear row sums, `rho_j=16^j/j`) | `PROVED` | report/247/250/246; `checks.py` §§1-2,4 |
| Canonical `rho^can=o(S^4)`; `(R_p)<=>(R_p^D)` for `p<4`, constants `16+2^p`, `1/(16-2^p)`; exact-orbit `rho=0`; defect equality at all sides + TL => `rho=0` | `PROVED` | report/247/248/249/251; `checks.py` §§2,4 |
| Weighted space criterion `K(w)<inf` bijective; complete classification `T` bijective iff `K(w)<inf`, injective iff `inf_j w(2^jS)/16^j=0` per orbit; `p>4` surjective non-injective, `p=4` non-surjective non-injective; `report` not public (in `integration/rejected/`) | `PROVED` (report rechecked; report repairs integrated) | report, report; `checks.py` §3 |
| Critical tower repaired to dyadic rays `{2^j3^{19m}:j<=0}`: `D_N in {0,1}` globally, `(R_4)` C=1/16, `(R_4^D)` C=1, unit defect, all `p<4`/log bounds fail; report single-side tower had `D_N(3^{19m}/2)=-1/16` | `PROVED` / `COUNTEREXAMPLE` abstract positive class | report; `checks.py` §4 |
| Curved-log family `w_{a,c}`: `K<inf` iff `a>=1`; `a>1` is `o(S^p)` all `p<4` and allows all-`s` weighted transfer; `0<a<1` pointwise finite `K_S`, `K=inf`; `a=0` constant multiple `S^4` | `PROVED` (new scout) | §3.1; `checks.py` §3 |
| Regularly varying index-4 weights all have `K=inf`; exact one-log loss for `rho<-1`; divergence `-1<=rho<0`; log-gain endpoint closure with any `alpha>0` uses defect bound directly | `PROVED` (new scout) | §3.2-3.3; `checks.py` §3 |
| `H_vol^pure` strict contraction closes endpoint `s<=s_max(p)` (`p>0`), all `s` (`p=0`); standalone `(R_4)` at endpoint does not (canonical positive tower unit defect); `alpha>0` log gain closes endpoint; `s>s_max` not rescued by logs | `PROVED` / `PROVED-CONDITIONAL`; abstract `COUNTEREXAMPLE` | report, report; `checks.py` §4 |
| Coexistence response `log cosh 1-1=-0.566219...`; local first-order/gauge models violate every `p<4`, saturate `p=4`; 4D Potts gauge / `Z_2` gauge / low-T Ising realizations | `PROVED` two-state algebra / `COUNTEREXAMPLE` local RP class; `QUOTE`/`NUMERICAL` realizations; not SU(2) | report/252/245; `checks.py` §5 |
| `(CB0)` does not imply `(R_0)`; `(R_0)` and `E` independent; `(UPT)=>(R_0)` and `(UPT)=>E`; `(UPT)` strictly stronger than `(CB0)/(UCA)`; off-orbit `rho^can=G_{K,W}-G_K`; exact-orbit `W=0` not available for bare Wilson | `PROVED` algebra/`PROVED-CONDITIONAL`; `(UPT)` `OPEN` for Wilson | report/252; `checks.py` §7 toy |
| report defect-level transfer constant `(16+2^p)/(16-2^p)C_p^D` as improvement; sharpening report | `ERRATUM` (report BUG-4 confirmed): direct defect-level constant is `C_p^D` | §1.4; `checks.py` §2/4 |
| Actual-Wilson `(R_p)` any `p<4`, `K(w)<inf` weighted defect bound, `(T_p)`, `(FSR_p)`, `(CB0)/(CB1)`, `(UPT)/(UCA)/(CF)`, seed `E`, direct seed, mass gap | **OPEN** | §1.5; report external survey |
| External rStation forced-Hessian/LSI `beta_W<9/56` etc.; the 2014? no, 2026 AI-generated preprints | `CLAIMED`, unrefereed, strong-coupling fixed-spacing; no input to Opening 31 | §2; report credits |

---

## 6. Reproducibility and files

All files in `[redacted]/yang-mills/[internal archive]`:

```sh
python3 checks.py > checks_output.txt
tail -1 checks_output.txt   # SUMMARY: PASS=1697 FAIL=0
```

- `REPORT.md` - this scout report.
- `checks.py` - pure Python 3 stdlib, deterministic, reads no files; 1697 checks, 0 FAIL. Sections: (1) dilation algebra/finite-window matrices; (2) sharp forward/inverse constants; (3) power and curved-log `K(w)` families, log-weight lower bound; (4) canonical `p=4` resonance and critical positive tower; (5) coexistence response and `p<4` window exponents; (6) 1D Ising exact decimation; (7) hard-core wrapping-polymer toy for `(UPT)` (`|r|=0.0839202...`, max Lipschitz slope `0.118209<0.122` for `M=2..29`). Decimal sections are clearly marked; all theorem checks not relying on Decimal are exact `Fraction` identities.
- `checks_output.txt` - captured raw output (if absent, rerun the command above).

**Limits.** No actual 4D SU(2) Wilson measure is simulated or proved; no Monte Carlo, no new analytic estimate for Wilson, no claim on `(R_p)/(T_p)/(CB0)/(CB1)/(UPT)/E/mass gap`. External results are `QUOTE`/`CLAIMED` from report's verified survey, not independently fetched here. `w_{a,c}` and regularly varying results are exact operator/weight theory in the abstract side-function class; their Wilson relevance is only that no existing estimate meets them.

---

## 7. Credits and submission status

- Internal sources: report/246/247/248/249/250/251/252/291/294/320/347 reports (authors as recorded in those files); report/276/277/278/280 Opening-31 sibling reports (their verified weighted/q-general/tail-domination/log-loss/tower/kernel/`(UPT)` repairs are integrated with credit); report `P0_BYPASS`; report `P0_SMITH`; report `P0_EXACTRG`; report external survey; public `research/` reports used only read-only. report's weighted theorem is credited to report (B2 Breach-Alternate) and re-verified here; its non-public status is noted.
- External credits/citations (URLs/commits/licenses from `[internal archive]` and `report/README.md`): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only); KITP statements; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Aronow-Lopatto Hexagon 2610.00512v1 (CC-BY-4.0); Grover arXiv:2611.07400; OpenAI Haldane gap; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; rStation papers (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, no explicit licence, cite only); Kotecky-Shlosman CMP 83 (1982) 493-515; Creutz-Jacobs-Rebbi 1979; Balaban 1984-88 DOIs; conditional-reduction authors (Smith Zenodo 24094979; One Cube Hexagon 2610.00341v7; v4 Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176; arhancanli/yang-mills-mass-gap no licence cite only; Agience/Sessford; George Zenodo 23227070; Maloney Zenodo 24628312; SYLforge; Rémondière; Yi Yu Zenodo 25530047 no licence cite only; etc.) as listed in report §7-§8. Do not copy unlicensed material.
- **Public submission:** candidate submitted/ready via `the release process/submit_public.py --wave report --slot report --theme existence --src [internal archive] --dest research/OPENING31_SCOUT.md` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push). This report contains no unlicensed external text; external mentions are citations only.
- **Blockers / OPEN:** all actual-Wilson inputs listed in §1.5; no external source addresses the weighted/log/endpoint bridge. The three concrete attacks in §4 are the recommended next work for the Opening-31 platoon (B1/B2/B3/E1/E2/E3/R1/R2).

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
