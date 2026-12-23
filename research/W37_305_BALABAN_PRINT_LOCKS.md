# Balaban print-lock ledger, the B4+ interface, and the UV-to-OS consumer budget

**Scope.** Primary-text audit of the Balaban 1984-89 lattice-gauge RG corpus as used by Smith's 2026 existence construction: `beta_B` and `(B4)`, Remark 4.7 and its dependency edges, `E_+`/`E_-` independence, OS axioms E1/E4, and the Wightman chain. Labels: `PROVED` = exact algebra or finite check performed here; `PROVED-CONDITIONAL` = from explicitly named readings; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`. All primary-text checks use publisher-PDF OCR extracts, not human page images; displayed `(2.6)-(2.9)` and `(0.31)` are OCR-garbled, so formula content is not certified by OCR. No claim here closes a 4D SU(2) Wilson step: `E` (Hyp. 10.16 = positive gap), `(I1)`, `(I2)`, literal L10, all-field E1/E4/Wightman, and the mass gap remain `OPEN`.

## 0. Verdict

1. **Locators reproduce at OCR level (`PROVED` about the shared OCR extracts).** CRE (CMP 119): literal `0.33` occurs exactly twice, p.246 (non-adopted second `epsilon_0`, not p.248) and p.262 (Theorem 1 `(I.0.33)`); literal `0.31` occurs 0 times; `(2.6)` with "beta_0>0 can be chosen arbitrarily small" is on p.255; `(2.45)` summation on p.263. LF2 (CMP 122 II): Theorem 1, "has not been published yet" and literal `0.31` are on p.355; "with the constants E_-, E+ independent of k, T_eta, U_k" is on **p.356**; "take beta_0 = 1/7" is on **p.389**. LF1 has neither label. RG1 (CMP 109): `0.31` occurs once, in Theorem 2, which starts on **p.259** (not p.260).
2. **One source-reading lock remains open (`PROOF SKETCH WITH GAPS`).** Smith's Remark 4.7 replacement of literal two-sided `(0.31)` by pairwise comparisons `(2.6)`, summation `(2.46)`, upper half of `(0.31)` at every step and lower half on windows of length `>= n_0 = ceil(8E/A_L)` is explicitly "not a printed statement". Conditional on this reading and `0<beta_B<=1/7`, Prop. 4.30 / Thm 4.8(v) is `PROVED-CONDITIONAL`.
3. **Three formal statement locks remain in the Smith snapshot (`PROVED` presence).** `sec03.tex:213-228` `(B4)` still assumes literal two-sided `(0.31)` and omits `beta_B`; `gamma` is fixed at line 606 before `beta_B` is introduced at line 2673; `sec03.tex:2674` says `kappa_*>6` while printed CRE p.263 has `kappa_0>=7` (Lean already uses `7 <= kappa_s`). Lean `BalabanB4.lean:80`, `UVStability.lean:262`, `Extensive1.lean:339` still carry `0 <= betaB` (no `beta_B<=1/7`).
4. **`E_+`/`E_-` independence is now primary-text supported (OCR) and its exact constant budget is extracted.** LF2 p.356 prints `E_-, E_+` independent of `k, T_eta, U_k`, supporting the uniformity clause of Smith `(B4)/(0.1)`, `s03:lem:F14` (`E_*=E_+`), the fixed-box constants `C_B(S,h)`/`D_N`, and `s04:lem:extensive` (`K_T = M_B^4(E_+ + E_- + c_A h + 4 log(1/nu_G(O)))`, "which is uniform"). But the bound is extensive only: at `S=2, h=e^{20}, c_A=E_*=1, E_-=0`, `log10 C_B >= 5.3940e10`, the displayed defect bound is `>= 2.484e11`, i.e. `~1.7016e13` times the target `2/137` (`NUMERICAL`). It moves no quantitative mass-gap target.
5. **Transferable lemma - the B4+ interface (`PROVED` algebra).** `band(Thm 4.8(ii)) + (4.28) + 0<beta_B<=1/7 + kappa_*>=7` implies the six explicit properties `(P1)-(P6)` below; this is exactly the input form replacing literal `(0.31)` in Prop. 4.30 and CRE/LF1/LF2. It moves `T48_5` / Thm 4.8(v) UV stability to conditional on the Remark 4.7 source reading only, and gives a concrete patch for Lean `BalabanB4.Statement`/`UVStability.hyp_of_flow`.
6. **Exact OS-side dependency cost (`PROVED` dependency logic).** `E => E4_coord(rate m)` (no `(I2)`); `E and (I2) => E1_scalar(D_0, S_{n,neq})`; `E and (I2) + existence chain => Wightman_scalar` on `H_0` for `D_0` only; all-field/frame E1 additionally needs unproved `(SD)_2frame`, Ward on frame lists and `(AN)_frame`. Neither E1 nor E4 implies the other in general.

