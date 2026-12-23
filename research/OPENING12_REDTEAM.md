# report - R1 Red-Team: Opening 12 (Constructive RG and strong-coupling closure)

**Slot:** report · **Role:** R1 Red-Team · **Opening 12** (report..110 platoon)
**Date:** 2026-12-23 · **Workdir (all writes):** `[redacted]/yang-mills/the working archive`
**Public submission:** filed through `the release process/submit_public.py --wave report --slot report --theme block` (private integrator inbox; `logs/submit.log`), destination `research/report.md` plus `research/report.py`; `the public repository` untouched.

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM`/`REPAIR` as ancillary tags. All counterexamples below live in the labelled abstract positive-partition / exact finite / solvable classes unless explicitly stated; **no claim is a proof or disproof about the actual 4D SU(2) Wilson measure beyond conditional reductions**. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `(O4c)`, `c_2≤B_L`, Smith `E`, the mass gap, and Clay remain `OPEN`.

---

## 0. Verdict at a glance

1. **No top-tier/a breakthrough. All actual-Wilson Opening-12 targets remain `OPEN`** (`E`, `(CF)_SN`, `(UCA*)`, `(CB0)`, `(CB1)`, `(UPT)`, `(O4c)` unconditionally, `c_2≤B_L`, `(P)`). The strongest surviving Wall-I link is `(UCA*_RT) ⇒ E` conditional on standard KP; O4 links are conditional existence-side/pinning bookkeeping only.

2. **New exact obstructing theorem (`PROVED`) - KP torus pressure ceiling and `E ⇏ (UCA*)` (`COUNTEREXAMPLE`, abstract positive-partition class).** For any translation-invariant polymer activity family on the four-torus of side `n` with absolute KP norm `Σ_{P∋x}|w(P)|e^{a|P|} ≤ θ ≤ a/4`,
   ```
   log Z_n ≤ Σ_P |w(P)| ≤ n^4 θ e^{-a} ≤ n^4 (a/4)e^{-a} ≤ n^4/(4e),    1/(4e)=0.09196986… .
   ```
   (Proof: `Z_n ≤ exp(Σ_P|w(P)|)`, translation counting `Σ_P|w(P)| ≤ n^4 Σ_{P∋0}|w(P)|`, and `|P|≥1`; no positivity of activities is needed beyond `Z_n>0`.) Consequently `(UCA*)` (in either the no-reference form of report or the fixed-reference `A_ref` form of report/106) forces a pressure ceiling on the density ratio. The positive tower
   ```
   Z_{N,n} = (1+N)^{n^4}  (independent of N inside each torus family; free energy grows with N)
   ```
   has `D_N(S) = 16 n^4 log(1+N) − (2n)^4 log(1+N) = 0` (with `n=S L^N`) for every side `S` and every `N`, so **`E` holds with constant `0`, every `ℓ_0` and `K=1`**, while for **any fixed reference action `A_ref` independent of N** (finite `f_ref(n_0)=n_0^{-4}log Z_{ref,n_0}`) KP pressure ceiling requires `log(1+N) ≤ f_ref(n_0)+1/(4e)` for all `N≥K`, contradicted as `N→∞`. Thus **`E` does not imply `(UCA*)`** even with a fixed reference; `(UCA*)` is strictly stronger than `E` in the abstract positive-partition class. This settles the question report Q6 / report listed as `OPEN`/conjecture. (Constant-`ε` version `Z_n=(3/2)^{n^4}` already violates `log(3/2)=0.405465 > 1/(4e)` for the empty reference.)
   Scope: abstract positive torus partition functions with bulk factorization (same class as report/060/249/251); **not** a statement about actual Wilson, whose `E` and `(UCA*)` are both open.

3. **Wrapping-constant erratum (`PROVED` arithmetic; concurs independently with report).** Under the standard KP finite-size bound `|log Z_n − n^4 f| ≤ C n^4 e^{-c a n}` (absolute-value/signed activities), at `2n_0` the error is `C(2n_0)^4 e^{-2can_0}=16 C n_0^4 e^{-2can_0}`, so
   ```
   |D(ρ;n_0)| = |16ε_{n_0}−ε_{2n_0}| ≤ 16 C n_0^4 e^{-can_0} + 16 C n_0^4 e^{-2can_0} ≤ 32 C n_0^4 e^{-can_0}.
   ```
   The `17=16+1` constant repeated in report and report/106/107 is valid **only** with the extra condition `e^{-ca n_0}≤1/16` (or after absorbing a factor 2 into `C→C'=2C`, since `17·2C=34C≥32C`). Put `e^{-ca n_0}≤1/16` into `n_0^crit` (as report does) or replace `17` by `32`; the implication `(UCA*)⇒E` and existential `n_0^crit` are unaffected. Errata to report §2.4, report §2.1, report Lemma 1.2, report §3.3.

