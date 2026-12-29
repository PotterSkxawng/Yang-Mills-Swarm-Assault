# Kernel-Checked Rational Bridge-Input Core and Consumer Bridge Card for Actual-Wilson Bridge Inputs

## Summary

A fresh, self-contained Lean 4 core (`import Init` only, 74 declarations) machine-checks the exact rational inputs that feed the consumer bridge from a formalization/axiom-audit/bounded-build-queue layer to Smith `E`, the mass gap, and `(H2)/(H1)/BP_loc`. It is paired with a deterministic exact-rational certificate (151/151 checks, 28 corruption controls), a clean-room replay and per-declaration axiom/sorry audit of five pinned cores (378 declarations, 0 bad axioms, 0 `sorryAx`, 0 `native_decide`), a dependency-pin manifest, and a consumer bridge card that names every missing hypothesis.

No actual 4D SU(2) Wilson analytic statement, continuum limit, Wightman axiom, mass gap, existence result, or Clay claim is proved. All analytic and positive-coupling Wilson hypotheses remain **OPEN** and are listed explicitly.

## What is certified

- **Kernel-checked rational core (Lean 4, `Init` only):** Smith constants `C*=1708/25`, `D*=2/137`, `C*D*=3416/3425<1`, `1-q=9/3425`; MAC(2) `512/35072=2/137`; bridge threshold `15*(2/2055)=2/137`; two-box margin `2/137-17/4097=345/33017>0`; CB1 budgets `1/16781312` and `4093/274945015808>0`; Wall-II gap factor `16/625<1/16` with ratio `625/256`; shifted dyadic tower calibration `3`; symbolic route-ceiling theorem `varpi=min(1/2,1/C_A)/Gamma<=1/2`, equality iff `C_A<=2` and `Gamma=1`, strict if `C_A>2`; seam identity `W_actual-16R_w=72n^2-200n+143=72(n-25/18)^2+37/9>0`, `W_actual(4)=1535`, `R_w(4)=65`, `16R_w(4)=1040<1535`, Krawtchouk trace `1040`; sign-character moments `rho_K(1/2)=(1/4,2/5,29/56,124/205)`, phase-erratum witness `m^2 rho_2(1/2)=1/10>1/16=m^4`; `BP_loc` rates `9/10, 15/16, 3/4, 63/64, 15/16`; withdrawn `127/128` excesses `7/128`, `1/128`; anchor count `n^3(n+2)` versus four-corner `n^2(n+1)^2`; zero-coupling sharp margin `1+2/n < (1+1/n)^2` with `n=2` witness `2<9/4`. The whole exact-integer CI check list is one kernel-reduced Boolean `bridgeChecks_true` (no `native_decide`).
- **Exact certificate:** pure standard-library rational arithmetic independently re-derives all inputs (including the exact `atanh` bracket `0.002631195 < log(3425/3416) < 0.002631196` and dyadic `delta_10^max > 1/8192 > delta_11^max`), re-verifies the canonical 41-node AND-OR graph and its six minimal open-leaf bundle spectra, cross-checks source tokens and SHA-256 pins, and rejects 28 tampered claims.
- **Clean-room audit:** five pinned Lean sources are recompiled from clean copies through a bounded build queue (light slot, no fallback): the fresh 74-declaration core, a 97-declaration proof-chain core, a 55-declaration canonical-DAG core, a 101-declaration `(H2)/(H1)/BP_loc` core, and a 51-declaration rational core. All 378 declarations are axiom-audited from fresh `#print axioms` output: 116 are axiom-free, 262 depend only on standard kernel axioms, 0 bad, 0 missing. Four mutated copies fail kernel compilation; an injected `sorry` is detected by both token scan and axiom output.
- **Consumer bridge card:** maps certified rational inputs and finite cores to Smith `E`, mass gap, and `(H2)/(H1)/BP_loc`, listing exact constants, shortest conditional open-leaf chains (1 leaf for `E`, 4 for the OS-independent gap bundle, 6 for existence+gap, 11 for the bridged `(H2)` bundle), and every missing hypothesis. It carries the corrected constants (`1+2/n` not `(1+1/n)^2`, `delta_10>1/8192`, `1040<1535`, four-block `(H2)` criterion) with their scopes.

## Scope and labels

- **PROVED:** finite/rational Lean kernel theorems; exact rational certificate; clean-room kernel axiom audit results.
- **PROVED-CONDITIONAL:** consumer bridge edges, conditional on explicitly named OPEN leaves; host-wide bounded-queue prevention, conditional on all heavy builds routing through one canonical queue.
- **OPEN:** all actual 4D SU(2) Wilson analytic leaves (29 canonical open leaves), Smith `E`, mass gap, positive-coupling `(H2)/(H1)/BP_loc`, continuum/existence/Wightman, and Clay.

## Reproduce

```sh
python3 bridge_cert.py       # exact rational certificate: PASS=151 FAIL=0, 28 corruption controls
python3 cleanroom_audit.py   # clean-room compile + axiom audit: PASS=30 FAIL=0, 378 declarations
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
