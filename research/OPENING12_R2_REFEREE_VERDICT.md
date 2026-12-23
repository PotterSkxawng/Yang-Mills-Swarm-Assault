# report - R2 Referee/Replication: Opening 12 (Constructive RG and strong-coupling closure)

**Slot:** report (R2 Referee/Replication, Opening 12) · **Wave:** report · **Snapshot:** 2026-12-23
**Scope:** independent replication/referee of the strongest current Opening-12 results: precise `(CF)_SN`/`(UCA*)` common specification, recoupling positivity or obstruction, terminal landing `(CB0)/(CB1)`, O4 chain links and consumer constants; statement-fidelity/label audit of report external findings.
**Deliverables:** this report; `checks.py` → `checks.log` (**55 PASS / 0 FAIL**, pure Python 3 stdlib, 60-digit Decimal + exact `fractions.Fraction`); public candidate submitted as `research/OPENING12_R2_REFEREE_VERDICT.md` (via integrator inbox; `the public repository` untouched).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM`/`VERDICT` are audit tags. Every actual-4D-SU(2)-Wilson claim remains conditional/OPEN unless explicitly said otherwise; finite/exact algebra and toy/testbed statements are labelled as such.

---

## 0. Verdict card (one screen)

| Target | Status | Strongest verified content (this slot + replicated) | Blocker / OPEN |
|---|---|---|---|
| 2D exact SU(2) Wilson torus (an earlier working report conflict #1) | **ADJUDICATED** (`PROVED` formula; `NUMERICAL` thresholds) | Exact `Z_n^(2)=Σ_m(a_m/(m+1))^{n²}=a_0^{n²}Σ_m b_m^{n²}`; `D_n=4log S_n−log S_{2n}`; `D_n≥0`; exact RG covariance; `D_3=2/137` at `β=2.7251056`; `D_1(1)=0.999040` | an earlier working report formula `e^{-βn²}Σa_m^{n²}` and its thresholds `1.12750/0.49681` are **wrong** (overcounts `(m+1)^{n²}`); withdraw them |
| Exact spin-network weights / product-`N_e` | **`COUNTEREXAMPLE`** to report Lemma 1.2 | Cube `W=1/16`; wrapped plane `2^{-L²}`; two-plane seam `A_L` `2^{1-2L²}` for `L=2,3,4` (new exact values: `1/128, 1/131072, 2^{-31}`), matching `Amp_L(1/2,1/2)=min(d,e)/(d^{L²}e^{L²})`; `∏_eN_e=1` | Exact terminal density has no known polymer/spin-network representation |
| Six-spin fusion / bare dual dilution | **`PROVED`** finite fusion; **`NUMERICAL`** ratios | `N_e(m^6)=(m+1)(m²+2m+2)/2` (m=0..12 exact fusion DP); `N_e(1,2,3)=5,15,34`; `β_fus=0.69772613`; `R_1(2.2)=401.66`, `max_m R_m(2.2)=521.62` at `m=2`; `max_m R_m(32)=5.656e12` at `m=9` | Bare-dual termwise/single-face polymer proof at crossover impossible (diagnostic, not refutation of RG-evolved `(UCA*)`) |
| Recoupling positivity | **BASIS-QUALIFIED OBSTRUCTION** (`PROVED` finite algebra); global sign `OPEN` | Local seam tensor `T=P0⊗P0+(1/3)P1⊗P1` (positive channel weights) vs pairing coefficients `+1/3,+1/3,−1/6,−1/6`; exact `6j`: `{2 2 2;2 2 2}=−3/70`, `{1/2,1/2,1;1,1,1/2}=−1/3`, control `+1/6`; 4-fundamental recoupling overlap `12\|34` vs `14\|23` `=−1/2`; abstract non-embeddable support `Amp=−1/8` (quoted) | No lattice-embeddable negative amplitude found; all-fundamental lattice supports positive through weight 10, embedded/seam/tower all-spin positive (quoted); global `I(A)≥0` `OPEN` |
| Precise `(UCA*)` | **`PROVED-CONDITIONAL`** `(UCA*)⇒E` on standard KP; `(UCA*)` itself `OPEN` | Literal `(UCA)` counterexample (`a=1,θ=0.1,n0=2,u=0.01`: `D>2.5472>2/137`; exact rational certificate); common compatible activity cancels bulk exactly; `θ_*≤a/4` recommended; `C,c,n_0^crit` must be stated explicitly | Compatible translation-invariant terminal polymer family at `β_eff=O(1)` uniform in `N` = crossover; `E⇏(UCA*)` strictness `OPEN`/conjecture |
| Precise `(CF)_SN` | **SPECIFICATION PROPOSED** (`PROOF SKETCH WITH GAPS` for `(CF)_SN⇒(UCA*)`); `(CF)_SN` `OPEN` | Explicit absolute-KP norm of connected spin-network cumulants relative to a controlled reference `V_0` (not circular, not product-`N_e`); bare single-plaquette reference at `β=2.2` fails (`Z_p=1.740086`, `20eu=40.235≫1`); bare-dual `R_m>1` | No RG-evolved reference `V_0`/class theorem; no separate combinatorial cluster lemma written out; report `(CF)` itself under-specified/circular |
| Terminal landing `(CB0)/(CB1)` | **`OPEN`** actual Wilson; definitions/consumer arithmetic `PROVED-CONDITIONAL` | Exact pushforward makes `(CB0)` inequality part equivalent to fine one-box bound; exact one-step `β⁸` mismatch `19/884736`, ratio `8/27`; `(CB1)` needs summed free-energy budget `≤1/4097` (not action norm) | Exact non-Wilson coarse action at `β_eff=O(1)` not in any proved strong-coupling/KP class; no theorem supplies `≤1/4097` |
| Threshold separation `X≤1/8192` vs `ψ≤1/4097` | **`PROVED` correction replicated** | Rank-2 positive 2-state transfer spectrum with `X_T=1/8192` has `ψ_T=2.4412572202e-4 > 1/4097=2.4408103490e-4`; exact rational certificate `50311169/1125899856515072≈4.46853e-8>0`; `ψ≤1/4097⇒X≤x*=1.2204796621e-4=0.999816939/8192`; `X≤1/8192⇒ψ≤1/4096` only | Patch any "`X≤1/8192 ⇔ ψ≤1/4097`" wording; `2x−3x²>1/4097` is true arithmetic but **not** a universal upper bound on `ψ` |
| O4 chain (`O4a/O4b+/O4c/L10`) | `O4a/O4b+` `PROVED-CONDITIONAL`; `O4c` print-only `OPEN`; L10 `OPEN` | Chain map with constants: `K₂=576eK₁/r₀²`; `O4b+` `a=6`, `|F₂|≤K₂N_b³`, `|e_T−g²F₂−e_T(0)|≤K₄N_b⁶g⁴`, `4a+8=32`; `O4c` needs `(RW2)+(LOC5)`; literal `L10` also needs tail `(NF1)-(NF4)`+`(E4)`; consumer `x_*,s_*,C_*,q,δ₁₀^max` verified | `(O4c)` not discharged from print; `c₂=c_*logL` `OPEN`; O4/P0/L10 are existence-side and do **not** feed `E`, `(H2)`, or the mass gap |
| Actual 4D SU(2) Wilson `E`/gap | **`OPEN`** | No actual-Wilson theorem in any earlier working reports Opening-12 deliverable; Clay still "Unsolved"; no external result closes `E`, `(H2)`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)` | Unchanged; no breakthrough claim is made |

