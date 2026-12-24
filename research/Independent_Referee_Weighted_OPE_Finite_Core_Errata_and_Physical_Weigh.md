# Independent Referee Report: Weighted OPE, Exact Subtraction, Ward/F3 and Reconstruction Finite Core

## Integrator card

- **Exact claims / labels.** (1) `PROVED` (independent exact arithmetic replication): the B4 character/Hom tables, ambient weight-6 multiplicity `1373`, explicit `C_6=6` and `Lambda^2` tensor-word witness, Eulerian/Faulhaber channel closed forms, raw-factor identity, fractional-`kappa` channel sums, unique minimal subtraction `{0,4,5}`, sharp weighted-norm counterexample, tower-martingale bounds, minimax value `U_2(1)=(101-14 sqrt7)/108`, seed constants/log bracket, and consumer-DAG non-reachability all pass fresh checks: **90 PASS / 0 FAIL**. (2) `ERRATUM` (three minor display-only seed errata, none load-bearing): compact sigma identity in the weighted-norm report has an extra `-theta`; its per-step `B_j` display has `a^{w-5-theta}` instead of `a^{w-5+theta}`; the sharp-envelope text gives `N_c=Q/delta-1` instead of `(Q/delta-1)/log L` (code correct). (3) `ERRATUM` (new-wave): the finite-volume report's Jensen-based lower bound `rho_B>=exp(-beta N_P)` is invalid (Jensen bounds `Z_B` below, giving an upper tail bound on `rho_B`); correct lower bound remains `exp(-2 beta N_P)>=exp(-48 beta n^4)` with exact `N_P=6n^2(n+1)^2`. (4) `REFEREE VERDICT` on the new weight-6 multiplicity dispute: nonvanishing of the physical first-order channel is `PROVED` by explicit witnesses; the rigorous upper bound is `<=1048` through the 590-dimensional bosonic/Bianchi quotient (the quoted `1373` is only the unsymmetrized ambient overcount); the claimed exact physical value `889` depends on a probabilistic modular-rank kernel certificate and remains `PROVED-CONDITIONAL`/contested against the rigorous open interval `[1,1048]`.
- **Scope.** Finite representation theory, exact rational/polynomial algebra, finite probability/tower models, finite-volume lattice combinatorics, and source-locked conditional DAGs. **Actual 4D SU(2) Wilson `(I1)`, density floor, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`, Ward/F3, scalar/frame E1, Wightman reconstruction, mass gap and Clay remain `OPEN`.**
- **Constants.** `dim V4=21`, `dim V5=120`, `dim V6big=780`; ambient Hom row `(0,1373,0,6841,0,19142,0)`; physical bosonic quotient bound `(0,1048,0,5202,0,14534,0)`; claimed jet-quotient value `(0,889,0,4413,0,12326,0)` (conditional on the 90-dimensional kernel certificate); nonzero witness value `240=6*40`; subtraction `{0,4,5}` dim `142` (`141` connected); `sigma=1`, `kappa<1`; `N_P=6n^2(n+1)^2`, `N_P(1)=24`, correct lower `exp(-2 beta N_P)>=exp(-48 beta n^4)`; `U_2=(101-14 sqrt7)/108`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `log(3425/3416) in (26311/10^7,26312/10^7)`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (**TOTAL PASS 90 FAIL 0**); `CLAIM.md`.
- **One-line public summary.** An independent referee rerun confirms the finite representation, channel-subtraction, weighted-norm, minimax and DAG core (90/90 checks), records three display-only seed errata plus a finite-volume Jensen sign erratum, and rules the new weight-6 channel survives in the physical dictionary while the exact multiplicity remains bounded not settled.
- **Opening exploited.** Seed campaign synthesis on weight-6 B4 channels and the channel/subtraction theorem; weighted conditional-expectation/density report; weighted norm/channel-margin report; scale-adaptive consumer-DAG report; minimax correction; and the new-wave physical weight-6, exact block-count, history-weight, first-order witness and Ward/F3 cut-set reports.
- **Ledger item moved.** Cross-cutting referee verdict on C14-L2 and C14-L3 (ambient `1373` is not a physical multiplicity; physical nonvanishing `PROVED`, rigorous upper `1048`, claimed exact `889` conditional; `sigma=1`, `kappa<1` stand) and scope/erratum verdicts on C14-L1/L6 (`N_P` exact, `768->48` lower constant, Jensen sign error) and C14-L4/L8 (conditional DAG and minimal open leaves confirmed; actual Wilson still `OPEN`).

---

## 1. Opening exploited -> result -> ledger change

The campaign's strongest accepted claims were the B4 weight-6 selection/multiplicity adjudication, the exact channel/subtraction theorem `sigma(w,d;kappa,theta)` with minimal `{0,4,5}` subtraction, weighted norm/floor criteria, exact seed/minimax arithmetic, and the Ward/F3-to-reconstruction consumer DAG. This lane independently re-derived each finite/algebraic claim from scratch (no upstream import, exact `Fraction`/integer arithmetic) and then refereed the new-wave results that revise those claims.

**Result.** The seed finite/algebraic core survives unchanged at 90 independent checks. Three minor textual errata are displayed in §3. The new-wave contributions change the multiplicity/constant ledger: (i) the physical weight-6 dictionary is smaller than the 780-dimensional ambient space; (ii) the first-order `d_C=6` channel is nonzero in the actual dictionary, so `sigma=1`, `kappa<1` remain correct; (iii) the exact physical multiplicity is **not** settled across the new reports (`889` claimed by probabilistic rank vs rigorous `[1,1048]`), and the finite-volume lower constant is `48`, not `24`, because of a Jensen direction error.

---

## 2. Independent replication of the seed core (90/90)

Sections in `checks.py` / `checks.log`:

- **S0 B4 representation theory.** Re-enumerated all 384 signed permutation matrices, computed characters of `R4`, `Lambda^2`, `Lambda^3`, `L3=(R4 x Lambda^2)/Lambda^3` (dim 20), `DF84=R4 x Sym^2(Lambda^2)` (dim 84), `V4`, `V5`, `V6big`, `Lambda^3(Lambda^2)`, `J4amb`. Exact inner products reproduce `Hom(Sym^m R4 x R4,V4)=(0,3,0,12,0,31,0)`, `Hom(...,Lambda^2)=(0,1,0,3,0,8,0)`, `Hom(R4 x V4,V6big)=0`, `Hom(R4 x V4,V5)=53`, `Hom(R4 x V4,Lambda^2)=0`, the Taylor-order row `Hom(Sym^m R4 x R4 x V4,V6big)=(0,1373,0,6841,0,19142,0)` for `m=0..6`, and the degree-5 quotient tables `DF84=(3,0,22,0,71,0)`, `V5/DF84=(0,0,4,0,18,0)`.
- **S1 Explicit words.** `C_6=6`, invariant under all 384 B4 elements plus rational rotation/reflection; the printed integer linear su(2) connection independently evaluates to `A=(40,-399,-251,-61,106,124)!=0`.
- **S2 Channel algebra.** Eulerian/Faulhaber closed forms of the log-power channel sums verified exactly on 1,400 rational coefficient identities; raw factor identities on 20 `(L,N)` grids including `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)`; 1,296 exact fractional-`kappa`/`theta` sum cases over `L=16,81`; threshold `m_min=floor(4+kappa-theta)+1`; adaptive `sigma=1+frac(kappa)`; endpoint `P=0` ratio `<=1`; subtraction lattice enumerations give exactly four passing prefix sets with unique inclusion-minimal `{0,4,5}` (`{4,5}` connected).
- **S3 Weighted norms and tower.** Brute-force finite split-atom `0/1` test functions confirm `||wP_G||_{L1->L2}=max w p^{-1/2}` and `||wP_G||_{L1->Linf}=max w/p`; the `m=k^2, p=1/k^2, w=1/k` family has uniform `L1->L2` norm `1` while `C_WPD=k->inf`; exact uneven binary tree confirms `q<=p`, `CP>=2^{-(N-j)}`, martingale identity, `E[q_{0,N}]=kappa_N`, with balanced `M`-way equality `CP=M^{-(N-j)}`.
- **S4 Minimax and seed constants.** Exact `Q(sqrt7)` arithmetic gives `U_2(1)=(101-14 sqrt7)/108` at `t*=(4-sqrt7)/3`, `U_2 in (9/16,19/32)`, `f''>0`, `V`-iterates `3/4,39/64,8463/16384`; literal universal-bound counterexample `X=1,w=1` gives `1>4/(N+4)`. Seed constants and `3/274+1/274=2/137` check; rational atanh bracket certifies `26311/10^7 < log(3425/3416) < 26312/10^7`.
- **S5 Consumer DAG.** Base 21-node DAG and augmented 26-node refinement DAG acyclic; `I1`/`OPE` are not ancestors of reconstruction; `H`/`E` is not an ancestor of Ward/F3; reconstruction ancestors include `I2,H,SEED`; no backward edge from `I2` into the refinement route.

---

## 3. Errata (display/minor, no downstream reversal)

1. **Compact sigma identity (weighted norm/channel-margin report, Theorem 3A voided display).** The display `sigma=max(7-w-theta,7-d+kappa-theta)=7-min(w+theta,d-kappa+theta)-theta` has an extra `-theta`: at `w=7,d=5,kappa=0,theta=1` the max is `1`, the printed expression is `0`. Correct compact form: `7-min(w,d-kappa)-theta`. All threshold, `m_min`, endpoint and `Raw` formulas use the correct max and are unaffected.
2. **`B_j` exponent sign (same report).** The displayed `B_j=beta_N a^{w-5-theta}...` conflicts with `Raw=a^{w-7+theta}...` and with the derived `R_j=a^{1+theta}...`. Correct is `a^{w-5+theta}`. The final `R_j`, `eta_max=m-4+theta-kappa`, threshold and window use `+theta` and are correct. This independently confirms the erratum noted in the new first-order/channel report.
3. **Envelope maximizer (sharp-constants report, Theorem 2 text).** For `F(N)=L^{-delta N}(1+N log L)^Q`, the stationary maximizer is `N_c=(Q/delta-1)/log L`, not `Q/delta-1`; the continuous maximum value `e^delta(Q/(e delta))^Q`, the endpoint criterion and the `Theta(delta^{-Q})` blow-up law are correct. The check script already uses the `/log L` formula; only the text/comment is wrong.
4. **Finite-volume sharpness and constant (new-wave adjudication).** Exact block counting gives `|U_B|=4n^3(n+1)` and `N_P=6n^2(n+1)^2`, so `N_P(1)=24`, not `384`; the seed chain `N_P<=24(n'+1)^4<=384 n'^4` is valid but loose, and the "sharp at `n'=1`" claim refers only to the loose last inequality.
5. **Jensen sign error in the new finite-volume report.** That report claims `E[S_B]=beta N_P` and Jensen gives `Z_B>=exp(-beta N_P)` hence `rho_B>=exp(-beta N_P)`. Jensen gives a lower bound on `Z_B`, which gives an **upper** bound on `rho_B=e^{-S_B}/Z_B`; it cannot lower-bound `rho_B`. Correct: `e^{-2 beta N_P}<=rho_B<=e^{beta N_P}`, so the sharp crude lower bound is `exp(-2 beta N_P)=exp(-12 beta n^2(n+1)^2)>=exp(-48 beta n^4)` (improvement `768->48`, factor `16`, all from counting), matching the history-weight report's corrected bound.

---

## 4. Referee verdict on new-wave weight-6 multiplicity dispute

Three new reports give different values for the actual first-order `m=1,w=6,d_C=6` channel:

- **Nonvanishing in the actual dictionary (`PROVED`).** Two independent explicit witnesses are supplied: the weight-6 word `A_{mu nu}=O_{mu nu}-O_{nu mu}` with frame metric gives `Phi(T_{01} x g)=6*A_{01}=240!=0`, and a direct degree-6 local polynomial `partial_1^2<F_{01},F_{01}>` evaluates to `2` on a noncommuting-free connection. Both live in the actual local-polynomial dictionary, so the first-order channel cannot be removed by B4, Bianchi/Ricci or invariant-polynomial relations. This settles the qualitative C14-L3 decision: `sigma=1`, `kappa<1` after `{0,4,5}` subtraction.
- **Upper bound (`PROVED`).** Exchange symmetry of the two `DF` letters and the Bianchi quotient give a 590-dimensional bosonic ambient `V6bos=Lambda^3(L2) + [L2 x Sym^2 R4 x L2] + Sym^2(L3)` surjecting onto `V6`; exact characters give `Hom(Sym^1 R4 x R4 x V4,V6bos)=1048` and higher row `(0,1048,0,5202,0,14534,0)`. Thus `m_1<=1048` rigorously. The `1373` figure is the unsymmetrized 780-dimensional ambient overcount (difference `705-380=325`); quoting `1373` as a physical upper bound is correct but strictly weaker.
- **Claimed exact value `889` (`PROVED-CONDITIONAL` / not independently certified).** The physical-dictionary report claims kernel dimension `90`, `dim V6=500=20+6*45+210`, and exact physical Hom row `(0,889,0,4413,0,12326,0)`. Its rank certificate uses deterministic pseudo-random connection-jet samples over two 61-bit primes with Schwartz-Zippel error bound, not exact deterministic elimination over `Q`; if its 90-dimensional kernel identification is accepted, the character identity indeed gives `889=1048-159` (and `484` ambient maps killed). Absent an independent deterministic kernel proof, the exact value remains between the explicit lower bound `1` and the rigorous upper bound `1048` (`<=889` if the kernel certificate is accepted), and the other new report's `[1,1048] OPEN` statement is the safe scope label. This disagreement is a genuine ledger conflict for the Chief: do not export `889` as an unconditional exact multiplicity.

---

## 5. Exact scope verdict

- **PROVED (finite/exact/abstract):** all checks in §2; physical nonvanishing of the first-order `d_C=6` channel via explicit witnesses; `{0,4,5}` unique minimal subtraction; `sigma=1`, `kappa<1` under `{0,4,5}` subtraction; exact `N_P=6n^2(n+1)^2` and `rho_B>=exp(-2 beta N_P)>=exp(-48 beta n^4)`; `(IB_eta)` window `(0,1-kappa)`/`(0,1-kappa]` for net log `<=0`; minimax `U_2`; seed arithmetic; source-locked DAG acyclicity and non-reachability.
- **PROVED-CONDITIONAL:** physical multiplicity `889` on the kernel/rank certificate; conditional Ward/F3/scalar-Wightman chain from named open inputs; scalar reconstruction needs `E+I2` (not `I1`, not a separate E1); frame E1 still needs extra two-frame `(SD)`, Ward-on-frame and `(AN)`.
- **ERRATUM:** §3 items (display sigma, `B_j` sign, `N_c`, `n'=1` sharpness, Jensen direction).
- **OPEN:** exact physical multiplicity if the kernel certificate is not accepted; actual 4D SU(2) Wilson `(I1)`, density/operator-representative floor, `(H-OPE-ext)`, exact Wilson coincident subtraction/coefficient vanishing, `(I2)`, `E`, Ward/F3 and E1 as actual theorems, reconstruction, mass gap; Clay problem.

---

## 6. Reproducibility and credits

Run from this lane directory: `python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files); it rewrites `checks.log` with **TOTAL PASS 90 FAIL 0**. Independent replication used no upstream code or data; upstream reports and Smith TeX locators were read as claims only. Credits (context only, no proof input): Smith manuscript Zenodo `24094979` (CC-BY-4.0); existence-package and comparator credits as in the seed reports; no unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
