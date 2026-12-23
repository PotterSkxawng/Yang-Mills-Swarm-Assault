# report - S Scout: Opening 13 (R1 `R_coh <= C n'^3` and seam orthogonality)

**Slot:** report · **Role:** S Scout · **Wave:** report · **Snapshot:** 2026-12-23 (IST)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` apply to mathematical claims. `QUOTE` marks an inherited author-reported result. Nothing below proves or refutes an actual 4D SU(2) Wilson step unless explicitly labelled; the Clay problem remains `OPEN`.

---

## 0. Verdict at a glance (one-screen scout map)

1. **Current target status: `OPEN` for actual 4D SU(2) Wilson; no top-tier/a candidate result closure.** The live Opening-13 target is the sharp diagonal coherence bound
   `R_coh(g) = ||Σ_x w_x(g)||² / D_coh(g) ≤ C n'^3` for **all** mean-zero gauge-invariant coarse `g`, **all** `β_W>0`, all orders, and all intermediate tower laws, where `D_coh(g)=Σ_x||w_x(g)||²`, `w_x(g)=P P'_x Jg`, `P=I-E[·|c]`, `Jg=g∘c`. Raw `R_coh≤C n'^2` is **dead** (`COUNTEREXAMPLE` in exact product-Gaussian and at leading Wilson `V_2` order); exponent `n'^3` is sharp and is exactly what the earlier working reports fixed-margin dyadic consumer needs when combined with the fibre margin `α_D=||D_block^{-1}||`.
2. **New exact result here (`PROVED`, pure `Fraction`, 141/141 checks):** in the local product-Gaussian testbed, for the **all-chaos single-pair Hermite family** `g_m=He_m(c)`,
   `||w_±||² = m! 2^{-m}(1-2^{-m})`,
   `||w_+ + w_-||² = m! 2^{1-m}(1-2^{1-m})`,
   `R_coh(g_m)/n'^3 = (1-2^{1-m})/(1-2^{-m})`,
   `A(g_m) = m![1+(1-2^{1-m})/n']`,
   `N/(n'^6 A) → K_m = (2^{m-1}-1)/2^{2m-2}`.
   For `m=2` this is report's `(2/3)n'^3`, `A=2+1/n'`, quotient `→1/4`; for all `m≥2`, `R_coh/n'^3` rises strictly from `2/3` (m=2) to `1` as `m→∞` and **never exceeds `1`**. Hence any uniform-in-chaos all-`g` theorem in this class must have `C≥1` (sharp); the bound holds with `C=1` on every single-pair Hermite mode (`PROVED` finite/mode subclass only; full-space multi-path all-chaos remains `OPEN`).
3. **Wilson `V_2` channel:** exact leading channel `R_coh^{(2)} = n'^2((n'-1)^2+n'^2)/(2n'-1) = n'^3 - ½n'^2 + ¼n' + …` (`(n')^3` sharp, so `n'^2` fails at leading order), with corrected denominator `A_0(g)=(n'+1)(n'+3)/n'^2 → 1` and weighted quotient `(2n'^2-2n'+1)/(128(n'+1)(n'+3)) → 1/64`. The earlier report Wilson statement `A→1/4`, quotient `1/16` is superseded by report's factor-4 correction; product-Gaussian `A→||g||²=2`, quotient `→1/4` is a **different testbed** and not in conflict. Full nonperturbative Wilson `R_coh∼n'^3` remains `PROVED-CONDITIONAL` on the uniform strong-coupling remainder `(U)`.
4. **Seam orthogonality is a separate load-bearing input (`OPEN`).** Exact seam arithmetic and the abstract overlap-Schur lemma are `PROVED`: per-offset overlap row sum `R_w(n)=(2n-1)^4-(2n-2)^4 = (n'-1)^4-(n'-2)^4`; 16-offset bound `≤64 n'^3`; per-path cut multiplicity `n^3=n'^3/8`, per-cube cut set `4n^3=n'^3/2`; coordinate-supported first-chaos seam bound `2n'^3` `L`-uniform. But exact seam incidence + translation covariance + reflection positivity + bounded covariance **do not** imply `O(n'^3)`: report gives `||S_w||≥(15/45632+o(1))n'^4` in an all-to-all seam-dominant Gaussian, and report gives an asymmetric-fibre family with the **same coarse law** `C_c=½I+(1/M)J`, RP, bounded spectrum and exact seam geometry whose Rayleigh quotient is `(2B(s)/3)n^4+O(n^3)`, `B(s)=960s²/[23(46-15s)(46+15s)]>0` for every `s∈(0,2]`, while `s=0` (independent fibre, `Cov(c,d)=0`) restores `O(n'^3)`. Both are nonlocal Gaussians, not actual Wilson (`COUNTEREXAMPLE` to seam/RP/covariance-only proof routes; actual Wilson `(BL)`/weighted Gram `OPEN`).
5. **Consumer chain (exact algebra, `PROVED`):** `D_coh(g)≤n'^4 A(g)` gives `Λ:=||C^*g||²/A(g)=R_coh D_coh/(n'^8 A)≤R_coh/n'^4`, hence `κ≤α_D Λ≤α_D R_coh/n'^4≤α_D C/n'`. With `n'=2n_{j-1}` and independent fibre margin `α_D≤(1-δ)C_A^0`, this is report condition (c) `κ_j≤K_2/n_{j-1}` with `K_2=C(1-δ)C_A^0/2`. `R_coh` alone is not enough without `α_D` (Family S1: `A=1,C=1/n',D=1/n'^2` gives weighted constant `1`, `κ=1`); direct weighted `N≤K n'^6 A` gives the stronger `κ≤α_D K/n'^2` needed only in the no-margin `C_A^0=1` branch (fixed margin `m=C_A^0−α>0` is mandatory; shrinking `m` invalid, report).
6. **External state:** report survey finds **no external verified 4D weak-coupling `E/H1/H2/P` input** and no external `R_coh` theorem. Piazza-Shen (arXiv:2610.35286, 2D SU(N) Wilson LSI all `β` via two-scale disintegration) is the strongest methodological analogue; in 2D the coherence exponent is `n'^{d-2}=n'^0`, so 2D cannot test the 4D `n'^3` obstruction and no 4D transfer is proved. Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2; certified seeds + purity bootstrap, `0<β≤1.80`, AI-generated/unrefereed) is a 3D transfer-matrix comparator, not a 4D input. rStation strong-coupling LSI windows (`β_W<1/8`, `9/56`), Shen anisotropic, Nissim large-N and Goldstein-Guevara 3D abelian Higgs are comparators only. All external claims remain `CLAIMED`/NO-BEARING for Opening 13.
7. **Bottom line for the platoon:** the field is ready for three concrete attacks (§4): (A1) prove/refute full-space product-Gaussian all-`g`/all-chaos `R_coh≤C n'^3` with sharp constant (`C≥1` from §3A); (A2) prove a Wilson-specific cross-seam Gram decay/orthogonality or common-mode elimination condition (seam incidence alone is refuted); (A3) test higher-chaos/multi-path and all-order Wilson remainders and decide whether to keep `R_coh` or pivot to the direct weighted target `N≤K n'^6 A` (which survives every known exact test). No claim here changes the Clay status.

