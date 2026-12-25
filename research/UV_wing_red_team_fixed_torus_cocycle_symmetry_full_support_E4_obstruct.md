# earlier report - Adversarial/Red-Team 1 (X1): C16-L1 fixed-torus cocycle claim and C16-L4 full-support obstruction

## Integrator card

- **Exact claims/labels (scope-marked):**
  1. **earlier report `(ND_flat)` claim - `PROVED` for actual finite-torus SU(2) Wilson after two explicit artifact repairs; UV-wing remains `OPEN`.** The cocycle-symmetry argument is valid on every finite torus `L>=2` (including even `L`): the seam cocycle `s_mu(x)=eta_mu` iff `x_mu=L-1` is flat, preserves every plaquette holonomy and Haar measure, acts on flat holonomies by `h_mu -> eta_mu h_mu`, and no conjugacy class of commuting quadruples in continuous SU(2) is fixed by all 16 sign flips (at most 2 flips fix any class). Therefore `(ND_flat)` holds and earlier report Theorem 3(iii) becomes unconditional: `lim_{beta->infty} lambda_n(mu_{L,beta})=0` for every fixed finite torus `L>=2` and every `1<=n<L`. This is **not** a UV-wing theorem; actual-Wilson `(GC*_1)` along `beta_k=k+2, L_k=2^{3k/2}, n_k=2^k n_0` remains `OPEN`.
  2. **Erratum earlier report (earlier report artifact, `ERRATUM`).** `the working archive report/checks.py` lines 236-249 compare the original tuple `hs` instead of the flipped tuple `hp` against `reps`, so every sign-flip orbit collapses to 1 class and `checks.log` line 109 reports a false `FAIL: Q8 no commuting tuple fixed by all 16 sign flips`; `checks.log` also lacks its `SUMMARY` (log ends line 113) and `checks.py` is impractically slow/exit-nonzero on 2T. Corrected comparison (`hp` vs `reps`) gives 0 bad tuples (Q8 736 tuples, 2T 5856 tuples) and orbit size 8 for `(i,i,i,i)`. The theorem is not refuted; the certificate artifact is invalid until repaired.
  3. **Erratum/repair earlier report (earlier report proof completeness, `PROVED` repair).** Finite-subgroup enumeration over Q8/2T in `earlier report/checks.py` §2 does not establish the no-fixed-class lemma for continuous SU(2). It is proved here via maximal tori: commuting quadruples lie in a torus `T`; if a component is noncentral, any conjugator lies `N(T)` and acts as identity or inversion; `id` fixes only `eta=(+,+,+,+)`, `inversion` requires `h_mu^2=eta_mu`, so at most 2 of 16 sign flips fix a class. Exact torus-profile and rational-torus sample checks pass.
  4. **earlier report full-support positive-density E4 refinement - `PROVED` abstract finite Z2 model, survives hostile audit.** Constants check: `M=b^4 N`, `K=4N`, `eps=2^{-10k}`, density ratio `0<a/b<=2^{-10k}/(1-2^{-10k})->0` with explicit full support; exact uniform product coarse law; variance upper bounds `32*2^{-k}`, `16*2^{-k/2}`; lower bounds `Vlow_t=1/L^6`, `Vlow_x=1/L^4`; main mixture ratio `eps L^4/((1-eps)n)<=2^{-5k-1}/(1-eps)`; cross term exponent `<-4k-2`; combined `E'/Var<2^{-4k}->0`. No actual-Wilson statement; actual-Wilson E4 ratio witness remains `OPEN`.
  5. **C16-L4 inherited sub-lanes - confirmed; one wording erratum.** Averaged winding-loop bounds `32*2^{-k}`, `16*2^{-k/2}` exact; shifted-coset Cauchy-Schwarz inequality exact; random-walk four-cycle cancellation exact; SPIN/character truncation obstruction stands, but **Erratum earlier report (inherited wording)**: “`beta_k>=14` is `>=87x` above strong-coupling windows” in `the working archive report/REPORT.md` line 76 holds only for the three rStation windows `1/8, 1/9, 9/56` (ratios `112, 126, 784/9≈87.1`); versus the other quoted windows `2/9, 0.3637, 0.539` the ratios are `63, ≈38.5, ≈26.0`, all still far below `beta_k>=14`. Conclusion unchanged.
  6. **earlier report operator identity and constants - survive.** Exact finite-measure identity check `E_n(f)=(M/n^4)(||f||^2-<f,Pbar_n f>)` passes; UV-wing rate `L_k^4/n_k^4=2^{2k}/n_0^4` exact; bounded-density gate exponent `12(k+2)2^{6k}` is vastly larger than the `2k log 2` rate scale. No new erratum.
