# earlier report REPORT - Minimal missing leaf of the constructive UV/RG trajectory chain: exact `E < A_L/4` closure and `E >= A_L/4` obstruction for `(M_{1/4})`

## Integrator card

- **Exact claims / labels:**
  1. **Small-E closure theorem (`PROVED`, exact trajectory algebra).** In the earlier report/earlier report admitted-class language (`u_k=g_k^{-2}`, `B_{j+1}=u_j-u_{j+1}`, `DS1: |B_{j+1}-b_j|<=C_1 phi(g_j)`, `DS2: |B_n-nA_L|<=E`, `eta=C_1 phi(gamma)<=A_L/2`), if `E < A_L/4` then one can choose an allowed `gamma` with `eta <= A_L/2 - 2E`, and every admitted history satisfies the **stronger T2 increment window**
     `A_L/2 <= u_j - u_{j+1} <= 3A_L/2` for every step `j`.
     In particular the earlier report minimal missing lemma `(M_{1/4}): A_L/4 <= u_j-u_{j+1} <= 3A_L/2` holds, and the literal R47 two-sided bound `(0.31)` with lower `A_L/4` and upper `3A_L/2` is discharged without any `STEP_INV`/`b_j==A` hypothesis.
  2. **Sharp upper obstruction (`PROVED` exact rational counterexample in admitted DS1/DS2 class; not actual Wilson).** For every `E >= A_L/4` there is an admitted DS1/DS2 history with `u_j-u_{j+1} > 3A_L/2`; at `E=A_L/4` the exact witness is `A=8,E=2,gamma=10^-30,eps=10^-30,h=10^60+4`, `b=(6,12)`, `eps_err=(0,10^-30)`, `d_1=A+2E+eps=12+10^-30>3A/2`. Hence full `(M_{1/4})` is forced by DS1/DS2 **iff `E < A_L/4` (strict)**. Together with earlier report's lower-half threshold `E<3A_L/8`, the exact split is `E<A_L/4`: full `(M_{1/4})`/T2 forced; `A_L/4<=E<3A_L/8`: lower half only; `E>=3A_L/8`: both lower and full `(M_{1/4})` obstructed.
  3. **Minimal UV/RG leaf pruning (`PROVED` finite implication graph).** For the constructive UV/RG trajectory target, the inclusion-minimal open-leaf bundles are exactly `{E_CORE: E<A_L/4}`, `{STEP_INV: b_j==A_L}` and direct `{(M_{1/4})}`; `(SI+)`, `(CF)_SN`, and `B_eff=B_L` are non-ancestors; `UV_FEAS` is constructible and not on the trajectory cut. earlier report's alternating T2 history and earlier report's exact 1D block-spin counterexample show `STEP_INV` is neither necessary nor printed, so the **smallest missing actual-Wilson leaf is `(M_{1/4})` on the actual trajectory**, with exact closure threshold `E<A_L/4` and exact model-class obstruction for `E>=A_L/4`.
  4. **Actual-Wilson status (`OPEN`).** Actual Wilson `E`, `A_L` regime (`E<A_L/4` vs `E>=A_L/4`), `(M_{1/4})`, `R47`, `BAL_FULL` residual page/readings, constructive existence, continuum, mass gap and Clay remain `OPEN`. No toy/model/conditional result is promoted.
