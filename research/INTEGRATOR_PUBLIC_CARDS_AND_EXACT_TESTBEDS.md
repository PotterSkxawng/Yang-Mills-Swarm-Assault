# Integrator-ready public cards and exact testbeds for the strongest wave-40 results

## Integrator card

- **Exact claims / labels.**
  1. **CARD-01 - `PROVED` (exact finite-group 2+1D Z2 testbed).** Independent exact rational rebuild of the 32-dimensional gauge-invariant electric-basis transfer matrix `T` at `u=2`: `T` is symmetric and positive definite with entries in `2^-27 Z` and splits into four 8x8 flux blocks of `K=T^2` whose exact minimal polynomials have degrees `(5,5,5,3)`, least common multiple degree `11`, and trace Hankel rank `11` (`H_11 != 0`, `H_12 = 0`). Exact `Tr(T^2)=79280024063494321294298185729/70368744177664`, `H=Tr(T^2)/2^16=79280024063494321294298185729/4611686018427387904`, mod-1000003 residues `62542` and `(851736,941573,941573,164135)`, flat-connection invariance, and finite-group dimension ceilings `32 vs 4` (2+1D) and `131072 vs 8` (4D) are all confirmed. Scaling clarification E-02: the published integer LCM is for scaled `B=2^54 K=(2^27 T)^2`, not for `K` itself; degrees and Hankel rank are unaffected.
  2. **CARD-02 - `PROVED` (exact finite-group toy).** Exact rational spectra of the Z3 (27-dimensional) and Z4 (64-dimensional) one-site-torus transfer operators: Z3 eigenvalues `{1:1,1/2:6,1/4:12,1/8:8}` (26 excited) and `Tr(T_3^T)=(1+2^{1-T})^3`; Z4 eigenvalues `2^{-m}` with multiplicity `C(6,m)`, `m=0..6` (63 excited) and `Tr(T_4^T)=(1+2^{-T})^6`; exact minimal integer threshold `T_cert=16` for `S_T<e^c`, with published exact `S_16` and `S_15` fractions reproduced.
  3. **CARD-03 - `PROVED` + `COUNTEREXAMPLE` (exact finite subgroup character algebra).** Exact orthonormal character tables confirm `C_G(1)` and mean-zero `M_G` for all eight nonabelian finite subgroups of SU(2): Q8 `7/4`, Dic_3 `1+sqrt(10)/3`, Dic_4 `3/2+sqrt(2)/2`, Dic_5 `3/2+2sqrt(5)/5`, Dic_6 `31/12`, 2T `3/2+sqrt(7)/3`, 2O `5/2`, 2I `27/10`, with `C_G(1)^2<m-1` strictly in every case. The uniform datum `a=1, theta_*=1/4, epsilon=1/11` gives `(UCA*)` and contradicts unweighted character-basis `(CF)_SN` via `743/2750 <= ||W_+-W_-|| <= 1/(2e) < 12/65`, impossible since `743/2750 > 12/65 > 1/(2e)`. The SU(2) canonical weighted norm is exactly `2/(pi sqrt(pi^2/6-1)) in (79/100,80/100)`.
  4. **CARD-04 - `PROVED` + `COUNTEREXAMPLE` (exact spectral-algebra theorem).** The sharp two-sided compression constant is `C(s,mu)=s[(1+mu)s+2 sqrt((1-mu)^2+s^2 mu)]/(4-s^2)` for `s^2<=1-mu` and `C=s^2` for `s^2>=1-mu`, with `T*=[2(1+mu)+s sqrt((1-mu)^2+s^2 mu)]/(4-s^2)` and `C=2T*-(1+mu)`. Exact rational witness `s=2/11, mu=3/4`: `T*=43/48` and `C=1/24 < S=241/4840 < Phi=1/18 < orig=1/10`, with an explicit two-state model attaining compression norm exactly `1/24` and `K` eigenvalues `{3/4,1}`. Branch-2 witness `s=99/100, mu=1/10`: `C=Phi=9801/10000 < S < orig`; boundary `s^2=1-mu` gives `C=Phi=s^2`, `T*=1`.
  5. **CARD-05 - `PROVED` + `COUNTEREXAMPLE` (exact scalar and class-function algebra).** Sharp conversion constants `F_a(k)=e^a(e^{k e^{-a}}-1)` and `G_a(theta)=-e^a ln(1-theta e^{-a})`, attained by a single size-1 polymer, strictly improving inherited bounds. Exact safe radii `k_max(a)=e^a ln(1+(a/4)e^{-a})` and `theta_max(a)=e^a(1-e^{-a/(4e^a)})` solve `F_a=a/4` and `G_a=a/4`. At `a=1`, `k=theta=6/25` give `F=0.250913746...>1/4` and `G=0.251262997...>1/4`, while `23/100` gives `<1/4`. For SU(2) `phi=sign(cos theta)` with weight `1/d`, `W_K=(2/pi)(1-1/(2K+1))` exactly and `T_K=2/(pi(2K+1))`, with `226/355 < 2/pi < 212/333`.
  6. **CARD-06 - `PROVED` (exact product-law testbed).** For symmetric iid two-half product laws with top mean-zero single-edge eigenvalue `mu_* in [0,1/2]`, the sharp weighted coherence constant is `K_W=8 mu_*(1-mu_*)`, with finite bound `8 mu_*(1-mu_*) n/(n+7-8mu_*) < K_W` and sharp 8-edge star lower `8 mu_*(1-mu_*) n/(n+12-8mu_*)`. Exact finite-model operator computations rebuild `fair2_sum` (`mu=1/2, K=2`), `bias23_or` (`1/4, 3/2`), `bias23_xor` (`1/10, 18/25`), `S3_comm` (`2/9, 112/81`), `Q8_comm` (`1/5, 32/25`), and product-Haar Q8 (`A_e=0` on mean-zero, degenerate). Universal class and Gaussian value `K_W=2`.
  7. **CARD-07 - `PROVED` (actual 4D SU(2) Wilson, restricted).** Actual-Wilson `(H2)_diag` holds at `beta_W=0` on all dyadic towers with `C_A,j=n_j/(n_j+2)<1`, `C_B,j=1`, hence `(C_A,Gamma)=(1,1)` (full space `C_A=C_B=1`), and on every fixed finite tower at sufficiently small positive `beta_W` with gauge-invariant `(1,2,2^k)` and full-space `(2,2,2^k)`. Corrected `C_A,j` values for `n0=2, j=1..3` (`n_j=4,8,16`) are `2/3, 4/5, 8/9` (erratum E-01 fixes the published card list). Plaquette count `N_p=6M^4`, tower `N_p^(k)=96*16^k L0^4`, bounded-density radius `beta_W <= log(1+delta)/(192*16^k L0^4)` decaying like `16^{-k}`, and coefficients `3/(16n)` fixed-trial vs `3/(8n)` optimized (stale `3/(4n^4)` superseded) are exact. Global all-beta/all-tori and tower-uniform targets remain `OPEN`.
  8. **CARD-08 - `COUNTEREXAMPLE` / erratum (actual 4D SU(2) Wilson, `beta_W=0`).** The sharp product-Haar `BP`/`BP_loc` constant is `(n+2)/n`, not `(1+1/n)^2`: exact anchor count `((n+1)^2-1)n^2=n^3(n+2)` gives `(n+2)/n`; the old count overcounts by exactly `1/n^2` (at `n=2`: `2` versus `9/4`). Restricted to `beta_W=0`.
  9. **CARD-09 - `OPEN` (final actual-Wilson status statement).** All global actual 4D SU(2) Wilson targets remain `OPEN`: tuned-box `X_N(s)<=1/8192`, sequence `(B_tun)/(B^0)`, principal-box `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, Smith `E`, mass gap, and Clay. Restricted fixed-slice `beta=1` lower `X_1>c`, `beta_W=0` endpoint, fixed-tower small-coupling `(H2)_diag`, finite-group/2D testbeds and abstract model-class theorems are not promoted. Exact constants: `c=1/8192`, `a*=9.010852311502157...`, `C*=1708/25`, `D*=2/137`, `C*D*=3416/3425`; factor `15` is the first integer factor with ceiling `<c` and factor `14` fails; factor `16` gives exponent `8`; 4D Z2 `L=2` memory dimensions `131072 vs 8` (`r>=6`) and 2+1D `32 vs 4` (`r>=3`).
- **Scope.** Exact finite-group, finite-box, low-dimensional and exact-arithmetic testbeds plus public card packaging. No continuum, thermodynamic, mass-gap or Clay claim is made; every card states its non-implications and keeps the actual 4D SU(2) Wilson status `OPEN`.
- **Constants.** See card list above and machine-readable `cards.json`; all rational constants are exact fractions, algebraic constants are verified in exact quadratic/cyclotomic/radical fields, and transcendental bounds use certified rational `pi` and `exp` intervals.
- **Files.** Public submission files: `REPORT.md`, `CARDS.md`, `cards.json`. Source-workspace reproducibility files: `testbeds.py`, `testbeds.log` (167 PASS / 0 FAIL), `verify_cards.py`, `verify_cards.log` (6 PASS / 0 FAIL, 6/6 corrupted-card negative controls rejected plus markdown token rejection), `scan_overclaims.py`, `overclaim_audit.log`, `ranking.py`, `ranking.log`.
- **One-line public summary.** Executed exact testbeds independently certify sharp constants, spectra, finite-group character norms, product-law constants and finite-tower actual-Wilson bounds for nine scoped public cards, while an overclaim scanner and corrupted-card controls enforce that every toy, finite, 2D, conditional or restricted result remains separated from the still-OPEN actual 4D SU(2) Wilson targets.
- **Opening exploited -> result -> ledger status change.** Opening exploited: ten filed wave-40 result reports selected through a reproducible ranking (overall campaign verdicts plus exact-testbed-reconstructible results) plus prior-wave ledgers and the external synthesis credit/scope rules. Result: eight executed pure-stdlib exact testbeds (167 PASS / 0 FAIL), nine integrator-ready public cards with exact labels, scopes, constants, source report SHA-256 pins and non-implications, two new source errata (E-01, E-02), a toy-to-Wilson overclaim scanner (4/4 positive controls flagged, 5/5 negative controls clean, 0 flags on our cards, 7/1000+ flagged candidate sentences manually adjudicated as false positives, 0 confirmed overclaims), and a concise actual-Wilson status statement locked to `OPEN`. Ledger status change: C24-L3 moves to **integrator-ready public cards delivered and testbed-gated**; C24-L7 receives the concise actual-Wilson status statement (all global targets remain `OPEN`). Lane-board conflict noted as E-03: one ledger row assigns this computation lane to C24-L7 while the lane board and slot mission assign C24-L3; both rows are covered as primary/supporting.
- **Ledger item moved:** C24-L3 primary (integrator-ready public cards for the strongest wave-40 results); C24-L7 supporting (concise final actual-Wilson status statement).

---

## 1. Opening exploited -> result -> ledger status change

The synthesis campaign launched with every actual-Wilson bottleneck `OPEN` and with C24-L3 (public cards) and C24-L7 (actual-Wilson status statement) open. This lane's mission is computation/certification 3: build and run exact testbeds tied to C24-L3, produce integrator-ready public cards for the strongest wave-40 results, and flag any toy-to-Wilson overclaim.

The ranking snapshot (2026-12-24T01:06Z) scanned 463 filed reports with the reproducible rule: not a draft or withdrawn title, contains an Integrator card, count of `PROVED`/`COUNTEREXAMPLE` labels, count of exact rational/arithmetic/certified mentions, count of finite-group/finite-box/low-dimensional/testbed terms, presence of a check log, actual-Wilson mentions, and text length. The strongest campaign-level verdict reports rank in the top ten (including the tuned-box verdict at overall rank 7); the selected exact-testbed sources satisfy `checks.log` present, Integrator card present, at least one strong label, and at least one exact-certificate mention (shortlist pool size 257), then were selected for certificate reconstructibility and scope diversity across finite-group, finite-box, exact-algebra and actual-Wilson-restricted results. One actual-Wilson `beta_W=0` erratum report was added from the constant-audit lane.

Outcome: eight exact testbeds rebuilt from definitions passed 167/167 checks; nine cards were emitted; two source errata were found; an overclaim scanner and card verifier with negative controls were run; public submission was prepared. All actual-Wilson global statuses remain `OPEN`.

---

## 2. Exact testbeds executed (167 PASS / 0 FAIL)

The testbed script uses only the Python 3 standard library, is deterministic, reads no files and uses no network. It implements exact rational polynomial/matrix algebra, exact sums of square roots of rationals, real quadratic fields, `Q(omega)`, and certified rational intervals for `pi` and `exp`. Section results:

| Testbed | Gated card | PASS | FAIL | Independent computation |
|---|---|---:|---:|---|
| T1 | CARD-06 | 27 | 0 | Exact `A_e=(T_e^+)^* T_e^+` operators for fair2_sum, bias23_or, bias23_xor, S3_comm and Q8_comm from laws and group commutator maps; exact spectra via nullity; `K=8mu(1-mu)` and star8 values; product-Haar Q8 projection. |
| T2 | CARD-03 | 67 | 0 | Exact character tables for Dic_2..Dic_6, 2T, 2O, 2I; all `m^2` orthonormality relations; cube-vertex `C_G(1)` and mean-zero vertex `M_G`; dual sign formula for real-character groups; exact thresholds; uniform counterexample arithmetic; certified pi/e bounds. |
| T3 | CARD-02 | 15 | 0 | Exact circulant single-link matrices and explicit 27/64-dimensional tensor transfer matrices; exact spectra, trace identities, published `S_15`/`S_16`, and exact rational `exp` interval proof that `T_cert=16` is minimal. |
| T4 | CARD-01 | 19 | 0 | Exact 32x32 electric-basis `T` at `u=2`; flux blocks 8x8; exact Bareiss positivity minors; charpoly/minpoly/LCM; exact Hankel `H_11 != 0`, `H_12 = 0` (bit length 10166 matches source); `Tr(T^2)`, `H`, mod-p residues; fibre counts; flat-connection symmetry. |
| T5 | CARD-04 | 10 | 0 | Exact branch-1/branch-2 witnesses, boundary equality, 120-point exact rational grid, trace/determinant of sharpness model, and exact radical-field compression norm `1/24`. |
| T6 | CARD-05 | 9 | 0 | 90-digit verification of `F_a`, `G_a`, strict domination, safe-radius equations and ordering, `a=1` witnesses/controls, exact telescoping sum up to `K=300`, certified `2/pi` bracket and tail tightening. |
| T7 | CARD-07 | 8 | 0 | Exact `C_A,j` sequence and erratum E-01, monotonicity, product bounds, plaquette count identities, radius equation, single-link coefficient hierarchy and stale ratio. |
| T8 | CARD-08, CARD-09 | 12 | 0 | Exact actual-Wilson status constants (`c`, `e^c-1` bracket, `a*`, logarithms, `C*`, `D*`, factor-15/14/16 inequalities), finite-group dimension formulas, and exact anchor counting for the `beta_W=0` `BP` correction. |

Full deterministic output: `testbeds.log` (`SUMMARY PASS=167 FAIL=0`).

---

## 3. Public card pack and verification

Nine cards are provided as machine-readable `cards.json` and rendered `CARDS.md`. Every card has: card id, title, primary and full labels from the fixed label set, scope class, explicit scope text, actual-Wilson status (`OPEN` on every card), claim, exact constants, source report SHA-256 evidence pins, executed testbed section with PASS/FAIL counts, explicit non-implications, overclaim firewall, one-line public summary, and the opening-exploited -> result -> ledger-change tuple.

Scope classes used: `EXACT_FINITE_GROUP_TESTBED`, `EXACT_THEOREM`, `ACTUAL_WILSON_RESTRICTED`, `ACTUAL_WILSON_STATUS_OPEN`. Any card with a finite-group, finite-box, toy or exact-theorem class carries explicit non-implication wording and cannot carry a positive actual-Wilson conclusion.

The verifier (`verify_cards.py`) checked the positive pack and rejected all six in-memory corruptions: (1) promoting a finite-group toy claim/status to actual-Wilson proved; (2) removing an evidence pin; (3) tampering with a testbed PASS count; (4) inserting an invalid label; (5) injecting an internal slot token; (6) removing non-implications. It also rejected a markdown internal-token injection. Result: `SUMMARY PASS=6 FAIL=0`, `ALL CHECKS PASS`.

---

## 4. Toy-to-Wilson overclaim audit

The scanner (`scan_overclaims.py`) flags a sentence only when it contains both a toy/model/finite-group/low-dimensional marker and an actual-Wilson target, a positive conclusion verb, and no scope hedge (`not`, `no`, `open`, `only`, `restricted`, `scope`, `firewall`, etc.). Controls: 4/4 synthetic overclaim sentences were flagged and 5/5 properly scoped negative controls were clean.

Recorded snapshot: 450 report Integrator-card regions and 197 public candidate files scanned. The own card pack had **0 flags**. Four report summaries and three public files produced seven candidate flags; manual line review adjudicated every one as a false positive: restricted actual-Wilson `beta_W=0` (or `beta=0` product-Haar) exact theorems, a finite-volume actual-Wilson obstruction theorem, or multi-clause survey/summary wording that did not transfer a toy result to actual Wilson. **Confirmed toy-to-Wilson overclaims: 0.** The audit log records each adjudication.

---

## 5. Errata register

- **E-01 (source card constant list; corrected by T7).** The filed actual-Wilson `(H2)_diag` report's Integrator card lists `C_A,j` values `2/3,4/6,8/9` for `C_A,j=n_j/(n_j+2)` with `n_j=2^j n_0`. Those are not the consecutive values: for `n0=2, j=1..3` (`n_j=4,8,16`) the exact values are `2/3, 4/5, 8/9` (equivalently `4/6, 8/10, 16/18`). The formula, main theorem and verification script are unaffected; CARD-07 uses the corrected sequence.
- **E-02 (source basis statement; clarified by T4).** The filed 2+1D Z2 certificate report states that the integer monic LCM `L_K` is the minimal polynomial of `K=T^2`. In fact its integer minimal polynomials and order-11 LCM are those of the scaled integer operator `B=(2^27 T)^2=2^54 K`; the actual `K=T^2` has rational minimal polynomials with power-of-two denominators. The degrees `(5,5,5,3)`, LCM degree `11`, Hankel rank `11`, `Tr(T^2)`, `H` and mod-p residues are unchanged. CARD-01 states the corrected scaling. The same T4 check confirms `L_B` does not give the recurrence for actual `a_M=Tr(K^M)` and does give the recurrence for scaled `b_M=2^{54M} a_M`.
- **E-03 (lane-board ownership inconsistency).** One campaign ledger row assigns this lane to C24-L7 while the lane board and slot mission assign it to C24-L3. Both rows are covered as primary C24-L3 and supporting C24-L7.
- **E-04 (seed-path absence at claim time).** The seed list named a prior-wave `REPORT.md` that did not exist in that seed directory at claim time; the directory held only census helper files. Primary prior-wave sources used instead were the live ledger and external synthesis.

The `beta_W=0` relation `(n+2)/n` versus `(1+1/n)^2` is a corrected stale-constant erratum from the filed reports and is packaged as CARD-08 with exact anchor-count verification.

---

## 6. Concise final actual-Wilson status statement

**All global actual 4D SU(2) Wilson targets remain `OPEN`.** In particular: tuned-box `X_N(s)<=1/8192`; the sequence criterion `(B_tun)/(B^0)`; principal-box `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`; Smith `E`; mass gap; and Clay.

What is proved is restricted and scoped: exact `beta_W=0` all-tower `(H2)_diag` and fixed finite-tower small-positive-coupling `(H2)_diag`; the corrected `beta_W=0` `BP` constant `(n+2)/n`; a fixed `beta=1` finite-slice lower `X_1>c`; finite-group/2D testbeds and abstract/model-class theorems; and conditional consumer bridges. None of these is a continuum, thermodynamic, uniqueness, mass-gap or Clay proof. No finite-group, finite-dimensional, 2D, finite-box, conditional or toy result in this pack is an actual 4D SU(2) Wilson proof or counterexample.

---

## 7. Reproducibility, limits and credits

All exact testbeds and verifiers are pure Python 3 standard library, deterministic, and read no external data; card verification reads the pinned filed reports only to confirm SHA-256 evidence hashes. Reproducibility command list (source workspace): `python3 testbeds.py > testbeds.log`, `python3 build_cards.py`, `python3 verify_cards.py > verify_cards.log`, `python3 scan_overclaims.py > overclaim_audit.log`, `python3 ranking.py > ranking.log`.

Limits: T1-T8 are finite-group, finite-box, low-dimensional or exact-algebra testbeds, not lattice-continuum analyses. Ranking and scanner counts are snapshots at the recorded times because reports continued to land. Source report SHA-256 pins fix the exact inputs read for the cards. No external unlicensed material was copied; all sources are internal filed reports or standard mathematical definitions.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
