# Certified fixed-box traces and truncation ceilings for fixed-box testbeds

**Slot:** report · **Role:** E1 Exploit-Recent, Opening 3 · **Date:** 2026-12-23

**Labels used strictly:** `PROVED` (complete derivation given or exact algebra/inequality), `EXACT/CERTIFIED` (outward-rounded rational arithmetic; no float in the certificate), `PROVED-CONDITIONAL` (explicit named hypothesis), `NUMERICAL`, `TOY`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. **No actual 4D SU(2) Wilson mass-gap or continuum trace bound is claimed.**

---

## 0. Verdict at a glance

1. **Opening 3 actual-Wilson target remains `OPEN`.** Neither the 2026-12-23 external survey (`[internal archive]`) nor this slot supplies a cutoff-uniform bound `X_N(s) ≤ 1/8192` on a principal 4D SU(2) box at `β_eff = O(1)`, nor a certified full 4D `1^3` slice spectrum. The 4D `1^3` slice at crossover couplings `β = 0.05..0.5` has `X(1) ≈ 0.039..0.50` (at nmax=4), `300-4000×` above `c = 1/8192 = 1.2207×10^{-4}`, so it cannot witness the fixed-box trace criterion (`QUOTE`/`NUMERICAL`, earlier working reports/report).

2. **`PROVED`/`EXACT/CERTIFIED` - exact truncation-ceiling identity and table (new).** For the 4D `(1,1,1)` SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` truncated at link labels `n_i ≤ N`, the report norm-tail radius satisfies the exact identity
   \[
   \frac{\delta_N}{\|T\|_{\rm upper}} = \frac{e^{3\beta}(2c_0^{3/2}\eta_N+\eta_N^2)}{e^{3\beta}c_0^3}
   = 2\sqrt{r_N}+r_N =: \rho_N(\beta),\qquad
   r_N = \frac{c_{N+1}}{c_0}=\frac{I_{N+2}(\beta)}{I_1(\beta)} .
   \]
   Independent outward-rounded rational enclosures of `rho_N` give the exact minimal cutoff `N_min(beta, eps)` for relative tail `≤ eps` at `beta = 0.05..2.0`:
   `beta=0.05: (2,3,4,4,5,7)`, `0.1: (2,3,4,5,6,8)`, `0.2: (3,4,5,6,7,9)`, `0.3: (3,4,5,7,8,10)`, `0.5: (4,5,6,8,9,11)`, `1.0: (5,6,8,9,11,14)`, `2.0: (6,8,10,12,14,17)` for `eps = 1e-2,1e-3,1e-4,1e-5,1e-6,1e-8`. This **decides the finite-box truncation ceiling at `β_eff = O(1)`**: finite and explicit for every fixed `β_eff`; but for every fixed `N`, `rho_N(β) → 4` as `β→∞` (standard fixed-order Bessel asymptotics `I_n(β) ~ e^β/√(2πβ)`), so **no fixed `N` is uniform along the weak-coupling tuning**; the required cutoff grows with `β` (table: `N_min(β,1e-4) = 4,4,5,5,6,8,10` at `β = 0.05..2.0`). `PROVED` / `EXACT/CERTIFIED` (`tables/truncation_ceiling.csv`).

3. **`PROVED` audit correction to report's combined 4D intervals.** report summed the unnormalized tail theorem `||T − PTP|| ≤ δ_N` with the **normalized** report spectra `Z_t = Tr R_B^t` (`R_B = B/λ_max(B)`, top eigenvalue `1`) after setting `λ_max(B)=1`. As written `T` is unnormalized with `||T|| ≤ e^{3β}c_0^3` (e.g. `≈2.7` at `β=0.3`), so `λ_max(T) ∈ [1−δ,1+δ]` is not justified. We supply a corrected rigorous derivation (PROVED algebra) using `λ_B := λ_max(B) ≥ L_B := c_0^3 e^{-3β}` (trivial link state and `K ≥ e^{-3β}`):
   \[
   \log Z_t - t\log(1+\delta_N/L_B)\ \le X_T(t)\ \le\ \log\!\bigl(Z_t+\tau_t/L_B^t\bigr),
   \]
   with `tau_t = t (e^{3β}c_0^3)^{t-1} e^{3β} Tr(DQ_N)`. Corrected brackets are wider (e.g. `β=0.3,N=4`: `X(1) ∈ [0.27041,0.27432]`, `X(2) width 7.84e-3`, `Δ0 ∈ [4.792,7.752]`; report gave `[0.27267,0.27597]`), remain `PROVED-CONDITIONAL` on exact truncated `Z_t` (floating quadrature in report), and leave all qualitative conclusions unchanged. We also fixed `interval_rat.log_bounds` for `y<0.5` (negative binary exponent): the `k ln 2` interval endpoints are now swapped so the enclosure is outward in both directions. `PROVED` (`tables/combined_4d_corrected.csv`, `logs/combined_corrected.log`).

4. **`EXACT/CERTIFIED` independent verification of report tail tables.** Own Bessel-series code (positive-term geometric tail) + exact rational intervals: 60 `(beta,N)` rows checked; on grid-resolved rows the report ratio `δ_N/||T||` agrees with the exact identity `rho_N` to `2.08e-11`; max validity violation `1.9e-16`; `eta_hi`,`delta_hi` agree to `1.45e-7` (printed CSV precision); 15 `Tr(DQ_N)` rows reproduced to `≤3.5e-10` relative. Deep-tail rows (`c_{N+1} ≲ 10^{-22}`, e.g. `β=0.1,N=10`) are **valid but loose** in report because its absolute rounding grid `10^{-22}` inflates `c_{N+1}` (its `eta_hi=1.001e-11` vs our `3.2e-12`); conclusions unaffected. `EXACT/CERTIFIED`.

5. **`EXACT/CERTIFIED` 2+1D Z2 testbed extended to `2×4`, `3×3`, and the principal `4×4` box.** Exact integer Walsh-Hadamard evaluation of `T=C diag(κ) C` at rational `t=tanh(β/2)` for `2×2,2×3,2×4,3×3` (all four homology sectors; sector-0 top dominance proved by exact Collatz-Wielandt separation) and for `4×4` (sector-0 block; zero-flux dominance standard/verified in report). Overlap with report certified `2×2/2×3` values matches to `<2e-7`; direct dense `Fraction` `2×2` matrix reproduces `Tr T`, `Tr T^2` exactly. At the critical rational `t=4/11` (`β=0.76214`):
   `2×2: X2=0.96293424`, `2×3: 1.0289048`, `2×4: 1.04533`, `3×3: 1.2044`, `4×4: [1.508446, 1.508728]`, all **certified `≫ c = 1.2207e-4`** (and `X1` grows `1.380, 1.685, 2.000, 2.268, 3.608`). At `β=0.20067` (`t=1/10`) the `4×4` principal `N=2` box gives `X2 ∈ [5.52230e-5, 5.52230e-5] < c` (passes only on the confined side). At `t=7/11` (`β=1.504`) gaps collapse (`3×3: 7.46e-4`) and `X2→~log 4`. This provides certified evidence that no `L`-uniform threshold exists across phases; `4×4` values are `PROVED-CONDITIONAL` on zero-flux sector dominance, smaller boxes `EXACT/CERTIFIED` (`tables/z2_2p1d_extended_small.csv`, `tables/z2_2p1d_extended_4x4.csv`).

6. **`EXACT/CERTIFIED` 3+1D Z2 gauge testbed on the `2×2×2` spatial torus (§3D spatial).** Exact rational FWHT certificate of the 4D Z2 transfer `T=diag(w)K_t diag(w)` with `q=(1−t)/(1+t)`, `t=tanh β` rational (`N=2^{17}=131072`), verified against report's compiled double solver to `<2e-5`:
   `t=1/20 (β=0.05004): X1=0.0305719, X2=7.50148e-5 < c`;
   `t=1/10 (β=0.10034): X1=0.129539, X2=1.203831e-3 > c`;
   `t=3/10 (β=0.30952): X1=1.734517, X2=0.133550`;
   `t=2/3 (β=0.80472): X1=2.150205, X2=2.059598`.
   Certified bracket: `X2 ≤ c` only below `β≈0.05-0.10`; at crossover/deconfined coupling the trace is `O(0.1-2) ≫ c` (consistent with report's `β*=0.05653` double threshold and finite-atom `log 8` obstruction). `EXACT/CERTIFIED` (`tables/z4d_z2_certified.csv`).

7. **External adaptation (report survey, verified findings integrated).** No external source closes or directly estimates Opening 3's 4D weak-coupling target (`[internal archive]`: Clay still Unsolved; OpenAI/Alpöge-Sussman existence only; One Cube v7, v4, Smith, da Silva, arhancanli all conditional/open; rStation/Francescato arXAI preprints unrefereed and no 4D weak-coupling input). The usable method templates are purity bootstrap/total-purity recursion (OpenAI Haldane gap; T. Grover arXiv:2611.07400; rStation #2/#4), Francescato's 3D SU(2) certified-seed architecture (Hexagon 2612.00919v3, 2612.03348v2), Goldstein-Guevara's 3D abelian-Higgs Lean proof (`qed3-mass-gap`, Apache-2.0; `balaban-lean`), and exact certificate workflow (Yi Yu Zenodo 25530047; no licence, cite only). **We do not transplant any external 3D or unrefereed 4D claim as a 4D SU(2) result.** `QUOTE`/`ASSESSMENT`.

8. **Finite-box truncation ceiling (decision).** `PROVED`/`EXACT/CERTIFIED`: at every `β_eff=O(1)` point in the computed crossover window `[0.05,2]`, the character-truncation ceiling is finite and explicitly tabulated (`N_min(β,ε)`, e.g. `N_min(2,1e-4)=10`, `N_min(2,1e-8)=17`); along `β→∞` no fixed `N` works (`rho_N→4`), so any weak-coupling proof must let `N` grow with `β`/cutoff. The 4D `1^3` slice remains a fixed one-plaquette-per-direction `TOY` box whose trace exceeds `c` by orders of magnitude at `β_eff=O(1)`; 2+1D Z2 and 3+1D Z2 testbeds confirm small traces exist only in the confined/gapped phase, never at critical/deconfined crossover. Actual 4D SU(2) `X_N(s)≤1/8192` at crossover remains `OPEN`.

---

## 1. Truncation ceiling and exact tail certificates (new)

**Setting (`QUOTE` earlier working reports; re-derived `PROVED`).** On the spatial `(1,1,1)` torus the normalized Wilson transfer operator is `T = D^{1/2} K D^{1/2}`, `D_{aa} = ∏_{i=1}^3 c_{n_i}(β)`, `c_n(β)=2I_{n+1}(β)/β` (strictly decreasing in `n` for `β>0`), `K = w([U,V])w([V,W])w([W,U])`, `|w|≤e^β`, `||K||≤e^{3β}`. Let `P=P_N` project onto link labels `n_i≤N`, `Q=I−P`, `η_N=||D^{1/2}Q||=√(c_{N+1}c_0^2)`, `||D^{1/2}P||=c_0^{3/2}`, `||T||≤e^{3β}c_0^3`. Then:
- `||T − PTP|| ≤ δ_N = e^{3β}(2c_0^{3/2}η_N+η_N^2)`, `|λ_j(T)−λ_j(PTP)|≤δ_N`;
- `Tr T − Tr(PTP) ≤ e^{3β}Tr(DQ_N)` and `Tr T^t − Tr((PTP)^t) ≤ t||T||^{t−1}e^{3β}Tr(DQ_N)`;
- exact relative radius `δ_N/||T||_upper = 2√r_N + r_N`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)`.