- **Scope:** exact band/DS trajectory algebra and exact rational witnesses in the admitted DS1/DS2 class; finite implication-graph certificate; source-locked cross-thread pruning from earlier report/248/250/256 and report C10/C12/C13. Not a 4D SU(2) Wilson theorem.
- **Constants:** `A=A_L`; `eta=C_1 phi(gamma)<=A/2`; thresholds `A/4`, `3A/8`, `A/2`, `3A/2`; `R1(1/7)=15/49`, `(3/2)/R1=49/10`; earlier report band `(A-eta)t-2E <= u_k-u_n <= (A+eta)t+2E`; upper witness `A=8,E=2,gamma=10^-30,eps=10^-30,h=10^60+4`; lower witness `A=8,E=3,b=(11,2),eps_err=(0,-10^-30),h=10^60+6`; earlier report T2 witness `A=10^10,E=10^9,gamma=10^-6,h=1.002e12,b=(11e9,9e9)`; earlier report `b_0=17/72, b_1=3624365/3258288, b_2=1362750495/305166356`; `b_1-b_0=2855047/3258288>7/8`, `b_2-b_1>3`, ratios `>4`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (**144 PASS / 0 FAIL / 144 total**, pure stdlib, deterministic, no file reads), `exit.txt`.
- **One-line public summary:** Cross-thread report trajectory results close the constructive UV/RG minimal increment-window leaf exactly when `E < A_L/4`, strengthen it to the T2 window `[A_L/2,3A_L/2]`, and give an explicit admitted-class counterexample for every `E >= A_L/4`, isolating `(M_{1/4})` as the smallest remaining actual-Wilson leaf.
- **Opening exploited:** earlier report exact R47 dichotomy and DS1/DS2 band; earlier report `(M_{1/4})` minimal missing lemma, T2 interval and alternating-`b_j` T2 witness; earlier report exact 1D block-spin step-invariance counterexample and source locks; earlier report `OS_BASE=BAL_FULL union {R47,UV_FEAS}` and `STEP_INV` route; report C12 final ledger/dossier (`(SI+)`/CFN no-edge to UVTransfer/MassGap; model-class non-necessity of `(SI+)` for literal `(E1)`); report C10 final ledger (actual `(CF)_SN`, `A_K`, `(CB0)/(CB1)` open, no accepted edge into UV trajectory).
- **Ledger item moved:** **C22-L4** `OPEN -> SHARP REDUCTION/OBSTRUCTION`: the smallest open leaf in the constructive UV/RG trajectory chain is identified as `(M_{1/4})`, its exact closure threshold `E<A_L/4` and exact admitted-class obstruction for `E>=A_L/4` are proved, its strengths relative to `R47` lower half (`E<3A_L/8`) and `STEP_INV`/`T2` are fixed, and non-load-bearing C10/C12 leaves are pruned. Actual-Wilson leaf remains `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

**Opening exploited.** The accepted report constructive-continuum threads disagree on how much of the UV/RG trajectory is forced by the printed DS1/DS2 bounds:

- earlier report (C13-L1) proves the exact band `(A-eta)t-2E <= u_k-u_n <= (A+eta)t+2E` with `eta=C_1 phi(gamma)`, and shows the literal R47 lower half `u_k-h >= (A/4)(N-k)` holds for all windows **iff** `E<3A_L/8`; it gives a zero-error counterexample for `E>3A_L/8`.
- earlier report (C13-L4) proves the unified phase diagram, refutes `T2 => STEP_INV`, and isolates `(M_{1/4}): A/4 <= u_j-u_{j+1} <= 3A/2` as the exact minimal missing lemma for the E-free T2 threshold `h >= (49/10)A_L` and `n_0=1`, leaving `(M_{1/4})` `OPEN` for the actual trajectory and noting only that "nothing in the printed DS1/DS2 bounds forces it".
- earlier report (C13-L2) proves exact step dependence `b_0 != b_1 != b_2` in the periodic 1D quartic block-spin model and finds no printed `b_j=b` in Smith TeX/Lean/Balaban UV3; the homogeneity premise `Delta^(k)` remains open.
- earlier report (C13-L8) certifies `OS_BASE = BAL_FULL union {R47, UV_FEAS}` with `UV_FEAS` constructible and open analytic cut `{R47}`; its `STEP_INV` route gives the stronger window `[A/2,3A/2]`.
- report C12 final ledger/dossier certifies no edge from literal L10/CFN/`(SI+)` conclusions to `UVTransfer`/`MassGap`, and records model-class non-necessity of `(SI+)` for literal `(E1)`; report C10 final ledger leaves actual `(CF)_SN`, `A_K`, `(CB0)/(CB1)` open with no accepted edge into the UV trajectory chain.

**Result.** Combining the band with the T2 window yields an exact threshold theorem not stated in either thread: full `(M_{1/4})` is forced by DS1/DS2 **iff `E<A_L/4`**, and for `E<A_L/4` the stronger T2 interval `[A/2,3A/2]` is forced. At every `E>=A_L/4` a rational admitted history violates the upper bound `3A/2`; at `E>=3A_L/8` earlier report's lower obstruction also applies. The finite implication graph prunes `(SI+)`, `(CF)_SN`, `B_eff=B_L`, and `UV_FEAS` from the trajectory leaf cut, leaving `(M_{1/4})` as the smallest open actual-Wilson leaf with exact alternatives `E<A_L/4` and `STEP_INV`.

**Ledger status change.** C22-L4 moves from a generic `OPEN` description to a sharp reduction: exact threshold theorem (class algebra), exact rational obstruction for the complementary regime, finite minimal-bundle certificate, and a named minimal missing actual-Wilson lemma `(M_{1/4})`. No actual-Wilson status is promoted.

---

## 2. Setting and exact theorem

Use the earlier report/earlier report notation. Fix block factor `L`, `A:=A_L=c_G log L>0`, finite one-loop transient `E>=0`, and allowed `gamma` with `0<gamma<=min(gamma_B,e^-10)`, `4E gamma^2<=1`, `C_1 gamma^2(1+log(1/gamma))^20 <= A/2`, where `C_1>0`. Put `phi(g)=g^2(1+log(1/g))^20` and `eta:=C_1 phi(gamma)` (`0<eta<=A/2`). An admitted history through `N` has coupling variables `u_j=g_j^{-2}>=gamma^{-2}` and terminal `u_N=h>=h_1=gamma^{-2}+2E`; the printed inputs are

- **(DS1)** `|B_{j+1}-b_j| <= C_1 phi(g_j)` for every admitted history, where `B_{j+1}=u_j-u_{j+1}` is the actual increment;
- **(DS2)** `|B_n-nA| <= E` for all `n>=0`, where `B_n=sum_{j<n} b_j`.

**earlier report band (used as accepted seed; `PROVED` there).** For every admitted history, every `0<=k<n<=N`, `t=n-k`:

`(A-eta)t - 2E <= u_k-u_n <= (A+eta)t + 2E`.  (1)

For `t=1`:

`A-eta-2E <= B_{j+1}=u_j-u_{j+1} <= A+eta+2E`.  (2)

**Theorem A (small-E closure; `PROVED`).** If `E < A/4`, choose an allowed `gamma` with

`eta = C_1 phi(gamma) <= A/2 - 2E`.  (3)

Such `gamma` exists because the allowed set is downward closed and `eta -> 0` as `gamma -> 0`; also `A/2-2E>0` and `<=A/2`. Then every admitted history satisfies

`A/2 <= u_j-u_{j+1} <= 3A/2` for every step `j`.  (4)

In particular `(M_{1/4}): A/4 <= u_j-u_{j+1} <= 3A/2` holds, and every suffix obeys `(A/2)m <= u_k-h <= (3A/2)m` for `m=N-k>=1`.

*Proof.* Substitute `eta<=A/2-2E` in (2): lower `A-eta-2E >= A-(A/2-2E)-2E=A/2`; upper `A+eta+2E <= A+(A/2-2E)+2E=3A/2`. Summing over a suffix gives the cumulative bound. ∎

**Theorem B (sharp upper obstruction; `PROVED` exact rational witnesses in admitted DS1/DS2 class).** For every `E>=A/4` and every allowed `gamma` there exists an admitted history satisfying DS1/DS2 with `u_1-u_2>3A/2`.

*Proof.* Take `N=2`, `B_1=A-E`, `B_2=2A+E`, `b_0=A-E`, `b_1=A+2E`, `eps_0=0`, `eps_1=eps` where `0<eps<=C_1 phi(g_1)`; this is possible since `phi(g_1)>0`. Set `u_2=h_1=gamma^{-2}+2E`, `u_1=u_2+(A+2E+eps)`, `u_0=u_1+(A-E)`. Then `B_1` deviates from `A` by `-E`, `B_2` from `2A` by `+E` (DS2), and DS1 errors are `0,eps` with `g_1=u_1^{-1/2}<gamma`. Admissibility: `u_2>=gamma^{-2}`, `u_1=gamma^{-2}+2E+A+2E+eps>=gamma^{-2}`, `u_0=gamma^{-2}+3E+2A+eps>=gamma^{-2}`. Actual increment `u_1-u_2=A+2E+eps>=3A/2+eps>3A/2` since `E>=A/4`. ∎

**Certified rational instance at `E=A/4`.** Take `A=8`, `E=2`, `gamma=10^-30`, `C_1=1`, `eps=10^-30`, `h=10^60+4`. Then `gamma^-2=10^60`, `h=h_1`, `b=(6,12)`, `eps_err=(0,10^-30)`, `u=(10^60+22+10^-30, 10^60+16+10^-30, 10^60+4)`, `B=(0,6,18)` with deviations `-2,+2`, and `u_1-u_2=12+10^-30>3A/2=12`. The `DS1` bound is certified rationally by `phi(g_1) > 61^20/(2*10^60) > 10^-30` (using `ln10>2`, `u_1<2*10^60`) and `phi(gamma) < 46^20/10^60 < 4=A/2` (using `ln10<3`). Thus this is admissible and satisfies both DS1 and DS2.

**Certified rational instance at `E=3A/8` (lower obstruction, earlier report sharpness).** Take `A=8`, `E=3`, `gamma=10^-30`, `eps_err=(0,-10^-30)`, `h=10^60+6`, `B=(0,11,13)`, `b=(11,2)`, `u=(10^60+19-10^-30, 10^60+8-10^-30, 10^60+6)`. Then `u_1-u_2=2-10^-30<A/4=2`; DS2 deviations are `+3,-3` and `|eps_1|=10^-30<phi(g_1)`. For `E=5>3A/8`, the zero-error witness `B=(0,13,11)`, `b=(13,-2)`, `u=(10^60+21,10^60+8,10^60+10)` (with `h=10^60+10`) is admitted and has `u_1-u_2=-2<A/4`.

**Theorem C (exact threshold split; `PROVED`).** On admitted DS1/DS2 histories:

1. Full `(M_{1/4})` holds for every admitted history **iff `E<A/4`** (sufficiency Theorem A; necessity Theorem B).
2. The lower half `u_j-u_{j+1}>=A/4` alone holds for every admitted history **iff `E<3A/8`** (earlier report; strict at `E=3A/8` by the negative-`eps` witness).
3. For `E<A/4`, even the stronger T2 window `A/2 <= u_j-u_{j+1} <= 3A/2` holds; at `h>=(49/10)A` (beta=1/7) this gives the E-free T2 comparisons, `n_0=1`, and the `(A/4)` lower-window bound of earlier report. For `A/4<=E<3A/8`, the lower half survives but `(M_{1/4})`'s upper bound fails in the admitted class (Theorem B). For `E>=3A/8`, both lower and full `(M_{1/4})` fail in the admitted class.

*Scope note.* `E` here is the one-loop transient in earlier report/earlier report DS2, not the mass-gap clustering input `E_HYP/E_SEED`.

---

## 3. Cross-thread pruning: why `(M_{1/4})` is the smallest open UV/RG leaf

The exact finite implication graph encoded in `checks.py` S7 has target `UV_TRAJ` (T2/`(M_{1/4})` trajectory conclusions) with rules:

- `E_CORE (E<A/4) -> T2_WINDOW -> M14 -> UV_TRAJ` (Theorem A);
- `STEP_INV (b_j==A)` `-> T2_WINDOW` (earlier report Theorem 2.6 route via DS1);
- `M14_DIRECT -> UV_TRAJ`;
- `M14 -> R47_LOWER` and `M14 -> N0_ONE`; `E_CORE -> R47_FULL` (Theorem A gives lower `A/4` and upper `3A/2`).

**Minimal open-leaf bundles for `UV_TRAJ` (certified S7):** exactly `{E_CORE}`, `{STEP_INV}`, `{M14_DIRECT}`. The cut set is `{E_CORE, STEP_INV, M14_DIRECT}`. `R47_LOWER` alone is weaker than `(M_{1/4})`: it is forced at the larger threshold `E<3A/8`, while `(M_{1/4})`'s upper bound already has the exact obstruction at `E>=A/4`.

**Non-ancestors/pruning (certified S7; source-locked):**

- **`UV_FEAS`**: `PROVED-CONSTRUCTIBLE` in earlier report (choose `beta_B=1/7`, then `0<gamma^2<=15/(49D')`); not an open trajectory leaf.
- **`(SI+)`, `(CF)_SN`, `B_eff=B_L`**: not ancestors of `UV_TRAJ`. report C12 final ledger records no edge from L10/CFN/`(SI+)` conclusions to `UVTransfer/MassGap` (earlier report/236 DAG contracts); report C10 final ledger leaves actual `(CF)_SN`, `A_K`, `(CB0)/(CB1)` open with no accepted edge into the UV trajectory chain. They remain open in their own campaigns but are not the minimal leaf of C22-L4.
- **`STEP_INV` is not minimal and not printed.** earlier report's alternating T2 witness (`A=10^10,E=10^9,gamma=10^-6,h=1.002e12,b_0=11e9,b_1=9e9`, certified S6) satisfies DS1/DS2 and T2 but has `b_0 != b_1`; earlier report's exact 1D quartic block-spin values (`b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356`, certified S5) show a single Hamiltonian plus iterated block averaging does not force `b_j=b`, and Smith TeX/Lean/Balaban UV3 are step-indexed with no printed `b_j=b`. `STEP_INV` implies T2 via DS1 but is strictly stronger than `(M_{1/4})`.
- **`R47` reading**: the full literal `(0.31)` is discharged by `E<A/4` (Theorem A) or by the `STEP_INV` route; earlier report already discharges the lower half for `E<3A/8`. Actual Wilson `E` is unknown, so `R47`/`(M_{1/4})`/`(SI+)`/`(CF)_SN`/`BAL_FULL` residuals remain `OPEN` in actual-Wilson scope.

**Minimal missing actual-Wilson lemma isolated:** `(M_{1/4})` on the actual exact-shooting trajectory (or the strictly stronger sufficient condition `E<A_L/4` on actual `E`, or `STEP_INV`/`b_j==A`). The exact model-class obstruction is Theorem B for every `E>=A_L/4`; the exact lower-only obstruction is earlier report for `E>=3A_L/8`.

---

## 4. Certified checks (144 PASS / 0 FAIL)

`python3 the working archive report/checks.py` (pure Python 3 stdlib, exact `Fraction`, deterministic, no file reads, no network) prints `SUMMARY: 144 PASS / 0 FAIL / 144 total` to `checks.log`. Sections:

- **S0 constants (7 checks):** `R1(1/7)=15/49`, `R1(1/10)=21/100`, `(3/2)/R1=49/10`, order `A/4<3A/8<A/2`, rational `e` bounds giving `ln10<3` and `ln10>2`.
- **S1 small-E closure (31 checks):** five rational `E<A/4` samples with `eta=A/2-2E` giving exact `[A/2,3A/2]`; limit `E=199/100`; intermediate `E=5/2` giving lower `A/4` and upper `7A/4`; six `E<3A/8` lower-half samples.
- **S2 sharp upper obstruction (28 checks):** certified `E=A/4` witness `A=8,E=2,gamma=10^-30,eps=10^-30`, DS1/DS2/admissibility/`phi` rational bounds, failure `12+10^-30>12`; general `E>=A/4` checks for `E=2,9/4,5/2,3,7/2,4,5`.
- **S3 sharp lower obstruction (16 checks):** `E=3A/8` negative-`eps` witness `2-10^-30<2`; `E=5` zero-error witness `-2<2`; threshold algebra at `E=0,1,2,5/2,29/10,3,3.1`.
- **S4 exact `(M_{1/4})` threshold (18 checks):** strict room both sides for `E<A/4`, collapse at `E=A/4`, upper base failure iff `E>A/4`, threshold gap `A/8`, ratio `3/2`.
- **S5 earlier report block-spin counterexample (6 checks):** exact `b_0,b_1,b_2`, differences `>7/8`, `>3`, ratios `>4`, strict inequality.
- **S6 earlier report alternating T2 witness (14 checks):** gamma admissibility, `h=h_1`, alternating `b` values, DS1/DS2 through `n=12`, increments in `[A/2,3A/2]`, threshold, all-pairs comparisons, `b_0!=b_1`.
- **S7 finite UV/RG pruning and non-edges (18 checks):** all implication closures, `OS_BASE=BAL_FULL+R47+UV_FEAS`, minimal bundles `{E_CORE},{STEP_INV},{M14_DIRECT}`, non-ancestry of `SI_PLUS/CF_SN/B_EFF_EQ_BL`, `UV_FEAS` not on trajectory cut, `M14` mediation.
- **S8 cross-thread constants/scope guards (6 checks):** earlier report `b_0!=b_1`, earlier report constants, earlier report T2 increments, order `A/4<3A/8<A/2`, actual-Wilson `OPEN` guard.

---

## 5. Credits / source locks

Read-only internal inputs: earlier report (sharp DS1/DS2 band, R47 threshold, witnesses), earlier report (`(M_{1/4})`, phase diagram, alternating T2 witness), earlier report (exact 1D block-spin second-moment values, source-line locks), earlier report (consumer contract `OS_BASE`, `UV_FEAS`, `STEP_INV` route, constants), earlier report (model-class orbitwise sharpening), report C12/C13/C10 final ledgers and dossiers. External context credited by those reports: A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory...*, Zenodo 24094978 (CC-BY-4.0); T. Balaban, CMP 85/86/99/102/109/116/119/122. No unlicensed material copied; no network; no `the public repository` edits; no git; no `wave_integrator.py`.

## 6. Final labels

- **`PROVED`:** Theorem A (small-E `E<A/4` forces `[A/2,3A/2]` and `(M_{1/4})`), Theorem B (admitted DS1/DS2 upper obstruction for every `E>=A/4`, exact rational witness), Theorem C exact thresholds (`A/4` full `(M_{1/4})`, `3A/8` lower half), finite implication-graph pruning/minimal bundles, all exact rational constants and witnesses (144/0).
- **`COUNTEREXAMPLE (admitted DS1/DS2 trajectory class only)`:** upper-bound failure at every `E>=A/4`; lower-half failure at `E>=3A/8`; T2 non-necessity of `STEP_INV`; 1D block-spin `b_j` step dependence. None is an actual 4D SU(2) Wilson counterexample.
- **`OPEN`:** actual-Wilson `E<A_L/4` vs `E>=A_L/4`, actual `(M_{1/4})` on the exact-shooting trajectory, `R47`, `BAL_FULL` residual page/reading audits, `(SI+)`, actual `(CF)_SN`/`A_K`/`(CB0)/(CB1)`, `E_HYP/E_SEED`, `I1`, `I2`, `H2_diag`, `DEF44_DIAG`, `REG_Z_AC`, constructive existence, continuum measure, mass gap, and Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
