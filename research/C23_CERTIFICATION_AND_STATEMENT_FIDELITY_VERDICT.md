# Certification, Lean, and Statement-Fidelity Closure - Final report Certification Verdict

## Integrator card

- **Exact claims / labels:**
  1. **PROVED** (finite algebra / certified computation): independent rational/interval replay passes **34 / 34** checks certifying the headline constants: `delta=exp(1/8192)-1`, `a_*=ln(1/delta)`, `M_inf=1-exp(-2c)`, `r_min`, `psi_1`, `Phi_MAC(c)` and `Phi_*(c)`, their distinct roots `x_crit=9.5442790265896e-4` and `x_*=2.711571818314e-3`, FVC thresholds `t_0..t_3`, `eta_*=exp(1/2055)-1`, `C_opt=1/eta_*`, the sharp `/4` Gram threshold `K1star4(2,0)=1/2` vs the lossy `/16` value `1/8`, the seam polynomials `T_full`, `R_cut`, the `beta^16` split, Krawtchouk trace `1040`, and six integer certificates.
  2. **COUNTEREXAMPLE** (interval engine, not actual Wilson): the seed exact dyadic-rational `theta3_iv` returns an upper endpoint `177.245385090292757`, strictly below a certified lower bound `177.245385090519250` for true `theta3(1/10000)` (gap `2.265e-10`); `theta_free_iv` and `Omega_crit` intervals at that witness are also false. The seed soundness theorem needs an explicit sound-domain hypothesis `x >= x_safe`; the 138-check audit survives only if its calls lie in that domain (lane report pending at cut).
  3. **PROVED line-locked public errata** (9 findings): public `docs/FORMALIZATION.md:27` claims sources avoid `sorry`, custom axioms and `native_decide`, but the tree has `sorry=3` and `native_decide=3` at code level; `AxiomAudit.lean` has bare imports; 19 module groups are omitted from the map and an earlier working report/an earlier working report are duplicated; `earlier report/Core.lean` retains the stale lossy `/16` threshold with no deprecation while the sharp `/4` module exists; 45 unique `lean/YM/report/...` paths are broken; the tree has 133 `.lean` files while docs state 132 (the root `earlier report.lean` is outside the 50 YM module groups).
  4. **PROVED operational snapshot**: the bounded Lean queue (1 heavy slot, 2 light slots) is live with passing busy-refusal, timeout, wrapper-kill lock-retention and unqueued-Lean refusal smoke tests; at `23:15:44Z` all slots were free and active `lean`/`lake` processes were 0. Host load average `83-106` on 8 cores / 16 GiB is a non-Lean overload alert; no concurrent heavy Lean build was observed.
  5. **OPEN**: kernel audit of every strongest rational/algebraic Lean core (partial infrastructure only); clean-room reproducibility manifests (lanes in progress); full earlier working reports constant census; full public overclaim adjudication; and **all actual 4D SU(2) Wilson / mass-gap / Clay statements**.
