# Certified computation audit: C11-C15 O4c / literal-L10 / OPE / dilation-defect series checks

## Integrator card

- **Exact claims / labels:**
  1. **Certified independent rerun (`PROVED`, audit evidence for C18-L5):** a clean-room pure-stdlib implementation (`audit.py`, no producer imports) independently reproduces every audited load-bearing C11-C15 computation: `audit.log` reports **SUMMARY PASS=64 FAIL=0 TOTAL=64**. Covered: C11 constants/residual/scheme (42-check producer log), C11 red-team CE-1/CE-2 cascade + scheme conjugation, C11-L3 chain counts + `15D` saturation, C12-L5 moving-CFN constants/Gaussian derivative, C13-L4 trajectory counterexample, C14 B4 weight-6 character/Hom tables + `C6` invariant + actual-`V_6` lower bound, and C15 consumer constants (`zeta` brackets, `C_D^*`, `1027/1028`, two-box constants).
  2. **Errata against producer artifacts (9 findings, E1-E9), all in computational presentation/checking, not refutations of the headline theorems:**
     - **E1 (`PROVED` erratum, C11-L4):** printed CE-1 rate `j/(log j)^{1+alpha}` is wrong; the true rate is `Theta(j (log j)^{-alpha})` with `L(V_j)(log_2 j)^alpha/j -> 2/zeta(3/2) = 0.7656`. `NMAX=80` truncation understates `L(V_j)` by ~44% at `j=10^5`, and the naive `1-exp` evaluation loses a further ~5% to floating cancellation.
     - **E2 (`PROVED` erratum, C11-L4):** printed CE-2 `delta_j = sum(1-lambda_n^j)/(n log^2 n)` is the wrong series (it increases to ~2.110); the correct deviation is `delta_j = c_2(j)-c_2^0 = sum lambda_n^j/(n log^2 n) = Theta(1/log log j)`. `NMAX=80` truncation makes the reported `c_2(j) log log j` decrease `0.50 -> 0.30`; the true value is `0.857` at `1e5`, `0.881` at `1e8`, tending to `1` slowly.
     - **E3 (`PROVED` erratum to a check, identity survives, C11-L4):** the `eval_scheme_check` probe omits the `e_2/v^2` term in the inverse substitution, leaving residual `|c_1 c_0|/v^2 = 6000/v^3` at its `v=1000` tuple; it passes by a loose factor-10000 bound and fails at `v=10^4` (`60000>10000`). The claimed conjugation identity `C'=C+B c_0-A c_1` is nevertheless exactly true (verified with `c_2 != 0`).
     - **E4 (`OPEN`/FAIL-to-producer, C14):** `earlier report/checks.log` is **TOTAL PASS 87 FAIL 3**; the three failures are a checker typo `p_N * CP == p_N` (false). The correct balanced-tree identities `CP = M^{-depth}` and `p_j CP_{j,N}=p_N` hold; producer must fix the check and reissue `90/0`.
     - **E5 (`OPEN`/FAIL-to-producer, C14):** `earlier report/credit_audit.log` is **TOTAL PASS 87 FAIL 3**. The dimension test averages characters (`sum(chi)//384`), which returns trivial multiplicities `(1,0,7,0,1)`, not dimensions `(21,120,780,20,20)`; the two source-token failures are brittle ASCII token mismatches (the earlier report Greek-`sigma` formula and earlier report `3+5+1+1=10` are both present). Producer must fix the checker and reissue `90/0`.
     - **E6 (`PROVED` bookkeeping erratum, C11):** the C11 chief report states `verdict_checks.py` gave `33 PASS/0 FAIL`; `verdict_checks.log` line 44 reports `SUMMARY PASS=42 FAIL=0 TOTAL=42`.
     - **E7 (`OPEN` wording alignment, C14):** the replication logs reproduce ambient `Hom = 1373` correctly, but must cite the C14 chief erratum: `1373` is ambient `V_{6,big}` only; actual `V_6` first-order multiplicity is `>= 3` via `Hom(S1,1)=3` and the invariant scalar `C_6=6`. No numerical conflict.
     - **E8 (`PROVED` check-quality note, C12):** several `earlier report` checks are tautological/illustrative (`beta=32` ratio is `x/x-1`; saturated Gaussian orbit compares a list to itself; block-drift loop adds and subtracts the same `L` so partial sums return to 0). Underlying constants and formulas verified true.
     - **E9 (`PROVED` check-quality note, C15):** several `earlier report` checks are tautologies (`check(..., True)` lines for border/log/S6 bounds; S5 constant-shift check `15*F(1)>0`; S2 zeta loop tests interval overlap not containment). All underlying statements independently verified true; replace tautologies with directed certificates.
  3. **Scope verdict (`PROVED` audit meta-claim):** no toy/finite/conditional-to-actual-Wilson overclaim was found in the audited C11-C15 headline cards; actual 4D SU(2) Wilson targets remain `OPEN`/`PROVED-CONDITIONAL` on named readings exactly as the producers state.
