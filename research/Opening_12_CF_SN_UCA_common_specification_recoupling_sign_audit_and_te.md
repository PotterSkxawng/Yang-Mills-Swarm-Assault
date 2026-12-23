# report - Opening 12 (E1 Exploit-Recent): common specification for `(CF)_SN`/`(UCA*)`, recoupling sign audit, and terminal-landing checks

**Slot:** report (Opening 12, E1 Exploit-Recent) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (**38 PASS / 0 FAIL**).
**Labels used strictly:** `PROVED` (exact algebra/finite computation reproducibly checked here), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks prior-report statements not re-derived from primary sources.

---

## 0. Verdict at a glance

1. **No top-tier/a breakthrough and no actual 4D SU(2) Wilson theorem.** Actual-Wilson `E` (Smith fixed-box seed), `(CF)_SN`, `(UCA*)`, `(RS)`, terminal landing `(CB0)/(CB1)`, `(UPT)`, and the mass gap remain **`OPEN`**.
2. **Common specification delivered (§1; repaired definitions, `PROVED`/`PROVED-CONDITIONAL` conditional algebra).** `(UCA*)` is stated with one fixed translation-invariant reference action on both fixed tori `n_0, 2n_0`, one compatible polymer specification, explicit absolute-value Kotecký-Preiss norm `‖·‖_{KP,a}` with `θ_* ≤ a/2`, and explicit quantifier order. `(CF)_SN` is the exact spin-network connected-cumulant bound around that same reference including recoupling amplitudes `W_Λ(m)` (signed activities allowed), plus the reference-smallness clause `(RS)` that report showed is required for `(CF) ⇒ (UCA)`. Conditional chain: `(CF)_SN + (RS) ⇒ (UCA*) ⇒ E` with exact constants `17` and `2/137`.
3. **Reference-smallness audit (`PROVED`/`NUMERICAL`, exact high-precision values in `checks.py` §C).** At the upper crossover scale `β_eff=2.2` the bare single-plaquette reference fails every available small-activity test: `u=Z_p−1=0.740086`, `20 e u=40.235>1`; exact face-weight sum `Σ_{m≥1} a_m/a_0=1.610927` (naive `≤1/e` fails above `β=0.636227`); crude single-face KP thresholds are `0.534215` (naive 4D), `1.009400` (exact 2D), `1.983351` (report toy). Thus `(RS)` cannot be discharged by a bare single-face reference at crossover; the reference must be RG-evolved (unproved) or `(RS)` added explicitly.
4. **Recoupling sign obstruction verified independently (`PROVED` exact finite checks, §2).** Exact SU(2) `6j` symbols are sign-indefinite (`272` negative entries among `566` nonzero in doubled spins `0..4`; `{1/2 1/2 1; 1 1 1/2}={1/2 1/2 1; 1/2 3/2 1}=−1/3` exactly), while the 4-fundamental link tensor is the positive spin-projector combination `P_0⊗P_0+(1/3)P_1⊗P_1` and has pairing-basis coefficients `(+1/3,+1/3,−1/6,−1/6)` on all 256 index tuples. An independent exact fundamental spin-network evaluator gives plane `= 1/16` and the abstract 4-plaquette support `= −1/8`; local positivity therefore does not imply global closed-support positivity. This is a genuine obstruction to positivity-only/product-`N_e` proofs of `(CF)`, not to the absolute-value `(CF)_SN`; lattice-embeddable positivity remains `OPEN` (no counterexample through weight 10; earlier working reports).
5. **Terminal-landing / coarse-action exact checks and one erratum-queue resolution (§3).** Exact rational Bessel series reproduce the one-step 4D marginal `e_1=β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840+O(β^16)`, the `8/27` Wilson mismatch `19β^8/884736`, and the bent two-coarse-plaquette connected term `6r_1^10=3β^10/524288+O(β^12)`. **report errata-queue item 6 is a false alarm:** report's `3β^10/524288` is correct because `r_1=I_2/I_1=β/4+O(β^3)`; the reported factor-1024 mismatch came from conflating `r_1` with `t=2r_1=I_{n+1}/I_1`-normalised `t≈β/2` used in report.
6. **Exact spectral comparison of `(B°)` and `(M°)`: `X ≤ ψ ≤ 2X` in the small-trace regime (`PROVED`, §1.4).** Hence `X≤1/8192 ⇒ ψ≤1/4096`, which misses the stated `ψ≤1/4097` threshold by `1/(4096·4097)≈5.96×10⁻⁸`; exactly calibrated thresholds are `X≤1/8194 ⇒ ψ≤1/4097` and `ψ≤1/4097 ⇒ X≤1/4097`. The two constants are independent but factor-2 comparable.
7. **O4 chain links and consumer constants audited (§4).** Exact links `O4a → O4b+ → (O4c) ← (LOC2*) ← (W,H,A,TL)`, `O4b+` exponent `a=6` (`M=4a+8=32`, scale-sharpened `a=0,M=8`), `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, exact `c_G²γ_2=c_*`, `(UPT)` strictly stronger than `(CB0)` and `(UCA)`, `s_max(p)=1+(a−υ)/p` with `(a,υ)=(2,1/10)` giving `2.9,1.95,49/30,59/40`. Actual Wilson steps stay `OPEN`.
8. **Foreign/external findings integrated accurately (§5).** Shoal #8/#11 verification protocol, an external public claim Oct package `319ecd5` (existence only), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara 3D abelian Higgs Lean + `balaban-lean`, `bharathsrivats` strong-coupling area-law Lean, KITP statements, and rStation/AI claims (unrefereed comparators only). No external result supplies 4D Wilson `E/(CF)_SN/(UCA*)/(CB0)/(CB1)`.
9. **Public submission:** filed through `the release process/submit_public.py --wave report --slot report --theme block` (see §7); no direct `the public repository` edit; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

---

## 1. Precise common specification: `(UCA*)` and `(CF)_SN`

### 1.1 Setting and quantifiers (`QUOTE` Smith data as in report §3.1 + repaired clauses from report)

Let `G=SU(2)`, fundamental representation, odd `L≥13`, terminal `h≥h_F`, lattice spacing `a_N=L^{-N}`, exact-shooting Wilson coupling `β_N(h)`, admissible box sides `ℓ_0∈2M_Bℕ`. Let `Z_N(S)` be the periodic 4-torus Wilson partition function at physical side `S` (lattice side `S L^N`) and
`D_N(h;S) := 16 log Z_N(S) − log Z_N(2S)`.
Smith's seed is
`(E)`: `∃ ℓ_0∈2M_Bℕ, K : ∀ N≥K, D_N(h;ℓ_0) ≤ 2/137`.

Fix an integer block factor `b≥2` (called `L` in prior reports) and let `A_*^{(N)}` be the exact `N`-fold block pushforward (the exact conditional effective action) on the coarse torus of side `n` at fixed physical spacing `a_*` (i.e. `a_* n = ℓ_0`), constructed by exact disintegration `e^{−A_*^{(N)}(V)}:=∫_{Q^{-1}(V)}e^{−A_{β_N}}(U)dν_V(U)`. The terminal-box defect equals the fine defect by exact block-spin propagation:
`D_N(h;ℓ_0) = D(A_*^{(N)}; n_0)  := 16 log Z_{n_0}(A_*^{(N)}) − log Z_{2n_0}(A_*^{(N)})` (`PROVED`/`QUOTE` report Lemma 1.2, report (1.7)).

### 1.2 Definition `(UCA*)` - repaired uniform terminal polymer specification

> **(UCA*)** There exist fixed data, independent of `N`:
> - a terminal coarse scale `a_*=b^{m_*}`, integer `m_*≥0`, and `n_0:=ℓ_0/a_*∈2M_Bℕ` (with `ℓ_0∈2M_Bℕ` chosen once);
> - **one fixed translation-invariant reference action** `A_ref` on the coarse lattices (normalised by fixing its zero mode; independent of `N`);
> - **one compatible polymer specification** `(𝒫, |·|)` on the infinite coarse lattice and **one common norm**
>   `‖w‖_{KP,a} := sup_x Σ_{P∋x} |w(P)| e^{a|P|}`,
>   with constants `a>0`, `θ_*≤a/2`, and `K∈ℕ`;
>
> such that for every `N≥K`, **on both tori** `Λ_{n_0}` and `Λ_{2n_0}`, the exact terminal density `ρ_*^{(N)} := Z^{-1}e^{−A_*^{(N)}}` divided by the same reference density `ρ_ref := Z_ref^{-1}e^{−A_ref}` admits a polymer representation (the same `(𝒫,|·|)`; signed activities allowed) with activities `w_*^{(N)}(P)` satisfying
> ```
> sup_{N≥K} sup_x Σ_{P∋x} |w_*^{(N)}(P)| e^{a|P|} ≤ θ_* ≤ a/2,
> ```
> and `n_0` is chosen large enough for the KP wrapping estimate below.

Differences from report's literal `(UCA)` (all repairing report §4.1-4.2):
1. `A_ref` is fixed once and is **not** allowed to equal `ρ_*^{(N)}` itself (this removes vacuity: taking reference = terminal density would give `w_*=0` for every sequence, including sequences with unbounded `D`).
2. The **same** pair `(A_ref, (𝒫,|·|))` and constants `(a,θ_*)` must work on both `n_0` and `2n_0` tori; no torus-dependent re-specification of the polymer model.
3. `n_0=ℓ_0/a_*` is an explicit integer with `ℓ_0∈2M_Bℕ`; the quantifier `sup_{N≥K}` is outside the torus and site supremum.
4. Signed activities are permitted provided the **absolute-value** norm is bounded (absolute majorant is what KP needs); positivity of all activities is neither assumed nor available in the spin-network basis (see §2).

### 1.3 Definition `(CF)_SN` - exact spin-network connected-cumulant norm

Write the exact terminal density relative to the reference `A_ref` as
`e^{−A_*^{(N)}} = e^{−A_ref} · exp[−W_*^{(N)}]`, where `W_*^{(N)}` is the connected multi-plaquette remainder (zero for exact single-plaquette laws and a sum of connected cumulants in general). Expand `W_*^{(N)}` in the exact spin-network basis: on each linked connected support `A` of coarse plaquettes,
`W_*^{(N)}(U) = Σ_{A connected} Σ_{m_•≥1} (∏_{p∈A} a_{m_p}^{(N)}) · ConnSN_A(m_•; U)`,
where `ConnSN_A` is the **connected** (proper-cumulant / Möbius-connected) part of the exact spin-network contraction `W_Λ(m)` including all recoupling coefficients (`W_Λ(m)=∫_{G^E}∏_p χ_{m_p}(U_p)dU_e`; edge projectors of rank `N_e`, **not** the product `∏_e N_e`; report §1.2 `PROVED`). The support activities are the Fourier/spin-network coefficients `w_*^{(N)}(A,m_•;U)` entering the polymer KP norm.

> **(CF)_SN** With the fixed reference `A_ref`, block data `(ℓ_0, m_*, n_0)` and compatible polymer specification of `(UCA*)`, there exist `θ_W<∞` and `K` such that for all `N≥K` the connected spin-network activities of `W_*^{(N)}` satisfy
> ```
> sup_{N≥K} ‖w_*^{(N)}‖_{KP,a} = sup_{N≥K} sup_x Σ_{P∋x} |w_*^{(N)}(P)| e^{a|P|} ≤ θ_W < ∞,
> ```
> including the actual recoupling amplitudes `W_Λ(m)` (absolute values taken termwise) and all connected multi-plaquette cumulants at terminal coupling `O(1)`.

**Reference-smallness clause `(RS)` (the missing hypothesis of report §4.2).** There exist constants `θ_ref<∞` and `C_cum<∞` (depending only on the fixed `(𝒫,|·|,a)` and the cluster-expansion combinatorics) such that the reference density itself has `‖w_ref‖_{KP,a} ≤ θ_ref` and `θ_ref + C_cum θ_W ≤ θ_* ≤ a/2` for `θ_W` from `(CF)_SN`.

### 1.4 Conditional implications and exact constants

> **Lemma 1.1 (spectral comparison `X≤ψ≤2X`; `PROVED` here).** Let `T≥0` be trace-class with simple top eigenvalue `λ_1>0`, and let `X:=log(1+Σ_{i≥2}p_i)`, `p_i:=(λ_i/λ_1)^T`, and `ψ:=2log Tr T^T − log Tr T^{2T}=2log(1+Σp_i)−log(1+Σp_i²)`. If `Σp_i<1` (in particular if `X≤1/8192`), then
> `X ≤ ψ ≤ 2X`.
> *Proof.* Put `s=Σp_i`, `q=Σp_i²`. Since `q≤s²≤s`, `1+s≥1+q`, so `(1+s)²/(1+q)≥1+s`, giving `ψ≥X`; and `1+q≥1` gives `ψ≤2log(1+s)=2X`. ∎
> **Threshold consequences (`PROVED` arithmetic).** `X≤1/8192 ⇒ ψ≤1/4096`; since `1/4096−1/4097=1/(4096·4097)`, the stated `(M°)` constant `1/4097` is sharper than the naive transport `2/8192`; exactly, `X≤1/8194 ⇒ ψ≤1/4097` and `ψ≤1/4097 ⇒ X≤1/4097`. (In `B_ALONG_TUNING`/`RG_CROSSOVER_ATTACK` both `(B°)` and `(M°)` are used separately as sufficient bridge data.)

> **Lemma 1.2 (`(UCA*) ⇒ E`; `PROVED-CONDITIONAL` on the standard KP wrapping estimate).** Assume `(UCA*)` with `n_0` large enough that `17 C(a,θ_*) n_0^4 e^{−c a n_0} ≤ 2/137`. Then `D_N(h;ℓ_0) ≤ 2/137` for all `N≥K`, i.e. Smith `E`.
> *Proof sketch (same as report Lemma 3.1, now with the fixed reference of §1.2).* KP convergence with absolute-value majorant gives for a translation-invariant periodic polymer gas `|log Z_{Λ_n}−n^4 f|≤C(a,θ_*) n^4 e^{−c a n}`. Applying this to both `n_0` and `2n_0` tori and using `16 n_0^4−(2n_0)^4=0` cancels the bulk term, giving `|D(A_*^{(N)};n_0)|≤17 C(a,θ_*) n_0^4 e^{−c a n_0}≤2/137`. Exact block invariance identifies `D(A_*^{(N)};n_0)=D_N(h;ℓ_0)`. The constant `17` is an explicit combinatorial wrapping-amplification factor from report (3.2); no claim is made that `17` is optimal. ∎

> **Lemma 1.3 (`(CF)_SN + (RS) ⇒ (UCA*)`; `PROVED-CONDITIONAL` on the standard KP cluster expansion around a KP reference).** If the reference has `‖w_ref‖_{KP,a}≤θ_ref`, the connected remainder has `‖W_*^{(N)}‖_{KP,a}≤θ_W` for all `N≥K`, and `(RS)` holds, then the combined density `ρ_*^{(N)}/ρ_ref` admits a polymer representation in the same `(𝒫,|·|)` with absolute-value norm `≤θ_*≤a/2` uniformly in `N`, i.e. `(UCA*)` holds.
> *Status.* The implication is the standard cluster expansion for a polymer gas with reference plus connected cumulants; report §4.2 showed that without `(RS)` it is false/gapped at `β_eff=2.2` (bare single-face reference fails). With `(RS)` the missing step is explicit and checkable; we keep the label `PROVED-CONDITIONAL` because we do not re-prove the full KP cluster-expansion theorem here.

> **Proposition 1.4 (bare-reference numerical failure at crossover; `NUMERICAL` + exact series, `checks.py` §C).** At `β_eff=2.2` (upper principal crossover scale), for the bare single-plaquette Wilson reference:
> - `c_0(2.2)=Z_p=1.7400860…`, `u:=Z_p−1=0.7400860…`, hence the necessary plaquette-KP inequality `20 e u≤1` fails by `20 e u=40.23524…`;
> - the exact face-weight sum is `Σ_{m≥1}a_m/a_0=1.6109269…` (with `a_m=2(m+1)I_{m+1}/β`), so the naive test `Σ a_m/a_0≤1/e` already fails for `β>0.636227…`;
> - the crude single-face KP tests (`∃a>0: Σ ratio_m e^{am}≤a`) have thresholds `β_c=0.534215` (naive 4D face ratio `(m+1)I_{m+1}/I_1`), `1.009400` (exact 2D ratio `I_{m+1}/I_1`), `1.983351` (report toy `b_m/(m+1)`); at `β=2.2` all three fail with margins `1.6109, 0.6697, 0.0810`.
> Hence `(RS)` cannot be met by any bare single-plaquette reference at the upper crossover; reference evolution or an explicit `(RS)` hypothesis is load-bearing.

### 1.5 Common-specification summary table

| Item | Precise content | Status |
|---|---|---|
| Reference | one fixed translation-invariant `A_ref`, same on `n_0,2n_0`, not terminal density | required by repair |
| Polymer model | one common `(𝒫,|·|)` on both tori, signed activities allowed | definition |
| Norm | absolute-value KP `sup_x Σ_{P∋x}|w(P)|e^{a|P|}≤θ_*≤a/2`, uniform `N≥K` | definition |
| `(CF)_SN` | same norm bound `θ_W` on connected spin-network cumulants incl. `W_Λ(m)` | `OPEN` for Wilson |
| `(RS)` | reference KP norm `θ_ref` + `θ_ref+C_cum θ_W≤θ_*≤a/2` | `OPEN`; fails bare at `β=2.2` |
| Implication | `(CF)_SN+(RS) ⇒ (UCA*) ⇒ E`, constants `17`, `2/137` | `PROVED-CONDITIONAL` |
| Actual 4D Wilson instance | all hypotheses | `OPEN` |

---

## 2. Recoupling positivity or obstruction

### 2.1 Exact local/global sign facts (`PROVED` finite checks, `checks.py` §B)

1. **`6j` sign-indefiniteness.** Using the Racah formula in exact `Fraction` arithmetic (`sixj_sq_sign` returns `(sum, Dprod)` with `6j=sum·√Dprod`), we verify:
   - `{1/2 1/2 1; 1 1 1/2} = −1/3` exactly;
   - `{1/2 1/2 1; 1/2 3/2 1} = −1/3` exactly;
   - `{1 1 1; 1 1 1} = 1/6` exactly;
   - exact orthogonality `Σ_x(2x+1){a b x; c d e}²=1/(2e+1)` holds on the doubled-spin rows `(1,1,1,1,2)`, `(1,1,2,2,1)`, `(2,2,2,2,2)`;
   - in the doubled-spin table `0..4` (`566` nonzero entries) **`272` are negative**; max magnitude is `1`.
   Thus recoupling coefficients are sign-indefinite already at low spin; there is no positive `6j` theorem.
2. **4-fundamental link tensor: local positivity vs pairing-basis negativity.** On all `256` index tuples,
   `T = P_0((a,c),(e,g))P_0((b,d),(f,h)) + (1/3)P_1((a,c),(e,g))P_1((b,d),(f,h))`, a positive combination of orthogonal singlet/triplet projectors; solving the linear system for the four `δ/ε` pairing structures gives exactly `(c_1,c_2,c_3,c_4)=(1/3,1/3,−1/6,−1/6)` on all 256 tuples. This independently reproduces report item 1 and the report basis qualification: the local no-go is to nonnegative `δ/ε` pairings, not to positive spin-channel projectors.
3. **Independent exact fundamental spin-network evaluator.** A compact exact `Fraction` evaluator (`P_2` and the 2-basis invariant projector `P_4` with Gram inverse `[[1/3,−1/6],[−1/6,1/3]]`, bucket elimination over corner bits, U^{-1} expanded via `U^{-1}_{ab}=(−1)^{a+b}U_{1−b,1−a}`) reproduces:
   - `2×2` periodic plane (4 plaquettes on the `2^4` torus): `1/16` (calibration);
   - abstract 4-plaquette support of report (3 links of degree 4, 2 links of degree 2): **`Amp_{1/2}=−1/8`** exact.
   Consequently `I(A;β)=Σ_k (∏_p t_{k_p/2}(β))Amp_A(k)` has leading term `−β^4/128+O(β^5)<0` for small `β>0` on this abstract support.

### 2.2 What this does and does not obstruct

- **`COUNTEREXAMPLE` (abstract non-lattice support):** no positive connected-support loop/spin-network gas with nonnegative support activities `I(A)≥0` can represent the exact Wilson expansion on the abstract 4-plaquette complex (report, re-verified here). Also the product-`N_e` positive face-spin representation is not exact in 4D (`W=1/16` vs `∏_e N_e=1` on the `L=2` wrapped spin-1/2 sheet; report, `QUOTE`).
- **Not an obstruction to `(CF)_SN`:** `(CF)_SN` bounds the absolute-value KP norm of connected cumulants; signed `6j` entries and negative abstract amplitudes are fully compatible with an absolute-value bound. A proof of `(CF)_SN` cannot use positivity/monotonicity-only arguments (e.g. termwise-positive `β`-series fail at order `2L²+2` on the two-plane seam tower, report `PROVED`; `I_{A_L}` stays positive for all `β`). It needs quantitative `6j`/recoupling decay at terminal scale.
- **Open frontier:** no negative `I(A)` has been found on any `ℤ^4`-embeddable support through weight 10 (report/187; exact 2112 weight-10 `2^4` supports positive); weight-12 seam sector and all-scale statements are `OPEN`. Our `−1/8` check is on an abstract support whose plaquette pairs share ≥3 links and is not `ℤ^4`-embeddable for `L≥3` (report §6).

---

## 3. Terminal landing `(CB0)/(CB1)` and exact coarse-action checks

### 3.1 Definitions and exact status (`QUOTE`/`PROVED` from earlier working reports/report)

For a positive action `A` on a 4-torus, define
`X_S(T;A):=log Tr(T_A(S)/λ_1(S,A))^T`, `X(T;A):=X_{2T}(T;A)`, and
`ψ_T(A):=2log Z_{(2T)^3×T}(A) − log Z_{(2T)^4}(A)`.
Then `(B°)` is `X(T;A)≤1/8192` and `(M°)` is `ψ_T(A)≤1/4097`. Under exact isotropic block pushforward with factor `L`, `A→A'`, one has the exact identities `ψ_{LT}(A)=ψ_T(A')`, `X_{LS}(LT;A)=X_S(T;A')`, and `γ(LS,A)=γ(S,A')/L` (`PROVED` report Lemma 1.2-1.3).

> **(CB0) Terminal landing (exact RG).** Fix `L≥2`, `T_0∈ℕ`. For all large cutoff `S`, the exact coarse action `A_coarse^{(N)}=ℬ^{log_L S}(A_fine^{(N)})` on `(2T_0)^3×T_0` and `(2T_0)^4` lies in a controlled strong-coupling class and satisfies `X_{(2T_0)^3}(T_0;A_coarse^{(N)})≤1/8192` (or gap `≥b>0`). Then `(B_tun)` holds on the pinned fine boxes and Smith `E` follows. **Actual 4D SU(2): `OPEN`.**
> **(CB1) Approximate-RG comparison.** Reference actions `Ã_r` with residuals `W_r=ℬ_rÃ_r−Ã_{r+1}` satisfy (i) terminal `X^{(K)}≤1/8192−ε_*` (or gap `≥b`) and (ii) `Σ_{r=0}^{K−1}(2ε_{r,1}+ε_{r,2})≤ε_*` with `ε_*` the free-energy comparison slack. Then the fine pinned bound holds by telescoping `ψ^{(0)}_{ST_0}(A_f)−ψ^{(K)}_{T_0}(Ã_K)=Σ_r Δψ_r`. **Actual 4D SU(2): `OPEN`; no current estimates supply (i) or (ii).**

Key exact obstruction (`QUOTE`/`PROVED` report §4.1): `(CB0)_X` is literally the fine one-box bound `(B°)` in scaled coordinates `X_{(2T_0)^3}(T_0;A_0)=X_{(2ST_0)^3}(ST_0;A_fine)`; the extra content is class membership of the exact non-Wilson action, which is unproved. A bare Wilson reference fails at order `β^8` (`a_2^{exact}/a_2^{Wilson}=8/27`, mismatch `19β^8/884736`); every proved 4D strong-coupling certificate stops at `β≤0.3626` or conditional `109/300=0.36333` (and `β_*=(3−√5)/18=0.042440668` for the v7 character split), separated from crossover `β_eff≈1-2.2` by factors `2.2/0.3626=6.067`, `2.2/0.36333=6.055`, `2.2/β_*=51.84`, `1/0.3626=2.758` (`NUMERICAL` arithmetic, `checks.py` §D).

### 3.2 Exact series and reconciliation of report errata-queue item 6 (`PROVED` exact rational series, `checks.py` §A)

With `r_n(β)=I_{n+1}(β)/I_1(β)` (`r_1=β/4−β^3/96+β^5/1536+…`) and `t:=2r_1=2I_2/I_1=β/2−β^3/48+…`:
- `e_1(β):=E_{coarse}[χ_1(W_P)]` equals `(1/8)t^4+(1/8)t^8+(21/32)t^{10}+(77/512)t^{12}+(89/64)t^{14}+O(t^{16})` and expands as
  `β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840+O(β^16)`;
- report's low-order `2r_1^4+32r_1^8` reproduces the first three terms and gives the 16 bumped-surface contribution at `β^8`;
- `a_2=3r_2^4=β^8/110592+O(β^10)`; matching a single Wilson coupling by `2r_1(β_eff)=e_1(β)` gives `β_eff=β^4/64−β^6/384+β^8/768+O(β^10)` and predicts `a_2^{Wilson}=3r_2(β_eff)=β^8/32768+O(β^10)`, mismatch `19β^8/884736`, ratio `8/27`;
- bent two-coarse-plaquette boundary loop: `E[χ_{1/2}(W_{∂P_1+∂P_2})]=2r_1^8+6r_1^{10}+O(β^{12})`, while the single-plaquette product law predicts `(1/2)e_1(β)^2 = 2r_1^8+O(β^{12})` (exact convolution identity `E[χ_{1/2}(gh)] = e_1^2/d_1` for two iid central measures). Difference `6r_1^{10}+O(β^{12}) = 3β^{10}/524288+O(β^{12})`.

**Errata-queue resolution (`PROVED`).** report §4 item 6 flagged report's `6r_1^{10}=3β^{10}/524288` as a factor-1024 discrepancy versus a naive `6(β/2)^{10}=3β^{10}/512`. That flag is itself a **false alarm**: `r_1=I_2/I_1=β/4+…`, not `β/2`; `β/2` is the leading term of `t=2r_1` used by report (`t`-normalisation). Since `6(1/4)^{10}=3/524288` and `(1/2)^{10}=1024·(1/4)^{10}`, report's coefficient is correct in its stated `r_1` convention; report's `t`-series is equally consistent after converting `r_1=t/2`. Do not apply a factor-1024 "correction" to report.

### 3.3 2D exact benchmark and status

In exact 2D SU(2) block RG, `r_n↦r_n^4` and `X_L(T)=log Σ_{n≥0}r_n(β)^{LT}`; hence `X_{2T_0}(T_0)=log(1+Σ_{n≥1}r_n(β)^{2T_0^2})→0` as `T_0→∞` for every fixed `β>0` (`PROVED` exact formula report; `NUMERICAL` values). Our checks reproduce `X=4.365×10^{−9}` at `(β=0.3626,T_0=2)`, `1.108×10^{−5}` at `(1,T_0=2)`, `1.012×10^{−6}` at `(2.2,T_0=3)`, all `<1/8192`. Thus there is no structural positivity/SU(2) obstruction to `(CB0)` in 2D; the 2D one-step coupling map has finite Taylor radius `R_eff=2.598328…` below the fine couplings `4.6447,8.3018` that land at `β_eff=1,2.2` (`QUOTE`/`NUMERICAL` report §3), so strong-coupling Taylor series does not reach the 2D crossover either. This does **not** supply 4D `(CB0)/(CB1)`.

**Status:** actual 4D SU(2) `(CB0)/(CB1)` remain `OPEN`; no actual-Wilson counterexample is known. Abstract/completion obstructions (`COUNTEREXAMPLE` only in abstract classes) remain as in report §4.1 and report §5 (two completions agree on the ends and give `X≤1/8192` vs `X≥log2`; two-box `(CB0)` does not imply `(R_0)`; `X≤1/8192` and `ψ≤1/4097` are factor-2 calibrated by Lemma 1.1). The exact finite-step test `(CB0)` alone cannot isolate a finite-step cause: proving its inequality at the pinned boxes is proving `(B°)`; only exact-RG class membership remains.

---

## 4. O4 chain links and consumer constants

### 4.1 Existence-side O4 chain (as audited in earlier working reports, `QUOTE`/`PROVED-CONDITIONAL`)

```
Balaban printed inputs (B1)-(B3),(B5),(H_C)  [claimed/proved-conditional; print readings (W,H,A,TL)]
        │
        ▼