---

## 1. Recovered definitions and operator dictionary

All notation follows earlier working reports/earlier working reports/report (`QUOTE` plus recheck):

- Fine torus `Λ_{2L}`, coarse torus `Λ_L`, dyadic `n'=2n`; coarse straight-path map `c` (`b=2`: two fine half-links averaged per coarse path). For a coarse function `g` (mean-zero, gauge-invariant when gauge fields are present), `Jg=g∘c`, `Q=E[·|c]`, `P=I-Q`, `P'_x=E[·|c_{E\setminus V'_x}]` fine-exterior conditional expectation at cube `V'_x`.
- Cube leakage `w_x(g)=P P'_x Jg`; `D_coh(g)=Σ_x ||w_x(g)||²`; `N(g)=||Σ_x w_x(g)||²`; `R_coh(g)=N(g)/D_coh(g)`; `A(g)=E'_{n'}(g∘c)=<g,Ag>`, `T=n'^{-4}Σ_x(I-P'_x)`, `T=[[A,C],[C^*,D_block]]`, `S_c=A-CD^{-1}C^*`, `κ=||A^{-1/2}C D_block^{-1} C^* A^{-1/2}||`, `α_D:=||D_block^{-1}||=1/λ_min(D_block)`.
- Exact identities (`PROVED` algebra, earlier working reports/report): `C^*g=-n'^{-4}Σ_x w_x(g)`, `||C^*g||²=N(g)/n'^8`, `D_coh(g)≤n'^4 A(g)` (`||w_x(g)||≤||(I-P'_x)Jg||`), and `c_0^{-1}Λ≤κ≤α_D Λ` with `Λ=sup_g N(g)/(n'^8 A(g))` and `c_0=(2L/n')^4`.
- Weighted coherence target: `(W_c) N(g)≤c n'^6 A(g)` for all `g`; this is exactly `A^{-1/2}C^*CA^{-1/2}≼c n'^{-2}I` (undressed leakage). It implies `κ≤α_D c/n'^2`; conversely `(C2)+(X)` implies `(W_c)`, but `(W_c)` is **not** equivalent to M2 without fibre factors `(c_0,α_D,τ)` (report S1/S2, report).
- Two-channel parity split `w_x=w_x^{(1)}+w_x^{(2)}+…` under fine-link sign involution (`β_W↔−β_W`): first odd channel `R_coh^{(1)}≤36n'^2` all-`g` at `β_W=0` (report `QUOTE`); even `V_2` flat-face channel `R_coh^{(2)}∼n'^3` (earlier working reports).
- Seam/cross-seam objects (earlier working reports/157): `D_x=M_x-P_T`, `S_w=Σ_y D_{2y-w}`, `S=Σ_{w∈{0,1}^4} S_w`; `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n−1)`; per coarse path cut multiplicity `n^3=n'^3/8`; 16 offset classes biject `Λ_L×{0,1}^4→Λ_{2L}`. `(BL)` at exponent `n'^3` is equivalent to uniform per-offset bounds `||S_w||≤C_∂' n'^3`.

