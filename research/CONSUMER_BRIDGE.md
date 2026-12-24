# Consumer bridge B2: actual-Wilson scope, E/mass-gap/H2 theorem cards, and errata

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact arithmetic, 80+ digit roots, rational certificates): consumer constant/theorem card for the Smith seed `E` - rank-2 counterexample `X<=1/8192 =/=> psi<=1/4097`, sharp universal budget `X<=1/8194 => psi<=1/4097`, `x_*=1.2204796621382701e-4`, `x_B=0.002711571818314...`, wrapping factor `32` (or `17` iff `q=e^{-can0}<=1/16`), `2/137=3/274+1/274`, `C_*=1708/25`, `q=3416/3425`.
  2. `PROVED` (finite graph certificate): 50-node consumer DAG for `E`, mass gap and `(H2)`; acyclic; every proof route to an actual-Wilson target requires an `OPEN` actual-Wilson hypothesis; no model/toy/finite-only/counterexample node reaches any actual-Wilson target; the O4/pinning route requires the AND gate `{O4a,O4bplus,O4c,UNIF_C2,V4_P}`; O4/L10 reaches no Smith existence target; `(H2)` has no C10 incoming edge and no path `E<->H2`.
  3. `PROVED` finite/model facts re-audited: Q8 character table, `phi` coefficients, unweighted character `l1=3/2`, Plancherel `sum|a|^2=mean(phi^2)=3/4`, KP feasibility/contradiction bounds; area-18 Mobius support arithmetic `V=22,E=40,F=18`, `-1/262144=-2^{V-E}`, boundary profile `{1:8,2:32}` (40 distinct links, 72 face incidences), closed cap `+1/65536`; spin-network `S_8` values and one-step `beta^10`/`beta^8` mismatch.
  4. `PROVED-CONDITIONAL` cards (on standard KP/Ursell, exact RG block propagation/telescope, and printed external existence inputs): `(CF)_SN(total activity)+(REF)_KP => (UCA*_RT) => E`; `E + EXIST_BASE + GAP_CHAIN => mass gap`; O4 pinning only through its full gate.
  5. `OPEN` (no actual 4D SU(2) Wilson theorem here): `E`, `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, `(UPT)`, escape inputs/`EXIST_BASE`, `(H1)`, `(H2)/(H2)_diag`, `BP_loc`, mass gap, Clay.
  6. `COUNTEREXAMPLE` / model-class facts: `Z_7` and `Q8` `(UCA*) =/=>` unweighted character `(CF)_SN`; rank-2 `X<=1/8192 =/=> psi<=1/4097`; literal `(UCA)` fails; `E =/=> (UCA*)` pressure tower; boundary-`B0` Mobius negativity; layered `BP_loc` model `E+FVC+(H1)+RP+BP_loc =/=> (H2)_diag`.
- **Scope.** Actual-Wilson scope enforcement only. Finite-group, finite-lattice, graph, spectral, and abstract facts are labelled in their own classes and never promoted to actual 4D SU(2) Wilson theorems.
- **Constants.** `2/137=0.014598540146`; `1/8192=1.220703125e-4`; `1/4097=2.440810349e-4`; `1/4096=2.44140625e-4`; `1/8194=1.220405174e-4`; `1/8192-1/8194=1/33562624`; `2/8192-1/4097=1/16781312`; `x_*=0.00012204796621382701...`; `x_B=0.002711571818314234894...`; rank-2 certificates `50311169/1125899856515072` and `201277441/4504149265747968`; wrapping `32`/`17`; `3/274+1/274=2/137`; `C_*=1708/25`; `q=3416/3425`; `19/884736`; `3/524288`; Q8 `l1=3/2`, Plancherel `3/4`; Mobius `-1/262144`, closed cap `+1/65536`.
- **Files.** `the working archive report/CLAIM.md`, `REPORT.md`, `consumer_audit.py`, `consumer_audit.log` (68 PASS / 0 FAIL), `rerun_W38-476_checks.log` (38 PASS), `rerun_W38-456_spin_sign18.log` (SPIN_SIGN18 ASSERTIONS PASS).
- **One-line public summary.** Consumer audit for the constructive-RG bridge: exact E/mass-gap/H2 theorem cards, a certified 50-node implication graph with no toy-to-Wilson leak, and line-locked errata; all actual-Wilson targets remain open.
- **Opening exploited.** earlier report/132/133/135 (sharp spectral envelope, wrapping 32/17, norm separation, consumer bridge/DAG, independent rerun), earlier report (Q8 counterexample and weighted character-norm theorem), earlier report (area-18 Mobius negative boundary-`B0` supports), earlier report/358 (`(H2)` gauge-invariant floor and layered separator), earlier report synthesis, `TARGET.md`, `PLAN.md`.
- **Ledger item moved.** C10-L8 (bridge to C03/C09/C11/C13 and existence chain): delivered consumer-ready E/mass-gap/H2 cards + certified consumer DAG + erratum/scope register; flags/corrects consumer overclaims touching C10-L1/L3/L4/L5/L7.

---

## 1. Result card

1. **Three consumer cards, one per target (`E`, mass gap, `(H2)`), with exact hypotheses and constants** (§2). None asserts the corresponding actual-Wilson input.
2. **Certified consumer DAG** (§3): 50 nodes, acyclic, 68 PASS / 0 FAIL (`consumer_audit.py`). It encodes 13 actual-Wilson/terminal/OPE targets, 15 model/toy/finite/counterexample sources, exact AND/OR proof trees, and checks no invalid route.
3. **Line-locked errata and scope corrections** (§4): one real arithmetic misprint in a seed report (earlier report REPORT.md:19, Plancherel `4/8=1/2` should be `6/8=3/4`; the executable check in `checks.py:54` already uses the exact identity), plus six wording/scope corrections that block predictable consumer overclaims.
4. **Independent reruns** of the two seed scripts whose facts feed the scope-sensitive nodes: earlier report `checks.py` (38 PASS) and earlier report `spin_sign18.py` (`SPIN_SIGN18 ASSERTIONS PASS`), logs in this slot. The finite Mobius and Q8 facts reproduce; they remain finite/model class.

---

## 2. Consumer-ready theorem cards

### 2.1 Card E - Smith seed `E` (free-energy defect)

**Definition (quoted, unchanged).** `D_N(h;ell_0) = D(rho_*^{(N)}; n_0) := 16 log Z_{n_0} - log Z_{2n_0}`; `E`: `exists ell_0 in 2 M_B N, K: forall N>=K, D_N(h;ell_0) <= 2/137`. Exact block pushforward gives the defect invariance.

**Conditional theorem (`PROVED-CONDITIONAL` on standard KP/Mayer; actual-Wilson instances `OPEN`).**
```
(REF)_KP(a,theta_0;A_ref) + (CF)_SN(a,theta_W;A_ref)
  => (UCA*_RT) => |log Z_n - n^4 f| <= C_0 n^4 e^{-c a n}
  => |D(rho;n_0)| <= C_0 n_0^4 e^{-c a n_0} (16+16 e^{-c a n_0}) <= 2/137
  => D_N(h;ell_0) <= 2/137  (Smith seed E).