- **Scope:** certified audit of finite/exact-rational/interval/asymptotic computations only. No actual 4D SU(2) Wilson proof, no mass gap, no Clay claim. Errata E1-E3, E6 are statements about producer reports/checks; E4-E5 require producer-side reissue before those audit logs can be cited as passing.
- **Constants:** `c_G=11/(3pi^2)=0.371511006688...`, `c_*=17/(3pi^4)=0.058173899443...`, `gamma2=51/121`, `B_L/A_L=17/(11pi^2)=0.156587283810...`, `A_L(13)=0.952906917895741...`, `B_L(13)=0.149213105997897...`, `149/1000 < B_L(13) < 3/20`; `B_L(3)=0.063910560808055...`; `S_1 = R4 x R4 x V4`: `Hom(S1,1)=3`, ambient `Hom(S1,V6big)=1373`, actual `V_6 >= 3`; `C_6(F_0)=6`; `2/zeta(3/2)=0.765587...`; `N_chain(1)=237686`, `N_chain(2)=166141791`; `C_v=478/675` vs `317/100`; counterexample `(A_L,E,beta,gamma,h)=(1,2,1/10,1/5,29)`, `u=(31,51/2,29)`; `C_D^*=11.324910344148...`; `1027 < 1/(e^{2/2055}-1) < 1028`.
- **Files:** `CLAIM.md`, `audit.py`, `audit.log` (SUMMARY PASS=64 FAIL=0 TOTAL=64; deterministic, pure stdlib, no file reads), `REPORT.md`.
- **One-line public summary:** Independent clean-room rerun confirms the C11-C15 O4c/L10/OPE/dilation-defect computations and certifies nine localized errata, none of which promotes any finite/model result to an actual 4D SU(2) Wilson theorem.
- **Opening exploited -> result -> ledger status change:** Opening: producer computation logs and claim cards in C11-C15 (C11 red-team CE-1/CE-2, C11-L3 testbed, C12-L5 checks, C13-L4 counterexample, C14 OPE character checks/replications, C15 consumer contract). Result: 64/64 independent checks pass; 9 errata/check-quality findings registered. Ledger: **C18-L5** audit-evidence entry delivered (chief/integrator to record); per-item audit rows for **C11-L3** (PASS), **C11-L4** (theorems PASS + E1/E2/E3 presentation errata), **C12-L5** (PASS + E8), **C13-L4** (counterexample PASS), **C14-L2/L3** (chief PASS; replication logs require E4/E5/E7 reissue), **C15-L8/L3** (PASS + E9). No producer file was modified.

---

## 1. Method and coverage

`audit.py` is a clean-room implementation: it imports no producer module and reads no workspace file. Every check is recomputed from definitions using exact `fractions.Fraction` interval/series arithmetic, exact integer/Fraction character averaging over the 384 signed permutation matrices `B4`, exact rational counters, and high-precision `decimal.Decimal` (60 digits) only where irrational roots are bracketed. Asymptotic tail sums use Euler-Maclaurin tails with explicit control, not producer truncations.