- **Scope:** earlier report/E2 concern actual finite-torus SU(2) Wilson only through earlier report Theorem 3; no UV-wing proof/counterexample. earlier report/E3 are abstract finite-Z2/model-class or wording audits, not 4D Wilson theorems. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Constants:** seam cocycle `s_mu(x)=eta_mu` at `x_mu=L-1`; 16 sign flips, at most 2 fix a class; `M=b^4N`, `K=4N`, `d=4n_k^4`, `eps=2^{-10k}`, `a/b` lower exponent `-(M-K+10k)-1`, upper `2^{-10k}/(1-2^{-10k})`; `Vlow_t=L^{-6}`, `Vlow_x=L^{-4}`; averaged-loop `32*2^{-k}`, `16*2^{-k/2}`; strong-coupling ratios `112,126,784/9` vs `63,38.5,26.0`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`71 PASS / 0 FAIL`, pure Python 3 stdlib, exact Fraction arithmetic, deterministic, exit 0).
- **One-line public summary:** Red-team audit repairs a false-FAIL certificate and completes the continuous-SU(2) proof of the fixed-torus Wilson cocycle symmetry claim, confirms the full-support positive-density E4 obstruction and the C16-L4 constants, and records one inherited strong-coupling comparison wording erratum; the UV-wing Wilson problem remains open.
- **Opening exploited:** earlier report Theorem 3 `(ND_flat)` conditional and earlier report cocycle-symmetry proof; earlier report Theorem 1 E4 obstruction and earlier report full-support refinement; earlier report/earlier report C16-L4 line-locked constants; report C16 ledger/lanes.
- **Ledger items moved:** C16-L1 (`(ND_flat)` conditional upgraded to unconditional fixed-torus theorem via repaired earlier report proof; UV-wing unchanged `OPEN`) and C16-L4 (full-support E4 obstruction and inherited constants confirmed; E4 ratio witness actual Wilson remains `OPEN`).

---

## 0. Verdict at a glance

1. **earlier report's mathematical theorem survives; its certificate does not.** The seam cocycle `s_mu(x)=eta_mu` placed on the `x_mu=L-1` seam is a flat Z2 1-cocycle with plaquette product `+1` for every `L` and every `eta in {+1,-1}^4`; multiplying links by it leaves every plaquette holonomy exactly fixed and Haar measure invariant. Unlike the constant cocycle (whose straight-loop product is `eta_mu^L=+1` on even `L`), the seam cocycle yields product `eta_mu` on a straight winding loop for every `L`, including even `L`. On flat connections it therefore acts as `(h_0,...,h_3)->(eta_0 h_0,...,eta_3 h_3)`.
2. **The no-fixed-flat-class lemma is true for continuous SU(2), but needs the torus proof.** earlier report only enumerates finite subgroups Q8/2T and its `checks.py` contains a comparison bug producing `FAIL` in `checks.log` (no `SUMMARY` line). Our corrected exact enumeration and torus classification pass (`71 PASS / 0 FAIL`); see §1.
3. **Consequence for actual Wilson on fixed tori.** The beta -> infinity weak limit `nu` is supported on flat connections (earlier report Theorem 3(ii)); each `T_eta` preserves the Wilson measure for finite beta, hence preserves `nu`, so `supp(nu)` is invariant under all 16 sign flips. Since no flat gauge class is fixed by all 16, `nu` is not supported in a single gauge class; `(ND_flat)` holds. earlier report Theorem 3(iii) becomes unconditional: `lim_{beta->infinity} lambda_n(mu_{L,beta})=0` for every fixed finite torus `L>=2`, `1<=n<L`. This remains a **fixed-torus** theorem, not the UV wing `(GC*_1)`.
4. **earlier report's full-support refinement survives.** All exact mixture bounds, variance lower/upper bounds, density ratio scaling and cross-term exponents verify. It correctly remains an abstract finite-Z2 model statement; actual Wilson E4 remains `OPEN`.
5. **C16-L4 inherited sub-lanes survive, with a minor precision erratum E3.** Averaged winding loops, shifted coset l1/Cauchy-Schwarz, random-walk signs and the SPIN obstruction are consistent; only the “>=87x above strong-coupling windows” wording is overbroad unless restricted to the three rStation windows.