## 1. Primary-text locator ledger (Balaban 1984-89; OCR extracts)

The load-bearing corpus is CMP 95/96/98/99/102/109/116/119/122 (1984-89). Balaban's 1982 items are 2D/3D Higgs RG papers, not load-bearing for Smith (B1)-(B4), and were not locally extracted or audited here.

| Item | Locator | Status |
|---|---|---|
| CRE second `epsilon_0` choice `(0.33)[I]`, first adopted | p.246 | `PROVED` extract check; p.246 not p.248 |
| CRE Theorem 1 hypothesis `(1.0.33)` | p.262 | `PROVED` extract; second literal `0.33` |
| CRE literal `0.31` | 0 occurrences | `PROVED` count |
| CRE `(2.6)` + "beta_0>0 can be chosen arbitrarily small" | p.255 | `PROVED` locator; display OCR-garbled |
| CRE `(2.7)-(2.9)` | pp.255-256 | labels only; OCR-garbled |
| CRE summation `(2.44)-(2.46)`, "kappa_0>=7" | p.263 | `PROVED` locator |
| LF2 Theorem 1; "has not been published yet"; literal `0.31` | p.355 | `PROVED` locator |
| LF2 `E_-, E_+` independent of `k, T_eta, U_k` | p.356 | `PROVED` locator; supports Smith B4 |
| LF2 "take beta_0 = 1/7" | p.389 | `PROVED` locator; example, not boundary |
| LF1 `0.31`/`0.33` | 0/0 | `PROVED` count |
| RG1 Theorem 2 + `(0.31)` display | p.259 | `PROVED`; corrects p.260 citations |
| Smith TeX `(B4)` literal `(0.31)`, no `beta_B` | `sec03.tex:213-228` | `PROVED` lock present |
| Smith Remark 4.7, `p.246`, `n_0=ceil(8E/A_L)`, "not a printed statement" | `sec03.tex:558-598` | `PROVED` text; reading `PROOF SKETCH WITH GAPS` |
| Smith `beta_B in (0,1/7]`; `kappa_*>6` | `sec03.tex:2673-2674` | `PROVED`; patch to `kappa_*>=7` |
| Smith `E_pm` independent of `k`, torus, configuration | `sec03.tex:226-227` | `PROVED`; backed by LF2 p.356 OCR |
| Smith `K_T = M_B^4(E_+ + E_- + c_A h + 4 log(1/nu_G(O)))`, "which is uniform" | `sec04.tex:2376-2377` | `PROVED` downstream consumer |
| Lean `BalabanB4.lean:80` `0<=betaB`, `7<=kappa_s`, `Em Ep` outside all quantifiers; `UVStability.lean:262`, `Extensive1.lean:339` `0<=betaB` | Lean snapshot | `PROVED` presence; formal lock on `betaB`; `E_pm` independence already encoded |

## 2. `beta_B`, `(B4)` and exact constants

**Printed inputs.** CRE p.255 after `(2.6)`: "where n>m, and beta_0>0 can be chosen arbitrarily small, if g is sufficiently small." LF2 p.389: "(for example, take beta_0 = 1/7 ...)." Smith `sec03.tex:2673` sets `beta_B in (0,1/7]`; Prop. 4.30 assumes `D' gamma^2 <= (1+beta_B)^2-1`, `2E gamma^2 <= 1-(1+beta_B)^{-2}`, `(gamma^2+C_{kappa_*}) gamma^4 <= theta_B`, with `D'=(3/2)A_L+2E`, `A_L=c_G log L`, `C_nu=2^{nu/2+1}/(A_L(nu-2))`.