Audited artifacts available at audit time (C11-C15):

| Producer artifact | Ledger item(s) | Producer self-report | Independent audit verdict |
|---|---|---|---|
| `earlier report/verdict_checks.py` + `.log` | C11-L1/L4/L5/L6 constants, residual, scheme, log shift | log 42/42 PASS; report says 33/33 (E6) | PASS constants/enclosures/scheme; E6 bookkeeping erratum |
| `earlier report/checks.py` + `.log`, `REPORT.md` | C11-L4 CE-1/CE-2 cascade, scheme, constants | 7/7 PASS | Theorems PASS; E1 rate erratum, E2 delta/truncation erratum, E3 unsound scheme probe; repaired CE-1 and CE-2 asymptotics confirmed |
| `earlier report/checks.py` + `.log` | C11-L3 chain counts, `15D` saturation, Steiner | 41/41 PASS | PASS; D=1 counts `[16,65,110,84,24,0]`, `N_chain(1)=237686`; D=2 table and `N_chain(2)=166141791` reproduced; `15D` witness exact |
| `earlier report/logs/*` (seed reruns) | C11 seed checks | 41/62/43+4 PASS logs present | artifact present; not clean-room re-run in this pass (**OPEN coverage note**) |
| `earlier report/logs/*` (C13 seed reruns) | C13 source/check reruns | logs present | artifact present; not clean-room re-run in this pass (**OPEN coverage note**) |
| `earlier report/checks.py` + `.log` | C12-L5 moving CFN, sharp `C_v`, DAG | 26/26 PASS | PASS; `C_v=478/675 < 317/100`, Gaussian mixed derivative `=theta+NR+s`; E8 check-quality note |
| `earlier report/checks.py` + `.log` | C13-L4 counterexample / repaired sharp criterion | 33/33 PASS | PASS; exact rational counterexample and failure of repaired criterion independently verified |
| `earlier report/checks.py` + `.log`, `REPORT.md` | C14-L2/L3 ambient vs actual `V_6`, `C6`, `sigma`, subtraction | 25/25 PASS | PASS; B4 characters, Hom tables, `C6` invariance, actual-`V_6` lower bound `>=3`, raw identity, subtraction lattice independently verified |
| `earlier report/checks.py` + `.log` | C14 replication | **87 PASS / 3 FAIL** | FAIL-to-producer: E4 checker typo; mathematics passes after correction |
| `earlier report/credit_audit.py` + `.log` | C14 credit audit | **87 PASS / 3 FAIL** | FAIL-to-producer: E5 dimension formula + brittle tokens; corrected audit passes |
| `earlier report/checks.py` + `.log`, `REPORT.md` | C15-L8/L3 consumer constants | 246/246 PASS | PASS key constants independently; E9 check-quality note |

---

## 2. Independent verification details

### 2.1 Constants and scheme conjugation (C11)

Using Machin `pi` bounds (70 terms, width `<1e-40`) and `atanh` rational bounds for `ln 2, ln 3, ln 13`:

- `c_G in (0.3715110066,0.3715110068)`, `c_* in (0.05817389943,0.05817389945)`, `gamma2 = c_*/c_G^2 = 51/121` exactly (`17*9/(3*121)=51/121`), `B_L/A_L = c_*/c_G = 17/(11pi^2)`.
- `A_L(13) in [0.952906917895,0.952906917896]`, `B_L(13) in [0.149213105997,0.149213105998]`, `149/1000 < B_L(13) < 3/20`; `A_L(3) in [0.408146557323,0.408146557324]`, `B_L(3) in [0.063910560808,0.063910560809]`.
- Formal Laurent conjugation to order `v^-2` with `u=v+e0+e1/v+e2/v^2`, `e0=-c0`, `e1=-c1`, `e2=-c1 c0-c2`: `A'=A`, `B'=B`, `C'=C+B c0-A c1`, independent of `c2`; checked on three rational tuples including nonzero `c2`.
- E3 probe: substituting only `u=v-c0-c1/v` leaves residual `c1 c0/v^2`; for `(c0,c1)=(2,-3)` this is `6000/v^3` at `v=1000` (their bound passes `<10000`) and `60000` at `v=10^4` (fails), confirming the check is not a sound certificate even though the identity is true.