---

## 1. Audit of earlier report cocycle symmetry and `(ND_flat)`

### 1.1 Erratum earlier report: false FAIL in `earlier report/checks.py`

In `the working archive report/checks.py` lines 236-252, for each `hp=sign_flip_tuple(hs,eta)` the code marks `new=False` whenever

```
simultaneously_conjugate(hs, r) and simultaneously_conjugate(r, hs)
```

holds for some earlier representative `r`. For the first `eta=(1,1,1,1)`, `r=hs`, and `hs` is trivially simultaneously conjugate to itself; every subsequent `hp` is then compared to `r=hs` instead of to `hp`, so `new` is always false and `len(reps)=1` for every commuting tuple. Consequently `the working archive report/checks.log` line 109 records

`FAIL: Q8 no commuting tuple fixed by all 16 sign flips max distinct classes in sign orbit=1 bad=736`

for all 736 Q8 tuples, and the log ends at line 113 without the expected `SUMMARY` line. This is a certificate artifact bug, not a counterexample to the lemma: replacing the probe by `hp` gives orbit size 8 for `(i,i,i,i)` and `bad=0` for both Q8 (736 commuting tuples) and 2T (5856 commuting tuples); see `checks.py` §0, PASS lines 4-10. The 2T exhaustive `product(2T,repeat=4)` with rational 4x4 RREF per pair is also unnecessarily expensive; our maximal-abelian-subgroup enumeration is fast and exact.

### 1.2 Erratum/repair earlier report: finite subgroups do not prove continuous SU(2)

`earlier report/checks.py` §2 verifies the no-fixed-class lemma only on Q8 and 2T. That is insufficient for SU(2). Complete proof:

- Let `h_0,...,h_3 in SU(2)` commute. If all are central `±1`, they lie in any maximal torus; otherwise all lie in `T`, the maximal torus centralizing a noncentral component (abelian subgroups of SU(2) are contained in a maximal torus).
- Suppose a conjugate tuple `h'` in `T` equals `eta*h`. If some component is noncentral, any conjugator maps `T` to `T`, hence lies in the normalizer `N(T)` and acts on `T` either as identity or as inversion.
- Identity: `h_mu = eta_mu h_mu` forces `eta_mu=1` for all `mu` (since `h_mu` is invertible and nonzero), i.e. only `eta=(+,+,+,+)`.
- Inversion: `h_mu^{-1}=eta_mu h_mu` is equivalent to `h_mu^2=eta_mu` for every `mu`. Hence each `h_mu` must be central (`h_mu^2=1`, `eta_mu=+1`) or trace-zero (`h_mu^2=-1`, `eta_mu=-1`), and at most one additional sign pattern `eta` satisfies this. Thus any conjugacy class is fixed by at most 2 of the 16 sign flips, never all 16.
- If all components central, flipping any component changes its trace `±2` to `∓2`, which no conjugation can repair; only `eta=(+,+,+,+)` fixes the class.

Our checks implement this classification over all 256 torus type profiles (`max_fixed=2`) plus an exact rational-torus sample of 8^4 tuples (`bad=0`).

### 1.3 Cocycle and symmetry verification; waiver of quantifier doubts