**Exact checks (`PROVED`, Fraction arithmetic).**
- At `beta_B=1/7`: `R1=(1+beta_B)^2-1=15/49`, `R2=1-(1+beta_B)^{-2}=15/64=R1/(1+beta_B)^2`.
- `beta_B=0` makes both `R1=R2=0`; both `D' gamma^2<=0` and `2E gamma^2<=0` fail for `gamma>0` (Smith notes only the first).
- For every `beta_B>0`, `R1=beta_B(2+beta_B)>0`, `R2=R1/(1+beta_B)^2>0`; with exact sample `A_L=1,E=1/4,theta_B=1,C=1/10`, the rational witness `q=gamma^2=min(R1/D',R2/(2E),10^{-12})` satisfies all three conditions for `beta_B in {1/7,1/10,1/100,1/1000,10^{-6}}`. `q_max(beta_B)=min(R1/D',R2/(2E),q_3)` with `q_3` the unique positive root of `q^2(q+C)=theta_B` is nondecreasing on the tested grid and ~ `min(2/D',1/E) beta_B` as `beta_B->0+`.
- **Strict slack (`PROVED`):** with `A_L=1,E=2,D'=11/2`: (report) `beta_B=3/10,gamma=1/3,h_1=13` fails Smith's second condition (`4/9 > 69/169`) but satisfies sharpened `(2E-A_L/2)gamma^2=7/18<=69/169` and `(2E-A_L/2)/h_1=7/26<=69/169`; (report) `beta_B=1/10,gamma=1/5,h_1=29` fails Smith's first condition (`11/50 > 21/100`) but satisfies terminal `D'/h_1=11/58<=21/100`. These relax sufficient conditions only; no conclusion changes. Caveat: `1/h_1` slack applies to the terminal pair ending at `n=N`; intermediate steps use the uniform `gamma` bound.

**B4+ interface (`PROVED` algebra; source reading `PROOF SKETCH WITH GAPS`).** Let fixed data, `A_L>0`, `E>0`, `D'=3/2 A_L+2E`, `theta_B>0`, `kappa_*>=7`, `beta_B in (0,1/7]`, `gamma>0` satisfy `s03:eq:gamma` and `s03:eq:gammaUV`, and let `u_k=g_k^{-2}>=gamma^{-2}` satisfy the trajectory band `½A_L(n-k)-2E <= u_k-u_n <= (3/2)A_L(n-k)+2E`. Then:
- **(P1) comparisons (2.6):** `g_n <= (1+D'g_n^2(n-m))^{1/2} g_m <= (1+beta_B)(n-m)^{1/2}g_m` and `g_m <= (1+beta_B)g_n` for all `m<n`.
- **(P2) summation (2.46):** `sum_{j<=n} g_j^{kappa_*} <= (gamma^2+C_{kappa_*}) gamma^4 g_n^{kappa_*-6} <= theta_B g_n^{kappa_*-6}` (algebra needs only `kappa_*>6`; use `kappa_*>=7` for print fidelity).
- **(P3) upper half (0.31) at every step:** `u_k <= h+(3/2 c_G+2E/log L)m log L`, `m=N-k>=1`.
- **(P4) lower half with ½c_G m log L:** `u_k >= gamma^{-2}+½c_G m log L` for all `m>=1`.
- **(P5) strengthened lower window:** `u_k >= h+¼c_G m log L` for all `m>=n_0:=ceil(8E/A_L)`.
- **(P6) envelope:** `g_k <= gamma_k := (gamma^{-2}+½c_G(N-k) log L)^{-1/2}`.

**Sharpness of `n_0` (`PROVED` for the band system).** With `A_L=1,E=1,gamma=1/2,h=6,N=10`, `u=[9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6]` satisfies every pair band inequality, all `u_k>=4`, and `u_j >= ½(u_n+A_L(n-j))`, with `u_{N-1}-u_N=-3/2<0`. It fails `u_k >= h+¼m` for exactly `m=1..7`, attains equality at `m=8=n_0`, and satisfies it for `m=9,10`. Deficit `2E-½A_L m<=2E` is confined to `m<n_0`, independent of `N`: the last-`n_0` lower half of `(0.31)` cannot be recovered from the band. Equivalence `½A_L m-2E >= ¼A_L m <=> m >= 8E/A_L` checked exactly on sample constants.

