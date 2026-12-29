# Adversarial audit of flux/twist constraints, all-T semigroup thresholds and principal-box strict-margin claims

## Integrator card

- **Ledger items moved:** twisted-ratio constraints with neutral input, partial-twist blindness and sharp witnesses; and actual-Wilson twisted partition ratios `r_{k,N}` and neutral trace `z_N` at the principal box. Adversarial verdict: localised errata (one explicit counterexample to a printed dual identity, two proof-text slips, one overstrong summary sentence, one report-hygiene residue) with every main finite-`N` theorem, constant, witness and the conditional strict-margin reduction surviving; actual 4D SU(2) Wilson values remain `OPEN`.
- **Claims and labels:**
  1. **E1a (`ERRATUM`, finite-`N` algebra; counterexample given):** the partial-twist report defines the compatible flux maximum `B_S(d) = max{sum_{e!=0} p_e : p>=0, d_k(p)=d_k (k in S), sum_{e!=0} p_e <= 1}` but prints the uncapped inequality-relaxation dual `min{sum_{k in S} y_k d_k : y_k>=0, 2 sum_{k:e.k=1} y_k >= 1}` as an identity. Counterexample `S={1,2,4}`, `d=(4/3,4/3,4/3)`: `B_S(d)=1` (witness `p_1=p_2=p_4=1/6`, `p_7=1/2`) while the printed dual minimum is `2`. The main twist-budget criterion survives: for every datum with `B_S(d)<1` the cap is inactive and `B_S(d)` equals the printed dual minimum (0 mismatches in 150 exact sampled cases); the criterion threshold `(delta-A)/(1+delta)<1` lies strictly in that range.
  2. **E1b (`ERRATUM`, finite-`N` algebra):** with the printed cap `sum p_e <= 1`, `B_S(d) <= 1` always, so the statement `B_S(d)=+infinity` for non-spanning `S` is inconsistent with the definition. Example `S={1}`, `d_1=0`: `p_2=1` gives `B_S(d)=1`; the uncapped quantity `tau_S(d)` (the multi-defect frontier formulation) is `+infinity`. No twist bound on non-spanning `S` certifies `X<=c` either way.
  3. **E2a/E2b (`ERRATUM`, proof text only):** in the reversal-witness proof, the printed inequality `|S|rho/4 <= 1/64` is false at `|S|=6` (`3/128 > 1/64`); the correct bound uses `|S cap H_f| <= 4`, giving `|p_a-p_b| <= rho = 1/64`. The printed perturbation shift `±t chi_a(k*)` also omits a factor 2: `Delta r_{k*}=8t`, so `Delta(p_a-p_b)=±2t=±1/8`. All 3332 uncertified reversal witnesses and 2499 positive-twist flux-sector witnesses satisfy the stated positivity, identical-twist and sign-reversal conclusions; the conclusion survives.
  4. **E3 (`ERRATUM`, proof text only):** the all-T semigroup derivation prints `dL1/db = 2(6-2c)/S^2` and `dL1/dc = 2(4+2b)/S^2`, exactly twice the true derivatives `(6-2c)/S^2` and `(4+2b)/S^2`. Signs and minimizers are unaffected. All exact constants `K_S^sem` (`{T1}: 1.499938966913305`, `{T1,T2}: 0.992480194618205`, `{T1,T3}: 0.999996608985514`, `{T2,T3}: 1.249963380068518`, all seven `7/8`), the strict inequalities `K_S^sem<K_S^LP`, the all-T positive factorizations and the LP first-failure depths `10,8,16,15` reproduce exactly.
  5. **E4a (`ERRATUM`, summary sentence of the full-time identifiability report):** the integrator-card sentence "Every value above the sharp lower bound at a fixed `T` is realized by a finite-rank spectator" is false for a general fixed table: spectators only multiply the total trace by `B(T)=Tr(S^T)>=1`. Explicit table `R_0=diag(1,1/2)`, `R_{e_*}=1/2` has at `T=1`: `X_1=log 2`, `p_0=3/4`, sharp lower bound `-log p_0=log(4/3)<1/2<log 2`; no spectator can reach `X_1=1/2`. The table also has no rank-one-neutral lift: `p_{e_*}(T)/p_0(T)=(1/2)^T/(1+(1/2)^T)` violates moment log-convexity at `T=2` (`1/25>1/27`). The body theorem states the correct restricted range (values above the base value; exact interval `[-log p_0(T),infinity)` only for rank-one-neutral tables). The flux-gap identifiability limit, spectator invariance, rational family and `X_T>=-log p_0(T)` lower bound survive.
  6. **E4b (`ERRATUM`, report hygiene only):** the full-time identifiability report contains unresolved drafting notes/self-corrections at three lines (`? At T=1` / `State as bound`, `? Careful ... Correct formula ... yes our written ... is correct`, and `Wait- ... Let's adjust wording in report to avoid overclaim`). The body statements are mathematically correct after the in-line corrections; text must be cleaned, with no theorem change.
  7. **Survival (`PROVED` finite-`N` algebra / exact computation / source fidelity):** 64-cover fractional Fano catalogue (distribution `1,7,28,28`; all 127 `K_S` values), 875x non-uniform gain witness, the 12-row ambiguity table, the rational family `R^(a)`, spectator tensor invariance and lower bound, the q-level ladder and alternating-kernel obstruction, and the quoted prior-core contraction inequality are all reproduced with no further defect. The origin of every checked constant and the one-way, non-circular use of the quoted inequality are line-locked.
  8. **Scope (`OPEN` actual 4D SU(2) Wilson):** no audited report proves or refutes an actual principal-box value `z_N(s)`, `r_{k,N}(s)`, `X_N(s)`, a sector gap, or `(P_sec)`. The strict-margin reduction is conditional on the quoted fixed-box contraction inequality and does not prove its actual-Wilson antecedent. All actual-Wilson inputs remain `OPEN`.