**One-line referee verdict:** Opening 12's strongest exact content replicates cleanly, but the only surviving Wall-I chain is `(UCA*)⇒E` conditional on standard KP; the repaired dual spin-network target `(CF)_SN` and terminal landing `(CB0)/(CB1)` remain `OPEN`, and the public 2D torus conflict is resolved in favour of report/062/064/067 (report's 2D formula must be withdrawn).

---

## 1. Adjudication of the 2D SU(2) Wilson torus conflict (an earlier working report §4 item 1)

**`PROVED` (exact character expansion + exact computation; `checks.py` A1-A12).**

With `w_β(U)=e^{β\cos\theta}=\sum_{m\ge0}a_m(\beta)\chi_m(U)`, `a_m=2(m+1)I_{m+1}(\beta)/\beta>0`, `d_m=m+1`. On a 2D `n×n` torus, expanding each plaquette and integrating each edge with the **character** orthogonality `∫χ_mχ_{m'}\,dg=δ_{mm'}` forces a single common face label `m` (dual graph connected). The remaining corner-index contractions are closed loops at the `n²` vertices, each giving `Tr\,1_{V_m}=d_m`; hence each vertex contributes `d_m` times the edge contraction factor `1/d_m`? The exact result is

\[
Z_n^{(2)}(\beta)=\sum_{m\ge0}\left(\frac{a_m(\beta)}{m+1}\right)^{n^2}
=a_0(\beta)^{n^2}S_n,\qquad b_m=\frac{I_{m+1}(\beta)}{I_1(\beta)},\quad S_n=\sum_{m\ge0}b_m^{n^2}.
\]

The `1/(m+1)` per face-or-vertex factor is **not** optional: at `n=1` it gives the exact one-plaquette series `Z_1=1+β/4+β²/6+5β³/192+β⁴/120+11β⁵/11520+…` (A1), whereas report's `p_m` toy gives `1+β/8+5β²/36+3β³/256+89β⁴/14400+…` (A2-A3). The bulk factor `a_0^{n²}` cancels in the defect `D_n=4\log Z_n-\log Z_{2n}=4\log S_n-\log S_{2n}` (A5), so `D_n` is convention/bulk-independent.

**Replication of the corrected table (`NUMERICAL`, 60-digit Decimal, A4):**

| `β` | `D_1` | `D_2` | `D_3` | `D_4` |
|---:|---:|---:|---:|---:|
| 0.5 | 0.50505 | 9.370e-4 | 2.716e-8 | 1.24e-14 |
| 1 | 0.99904 | 1.330e-2 | 1.064e-5 | 4.91e-10 |
| 2 | 1.86036 | 0.13959 | 2.145e-3 | 6.14e-6 |
| 4 | 3.00304 | 0.73350 | 0.09174 | 4.94e-3 |
| 8 | 4.17711 | 1.82513 | 0.64468 | 0.16224 |
| 16 | 5.31365 | 3.02413 | 1.67472 | 0.82443 |
| 32 | 6.41969 | 4.19120 | 2.84793 | 1.88986 |

Matches report/062/064 to their printed precision. `D_n≥0` follows algebraically from `0<b_m≤1` and `S_{2n}=Σ b_m^{4n²}≤(Σ b_m^{n²})^4=S_n^4` (A6). Exact RG covariance `D_n(a_m^4)=D_{2n}(a_m)` holds algebraically (`S_n(a^4)=S_{2n}(a)`; A11). Large-`β` slope `(D_1(128)-D_1(64))/log2=1.545` trends to `1.5` (A10), consistent with the `1.5 logβ` coefficient.