---

## 2. State of play: proved / claimed / open (with loci)

| Item | Statement / value | Label | Source / new here |
|---|---|---|---|
| Raw `R_coh≤C n'^2` | False in product Gaussian (`R_coh=(2/3)n'^3`) and Wilson `V_2` leading channel (`~n'^3−½n'^2`) | `COUNTEREXAMPLE` (testbeds/leading channel) | report; report §0; report; rechecked here |
| Single-pair product Gaussian all-m Hermite | `R_coh(g_m)/n'^3=(1-2^{1-m})/(1-2^{-m})∈[2/3,1)`; `||w_±||²=m!2^{-m}(1-2^{-m})`; `||w_++w_-||²=m!2^{1-m}(1-2^{1-m})` | `PROVED` (exact, `m=1..8` by polynomial engine; closed form for all `m≥1` derived analytically) | **New report §3A**; extends report m=2 |
| Single-pair higher-chaos weighted constants | `A(g_m)=m![1+(1-2^{1-m})/n']`; `N/(n'^6A)→K_m=(2^{m-1}-1)/2^{2m-2}` (`1/4,3/16,7/64,15/256,…`); `m=2` exact `A=2+1/n'`, quotient `n'/(4n'+2)→1/4` | `PROVED` | **New report §3A**; matches report `K_m` and `A` m=2 |
| Product-Gaussian full-space multi-path all-`g` | Whether `sup_g R_coh(g)/n'^3` is bounded (candidate `C=1` or `2`) over arbitrary coarse `g` on all paths and all chaos | `OPEN` | report R1; **top attack A1** |
| Product-Gaussian linear coarse `g` | `R_coh=0` (each path's opposite cuts cancel; true for all linear `g`) | `PROVED` (algebra; single-pair verified) | report m=1; general linear cancellation noted here |
| Wilson `V_2` channel | `N_2=n'^4((n'-1)^2+n'^2)/128`, `D_2=n'^2(2n'-1)/128`, `R_coh^{(2)}=n'^2((n'-1)^2+n'^2)/(2n'-1)`; `A_0=(n'+1)(n'+3)/n'^2→1`; quotient `→1/64` | `PROVED` leading channel; all-orders `PROVED-CONDITIONAL` on `(U)` | report; report correction; rechecked here §3B |
| Wilson nonperturbative `R_coh≤C n'^3` | All `g`, all `β_W>0`, all orders, all intermediate laws | `OPEN` | Opening 13; report |
| Weighted `(W_c)` (undressed) vs M2 | `(W_c)` = undressed `A^{-1/2}C^*CA^{-1/2}≼c n'^{-2}I`; needs fibre margin for `κ`; not necessary for M2 without upper `D` bound; survives Gaussian `c≥1/4` and Wilson `V_2 c≥1/64`; RP all-to-all fails (`κ=675/3619`) | `PROVED` algebra + `COUNTEREXAMPLE` S1/S2 / RP; `OPEN` Wilson | report §1; report; report; report |
| Consumer chain `R_coh≤C n'^3` + `α_D` | `κ≤α_D C/n' = α_D C/(2n_{j-1})`; with `α_D≤(1-δ)C_A^0`, `K_2=C(1-δ)C_A^0/2` → report (c) → dyadic summability | `PROVED` algebra; inputs `OPEN` | report §6; report; rechecked §3C |
| Seam overlap arithmetic | `R_w(n)=(2n-1)^4-(2n-2)^4=(n'-1)^4-(n'-2)^4`; `16R_w≤64n'^3`; cut multiplicity `n^3` per path, `4n^3` per cube | `PROVED` (formula + exhaustive `n=2,3`; here `n=2,L=8` explicit) | report/157; rechecked §3D |
| Seam Schur lemma | Disjoint-boundary orthogonality `⇒ ||S_w||≤R_w(n)`, `||S||≤16R_w≤64n'^3`; coordinate-supported first chaos `||S_w||≤n^3`, `||S||≤2n'^3` `L`-uniform | `PROVED` (abstract); Wilson hypothesis `OPEN` | report §1 |
| Seam-only `O(n'^3)` | False in exact-seam nonlocal Gaussian families: `||S_w||≥(15/45632+o(1))n'^4` (report); `Ray(s,n)=2B(s)/3 n^4+O(n^3)` with `B(s)>0` for `s∈(0,2]` (report); `s=0` independent fibre restores `O(n'^3)` | `COUNTEREXAMPLE` to incidence/RP/bounded-covariance-only route; not Wilson | report §3; report §2; rechecked B(s) §3E |
| Common-mode condition | `Cov(c,d)=0` / fibre-independent (`d=√wη_e`) restores seam `O(n'^3)` in Gaussian exact-seam models; for Wilson a coarse-fibre locality/decay/orthogonality estimate is missing | `PROVED` model statement; Wilson `OPEN` (`PROOF SKETCH WITH GAPS`) | report §3.3; report §2.5 |
| Actual Wilson `(BL)`/`(X_avg)`/`M2` | Unchanged `OPEN`; no a candidate result | `OPEN` | report; report |
| 2D Z2 gauge coherence | `R_coh=4` uniform (raw exponent `n'^{d-2}=n'^0`); no 4D obstruction visible | `QUOTE` report/LOWDIM_SCALING via report §5 | not re-enumerated |
| External inputs | No verified 4D weak-coupling LSI/H2/SDPI/coherence theorem; Piazza-Shen 2D LSI, Francescato 3D SU(2), rStation strong-coupling LSI all comparators only | `CLAIMED` / NO-BEARING | report; HANDOFF |

---

## 3. New exact results and reproducible checks (report `checks.py`, 141 PASS / 0 FAIL)

Script: pure Python 3 stdlib (`fractions`, `math`), deterministic; `checks.py` → `checks.log`; helper `run_checks.py` captures log. All arithmetic exact `Fraction`; polynomial Gaussian engine integrates `c^i d^j` with exact Wick moments.

### 3A. All-chaos single-pair product-Gaussian Hermite family (`PROVED` exact)

Setup as earlier working reports: pair `φ_0,φ_1` iid `N(0,1)`, `c=(φ_0+φ_1)/√2`, `d=(φ_1−φ_0)/√2` (independent standard normals), cube splits (±) for `2n'^3` starts (`n'^3` per normal cut). For `g_m(c)=He_m(c)` (probabilist Hermite, `||He_m||²=m!`):
`P'_+ g_m = 2^{-m/2} He_m(φ_1) = 2^{-m/2} He_m((c+d)/√2)`, `Q P'_+ g_m = 2^{-m}He_m(c)`, so
`w_+ = 2^{-m/2}He_m((c+d)/√2) − 2^{-m}He_m(c)`, `w_- = 2^{-m/2}He_m((c−d)/√2) − 2^{-m}He_m(c)`.
Using `E[He_m(φ_1)He_m(c)]=2^{-m/2}m!` and `E[He_m(φ_0)He_m(φ_1)]=0` (`φ_0⊥φ_1`):
- `||w_+||²=||w_-||²=m! 2^{-m}(1−2^{-m})` (exact check m=1..8 via explicit degree-`m` polynomials and Wick moments);
- `||w_+ + w_-||²=m! 2^{1-m}(1−2^{1-m})`;
- `D_coh=2n'^3||w_+||²`, `N=n'^6||w_++w_-||²`, hence
  `R_coh(g_m) = [(1−2^{1-m})/(1−2^{-m})] n'^3`; values `0, 2/3, 6/7, 14/15, 30/31, 62/63, 126/127, 254/255` for `m=1..8`, monotone to `1` from below (`m≥2`). **Thus `R_coh(g_m)/n'^3<1` for every finite `m` and `sup_m=1` (`PROVED`).** The constant `C=1` holds on this entire single-pair Hermite family; any uniform-in-chaos all-`g` constant must be `≥1`.
- Cube denominator: for the pair, `(n'−1)n'^3` cube starts contain both fine sites (contribution `||g||²=m!`) and `2n'^3` split starts contribute `||g||²−||P'_xg||²=m!(1−2^{-m})`; hence
  `A(g_m)=n'^{-4}[(n'−1)n'^3 m!+2n'^3 m!(1−2^{-m})]=m![1+(1−2^{1-m})/n']` (`m=2: 2+1/n'`; `m=3: 6+9/(2n')`).
- Weighted quotient `N/(n'^6A) = [m!2^{1-m}(1−2^{1-m})]/[m!(1+(1−2^{1-m})/n')] → K_m=2^{1-m}(1−2^{1-m})=(2^{m-1}−1)/2^{2m-2}`: `1/4, 3/16, 7/64, 15/256` (`m=2..5`), matching report's `K_m` formula and showing `K_m` decays exponentially; max at `m=2` (`1/4`). For `m=2`: `A=2+1/n'`, quotient `n'/(4n'+2)→1/4`, `κ` compatible with `O(1/n'^2)` (`Λ=1/(4n'^2+2n')`; report's Cauchy-Schwarz `κ≥1/(2n'+1)^2`).
- Generalized linear cancellation: for any linear `g(c)=Σ h_e c_e` in product Gaussian, each split path contributes `±d_e/2` with opposite signs on the two normal cuts, so `w_x` sum cancels and `R_coh=0` (`PROVED`; single-pair m=1 verified, general path additivity follows by orthogonality of distinct `d_e`).