### 2.2 CE-1 / CE-2 and series tails (C11-L4)

With `p_n=n^{-3/2}/zeta(3/2)`, `lambda_n=1-2^{-n}`, `K=log_2 j`:

- Printed CE-1 `L(V_j)=sum p_n 2^n(1-lambda_n^j)`: independent full-tail values at `j=10,10^2,10^3,10^4,10^5` are `5.6, 33.9, 258.4, 2182.7, 19308.0`; `NMAX=80` naive producer values `[4.6, 24.1, 162.4, 1253.2, 10226.8]` (reproduced exactly: naive `10226.764`, accurate truncation `10775.103`; full `19308.0`). True scaling `L(V_j) K^{1/2}/j = 0.8736, 0.8156, 0.7956, 0.7869 -> 2/zeta(3/2)=0.765587`, hence `Theta(j(log j)^{-1/2})`, not `j/(log j)^{3/2}`.
- Repaired CE-1 `delta_j=sum p_n lambda_n^j`: `delta_j K^{1/2}=0.7429, 0.7500, 0.7538` at `j=10^3,10^5,10^7`, matching the producer truncated deficits within 5% and consistent with `Theta((log j)^{-1/2})`.
- CE-2 `c_2(j)=sum lambda_n^j/(n log^2 n)`: full-tail `c_2(10^5)=0.350871` (producer truncated `0.122991`, missing `n>80` weight `0.2279`), `c_2(10^5) log log 10^5 = 0.8573` (producer `0.3005`); at `10^8`, true `0.8809` vs truncated `0.2170`, tending slowly to 1. The printed `delta_j=sum(1-lambda_n^j)/(n log^2 n)` increases to `2.1097`, not `Theta(1/loglog j)`. Correct deviation `delta_j=c_2(j)-c_2^0=sum lambda_n^j/(n log^2 n)` is strictly decreasing, `Theta(1/loglog j)`, and its weighted residual diverges as `Theta(log N/log log N)` as the producer theorem states.

### 2.3 C11-L3 chain counts and `15D` saturation

- Strict chain counts in `[0,D]^4` independently computed by a separate subset-order DP: `D=1` `C_k=[16,65,110,84,24,0]`; `D=2` `[81,1215,7489,24432,46878,54900]`, matching `earlier report/checks.log`.
- Ordered six-tuples whose distinct values form a strict chain: `N_chain(D)=sum_k C_k(D) k! S(6,k)`; `N_chain(1)=237686`, `N_chain(2)=166141791`; old weak multichain count via compositions `sum_k C_k C(5,k-1)=C(D+6,6)^4` gives `2401` (`D=1`) and `614656` (`D=2`). Leading coefficient `720/(6!)^4=1/(6!)^3`.
- Scalar diagonal witness `W_1=x+x^3`, `W_2=x^2+x^4`, `C=1`: `E[W_2+W_1^2/2]=1+3+(1+6+15)/2=15`; `D` copies give `15D` with all five channels simultaneously `qC=D`, `rCC=3D`, `aaC=D/2`, `avCC=3D`, `vvCCC=15D/2`.

### 2.4 C14 OPE: B4 weight-6 channels and actual `V_6` (earlier report/309/311/315/320/323; earlier report/273/279)

Independent 384-element character average (trace-power formulas, no producer code):