**Erratum - report's 2D formula is false.** report writes `Z_n=e^{-βn²}\sum_m a_m^{n²}` (`A_n=\sum_m a_m^{n²}`), dropping the `(m+1)^{-n²}` corner-loop factor. That formula already disagrees with the exact 2D Wilson model at `n=2,β=1`: `D_2^{exact}=0.0133013` vs `D_2^{report}=0.208265` (A12). Its threshold values `β(D_3=2/137)=1.12750` and `β(D_2=2/137)=0.49681` are exactly reproduced for the **wrong** `A_n` model (A8-A9), while the true exact thresholds are

\[
\beta(D_2=2/137)=1.02559959,\qquad \beta(D_3=2/137)=2.7251055970\ \text{(A7, NUMERICAL)}.
\]

This resolves an earlier working report §4 item 1: **report/062/064/067's formula is correct; report's 2D correction (including its listed thresholds) must be withdrawn/relabelled.** The qualitative conclusion that the exact 2D defect diverges `→+∞` at fixed `n` (coefficient `1.5 logβ`) survives for both formulas and refutes report's uniform 2D testbed; only the report formula and numerical thresholds are wrong.

---

## 2. Exact spin-network weights and the product-`N_e` refutation

**`PROVED` finite exact computations (`checks.py` B1-B4); `COUNTEREXAMPLE` to report Lemma 1.2.**

The exact character expansion is `Z_Λ=e^{-β|P|}\sum_m(\prod_p a_{m_p})\,W_Λ(m)` where `W_Λ(m)=\int_{G^E}\prod_p\chi_{m_p}(U_p)\,dU_e` is an SU(2) spin-network contraction with rank-`N_e` edge projectors, **not** `∏_eN_e`. My independent all-fundamental evaluator uses the exact SU(2) Weingarten integrals `∫U_{ab}(U^{-1})_{cd}dU=½δ_{ad}δ_{bc}` and the `p=2` formula with coefficients `+1/3,+1/3,−1/6,−1/6` (valid because the U(1) phase cancels between equal numbers of U and U^{-1}). It gives exact Fractions:

- single 3-cube (six faces, twelve degree-2 links): **`W=1/16`** (B1);
- wrapped `L×L` coordinate plane in 4D: **`W=2^{-L²}`**, exact for `L=2` (`1/16`) and `L=3` (`1/512`) (B2);
- two perpendicular coordinate planes meeting in the `L`-link cycle `A_L` (a lattice-embeddable degree-4 seam): **`W=2^{1-2L²}`** for `L=2,3,4`, i.e. `1/128`, `1/131072`, `2^{-31}` (B3). This independently confirms report's closed-form `Amp_L(a,b)=min(d,e)/(d^{L²}e^{L²})` at `d=e=2` for three sizes (new relative to report's exact all-half check `L=2..7`; here computed by a different Weingarten contraction method).

For the cube and wrapped plane every edge has `N_e=1`, so `∏_eN_e=1`, while the true weight is `1/16`: factor-16 `COUNTEREXAMPLE` (B4). The positive product-`N_e` model is a high-entropy surrogate, not 4D Wilson.

**Six-spin fusion (`PROVED`, E1-E2):** exact SU(2) representation-ring DP for `m=0..12` gives `N_e(m^6)=\dim\mathrm{Inv}(V_m^{\otimes6})=(m+1)(m²+2m+2)/2`; `N_e(1,2,3)=5,15,34`. **Bare-dual dilution (`NUMERICAL`, E3-E6):** with `t_m=a_m/a_0=(m+1)I_{m+1}/I_1` and `R_m(β)=t_m^6N_e(m^6)^4`, I reproduce `R_1(0.35)=0.017413` (max at `m=1`), `β_fus=0.69772613` (`R_1=1`), `R_1(2.2)=401.66`, `max_mR_m(2.2)=521.62` at `m=2`, and `max_mR_m(32)=5.656×10^{12}` at `m=9`. No bare-dual polymer/single-face proof of `(CF)` exists at crossover (`PROVED` arithmetic diagnostic; not a refutation of an RG-evolved terminal `(UCA*)`).

---

## 3. Recoupling positivity / obstruction (referee verdict)

**Basis-qualified local obstruction (`PROVED` exact algebra; C1-C2):** the local 4-fundamental seam tensor `T_{abcd}^{efgh}=\int U_{ab}U_{cd}\bar U_{ef}\bar U_{gh}\,dU` satisfies on all `256` index tuples

\[
T=P_0\otimes P_0+\tfrac13 P_1\otimes P_1,
\]

with `P_0` rank-1 singlet projector and `P_1=I-P_0` rank-3 triplet projector; both coefficients `(1,\,1/3)` are **positive** and the full trace is `4`. Expanded in the four `δ/ε` strand-pairing structures the coefficients are `+1/3,+1/3,−1/6,−1/6`: negativity is basis-level, not intrinsic to the local seam operator. Any "no positive local representation" claim must be qualified to the strand-pairing/loop-word basis or to a global closed-network statement. an earlier working report/an earlier working report replication confirmed.

**Exact negative recoupling (`PROVED` exact rational Racah/overlaps; C3-C7):**