### 3B. Wilson `V_2` channel and corrected weighted constants (`PROVED` leading channel)

- `N_2=n'^4((n'−1)^2+n'^2)/128`, `D_2=n'^2(2n'−1)/128`, `R_coh^{(2)}=n'^2((n'−1)^2+n'^2)/(2n'−1)`; values `R_coh/n'^3`: `0.892857 (n'=4), 0.924242 (6), 0.941667 (8), 0.969758 (16), 0.984623 (32), 0.992249 (64), 0.996109 (128) → 1`; `N_2/n'^6→1/64`, `D_2/n'^3→1/64`.
- Corrected Wilson single-plaquette denominator (report): `A_0(g)=(n'+1)(n'+3)/n'^2` (`35/16, 7/4, 99/64` at `n'=4,6,8`), `||g||²=1`, `A_0→1`; weighted quotient `(2n'^2−2n'+1)/(128(n'+1)(n'+3))` (`5/896=0.005580, 61/8064=0.007564, 113/12672=0.008917, 0.011634, 0.013427, 0.014468, 0.015031` at `n'=4..128) `→1/64`. report's `A→1/4` and `1/16` for Wilson are a factor-4 error, superseded by report; the product-Gaussian `A→2`, quotient `→1/4` is a separate testbed (not the same `A` value).
- Full nonperturbative Wilson `R_coh∼n'^3` and failure of `C2` at fixed small `β_W` remain `PROVED-CONDITIONAL` on uniform tail hypothesis `(U)` (report §3); no unconditional Wilson counterexample to `R_coh≤C n'^3` or M2.

### 3C. Consumer-chain arithmetic (`PROVED` algebra)

`Λ=N/(n'^8A)=R_coh D_coh/(n'^8A)≤R_coh/n'^4` via `D_coh≤n'^4A`. Hence `κ≤α_D Λ≤α_D R_coh/n'^4≤α_D C/n'`. With dyadic `n'=2n_{j-1}` and `α_D≤(1−δ)C_A^0`, this is report condition (c) with `K_2=C(1−δ)C_A^0/2` (sample `C=2, δ=1/5, C_A^0=2, n'=16`: `K_2=8/5`, `n_{j-1}=8`, `κ≤1/5`; exact checks). Direct weighted `(W_c)` gives `κ≤α_D c/n'^2` (stronger by one power, needed only for no-margin `C_A^0=1` Prop. 4). Abstract block families S1/S2 rechecked (`S1: A=1,C=1/n',D=1/n'^2` gives weighted `1`, `κ=1`; `S2: A=1,C=1,D=n'^2` gives `κ=1/n'^2`, weighted `n'^2`): fibre margin is logically independent of weighted coherence; `R_coh` alone does not bound `κ` without `α_D` (report).

### 3D. Seam overlap arithmetic (`PROVED`, exact enumeration n=2,3)

- `R_w(n)=(2n−1)^4−(2n−2)^4`; independent coordinate-ball enumeration gives `65 (n=2)`, `369 (n=3)`; `16R_w=1040≤64·4^3=4096`, `5904≤64·6^3=13824`.
- Explicit `n=2,L=8` coarse-torus cut-set construction (all 16 offsets bijective; cut set per cube from `n` choices in each of 3 transverse coords): every coarse path cut by exactly `n^3=8` cubes; every cube cuts exactly `4n^3=32` paths; explicit cut-set overlap count `65=R_w(2)`.
- `||S_w||≤R_w(n)` under disjoint-boundary orthogonality (report Lemma 1.1); coordinate-supported first-chaos `||S||≤16n^3=2n'^3` `L`-uniform; linear iid straight-path Gaussian `||S_lin||=n'^3`, `C_∂^{lin}=1` (erratum to SEAM_TERMS `n'^3/2`, `1/2`), per-offset `n'^3/16`; `ε_X^{lin}=1/n'` unchanged.

### 3E. Seam-dominant families (`PROVED` exact/limit from report/157, rechecked)

- report all-to-all seam Gaussian `c_e=aZ+ξ_e`, `d_e=aZ+η_e`, `a=1/√N`, `N=4L^4`: `||S_w||≥L^4 R_x→(15/45632)n'^4` for every offset (`R_x→15/45632`), while `β=0` (independent `d_e=η_e`) leaves `Sw/n'^3` bounded near `0.0328-0.0332`. `PROVED` limit/exact finite fractions; non-Wilson.
- report asymmetric-fibre family `C_±=I+(2∓s)J/M`, coarse `C_c=½I+J/M` independent of `s`, spectrum `[1,5]`, RP, `Cov(c,d)=−(s/2M)J`: `Ray(s,n)=2B(s)/3 n^4+O(n^3)`, `B(s)=960s²/[23(46−15s)(46+15s)]`; `B(0)=0`, `B(1)=960/43493` (`2B/3=640/43493`), `B(2)=60/437` (`2B/3=40/437`), positive for `s∈(0,2]`; so `||S||/n'^3` grows like `(B(s)/12)n→∞` at fixed `s≠0`, on standard torus `L=2n+4`. Non-Wilson counterexample to seam-incidence/RP/bounded-covariance-only route; `s=0` restores `O(n'^3)`.

---

## 4. Top three concrete attacks for Opening 13

### Attack A1 (P0) - Full-space product-Gaussian all-`g`/all-chaos sharp constant

**Question:** for the full product Gaussian on all coarse straight paths (independent `(c_e,d_e)` pairs), is `sup_{g≠0} R_coh(g)/n'^3 ≤ C` with a universal `C`? Single-pair Hermite gives `C≥1` sharp and `R_coh(g_m)/n'^3<1` (`PROVED`, §3A). Multi-path cross terms (`g` depending on several overlapping boundary sets, products of Hermites, high chaos) are untested.
**Deliverable:** either (i) `PROVED` full-space bound (candidate `C=1` or `C=2`, dimension-dependent `C_d`), via Hermite orthogonality across paths + opposite-face cancellation + counting cubes with no support path strictly inside; or (ii) exact rational counterexample `g` with `R_coh(g)/n'^3` unbounded/growing with support or aspect ratio (would kill any generic all-`g` theorem, forcing Wilson-specific locality).
**Concrete steps:** extend `checks.py` polynomial engine to two adjacent parallel paths `g=He_2(c_e)He_2(c_f)` (and `He_m` products) for exact `n'=2,4,6` cube-cut combinatorics; compute `N`, `D_coh`, `R_coh/n'^3`; then diagonalize the finite truncated coarse Hermite operator for chaos `m=2..4` on small torus (report fiber/occupation code style) to find worst eigenvalue; test `g=Σ_e He_m(c_e)` (additive; should equal single-pair weighted average) vs product blocks. **Kill test:** must reproduce `m=2: 2/3`, all-m sequence → `1`, linear `R_coh=0`, Wilson `V_2 →1`, 2D Z2 `R_coh=4`.

### Attack A2 (P0) - Wilson-specific seam orthogonality / common-mode elimination

**Question:** prove for finite-range Wilson at `β_W` (strong coupling first, then blocked law) an operator-valued cross-seam Gram bound `<A_{w,y}h_y,A_{w,y'}h_{y'}> ≤ ρ^{dist(B(y),B(y'))}||h_y||||h_{y'}||` (`0≤ρ<1`) or disjoint-boundary orthogonality, uniformly in `n'` and aspect ratio. report/157 prove exact seam incidence + RP + bounded covariance **cannot** suffice: the `n'^4` mechanism is the global coarse-fibre cross-covariance (`Cov(c,d)` rank-one/global mode), and setting `Cov(c,d)=0` in the exact-seam Gaussian restores `O(n'^3)`.
**Deliverable:** prove the missing decay/common-mode estimate from Wilson locality (Duhamel/Bessel cluster expansion for `P P'_x` boundary response; no global mode in `Cov(c,d)` after blocking, or prove it decays with distance uniformly along tower), or exhibit a legal Wilson/non-Wilson intermediate tower law where it fails. Then invoke Lemma 1.1/report §1.3 to get `||S_w||≤K n'^3`, hence `(BL)`/p=1 `(X_avg)` with explicit `C_∂`. **Quantifier check:** standard torus `L=2n+4` fixed aspect, `|β_W|<64/357` strong-coupling window vs all `β_W>0`; all 16 offsets; both parities; intermediate non-Wilson laws `μ^{(j)}` (v7 Remark 123).
**Concrete tool:** exact Gaussian conditional covariance / rank-one formula (report (2.7)-(2.8)) as a sharp model; test whether the `s≠0` asymmetric family also violates `R_coh≤C n'^3` for some coarse `g` (not yet checked; `R_coh` ratio `<h,S²h>/<h,Sh>` can be below `||S||` - `OPEN` micro-question, hostile check for B3/R1).

### Attack A3 (P1) - High-chaos / all-order Wilson and the weighted pivot

**Question:** extend Wilson `V_2` channel to all orders: does `R_coh≤C n'^3` survive all `β_W>0`, all `g` (multi-plaquette, higher representations, winding), and all intermediate tower laws? Uniform strong-coupling remainder `(U)` is unproved; first even channel already saturates `n'^3`.
**Deliverable:** (i) prove `(U)` or a resummed two-channel remainder bound in a stated coupling window (using `s`-parity, character/Bessel decay, exact 6-link residual-loop classification); (ii) compute graded `R_gr(β_W,n')` and high-chaos multiplicities beyond `V_2`; (iii) if diagonal `R_coh` all-order is obstructed or too costly, pivot to direct weighted `N≤K n'^6 A` (survives Gaussian `≥1/4`, Wilson `V_2 ≥1/64`, RP all-to-all counterexample kills only universal RP proofs) plus fibre margin `α_D` (Opening 14). Record that fixed-margin consumer only needs `R_coh≤C n'^3`; weighted gives `κ≤K α_D/n'^2` needed for `C_A^0=1` branch. External calibration: Piazza-Shen 2D LSI two-scale disintegration, Francescato 3D SU(2) certified seeds - methods/comparators only, no 4D transfer.

---

## 5. Errors, reconciliations and quantifier traps (propagate to platoon/public text)

1. **report Wilson constant error superseded:** report §2.1/limits quote `A→1/4`, quotient `→1/16` for the Wilson single-plaquette `V_2` channel; report proves `A_0(g)=(n'+1)(n'+3)/n'^2→1` and quotient `→1/64` (factor 4). Product Gaussian: `||g||²=2`, `A=2+1/n'→2`, quotient `→1/4` (report's `A=2+1/n'` is correct; do not mix testbeds).
2. **Raw `R_coh≤C n'^2` is dead** - do not cite as open or prove again (report retire list; exact product-Gaussian `(2/3)n'^3` and Wilson `V_2` `n'^3−½n'^2+…`). `R_coh≤C n'^3` is the sharp diagonal target; `n'^6 A` weighted is sufficient, not equivalent to M2; neither implies the other without fibre factors (`α_D`, `c_0`, `τ`; S1/S2).
3. **Seam erratum:** linear iid straight-path Gaussian `||S_lin||=n'^3`, `C_∂^{lin}=1`, per-offset `n'^3/16` (report/157); SEAM_TERMS `n'^3/2`, `1/2` was factor-2 too small; `ε_X^{lin}=1/n'` unchanged. Also an earlier working report norm `n'^3` not `n'^3/2`.
4. **Seam incidence/RP/bounded-covariance alone cannot prove `O(n'^3)`:** cite report `15/45632 n'^4` and report `B(s)` family; these are nonlocal Gaussian, not actual Wilson; do not overclaim as Wilson refutation. `s=0` / independent fibre (`Cov(c,d)=0`) is the structural common-mode elimination condition (still only model-level).
5. **Quantifiers:** all `g` (mean-zero gauge-invariant, all products/windings), all orders/`β_W>0`, all intermediate tower laws (v7 Remark 123), all legal tori/aspects, `n'=2n` dyadic convention; constant `C` may depend on dimension/aspect/`β_W` only where stated; `R_coh^{(1)}≤36n'^2` is first odd channel only at `β_W=0`; `V_2` is leading even channel, not nonperturbative.
6. **Circularity / margin:** fixed margin `m=C_A^0−α>0` (report); shrinking `m_j→0` invalid; `R_coh` without `α_D` does not close; `C_A^0=1` branch needs `κ≤K/n'^2`, `α≤1−c/n`, `β_0≤1+K_0/n`, tower bounds (report). No breakthrough claim is made; Clay `OPEN`.

---

## 6. External state and credit lines (report survey + HANDOFF, snapshot 2026-12-23 04:20Z)

- **No external proof/estimate for 4D exponent `R_coh≤C n'^3` or 4D weak-coupling `H2/SDPI/LSI` exists** in the report survey (`the working archive`, 97 PASS checks). All external results below are `CLAIMED`/method templates unless peer-reviewed; none is a 4D SU(2) Wilson input.
- **Piazza-Shen arXiv:2610.35286** (J. Piazza, H. Shen, 2026-10-26): volume-uniform log-Sobolev inequality for **2D SU(N) Wilson at all β** via two-scale disintegration. Relevant only as method analogy for coarse/fibre two-scale bounds; in 2D `R_coh` exponent is `n'^{d-2}=n'^0` and 2D cannot see the 4D flat-face `n'^3` obstruction; no 4D transfer. Cite arXiv:2610.35286.
- **Francescato 3D SU(2) Wilson** Hexagon `2612.00919v3` (2026-12-09) & `2612.03348v2` (2026-12-17), Alberto Francescato, CC-BY-4.0: computer-certified directional purity/seed transfer gap uniform in volume, unique dyadic periodic limit, area law for `0<β≤1.80`, under arithmetic/implementation hypotheses; AI-generated, unrefereed, **3D not 4D**, no `R_coh`/seam statement. Comparator for certified interval/computation style only.
- **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 isolated rerun) and #11 (V-5 Alpöge-Sussman replay 12,589 modules ~9h54m, standard axioms, SU(2), subsequential, one observable, no mass gap): verification protocol/statement-fidelity comparison only.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files / 9,508 blobs, 97.5 MB; Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap): existence architecture reference only.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (license **None**; cite only, do not copy): SU(2), subsequential, one observable, 12,591 Lean files, no mass gap.
- **KITP statements 3 (2026-11-09), 4 (2026-11-25)**; **K. Smith Zenodo 24094979** (Hypothesis 10.16, `D_N≤2/137`); **One Cube/Hexagon 2610.00341v7**; **v4 six-author Preprints 202611.1282.v4**; **da Silva Jr Zenodo 25508176** (MIT); **arhancanli/yang-mills-mass-gap** (no licence, WIP conditional, threshold 0.058, not proved); **rStation 20 AI preprints** (AI-generated, no explicit licence, cite only; strong-coupling LSI windows `β_W<1/8`, `9/56` fixed-spacing `CLAIMED`); **Grover arXiv:2611.07400**, **an external public claim Haldane Sept 24** (purity bootstrap lineage); **Misumi arXiv:2612.00849** (`R²×T²` 't Hooft flux, not R⁴); **Shen arXiv:2611.39042** (anisotropic semi-strong); **Nissim arXiv:2510.22788** (U(N) large-N); **Adhikari-Cao Ann. Probab. 2025** (finite gauge groups finite lattice); **Goldstein-Guevara `marikgoldstein/qed3-mass-gap`** (Apache-2.0; 3D abelian Higgs, not pure YM; companion Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0); **Yi Yu Zenodo 25530047** (no licence, fixed β=6 SU(3) plaquette bounds, unrefereed); **Meurice arXiv:2612.06189** (TRG roadmap); **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0 strong-coupling area law, not gap); **ColinBundschu/mass-gap** (Apache-2.0 in-progress); **scottnarmstrong/yang-mills-informalization** (Apache-2.0) and **hairer/humanise-yang-mills** (CC-BY-4.0); **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0 candidate statement); **Cohen "One phase or many?"** (Nov 27, 2026). All `CLAIMED`/NO-BEARING for Opening 13; raw evidence in `the working archive`.
- **Lead-list / flood:** 50 repos/25 papers triaged by report; Lattice QCD software and speculative full-claim repos no bearing; cite only, never as authority.

---

## 7. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`:

- `REPORT.md` - this scouting report/map + new exact results.
- `checks.py` - self-contained exact `Fraction` checks, 141 PASS / 0 FAIL:
  - §A single-pair product-Gaussian Hermite modes `m=1..8` (explicit polynomial Gaussian engine) + closed forms for all `m`; monotonicity/sup 1; `m=2,3` exact `n'` tables; weighted `K_m`;
  - §B Wilson `V_2` formulas, corrected `A_0`, weighted quotient limits, product-Gaussian vs Wilson testbed reconciliation;
  - §C consumer-chain constants (`K_2`, `n'=2n_{j-1}`, S1/S2 block counterexamples);
  - §D seam overlap enumeration `n=2,3` and explicit `n=2,L=8` cut-set counts `n^3`, `4n^3`, overlap `65`;
  - §E `B(s)` exact values/positivity and linear-chaos corrected constants `||S_lin||=n'^3`, `ε_X=1/n'`.
- `run_checks.py` - runs `checks.py`, writes `checks.log`, prints tail.
- `checks.log` - captured output (`SUMMARY: PASS=141 FAIL=0`, `ALL report CHECKS PASSED`).

Run: `cd [redacted]/yang-mills/the working archive && python3 run_checks.py` (or `python3 checks.py`).

---

## 8. OPEN items / blockers

- Actual 4D SU(2) Wilson `R_coh≤C n'^3` (all `g`, all orders, all intermediate laws) and `(W_c)` remain `OPEN`; no Wilson proof or nonperturbative counterexample here.
- Full-space product-Gaussian all-`g`/all-chaos bound `R_coh≤C n'^3` (multi-path cross terms, high chaos, aspect dependence) is `OPEN`; only single-pair Hermite family `PROVED` (sharp `C=1`, `sup=1`).
- Seam orthogonality/common-mode elimination for Wilson `OPEN`; seam incidence/RP/bounded covariance alone `COUNTEREXAMPLE` (non-Wilson); whether `R_coh≤C n'^3` itself fails in the report/157 asymmetric families is untested `OPEN` micro-question.
- Uniform strong-coupling remainder `(U)` for Wilson nonperturbative `R_coh∼n'^3` `OPEN`; all-order high-chaos Wilson remainders `OPEN`.
- No external verified 4D input; Piazza-Shen 2D / Francescato 3D comparators only; no 4D transfer assumed.
- Platoon slots `report..119` were still at skeleton status when this scout report was written; this report is the actionable handoff for B1/B2/B3/E1/E2/E3/R1/R2 and reserve an earlier working report / consumer audit an earlier working report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
