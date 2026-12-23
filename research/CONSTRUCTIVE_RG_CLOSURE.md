# report - E3 Exploit-Computation, Opening 12: Constructive RG and strong-coupling closure

**Slot:** report (Opening 12, E3 Exploit-Computation) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` → `logs/checks.log` (**76 PASS / 0 FAIL**, pure Python 3 stdlib, 2.7 s); `census24.py` → `logs/census24.log`, `tables/census24_from_w36_182.json`, `tables/2d_defect_table.json`, `tables/6j_scan.json`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson bridge estimates remain `OPEN`; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** `E`, `(CF)_SN`, `(UCA*)`, `(CB0)`, `(CB1)`, `(UPT)`, `(O4c)`, `(O4-unif)`, `c_2=c_*\log L`, and the mass gap remain unproved. This slot supplies precise common specifications, exact finite/recoupling computations, independent replication, and constant/quantifier audits. No external result (report survey) closes an actual-4D input.
2. **`(CF)_SN` / `(UCA*)` common specification made exact (`PROVED` definitions; implication `PROVED-CONDITIONAL` on KP).** `(UCA*)` requires one **compatible translation-invariant activity family** `w_*^{(N)}(P)` on connected `P⊂Z^4`, matching the exact terminal density on **all** finite tori `Λ_n`, `n≥n_0`, with `n_0≥n_0^{crit}(a,θ_*)` built into the existential order and `sup_N sup_x Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*≤a/4`. `(CF)_SN` is the explicit absolute-value KP norm bound on connected spin-network cumulant coefficients `w_Λ^{(N)}(m)` (including signed recoupling amplitudes `W_Λ(m)`, not `∏_e N_e`) of the terminal pushforward around a fixed single-plaquette reference `V_0` with its own small KP norm. `(UCA*)⇒E` is `PROVED-CONDITIONAL` on standard Kotecký-Preiss; `(CF)_SN⇒(UCA*)` remains `PROOF SKETCH WITH GAPS` (reference-smallness and actual-Wilson cumulant bounds missing).
3. **Quantifier fixes verified exactly (`PROVED` finite/arithmetic).** Literal `(UCA)` fails without a common specification: `u=0.01,a=1,θ_*=0.1,n_0=2` satisfies the separate-torus KP bound (`u e^a=0.02718≤0.1`) yet `D=16n_0^4\log(1+u)=2.547285>2/137=0.0145985`; common activity cancels `D=0` exactly. **Strictness toy (`PROVED` in the compatible translation-invariant polymer class):** `Z_n=(1+1/5)^{n^4}` has `D_n≡0` (so `E` holds) but single-site activity `ε=1/5>1/(2e)` violates `ε e^a≤a/2` for every `a>0`; all multi-site connected cumulants vanish, so `(UCA*)` fails. Wrapping bound audit: factor `17 C n_0^4 e^{-c a n_0}` follows from surface bound `24 C n_0^3 e^{-c a n_0}` for `n_0≥2` (`24≤17n_0`), or from volume bound `32 C n_0^4` only once `c a n_0≥\ln 4`; constants are stated precisely.
4. **Recoupling sign obstruction is exact and sharp (`PROVED` algebra/finite).** Exact rational Racah `6j` scan for twice-spins `1..4`: **363 nonzero, 180 strictly negative** (`41/81` negative for `1..3`); `{1/2,1/2,1;1/2,3/2,1}={1/2,1/2,1;1,1,1/2}=-1/3` exactly (`6j²=1/9`). Exact independent SU(2) Weingarten/pseudoreal loop evaluator reproduces plane `2×2` =`1/16`, cube boundary =`1/16`, two-plane `L=2` seam =`1/128`, single plaquette =`1`, and `N_e(m^6)=(m+1)(m^2+2m+2)/2` (`m≤60`, checked), `R_1(2.2)=401.66`, `R_2(2.2)=521.62`. **Independent census** of the 4,888 connected 2^4 supports of weight `≤10` (support list read from report data; evaluator here independent): weights `4:24` (`1/16`), `6:64` (`1/16`), `8:864` (`768×1/256 + 96×1/128`), `9:576` zero, `10:3360` (`2112` positive, `1248` zero odd-degree) - **0 negative lattice amplitudes**. Recoupling signs block termwise-positive spin-network polymer bounds; a global lattice sign obstruction is still `OPEN`; the exact connected-cumulant `(CF)_SN` norm remains `OPEN`.
5. **Terminal landing `(CB0)/(CB1)` audited (`OPEN` actual Wilson).** Exact propagation `X_{(2T_0)^3}(T_0;A_coarse)=X_{(2ST_0)^3}(ST_0;A_fine)`, `γ_fine=γ_coarse/S`; `(CB0)_X` is exactly the fine one-box bound at scaled boxes, with class membership the extra open input. `(CB0)` as written does not imply `(R_0)`: abstract two-box/disjoint-side counterexamples verified (`D≡log2>2/137` with `(R_0)`, and `D_{K+1}(3^K)=1` with `E`/`(R_3),(R_4)` holding but `(R_0)` failing). `(UPT)` is strictly stronger than `(CB0)`/`(UCA*)`; all `OPEN` for actual Wilson. Thresholds verified: `1/8192<1/4097`, `a_*=\log(1/(e^{1/8192}-1))=9.0108523115`, `1-r≳9.01/T` (`8.8645e-3` at `T=1012`, `9.0108e-6` at `T=10^6`), step budgets `1.5052e-7` per step at `K=811`. 2D exact torus adjudication below removes the normalization conflict.
6. **2D SU(2) torus normalized adjudicated (`PROVED` algebra; `NUMERICAL` Decimal tables).** Exact `Z_n^{(2)}=\sum_m(a_m/(m+1))^{n^2}=a_0^{n^2}\sum_m b_m^{n^2}`, `b_m=I_{m+1}/I_1`; `Z_1=(e^\beta-I_0)/\beta` has exact series `1+\beta/4+\beta^2/6+5\beta^3/192+\cdots` versus toy `p_m^{n^2}` series `1+\beta/8+5\beta^2/36+3\beta^3/256+\cdots` (first-order `1/4` vs `1/8`). `D_1^{exact}(1)=0.999040` vs toy `0.504510`; `D_3^{exact}(32)=2.847933` vs toy `0.005153`; exact `D_3=2/137` at `β=2.725106`. This confirms report/062/064 and refutes the `p_m` normalization (report/063 copy). 2D landing calibration values reproduced: `X(0.3626,T_0=2)=4.365e-9`, `X(1,T_0=2)=1.1079e-5`, `X(2.2,T_0=3)=1.0125e-6`.
7. **O4 chain and consumer constants verified (`PROVED-CONDITIONAL` links; `OPEN` gaps).** `(O4a)` Smith setup; `(O4b+)` with `a=6`, `|F_2|≤K_2N_b^3` on the bidisc gives `M=4a+8=32` (`N_b^6≤C^6\log^{24}`, two-constants `\log^2`, moment sum `R^6\sim\log^6`, `24+2+6=32`; `N_b^6g^4≤g^{13/4}` under `N_b≤g^{-1/8}`). Literal `(O4b)` lacks the bidisc bound: explicit holomorphic example `f(z)=\exp(-40(1+(z_1^2+z_2^2)/2))` on the unit bidisc has `|f|≤e^{-40}=4.25e-18` on the real square and `e^{-30}=9.36e-14` at `(i/2,i/2)` (bounded by `1` on `D_1`), so real-square smallness alone does not supply the `M_*=O(M_0)` bidisc constant; `(O4b+)` repairs it. `(O4c)`, `(O4-unif)`, `c_2=c_*\log L`, and history/step independence remain `PROOF SKETCH WITH GAPS`/`OPEN`. Consumer constants verified: `C_*=1708/25`, `q=3416/3425=1-9/3425<1`, `x_*=0.0027115718183` (unique positive root of `\Phi_*(x)=2/137` to 80-digit Decimal), `s_*=e^{x_*}-1=0.002715251454`, `\delta_{10}^{max}=9.892662648e-4<x_*`; UV `D_n=22.5\log\beta+15\log\log\beta+O_n(1)` arithmetic (`478.8108` at `2.4258e8`).

---

## 1. Precise `(CF)_SN` / `(UCA*)` common specification

### 1.1 Quantifier ledger and definitions (`PROVED` definitions; no proof of either actual-Wilson hypothesis)

Fix `G=SU(2)`, odd `L≥13`, `h≥h_F≥e^{20}`, exact-shooting `β_N(h)`, `a_N=L^{-N}`, exact block pushforward (one fixed straight-path isotropic block map `Q_L`, `K+N+m_*` steps) giving terminal density `ρ_*^{(N)}` on coarse tori `Λ_n`, `n∈{n_0,2n_0}` (and all `n≥n_0`). Fix a translation-invariant, gauge- and time-reflection-invariant reference action `V_0(U_p)=β_0(1-\frac12\Re\Tr U_p)` (or another explicit fixed single-plaquette reference) with partition function `Z_0`. Define `W^{(N)}(U):=\sum_{p\in\mathcal P}V_0(U_p)-A_{\rm term}^{(N)}(U)` (so `ρ_*^{(N)}∝Z_0^{-1}\exp[-\sum_pV_0(U_p)-W^{(N)}(U)]`). Its connected spin-network character coefficients `w_Λ^{(N)}(m_1,\dots)` are defined by the standard Ursell/Mayer expansion over face-connected supports `Λ` in the face-adjacency graph, in the gauge-invariant character basis `χ_m(U_p)` on coarse plaquettes, with exact spin-network recoupling amplitudes `W_Λ(m)` included (coefficient of `ρ_*^{(N)}` relative to reference; no replacement by `∏_eN_e`).

> **`(UCA*)` (common-specification target, `OPEN` for actual 4D SU(2)).** There exist `a>0`, `θ_*≤a/4`, integers `m_*≥0`, `K≥m_*`, and admissible `ℓ_0` with `n_0=ℓ_0/a_*`, `a_*=L^{m_*}` (where `n_0=ℓ_0/a_*∈2M_BN`), such that `n_0≥n_0^{crit}(a,θ_*)` (defined by `17C n_0^4e^{-ca n_0}≤2/137`), and a **single translation-invariant compatible family** of activities `w_*^{(N)}` on finite connected subsets `P⊂Z^4` with: (i) for every `N≥K` and every admissible torus `Λ_n`, `n≥n_0`, the finite-volume polymer expansion of the restricted activities `w_*^{(N)}|_{\Lambda_n}` equals `ρ_*^{(N)}` on `Λ_n`; (ii) `sup_{N≥K}sup_{x∈Z^4}\sum_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*`.

> **`(CF)_SN` (connected spin-network KP target, `OPEN` for actual 4D SU(2)).** There exist `ℓ_0,K,m_*`, fixed reference `V_0` and constants `a>0,θ_W>0,θ_0>0`, with `θ_0≤a/8` and `θ_W` explicitly satisfying the KP smallness condition `(1+θ_W/θ_0)^...` or `θ_0+θ_W≤a/4` (reference-smallness included; fixes report gap), such that for all `N≥K`: (i) `sup_xΣ_{P∋x}|w_0(P)|e^{a|P|}≤θ_0` for the reference; (ii) `sup_xΣ_{Λ∋x}\sum_{m} e^{a|Λ|}|w_Λ^{(N)}(m)|≤θ_W`, where the sum is over face-connected supports `Λ` and all character labels `m` on `Λ`, and `w_Λ^{(N)}(m)` are the connected spin-network cumulants of `W^{(N)}` (absolute values of signed recoupling coefficients). Then standard KP/connected-cluster expansion yields `(UCA*)`.

**Quantifier musts (all enforced above):** `(a,θ_*,m_*,K,ℓ_0)` are independent of `N`; constants may depend on `(G,L,h,M_B,ℓ_0,V_0)`; `n_0≥n_0^{crit}` is inside the existential order; the specification is a single compatible family on all `n≥n_0`, not separate representations on `n_0,2n_0`; a bare-Wilson β-uniform bound is impossible (`D_n=22.5\logβ+15\log\logβ+O_n(1)→∞` at fixed `n`, `QUOTE` earlier working reports).

### 1.2 Exact checks (`logs/checks.log` C1-C7)

- `C1-C3` literal `(UCA)` counterexample `D=2.547285>2/137`, common-spec `D=0`.
- `C4-C5` strictness toy: `D_n=0`; rigorous rational `e<2.8` gives `1/5>5/28` and `1/5>1/(2e)`, so no `a>0` satisfies `(1/5)e^a≤a/2`.
- `C6-C7` wrapping constant audit: surface `24n_0^3≤17n_0^4` for `n_0≥2`; volume `32n_0^4` requires `16e^{-2ca n_0}≤1`, i.e. `ca n_0≥\ln4`.
- **Status:** `(UCA*)⇒E` `PROVED-CONDITIONAL` on standard KP; `(CF)_SN⇒(UCA*)` `PROOF SKETCH WITH GAPS`; both `OPEN` for actual Wilson. Strictness toy is `PROVED` inside the positive compatible translation-invariant polymer class; no claim about arbitrary signed representations outside that class.

---

## 2. Recoupling positivity/obstruction and exact spin-network computations

### 2.1 Exact Racah `6j` (`PROVED` exact rational arithmetic; `tables/6j_scan.json`)

`sixj_sq_sign` uses exact `Fraction` Racah sums and returns exact sign and exact squared symbol. Checks D1-D3:

- `{1/2,1/2,1; 1/2,3/2,1} = {1/2,1/2,1; 1,1,1/2} = -1/3` (`6j²=1/9`, sign `-1`).
- Scan twice-spins `1..3`: `81` nonzero, `41` negative.
- Scan twice-spins `1..4`: `363` nonzero, **`180` negative**.

Consequence: recoupling coefficients entering exact `W_Λ(m)` are sign-indefinite; any termwise-positive recoupling expansion is blocked (`PROVED` algebra). The negative `6j` alone does not force a negative closed lattice amplitude; global sign remains `OPEN` (consistent with report/183/184/187).

### 2.2 Exact spin-network amplitudes and independent census (`PROVED` finite; `logs/census24.log`)

Independent SU(2) evaluator: `fundamental_amplitude` converts `(U^{-1})_{ab}=\bar U_{ba}=J_{bc}U_{cd}J_{ad}` and uses the exact all-fundamental SU(2) formula
`∫∏_{i=1}^{2k}U_{a_ib_i}dU = (1/(k+1)!)\sum_{\text{matchings }\pi}\prod_{(i,j)\in\pi}\epsilon_{a_ia_j}\epsilon_{b_ib_j}`.
It reproduces: single plaquette `0`; cube boundary `1/16`; 2×2 plane `1/16`; two-plane `L=2` seam `1/128`; embedded formula `d^{V-E}` (`2^{-4}`, `3^{-4}=1/81`); uniform spin-1 seam formula `d^{-7}=1/2187`.

Census (support list read from `the working archive`, evaluator independent here):

| weight | total | positive | zero | negative | amplitudes |
|---:|---:|---:|---:|---:|---|
| 4 | 24 | 24 | 0 | 0 | all `1/16` |
| 6 | 64 | 64 | 0 | 0 | all `1/16` |
| 8 | 864 | 864 | 0 | 0 | `768×1/256`, `96×1/128` |
| 9 | 576 | 0 | 576 | 0 | odd-degree zero |
| 10 | 3360 | 2112 | 1248 | 0 | positive vs odd-degree zero |

Matches report's counts exactly; **no negative lattice support** at weight `≤10` on `2^4`; `OPEN` at weight `≥12`/larger tori. Fusion checks D4-D5, D13: `N_e(m^6)=((m+2)^4-m^4)/16=(m+1)(m^2+2m+2)/2` for `m≤60`; `R_1(2.2)=401.66`, `R_2(2.2)=521.62` (bare dual fusion ratio `>1`; no dilute bare-dual regime).

**Consequence for `(CF)_SN`:** exact terminal-density cumulants must control signed `W_Λ(m)`; a positive `∏_eN_e` surrogate is not Wilson (report/062 `COUNTEREXAMPLE`; 2D normalization checked below). No proof or refutation of `(CF)_SN` for the RG-evolved terminal density is obtained here.

---

## 3. Terminal landing `(CB0)/(CB1)` and 2D benchmark

### 3.1 Exact scaling and bridge hypotheses (`PROVED` algebra; both `OPEN` for actual Wilson)

`X_{(2T_0)^3}(T_0;A_coarse)=X_{(2ST_0)^3}(ST_0;A_fine)`, `ψ_{T_0}(A_coarse)=ψ_{ST_0}(A_fine)`, `γ_fine=γ_coarse/S`. Hence `(CB0)_X` is the fine one-box bound at scaled boxes; `(CB0)` class membership is extra. `(CB1)` requires `\sum_{r=0}^{K-1}(2\varepsilon_{r,1}+\varepsilon_{r,2})≤\varepsilon_*` with `\varepsilon_*=1/4097` (`1/8192<1/4097`, ratio `1.99951184`); constant per-step budget `ε_1=ε_2=1/(3K·4097)` gives exactly `K(2ε_1+ε_2)=1/4097` (E6; `1.0032e-7` at `K=811`; `(1/8192)/811=1.5052e-7`). Exact propagation and budget arithmetic `PROVED`; existence of reference/landing `OPEN`.

### 3.2 Separators (`PROVED` abstract/`COUNTEREXAMPLE`)

- `(R_0)` holds with `C_0=0` while `E` fails: `Z_r(S)=\exp(\log2/15)` gives `D_r≡\log2>2/137` (E8).
- `E` and `(R_3),(R_4)` hold while `(R_0)` fails: defect only on disjoint `S_K=3^K` with `\log I_N(S_K)=1/16` for `N≥K+1`; at `\ell_0=1`, `D_r(1)=0`; `D_{K+1}(S_K)=1,D_K(S_K)=0` (E9).
- Two-box `(CB0)` does not imply `(R_0)` (report; abstract positive-partition class); only stronger `(UPT)` does. Actual-Wilson `(CB0)/(CB1)` remains `OPEN`.

### 3.3 Thermal-trace constants and 2D exact torus adjudication

`X(T)=\log(1+r^T)≤1/8192` requires `r≤(e^{1/8192}-1)^{1/T}=e^{-9.0108523115/T}`; values `8.8645e-3` at `T=1012`, `9.0108e-6` at `T=10^6` (E3-E4). Exact 2D formula (2D torus `n×n`): `Z_n^{(2)}=\sum_m(a_m/(m+1))^{n^2}=a_0^{n^2}\sum_m b_m^{n^2}`, `b_m=I_{m+1}/I_1`; `D_n^{(2)}=4\log S_n-\log S_{2n}`. Exact rational small-β `Z_1=(e^\beta-I_0)/\beta` series `1+\beta/4+\beta^2/6+5\beta^3/192+\beta^4/120+11\beta^5/11520+...`; toy `p_m^{n^2}` series `1+\beta/8+5\beta^2/36+3\beta^3/256+89\beta^4/14400+11\beta^5/27648+...` (B1-B4). Decimal 80-digit table (`tables/2d_defect_table.json`): `D_1^{exact}(0.5)=0.505051` vs toy `0.253553`; `D_1^{exact}(1)=0.999040` vs toy `0.504510`; `D_3^{exact}(32)=2.847933` vs toy `0.005153`; `D_3^{exact}(4)=0.091740>4\log\zeta(9)=0.008026`; exact `D_3=2/137` at `β=2.725106` (B5-B10). 2D landing calibration: `X(0.3626,T_0=2)=4.365e-9`, `X(1,T_0=2)=1.1079e-5`, `X(2.2,T_0=3)=1.0125e-6` (B11-B13) - matches earlier working reports; 2D is a calibrant, not 4D.

---

## 4. O4 chain links and consumer constants

### 4.1 Chain and exponent audit (`PROVED-CONDITIONAL` arithmetic; gaps `OPEN`)

- `(O4a)` Smith finite-torus setup (`F_g` holomorphic on `D_{r_0}`, `|F_g|≤2M_0`, `F_g→ℓ̃` uniformly on `D_{r_0/2}`, `|ℓ̃|≤2M_0`): `PROVED-CONDITIONAL`/provided by Smith setup (`QUOTE` report).
- `(O4b+)`: with `(A1)-(A3)` (complexified `(B3)(b)`, uniform `M_0`, Lemma 4.13 parity), explicit `F_2(A)=E_A[W_{A,2}+\frac12W_{A,1}^2]-E_0[...]`, `|F_2(A)|≤K_2N_b^3` on `D_{r_0/2}`, real-square `|e_T(g,A)-e_T(g,0)-g^2F_2(A)|≤K_4N_b^6g^4`: `PROVED-CONDITIONAL` (report audit, `a=6`).
- **Literal `(O4b)` gap (`PROVED` abstract holomorphic example, F4):** real-square smallness plus holomorphy without bidisc bound does not give the `M_*=5M_0` bound. On `D_1={|z_i|<1}`, `f(z)=\exp(-40(1+(z_1^2+z_2^2)/2))` is holomorphic, `|f|≤1` on `D_1`, `|f|≤e^{-40}=4.25e-18` on the real square `(-1,1)^2` (since `\Re(1+(z_1^2+z_2^2)/2)≥1` for real), but `|f(i/2,i/2)|=e^{-30}=9.36e-14` (since `1+((-1/4)+(-1/4))/2=3/4`). `(O4b+)` closes this by adding `|F_2|≤K_2N_b^3` on `D_{r_0/2}`.
- **`(O4c)`** (infinite-volume limit/exponential locality of `∂_1∂_2F_2(0)`), **`(O4-unif)`**, history/step independence and `c_2=c_*\log L`: `PROOF SKETCH WITH GAPS`/`OPEN`/`CONJECTURE`; report Gaussian `COUNTEREXAMPLE` shows row sums + `(O4a,b+)` do not suffice for `(O4c)`; `(O4a)+(O4b+)+(O4c)` do not force `c_2≤c_*\log L` (report counterexample).
- **Exponent (`PROVED-CONDITIONAL` arithmetic, F1-F3):** `(O4b+)` + `(O4c)` + `(O4-unif)` gives `β_{j+1}=b_j+c_2/u_j+O(u_j^{-2}(1+\log u_j)^{4a+8})`; `4a+8` from `N_b^a≤\log^{4a}`, two-constants `\Lambda^2≤\log^2`, moment sum `\sum_{|x|≤R}|x|^2≤CR^6≤\log^6`: `4a+2+6=4a+8`, `a=6→32`; under `N_b≤g^{-1/8}`, `N_b^6g^4≤g^{13/4}`.

### 4.2 Consumer constants (`PROVED` arithmetic/80-digit Decimal; `logs/checks.log` F5-F12)

`C_*=1708/25=68.32`; `q=C_*·(2/137)=3416/3425=1-9/3425<1`; `\Phi_*(x)=2\sum_{i=0}^3 2^{3-i}\log(1+(e^{3^ix}-1)^2)=2/137` has unique positive root `x_*=0.0027115718183142...` (bracketed; `\Phi_*(x_*)=2/137` to 80 digits); `s_*=e^{x_*}-1=0.002715251454`; `\delta_{10}^{max}=(25/1708)q^{1024}=9.892662648327e-4<x_*`; `15\log8=31.19162313`; UV `D_n(β)=22.5\logβ+15\log\logβ+O_n(1)`: `2.2→14.1751`, `10→64.3187`, `1000→184.4142`, `2.4258e8→478.8108`; formal crossing `e^{(2/137)/22.5}=1.000649`. These are consumer constants only; they do not supply `E`.

---

## 5. External findings integrated (credit to report survey; no external 4D input)

- **Shoal** `shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5) closed: mode-separated isolated rerun/second-party rerun; Alpöge-Sussman axioms standard, SU(2), one observable, subsequential, no gap; explicit protocol "never say half solved"; frozen statement satisfied by a free field (humanise PR #339). Verification/statement-fidelity template only; no gap input.
- **an external public claim October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): 9,477 Lean files; Wightman QFT from 4D Wilson lattice for every simple compact `G`, **no unique infinite-volume limit and no mass gap**; Lean architecture/statement-fidelity reference only.
- **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry, standard axioms; commits through `6a4b6b0d`; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; uses Armstrong `balaban-lean` Apache-2.0): 3D abelian Higgs/scalar QED3 only, not pure 4D YM; method/architecture reference, no 4D input.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0): Lean 4 strong-coupling Wilson area law/exponential clustering, `SU(N)`, every `d≥2`, `4n|\beta_W|<1`, 664 theorems, zero sorry; not weak-coupling gap.
- **Armstrong** `yang-mills-informalization` (Apache-2.0) / **hairer/humanise-yang-mills** (CC-BY-4.0) / **Cohen** "One phase or many?" / **AIdevsmartdata** ClayYM guards: statement-fidelity/consumer vocabulary only. **Alpöge-Sussman** cite only, no licence, do not copy files. **Yi Yu** Zenodo 25530047 certificate packaging only (no licence, cite only). None alters actual 4D status: all target inputs remain `OPEN`.

---

## 6. Files, reproduction, limits

From `[redacted]/yang-mills/the working archive`:

```sh
python3 checks.py > logs/checks.log       # 76 PASS / 0 FAIL, 2.7 s (pure stdlib)
python3 census24.py > logs/census24.log   # 4888 supports, 9.5 s, 0 negatives
```

**What remains `OPEN`.** `(CF)_SN` and `(UCA*)` for actual 4D SU(2) terminal density; specific connected spin-network cumulant bound at the terminal box; global lattice sign `I(A)≥0` beyond weight 10/2^4; `(CB0)/(CB1)/(UPT)` actual-Wilson membership; `(O4c)`, `(O4-unif)`, `c_2=c_*\log L`; Smith `E`, `(B_tun)`, and the 4D mass gap. No breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