**Patch list (formal, not analytic).**
- L1: restate `(B4)` as B4+ (P1)-(P6) with `0<beta_B<=1/7`; cite CRE p.255/p.263, LF2 p.356/p.389; keep Remark 4.7 explicitly a reading.
- L2: choose `beta_B in (0,1/7]` before `gamma`; propagate `0<beta_B and beta_B<=1/7` to Lean `BalabanB4.lean:80`, `UVStability.lean:262`, `Extensive1.lean:339` and downstream `0<=betaB` sites.
- L3: set `kappa_*>=7` in TeX `sec03.tex:2674` to match CRE p.263 and Lean `7<=kappa_s`.
- L4: add LF2 p.356 `E_pm` sentence to B4 citation notes.
- L5: prior hygiene: B1 cite `Bal85v` (VAR) not only `Bal85b`; narrow B2 "Theorems 3.1-3.12" (Thm 3.12 has covariant-Laplacian exception; `(3.132)` printed without proof, bypassed by Lemma 4.22(O1); unprinted `C^{-1}` walk clause removable); `HD=0` only at zero-current critical points.
- L6: page nits: RG1 Thm 2 p.259 (not p.260); CRE alternative `epsilon_0` p.246 (not p.248).

## 3. Remark 4.7, dependency edges and `E_±` budget