```
Requirements: one fixed reference `A_ref` independent of `N`; one compatible translation-invariant activity family on both tori; `theta_0+theta_W <= theta_* <= a/4`; `n_0 >= n_0^crit` inside the existential. Bulk cancels because `16 n_0^4 - (2 n_0)^4 = 0`. One-cutoff split check: `3/274 + 1/274 = 2/137` exactly.

**Wrapping constants.** `|D| <= C_0 n_0^4 e^{-c a n_0}(16+16q)`, `q=e^{-c a n_0}`. Universal envelope `32 C_0`; `17 C_0` iff `q <= 1/16` (`q=1/15` gives `256/15 > 17`). Consumer `(a,C_0)` examples from earlier report: `(1,1)->n_0^crit=19` (vs 20 with 32C); `(0.5,1)->45`; `(2,1)->8`.

**Threshold card `(B°)/(M°)` (`PROVED` spectral algebra; roots `NUMERICAL` to 60+ digits).** Normalized positive transfer spectrum, `X=log(1+Y)`, `psi=2log(1+Y)-log(1+Q)`, `g(X)=2X-log(1+(e^X-1)^2)`: `g(X)<=psi<2X` (attained rank 2 at `g`, approached by large rank at `2X`). Hence:
- `X <= 1/8194 => psi < 1/4097` (sharp universal budget);
- `psi <= 1/4097 => X <= x_* = 0.00012204796621382701...` unique root of `g(x_*)=1/4097`;
- `X <= 1/8192` gives only `psi < 1/4096`, never `psi <= 1/4097`: rank-2 at `X=1/8192` has `psi = 2.4412572202e-4 > 1/4097 = 2.4408103490e-4` (margin `4.4687e-8`; exact positive certificates `50311169/1125899856515072` and `201277441/4504149265747968`).
- Keep `x_* = 1.22048e-4` (spectral root) distinct from `x_B = 0.002711571818314...` (root of `Phi_*(x_B)=2/137`, consumer `E<->B_*` scalar). `C_*=1708/25=68.32`, `q=C_*(2/137)=3416/3425`.

**Guards (none may be used as an actual-Wilson claim).** Literal `(UCA)` without a common family fails: `D=16*2^4 log(1.01)=2.5472847 > 2/137` (exact bound `1592/625`). `E =/=> (UCA*)` in the abstract positive-partition tower `Z_{N,n}=(1+N)^{n^4}`. Bare Wilson reference fails at `beta_eff=2.2` (`e^{2.2}-1=8.025 > 1/(4e)=0.09197`). `(CB1)` single-plaquette references fail at `beta^10`: exact connected bent residual `6 r_1^10 = 3 beta^10/524288`, and the one-step `a_2` mismatch is `19 beta^8/884736` (ratio `8/27`).

### 2.2 Card mass gap - conditional only, actual mass gap `OPEN`

**Target statement (Clay, `TARGET.md`).** Existence of a nontrivial quantum Yang-Mills theory on `R^4` with Wightman/OS axioms, unique vacuum, and `H` spectrum `{0} union [Delta,infty)` with `Delta>0`.

**Consumer arrow (`PROVED-CONDITIONAL`, external inputs named).** Under Smith's reduction (`PLAN.md`, `earlier report`), `EXIST_BASE + E + GAP_CHAIN => MASS_GAP`; `E` alone is not enough, and `EXIST_BASE`, `GAP_CHAIN`, `E` are all `OPEN` in this workspace. Downstream: `E1_SCALAR` requires `E + I2`; `WIGHTMAN_SCALAR` requires `E1_SCALAR + I1`; `EXIST_OPE` requires `EXIST_BASE + I1`; `EXIST_WARD` requires `EXIST_BASE + I2`. The only numeric C10 constant entering this card is `2/137` in `E` (and the `1/8192`, `1/4097`, `1/8194`, `x_*`, `32/17` conversion budgets of Card E). No C10 theorem supplies existence, `(I1)`, `(I2)`, Ward/OPE, or the gap chain. Any claim that C10 "closes the mass gap" is an overclaim; the mass gap remains `OPEN`.

### 2.3 Card `(H2)` - mass-gap routeI block-averaging target, no C10 input, actual `OPEN`

**Consumer statement.** `(H2)/(H2)_diag` is the Wall-II block-averaging domination/composite-split condition on the gauge-invariant subspace `A'` (`L^2(mu')`; earlier report Theorem 1 gives the full-space/gauge-invariant decomposition and floor `C_A >= 1/lambda_min^perp`; on `A'^perp` exactly `1/lambda_min^perp`, with `lambda_min^perp <= 1` and product-Haar value `1`). Physical H2 constants must be stated on `A'`; full-space constants include a gauge-variant floor and are not physical. Actual 4D SU(2) Wilson `(H2)` on `A'`, uniform `lambda_min^perp`, `(H1)`, `(BL)`, `(X_avg)`, `BP_loc` are all `OPEN`.