4. **`(CF)_SN` / `(UCA*)` common specification red-team result.** A `<CF>_SN` that bounds only a "connected remainder" without fixing the reference is vacuous: choosing `V_0=−log ρ_*` absorbs the entire density and gives zero remainder (`PROVED` logical certificate with exact 2-site example). report's composite `(REF)_KP(a,θ_0;V_0)+(CF)_SN(a,θ_W;V_0)` with `θ_0+θ_W≤θ_*≤a/4` repairs this and makes `(CF)_SN⇒(UCA*)` a triangle inequality on total activities; report/106 lack an explicit `θ_0+θ_W` budget and report uses `θ_*≤a/2` (outside the standard `≤a/4` KP guarantee; definitions are monotone, so use `≤a/4`). Bare single-plaquette reference fails at the crossover: at `β=2.2`, `u=2I_1/β−1=0.740086`, `20 e u=40.235≫1`, `Σ_{m≥1}a_m/a_0=1.610927`, and `e^{2.2}−1=8.025 ≫ sup_{a>0}(a/4)e^{-a}=1/(4e)=0.09197`, so `(REF)_KP` cannot hold for a bare Wilson reference (`PROVED` inequality + `NUMERICAL` values). The reference must be RG-evolved (open). **Recommendation:** make the total-activity `(UCA*_RT)` the single target; if `(CF)_SN` is kept, use the report composite form with explicit `(REF)_KP` and `θ_0+θ_W≤θ_*≤a/4`, and drop the under-specified report `(CF)`.

5. **Recoupling positivity is false as a general theorem; the obstruction is basis-qualified (`PROVED` finite exact).** SU(2) 6j symbols are sign-indefinite: `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=−1/3`, `{1/2 1/2 0;1/2 1/2 0}=−1/2`, `{2 2 2;2 2 2}=−3/70`, `{1 1 1;1 2 2}=−1/√20`; scans: doubled spins `1..4` give `180/363` negative/nonzero, doubled `0..4` give `272/566`, integer spins `0..3` give `304/642`, integer `1..3` give `238/476`. Loop closure `tr J^q=2,0,−2,0,2,0,−2` is negative for `q≡2 mod 4`. Product-`N_e` is refuted by the exact 4D `L=2` wrapped spin-1/2 plane: `∏_e N_e=1` while the exact spin-network weight is `1/16` (`W=2^{-L^2}`; direct 2D contraction `2^{−E}·2^{loops}=1/16`). Local seam tensor `T=P_0⊗P_0+(1/3)P_1⊗P_1` is positive in the spin-channel basis but has `(+1/3,+1/3,−1/6,−1/6)` in the `δ/ε` pairing basis; no nonnegative local `δ/ε`-pairing/positive-loop gas represents Wilson. **Consequence:** `(CF)_SN` must use absolute values of signed recoupling amplitudes; positivity assumptions cannot prove it, while an absolute-value KP majorant does not require positivity.

6. **Terminal landing `(CB0)/(CB1)` audit (`PROVED` algebra; actual-Wilson `OPEN`).** Two-box `(CB0)` does **not** imply `(R_0)` (exact positive-partition profile on `S_K=3^K`: `D_1(1)=0` so `E` holds at `ℓ_0=1`, `(CB0)` boxes sides `{1,2}` take zero action `X=0≤1/8192`, yet `D_{K+1}(3^K)−D_K(3^K)=1` violates `(R_0)` for every finite `C_0` once `3^K>C_0`). `(UPT)` is the correct all-torus bridge and strictly stronger than `(CB0)`/`(UCA*)`. CB1 arithmetic verified exactly: `2/8192−1/4097=1/16781312>0`, `2x−3x²−1/4097=4093/274945015808>0` at `x=1/8192`, per-step budgets `1/(4097·57)=4.282×10^{-6}`, `1/(4097·811)=3.010×10^{-7}`. 4D one-step non-Wilson mismatch verified: `a_1=1/6144+1/2048=1/1536`, `a_2^exact/a_2^Wilson=8/27`, mismatch `19/884736`. Sibling report's new order-`β^10` connected bent-loop residual is **arithmetically verified** (`r_1=β/4−β^3/96+β^5/1536`, `E_f=β^8/32768−7β^10/1572864`, `P_bent=β^8/32768−β^10/98304`, residual `3β^10/524288`); its surface-enumeration counts (1 area-8, 3 area-10) remain author-reported finite computation (not re-enumerated here). Actual 4D `(CB0)/(CB1)` stay `OPEN`; strong-coupling frontier `β≤0.3626`/`0.3633` is `≥2.75×` below crossover `≈1-2.2`.