- **Scope:** finite-`N` centre-graded Walsh/LP algebra, strictly positive centre-graded cubic convolution kernels, positive trace-class centre-graded transfer blocks, and source-fidelity line-locking of the quoted prior-core contraction inequality. No actual 4D SU(2) Wilson value, counterexample, continuum limit, mass gap or Clay claim is made.
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `P=delta/(1+delta)=1.220628622225587...e-4`; `L=log(1/delta)=9.010852311502157...`; c-level ladder `r_min=0.999755874275555 < r_c=0.999837249517037 < r_all=0.999860499586031 < r_13=0.999877937137777 < r_23=0.999902349710222 < r_1c=0.999918624758518 <1`; `q=2^34/63^8=6.923017938763898e-5`; `delta_q=e^q-1=6.923257585181023e-5`; `rho0=0.432881354205626>0.4328`; `L0=0.567186745302569>0.5671`; q-level ladder `0.999861544433932 < 0.999907696289288 < 0.999920882533675 < 0.999930772216966 < 0.999944617773573 < 0.999953848144644 <1`; pointwise repair ratio `0.992510073118974`; alternating obstruction ratio `1.559628718913347`; `K_S^sem=(1.499938966913305, 0.992480194618205, 0.999996608985514, 1.249963380068518, 7/8)`.
- **Files:** `REPORT.md` (this file), `CLAIM.md`, `audit.py` (pure Python 3 standard library, deterministic, exact `Fraction` plus 120-digit `Decimal`, reads only the audited report texts for source locks), `audit.log` (`SUMMARY PASS=68 FAIL=0 ERRATA=7`).
- **One-line public summary:** An adversarial audit of the flux/twist frontier and principal-box strict-margin claims records seven localized errata (a counterexample to a printed dual identity, proof-text slips, a report-hygiene residue and an overstrong summary sentence) while all main finite-`N` theorems, constants, witnesses and the conditional strict-margin reduction survive; actual Wilson inputs stay open.
- **Opening exploited -> result -> ledger change:** the post-snapshot all-T positive-semigroup refinement, the full-time twisted-ratio identifiability/neutral-spectator theorem, the strict-margin reduction and their inherited multi-defect/partial-twist seeds -> exact counterexample to the printed capped/uncapped dual identity, two proof-text corrections, one summary-sentence correction, one hygiene erratum, and line-locked survival of every load-bearing constant, witness and source quote -> the finite-`N` algebraic/identifiability layer remains `PROVED` with the corrected dual statements; the strict-margin reduction is confirmed `PROVED` only modulo the quoted prior-core contraction inequality, with the actual-Wilson target unchanged `OPEN`.

---

## 1. Method and line-locking

The audit is an adversarial pass over the leading twisted-ratio/identifiability and principal-box strict-margin claims rather than a fresh construction lane. It combines:

1. **Exact recomputation from definitions** of every load-bearing threshold, ladder, catalogue, witness and kernel in pure Python 3 standard library (`Fraction`, `Decimal` at 120 digits).
2. **Quantifier and range stress tests**: capped versus uncapped twist-budget LPs over all six spanning orbit representatives; the sharp lower bound and spectator range on a table without a rank-one-neutral lift; uniform versus pointwise rectangle bounds.
3. **Source line-locking**: the quoted fixed-box contraction inequality is checked against its expanded-box statement in the independent prior core (`X(T):=X_{(2T)^3}(T)`, `u=32/63`) and against the earlier quote, to rule out a same-spatial-side misreading and circular dependence on the twisted-ratio target.
4. **Scope audit**: every audited report is checked for explicit actual-Wilson `OPEN` language; no toy/kernel/block result is upgraded.

The companion script ends in `SUMMARY PASS=68 FAIL=0 ERRATA=7` (exit code 0). It uses no external libraries, no network, no seed-code imports; the only file reads are direct text locks on the audited report/seed files (S0, S7).

---

## 2. Errata in detail

### E1a/E1b. Capped twist-budget `B_S(d)` versus the printed dual form

The partial-twist report (Theorem B) defines, for measured deficits `d = (d_k)_{k in S}`,

```
P_S(d) = { p in R_{>=0}^{K\{0}} : 2 sum_{e:k.e=1} p_e = d_k for all k in S,  sum_{e!=0} p_e <= 1 },
B_S(d) = max_{p in P_S(d)} sum_{e!=0} p_e ,
```

and then states as the "Dual form" `B_S(d) = min{ sum_{k in S} y_k d_k : y_k>=0, 2 sum_{k:e.k=1} y_k >= 1 for all e!=0 }`.

Because of the cap `sum p_e <= 1`, `B_S(d) <= 1` identically, while the printed dual is the value of the uncapped **inequality relaxation** `max{sum p_e : p>=0, d_k(p) <= d_k}`, which can exceed 1.

- **Explicit counterexample.** Take the basis `S={1,2,4}` and `d=(4/3,4/3,4/3)`. The feasible vector `p_1=p_2=p_4=1/6`, `p_7=1/2` has `d_k=4/3` for all three twists and `sum p_e=1`, so `B_S(d)=1`. The dual feasible set forces `y_1>=1/2`, `y_2>=1/2`, `y_4>=1/2` (take `e=1,2,4`), with unique vertex `(1/2,1/2,1/2)` and objective `(1/2)(4/3)*3=2 != 1`.
- **Non-spanning case.** For `S={1}`, `d_1=0`, the vector `p_2=1` has `sum p_e=1` and `d_1=0`, so `B_S(d)=1`, not `+infinity`. The dual is infeasible. The uncapped `tau_S(d)` of the multi-defect frontier is `+infinity`, which is the correct statement in that formulation.
- **Repair and survival.** Define `tau_S(d) := max{sum_{e!=0} p_e : p>=0, d_k(p) <= d_k for k in S}`; then `tau_S(d)` equals the printed dual minimum (strong duality; for non-spanning `S` it is `+infinity`). Whenever `B_S(d)<1` the cap is inactive and `B_S(d)=tau_S(d)`. Exact vertex enumeration across all six spanning orbit representatives sampled 150 feasible rational data sets: 8 had `B_S(d)<1` with 0 mismatches, and all 11 mismatches occurred at `B_S(d)=1` with dual `>1`. Since the twist-budget criterion compares `B_S(d)` with `(delta-A)/(1+delta)<1`, the criterion `B_S(d)<=(delta-A)/(1+delta)` in Theorem B.2 is unaffected; its sufficiency and sharpness proof never uses the printed dual identity.

### E2a/E2b. Reversal-witness proof: base bound and perturbation factor

For `rho=1/64`, `t=1/16`, `p^0_x=(1/8)(1+rho sum_{k in S} chi_k(x))`, `eta=chi_{k*}`, `p^±=p^0 ± t eta`:

- **Base difference.** `p^0_a-p^0_b = (rho/4) sum_{k in S cap H_{a+b}} chi_a(k)`. Since `|H_{a+b}|=4`, the bound is `rho=1/64`, not `|S|rho/4 <= 1/64` (which is `3/128` at `|S|=6` and false). Over all proper `S` and pairs, the global maximum is exactly `rho`; over uncertified cases (where `S cap H_{a+b}` misses at least one point) it is `3rho/4=3/256`. All 3332 uncertified witnesses have entries `>=13/256`, identical measured twists `r_k=rho`, and opposite nonzero differences.
- **Perturbation shift.** Adding `±t chi_{k*}` changes `r_{k*}` by `±8t`, hence `p_a-p_b` by `±(1/4) chi_a(k*) · 8t = ±2t = ±1/8`, not `±t`. Since `1/8 > 1/64`, the sign-reversal conclusion holds for every case. The positive-twist flux-sector refinement has 2499 uncertified cases, entries `>=1/200`, all seven twists strictly positive, identical measured twists, and opposite differences `±1/100`.
- **Six-twist kernel erratum.** For `S={1,...,6}`, the kernel direction `eta_e=chi_e(111)` has sum `-1 != 0` and kills all six measured twists; the earlier parenthetical correction is confirmed.

### E3. All-T semigroup proof: derivative display factor

For `L1(b,c)=2(1+2b+c)/(3+3b+c)`, the true partial derivatives are

```
dL1/db = (6-2c)/S^2,    dL1/dc = (4+2b)/S^2,    S=3+3b+c,
```

whereas the report prints both with an extra factor 2 (`2(6-2c)/S^2`, `2(4+2b)/S^2`), verified against exact finite differences. Both derivatives remain strictly positive where claimed, so all four constrained minima, the constants `K_S^sem`, and the strict improvement `K_S^sem < K_S^LP` are unchanged. Independent checks: exact witness factorizations, boundary flux sum `delta` and active deficit `P/K_S^sem` to `1e-85`, no feasible log-cone grid point beating any claimed minimum (120000 points), LP vertices positive at `T=1,3` with minimum entry `>0.1`, and first root failures at `T=10,8,16,15` for `{T1}`, `{T1,T2}`, `{T1,T3}`, `{T2,T3}`.

### E4a/E4b. Full-time identifiability report: summary overclaim and drafting residue

- **Summary sentence.** The integrator card says "Every value above the sharp lower bound at a fixed `T` is realized by a finite-rank spectator." For a fixed table, spectators only multiply `Z(T)` by `B(T)=Tr(S^T)>=1`, so they can only raise `X_T` above the table's base value. The explicit block table `R_0=diag(1,1/2)`, `R_{e_*}=1/2` (other blocks zero) has at `T=1`: `Z_0=3/2`, `Z_{e_*}=1/2`, `Z=2`, `p_0=3/4`, `X_1=log 2=0.693147...`, while the sharp lower bound is `-log p_0=log(4/3)=0.287682...`. The value `X_1=1/2` lies strictly above the lower bound but no finite-rank spectator of this table reaches it (`X_1'=log2+log B(1)>=log2`). This table also has no rank-one-neutral lift: if `Z_0'(T)=1` with the same twists, then `Z_{e_*}'(T)=p_{e_*}(T)/p_0(T)=(1/2)^T/(1+(1/2)^T)` would be a positive Hausdorff moment sequence, necessarily log-convex, but at `T=2` its square `1/25` exceeds `f(1)f(3)=1/27`. The body theorem correctly restricts the exact interval `[-log p_0(T_0),infinity)` to rank-one-neutral tables and states that for a general table only values above the base value are realized by spectators; the integrator-card sentence should be brought into line with the body.
- **Drafting residue.** Three lines of the final report contain unresolved drafting notes (`? At T=1 ... State as bound with sharp supremum`; `? Careful ... Correct formula ... yes our written ... is correct`; `Wait- ... Let's adjust wording in report to avoid overclaim`). The mathematical statements are correct after the in-line corrections, but the report text must be cleaned. No theorem or constant changes.

---

## 3. Survival verdicts