**C10 coupling: none.** In the certified DAG, `(H2)` has no incoming C10/terminal edge (`ancestors(H2)={H2}`); there is no path `E -> H2` or `H2 -> E`; `E`, `(CF)_SN`, `(UCA*)`, spin-network sign, and terminal landing supply no proved H2 input. earlier report adds the exact full-space vs gauge-invariant floor theorem (finite/operator algebra, `PROVED`); earlier report adds a constrained pure-link class counterexample (`COUNTEREXAMPLE` model class, groups with a `Z2` quotient): `E + FVC + (H1) + RP/rank-one + BP_loc(n',15/16) =/=> (H2)_diag`, so even a hypothetical `E` plus those inputs would not automatically give H2. `BP_loc(n',1-m^4)` constant: at `m=1/2`, `1-m^4=15/16`; the layered obstruction forces `C_A >= (9/16)m^2 L0/n0 = 9 L0/(64 n0)` at `m=1/2`. The pure-link reverse cell `(H1)+(H2)_diag+BP_loc => E` remains `OPEN`/unrefuted, not an edge. Consumer rule: do not import C10 constants or finite spin-network amplitudes into H2; route H2 questions to C08 ledger items C08-L1..L8, all `OPEN`.

### 2.4 Scope card for spin-network / cumulant facts