- **Scope:** finite-rational, certified-interval and public-statement layers only. No actual 4D SU(2) Wilson theorem, mass-gap proof, or continuum claim is made or certified here.
- **Constants:** `c=1/8192`; `delta=1.22077763383771076503519670405316965187570e-4`; `a_*=9.01085231150215730609079738967591757391476`; `M_inf=2.441108251027834869e-4` with `1/4097<M_inf<1/4096`; `psi_1=2.441331735098713703e-4>1/4097`; `Phi_MAC(c)=2.301490971685012296e-4<2/137` and margin `(2/137)/Phi_MAC(c)=63.430794756`; `Phi_*(c)=2.794252352322494794e-5<2/137`; `x_crit=9.544279026589619467e-4`; `x_*=2.711571818314234894e-3`; FVC `t_0=0.000913242517134`, `t_1=0.001828157641943`, `t_2=0.003663036489346`, `t_3=0.007353207196357`; `eta_*=4.867364226e-4`; `C_opt=2054.50004055`; `K1star4(2,0)=1/2`, lossy `1/8`; `T_full(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `beta^16=-3427667/11415217766400`.
- **Files:** `chief_verify.py` (pure Python 3 stdlib, reads the public tree read-only), `chief_verify.log`, `results.json`; campaign live ledger and dossier; public audit targets `docs/FORMALIZATION.md`, `lean/YM/report/AxiomAudit.lean`, `lean/YM/earlier report/Core.lean`, `lean/YM/earlier report/Core.lean`, `lean/earlier report.lean`, `lean/YM/ChallengeV02/YMChallengeV02.lean`, `lean/YM/report/Target.lean`.
- **One-line public summary:** Independent exact-rational and certified-interval replay confirms 34 headline constants and exposes a small-`x` unsoundness counterexample in the seed `theta3` interval engine, while a line-locked audit of the public Lean/docs tree finds 9 statement-fidelity errata and a live, bounded Lean queue with no concurrent heavy builds; all actual 4D SU(2) Wilson claims remain OPEN.
- **Opening exploited:** the seed clean-room Lean gate and statement-fidelity errata, the exact dyadic-rational interval engine and 138-check replication, the C04 flux/twist dossier constants, the bounded Lean-queue policy seed, and the live report certification lanes.
- **Ledger items moved:** independent constant replay/certification; public statement-fidelity audit; bounded Lean-queue certification; errata and artifact exposure; final certification verdict. Actual-Wilson ledger rows are unchanged and OPEN.

---

## 1. Independent exact-rational and certified-interval replay (PROVED)

Method: pure Python 3 stdlib, independent from the seed engine. Intervals use exact `Fraction` endpoints; `exp` uses a Taylor sum with geometric tail bound; `ln` uses the atanh series `ln m = 2 sum z^(2j+1)/(2j+1)` with explicit remainder bound and a separately certified `ln 2`; roots are certified by monotone sign brackets `f(x0-tol) < target < f(x0+tol)` around the quoted decimal. No floating-point or `Decimal` decisions are used for any PASS/FAIL.

Result: **34 PASS / 0 FAIL** across 13 exact checks and 21 interval/root checks (`chief_verify.log`; machine-readable `results.json`). Highlights:

- `delta=exp(1/8192)-1` and `a_*=ln(1/delta)` certified to the quoted 35+ digits; `delta>c`; `delta-c=7.4508837e-9`; `2c-1/4097=1/16781312` and `c-1/8194=1/33562624` exactly.
- `M_inf=1-e^{-2c}` certified with `1/4097<M_inf<1/4096`; `r_min=(1-delta)/(1+delta)`; `psi_1=2ln(1+delta)-ln(1+delta^2/2)>1/4097`.
- `Phi_MAC(c)` and `Phi_*(c)` certified below `2/137`, with `(2/137)/Phi_MAC(c)` matching `63.430794756`; monotone brackets certify `x_crit=9.544279026589619467e-4` for `Phi_MAC=2/137` and `x_*=2.711571818314234894e-3` for `Phi_*=2/137`.
- **Distinctness certificate:** `Phi_MAC(x_*) ≈ 0.1267 > 2/137` and `Phi_*(x_crit) ≈ 0.00174 < 2/137`, so the two roots cannot be identified. Public prose using `x_crit`/`x_crit*` for both functions without a function tag is an erratum risk (see Section 2).
- FVC roots `t_i` of `f(t)=2ln(1+t)-ln(1+t^2)=2/(137 w_i)`, `w=(8,4,2,1)`, certified around all four quoted 13-15 digit values; `eta_*=exp(1/2055)-1≈4.867364226e-4` and `C_opt=1/eta_*≈2054.50004055`.
- Exact algebra: sharp `/4` threshold `K1star4(n0,a)=n0(1-a)^2/[4(1+a)]` equals `1/2` at `(2,0)` while the lossy `/16` value is `1/8`; boundary identity `optK(K0,K1,1+a,1-a)=K0+2K1+8K1/(1-a)`; seam identities `T_full(n)=64n^3-216n^2+248n-97`, `R_cut(n)=4n^3-18n^2+28n-15`, `T_full-16R_cut=72n^2-200n+143=72(n-25/18)^2+37/9>0`; raw union `(2n-1)^4-(2n-4)^4=96n^3-360n^2+504n-255` gives `81≠47` at `n=2`, so it is not the closed-link fixed-cube seam; `-4103867/11415217766400+161/2717908992=-3427667/11415217766400`; Krawtchouk weighted trace `1535-364-150+20-1=1040=16R_cut(4)`; six integer certificates `4097^2 2^65<63^15`, `4097^2 2^60>63^14`, `2^89<63^15`, `2^84>63^14`, `4097*2^70<63^15`, `4097*2^30>63^7`; `2(9/200)e<1/4<(2*9/200+(9/200)^2)e` with `2717/1000<e<25/9`.

## 2. Statement-fidelity audit of the public Lean/docs tree (PROVED errata; OPEN analytic claims)

A comment/string-aware Lean lexer (nested block comments, line comments, strings) plus file scan produced the following line-locked findings, independently corroborated by two campaign audits:

1. **Count/root-file erratum (E1):** `docs/FORMALIZATION.md:7` states 132 Lean source files across 50 module groups. Actual tree: **133 `.lean` files** = 132 under `lean/YM` in 50 module directories + 1 root file `lean/earlier report.lean`; the root file is outside the module map.
2. **Axiom-policy contradiction (E2):** `docs/FORMALIZATION.md:27` says "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." Code-level scan finds `sorry` at `lean/YM/ChallengeV02/YMChallengeV02.lean:625` and `lean/YM/report/Target.lean:57,75` (3 total), and `native_decide` at `lean/earlier report.lean:20,25,31` (3 total); `admit`, custom `axiom`, `unsafe`, `opaque` are 0. The 3 `sorry`s are declared target placeholders, but the blanket wording is false; `earlier report.lean` violates the policy and should be fixed or withdrawn.
3. **Bare imports (E3):** `lean/YM/report/AxiomAudit.lean:1-2` imports `FluxSplit` and `PinnedCore` without the `YM.report.` prefix; they are unresolved as top-level Lake modules.
4. **Stale module map (E4):** 19 actual module groups are omitted from the `docs/FORMALIZATION.md` map (e.g. `C09CORE`, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38E100`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`; counting conventions may merge an earlier working report with `earlier report`/root file); an earlier working report and an earlier working report each appear twice.
5. **Stale lossy threshold (E5):** `lean/YM/earlier report/Core.lean:27,359,681` still states `K1star = n0(1-a)^2/[16(1+a)]` and `example_K1star : K1star 2 0 = 1/8`, with no deprecation note; `lean/YM/earlier report/Core.lean:253,326` contains the sharp `/4` version `K1star4 2 0 = 1/2`. Add a deprecation/superseding note to the public `/16` module.
6. **Broken path references (E6):** 45 unique `lean/YM/report/...` paths are broken in public markdown (122 occurrences in 23 markdown files by the Chief scan; 126 occurrences across 26 files including Lean comments by the deputy audit). Rewrite to current `lean/YM/...` module paths.
7. **Two-Phi naming trap (E7):** the certified distinct roots `x_crit=9.5442790266e-4` (`Phi_MAC`) and `x_*=2.7115718183e-3` (`Phi_*`) are both referred to as `x_crit`/`x_crit*` in parts of the public prose; require an explicit function tag in every public statement.
8. **Missing/stale seeds (E8):** the campaign ledger seed `campaigns/report/C23/DOSSIER.md` does not exist (report had no C23 campaign); the report C23 dossier/ledger are launch placeholders only; the report ledger owner column conflicted with the lane board for L5-L8 and was resolved in favour of the lane board.

No toy-to-Wilson promotion was certified in the checked sample; the public documents repeatedly state that actual 4D SU(2) Wilson inputs remain open.

## 3. Interval-engine counterexample (COUNTEREXAMPLE to the seed soundness theorem as stated)

A campaign computation lane constructed an exact-rational witness at `x_w=1/10000` (`witness.log`):

- seed `theta3_iv(x_w)` returns `hi = 177.245385090292757...`;
- an independent outward lower bound gives `L = 177.245385090519250...`;
- exact integer comparison `L*S > hi_int` is True (difference `2.265076e-10`), with independent truncation-error sum `≤ 2.73e-28`.

Thus the seed `theta3_iv` upper endpoint is strictly below the true `theta3(x_w)`; the derived `theta_free_iv` and `Omega_crit` intervals at that witness are also false. The seed soundness theorem is therefore false without a small-`x` guard: the truncation branch at `nmax=500` can return without a certified tail. The pending lane report must state the exact safe domain `x >= x_safe`, prove the repair, and list that every call in the 138-check audit lies inside the sound domain; until then the 138 PASSes are accepted only conditionally on that domain audit. This is an interval-engine counterexample only, not a claim about actual 4D Wilson.

## 4. Bounded Lean queue (PROVED operational snapshot; host-load alert)

The hardened report Lean queue implements one heavy slot (`H1`) and two light slots (`L1`, `L2`) with exclusive file locks, wrapper-death lock retention, refusal while unqueued `lean`/`lake` processes run, timeout process-group termination, and start/finish booking records. Smoke tests pass busy-slot refusal (exit 3), timeout (exit 124), wrapper-kill lock retention, and unqueued-Lean refusal. At `2026-12-23T23:15:44Z`: all three slots free, `active_lean_or_lake_processes: 0 queued: 0 unqueued: 0`, 25 booking lines. A queued `H1` Init-only probe completed with exit 0 in 23.9 s. Host load average was `83.06 / 104.70 / 105.90` on 8 cores / 16 GiB (non-Lean load); no concurrent heavy Lean build was observed, and heavy Mathlib builds should remain blocked on this host. Mathlib `.olean` files are absent locally and the default elan toolchain is unconfigured; the pinned binary `leanprover--lean4---v4.37.0-rc2` is present and was used by the queue.

## 5. Status changes and remaining OPEN leaves

- **Moved:** constant replay/certification (PROVED for the 34-check subset), statement-fidelity audit (PROVED 9 line-locked errata), bounded Lean queue (PROVED report operational snapshot), errata/artifact exposure (partial), final certification verdict (delivered).
- **Still OPEN:** kernel check of all strongest rational/algebraic cores with per-declaration axiom audit; clean-room reproducibility manifests with hash locks and corruption controls; full earlier working reports constant census; full public overclaim adjudication; exact `x_safe` repair and audit-call domain list; one referee script currently crashes on Python 3.9 (`int.bit_count`), so its evidence is inadmissible until fixed; 14 lanes had no report at the 23:20Z cut.
- **Actual 4D SU(2) Wilson theorem, mass gap, and Clay problem: OPEN.** Nothing in this report certifies, promotes, or implies them.

## 6. Reproduction

```sh
python3 chief_verify.py > chief_verify.log 2>&1   # pure Python 3 stdlib; ~90 s
```

The script reads the public tree read-only and writes `results.json`. PASS/FAIL decisions use exact `Fraction` comparisons only; root certificates are monotone sign brackets on rational endpoints. No network, no third-party packages, no public-tree edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