7. **O4 chain and consumer constants audited exactly (`PROVED` arithmetic; links conditional/`OPEN`).** `O4a` and `O4b+` are `PROVED-CONDITIONAL` on printed Balaban `(B1),(B2),(B3)(a,b),(B5)` plus Lemma 4.13/4.14, with `O4b+` depending on the complex-`B` reading of RG2 Lemma 1/2 (OCR lines 190/226; the dangling `BP_RG2_COMPLEX_B.md` note is absent and its factor-2 correction is absorbable-report repair; earlier working reports caveat: no page-image audit, so keep it a reading-level condition). `O4c/LOC2` is `PROVED-CONDITIONAL` on the unprinted `(RW2)+(LOC5)`; print-only `OPEN`. Exact constants verified: `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, rational prefactor `c_G²γ_2=c_*` (`121/9·51/121=17/3`), `B_L(13)=0.149213106`, `B_L(3)=0.063910561`, `128β_0β_1=187/18` (`π^{-6}` factor), `B_L/A_L=17/(11π²)`, `M=4a+8=32` at `a=6`, 23 pairings / `463=1·4+3·9+1·9+3·16+15·25` monomials (report's displayed `437` is an erratum), `310547/33032192<2/137`, `1/4097<2/137`, `32^{15}128^2<63^{15}`, `32^{14}128^2>63^{14}`. `(O4a-c)` do **not** imply `c_2≤B_L` or `c_2=B_L` or history independence: exact Gaussian toy `F_2=½(1+θA_0+A_1)²+λA_0A_1−½` has `∂_0∂_1F_2=θ+λ`, shifting `c_2` arbitrarily above `B_L(13)≈0.1492` (e.g. `θ=1,λ=7/50` gives `c_2=57/50=1.14`) while preserving the structural `(O4a-c)` bounds. Consumer constants `C_*=1708/25=68.32`, `q=3416/3425<1`, `Φ_*(x_*)=2/137` at `x_*=0.002711571818`, `s_*=e^{x_*}−1=0.002715251454`, `δ_{10}^{max}=(25/1708)q^{1024}=9.892662648×10^{-4}<x_*`, `K_4(V)=9V−3`, log-`β` coefficient `22.5`, `15log8=31.19162313` all verified. **Scope erratum to earlier working reports:** O4 links are not in Smith's *existence* consumer DAG (agreed), but they are not wholly disjoint from `E`: earlier working reports-O4AC §5 gives `(O4a)+ (O4b+)+ (O4c)+` uniform `c_2≤B_L +` v4 `(P)` `⇒` upper pinning `⇒ E` (`PROVED-CONDITIONAL`, using `310547/33032192<2/137`). They cannot close `E` alone; wording "do not feed `E`" should read "do not feed Smith's existence half and, without uniform `c_2≤B_L` and `(P)`, do not imply `E`."

8. **Sibling cross-checks.** report's spectral lemma `X≤ψ≤2X` (`X=log(1+s)`, `ψ=2log(1+s)−log(1+q)`, `q≤s²≤s<1`) is `PROVED`; consequences `X≤1/8192⇒ψ≤1/4096>1/4097` (gap `1/(4096·4097)=5.96×10^{-8}`), `X≤1/8194⇒ψ≤1/4097`, `ψ≤1/4097⇒X≤1/4097` verified exactly. report's confirmation that report's errata-queue item 6 is a false alarm is consistent with our exact series check (`3β^10/524288` in the `r_1=I_2/I_1` convention; factor `1024` is the `t=2r_1` convention). report's 2D torus adjudication agrees with our exact `2D W=(m+1)^{-n²}` check (report/062/064 correct; report's `e^{-βn²}Σa_m^{n²}` formula is false and should be withdrawn/relabelled); exact `D_n≥0` from `0<b_m≤1` and `S_{2n}≤S_n^4` is correct.

---

## 1. Red-team repaired common specification

### 1.1 Setting (quoted Smith/report data) and exact defect invariance (`PROVED`/`QUOTE`)

`G=SU(2)`, fundamental representation, odd `L≥13`, `h≥h_F`, `a_N=L^{-N}`, exact-shooting `β_N(h)`, admissible `ℓ_0∈2M_Bℕ`, `a_*=L^{m_*}` (`m_*≥0` fixed independent of `N`), `n_0=ℓ_0/a_*` required to be an admissible integer torus side (`n_0∈2M_Bℕ`), `K≥m_*`. For a density `ρ` on the `n^4`-site torus set
`D(ρ;n):=16 log Z_{ρ,n} − log Z_{ρ,2n}`, `D_N(h;S):=16 log Z_N(S)−log Z_N(2S)`.
Exact block pushforward with block factor `b=L^{N-m_*}` gives `Z_N(ℓ_0)=Z_{ρ_*^{(N)},n_0}`, `Z_N(2ℓ_0)=Z_{ρ_*^{(N)},2n_0}`, hence `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` (`PROVED` algebra; report (1.7)). `E` is `∃ℓ_0∈2M_Bℕ ∃K ∀N≥K: D_N(h;ℓ_0)≤2/137`.

### 1.2 `(UCA*_RT)` (recommended precise statement; `OPEN` for actual Wilson)

> There exist `a>0`, `θ_*∈(0,a/4]`, integer `m_*≥0`, `K≥m_*`, admissible `ℓ_0` with `n_0=ℓ_0/a_*∈2M_Bℕ` satisfying `n_0≥n_0^crit(a,θ_*)`, a fixed translation-invariant reference action `A_ref` independent of `N` (either the zero/empty reference or a fixed RG-type reference, never `ρ_*^{(N)}`), and a **single** compatible translation-invariant family of real polymer activities `w_*^{(N)}(P)` on finite connected `P⊂Z^4` such that for all `N≥K`:
> (i) the finite-volume polymer expansion of `w_*^{(N)}` relative to `A_ref` on the periodic tori of side `n_0` and side `2n_0` equals the exact terminal density ratio `ρ_*^{(N)}/ρ_ref` on both tori (fix the torus polymer convention: non-wrapping embedded polymers, or wrapping lifts with a specified summation rule);
> (ii) `sup_{N≥K} sup_{x∈Z^4} Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|} ≤ θ_*`.
> Here `n_0^crit(a,θ_*) := min{n≥1 : 32 C_0(a,θ_*) n^4 e^{-c a n} ≤ 2/137}` (equivalently `17 C_0` under the added condition `e^{-ca n}≤1/16`), with `C_0,c>0` the KP wrapping constants (independent of `N`).

Quantifier order is `∃(a,θ_*,m_*,K,ℓ_0,A_ref, polymer convention)` with `n_0≥n_0^crit` inside the existential, then `∀N≥K`, one family, `sup_N`. `(a,θ_*,m_*,\ell_0,K,A_ref)` may depend on `G,L,h,M_B`; none on `N`. The literal report `(UCA)` without a common compatible family is **false-by-counterexample** (`a=1, θ_*=0.1≤a/4, n_0=2, u=0.01`: `u e^a=0.027183≤0.1`, `D=16·2^4 log(1.01)=2.5472847>2/137=0.01459854`; same activity on both tori gives `D=0`; exact rational lower bound `16·16(1/100−1/20000)=1592/625>2/137`).

### 1.3 Lemma (`(UCA*_RT)⇒E`; `PROVED-CONDITIONAL` on standard KP)

By KP for absolute majorants on periodic tori, `|log Z_{ρ,n}−n^4 f|≤C n^4 e^{-c a n}` for one bulk free energy `f` (single compatible translation-invariant specification). Bulk cancellation `16 n_0^4−(2n_0)^4=0` gives `D(ρ;n_0)=16ε_{n_0}−ε_{2n_0}`. With `|ε_n|≤C n^4 e^{-can}`, `|D|≤16 C n_0^4 e^{-can_0}+16 C n_0^4 e^{-2can_0}≤32 C n_0^4 e^{-can_0}≤2/137` by `n_0≥n_0^crit`; defect invariance then gives `E`. (If `e^{-can_0}≤1/16`, the bound is `17 C n_0^4 e^{-can_0}`.) `PROVED-CONDITIONAL`; no actual-Wilson instance.

### 1.4 Proposition (`E ⇏ (UCA*_RT)`; `COUNTEREXAMPLE`, abstract positive-partition class)

Let `Z_{N,n}=(1+N)^{n^4}` for `N≥1` and torus side `n` (positive, translation invariant, bulk factorizes with `f_N=log(1+N)`). Then for every side `S` and every `N`: `D_N(S)=16 n^4 log(1+N)−(2n)^4 log(1+N)=0`, so **`E` holds** (constant `0`, any `ℓ_0`, `K=1`); also `D(ρ_*^{(N)};n_0)=0`. Suppose `(UCA*_RT)` held with a fixed reference `A_ref` independent of `N`. Apply the KP torus pressure ceiling (§0 item 2; proof below) to the ratio polymer gas on the `n_0`-torus:
`log(Z_{N,n_0}/Z_{ref,n_0}) ≤ n_0^4/(4e)`, i.e. `log(1+N) ≤ f_ref(n_0)+1/(4e)` for every `N≥K`, where `f_ref(n_0)=n_0^{-4}log Z_{ref,n_0}` is finite and independent of `N`. Contradiction as `N→∞`. Hence `(UCA*_RT)` fails for every fixed reference and every `K`; `E⇏(UCA*)` in the stated abstract class. Variant with constant density: `Z_n=(3/2)^{n^4}` has `D_n=0` for all `n` but `log(3/2)=0.405465>1/(4e)=0.0919699` (and `>1/(2e)=0.18394`), so fails even for the empty reference (also under the weaker `θ_*≤a/2` convention). Scope: abstract positive partition class, not actual Wilson.

Proof of pressure ceiling (`PROVED`): for a polymer gas `Z_n=Σ_{Γ compatible}∏_{P∈Γ}w(P)`, `Z_n≤Σ_{Γ}∏|w(P)|≤Σ_{k≥0}(1/k!)(Σ_P|w(P)|)^k=exp(Σ_P|w(P)|)`. Translation invariance and `|P|≥1` give `Σ_{P on torus}|w(P)| ≤ n^4 Σ_{P∋0}|w(P)| ≤ n^4 e^{-a}Σ_{P∋0}|w(P)|e^{a|P|} ≤ n^4 θ e^{-a} ≤ n^4 (a/4)e^{-a} ≤ n^4/(4e)`, since `max_{a>0}(a/4)e^{-a}=1/(4e)` at `a=1`. (Works for signed activities via absolute values; no positivity of `w` is used.)

### 1.5 `(CF)_SN` repair: composite reference + connected cumulants or total activity

- **Absorption vacuity (`PROVED` logical):** if a definition bounds only a connected remainder `W` after writing `ρ∝exp(−V_0−W)` with no constraint on `V_0`, choosing `V_0=−log ρ` gives `W=0` and norm `0≤θ_W` for every density (verified exactly on the 2-site density `ρ=3^{x_1+x_2}/16`). Such `(CF)_SN` is not a mathematical estimate.
- **report composite repair (recommended if a split is kept):** fix `V_0` with explicit reference bound `(REF)_KP(a,θ_0;V_0)`: `e^a||e^{-V_0}−1||_∞≤θ_0` (or polymer reference norm `≤θ_0`), define connected Ursell/Mayer activities `w^{c,(N)}(P)` of `e^{−W^{(N)}}` relative to `ν_0^⊗` with absolute KP norm `||w^c||_{KP,a}:=sup_x Σ_{P∋x}(Σ_{basis α}|w^c_α(P)|)e^{a|P|}`, and require `||w^{c,(N)}||_{KP,a}≤θ_W` uniformly with `θ_0+θ_W≤θ_*≤a/4`. Then total activity `w_0+w^c` satisfies `(UCA*_RT)` by the triangle inequality and standard Ursell/KP conversion (`PROVED-CONDITIONAL`). Without explicit `(REF)_KP` and the `θ_0+θ_W` budget (report/106 variants), `(CF)_SN⇒(UCA*)` remains `PROOF SKETCH WITH GAPS` or vacuous.
- **Bare reference fails at crossover (`PROVED` bounds / `NUMERICAL`):** at `β=2.2`, `e^β−1=8.025 > sup_{a>0}(a/4)e^{-a}=1/(4e)=0.09197` (so `(REF)_KP` impossible), and in Bessel terms `u=0.740086`, `20eu=40.235>1`, `Σ_{m≥1}a_m/a_0=1.610927`; thresholds `β_KP=0.3824366` (`20eu=1`), `β_c(t_m)=0.5342151`, `β_c(r_m)=1.9833511`, all below `2.2`. A reference must be RG-evolved (open) or `(RS)` added explicitly.
- **Recommendation:** retire report `(CF)`; use `(UCA*_RT)` as the single target, with report's composite `(REF)_KP+(CF)_SN` acceptable only as an equivalent total-activity reformulation, not a shortcut.

---

## 2. Recoupling positivity / obstruction (exact checks)

All items below are `PROVED` finite exact arithmetic in `checks.py` §A/§I (Racah formula in `Fraction`; exact `2×2` loop matrix; combinatorial 2D/4D torus contraction).

| Item | Exact value/result | Status |
|---|---|---|
| 6j negative entries | `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=−1/3`; `{1/2 1/2 0;1/2 1/2 0}=−1/2`; `{0 1 1;1 1 1}=−1/3`; `{1 1 1;1 2 2}=−1/√20`; `{2 2 2;2 2 2}=−3/70` | `PROVED` |
| 6j positive controls | `{1/2 1/2 1;1/2 1/2 1}=+1/6`; `{1 1 1;1 1 1}=+1/6` | `PROVED` |
| 6j scans | doubled spins `1..4`: `180/363` negative/nonzero; doubled `0..4`: `272/566`; integer spins `0..3`: `304/642`; integer `1..3`: `238/476` | `PROVED` |
| Loop closure sign | `tr J^q=2,0,−2,0,2,0,−2` for `q=0..6`; loop fugacity `2(−1)^{q/2}` negative for `q≡2 mod 4`; `P12∉span(P13,P14)` | `PROVED` |
| 2D torus sheet | `W=(m+1)^{−n²}`; `n=1,2,3`: `1/2,1/16,1/512`; direct `2^{−E}2^{loops}` matches | `PROVED` |
| 4D `L=2` wrapped spin-1/2 plane | `V=16,E=64,P=96`; `4P=6E=384`; plane faces `4`, in-plane links `8`, normal `56`; every `N_e=1` (`∏=1`) yet exact `W=1/16` | `PROVED`/`COUNTEREXAMPLE` to product-`N_e` |
| Local seam tensor basis | `T=P_0⊗P_0+(1/3)P_1⊗P_1>0` in spin-channel; pairing coefficients `(+1/3,+1/3,−1/6,−1/6)`; no nonnegative local `δ/ε` pairing/positive-loop gas represents Wilson | `PROVED` finite/class-qualified (report/186/188; report/110) |

Consequences (`PROOF SKETCH WITH GAPS`/`OPEN` as noted): no termwise-positive or product-`N_e` proof of `(CF)_SN`/`(UCA*)`; signed recoupling amplitudes must be controlled in absolute value. Absolute-value KP does not need positivity, so sign-indefiniteness is not a no-go for `(CF)_SN*` itself; whether a lattice-embeddable connected support has negative full activity remains `OPEN` (abstract non-embeddable support `Amp=−1/8`, report; all checked lattice supports through weight 10/12/16 positive, report/187, report finite audit).

---

## 3. Terminal landing `(CB0)/(CB1)` and O4 chain audit

### 3.1 `(CB0)` two-box does not imply `(R_0)` (`COUNTEREXAMPLE`, abstract positive partition class)

As in report §5.3 (rechecked exactly in `checks.py` §F): `L=3`, `T_0=1`, coarse boxes `(2,2,2,1),(2,2,2,2)` get zero action (`Z=1`, `X=0≤1/8192`); on disjoint isotropic sides `S_K=3^K` (`K≥1`) set `log I_N(S_K)=1/16` for `N≥K+1` and `0` otherwise (`0` elsewhere). Then `D_r(1)=0` for all `r` (so `E` holds at `ℓ_0=1`), while `D_{K+1}(3^K)−D_K(3^K)=1` for all `K≥1`; `(R_0)` would require `1≤C_0 3^{-K}`, impossible once `3^K>C_0` (checked `C_0=100,K=5`; `10^6,K=13`; `10^{10},K=21`). Only the uniform all-torus hypothesis `(UPT)` implies `(R_0)` (and `(UPT)⇒E` directly). `(CB0)`/`(CB1)` imply `E` through exact propagation/tuning, not through `(R_0)`.

### 3.2 CB1 budget arithmetic and one-step mismatch (`PROVED` exact)

- `2/8192−1/4097=1/16781312>0`.
- `2x−3x²−1/4097` at `x=1/8192` equals `4093/274945015808=1.48866×10^{-8}>0` (true arithmetic identity; as report notes it is not a universal upper bound on `ψ`).
- Uniform additive per-step budgets: `1/(4097·57)=4.282123×10^{-6}` (`m=57`), `1/(4097·811)=3.009631×10^{-7}` (`m=811`).
- 4D one-step coarse marginal: `a_1=1/6144+1/2048=1/1536`; `a_2^exact=1/110592` vs Wilson-matched `a_2^Wilson=1/32768`; ratio `8/27`; mismatch `19/884736`.
- report order-`β^10` bent-loop residual arithmetic: `c_0=1+fβ²/8+β⁴/192+…`, `c_1=β/4+β³/48+β⁵/1536+…`, `r_1=c_1/c_0=β/4−β³/96+β⁵/1536+…`; `E_f=2r_1^8+6r_1^{10}=β^8/32768−7β^10/1572864+…`; `P_bent=2r_1^8=β^8/32768−β^10/98304+…`; connected residual `6r_1^{10}=3β^10/524288+…` (all exact `Fraction`; `checks.py` §H). Surface-enumeration count `1+3` is author-reported.

### 3.3 O4 chain links and consumer constants

| Link/constant | Status | Verified content |
|---|---|---|
| `(O4a)` | `PROVED-CONDITIONAL` on `(B1),(B3)(a,b)`, Lemma 4.13/4.14 | `|F_g|≤2M_0`, `\|F_g−ℓ̃\|≤2K_1N_b^3g²`; `N_b³g²≤g^{13/8}`; `K_2=576eK_1/r_0²` |
| `(O4b+)` | `PROVED-CONDITIONAL` on printed Balaban `(B1),(B2),(B3)(a,b),(B5)` + complex-`B` OCR reading of RG2 Lemma 1/2; dangling `BP_RG2_COMPLEX_B.md` absent, factor-2 absorbable | `a=6`, `|F_2|≤K_2^FN_b^3`, `\|e_T−g²F_2−e_T(0)\|≤K_4N_b^6g^4`; `M=4a+8=32`; scale-sharpened `a=0,M=8` only under all-`n` `(LOC2*_∞)+(O4c)` |
| `(O4c)/LOC2` | print-only `OPEN`; `PROVED-CONDITIONAL` on unprinted `(RW2)+(LOC5)` | 23 Wick pairings `1+3+1+3+15`; exact `463` monomials (not 437; ≤575 is only a bound); `δ_1=δ_0/2`, `κ_V=κ_0/2` |
| `c_2` uniformity/ID | `OPEN`; not implied by `(O4a-c)` (`COUNTEREXAMPLE` Gaussian toy) | `c_G²γ_2=c_*` (`121/9·51/121=17/3`); `c_G=11/(3π²)=0.371511`, `c_*=17/(3π⁴)=0.0581739`, `γ_2=51/121`; `B_L(13)=0.149213106`; `B_L/A_L=17/(11π²)`; `128β_0β_1=187/18` |
| `(O4a-c)` + uniform `c_2≤B_L` + v4 `(P)` | `PROVED-CONDITIONAL` ⇒ `E` via pinning | explicit bound `310547/33032192<2/137`; `32^{15}128^2<63^{15}`, `32^{14}128^2>63^{14}`; ascent `r=15` minimal |
| Consumer `E` constants | verified exact/numeric | `2/137=0.014598540146`, `C_*=1708/25=68.32`, `q=3416/3425=0.99737226`, `x_*=0.002711571818` (`Φ_*(x_*)=2/137`), `s_*=0.002715251454`, `δ_{10}^{max}=9.892662648×10^{-4}<x_*`, `K_4(V)=9V−3`, `22.5`, `15log8=31.19162313` |
| `(CB0)/(CB1)` actual 4D SU(2) | `OPEN` | strong-coupling frontier `β≤0.3626`/`0.3633` vs crossover `≈1-2.2`; `(CB0)` fine one-box restatement; `(CB1)` needs non-Wilson reference with summed error `<1/4097` |

**Scope correction:** O4 links are disjoint from Smith's *existence* consumer DAG (no `O4`/`L10`/`P0` ancestor of `T48_14`, `T48_5`, `EXIST_*`, `E1_*`, `WIGHT_*`), as report verified. They are **not** disjoint from the mass-gap seed `E`: `(O4a)+(O4b+)+(O4c)+` uniform `c_2≤B_L +` v4 `(P)` `⇒ E` (`PROVED-CONDITIONAL`, report-O4AC §5). earlier working reports wording "O4 links do not feed `E`" is overbroad; qualified form: they cannot close `E` alone and without the open uniform `c_2` and `(P)` inputs.

**Spectral comparison (`PROVED`):** for `s=Σp_i<1`, `q=Σp_i²≤s²≤s`, `X=log(1+s)≤ψ=2log(1+s)−log(1+q)≤2X=2log(1+s)`. Hence `X≤1/8192⇒ψ≤1/4096`, missing `ψ≤1/4097` by `1/(4096·4097)=5.96×10^{-8}`; exact calibrated implications are `X≤1/8194⇒ψ≤1/4097` and `ψ≤1/4097⇒X≤1/4097`. Patch any equivalence wording in `(B°)/(M°)` copies.

---

## 4. Audit of Opening-12 siblings (final snapshot 12:07 IST; see `logs/audit_scan.log`)

| Slot | Snapshot status | R1 audit |
|---|---|---|
| report | delivered (174 lines; `checks.py` claimed) | Strong B1: quantifier-cleaned D1-D7 (`(UCA*)` with fixed KP-small reference `μ_0`, combined `θ_*≤a/4`, explicit order), `(CF)_SN` with fixed reference and `θ_c≤θ_c^max`; conditional `(CF)_SN⇔(UCA*)⇒E` in the fixed-reference KP class (construction requirement "no connected terms other than spin-network cumulants" flagged `OPEN`). Independent `S_8` two-vertex proof `Amp=(min(m1,m2)+1)/((m1+1)^4(m2+1)^4)>0` (values `1/128,1/648,1/2187`), confirming report's `98/6561` erratum was itself an evaluator artifact (report/187/297). Repeats the invalid universal `17 C n_0^4e^{-can_0}` in Prop. 1(c) (needs `e^{-can_0}≤1/16` or 32); D7 "O4 ... disjoint from E" overbroad (pinning caveat). |
| report | delivered (256 lines; 59 PASS claimed) | Strong independent B2: finds the 17→32 wrapping repair (concurred here), composite `(REF)_KP+(CF)_SN`, 6j counts `304` (`{0..3}^6`) and `238` (`{1,2,3}^6`) verified by our scan (`304/642`, `238/476`), `{0 1 1;1 1 1}=−1/3`, `{1 1 1;1 2 2}=−1/√20` verified. Its `Amp=2^{V−E}` formula for embedded degree-2 surfaces is plausible/class-limited; cube `1/16`, flat block `1/8` consistent with our checks. |
| report | delivered (199 lines; 31 PASS claimed) | New β^10 connected residual arithmetic independently verified (`3β^10/524288`). Repeats invalid universal `17=16+1` in §2.1 (needs `e^{-can_0}≤1/16` or 32); its `(CF)_SN` version lacks explicit `(REF)_KP`/`θ_0+θ_W` budget and norm normalization remains `PROOF SKETCH WITH GAPS`. All Wilson claims `OPEN`. |
| report | delivered (249 lines; 38 PASS claimed) | Strong E1: spectral `X≤ψ≤2X` and threshold correction verified; 6j counts `272/566` verified; report item-6 false-alarm explanation consistent with our exact `3β^10/524288`; however §1.2 uses `θ_*≤a/2` (standardize `≤a/4`) and Lemma 1.2 repeats the 17 constant without the `e^{-can_0}≤1/16` condition (must use 32 or add condition). Its `A_ref` fixed-reference repair is strengthened by our variable-pressure tower counterexample (`E⇏(UCA*)` even with any fixed reference). |
| report | delivered (186 lines; 83 PASS claimed) | Useful consumer-DAG separation and exact lattice amplitudes; repeats 17=16+1 in §3.3 (errata same as above); §0 item 5/§4 "O4 links do not feed E" overbroad (see §3.3 scope correction). Its finite 2D/cube/consumers checks agree with ours. |
| report | skeleton (13 lines) | Nothing to audit at snapshot. |
| report | delivered (205 lines; 55 PASS claimed) | Strong R2 referee: 2D torus adjudication agrees with our exact `(m+1)^{-n²}` sheet check; `{2 2 2;2 2 2}=−3/70` verified by our Racah (`square 9/4900`, sign −); `E⇏(UCA*)` listed `OPEN`/conjecture is now settled negatively by our tower (abstract class); "O4/P0/L10 do not feed E" needs the same scope qualification. |

**Consolidated errata/repairs (all `PROVED` unless noted):**
1. Wrapping constant: replace `17 C n_0^4e^{-can_0}` by `32 C n_0^4e^{-can_0}`, or add `e^{-can_0}≤1/16` to `n_0^crit` (report, report Prop. 1(c), report, report, report; report already repaired).
2. `E⇏(UCA*)`: report Q6 / report `OPEN`/conjecture → `COUNTEREXAMPLE` in abstract positive-partition class (variable-pressure tower `Z_{N,n}=(1+N)^{n^4}`; robust to fixed reference `A_ref`).
3. `(UCA*)` specification: fix reference (or empty reference), torus polymer/wrapping convention, `n_0∈2M_Bℕ` integer admissible, `K≥m_*`, `θ_*≤a/4`; report's `≤a/2` should be tightened.
4. `(CF)_SN`: drop reference-free/report `(CF)`; use only report composite `(REF)_KP+(CF)_SN` with `θ_0+θ_W≤θ_*≤a/4`, or total-activity `(UCA*_RT)`; report/106 gaps noted.
5. `O4` scope: not in Smith existence DAG, but conditionally feeds `E` via pinning with uniform `c_2≤B_L` + v4 `(P)`; do not write "O4 does not feed E" unqualified (report D7, report §0/§4, report verdict table).
6. Complex-`B`: replace dangling `BP_RG2_COMPLEX_B.md` citation by direct RG2 Lemma 1/2 OCR locators (`rg2.txt:190,226`, factor 2 absorbable); keep OCR/no-page-image caveat as reading-level condition (report vs report adjudicated: lemma-level analyticity is printed in OCR, but not print-audited).
7. 2D torus: report formula/thresholds withdrawn (agrees report; our exact sheet weight confirms report/062/064 formula).
8. earlier working reports "O4 links do not feed E": qualify as above; O4 links do not close E alone.
9. No erratum needed for report β^10 arithmetic (verified), report spectral lemma (verified), report/104/106/110 6j counts (verified), report item-6 false-alarm correction (consistent).

---

## 5. What would change the verdict (OPEN items)

- **Actual Wilson `(UCA*)`/`(CF)_SN*`:** prove a uniform-in-`N` KP terminal activity bound (absolute recoupling cumulants) at `β_eff=O(1)` for the exact non-Wilson RG pushforward, or prove the bare reference fails / a counterexample in the terminal class. `OPEN`.
- **Strictness direction `(UCA*)⇒E` vs `E`:** our abstract tower shows `E ⇏ (UCA*)`; whether actual-Wilson `E` holds while `(UCA*)` fails is not decidable until one is proved. `OPEN` for actual Wilson.
- **Recoupling global sign:** find/exclude a lattice-embeddable closed connected support with negative full activity (weight ≥12 on `2^4`, non-factorizing ≥3-block loops); prove/refute seam factorization. `OPEN`.
- **Terminal landing:** actual 4D `(CB0)`/`(CB1)`/`(UPT)`, non-Wilson reference with summed error `<1/4097`, or uniform all-torus polymer class. `OPEN`.
- **O4:** `(LOC2)` from printed Balaban (`(RW2)+(LOC5)`), unconditional `(O4c)`, uniform `c_2≤B_L`/`c_2=B_L`, v4 `(P)`, literal L10 tail `(NF1)-(NF4)+(E4)`. `OPEN`.

---

## 6. Reproduction and files

From `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py > checks.log        # exit 0; SUMMARY: PASS=137 FAIL=0; pure stdlib; ~5 s
python3 audit_scan.py > logs/audit_scan.log   # read-only inventory (needs logs/ dir)
```
Files: `REPORT.md`, `checks.py`, `checks.log`, `audit_scan.py`, `logs/audit_scan.log`, `submit.sh`, `logs/submit.log`; `tmp_6jscan.py` is a scratch scan (results incorporated into `checks.py` §I). All checks deterministic; no file reads in `checks.py`; no external packages. Submission manifest: `integration/inbox/W37__W37-109__20261223T070803850828Z__opening-12-red-team-kp-pressure-ceiling-e-does-not-imply-uca` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push).

---

## 7. Credits, licences, external adaptation (from report survey; verified summary only)

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification/statement-fidelity protocol only; never "half solved"; frozen statement also satisfied by a free field (humanise PR #339). No gap input.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Wightman QFT from Wilson lattice; no unique infinite-volume limit and no mass gap. Related `an external public claim-YM-20261028` commit `3456e5e`. Existence/statement-architecture reference only.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file - cite only, do not copy files): SU(2), subsequential, one observable, OS axioms, no gap; Shoal #11 full build (~9 h 54 m, standard axioms).
- **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry, standard axioms; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) and `scottnarmstrong/balaban-lean` (Apache-2.0): 3D abelian Higgs/scalar QED3 continuum+Hardy gap, **not pure 4D YM**; method/Lean template only.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0): Lean strong-coupling Wilson area law/exponential clustering (`4n|β_W|<1`), not gap; **scottnarmstrong/yang-mills-informalization** (Apache-2.0), **hairer/humanise-yang-mills** (CC-BY-4.0) PR #339 free-field control; statement-fidelity only.
- **KITP Yang-Mills Working Group** statements 3 (2026-11-09) and 4 (2026-11-25): existence validation, not endorsement of uniqueness/gap.
- Conditional/unrefereed external items (calibration only, not inputs): Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; v4 Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); rStation papers (no explicit licence; AI-generated; cite only); arhancanli/yang-mills-mass-gap (no licence; cite only); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); Grover arXiv:2611.07400; an external public claim Haldane gap; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Yi Yu Zenodo 25530047 (no licence; certificate packaging only); Meurice arXiv:2612.06189; Aronow-Lopatto Hexagon `2610.00512v1` (CC-BY-4.0). None supplies 4D Wilson `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)` or O4 closure.
- Internal: report/058/060/062/064 (Opening 7), report/184/186/187/188 (Opening 21 signs), report/224/261 (complex-B/O4), report/247/248/249/251/253 (Opening 28/CB/UPT), report/291/294 (route map/triage), report, report, report; report survey; report..110 sibling reports at snapshot. Credit and licence terms preserved; no unlicensed files copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