(O4a) holomorphy/boundedness on bidisc D_{r0}             PROVED-CONDITIONAL
(O4b+) two-constant expansion: |e_T - g²F_2| ≤ K_4 N_b^a g⁴, |F_2| ≤ K_2 N_b^{a_2}
        with (a,a_2)=(6,3) [strengthened from literal (O4b)]   PROVED-CONDITIONAL on (A1)-(A3)
        │   (LOC2*) [p=0 tree-localization load-bearing] ──(W,H,A,TL)──► (O4c) exponential locality
        ▼
(O4b+) + (O4c) + history-uniformity (O4-unif) / c_2=c_* logL   [OPEN: c_2^inf=B_L, (O4-unif)]
        ▼
L10 two-loop remainder b_j + c_2/u_j + O(u_j^{-2}(1+log u_j)^M), M=4a+8=32 (scale-sharp a=0,M=8)
        ▼
Smith fixed-box seed E  (needs independent (P)/(FV) one-box estimate; UV existence engine alone gives no gap)
```

Key consumer constants and exact checks (`checks.py` §C-D):
- `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`. Exact rational identity: `(11/3)²·(51/121)=17/3`, i.e. `c_G²γ_2=c_*` (`PROVED` here).
- `(O4b+)` bookkeeping: `M=4a+8=32` for `a=6`; report scale-sharpened `a=0,M=8` conditional on all-`n` `(LOC2*_∞)`. Exact differentiated product-rule monomial count is `1·4+3·9+1·9+3·16+15·25=463` (report/221/224; report's `437` is a minor miscount, report §2).
- `L10`/O4c status: literal printed `(O4c)`, history independence `c_2`, and `c_2^∞=B_L` are `OPEN`; no implication `L10 ⇒ (CF)_SN/(UCA*)/(CB0)` or `E` (report §3.4, report/323).
- Chain to `E` via constructive RG: `(CF)_SN + (RS) ⇒ (UCA*) ⇒ E` (this report §1); `(CB0) ⇒ (B_tun) ⇒ E`; `(CB1) ⇒ E`; `(UPT) ⇒ (R_0)` and `(UPT) ⇒ E`. `(UPT)` is strictly stronger than both `(CB0)` and `(UCA*)` (report item 4). All are `OPEN` for actual Wilson.
- Consumer constants: `2/137≈0.0145985` (Smith seed threshold), `1/4097≈2.4408×10⁻⁴` (`(M°)`/CB1 budget), `1/8192≈1.2207×10⁻⁴` (`(B°)`/CB0 coarse trace), `17` (KP wrapping amplification in Lemma 1.2), `1/(16−2^p)` inversion constants `{1/15,1/14,1/12,1/8}` and `16+2^p={17,18,20,24,32}` for `p=0..4` (report), `(a,υ)=(2,1/10)` `s_max(p)=1+(a−υ)/p={2.9,1.95,49/30,59/40}` for `p=1..4` (verified in `checks.py` §D), thermal-trace gap constant `−log(e^{1/8192}−1)=9.010852…` (`PROVED` elementary; at `T=1012`, gap `8.904×10⁻³`, `1−r≥8.864×10⁻³`), strong-coupling frontier `β≤0.3626`, conditional `0.36333`, `β_*=(3−√5)/18=0.042440668`, crossover `≈1-2.2`.
- Consumer chain warning: O4 existence chain has no arrow to `E` without an independent one-box/gap estimate `(P)`; `(CF)_SN/(UCA*)` is on the constructive character-RG branch, not on the O4 UV branch (no arrow `L10 ⇒ (UCA*)`).

---

## 5. External findings integrated (report verified survey; accurate credit)

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues **#8 (V-2)** and **#11 (V-5)**: verification/statement-fidelity protocol (mode-separated isolated rerun, frozen-file hashes, banned tokens, second-party rerun; "no green verify with nothing checked"), Alpöge-Sussman replay ~9h54m, 12,589 modules, standard axioms, SU(2), one observable, subsequential, no mass gap. Adopted here in §1.2: explicit fixed reference/quantifiers/statement-fidelity clauses for any future `(CF)_SN/(UCA*)` formal statement; never call either "half solved".
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`; 9,477 Lean files): Wightman QFT from Wilson lattice for compact simple `G`; **no infinite-volume uniqueness and no mass gap**; committee statements (KITP 3rd Nov 9 / 4th Nov 25: first formal theorem "a bit too weak", not an endorsement). Used as Lean architecture/statement comparator only; no `(CF)_SN/(UCA*)/(CB0)` content.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file: **cite only, no file copying**): SU(2), subsequential, one observable, no gap.
- **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0): 3D abelian Higgs / scalar QED3 mass gap, full Lean (no `sorry`, standard axioms) using **S. Armstrong `scottnarmstrong/balaban-lean`** (Apache-2.0). Reusable Balaban block-average RG/OS infrastructure; **3D abelian Higgs, not 4D pure Yang-Mills**.
- **`bharathsrivats/fisher-lorentz-formalization`** (Apache-2.0): machine-checked strong-coupling Wilson area law/exponential clustering (`SU(N)`, `4n|β_W|<1`); reusable strong-coupling Lean template, not weak-coupling gap.
- **`scottnarmstrong/yang-mills-informalization`** (Apache-2.0) and **`hairer/humanise-yang-mills`** (CC-BY-4.0, PR #339 free-field control): statement-fidelity/free-field control pattern; no gap.
- **Unrefereed/AI comparators** (cite only, no licence where none found): rStation papers #2/#4/#10/#11 (`β_W<1/8`, `1/69`, `1/450`, `β_W<9/56`), Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (3D not 4D), arhancanli `yang-mills-mass-gap` (WIP, no licence, threshold 0.058), Yi Yu Zenodo 25530047 (SU(3) β=6 plaquette certificates, no gap), da Silva Jr Zenodo 25508176 (MIT), Rémondière/Maloney/George CC-BY-4.0. None supplies a verified 4D Wilson estimate for `E`, `(CF)_SN`, `(UCA*)`, `(CB0)` or `(CB1)`.
- **No external result closes or directly bounds `E/(CF)_SN/(UCA*)/(CB0)/(CB1)/(H1)/(H2)/(P)`**; all actual-Wilson targets stay `OPEN`.

---

## 6. Status ledger

| Claim / item | Label | Location |
|---|---|---|
| `(UCA*)` precise definition (fixed reference, common polymer model, absolute-value norm, quantifiers) | definition (`PROVED` repair of report gaps) | §1.2 |
| `(CF)_SN` precise definition (connected spin-network cumulants incl. `W_Λ(m)`, absolute-value KP) + `(RS)` | definition | §1.3 |
| `X≤ψ≤2X` in small-trace regime; threshold arithmetic `1/8192,1/4097,1/4096` | `PROVED` | Lemma 1.1, `checks.py` §C |
| `(UCA*)⇒E` with constants `17`,`2/137` | `PROVED-CONDITIONAL` (KP wrapping) | Lemma 1.2 |
| `(CF)_SN+(RS)⇒(UCA*)` | `PROVED-CONDITIONAL` (standard KP cluster expansion) | Lemma 1.3 |
| Bare-reference `(RS)` failure at `β=2.2`: `u=0.740086`, `20eu=40.235`, face sum `1.610927`, thresholds `0.534215/1.009400/1.983351` | `NUMERICAL`/exact series (`PROVED` arithmetic) | Prop. 1.4, `checks.py` §C |
| `6j` sign-indefiniteness (272/566 negative), `{...}=−1/3`, orthogonality | `PROVED` exact | §2.1, `checks.py` §B |
| 4-fundamental link tensor positive spin-projector identity and `δ/ε` coefficients `(1/3,1/3,−1/6,−1/6)` | `PROVED` exact | §2.1, `checks.py` §B |
| Independent exact spin-network evaluator: plane `1/16`, abstract 4-plaquette `−1/8` | `PROVED` finite | §2.1, `checks.py` §B |
| Lattice-embeddable global sign `I(A)≥0` beyond weight 10; all-scale | `OPEN` | §2.2 |
| Exact one-step coarse series `e_1,a_2`, `8/27` mismatch `19β^8/884736`, bent loop `3β^10/524288` | `PROVED` exact series | §3.2, `checks.py` §A |
| report errata-queue item 6 false alarm (`r_1~β/4`, `t=2r_1~β/2`) | `PROVED` reconciliation | §3.2 |
| `(CB0)/(CB1)` definitions, exact propagation, `(CB0)_X=(B°)` at scaled boxes | `QUOTE`/`PROVED` | §3.1 |
| 2D terminal landing exact values `4.37e-9,1.108e-5,1.012e-6 < 1/8192` | `PROVED` formula/`NUMERICAL` | §3.3, `checks.py` §D |
| Actual 4D SU(2) `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `(RS)`, `E`, mass gap | `OPEN` | throughout |
| O4 chain links, constants `c_G,c_*,γ_2`, `463`, `s_max(p)`, thermal gap constant | `PROVED` arithmetic / `QUOTE` | §4, `checks.py` §C-D |
| External survey integration (Shoal, an external public claim, Alpöge-Sussman, Goldstein-Guevara, etc.) | `QUOTE`/credit | §5 |

---

## 7. Files and reproducibility

All files are in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` (this report);
- `checks.py` - pure Python 3 stdlib, deterministic, no file reads, sections A-D;
- `checks.log` - output of `python3 checks.py`, **`SUMMARY: PASS=38 FAIL=0`**, exit code 0.

Public submission (private inbox only; integrator reviews/applies):
```
cd [redacted]/yang-mills
python3 the release process/submit_public.py --wave report --slot report \
  --title "Opening 12: (CF)_SN/(UCA*) common specification, recoupling sign audit, and terminal-landing checks" \
  --summary "Common spec for (CF)_SN/(UCA*), exact recoupling sign obstruction, coarse-action/bent-loop series and report errata resolution" \
  --theme block --src the working archive --dest research/report.md \
  --results-note "Delivered repaired common specification (CF)_SN+(RS)=>(UCA*)=>E, exact 6j/negative abstract amplitude and independent spin-network checks, and resolved report errata-queue item 6 as a false alarm (report bent-loop beta^10 coefficient correct)."
```

**Blockers / OPEN:** all actual 4D SU(2) Wilson targets remain `OPEN`; no breakthrough claim is made. Concrete missing inputs: (i) `(CF)_SN` bound and `(RS)` for the RG-evolved terminal reference; (ii) `(CB0)` class membership / `(CB1)` free-energy budget `<1/4097`; (iii) `(UPT)`; (iv) lattice-embeddable weight-12 sign test and all-scale recoupling bounds; (v) O4 `(O4c)`, `c_2^∞=B_L`, `(O4-unif)`, literal `L10` conditionals. No blockers to this report's finite checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