- `S_8` two-vertex amplitudes `1/128, 1/648, 1/2187` and closed cube `1/16 != prod N_e=1`: finite exact spin-network facts.
- 6j symbols are sign-indefinite; local link tensor is positive in spin-channel basis but has negative pairing coefficients; abstract non-embeddable support `-1/8`; none of these refutes or proves lattice-embeddable closed-support positivity.
- earlier report's 128 area-18 Mobius supports are connected boundary-`B0` `E_{c1}` graph supports with exact `-1/262144`; they refute boundary-class nonnegativity only. Closed caps are `+1/65536`; all pair XORs are positive. Closed-support lattice-embeddable negativity and actual-Wilson spin-network sign positivity remain `OPEN`.
- `Z_7` and `Q8` prove `(UCA*) =/=>` unweighted character-basis `(CF)_SN` in finite/model classes. `Q8` is genuinely nonabelian, gauge-invariant class-function; `w_rho=(m-1)^{-1/2}` gives weighted contraction constant 1 in finite groups but vanishes as SU(2) irreps diverge. Safe consumer chain is only `(CF)_SN(total activity)+(REF)_KP => (UCA*) => E`, never equivalence and never an actual-Wilson `(CF)_SN` theorem.

---

## 3. Certification: `consumer_audit.py` (68 PASS / 0 FAIL)

Run `python3 the working archive report/consumer_audit.py > the working archive report/consumer_audit.log` (pure stdlib, deterministic, ~24 s). Sections:

- **A (22 checks):** exact rational/Decimal constants: orderings, differences `1/33562624`, `1/16781312`, `3/274+1/274=2/137`, wrapping `32`/`17` iff `q<=1/16`, `C_*`, `q`, both rational rank-2 certificates, `g(1/8194)<1/4097<g(1/8192)`, bisection roots `x_*` (width `<1e-60`) and `x_B` (`Phi_*(x_B)=2/137`), bare-reference `beta=2.2` bound, exact `8/27`, `19/884736`, `3/524288`.
- **B (18 checks):** `S_8` values; Q8 orthogonality, coefficients, `l1=3/2`, exact Plancherel `3/4` (flags the earlier report misprint), positivity/normalization, `2.7<e<2.72`, KP-feasibility and contradiction rational bounds, `log(21/19)>1/10`, weighted contraction; Mobius topology arithmetic, link profile, 128 supports, closed cap and XOR positivity, scope label.
- **C (20 checks):** DAG acyclicity (50/50 nodes topologically ordered); all 13 targets labelled `OPEN`; `open_required` recursion verifies every proof route requires at least one `OPEN` actual-Wilson hypothesis; no bad source reaches any target; no PROVED/COUNTEREXAMPLE/TOY/FINITE edge into a target; `MASS_GAP` requires `E+EXIST_BASE+GAP_CHAIN`; `ancestors(H2)=empty`; `E<->H2` blocked; closed-support isolated from Mobius; `UCA*->CF_SN` blocked; Q8/Z7/weighted finite cannot reach `CF_SN_AW`/`UCA_STAR_AW`; rank-2/TOY/layered separator cannot reach targets; O4 gate exact; O4/pinning reaches `E` but not existence targets; pressure tower/literal UCA/bare reference reach no target; every target has an OPEN leaf ancestor.
- **D (8 checks + errata list):** line-locked read of seed reports verifying the expected guard text and the earlier report misprint, plus the seven-item errata register below.

Supporting rerun logs: `rerun_W38-476_checks.log` (`SUMMARY: PASS=38 FAIL=0`) and `rerun_W38-456_spin_sign18.log` (`SPIN_SIGN18 ASSERTIONS PASS`, four negative orbits, caps and pair XORs). These confirm the finite/model facts feeding the scope nodes, not any actual-Wilson claim.

---

## 4. Errata / consumer corrections (line-locked)

| ID | Seed location | Correction |
|---|---|---|
| E1 | `earlier report/REPORT.md:19` | Plancherel misprint: `sum|a_rho|^2 = mean(phi^2)` is `6/8 = 3/4`, not `4/8 = 1/2`. `earlier report/checks.py:54` already checks the exact identity, so the `l1=3/2` counterexample survives. |
| E2 | `earlier report/REPORT.md:50,74` | "exact criterion" wording: `C_0 n_0^4 e^{-can0}(16+16e^{-can0})<=2/137` is the exact worst-case envelope certificate (sufficient), not a necessary condition on `|D|`. |
| E3 | `earlier report/REPORT.md:23,98-100` | Negative area-18 Mobius supports are boundary-`B0` `E_{c1}` connected graph supports; they refute boundary-class nonnegativity only. Do not cite as closed-support negativity or actual-Wilson spin-network refutation; closed-support stays `OPEN`. |
| E4 | `earlier report/REPORT.md:12,19,29,35` | Q8 and weighted-norm theorem are finite 0-dimensional class-function/model facts; `w_rho=(m-1)^-1/2` vanishes as SU(2) irreps diverge. No actual-Wilson `(CF)_SN` repair. |
| E5 | `earlier report/REPORT.md:15,47-48`; `earlier report/REPORT.md:12-14,78-86` | Keep the rank-2 counterexample to `X<=1/8192 => psi<=1/4097`; universal budget is `X<=1/8194` (or direct psi/rank route). `x_spec=1.22048e-4 != x_B=2.71157e-3`. Both rational certificates are valid (different elementary bounds). |
| E6 | `earlier report/REPORT.md:21,70`; `earlier report/REPORT.md:90-94`; `earlier report/REPORT.md:45` | Only safe chain: `(CF)_SN(total activity)+(REF)_KP => (UCA*) => E`; never present `(CF)_SN <=> (UCA*)`; Z7/Q8 refute the reverse for the unweighted character norm. |
| E7 | `earlier report/REPORT.md:22-24,58`; `earlier report/REPORT.md:125` | All exact series/beta^10/Q8/Mobius results are finite-lattice/model facts. `(CB0)/(CB1)`, `(UCA*)`, `(CF)_SN`, `E`, H2, mass gap remain `OPEN`. |

---

## 5. Scope matrix (consumer rules)