The seam cocycle `s_mu(x)=eta_mu` if `x_mu=L-1` else `+1` has plaquette product `+1` for all pairs `mu!=nu` and all `L` (signs cancel pairwise in each plaquette), verified for `L=2,3,4` and all 16 `eta`. Multiplying every link by `±1` is central, Haar-preserving, and leaves each plaquette holonomy unchanged. Along a straight loop of length `L` in direction `mu`, exactly one edge crosses the seam, so the holonomy product is multiplied by `eta_mu` for **every** `L`; this addresses the concern that a constant `eta_mu` cocycle would give `eta_mu^L=+1` on even `L` (which is the UV-wing parity). Representative Q8 seam configs on `L=2` confirm `T_eta` maps flat configs to flat configs and flips holonomy to `eta_mu h_mu`.

The action on flat gauge classes is therefore the stated sign flip. Since earlier report Theorem 3(ii) proves every beta -> infinity weak limit `nu` is supported on the flat locus, `T_eta_* nu = nu`; if `supp(nu)` were contained in one gauge class `[h]`, then `T_eta[h]=[h]` for all 16 `eta`, contradicting §1.2. Hence `(ND_flat)` holds. Combined with earlier report Theorem 3(ii) (`limsup lambda_n(mu_beta) <= lambda_n(nu)=0` when some gauge-invariant continuous `f` has `Var_nu(f)>0`; here non-single-class support supplies such `f`), this gives `lim_{beta->infty} lambda_n(mu_{L,beta})=0` for every fixed `L>=2` and `1<=n<L` (`PROVED` fixed-torus). No uniformity in `L` is claimed; in particular this does **not** prove the UV-wing statement where `L=L_k`, `beta=beta_k`, `n=n_k`.

---

## 2. Audit of earlier report full-support E4 refinement

`the working archive report/CLAIM.md` proposes `mu_eps=(1-eps)mu_s+eps Unif(F_2^M)` with `eps=2^{-10k}` on the earlier report UV-wing torus. Audit results (`checks.py` §1; compare `earlier report/checks.log`, 93 PASS / 0 FAIL):

- **Parametric identities:** for `k=12,16,20,40`, `M=b^4N`, `K=4N`, `d=4n_k^4`, `L_k^4/n_k^4=2^{2k}/n_0^4`; `K<M` and `M-K>10k` hold with enormous margin.
- **Full support and density ratio:** relative to uniform `U`, `a=eps>0` and `b<=eps+(1-eps)2^{M-K}`, so `0<a/b<=eps/(1-eps)=2^{-10k}/(1-2^{-10k})<1/2 -> 0`; lower bound `a/b>=2^{-(M-K+10k)-1}` is also valid (weaker). Thus full support positive density holds and the density ratio is explicitly `->0`, consistent with earlier report's lower bound `lambda_n>=a/b` being far from uniform in `k`.
- **Coarse law and variance:** mixture of the uniform-product coarse law `c_*mu_s=Unif(F2^N)` with `c_*U=Unif(F2^N)` is again exactly uniform product (`BP(n,1)`). Variance upper bounds `32*2^{-k}`, `16*2^{-k/2}` hold; lower bounds on the singular component `Vlow_t=1/L^6`, `Vlow_x=1/L^4` follow from the strengthened A3 (one nonconstant temporal loop and one spatial loop per time slice) plus character orthogonality: a single nontrivial loop character in the `L^3`- or `L^2`-term average contributes variance at least `1/L^6` or `1/L^4`; translation averaging preserves this lower bound.
- **Mixture ratio:** exact Bayes identity gives between-component term per anchor `<=4 eps L^4 2^{K+d-M}`; summed over `L^4/n^4` anchors gives `4 eps L^8/n^4 2^{K+d-M}`. The main term is `eps E'_U/((1-eps)Vlow)`: temporal `eps L^4/((1-eps)n)=2^{-5k-1}/(1-eps)`, spatial smaller. The cross exponent `2-10k+12k-4(k+1)+K+d-M` is `<-(4k+2)` at all tested `k`; combined ratio `<2^{-4k}->0`. Our independent `L=4,n=2` loop enumeration confirms `E'_U=1/(nL^2),1/(nL)` and `Var_U=1/L^3,1/L^2`.