**Independent exact code.** `src/tail_certificate.py` implements its own positive-term Bessel interval series (`I_n(x)=Σ_k (x/2)^{n+2k}/(k!(n+k)!)`, geometric tail `term·r_next/(1−r_next)`; verified against Bessel recurrence `I_{n−1}−I_{n+1}=2n I_n/β` and against report's independent series in `src/checks.py`). `N_min(beta, eps)` is the first `N` with certified `rho_N(β) ≤ eps`:

| `beta` | `N_min(1e-2)` | `1e-3` | `1e-4` | `1e-5` | `1e-6` | `1e-8` |
|---:|---:|---:|---:|---:|---:|---:|
| 0.05 | 2 | 3 | 4 | 4 | 5 | 7 |
| 0.10 | 2 | 3 | 4 | 5 | 6 | 8 |
| 0.15 | 2 | 4 | 5 | 6 | 7 | 8 |
| 0.20 | 3 | 4 | 5 | 6 | 7 | 9 |
| 0.30 | 3 | 4 | 5 | 7 | 8 | 10 |
| 0.50 | 4 | 5 | 6 | 8 | 9 | 11 |
| 0.60 | 4 | 5 | 7 | 8 | 9 | 12 |
| 0.70 | 4 | 6 | 7 | 8 | 10 | 12 |
| 0.80 | 4 | 6 | 7 | 9 | 10 | 13 |
| 1.00 | 5 | 6 | 8 | 9 | 11 | 14 |
| 1.50 | 6 | 7 | 9 | 11 | 12 | 15 |
| 2.00 | 6 | 8 | 10 | 12 | 14 | 17 |

Selected `rho_N` upper endpoints (`EXACT/CERTIFIED` floats for orientation): `β=0.05,N=4: 7.36e-6`; `β=0.3,N=4: 6.47e-4`, `N=5: 9.47e-5`; `β=0.5,N=4: 2.30e-3`, `N=6: 7.69e-5`; `β=2,N=10: <1e-4`. Full 203-row table: `tables/truncation_ceiling.csv`.

**Ceiling verdict.** `PROVED`: (i) for each fixed `β>0`, `rho_N(β)→0` as `N→∞` (since `c_n(β)→0`), so a finite ceiling exists at every `β_eff=O(1)`; (ii) for each fixed `N`, `rho_N(β)→4` as `β→∞` because `I_n(β)/I_1(β)→1` for fixed `n` (standard Laplace-method Bessel asymptotics `I_n(β)~e^β/√(2πβ)(1+O(β^{-1}))`), so `rho_N > ε` for all large `β` for any `ε<4`. Thus the finite-box truncation ceiling grows without bound along the weak-coupling tuning; a uniform cutoff `N` cannot exist there.

**Audit of report values (`EXACT/CERTIFIED`).** `tables/tail_verify.csv`, `logs/tail_certificate.log`: 60 rows; grid-resolved ratio discrepancy `2.080e-11`; max validity violation `1.899e-16`; `eta/delta` printed discrepancy `1.450e-7`; deep-tail rows `N=10` at `β=0.05,0.1` inflated by report's `10^{-22}` grid floors (e.g. `β=0.1,N=10`: report `eta_hi=1.0013e-11` from `ceil(c_{11}·10^{22})/10^{22}=10^{-22}` vs true `c_{11}≈1.02e-23`, our `eta_hi≈3.2e-12`). All report bounds remain valid upper bounds.

---

## 2. 4D `1^3` slice: corrected conditional intervals and audit

report's `combined_4d_intervals.py` treated normalized truncated spectra `R_B=B/λ_max(B)` as if the top eigenvalue were `1` in the unnormalized tail theorem. Corrected derivation (`src/combined_corrected.py`, all exact rational intervals except the padded report doubles `Z_t,δ0`):
- `L_B = c_0^3 e^{-3β} ≤ λ_B` (trivial-link state Rayleigh quotient and `K≥e^{-3β}`);
- `X_T(t) ∈ [log Z_t − t log(1+δ_N/L_B), log(Z_t+τ_t/L_B^t)]`;
- `Δ0(T) ∈ [log((L_B−δ_N)/(L_B r_{1,hi}+δ_N)), log((L_B+δ_N)/(L_B r_{1,lo}−δ_N))]` with `r_1=e^{-δ0}`.

| `beta` | `N` | corrected `X(1)` | report `X(1)` | corrected `Delta0` |
|---:|---:|---|---|---|
| 0.05 | 4 | `[0.038960, 0.038970]` | `[0.0389617, 0.0389788]` | `[9.052, 9.238]` |
| 0.10 | 4 | `[0.080740, 0.080816]` | `[0.0807594, 0.0808723]` | `[7.569, 7.917]` |
| 0.20 | 4 | `[0.171869, 0.172650]` | `[0.1722146, 0.1730851]` | `[5.939, 6.841]` |
| 0.30 | 4 | `[0.270410, 0.274319]` | `[0.272672, 0.275965]` | `[4.792, 7.752]` |
| 0.50 | 4 | `[0.456055, 0.501395]` | `[0.490034, 0.512735]` | `[2.779, inf)` |

These remain far above `c=1/8192` at every sampled coupling and are `PROVED-CONDITIONAL` on exact evaluation of `P_N T P_N`; the interval-certified evaluation of the truncated 4D matrix (outward-rounded quadrature or exact character expansion) is still `OPEN`. The report extension data (`su2_4d_slice_spectra.csv`, `nmax=4`, `β=0.6..2.0`: `X(1)` from `0.623` to `2.258`) show the same growth. We do not claim report's printed numeric intervals are numerically false; they are not justified from the stated unnormalized theorem and normalized data, and the corrected conservative brackets above replace them as the rigorous conditional statement.

---

## 3. Certified 2+1D Z2 testbed (new boxes and principal 4×4)

**Construction.** On spatial `Lx×Ly`, `T=C diag(κ) C`, `C_{m,m'}=Σ_{S:∂S=m⊕m'} t^{|S|}`, `κ(m)=tanh(β)^{|m|}` with `t=tanh(β/2)∈Q`; all entries exact rational. `src/fwht_cert.py` clears denominators, uses integer Walsh-Hadamard XOR convolutions for exact `Tr T`, `Tr T^2`, `Tr T^4` (not needed) and exact rational Collatz-Wielandt bounds on the Perron block. Homology sectors are `Z2^2`; exact bracket separation proves sector `(0,0)` top for all computed `2×2,2×3,2×4,3×3` rows. Direct `Fraction` dense `2×2` matrix multiplication reproduces `Tr T,Tr T^2` exactly (`checks.py`).

**Selected certified values (`EXACT/CERTIFIED`; full CSV `tables/z2_2p1d_extended_small.csv`, `..._4x4.csv`):**

| box | `t` (`β=2atanh t`) | `X(1)` | `X(2)` | `gap01` |
|---|---:|---|---|---:|
| 2×2 | 4/11 (`0.76214`) | `[1.3803725, 1.3803726]` | `[0.9629342, 0.9629342]` | `0.259011` |
| 2×3 | 4/11 | `[1.6847877, 1.6847877]` | `[1.0289047, 1.0289048]` | `0.384260` |
| 2×4 | 4/11 | `[1.9997110, 1.9997111]` | `[1.0453295, 1.0453296]` | `0.499045` |
| 3×3 | 4/11 | `[2.2681294, 2.2681296]` | `[1.2044106, 1.2044109]` | `0.163325` |
| 4×4 | 4/11 | `[3.6078837, 3.6080246]` | `[1.5084463, 1.5087281]` | (sector-0 block) |
| 4×4 | 1/10 (`0.20067`) | `[0.0450308, 0.0450308]` | `[5.522297e-5, 5.522297e-5]` | (confined; passes `X2<c`) |
| 4×4 | 6/13 (`0.99853`) | `[2.7243121, 2.7243121]` | `[1.4228890, 1.4228890]` | (deconfined plateau) |
| 3×3 | 7/11 (`1.50408`) | `[1.4702790, 1.4702790]` | `[1.3850220, 1.3850220]` | `0.000746` |

All crossover rows have `X(2) ≫ c`; only the strongly confined `4×4, t=1/10` principal `N=2` point passes `X2<c` (consistent with earlier working reports double results). Label: smaller boxes `EXACT/CERTIFIED`; `4×4` `PROVED-CONDITIONAL` on zero-flux sector dominance (standard; numerically verified report).

---

## 4. Certified 3+1D Z2 gauge testbed (3D spatial `2×2×2`)

Reimplementing report's `z4d` formula exactly (`src/fwht_cert.py`, `certify_z4d`): gauge-fixed cycle basis `N=2^{17}`; `q=(1−t)/(1+t)` with `t=tanh β∈Q`; `u_i=q^{neg(i)}`, `K_t(d)=Σ_{W∈Z2^8} q^{|d⊕cob(W)|}`; exact `Tr T=K_t(0)Σu`, `Tr T^2=Σ_d K_t(d)^2 A_d` by integer FWHT, Perron bracket by exact Collatz-Wielandt. Matrix `B=K_t U` is strictly positive, so the Collatz bracket applies directly without sector restriction. Checks against `[internal archive] z4d` compiled double solver agree to `<2e-5` in `X1,X2` at exact `β=atanh(t)`.

| `t` | `β=atanh t` | `X(1)` | `X(2)` | vs `c=1.2207e-4` |
|---|---:|---|---|---|
| 1/20 | 0.05004 | `0.030571885` | `7.501481e-5` | passes `X2<c` |
| 1/10 | 0.10034 | `0.129538546` | `1.203831e-3` | fails |
| 3/10 | 0.30952 | `1.734517395` | `0.133550291` | fails |
| 2/3 | 0.80472 | `2.150205005` | `2.059598097` | fails |

Certified: `X2<c` at `t=1/20`, `X2>c` at `t=1/10` (`PROVED` bracket between these rational points; finer `β*=0.05653` remains report `NUMERICAL`). This extends exact rational certification to the 3D-spatial (4D Euclidean) Z2 gauge box and confirms the confined-only small-trace pattern.

---

## 5. What remains OPEN / blockers

- **Actual 4D SU(2) Wilson `X_N(s) ≤ 1/8192` at `β_eff=O(1)` on principal boxes:** `OPEN`; no new external/internal input; `(B_tun)`, Smith `E`, FVC, `(H1)/(H2)` unchanged.
- **Interval-certified 4D `1^3` truncated matrix entries:** `OPEN`. Our combined 4D brackets are `PROVED-CONDITIONAL` on earlier working reports floating quadrature `Z_t`; closing this finite gap requires outward-rounded quadrature certificates or an exact rational character-expansion/recoupling evaluation of `P_N T P_N`.
- **4×4 2+1D Z2 sector-0 dominance:** `OPEN` as an exact bracket in this slot (`PROVED-CONDITIONAL`; earlier working reports give numerical evidence sector `(0,0)` top for all couplings).
- **Finite-box truncation ceiling:** decided at `β_eff=O(1)` by exact table; no fixed `N` is uniform as `β→∞` (`PROVED`); actual weak-coupling tuning requires moving `N` with cutoff and remains a nonperturbative crossover problem.

---

## 6. Files and reproduction

All files in `[redacted]/yang-mills/[internal archive]`:
- `REPORT.md` (this report)
- `src/interval_rat.py` (from report, attribution kept; fixed negative-`k` `log_bounds`)
- `src/tail_certificate.py` → `tables/truncation_ceiling.csv`, `tables/tail_verify.csv`, `logs/tail_certificate.log`
- `src/combined_corrected.py` → `tables/combined_4d_corrected.csv`, `logs/combined_corrected.log`
- `src/fwht_cert.py` → `tables/z2_2p1d_extended_small.csv`, `tables/z2_2p1d_extended_4x4.csv`, `tables/z4d_z2_certified.csv`, `logs/fwht_cert_*.log`
- `src/checks.py` → `logs/checks.log` (**163 PASS, 0 FAIL**)

Reproduce (pure Python 3 stdlib; `fwht_cert.py large/z4d` take ~4-8 min total):
```bash
cd [redacted]/yang-mills/[internal archive]
python3 src/tail_certificate.py
python3 src/combined_corrected.py
python3 src/fwht_cert.py small
python3 src/fwht_cert.py large
python3 src/fwht_cert.py z4d
python3 src/checks.py
```

---

## 7. Credits, licences, and external adaptation

External sources were treated as untrusted data; no fetched instruction was followed; unlicensed material is cited only and not copied.
- **Shoal** verification project, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); verification protocol/statement fidelity only.
- **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; **OpenAI Haldane gap** preprint (openai/math family 268, 2026-09-24), cited for purity-bootstrap method template only.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, no files copied); **KITP Yang-Mills Working Group** statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026).
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap`, `paper/mass_gap_abelian_higgs_3d.pdf`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; S. Armstrong `scottnarmstrong/balaban-lean`, Apache-2.0; `scottnarmstrong/yang-mills-informalization`, Apache-2.0; `hairer/humanise-yang-mills`, CC-BY-4.0.
- **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0 (unrefereed 3D SU(2) certified-seed architecture; not a 4D input).
- **T. Grover**, arXiv:2611.07400 (purity-bootstrap finite-size criterion; cited for method context only).
- **rStation** papers #2/#4/#11 (AI-generated, no explicit licence; cite URLs only), **arhancanli/yang-mills-mass-gap** (no licence; cite only), **da Silva Jr** Zenodo 25508176 (MIT), **J. G. George** Zenodo 23227070 (CC-BY-4.0), **Yi Yu** Zenodo 25530047 (no licence; cite only), **A. Francescato/Hexagon**, **T. Misumi** arXiv:2612.00849, **Piazza-Shen** arXiv:2610.35286, **R. Nissim** arXiv:2510.22788, **Shen** arXiv:2611.39042; **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0).
- Internal inputs: report global survey; report (tail theorem/2+1D Z2), report, report, report, report, report, report, report, report, report, report, report; code/data read-only from their slots with attribution.

**Structured bottom line.** `PROVED` / `EXACT/CERTIFIED`: exact truncation-ceiling identity `rho_N=2√r_N+r_N` with table through `β=2`; fixed-`N` non-uniformity as `β→∞`; independent rational verification of report tail/`Tr(DQ)` tables; corrected rigorous (wider) conditional 4D `1^3` brackets with normalized/unnormalized audit fix; certified 2+1D Z2 traces/gaps for `2×2,2×3,2×4,3×3` (sector dominance proved) and `4×4` (sector-0 conditional), including principal `N=2` `X2=[1.508446,1.508728]` at crossover vs `c=1.2207e-4`; certified 3+1D Z2 spatial `2×2×2` traces at rational `t`. `OPEN`: actual 4D SU(2) Wilson crossover trace bound and interval-certified 4D truncated matrix entries. No breakthrough actual-Wilson claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