- Dimensions: `V4=21`, `V5=120`, `Lambda^2=6`, `Lambda^3(Lambda^2)=20`, `R4 x Lambda^2 - Lambda^3` dimension `20`, `DF_84 = R4 x Sym^2(Lambda^2)` dimension 84, `V6big=780`.
- Trivial multiplicities `Hom(1,V4),Hom(1,V5),Hom(1,V6big),Hom(1,DF),Hom(1,C3) = (1,0,7,0,1)` - exactly the five numbers the `earlier report` dimension check mistakenly reports as dimensions.
- `Hom(Sym^m R4 x R4,Lambda^2)=(0,1,0,3,0,8,0)`; `Hom(Sym^m R4 x R4,V4)=(0,3,0,12,0,31,0)`; `Hom(R4 x V4,V6big)=0`; `Hom(R4 x V4,V5)=53`; `Hom(R4 x V4,Lambda^2)=0`; ambient `Hom(Sym^m R4 x R4 x V4,V6big)=(0,1373,0,6841,0,19142,0)`; `Hom(S1,1)=(0,3,0,12,0,31,0)` so `m=1` multiplicity is `3`.
- Explicit `C6` with `F_{01}=e1,F_{12}=e2,F_{02}=-e3`, rest zero: `C6(F0)=6` and `C6` invariant under all 384 signed permutations. Therefore `V_6` contains a nonzero `B4`-invariant scalar and `dim Hom(S1,V6) >= Hom(S1,1)*1 = 3 > 0`. Since `V_6` is a quotient of `V_{6,big}`, `Hom(S1,V6big)=1373` does not lower-bound `Hom(S1,V6)`; the seed inference erratum (`earlier report`) is valid.
- Balanced tree diagnostics: `CP=M^{-depth}` for `(M,depth)=(2,3),(3,2),(4,2)`; producer assertion `p_N*CP=p_N` is false; corrected level-`j` identity `p_j CP_{j,N}=p_N` holds, so the three `earlier report` FAILs are pure checker typos.

### 2.5 C12, C13, C15 spot checks

- **C12 (earlier report):** exact `C_v=(16/9)[3A(|B|+C_c+C_a)+(4/3)|B|C_a]=478/675` and inherited `4[6A(...)+2|B|C_a]=317/100` at `(A,B,C_c,C_a)=(2/5,1/16,13/80,1/10)`; alternating centered partial sums max `1/4`; saturated absolute deviations sum `4(1-2^{-N})`; Gaussian mixed derivative exactly `theta+NR+s`. Check-quality caveats E8 only.
- **C13 (earlier report):** exact band counterexample `u=(31,51/2,29)` with `A_L=1,E=2,beta=1/10,gamma=1/5,h=h_1=29`, `D'=11/2`, `rho=7/2`: all nine band inequalities hold, `D'/h=11/58<=21/100=R1`, `rho/h=7/58<=21/121=R2`, but `D'/(h-rho)=11/51>21/100` and `u_0/u_1=62/51>121/100=(1+beta)^2`; counterexample and repaired sharp criterion confirmed.
- **C15 (earlier report):** certified rational brackets `zeta(2)/16 in (0.10280,0.10282)`, `zeta(3)/16 in (0.0751,0.0752)`, `zeta(4)/16 in (0.06764,0.06765)`; `y*=0.3008181520898991`, `C_D^*=11.3249103441480587...`, stationary residual `3.2e-16`; `15 ln(1+1/1027)-2/137 = 1.1523e-9 > 0`, `2/137-15 ln(1+1/1028) = 1.4193e-5 > 0`; `1/1028 < exp(2/2055)-1 < 1/1027`; `17/4097<2/137`, `(2/137)/17=2/2329`, `2/137-17/4097=5865/561289`; `ln 2 > 693147/10^6 > 2/137`.

---

## 3. Errata register (line-locked, severity)