| Item | Label | Actual-Wilson? | Consumer rule |
|---|---|---|---|
| Card E chain + thresholds | `PROVED` algebra / `PROVED-CONDITIONAL` arrow | Inputs `OPEN` | Use exact constants; never strip `OPEN` hypotheses |
| Mass gap arrow | `PROVED-CONDITIONAL` | `OPEN` | Requires `EXIST_BASE+E+GAP_CHAIN`; not proved |
| `(H2)` card | `OPEN` (mass-gap routeI) | `OPEN` | No C10 input; state on gauge-invariant `A'`; route to C08 |
| Wrapping `32` / `17` | `PROVED` | n/a | `17` only if `q<=1/16`; else `32` |
| `X/psi` threshold | `PROVED` / `NUMERICAL` root | n/a | `1/8194` universal; rank-2 refutes `1/8192=>1/4097` |
| Q8 / Z7 counterexamples | `COUNTEREXAMPLE` finite model | no | Blocks `(UCA*)=>(CF)_SN` equivalence only |
| Mobius `-1/262144` | `PROVED` finite + `COUNTEREXAMPLE` boundary class | no | Boundary-`B0` only; closed-support `OPEN` |
| One-step `beta^10` residual | `PROVED` exact series | no | Obstruction to single-plaquette `(CB1)` reference, not to terminal landing |
| Pressure tower / literal `(UCA)` | `COUNTEREXAMPLE` labelled classes | no | Separations only; no target path |

---

## 6. Ledger status change and remaining OPEN

- **C10-L8 moved:** consumer-ready E/mass-gap/H2 theorem cards delivered; 50-node consumer DAG certified (68 PASS / 0 FAIL); no toy/model/finite/counterexample path to any actual-Wilson target; O4/pinning gate and existence-target separation certified; seven line-locked errata/scope corrections issued.
- **Cross-flags:** C10-L1/L4/L5 - Q8 and Z7 finite-group counterexamples + Mobius boundary class are not actual-Wilson results; C10-L3 - wrapping `32`/`17` condition and rank-2 spectral threshold; C10-L7 - one-step `beta^10` residual and finite-graph checks.
- **Remaining `OPEN`:** actual-Wilson `(CF)_SN`, `(UCA*)`, `(REF)_KP`, `(CB0)`, `(CB1)`, `(UPT)`, `(R0)`, `E`; `(H1)`, `(H2)/(H2)_diag`, `BP_loc`, `(BL)`, `(X_avg)`, `(O4c)`, uniform `c_2<=B_L`, v4 `(P)`; `(I1)`, `(I2)`, Ward/OPE, mass gap, Clay.

---

## 7. Files and reproduction

```
the working archive report/CLAIM.md
the working archive report/REPORT.md
the working archive report/consumer_audit.py       # pure stdlib, deterministic; 68 PASS / 0 FAIL
the working archive report/consumer_audit.log
the working archive report/rerun_W38-476_checks.log      # 38 PASS / 0 FAIL
the working archive report/rerun_W38-456_spin_sign18.log # SPIN_SIGN18 ASSERTIONS PASS
```

Reproduce from the campaign workspace:
```sh
python3 the working archive report/consumer_audit.py > the working archive report/consumer_audit.log
python3 the working archive report/checks.py > the working archive report/rerun_W38-476_checks.log
python3 the working archive report/spin_sign18.py > the working archive report/rerun_W38-456_spin_sign18.log
```
No shared-file or the public repositorysitory edits, no external network, no unlicensed material copied. Internal credits: earlier report/132/133/135/239/358/456/476; earlier report; earlier report/110/111; earlier report. External inputs are context only and close no 4D Wilson target.

**Final labels:** consumer audit, exact constants/roots/errata, and 50-node DAG certificate = `PROVED` finite/exact arithmetic; KP/wrapping and block/telescope arrows = `PROVED-CONDITIONAL`; Q8/Z7/Mobius/rank-2/layered separators = `COUNTEREXAMPLE` in their stated finite/model classes; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, `(H2)`, mass gap, and Clay = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
