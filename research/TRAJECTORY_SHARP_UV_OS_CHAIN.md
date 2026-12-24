# Trajectory-sharp UV-OS transfer and the shortest constructive-continuum chain

## Integrator card

- **Exact claims/labels:** (1) Trajectory-sharp all-prefix UV-stability theorem with sharp floor `u_n >= h - rho` and exact criterion `D' <= R1(beta)(h - rho)` along every band history ending at `h >= h1 = gamma^{-2} + 2E` (`PROVED`); sharp in the DS1/DS2 allowance class (`PROVED`, explicit rational witnesses). (2) Correction of two inherited sharpness claims: the `h >= h1` terminal band class threshold is not `D' gamma^2 <= R1` but `D'/(h-rho) <= R1` (`COUNTEREXAMPLE` to the claimed `+A/2` extension; rational witness), and the all-prefix trajectory threshold `D'/h <= R1` is false (`COUNTEREXAMPLE`, exact DS1/DS2 witness); the second universal sharpness witness is inadmissible and is corrected (`COUNTEREXAMPLE`/erratum). (3) Shortest-chain certificate for the actual-Wilson OS core: frontier is exactly `{BAL, R47}`; the single non-derived lemma is `R47` (the reading that Balaban's large-field theorem uses the Prop-4.30 package in place of the literal two-sided bound `(0.31)` at every step); the last-`n0` lower-window part is independent of DS1/DS2 with exact deficit `2E - A m/4` (`PROVED-CONDITIONAL` core; `OPEN` unconditionally). (4) Exact rechecks of inherited constants and 93 pure-stdlib checks, 0 FAIL (`PROVED` arithmetic).
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory in the sense of the conditional existence chain; the new UV-transfer theorem is exact band/DS1/DS2 algebra valid for every gauge group with the stated constants. No claim of unconditional 4D SU(2) Wilson existence or mass gap; Clay problem remains `OPEN`.
- **Constants:** `A=A_L>0`, `E>=0`, `D'=3A/2+2E`, `rho=max(0,2E-A/2)`, `R1(beta)=beta(2+beta)`, `R2(beta)=1-(1+beta)^{-2}=R1/(1+beta)^2`; at `beta=1/7`: `R1=15/49`, `R2=15/64`; floor `h-rho >= gamma^{-2}+min(2E,A/2) > gamma^{-2}`; sharp counterexample constants `A=99, E=25, gamma^2=1/620, h=670`; all-prefix refutation constants `A=E=2, gamma^2=1/20, h=24, u=(28,28,21,24)`.
- **Files:** `checks.py`, `checks.log`, `REPORT.md`.
- **One-line public summary:** The trajectory-sharp UV-transfer threshold is corrected and sharpened to `D' <= R1(beta)(h - rho)` along exact-shooting histories, and the actual-Wilson OS core is certified to have the single non-derived input `R47`.
- **Opening exploited:** prior campaign synthesis on UV-OS transfer and constructive continuum (sharp band criterion, one-loop/n0/window results, consumer premise DAG, Lean rational core), re-verified line-by-line against the deposited Smith TeX snapshot and attacked by exact rational witnesses.
- **Ledger item moved:** Campaign C13-L1 (actual-Wilson UV-OS transfer and constructive continuum proof): the UV-transfer sub-lemma is sharpened and proved with a strictly weaker hypothesis than Smith Proposition 4.30, two inherited sharpness claims are corrected by explicit counterexamples, and the chain's unique failing lemma is isolated as `R47`; status `PROVED-CONDITIONAL` on `{BAL,R47}`, unconditional `OPEN`.

## 1. Setting and the corrected trajectory-sharp theorem

The deposited Smith TeX snapshot (`sec03.tex`) defines, after fixing `gamma` satisfying `(4.3)` (`sec03.tex:607-622`), `A_L=c_G log L`, `h_1=gamma^{-2}+2E`, `D'=3A_L/2+2E`, `g_j=u_j^{-1/2}`, and the coupling increments `B_{j+1}=b_j+epsilon_j` with the two analytic inputs (`sec03.tex:719-736`):

- **(DS1)** `|B_{j+1}-b_j| <= C_1 phi(g_j) <= A_L/2` for every admitted history, `phi(g)=g^2(1+log(1/g))^{20}`;
- **(DS2)** `|B_n - n A_L| <= E` for all `n>=0`, `B_n=sum_{j<n} b_j`.

Every admitted history through `N` with terminal `u_N=h>=h_1` satisfies the band (`sec03.tex:2495-2517`):
\[
\tfrac12 A_L(n-m)-2E\le u_m-u_n\le \tfrac32 A_L(n-m)+2E\qquad(0\le m<n\le N).
\tag{B}
\]
Put `rho := max(0, 2E - A_L/2)` and `R_1(beta):=beta(2+beta)`, `R_2(beta):=1-(1+beta)^{-2}`.

### Theorem 1 (trajectory-sharp all-prefix UV stability; `PROVED`)

Let `h>=h_1=gamma^{-2}+2E`, `beta>0`, and let `u_0,...,u_N` be any band history with `u_N=h` and `u_j>=gamma^{-2}`. Then:

1. **Sharp all-prefix floor.** For every `0<=n<=N`,
   \[
   u_n\ge h-\rho.
   \tag{1}
   \]
   If `u_n` is the history of the exact-shooting trajectory `beta_N(h)`, in particular `g_n^2 <= (h-rho)^{-1}` for every prefix `n<=N`.
2. **Comparisons.** If
   \[
   D'\le R_1(\beta)(h-\rho),
   \tag{2}
   \]
   then for all `0<=m<n<=N`,
   \[
   g_n\le\Bigl(1+\frac{D'(n-m)}{h-\rho}\Bigr)^{1/2}g_m\le(1+\beta)(n-m)^{1/2}g_m,
   \qquad g_m\le(1+\beta)g_n.
   \tag{3}
   \]
   The second inequality in (3) alone holds whenever `rho/h <= R_2(beta)` (equivalently `rho/(h-rho)<=R_1(beta)`).
3. **Sharpness in the DS1/DS2 class.** If `D'>R_1(\beta)(h-\rho)`, there is a history satisfying (DS1) with `|epsilon_j|<=A_L/2`, (DS2), (B), `u_j>=gamma^{-2}` and `u_N=h` for which the first comparison in (3) fails. If `rho/h>R_2(\beta)` and `rho>0`, there is such a history for which the second comparison fails. Explicit rational witnesses are in Section 2 and `checks.log`.
4. **Strict improvement of Smith's universal criterion.** Since `h-rho >= gamma^{-2}+min(2E,A_L/2) > gamma^{-2}` whenever `A_L+E>0`,
   \[
   D'\gamma^2\le R_1(\beta)\ \Longrightarrow\ D'\le R_1(\beta)(h-\rho),
   \]
   and the converse fails (witness in Section 2.3). Thus (2), which is a condition on the terminal coupling `h` independent of `gamma`, is strictly weaker than Smith's Proposition 4.30 condition `D'gamma^2 <= R_1(beta)` (`sec03.tex:2679-2707`) along the exact-shooting trajectory.

**Proof.** (1) For `n=N` this is trivial. For `n<N`, applying (B) on `[n,N]` with `N-n>=1` gives
`u_n-h >= A_L(N-n)/2 - 2E >= A_L/2 - 2E >= -rho`, hence `u_n >= h-rho` (if `2E-A_L/2<0`, then `rho=0` and the same bound is positive). (2) By (B), `u_m-u_n <= D'(n-m)` and `u_n-u_m <= rho` (the second because `u_m-u_n >= A_L(n-m)/2-2E >= -rho`). Using `u_n,u_m >= h-rho`,
`g_n^2/g_m^2 = u_m/u_n = 1+(u_m-u_n)/u_n <= 1+D'(n-m)/(h-rho) <= 1+R_1(beta)(n-m) <= (1+beta)^2(n-m)` for `n-m>=1`, where the last step is `1+R_1 t <= (1+R_1)t = (1+beta)^2 t`; and `g_m^2/g_n^2 = 1+(u_n-u_m)/u_m <= 1+rho/(h-rho) <= (1+beta)^2` because `rho<=D'` and (2) hold; equivalently `rho/h<=R_2`. This proves (3). Sharpness is proved by the witnesses of Section 2. ∎

**Where this enters the chain.** Theorem 1 replaces the comparison argument of Smith's Proposition 4.30 (`sec03.tex:2709-2714`) in the UV-stability transfer step. Smith's proof uses the weaker floor `u_n>=gamma^{-2}` (`sec03.tex:2711`) and concludes (3) from `D'gamma^2<=R_1` and `2E gamma^2<=R_2`; Theorem 1 uses the exact terminal floor `h-rho` valid along every band history ending at `h>=h_1` and removes both universal smallness conditions in favour of (2). The power-sum bound `(4.29)` (`sec03.tex:2693-2695`, `sec03.tex:2579-2599`) and the window bound `(4.31)` (`sec03.tex:2696-2702`) are unchanged.

## 2. Counterexamples, errata, and sharp witnesses

### 2.1 Refutation of the all-prefix `D'/h <= R_1` threshold (`COUNTEREXAMPLE`)

Take `A_L=2`, `E=2`, `beta=1/7`, `gamma^2=1/20` (`gamma^{-2}=20`), `h=24=h_1`. Then `D'=7`, `rho=3`, `R_1=15/49`, `R_2=15/64`. The old trajectory-sharp thresholds both pass:
`D'/h=7/24 <= 15/49` (343<=360) and `rho/h=1/8 <= 15/64`. Yet the history
\[
u=(28,28,21,24),\qquad b=(0,6,-2),\qquad \epsilon=(0,1,-1)
\]
satisfies all hypotheses: increments `u_j-u_{j+1}=b_j+epsilon_j` are `(0,7,-3)`, `|epsilon_j|<=A_L/2=1`, `B=(0,0,6,4)` has deviations `(-2,-2,-2)` from `nA_L=(0,2,4,6)`, all bounded by `E=2`; the band (B) holds for all pairs; all `u_j>=20`; and `u_3=h=24`. But at `(m,n)=(1,2)`,
`g_1^2/g_2^2 = u_2/u_1 = 21/28 = 3/4 < 49/64 = (1+beta)^{-2}`, so `g_1>(1+beta)g_2` and the first comparison fails (`28/21=4/3=196/147 > 192/147=64/49`). The corrected condition (2) fails exactly here: `D'/(h-rho)=7/21=1/3 > 15/49`. Scaling by `10^{12}/20` gives the same witness with `gamma=10^{-6}<=e^{-10}`, `4E gamma^2=2/5<=1`, `A_L=E=10^{11}`, `h=1.2\times10^{12}` (certified in `checks.log`).

### 2.2 Impossibility of the `h>=h_1` extension and corrected band necessity (`COUNTEREXAMPLE` / erratum)

The one-step sharpness history `u_1=gamma^{-2}`, `u_0=gamma^{-2}+D'` used for the universal band criterion cannot be extended forward by `A_L/2` steps to a terminal `h>=h_1`: if `u_n=gamma^{-2}` for some `n<N`, applying (B) on `[n,N]` gives
`gamma^{-2}-h >= A_L(N-n)/2-2E >= A_L/2-2E`,
so `h <= gamma^{-2}+2E-A_L/2 < h_1`, contradiction. Thus in the terminal class `h>=h_1` the sharp band threshold is (2), not `D'gamma^2<=R_1`.

Explicit rational witness: `A_L=99`, `E=25`, `beta=1/7`, `gamma^2=1/620` (`gamma^{-2}=620`), `h=670=h_1`. Then `D'=397/2`, `rho=1/2`, `h-rho=1339/2`, and
\[
D'\gamma^2=\frac{397}{1240}>\frac{15}{49}\quad(19453>18600),
\qquad
\frac{D'}{h-\rho}=\frac{397}{1339}\le\frac{15}{49}\quad(19453\le20085),
\]
while `4E gamma^2=5/31<=1`. Theorem 1 therefore gives all comparisons for every band history ending at `h=670`, despite the failure of the old necessary condition. A scaled integer witness with `gamma^2=1/3.1\times10^{12}<=e^{-20}` (`3^{20}<3.1\times10^{12}`), `A_L=4.95\times10^{11}`, `E=1.25\times10^{11}`, `h=3.35\times10^{12}` preserves both ratios exactly.

### 2.3 Corrected second-comparison sharpness and the universal threshold (`COUNTEREXAMPLE`)

At terminal `h=h_1`, the second comparison is sharp exactly at `rho/h<=R_2`: take `A_L=2,E=2,beta=1/10,gamma^2=1/10,h=14,N=2`, `b=(4,-2)`, `epsilon=(0,-1)`, `u=(15,11,14)`. Then (DS1), (DS2), (B), admissibility `u_j>=10` and `u_2=h=14` hold, `rho/h=3/14>21/121=R_2(1/10)`, and `g_2^2/g_1^2=u_1/u_2=11/14<100/121=(1+beta)^{-2}`, so the second comparison fails.

For the universal band class (`u_N=h` unrestricted), the prior witness `u_n=gamma^{-2}, u_m=gamma^{-2}-rho` violates admissibility `u_m>=gamma^{-2}`. The corrected admissible witness is `u_m=gamma^{-2}, u_n=gamma^{-2}+rho`, giving `g_m^2/g_n^2=1+rho gamma^2` and threshold `rho gamma^2<=R_1(beta)`, not `R_2`. For example `A_L=E=1,beta=1/7,gamma^2=1/6` has `rho gamma^2=1/4` strictly between `R_2=15/64` and `R_1=15/49`, and the admissible witness `u=(15/2,6)` satisfies `g_1^2/g_0^2=5/4<=64/49`.

## 3. Shortest chain for the actual-Wilson OS core and the precise failing lemma

The deposited Smith TeX snapshot proves the existence/OS core in the following macro-chain (line anchors are source locators, not page-image checks):

| Node | Content | TeX anchor | Depends on |
|---|---|---|---|
| `BAL` | Balaban package `(B1)-(B6)` as stated, with printed citation/wording patches | `sec03.tex:131-283`; Remark `sec03.tex:558-598` | printed inputs |
| `R47` | Reading that `(B4)` uses comparisons, summation, upper `(0.31)`, lower half on windows `m>=n0`, envelope `g_k<=gamma_k` | `sec03.tex:558-598` | source reading |
| `DS1_DS2` | One-loop coefficient and two-loop transient: `B_{j+1}=b_j+epsilon_j`, `|epsilon_j|<=A_L/2`, `|B_n-nA_L|<=E` | `sec03.tex:719-736`, `2465-2470` | `BAL, R47` |
| `BAND` | Window band and sharp floor | `sec03.tex:2495-2517` | `DS1_DS2` |
| `THM_SHARP` | Theorem 1 above (trajectory-sharp comparisons) and `POWERS` power sums `(4.29)` | this note; `sec03.tex:2579-2599` | `BAND` |
| `UV_STAB` | UV stability + window bounds `(4.31)` along the selected trajectory | `sec03.tex:2679-2730` | `THM_SHARP, POWERS, R47` |
| `TRAJECTORY` | Exact-shooting trajectory, asymptotic freedom, power/log sums | `sec03.tex:632-699`, `2545-2577` | `THM_SHARP, POWERS, UV_STAB` |
| `UNIFORM_SOURCES` | Marked multiscale representation and uniform signed cumulant bound `D=10`, `p=nu^1_9` | `sec04.tex:2890-3001` | `BAL, R47, TRAJECTORY` |
| `CONTINUUM_SCHWINGER` | Subsequence, temperedness `E0'`, symmetry, reflection positivity, contact extension | `sec04.tex:3249-3411` | `BAL, R47, UNIFORM_SOURCES` |
| `OS_AXIOMS`, `HILBERT_SPACE`, `NONTRIVIALITY` | Osterwalder-Schrader axioms, OS Hilbert space with `H>=0`, scalar short-distance law/non-triviality | `sec10.tex:104-296`, `sec10.tex:619-711`, `sec06` scalar law | `CONTINUUM_SCHWINGER`, `BAL, R47` |
| `THM_1_1_CORE` | Existence theorem parts (a), (b), (e), (f) and scalar short-distance law | `sec01.tex:79-178`, `241-291` | `OS_AXIOMS, HILBERT_SPACE, NONTRIVIALITY, CONTINUUM_SCHWINGER` |

The dependency graph of these nodes is acyclic and its exact ancestor frontier for `THM_1_1_CORE` is `{BAL, R47}`; `I1`, `I2` and the mass-gap hypothesis `E` are absent from this ancestry (verified in `checks.py`; consistent with the prior consumer DAG). `I1` enters only the full OPE, `I2` only the stress-tensor Ward identity, and `E` only the mass-gap/coordinate-clustering enrichment. The common extraction and inherited contact extension are fixed once in `sec10.tex:41-65` and `sec04.tex:3282-3294`.

**The precise failing lemma (`R47`).** Every node of the table except `R47` is either exact algebra (Theorem 1, `BAND`, `POWERS`, `UV_STAB`, `TRAJECTORY`) or a proof carried out in the deposited TeX under `BAL` (`UNIFORM_SOURCES` through `THM_1_1_CORE`). `R47` is not a theorem in the deposited TeX: Remark `sec03.tex:558-598` explicitly calls it "a reading ... not a printed statement". Its load-bearing point is the replacement of the literal two-sided bound `(0.31)` at every step by the package proved by Proposition 4.30, in particular the lower half only on windows of length `m>=n0=ceil(8E/A_L)`. The last `n0-1` steps are genuinely not covered by DS1/DS2: with `|epsilon_j|<=A_L/2` and `(DS2)`, the worst-case last-`m` sum is
`u_{N-m}-h = sum_{j=N-m}^{N-1}(b_j+epsilon_j) >= A_L m/2 - 2E`,
attained with equality (choose `B_N=N A_L-E`, `B_{N-m}=(N-m)A_L+E`, `epsilon_j=-A_L/2`, which is compatible with all constraints). The required lower half would be `h+(A_L/4)m`; the sharp shortfall is `2E-A_L m/4`, positive for every `m<n0=ceil(8E/A_L)`. In particular the terminal increment can be as negative as `A_L/2-2E` (negative when `E>A_L/4`), so no positive multiple of `A_L` times `(N-k)` can be guaranteed on the last step from the printed band/DS inputs. Independent input (step-invariance of `b_j` or positivity/terminal-increment data) is required; this is exactly the `R47` gap, not a gap in Theorem 1.

**Consequence for the ledger.** The actual-Wilson UV-OS existence core is `PROVED-CONDITIONAL` on `{BAL, R47}`, with the UV-transfer comparison step now proved under the strictly weaker condition (2) of Theorem 1; error-free unconditional existence, the OPE, Ward identity, mass gap and uniqueness remain `OPEN`, as does the Clay problem.

## 4. Inherited constants rechecked (`checks.py` -> `checks.log`)

All checks are pure Python `fractions.Fraction`, deterministic, no file reads. Verified: `R_1(1/7)=15/49`, `R_2(1/7)=15/64`, `R_1/R_2=64/49`; `R_1(1/10)=21/100`, `R_2(1/10)=21/121`; `R_1(3/10)=69/100`, `R_2(3/10)=69/169`; `R_2(1/1000)=2001/1002001` (the inherited erratum value); `4R_1(1/7)/3=20/49`; power-sum constant `C_8=16/3` at `A_L=1`; window witness `A_L=E=1,gamma=1/2,h=6,u=(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)` with negative last increment `-3/2`, third bound failing for `m=1..7` and equality at `m=8`; an earlier working report refutation witness `(31,51/2,29)` with `D'/h=11/58<=21/100` and `u_0/u_1=62/51>121/100`; Smith-second-not-necessary witness `A_L=1,E=2,beta=3/10,gamma=1/3,u=(21/2,21/2,23/2,13)`; `E_pm` endpoint `512=16(E_++E_-)S^4` at `S=2,E_+=E_-=1` and ratio `35072` to `2/137`; `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`; optimal-`gamma` sample `A_L=1,E=10,gamma^2=30/2107` where Smith's second condition fails (`600/2107>15/64`) while the terminal floor `h_1-rho=2122/30` gives `D'/(h_1-rho)=645/2122<=15/49` and `rho/h_1=585/2707<=15/64`.

**Reproduction:** `python3 checks.py > checks.log` -> **93 PASS / 0 FAIL**. `checks.py` sections: (1) band constants, (2-4) Theorem 1 witnesses and errata, (5) inherited constants and witnesses, (6) chain-DAG acyclicity and frontier, (7) derived threshold consequences.

**External credits.** Balaban's CMP papers (publisher OCR extracts, no page images); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0, including the deposited TeX snapshot and Lean companion. Prior campaign results are used as openings only and every inherited numerical claim used here is rechecked in `checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