**Occurrence sweep (`PROVED` counts).** CRE `0.33`=2 (p.246, p.262); CRE `0.31`=0; LF2 `0.31`=1 (p.355), `0.33`=0; LF1 both 0; RG1 `0.31`=1 (p.259). The formulas `(2.6)-(2.9)` and `(0.31)` are OCR-garbled; only labels, page positions and prose are verified. So `Remark 4.7 => Thm 4.8(v)` stays `PROVED-CONDITIONAL` on the source reading; the source reading is `PROOF SKETCH WITH GAPS` (no line-by-line CRE/LF1/LF2 sweep; external Shoal issue #941 tracks a page-image reading request for LF2 p.355).

**Dependency graph (acyclic, 31/31 nodes):**
```
B1,B2,B3 -> T48_14
T48_14 + (4.28)/band + beta_B>0 + R47 reading -> B4+ -> T48_5 (Thm 4.8(v))
B4 density (0.1); E_± independent (LF2 p.356) -> F14 reserve (E_*=E_+)
                                              -> C_B(S,h), D_N bound
                                              -> s04:lem:extensive K_T (uniform)
(I1) -> Thm 7.43 OPE -> Thm 1.1(c)
(I2) -> (FT) -> Thm 8.46 Ward/F3 -> Thm 1.1(d)
E := Hyp 10.16 -> E4_coord (component; no I2)
E and (I2) -> E1_scalar(D_0,S_{n,neq})
E and (I2) and E1_scalar -> Wightman_scalar on H_0 (D_0 only)
E and (I2) and (SD)_2frame and Ward_frame and (AN)_frame -> E1_frame [OPEN]
```
No edge exists from external formal packages to any Smith node; no edge from `E_±` independence to `E`, `(I2)`, E1, E4, or any gap target. E1 and E4 are independent in general.

**`E_±` independence and constant budget.** LF2 p.356 after `(0.1)`: "with the constants E_-, E+ independent of k, T_eta, U_k" (OCR `fe` for `k`). Smith `sec03.tex:226-227` states `E_pm` independent of `k`, torus and configuration; Lean `BalabanB4.Statement` puts `Em Ep` outside all `ell',N,beta,k`. Downstream uses: `s03:lem:F14` sets `E_*=E_+`; Prop. 4.32 proof defines `ell_{S,h}=min{exp(-(c_A h+E_-)S^4) nu_S(near-id), exp(-E_* S^4)}`; `s04:lem:extensive` has `K_T=M_B^4(E_+ + E_- + c_A h + 4 log(1/nu_G(O)))`, "which is uniform". Scope is extensive-density uniformity only; it yields no finite-size excess. At `S=2, h=e^{20}=4.851651954e8, c_A=E_*=1, E_-=0`: `16S^4[E_*+max(E_*,c_A h+E_-)] = 256(1+e^{20}) ~ 1.242e11`, `log10 C_B >= 5.3940e10`; `D_N <= 32 max(E_*,c_A h+E_-) S^4 ~ 2.484e11`, i.e. `~1.7016e13` times `2/137=0.0145985...` (`NUMERICAL`). Hence `E_±` independence is additive/extensive bookkeeping, not a small-box seed and not a mass-gap input. Public claims that `E_±` torus-independence is unverified are superseded at OCR level.

## 4. E1/E4, Wightman and counterexamples

- **E4 coordinate:** `Prop. 11.2(E4)` (`sec10.tex:200-211`) -> `Thm 10.88(iii)` coordinate case -> only translations and `B_4` covariance beyond Hypothesis 10.16 (`E`). `thm:rate`/Thm 10.18 identifies `E` with a positive spectral gap/mass gap. Status: `PROVED-CONDITIONAL` on `E`; unconditionally `OPEN`; no `(I2)`.
- **E1 scalar:** `Prop. 11.2(E1)` (`sec10.tex:194-198`) -> `thm:euclidean(ii)`; `F4` gives scalar-sector gap/clustering `(AN)`, `F3` = stress-tensor Ward identity `Thm 8.46` (`sec07.tex`, assumes `(I2)` via Prop. 8.35) gives canonical contact `K=0`; `spin-form` gives `SO(4)` covariance on `S_{n,neq}`. Status: `PROVED-CONDITIONAL` on `E+(I2)` + existence chain; unconditionally `OPEN`; scalar `D_0`, noncoincident tests only.
- **Frame/nonscalar E1:** `thm:euclidean(iii)` additionally needs unproved `(SD)` on two-frame lists, Ward on frame lists, `(AN)` on frame lists.
- **Wightman:** `Thm 11.5` (`sec10.tex:447-471`) gives Poincare representation and operator-valued tempered distributions for `O in D_0` on `H_0`; proof `sec10.tex:581-583` explicitly disclaims restriction across spatial coincidences and sharp-time operator fields; consumes E1 hence `E+(I2)`. Standard all-field Wightman `OPEN`.
- **Independence (`COUNTEREXAMPLE`, finite-lattice witness `NUMERICAL`):** (a) anisotropic massive Gaussian on `T_12^4` (`t_time=2,t_space=1,m=1`): reflection-positive (min bond eigenvalue `+5.60e-3`), translation/cubic invariant, exponential clustering in all coordinate directions (rates `0.693,0.962`), yet `C(e_0)=0.0237308 != C(e_1)=0.0134206` (`E4` not `E1`). (b) massless 4D free scalar: RP, O(4)-covariant, unique vacuum, but `G_0(te_0)=1/(4pi^2 t^2)`, effective rate `2log((t+1)/t)->0` (`E1` not `E4`). (c) sharp-time `:phi^2:` variance `~c_g M^4` diverges despite `E0'+E1+E2+E3+E4`+unique vacuum.
- **External October formal package (credit below):** per-phase/per-component Wightman and component OS including qualitative clustering in its own project definitions; independent OS bridge only for the centered stress-trace scalar hierarchy on diagonal-flat tests; no mass gap/uniform rate, no mixed clustering, no unique mixed vacuum, no standard all-field OS/contact test space, no uniqueness of infinite-volume limit; own RG/scheme not matched to Smith. It proves none of `beta_B`, Remark 4.7, `(I1)`, `(I2)`, `E`, E1/E4/Wightman for Smith. `RED FLAG` if cited as closure.

## 5. External context and credits

None of the verified external artifacts below supplies a Smith print-lock discharge or a 4D pure-YM mass-gap proof.

- **Shoal** (`shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>): open verification/reading project, not a proof. Issues #8 (V-2) mode-separated isolated Linux rerun plus second-party rerun; #11 (V-5) full Alpoge-Sussman build 12,589 modules ~9h54m, axioms `propext, Classical.choice, Quot.sound`; frozen public statement satisfied by a free field. Credit Shoal, issues #8/#11; issue #941 asks for page-image reading of Balaban LF2 p.355 (our OCR brackets the sentence at p.355; still not a page image).
- **October 2026 external Lean package:** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission`, 9,477 Lean files / 9,508 blobs, Apache-2.0. Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`; committee statements 3 and 4; explicitly **no unique infinite-volume limit and no mass gap**. Credit an external public claim, Apache-2.0 (keep LICENSE/NOTICE/THIRD_PARTY), cite pin + Shoal issue #8.
- **L. Alpoge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (12,591 Lean files; license **None**): SU(2), subsequential, one observable, OS axioms, asymptotic freedom; cite only, no licence file; do not copy files.
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, ~194,300 lines, no `sorry`, standard axioms, no hypotheses; pushed 2026-12-22): 3D abelian Higgs/scalar QED3 subsequential continuum+infinite-volume limit, reflection positivity, gap `m/delta_0>0`, nontrivial, non-free four-point; companion Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0). Not 4D pure Yang-Mills; uses Balaban 1982/BIJ 1985 and Scott Armstrong's `balaban-lean`.
- **S. Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0; block-average/RG Lean infrastructure, O(N) spin-model RG in progress) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0; map + drafts, explicit no-gap/no-uniqueness scope); **M. Hairer et al.**, `hairer/humanise-yang-mills` (CC-BY-4.0; PR #339 free-field control `YangMills.JointExistence` from a scalar generalized free field).
- **Bharat G. Srivats**, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0): Lean 4 machine-checked Wilson area law and exponential clustering at strong coupling (`SU(N)`, `d>=2`, `4n|beta_W|<1`), 664 theorems, zero `sorry`, axiom gate; `YMStatement`/`YMReview` explicitly not the Clay problem. Strong-coupling templates only, not weak-coupling gap.
- **AIdevsmartdata** `yang-mills-lean-statement` (Apache-2.0; candidate `ClayYM` with guards, definitions only) and **A. R. Cohen**, "One phase or many?" (one-phase equivalences inside the formal hierarchy; cite only).
- Balaban corpus DOIs: CMP 95/96/98/99/102/109/116/119/122 (1984-89), per `research/LITMAP.md`.

## 6. Public errata to apply

| Public file | Stale | Correction |
|---|---|---|
| `research/UV_OS_RECONSTRUCTION.md` | `beta_B>0` "OPEN until that check"; p.246 vs 248 "page discrepancy"; alternative `epsilon_0` "on p.248 (Smith cites p.246)"; "secondary transcription"; subject to print check | CRE p.255 / LF2 p.389 primary-text OCR supports `beta_B>0` (`PROVED-CONDITIONAL` on OCR; page-image open); alternative `epsilon_0` is **p.246** (not p.248); add LF2 p.356 `E_±` independence; RG1 Thm 2 p.259; Remark 4.7 remains reading `PROOF SKETCH WITH GAPS` |
| `research/SMITH_RG_CLOSURE_ROUND2.md` | p.248 / "Smith cites p.246 - page mismatch to check" | Change to **p.246**; add LF2 p.356 `E_±`; note `kappa_0>=7` print fidelity vs TeX `kappa_*>6`; RG1 Thm 2 p.259 |
| `research/L10_RECONCILIATION.md` | "still needing a human print line-check"; "Corroborated secondary; print check remains"; p.248 vs p.246 page check | Record OCR-level primary-text locators; p.246; add LF2 p.356 `E_±`; keep Remark 4.7 line-audit open |
| `research/BALABAN_INPUT_VERIFY.md` | lacks LF2 p.356 `E_±` sentence | Add LF2 p.356 `E_± independent of k,T_eta,U_k` and `s04:lem:extensive` `K_T` consumer; p.246 already correct |
| `research/UV_OS.md` (internal archive) | "RG1 CMP 109 Theorem 2 p.260"; "primary OCR checks confirm textual basis ... CRE p.255 (2.6)" | Theorem 2 is **p.259**; OCR confirms label/prose only, displays `(2.6)-(2.9)` garbled |
| `research/BALABAN_BRIDGE.md` (internal archive) | `E_±` "independent of the torus" "not independently print-verified" | Superseded by LF2 p.356 OCR (`independent of k,T_eta,U_k`); volume-uniformity obstruction (extensivity does not give finite-size defect) remains valid |

## 7. Reproducible checks and open blockers

Checks performed with pure Python stdlib: 109 PASS / 0 FAIL covering OCR page brackets/counts, Smith TeX/Lean lock presence, exact Fraction algebra (`R1/R2`, feasibility, earlier working reports, window witness `n_0=8`, exact threshold), Decimal budget (`log10 C_B>=5.3940e10`, `D_N>=2.484e11`, ratio `~1.7016e13`) and acyclic dependency graph (31/31 nodes).

**Open.** (1) Human page-image/line sweep of CRE/LF1/LF2 to confirm Remark 4.7's claim that literal last-`n_0` lower half of `(0.31)` is never used, and page-image legibility of `(2.6)-(2.9)` and LF2 p.356 `E_±`; Shoal #941 tracks LF2 p.355. (2) Apply formal locks L1-L3 to Smith TeX/Lean (`0<beta_B<=1/7` before `gamma`; B4 via B4+; `kappa_*>=7`). (3) Analytic blockers unchanged: `E` (mass gap), `(I1)`, `(I2)`, literal L10 (Balaban Thm 2 proof unpublished, LF2 p.355), frame E1 extra hypotheses, standard all-field Wightman/sharp-time fields. `E_±` independence and B4+ are print-lock infrastructure only, not breakthroughs; Clay problem `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