| Claim audited | Verdict | Evidence in `audit.log` |
|---|---|---|
| Threshold constants `c, delta, P, L`, c-level ladder; `q=2^34/63^8`, `delta_q`, `rho0`, `L0`, q-level ladder and strict domination of c-level | `PROVED` exact rational/Decimal brackets | S0: all quoted digits, exact `q<c`, strict interval-certified ladders |
| Quoted fixed-box contraction inequality (`u=32/63`, prefactor `1/64`, expanded box `(2T_1)^3 x T_1`); source fidelity and non-circularity | `PASS` source lock; `QUOTE` acknowledged | S0/S7: matches independent prior core `X(T):=X_{(2T)^3}(T)` and prior quote; one-way contraction conditional on antecedent, not derived from the twisted-ratio target. Note: the earlier quote's prose omits the `(2T_1)^3` superscript; the strict-margin proof uses the expanded-box reading recorded in the prior core |
| Multi-defect frontier catalogue: 64 covers in orbits `1,7,28,28`, sums `7/8,1,5/4,3/2`; all 127 `K_S`; 875x gain | `PROVED` finite-`N` algebra (no defect) | S3: every cover feasible; distribution blind:35, 1:35, 5/4:28, 3/2:28, 7/8:1; exact ratio 875 |
| Partial-twist reversal witnesses (3332 uncertified pairs; 2499 positive-twist flux-sector pairs); `|S|=6` kernel | `PROVED` conclusion; `ERRATUM` proof text E2a/E2b | S2: counts, minimum entries, identical measured twists, opposite signs |
| Ambiguity-diameter table (12 orbit/t rows) | `PROVED` finite-`N` algebra (no defect) | S2: all 12 ranges reproduce exactly by rational vertex enumeration |
| All-T positive-semigroup constants, witness factorizations, boundary deficits, LP first-failure depths | `PROVED`; `ERRATUM` proof text E3 | S4: quoted `K_S^sem` digits, strict `K_sem<K_LP`, no grid point beats minima, depths `10,8,16,15` |
| Full-time flux-gap identifiability, neutral-spectator invariance, exact rational family `R^(a)`, sharp lower bound and unbounded `X_T` | `PROVED` in stated block class; corrected summary range E4a; hygiene E4b | S5: exact twist independence from `a`, `rho_e=r^T`, `X_1=log(3(d+1)/4)` increasing, exact `Z_T p_0=Z_0>=1`, counterexample table and log-convexity |
| Strict-margin q-reduction constants, pointwise rectangle repair ratio `0.992510073118974`, alternating obstruction ratio `1.559628718913347`, `G_T`/`K_T` exact matrix identities and cube roots | `PROVED` modulo quoted inequality; obstruction valid in positive-kernel class | S6: interval-certified ratios; exact 16x16 and 8x8 matrices, symmetric positive row-stochastic, exact cube roots; every spanning `S` contains an odd-weight twist |
| Actual 4D SU(2) Wilson `z_N`, `r_{k,N}`, `X_N`, sector gaps, `(P_sec)` | `OPEN` (unchanged) | S7: explicit `OPEN`/non-actual-Wilson scope in every audited report; no actual-Wilson value proved |

---

## 4. Labels and ledger status

- **`PROVED` (finite-`N` algebra / exact computation):** Walsh dictionary and exact thresholds; 64-cover catalogue and all 127 `K_S`; partial-twist reversal witnesses and ambiguity ranges; all-T semigroup constants and witnesses; full-time flux-gap identifiability, spectator invariance and sharp lower bound in the positive trace-class centre-graded block class; q-level strict-margin reduction conditional on the quoted prior-core contraction inequality; alternating-kernel refutation of the uniform single-rectangle equivalence and the pointwise repair.
- **`ERRATUM` (explicit, corrected in this report):** E1a/E1b capped `B_S(d)` versus printed dual; E2a/E2b reversal-witness bound and perturbation factor; E3 all-T derivative display; E4a spectator range summary sentence; E4b drafting residue. None changes a main inequality, constant, catalogue value or witness conclusion.
- **`COUNTEREXAMPLE` (stated class only; not actual Wilson):** E1a dual-form datum; E4a table without rank-one-neutral lift; the alternating positive-kernel sequence at `X=q` refuting uniform `D_L1`. These are finite-dimensional positive kernels/blocks, never actual 4D SU(2) Wilson transfer operators.
- **`OPEN` (actual 4D SU(2) Wilson):** `z_N(s)`, `r_{k,N}(s)`, `X_N(s)`, sector gaps, neutral excited spectrum/gap, `(P_sec)`, `(B_tun)`, Smith `E`, mass gap, Clay problem. The missing dynamical input is unchanged: a uniform-in-`N` neutral trace bound `z_N<=A<delta` and spanning twist-defect bounds at one fixed principal box, or an equivalent sector-resolved datum.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