Verdict: the refinement theorem **survives** as an abstract finite-Z2 countermodel (`PROVED`, model scope). It proves full support alone does not close E4; actual 4D SU(2) Wilson E4 remains `OPEN` (needs Wilson-specific quantitative conditional-variance non-degeneracy).

---

## 3. Audit of C16-L4 inherited sub-lanes and C16-L1 operator constants

- **Averaged winding loops:** exact arithmetic confirms `32*2^{-k}=8n_0^2/L_0^2` and `16*2^{-k/2}=8n_0/L_0` for `n_0=2`, `k=12,16,20,40`; the variance-lower-bound route is impossible conditional on quoted Cor. 166 (as earlier report/317 state), while the ratio witness remains `OPEN`. No erratum beyond inherited E4 scope repair.
- **Shifted coarse pullback / coset l1 averages:** exact rational PSD test confirms `Var(sum lambda_s X_s) <= (sum|lambda_s|)^2 max Var(X_s)`; the corrected scope (requires vanishing oscillation budget, not arbitrary coarse-local observables) stands via earlier report E3/earlier report. No new erratum.
- **SPIN/character truncation:** **Erratum earlier report (wording).** `the working archive report/REPORT.md` line 76 says “`beta_k>=14` is `>=87x` above strong-coupling windows”. Exact ratios: `14/(1/8)=112`, `14/(1/9)=126`, `14/(9/56)=784/9≈87.11` (the three rStation windows, correctly attributed in `the working archive report/REPORT.md` line 28); versus the other quoted windows `2/9`, `0.3637`, `0.539` the ratios are `63`, `38.50`, `25.97`, all `<87`. The obstruction conclusion (UV-wing `beta_k=k+2>=14` is far above every strong-coupling radius) is unchanged; cite the window-specific ratios rather than the overbroad phrase. No other SPIN identity/table discrepancy found in the audited claims.
- **Random-walk signs:** exact Fraction four-cycle `P` with edge weights `+1/2,+1/2,+1/2,-1/2` gives `(P^2)_{AB}=0`, `(P^{2m})_{AB}=0` for `m=1..5`, and resolvent `((I-(1/3)P)^{-1})_{AB}=0`; confirms `PROVED` exact cancellation and no termwise-positive lower bound.
- **earlier report operator identity / constants:** exact full-support 2-bit rational measure check confirms `E_n(f)=(M/n^4)(||f||^2-<f,Pbar_n f>)`; `L_k^4/n_k^4=2^{2k}/n_0^4` verified at `k=12,16,20,40`; density-gate exponent `12(k+2)2^{6k}` is vastly larger than `2k log2` at `k=12,16,20`; no new erratum. (The previously adjudicated earlier report tilted-parity formula erratum is inherited and not repeated here.)

---

## 4. Files, reproducibility, credits, ledger status

- Reproduce: `cd the working archive report && python3 checks.py > checks.log 2>&1; echo $?` - expected exit `0`, `SUMMARY: 71 PASS / 0 FAIL` (`checks.log`).
- Checks are pure Python 3 stdlib with exact `Fraction` quaternions and matrices; no external data, no third-party code, no Monte Carlo.
- Credits (cite-only verification): earlier report report (operator identity and fixed-torus flat-limit theorem); earlier report CLAIM/checks (cocycle construction and finite enumeration, audited); earlier report report and earlier report CLAIM/checks (E4 obstruction and full-support refinement); earlier report/317 reports (line-locked C16-L4 constants and errata E1-E4).
- **Ledger status change:** `C16-L1`: earlier report `(ND_flat)` proof repaired and completed -> `(ND_flat)` `PROVED` (fixed finite-torus actual SU(2) Wilson; `lim_{beta->infty} lambda_n=0` for `1<=n<L`); UV-wing actual-Wilson witness `OPEN` unchanged. `C16-L4`: earlier report full-support E4 obstruction confirmed `PROVED` (abstract Z2 model); inherited line-locked sub-lanes confirmed with wording erratum E3; actual-Wilson E4 ratio witness `OPEN`. No a candidate result/Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
