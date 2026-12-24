# earlier report - C08 Deputy Chief / Ledger Officer: separator-capacity adjudication for C08-L7 and C08 lane/erratum audit

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` class theorem / `COUNTEREXAMPLE` in the constrained pure-link layered class: `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 1)` does **not** imply `(H2)_diag`; sharp witness `f_4` has `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `E[f_4 | c_b]=0`, forcing `C_A = +infinity` at one dyadic step. Holds for every compact group `G` with a nontrivial character, including `SU(2)`, `U(1)`, `Z_2`, `S_3`, `Q_8`, `2T` (deterministic common-mode layered model, seed earlier report). This is the decisive C08-L7 verdict because `BP_loc(n',1)` is the maximal possible local margin.
  2. `AUDIT` / erratum on seed earlier report Lemma 2.3 and Theorem 2.1: the claimed phase rule `P_x phi = 0` for odd matched-line sets omits the exterior latent-`tau` posterior `delta_t = (Z_+ - Z_-)/(Z_+ + Z_-)` from the `K_t = M^2 - n'^2` non-hit lines. Odd matched sets contribute with amplitude `m^{|S|} delta_t`; a basis mode on one fully covered line has `E[(P_x phi)^2] = m^2 E[delta_t^2]`, which exceeds `m^4` (exact toy: `M=4, n=2, m=1/2` gives `1/10 > 1/16`). Hence `BP_loc(n', 1-m^4)` (`varpi=15/16` at `m=1/2`) is **withdrawn pending repair**; earlier report section 7 R10 and earlier report Theorem 2 already list full-support latent-`tau` `BP_loc` as `OPEN`.
  3. `PROVED` exact constant ledger (unchanged pieces): earlier report forward split bound `C_A >= (9/16) m^2 L_0/n_0` (`9 L_0/(64 n_0)` at `m=1/2`, `b=2`); earlier report Theorem 2 bound `C_A Gamma >= (1-b^{-2})^2 m^2 L_0/n_0`; diagonal divergence along `L_0 = 2 n_0 2^k`; earlier report `BP_loc` exponent `eps = (n_0/L_0)^4`; earlier report restricted-`Omega` defect `D_Omega = 15 log(N_Omega/|G|)` with `Q_8` minimal `15 log(9/8) = 1.7667 > 2/137`.
  4. `OPEN`: actual finite-`beta` 4D `SU(2)` Wilson `(H1)`, `(H2)_diag`, `(H2)`, `BP_loc`, `E/FVC`, `SC-W*`, `FT-W*`, mass gap.
- **Scope:** constrained pure-link/layered model classes and finite-dimensional operator algebra; no actual 4D `SU(2)` Wilson Gibbs-measure theorem, no toy-to-Wilson transfer.
- **Constants:** `varpi = 1` (`eps=(n_0/L_0)^4`), `m^4 = 1/16`, `m^2 = 1/4` at `m=1/2`; `C_A = +infinity` for earlier report witness; `C_A >= (9/16)m^2 L_0/n_0`; `C_A Gamma >= (1-b^{-2})^2 m^2 L_0/n_0`; samples `9/16, 15/32, 225/256, 19845/16384`; `D_Omega` threshold `2/137` vs `15 log(9/8)`.
- **Files:** `the working archive report/REPORT.md`, `CLAIM.md`, `LEDGER_AUDIT.md`, `checks.py`, `checks.log` (**75 PASS / 0 FAIL**, exit 0), `scan_c08.py`.
- **One-line public summary:** The local cube-Poincare hypothesis at its strongest rate `BP_loc(n',1)` fails to imply the block-spin split `(H2)_diag` in a constrained pure-link layered model (`C_A = infinity`), while an inherited `1-m^4` local rate is corrected because the exterior latent-sector posterior revives odd matched-line modes.
- **Opening exploited:** earlier report phase-selection `BP_loc(n',1-m^4)` proof and its `C_A` separator; earlier report full-support nonabelian separator and flat-coarse reverse separator; earlier report deterministic common-mode `BP_loc(n',1)` / `C_A=infinity` counterexample; earlier report/147 exterior-`tau` challenge; report seed dossiers C13/C15/C21/C22.
- **Ledger item moved:** **C08-L7** to `COUNTEREXAMPLE` (constrained pure-link class; earlier report witness, `BP_loc(n',1)`, `C_A=infinity`) with `AUDIT`/erratum recorded against earlier report's `15/16` rate; C08-L2 annotated `BP_loc` rate under erratum; lane/ownership conflicts for C08-L1..L8 logged in `LEDGER_AUDIT.md` (no Chief direction exists; shared Chief-owned files untouched).

---

## 1. Opening exploited -> result -> ledger change

**Opening.** The forward layered-separator line of C22 claimed two complementary facts:

- earlier report Theorem 2 (full-support nonabelian latent-`tau` layered law, every finite `G`): `E+FVC+(H1)+RP` does not imply `(H2)_diag`, with `C_A Gamma >= (1-b^{-2})^2 m^2 L_0/n_0`, and `BP_loc` explicitly `OPEN`.
- earlier report Theorem 2.1 (sign-character `chi:G->{+,-1}`, groups with a `Z_2` quotient): `BP_loc(n', 1-m^4)` (`15/16` at `m=1/2`), plus the same `(H2)_diag` failure, yielding `E+FVC+(H1)+RP+BP_loc(n',15/16) does not imply (H2)_diag`.
- earlier report Theorem 1 + Corollary 5 (deterministic common-mode layered law, every compact `G` with nontrivial character): `BP_loc(n',1)` with `eps=(n_0/L_0)^4`, seam cancellation, `E'_{n'}(f_4)=0`, `Var=v>0`, `E[f_4|c_b]=0`, hence `C_A=infinity`.

**Result.** Three ledger-level outputs.

1. **C08-L7 decided in its strongest form by earlier report.** For the deterministic common-mode layered model on `Lambda_M^4` (`M=bL_0`, `b=2^k`, `n_0>=2`, even `L_0>=2n_0+4`, `n'=bn_0`, `|S|=(b^2-1)L_0^2`), any compact `G` with nontrivial character `chi` (in particular `SU(2)` fundamental, `U(1)`, finite nonabelian `S_3,Q_8,2T`) satisfies both `BP_loc(n',1)` and failure of `(H2)_diag` with `C_A=+infinity`. The local margin `varpi=1` is maximal (`1 - varpi n'^4/M^4 >= 0`), so no strengthened local-cube hypothesis of Def.-83 type can rescue the forward implication in this model class. Exact load-bearing checks are reproduced in `checks.py` section C: legal geometry, `n'^2<|S|`, `eps=(n_0/L_0)^4`, `n'+1<M`, absence of finite `C_A` when `E'=0` and `Var=v>0`, and sign-character moments `v=1, G_max=1` for `S_3,D_8,S_4`.
2. **earlier report erratum.** The phase-selection lemma assumed the latent `tau_t` posterior given exterior links is uniform. In fact the `K_t = M^2 - n'^2` lines missed by a cube determine `delta_t=(Z_+-Z_-)/(Z_++Z_-)`, and the cube conditional density relative to inside Haar is
   `L_t(U_in) = sum_{T subset H_t} m^{|T|} kappa_{|T|}(delta_t) prod_{l in T} g(P_l(U_in) D_l(U_out))`,
   with `kappa_even=1`, `kappa_odd(delta)=delta`. A matched single-line set (`|T|=1`) therefore survives. In the 2-state line toy (`M` lines, cube hits `n`, `K=M-n` missed lines, `m=1/2`):
   - `M=4, n=2`: `E[(P_x phi)^2] = 1/10 = m^2 E[delta^2]` with `E[delta^2]=2/5 > m^4=1/16`;
   - `M=6, n=2`: `31/205`; `M=8, n=2`: `5471/29930`; `M=4, n=1`: `29/224`;
   - `E[(P_x phi)^2]` increases strictly in `K=M-n` toward `m^2=1/4` and stays below it.
   Thus earlier report's `||P_x phi||^2 <= m^4` phase bound and `BP_loc(n',1-m^4)` claim are false as stated/unsupported; the earlier report R10 and earlier report Theorem 2 statements that full-support latent-`tau` `BP_loc` is `OPEN` are the consistent seed record. earlier report (`probe_phase.py`) and earlier report independently target the same gap.
3. **Capacity-constant ledger reconciled.** The split-bound arithmetic of earlier report/earlier report is independent of the phase-rule error and remains valid: `C_A >= (9/16)m^2 L_0/n_0` for sign `chi` at `b=2`, and `C_A Gamma >= (1-b^{-2})^2 m^2 L_0/n_0` in general; exact samples `(b,n_0,L_0,m)=(2,2,8,1/2): 9/16`, `(2,3,10): 15/32`, `(4,2,8): 225/256`, `(8,2,10): 19845/16384`; diagonal `L_0=2 n_0 2^k` gives `(9/64)2^{k+1} -> infinity`. earlier report improves this to `C_A=+infinity` at one step. Hence the C08-L7 verdict should cite earlier report, not earlier report's withdrawn `15/16` rate.

**Ledger status change.** C08-L7: `OPEN -> COUNTEREXAMPLE (constrained pure-link class; earlier report, BP_loc(n',1), C_A=infinity)`; actual-Wilson still `OPEN`. C08-L2: annotate earlier report's `BP_loc(n',15/16)` rate as under erratum; earlier report's `BP_loc(n',1)` is a different (deterministic) model and unaffected. C08-L3: earlier report and earlier report overlap on the same seed; split recorded in `LEDGER_AUDIT.md`.

## 2. Exact checks (`checks.py` -> `checks.log`)

Pure Python 3 standard library, exact `Fraction` arithmetic, deterministic. Sections:

- **A. Exterior-`tau` erratum witness (2-state line toy):** full enumeration of `(D_hit, sigma_ext)` configurations for `(M,n)=(4,2),(6,2),(8,2),(4,1)` at `m=1/2`; verifies exact rational values `1/10, 31/205, 5471/29930, 29/224`, identity `E[(P_x phi)^2]=m^2 E[delta^2]`, nonzero odd matched terms, strict exceedance of `m^4=1/16`, bound by `m^2=1/4`, the `m=1/4` exceedance, strict monotonicity in `K=M-n`, and convergence toward `m^2`.
- **B. Capacity ledger arithmetic:** earlier report samples `9/16, 15/32, 225/256, 19845/16384`; `b=2` match with `(9/16)m^2 L_0/n_0 = 9 L_0/(64 n_0)`; diagonal divergence; threshold comparison `15 log(9/8) > 2/137`.
- **C. earlier report common-mode load checks:** legal geometry rows; `n'^2<|S|`; `eps=(n_0/L_0)^4`; `n'+1<M`; no finite positive `C_A` when `E'=0, Var=v>0`; exact `n'^4` cube-translate count; sign-character moments `(mean 0, v=1, G_max=1)` for `S_3,D_8,S_4`; `SU(2)` fundamental `v=1`.

Run: `python3 checks.py > checks.log` from `the working archive report/`. Result: **75 PASS / 0 FAIL**, exit 0 (see `checks.log`).

## 3. Ledger-officer audit (`LEDGER_AUDIT.md`)

Snapshot of `the working archive report..160/`: 10 of 20 slots have `CLAIM.md` (142, 144, 145, 147, 150, 153, 154, 156, 158, 159); 0 have `REPORT.md`; **10 are unowned, including Chief earlier report**. Consequently `campaigns/report/C08/{LEDGER,DIRECTIVES,DOSSIER,LANES}.md` remain launch-seeded. As Deputy I did **not** edit Chief-owned files or the lane board without Chief direction; recommendations are in `LEDGER_AUDIT.md` section 5. Key flags:

- **Overlap:** C08-L3 claimed by earlier report (finite-group exact `varpi(g,m)`) and earlier report (compact-group analytic proof/erratum); disclosed by 147; Chief should lock the split. C08-L7 has five touching slots; earlier report claims only the capacity adjudication/verdict, not a proof lane.
- **Stalled/unowned:** earlier report (Chief), 143, 146, 148, 149, 151, 152, 155, 157, 160; C08-L4 and C08-L6 have no live claimant; C08-L1/L2 proof/E1/X1 coverage sparse.
- **Contradiction:** earlier report `BP_loc(n',1-m^4)` vs earlier report/147 and earlier report R10/earlier report Theorem 2; resolved against earlier report as above.
- **Scope:** earlier report `Omega` reverse separator `(H2)(1,1,1)+BP_loc(n',1)` fails `E` (`D=15 log(N_Omega/|G|)`) but its `(H1)` fails when `N_Omega>1`; it does not refute `(H1)+(H2)_diag+BP_loc => E`, which remains `OPEN` in pure-link classes and for actual Wilson.

## 4. What is proved vs open

- **`PROVED` (constrained pure-link layered class):** earlier report `BP_loc(n',1)`, seam-cancellation/product-Haar ANOVA reduction, and `C_A=+infinity` witness; earlier report/earlier report split constant bounds; earlier report flat-coarse `BP_loc` and restricted-`Omega` defect formula.
- **`COUNTEREXAMPLE` (constrained pure-link layered class):** `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',1) does not imply (H2)_diag` for compact `G` with nontrivial character, including `SU(2)`.
- **`AUDIT` / erratum:** earlier report phase rule omitted exterior-`tau` posterior for odd matched-line sets; `varpi=1-m^4` withdrawn.
- **`OPEN`:** actual finite-`beta` 4D `SU(2)` Wilson `(H1)`, `(H2)_diag`, `(H2)` invariant/full, `BP_loc`, `E/FVC`, `SC-W*`, `FT-W*`, mass gap; full-support latent-`tau` `BP_loc` (for general real class functions and compact `SU(2)` classes); pure-link `(H1)+(H2)_diag+BP_loc => E`.

## 5. Credits

Seed reports read-only: earlier report, earlier report, earlier report, earlier report, earlier report, earlier report and report C13/C15/C21/C22 dossiers; sibling claims earlier report, 145, 147, 150, 153, 154, 156, 158, 159. earlier report `probe_phase.py` cross-checked independently (same toy values). No external material copied; no external source supplies an actual 4D `SU(2)` Wilson bridge input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