- `{2\,2\,2;\,2\,2\,2}=-3/70` (Racah numerator `−17010`, four positive triangle factors; exact rational).
- `{1/2\,1/2\,1;\,1\,1\,1/2}=-1/3`, control `{1/2\,1/2\,1;\,1/2\,1/2\,1}=+1/6` (reproduces report's quoted values).
- Four-fundamental singlet recoupling overlaps: `⟨12|34|13|24⟩=+1/2`, `⟨12|34|14|23⟩=−1/2`, `⟨13|24|14|23⟩=+1/2` (D1-D2).

Thus no "termwise positive recoupling" proof exists. **What is not shown:** a negative spin-network evaluation on a **lattice-embeddable** connected support. The abstract 4-plaquette support of report has `Amp(1,1,1,1)=−1/8` (`QUOTE`; non-embeddable: every plaquette pair shares ≥3 links), and report/187 report 12 negative amplitudes among 238 abstract `F=2` seam supports, while all checked lattice-embeddable all-fundamental supports on `2^4` through weight 10 (3064 supports) and the embedded/seam/tower infinite families are positive (`QUOTE`, report/187; our B1-B3 confirm the fundamental cube/plane/`A_L` values). **Global sign `I(A)≥0` for all lattice-embeddable connected supports is `OPEN`.** Also note the report erratum (`QUOTE`, report): its claimed `S_8` refutation `98/6561` used the orientation-bug evaluator; corrected value is `1/648`, and its all-fundamental positivity theorem is false in the abstract class (`−1/8` counterexample) but survives on checked lattice supports.

---

## 4. Precise `(UCA*)` / `(CF)_SN` common specification

### 4.1 `(UCA*)` - repaired definition and referee audit

**Canonical specification (combines report §3.2, report/062/064, report §1.1; recommend `θ_*≤a/4`):**

> Fix `G=SU(2)`, `w_β(U)=e^{β\cosθ}`, block factor `L≥2` (`L≥13` odd in Smith/report), `a_*=L^{m_*}`, `n_0=ℓ_0/a_*∈2M_Bℕ`. There exist `a>0`, `θ_*∈(0,a/4]`, integer `m_*≥0`, `K≥m_*`, admissible `N`-independent `ℓ_0` with `n_0≥n_0^{crit}(a,θ_*)` (with explicit wrapping constants `C,c`), and a **single translation-invariant compatible family** of real polymer activities `w_*^{(N)}(P)` on finite connected `P⊂ℤ⁴` such that for every `N≥K`: (i) the finite-volume polymer expansion of `w_*^{(N)}` on the `n_0` and `2n_0` tori equals the exact terminal density `ρ_*^{(N)}` at scale `a_*`; and (ii) `sup_{N≥K}\sup_{x∈ℤ⁴}\sum_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*`.

- **Literal `(UCA)` fails (`COUNTEREXAMPLE`, PROVED exact rational certificate F1-F3):** with `a=1,θ_*=0.1≤a/2,n_0=2,u=0.01`, activity `u` on the `n_0` torus and `0` on the `2n_0` torus satisfies both separate KP bounds (`u e^a<11/400=0.0275<0.1`) yet `D=16n_0^4\log(1+u)>256·(0.01-0.00005)=2.5472>2/137=0.0145985`. Common compatible activity cancels bulk exactly because `16n_0^4-(2n_0)^4=0`.
- **`(UCA*)⇒E` is `PROVED-CONDITIONAL` on the standard Kotecký-Preiss cluster expansion:** common specification gives common bulk free energy; wrapping-polymer bound `|D|≤17C n_0^4 e^{-ca n_0}≤2/137` for `n_0≥n_0^{crit}`; exact defect transport `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` by the exact block factor `L^{N-m_*}`. It is **not** circular to assume `(UCA*)` and deduce `E`.
- **Referee notes / errata:** (i) report uses `θ_*≤a/4` while report and the original report quote `a/2`; both satisfy the elementary hard-core KP sufficient bound, but a common specification must pick one; recommend `a/4` for margin. (ii) earlier working reports leave `C,c` unnamed in the wrapping bound, so `n_0^{crit}(a,θ_*)` is not an explicit function unless `C,c` (or their `(a,θ_*)` dependence) are stated; `(UCA*)⇒E` is then conditional but non-effective (report observation, confirmed by reading). (iii) Strictness `E⇏(UCA*)` is `OPEN`/conjecture; only `(UCA*)⇒E` is proved (report Q6). (iv) All constants may be gigantic: `m_*≈5.09×10^8` at `h=e^{20},L=13` (and `≈1.19×10^9` at `L=3`), so `ℓ_0=a_*n_0` is enormous but allowed.

### 4.2 `(CF)_SN` - explicit non-circular target (proposal)

report's `(CF)` is not a standalone estimate: it names neither the reference `V_0`, nor `W^{(N)}`, nor the norm, nor `θ_W`, and defines `θ_W` by "small enough that cluster expansion converges and yields `(UCA)`" (circular; report §4). It also refers to six-spin kernels `N_e` that exist only in the **bare** Wilson expansion at `β`, not in the RG-evolved terminal density.

**Recommended common specification (aligns with report §3.4 and report §1.2):**

> **`(CF)_SN`.** Fix an explicit `N`-independent terminal scale `a_*=L^{m_*}` and a reference action/activity family `V_0^{(N)}` that is itself KP-small in a controlled class `(a,θ_*)` (e.g. a non-Wilson reference in `K_land` or the exact RG-evolved reference; **not** the bare single-plaquette Wilson action at crossover). Decompose the exact terminal density as `ρ_*^{(N)}(U)∝exp(−∑V_0^{(N)}−W^{(N)}(U))` (or as a polymer gas with activities `w_*^{(N)}`). Expand `W^{(N)}` in exact SU(2) spin-network variables with edge invariant projectors `P_e` and recoupling amplitudes `W_Λ(m)` (never `∏_eN_e`), collect connected cumulants `K_c^{(N)}` on connected finite supports `c⊂ℤ⁴`, and set `w_c^{(N)}=e^{K_c^{(N)}}−1` (or the standard cluster activity). Then `(CF)_SN` asserts: there exist `N`-independent `ℓ_0,K,m_*` and `a>0,θ_W>0`, with `θ_W` explicitly bounded by a function of `(a,θ_*)`, such that for all `N≥K`,
> `sup_{x∈ℤ⁴}∑_{c∋x}|w_c^{(N)}|e^{a|c|}≤θ_W`, and `V_0^{(N)}` has KP bound `≤θ_0` with `θ_0+θ_W` inside a stated cluster-convergence region.

- **Signed activities are allowed** for absolute-convergent cluster expansions (KP needs absolute summability of the majorant `|w_c|`, not positivity), but termwise positivity of the exact spin-network weights is **not** known (§3).
- **`(CF)_SN⇒(UCA*)` is `PROOF SKETCH WITH GAPS`:** one must separately prove the combinatorial cluster-expansion lemma converting the connected-cumulant bound relative to `V_0` into a single compatible KP polymer family of the full terminal density; a bound on `W` alone does not imply `(UCA*)` if `V_0` is not KP-small.
- **Bare-reference failure at crossover (`PROVED` arithmetic / `NUMERICAL`, quoted from report §1.2; consistent with our A/E checks):** at `β=2.2`, `Z_p=a_0(2.2)=2I_1(2.2)/2.2=1.740086`, `u=0.740086`, `20eu=40.235≫1`; `Σ_{m≥1}a_m/a_0=1.610927`; single-face tests fail at `β_c(r)=1.983351`, `β_c(b)=1.009400`, `β_c(t)=0.534215`, all far below `β≈2.2`. Hence `(CF)_SN` cannot be a bound around a bare single-plaquette Wilson reference at `β_eff=O(1)`.
- **Actual Wilson:** the terminal density after `N+m_*` block pushforwards has no known spin-network/polymer representation; `(CF)_SN` is `OPEN` and is the same crossover input as `(CB0)`/landing. Recommendation (report P0 R6 / report): either make `(CF)_SN` precise and prove/refute it with an explicit connected-kernel norm, or retire the positive-dual subplatoon; do not keep citing report `(CF)`.

---

## 5. Terminal landing `(CB0)/(CB1)` and threshold separation

### 5.1 Definitions, exact propagation, and status

- **Exact block-spin pushforward (`QUOTE` report Theorem 1 / report; `PROVED` algebra):** for exact isotropic `L`-block pushforward on a 4D torus, `Z_{Λ_{Lm}}(A)=Z_{Λ_m}(A')`, `ψ_{LT}(A)=ψ_T(A')`, `X_{LS}(LT;A)=X_S(T;A')`; after `K` blockings `X_fine=X_coarse`, `γ_fine=γ_coarse/L^K`. Therefore `(CB0)`'s inequality part is equivalent to the fine scaled one-box bound at the pinned boxes; its only added content is that the **exact non-Wilson coarse action** lies in a controlled strong-coupling class with explicit norm bounds. `(CB0)`/`(CB1)` are `OPEN` for actual 4D SU(2).
- **Exact one-step non-Wilson mismatch (`PROVED` series/arithmetic, G3-G5):** `a_1(β)=β⁴/128−β⁶/768+β⁸/1536+O(β^{10})` (`1/1536=1/6144+1/2048`), `a_2(β)=β⁸/110592+O(β^{10})`. Matching `2r_1(β_eff)=a_1` gives a single-Wilson prediction `3r_2(β_eff)=β⁸/32768`; exact mismatch `1/32768−1/110592=19/884736`, ratio `exact/Wilson=8/27`. Thus any single-`β_eff` Wilson reference fails at order `β⁸`; `(CB1)` must carry non-Wilson terms or a free-energy comparison budget.
- **`(CB1)` budget arithmetic (`PROVED`, G1-G2, G8):** sufficient `ψ_coarse+ε_*≤1/4097` (or `X`-route `X_coarse+ε_*≤1/8192`) with `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*`. Exact identities `2x−3x²−1/4097=4093/274945015808>0` at `x=1/8192` and `2/8192−1/4097=1/16781312>0` hold. Bounding `‖W_r‖` alone does not control `Δψ` (time-slice perturbation gives `|Δψ|=8λcT³+O(λ²T³)`; `QUOTE` report). Only exact RG (`W_r≡0`) or bulk-subtracted residual with uniform finite-size decay survives the `10^{27}`-`10^{387}` scale budgets (`QUOTE` report; not rederived).
- **Low-energy/strong-coupling window (`QUOTE`):** available 4D certificates `β≤0.3626` (conditional `0.36333`) or `β<β_*=(3−√5)/18=0.04244` versus crossover `β_eff=O(1)` (`≈1-2.2`), ratios `6.07/51.8/2.76/23.6`; no theorem covers the crossover.

### 5.2 Threshold separation `X_T≤1/8192` vs `ψ_T≤1/4097` - independent replication (`PROVED` correction; H1-H6)

For a reflection-positive/positive transfer spectrum `1=r_0≥r_i≥0`, `y_i=r_i^T`, `X_T=\log(1+\sum_{i≥1}y_i)`, `ψ_T=2X_T-\log(1+\sum_{i≥1}y_i²)`, one has `g(X_T)≤ψ_T≤2X_T` with `g(x)=2x-\log(1+(e^x-1)²)`. I independently replicate report's correction (and confirm it is not an error in report):

- **Rank-2 counterexample (`PROVED`/`NUMERICAL`, H1-H4):** take `r_1=e^{1/8192}-1=1.220778e-4>0`. Then `X_T=1/8192` and `ψ_T=g(1/8192)=2.4412572202×10^{-4}`, which is **strictly greater** than `1/4097=2.4408103490×10^{-4}` by `4.469×10^{-8}`. This spectrum is realized by the positive 2-state transfer matrix `M=[[16+r,4(1-r)],[4(1-r),1+16r]]/17` (all entries positive; eigenvalues `1,r`; H4). Exact rational certificate: using `e^x−1≤x/(1−x)` for `0<x<1`, `2x−x²/(1−x)²−1/4097=50311169/1125899856515072≈4.468530×10^{-8}>0` at `x=1/8192` (H3).
- **Converse (`NUMERICAL`, H5):** `g` is strictly increasing and `g(1/8192)>1/4097`, so `ψ_T≤1/4097` forces `X_T≤x_*=1.2204796621×10^{-4}=0.999816939/8192<1/8192`.
- **Consequence / erratum:** `(CB0)`'s `X_T≤1/8192` implies only `ψ_T≤2X_T≤1/4096`, **not** `ψ_T≤1/4097`; `(CB0)` and `(CB1)`'s `ψ≤1/4097` are not interchangeable. The arithmetic `2x−3x²>1/4097` at `x=1/8192` (`4093/274945015808>0`) is true (G1) but `2x−3x²` is **not** a universal upper bound on `ψ` (rank-2 gives `ψ≈2x−x²>2x−3x²`; H6). Patch public `(CB0)/(CB1)` wording (an earlier working report-style conversion notes; `DILATION_DEFECT_INVERSE.md` line 34 per report) to state `X≤1/8192 ⇒ ψ≤1/4096` and `ψ≤1/4097 ⇒ X≤x*<1/8192`; no actual-Wilson status changes.

---

## 6. O4 chain links and consumer constants (existence side; no gap implication)

**Chain map (statuses from earlier working reports/report, spot-checked/arithmetic verified where marked; `QUOTE` for OCR-level primary locators):**

| Link | Statement / constants | Status |
|---|---|---|
| Printed Balaban inputs | `(B1)` minimizers/analyticity; `(B2)` propagators/kernel decay; `(B3)(a-d)` small fields, fluctuation integral, Gaussian `Z`, second moment; `(B4)` large fields with `β_B∈(0,1/7]` (CRE p.255/LF2 p.389); `(B5)` insertions; `(B6)` large-field histories | `QUOTE` at OCR level (report; no page-image check); `(B1)` citation needs `Bal85v`; `(B2)` narrow; `(B3)(b)` derived packaging; `(B4)` needs Remark-4.7 statement lock/`β_B>0` in Lean |
| `O4a` | finite-torus order-`g²` difference `|Π_T−Π^{T,ℤ}|≤K₂N_b³g²(1+\log(1/g))²`, `K₂=576eK₁/r₀²`, etc. | `PROVED-CONDITIONAL` on `(B1),(B3)(a,b)` + Lemmas 4.13-4.14 (earlier working reports; report) |
| `O4b(+)` | `F₂(A)=z₂(A)−z₂(0)` holomorphic on `D_{r₀/2}`, `F₂(0)=0`, `|F₂|≤K₂N_b³` (or `2K₂N_b³` depending normalization), `|e_T(g,A)−e_T(g,0)−g²F₂(A)|≤K₄N_b⁶g⁴`; `a=6`, `4a+8=32` (G6) | `PROVED-CONDITIONAL` on printed `(B1),(B2),(B3)(a,b),(B5)` + complex-`B` reading; if refused, residual hypothesis `(A1-C)`; RG2 Lemma 1/2 supports complex-`B` at OCR level (report) |
| `O4c`/`(LOC2)` | tree-localization `(L2_T)`; `Π^{(2)}(x)` infinite-volume limit with exponential decay `C₅e^{-δ₁|x|}`; 23 Wick pairings, 463 monomials (report) | `PROVED-CONDITIONAL` on unprinted unpackings `(RW2)+(LOC5)` (report) or `(W),(H),(A),(TL)+(B5')` (report); **print-only `OPEN`**; Gaussian row-sum-only counterexample (an earlier working report) |
| literal `L10` | O4a+O4b+O4c + tail contraction `(NF1)-(NF4)` + coefficient condition `(E4)` (`B_eff≤B_L` one-sided, `=B_L` two-sided; `B_eff=β\log L`, `β` free) | **`OPEN`**; finite jets cannot decide `(E4)`; `(O4a-c)` does not imply `c₂≤B_L`/equality (abstract Gaussian counterexample) |
| `c₂`/two-loop | `c_G=11/(3π²)=0.37151100669`, `γ₂=51/121=0.42148760331`, `c_*=17/(3π⁴)=0.05817389944`, `c_G²γ₂=c_*`; `B_L(3)=0.0639105608`, `B_L(13)=0.1492131060` | `PROVED` algebra/arithmetic (`QUOTE` earlier working reports); actual `c₂≤B_L`/`=B_L`/history independence `OPEN`/`CONJECTURE` |
| Consumer constants | `2/137=0.0145985401…` (`G7`); `x_*=0.002711571818` root of `Φ_*(x)=2Σ 2^{3−i}\log(1+(e^{3^i x}−1)²)=2/137`; `s_*=e^{x_*}−1=0.002715251454`; `C_*=1708/25=68.32`; `q=C_*·2/137=3416/3425=0.9973722628`; `δ₁₀^max=(25/1708)q^{1024}=9.892662648×10^{-4}` (`F4-F7`) | `PROVED` arithmetic (recomputed here); `E⇔(B_*)` on window `[δ₁₀^max,x_*]` `QUOTE` report; `E` `OPEN` |
| Consumer chain | `E⇒` uniform gap + thermal trace on dyadic boxes (Smith Prop. 10.76) `⇒` Hypothesis 10.16 `⇒` `spec H⊂{0}∪[m,∞)`; `E` does not supply existence/OS/nontriviality | `QUOTE` deterministic consumer; mass gap `OPEN` |
| Separation | O4/P0/L10/c₂ are existence-side; Smith existence half uses `(B1)-(B3)+` Lemmas 4.13/4.14/Prop. 4.30/Thm 4.8(i)-(v), **not** literal L10/O4a-c; none implies `E`, `(B°)`, `(H2)` or gap | `PROVED` logic/`QUOTE` report; remaining hard inputs `(I1),(I2),E` `OPEN` |

**Referee verdict on O4:** `O4a` and `O4b+` are legitimate conditional reductions (their constants/arithmetic replicate); `O4c` is not discharged from printed Balaban and remains conditional on explicitly unprinted readings; literal `L10`, `c₂=B_L`, and history independence remain `OPEN`; none of this closes the mass gap or even `E`.

---

## 7. External integration (report verified findings; statement fidelity and credits)

**No external result closes or bounds any Opening-12 target.** From `the working archive` (snapshot 2026-12-23 04:20Z; 97 PASS/0 FAIL; raw evidence in `the working archive`), treated as verified `QUOTE`/`FACT` rather than re-fetched here:

- **Clay:** still "Unsolved"; "no proof of this property is known". **KITP** statements 3 (Nov 9) and 4 (Nov 25): Lean proof validated "according to standard problem statements", initially "a bit too weak", stronger tests passed, release "not an endorsement"; no unique infinite-volume limit and no mass gap.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), Apache-2.0; `submissions/openai-20261028/submission` 9,477 Lean files/9,508 blobs; Wightman QFT from 4D Wilson lattice for every simple compact `G`; README: **no unique infinite-volume limit, no mass gap**. Related `an external public claim-YM-20261028` (`3456e5e`), `an external public claim-YM-20261104`, `an external public claim-informal-20261115` (`continuum-yang-mills-theory.pdf`). Use as statement/consumer/Lean architecture reference only; credit an external public claim, Apache-2.0 (keep LICENSE/NOTICE/THIRD_PARTY).
- **Shoal** `shoal/yang-mills-mass-gap` (<https://shoal.club/shoal/yang-mills-mass-gap>), snapshot 02:33Z: map construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3; issues **#8** (V-2, closed: isolated Linux rerun + second-party rerun; real Landrun vs development modes separated) and **#11** (V-5, closed: Alpöge-Sussman full build 12,589 modules ~9h54m, axioms `propext/Classical.choice/Quot.sound`, SU(2), one observable, subsequential, no mass gap); explicit: never say "half solved". Use verification protocol/statement-fidelity controls; no gap input.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (pushed 2026-11-21T01:22:29Z; license **None**; 12,591 Lean files/322 MB): SU(2) only, subsequential, one observable, OS axioms, asymptotic freedom; more Lean promised not in commit; authors say not satisfactorily vetted. **Cite only; no licence file; do not copy files.**
- **Statement-fidelity controls:** `hairer/humanise-yang-mills` (CC-BY-4.0) PR #339 merged 2026-11-13 proves `YangMills.JointExistence` from a scalar generalized free field (axioms `[propext, Classical.choice, Quot.sound]`): negative/free-field control; `scottnarmstrong/yang-mills-informalization` (Apache-2.0): map/outline of an external public claim Lean at `3456e5e`, 8 parts/32 units/989 statements, 278-pp + 306-pp drafts; explicitly not claiming uniqueness/clustering/mass gap; `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0): `ClayYM` candidate with guards (spectral ladder, hidden vacuum, hidden slow mode; 32 mutation tests), definitions only.
- **Adjacent lower-dimensional / reusable (not 4D pure YM):** `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, ≈194,300 lines, no sorry, standard axioms; paper `paper/mass_gap_abelian_higgs_3d.pdf`; Theorem 1.1 3D abelian Higgs/scalar QED3: small-coupling Higgs-phase window, subsequential infinite-volume+continuum limit, reflection positivity, Hardy gap `m/δ0>0`, nontrivial, non-free 4-point; uses Balaban 1982/BIJ 1985 and `scottnarmstrong/balaban-lean` (Apache-2.0); companions Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0; does not claim uniqueness/rotation invariance/gap size; **3D abelian Higgs only**). `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0): Lean 4 Wilson area law/exponential clustering strong coupling `SU(N)`, `d≥2`, `4n|β_W|<1`, 664 theorems, zero sorry, axiom gate; explicitly "not the Clay problem". `ColinBundschu/mass-gap` (Apache-2.0; Zenodo 22018060): in-progress Lean, finite truncation/representation/spectral criterion, weak-coupling continuum incomplete. These are reusable Lean/method templates for block-average/KP/strong-coupling lemmas, **not** proofs of `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)` or `E`.
- **Purity-bootstrap lineage / adjacent:** an external public claim Haldane gap (Sept 24, 2026), Grover arXiv:2611.07400, rStation 20 AI-generated preprints (papers #2/#4/#10/#11/#20; no explicit licence; unrefereed; `CLAIMED`), Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D only), Misumi arXiv:2612.00849 (`R²×T²`, fixed compact `N`, weak coupling; not `R⁴`), Shen arXiv:2611.39042 (anisotropic semi-strong), Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings), Nissim arXiv:2510.22788 (U(N) large-N), Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds β=6, exact rational certificates, no continuum/gap, no licence), arhancanli/yang-mills-mass-gap (WIP conditional threshold 0.058, no licence, "mass gap NOT proved"), Smith Zenodo 24094979 (CC-BY-4.0; conditional on Hypothesis 10.16, `D_N≤2/137`), One Cube Hexagon `2610.00341v7` (CC-BY-4.0; one averaged cube estimate ⇒ gap, whole-tuning OPEN). **None supplies an Opening-12 estimate.**

---

## 8. Errata / action queue (for integrator; do not edit `the public repository` directly)

| # | Item | Finding | Action |
|---:|---|---|---|
| 1 | **report 2D exact torus** | Formula `Z_n=e^{-βn²}Σa_m^{n²}` and thresholds `1.12750/0.49681` are wrong (missing `(m+1)^{-n²}` corner factor). Correct formula/thresholds: report/062/064/067; true `β(D_3=2/137)=2.7251056`, `β(D_2=2/137)=1.0255996`. | Withdraw report 2D correction from public use; keep its fusion/star/KP-barrier content (check whether cube uses wrong q_m too) and cross-reference report errata map. |
| 2 | **Threshold conversion `X≤1/8192` vs `ψ≤1/4097`** | Rank-2 RP counterexample gives `X=1/8192`, `ψ=2.4412572202e-4>1/4097`; exact rational certificate. `2x−3x²>1/4097` true but not a universal upper bound on `ψ`. | Patch any `(CB0)/(CB1)`/`DILATION_DEFECT_INVERSE` wording: `X≤1/8192⇒ψ≤1/4096`; `ψ≤1/4097⇒X≤x*<1/8192` (report finding, independently replicated here). |
| 3 | **`(UCA*)` spec wording** | report uses `θ_*≤a/4`, earlier working reports quote `a/2`; `C,c` in wrapping bound unnamed so `n_0^{crit}` non-explicit. | Use single canonical `(UCA*)` (§4.1) with explicit `C,c`/`n_0^{crit}` dependence; state `E⇏(UCA*)` is `OPEN`/conjecture, not theorem. |
| 4 | **report `(CF)` / report** | report `(CF)` under-specified/circular; its Lemma 1.2 product-`N_e` identity and 2D uniform testbed are false; report's positive audit of Lemma 1.2 is `ERROR` (report/291). report is partly error (2D formula); report had the orientation-bug `98/6561` and false abstract positivity theorem. | Cite only repaired `(CF)_SN` (§4.2) and report/060/062/064 + report/184 corrected results; retire product-`N_e` route. |
| 5 | **Local positivity basis** | `T=P0⊗P0+(1/3)P1⊗P1` has positive channel weights; negative `−1/6` coefficients are in strand-pairing basis. | Qualify "no positive local representation" to strand-pairing/loop-word basis or global statement (report/186). |
| 6 | **Bare-reference `(CF)_SN` at β=2.2** | Bare single-plaquette reference fails KP/character smallness at β=2.2 (`Z_p=1.740086`, `20eu=40.235`; `Σa_m/a0=1.610927`; thresholds `1.983/1.009/0.534`). | Do not state `(CF)_SN` around bare Wilson reference at crossover; use RG-evolved/`K_land` reference and label `(CF)_SN` `OPEN`. |
| 7 | **O4 labels/scopes** | `O4a/O4b+` conditional on printed Balaban + complex-`B`; `O4c` conditional on unprinted `(RW2)+(LOC5)`; literal `L10`/`c₂=B_L` OPEN; O4 does not feed `E`/gap or Smith existence (`T48_14`). | Preserve labels; no a candidate result/mass-gap claim from O4; patch `E_±` LF2 p.356 credit and `β_B` statement lock as report. |
| 8 | 2D torus bulk convention | `a_0^{n²}` cancels in `D_n`; `Z_1` exact series `1+β/4+…` vs toy `1+β/8+…` confirms `(m+1)^{-n²}`, not `2n²`. | Cite exact series/table in any public 2D calibration note. |

---

## 9. Files, reproducibility, and limits

- `the working archive` - this report.
- `the working archive` - pure Python 3 stdlib, deterministic; `checks.py > checks.log` reproduces **55 PASS / 0 FAIL** (sections A-H).
- `the working archive` - full PASS/FAIL log.
- Public candidate submitted to integrator inbox via `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/OPENING12_R2_REFEREE_VERDICT.md` (submission path printed by script; `the public repository` never edited).
- **Limits:** no actual 4D SU(2) Wilson estimate, no proof of `E`, `(CF)_SN`, `(UCA*)`, recoupling global positivity, `(CB0)/(CB1)`, `(O4c)`, literal `L10`, `c₂=B_L`, or the mass gap. Exact Fraction/Decimal checks are finite/algebraic/numerical tests only; transcendental thresholds are high-precision Decimal (`NUMERICAL`), not interval-certified. Shared Balaban/Smith/earlier working reports/report claims are quoted/read, not reproved from primary literature or page images. External material is quoted from report's verified survey/primary files (not re-fetched here); Alpöge-Sussman is cite-only (no licence); no third-party code imported or executed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