| ID | Source | Statement | Corrected statement | Severity |
|---|---|---|---|---|
| E1 | `earlier report/REPORT.md` §1 line 30; `checks.py` lines 24, 65-69 | printed CE-1 rate `j/(log j)^{1+alpha}`; table scaled by `K^{1+alpha}/j` | `Theta(j (log j)^{-alpha})`; `L(V_j) K^alpha/j -> 2/zeta(3/2)=0.7656`; `NMAX=80` truncates ~44% at `1e5`, naive `1-exp` adds float cancellation | report/theorem asymptotics; proof of divergence survives |
| E2 | `earlier report/REPORT.md` §2 lines 49-51; `checks.py` lines 24, 88-103 | `delta_j=sum(1-lambda^j)/(nlog^2n)`; `c_2(j)loglog j=0.501->0.301` "tending" | `delta_j=c_2(j)-c_2^0=sum lambda^j/(nlog^2n)`; `c_2(j)loglog j -> 1` (0.857 at `1e5`, 0.881 at `1e8`); printed sum increases to `2.110` | formula/numeric table; CE-2 theorem survives |
| E3 | `earlier report/checks.py` lines 132-144 | `eval_scheme_check` passes `<10000` | probe omits `e_2/v^2`; residual `c_1c_0/v^2=6000/v^3`; fails at `v=1e4`; identity `C'=C+Bc_0-Ac_1` verified true separately | check unsound; conclusion true |
| E4 | `earlier report/checks.py` lines 538-541; `checks.log` lines 80-82 | `TOTAL PASS 87 FAIL 3`; `p_N CP = p_N` | correct `CP=M^{-depth}` passes and `p_j CP_{j,N}=p_N` passes; fix checker, reissue `90/0` | blocker to citing `earlier report` log as clean |
| E5 | `earlier report/credit_audit.py` lines 89-97, 162, 166; `credit_audit.log` lines 8, 59, 66, 91 | `TOTAL PASS 87 FAIL 3`; dims `sum(chi)//384`; tokens | dims must be `chi(e)=(21,120,780,20,20)` (the averaged values `(1,0,7,0,1)` are trivial multiplicities); both failed tokens are present in seed text; fix and reissue `90/0` | blocker to citing `earlier report` log as clean |
| E6 | `earlier report/REPORT.md` line 15 vs `verdict_checks.log` line 44 | `33 PASS/0 FAIL` | log reports `42 PASS/0 FAIL TOTAL=42` | bookkeeping only |
| E7 | `earlier report/REPORT.md`, `earlier report/REPORT.md` wording | ambient `1373` quoted as first-order multiplicity | qualify as ambient `V_{6,big}`; actual `V_6` first-order `dim >= 3` (`Hom(S1,1)=3`, invariant `C_6`) per `earlier report` | scope wording; no numeric conflict |
| E8 | `earlier report/checks.py` lines 74-78, 81-83, 110 | checks pass as certificates | several lines are tautologies/illustrations; replace with directed tests | check quality only |
| E9 | `earlier report/checks.py` lines 149-150, 228, 236, 267, 306 | checks pass as certificates | tautologies/overlap-only tests; underlying statements independently verified true; replace | check quality only |

---

## 4. Reproduction, limits, and scope

Run from the audit directory: `python3 audit.py` -> `audit.log`; pure Python 3 stdlib, deterministic, no workspace file reads, no network. The 64/64 PASS result is a pass of the independent audit checks; the nine findings above are the audit's substantive output and are printed in the log's discrepancy register.

**Coverage limits:** producer logs for C11 seed reruns (`earlier report/logs`) and C13 seed reruns (`earlier report/logs`) were inspected for presence/consistency but not clean-room re-executed in this pass (OPEN coverage note). `earlier report` and `earlier report` are not accepted as passing logs until E4/E5 are fixed and reissued. No asymptotic theorem was re-proved beyond matching the producers' stated bounds; exact rational/algebraic identities, finite enumerations, brackets, and leading asymptotic constants were independently certified.

**Scope:** every audited producer headline keeps its declared scope. Nothing here is an actual 4D SU(2) Wilson proof or counterexample; all actual-Wilson O4c/L10/OPE/dilation-defect/E/mass-gap targets remain `OPEN`/`PROVED-CONDITIONAL` on their named printed readings.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
