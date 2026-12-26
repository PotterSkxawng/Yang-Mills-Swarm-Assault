# Obstruction to a Printed Proof Step in the Bounded-Occurrence Cylinder Variance Lemma and Scope Downgrade of the Product-Law Coherence Lift

## Integrator card

- **Exact claims / labels:**
  1. **COUNTEREXAMPLE (exact rational, to a printed intermediate inequality):** the published Bounded-Occurrence Cylinder Variance (BOCV) proof in the earlier product-Gaussian coherence repair report, Section 2, asserts that every cross term `<Z_{T,tau}, Z_{T,tau'}>` with `tau != tau'` is nonpositive and deduces `||sum_tau c_{T,tau} Z_{T,tau}||^2 <= (prod_{e in T} p_{e,tau_e}(1-p_{e,tau_e})) sum_tau c_{T,tau}^2`. Both the sign assertion and this bound are false. Exact witness: two independent fair bits `B_1,B_2`, `T={1,2}`, `tau=(0,0)`, `tau'=(1,1)` give `<Z_{T,(0,0)}, Z_{T,(1,1)}> = +1/16 > 0`; the two cylinder events `({1,2},(0,0))` and `({1,2},(1,1))` of weight 1 give `||f_T||^2 = 1/4` against claimed right-hand side `1/8`. The same proof is copied in the product-law coherence lift report, Lemma 3.
  2. **ERRATUM / label downgrade (proof gap, not theorem counterexample):** the printed BOCV proof is invalid in both reports. In the product-law lift report the Product-Law Coherence Theorem (Theorem 1) is proved only through Lemma 3, so its `PROVED` label is unsupported as written and is downgraded to **PROOF SKETCH WITH GAPS** pending a valid proof of BOCV or a counterexample to it. The product-Gaussian `C_*=1` theorem itself is unaffected because independent signed-packing and parallel-class proofs do not use BOCV; only its BOCV route is defective.
  3. **OPEN (truth of the BOCV inequality):** the inequality `Var(sum_s x_s X_s) <= M sum_s x_s Var(X_s)` itself was not refuted: 21,563 exact rational systems (all 20,451 exhaustive binary `k=2` systems at weights `{0,1}` and `{0,1,2}` for three probability laws, 512 exhaustive ternary point-event systems, and 600 seeded random `k<=3`, `q<=3` systems) give **0 violations** (`checks.py`, 21 PASS / 0 FAIL). On the exact witness the final inequality still holds (`Var=1/4 <= M sum x_s Var(X_s)=3/8`), isolating the failure to the diagonal ANOVA bound (8), not to the final lemma.
- **Scope:** exact finite-state product-measure algebra only (independent coordinates, cylinder events, nonnegative weights, atom loads bounded by `M`). No actual 4D SU(2) Wilson statement and no lattice, continuum, or mass-gap claim; actual-Wilson coherence remains `OPEN`.
- **Constants:** fair-bit inner products `<Z_{e,0},Z_{e,1}> = -1/4`; two-coordinate product `+1/16`; witness `||f_T||^2 = 1/4`; natural diagonal bound `1/8`; witness `Var(S)=1/4`, `M=1`, `M sum x_s Var(X_s)=3/8`; finite testbed counts 256, 6561, 512, 600.
- **Files:** `checks.py`, `checks.log`, this report.
- **One-line public summary:** The published proof of the bounded-occurrence cylinder variance lemma used for the product-law coherence lift has a false sign step, refuted by an exact two-bit rational witness, so the product-law lift must be labelled a proof sketch with gaps until a valid proof of that lemma is supplied.
- **Opening exploited:** the arbitrary-product-law BOCV Lemma 3 and Product-Law Coherence Theorem of the non-Gaussian coherence lift report, whose proof imports the ANOVA argument of the earlier product-Gaussian repair report.
- **Result / ledger change:** the BOCV bridge lemma is killed as a printed proof by an exact rational counterexample to its sign and diagonal-bound step; the product-law lift Lemma 3 and Theorem 1 move from `PROVED` to `PROOF SKETCH WITH GAPS`, while the inequality itself remains `OPEN` with no counterexample found in exact small-system sweeps.

## 1. Opening exploited -> result -> ledger change

**Opening.** The product-law coherence lift report advertises a `PROVED` Product-Law Coherence Theorem (`R_coh(g) <= n'^3` for every symmetric iid two-half pure-point product law, sharp `C=1`) whose sole general-law engine is `Lemma 3 (BOCV)`. That proof is explicitly copied from the earlier product-Gaussian repair report, Section 2, the BOCV repair of the product-Gaussian proof. The load-bearing step claims that product-centered indicators `Z_{e,b}=1{B_e=b}-p_{e,b}` have nonpositive cross terms for `tau != tau'`, so that the norm of `sum_tau c_{T,tau} Z_{T,tau}` is bounded by its diagonal part. This is the only place where bounded atom occurrence `M=n'^3` turns into the variance bound needed by the lift.

**Result.** The sign claim is false whenever `tau` and `tau'` differ on an even positive number of coordinates: the inner product is a product of `|D|` negative single-coordinate factors and is positive for even `|D|`. The minimal case `|T|=2` with fair bits and complementary assignments `(0,0)` vs `(1,1)` gives `<Z_{T,(0,0)}, Z_{T,(1,1)}> = (-1/4)(-1/4) = +1/16 > 0`. With the two cylinder events on `T` of weight 1, the diagonal bound (8) reads `1/4 <= 1/8`, an exact rational falsehood. The final BOCV inequality survives this witness (`1/4 <= 3/8`), so the result is an exact obstruction to the published proof and a label downgrade, not a refutation of the lemma.

**Ledger change.** The coherence bridge-lemma verdict moves to `PROOF INVALID (COUNTEREXAMPLE TO STEP 8); LEMMA TRUTH OPEN`; the product-law lift Lemma 3 and Theorem 1 are downgraded `PROVED -> PROOF SKETCH WITH GAPS`; the earlier product-Gaussian BOCV proof is flagged `ERRATUM` (its product-Gaussian conclusion retains independent signed-packing support). Actual 4D SU(2) Wilson coherence stays `OPEN`.

## 2. Line-locked source verdict

| Source | Printed statement | Verdict |
|---|---|---|
| Earlier product-Gaussian repair report, Section 2 proof | "for `tau!=tau'`, the product `prod_{e in T}<Z_{e,tau_e},Z_{e,tau'_e}>` is a product of nonnegative factors and at least one strictly negative factor, so it is `<=0`"; then eq. (8) | **FALSE.** The product has sign `(-1)^{|D|}`, `D={e in T: tau_e != tau'_e}`; for `|D|=2` it is positive. Eq. (8) is false on the witness of Section 3. |
| Product-law coherence lift report, Lemma 3 proof | identical "every cross term `tau != tau'` is nonpositive" step and identical bound | **FALSE**, same exact witness. |
| Product-law coherence lift report, Theorem 1 proof | uses Lemma 3 with `M=n'^3` as the sole variance engine; no alternative proof supplied | **GAP.** Lemma 3 proof invalid, so Theorem 1 proof invalid as printed; label `PROVED` unsupported. |
| Earlier product-Gaussian repair report, headline and status table | BOCV Lemma labelled `PROVED` | **ERRATUM:** proof invalid as printed; lemma truth stays `OPEN`. Product-Gaussian `C_*=1` still supported by the signed-packing route. |

The literal printed bound also places `tau` outside the sum in `prod_{e in T} p_{e,tau_e}(1-p_{e,tau_e})`. Even under the charitable reading `sum_tau (prod_{e in T} p_{e,tau_e}(1-p_{e,tau_e})) c_{T,tau}^2`, the witness gives `1/16 + 1/16 = 1/8 < 1/4`, so the reading does not rescue the step (checked as A6 in `checks.py`).

## 3. Exact rational counterexample (Section A/B of `checks.log`)

Let `B_1,B_2` be independent uniform bits (`p_e(0)=p_e(1)=1/2`), so each of the four states has probability `1/4`. Put `Z_{e,b} = 1{B_e=b} - 1/2` and `Z_{T,tau} = Z_{1,tau_1} Z_{2,tau_2}`.

Single-coordinate inner products are `<Z_{e,0},Z_{e,0}> = 1/4` and `<Z_{e,0},Z_{e,1}> = -1/4`. Therefore

`<Z_{T,(0,0)}, Z_{T,(1,1)}> = <Z_{1,0},Z_{1,1}> <Z_{2,0},Z_{2,1}> = (-1/4)(-1/4) = +1/16`.

Take `S = X_{00} + X_{11}` where `X_{00}=1{B=(0,0)}` and `X_{11}=1{B=(1,1)}` are the two cylinder events on `T={1,2}` with weights `x_s=1`. Then `S = 1/2 + Z_{T,(0,0)} + Z_{T,(1,1)}` (since `X_{00}=1/4+Z_{1,0}/2+Z_{2,0}/2+Z_{T,(0,0)}` and similarly for `X_{11}`, with the single-coordinate terms cancelling), so `f_T = Z_{T,(0,0)} + Z_{T,(1,1)}`. On the four states, `f_T = +1/2` on `(0,0),(1,1)` and `-1/2` on `(0,1),(1,0)`, hence

`||f_T||^2 = (1/4)(1/4) + (1/4)(1/4) + (1/4)(1/4) + (1/4)(1/4) = 4*(1/4)*(1/4) = 1/4`.

With `c_{T,(0,0)}=c_{T,(1,1)}=1` (all other `c_{T,tau}=0`), both the literal printed right side and the natural diagonal reading equal `1/8`:

`(prod_e 1/4)(1^2+1^2) = (1/16)*2 = 1/8 < 1/4`.

Thus inequality (8) fails by exactly a factor 2.

For the final BOCV inequality on the same witness: `S` equals 1 on two states and 0 on two states, so `E S = 1/2` and `Var(S) = 1/4`. Atom loads: each atom `(e,b)` lies in exactly one of `X_{00}, X_{11}`, so `M=1`. Each `X_s` has `Var(X_s)= (1/4)(3/4)=3/16`, hence `M sum_s x_s Var(X_s) = 1*(3/16+3/16) = 3/8`, and `Var(S)=1/4 <= 3/8` holds with slack `1/8`. This proves the obstruction is to the printed proof step, not to the final inequality on this system.

## 4. Finite exact testbed for the surviving inequality (Section C/D of `checks.log`)

To avoid overclaiming a counterexample where none exists, `checks.py` sweeps the final inequality exactly in `fractions.Fraction`:

- **Exhaustive `k=2` binary systems.** All 8 cylinder events (4 points, 4 single-coordinate events). All weight patterns in `{0,1}` (256 systems) and `{0,1,2}` (6,561 systems) for three laws: uniform `(1/2,1/2)`, biased `(1/3,2/3)`, mixed `(1/3,1/4)`. Total 20,451 systems; **0 violations**.
- **Exhaustive `k=2` ternary point events.** Uniform alphabet `{0,1,2}` on both coordinates; all 9 point events with weights `{0,1}`; 512 systems; **0 violations**.
- **Seeded random exact systems.** 600 systems, `k in {2,3}`, alphabets in `{2,3}`, random rational laws, up to 8 random cylinder events with weights `1..5`; **0 violations**.
- **Corruption tests.** Local predicates verify that exact comparison detects a tampered bound `1/8 -> 1/4` and that the final witness inequality is strict.

Together: **21 PASS / 0 FAIL**, deterministic pure-stdlib `Fraction` arithmetic, no network and no file reads (`checks.log`). Conclusion: the BOCV inequality is supported by every exact small system tested but is **not proved** by the printed argument; its truth is `OPEN`. A valid proof must handle positive cross terms between `tau, tau'` differing in an even number of coordinates (for binary coordinates the `Z` components are collinear and the diagonal estimate loses the cross term; for `q>=3` the positive cross terms are genuinely independent).

## 5. Consumer impact and required repair

- **Product-law coherence lift, Lemma 3 and Theorem 1:** downgrade from `PROVED` to `PROOF SKETCH WITH GAPS`. The canonical-operator decomposition (Lemmas 1-2), the product-Haar degeneracy, the non-abelian `S_3`/`Q_8` exact spectra, the asymmetric-map witness, and the Wilson `V_2` arithmetic do not use BOCV and remain `PROVED` in their stated scopes. The all-`g`, all-order product-law lift `R_coh <= n'^3` is not proved until BOCV is repaired or an alternative variance bound is supplied.
- **Earlier product-Gaussian repair report:** same erratum in Section 2; eq. (8) cannot be used as printed. The product-Gaussian `C_*=1` statement retains independent support from signed-packing and parallel-class arguments, so its final truth is not downgraded here, but its claimed BOCV proof route is not valid.
- **Audits and consumers:** independent checks that only tested the inequality on random families did not verify the sign step; weighted product-law work that treats the diagonal product-law theorem as proved by the single-edge and BOCV argument inherits this proof gap until BOCV is fixed.
- **Unaffected:** the sharp weighted bound `W <= 2n'/(n'+3)` uses a direct termwise bound `T_A <= (n'^3/4) N_A` plus the cut-anchor incidence `C(n'-1) <= 8N_I`, not BOCV; the exact 4-star and 8-star formulas and the Lemma L counterexample are direct finite exact arithmetic.
- **Minimal missing lemma (repair target):** a correct proof or exact counterexample for BOCV: for independent finite-state coordinates, cylinder events `X_s`, weights `x_s>=0` with atom loads at most `M`, `Var(sum_s x_s X_s) <= M sum_s x_s Var(X_s)`. Any proof must replace the false termwise nonpositivity claim by an argument controlling the positive even-distance cross terms, or use a different variance decomposition.
- **Actual-Wilson scope:** everything here is finite-state product-measure algebra; no actual 4D SU(2) Wilson coherence, fibre, SDPI, mass-gap, or continuation claim is made or refuted. Actual-Wilson coherence remains `OPEN`.

## 6. Files and reproducibility

- `checks.py` - deterministic pure-stdlib `Fraction` certificate; `python3 checks.py` prints `SUMMARY PASS=21 FAIL=0`.
- `checks.log` - captured run (21 PASS / 0 FAIL).

**Final status line:** printed BOCV proof step `COUNTEREXAMPLE` exact rational (`1/4 > 1/8`); Product-Law Coherence Theorem label downgraded `PROVED -> PROOF SKETCH WITH GAPS`; BOCV inequality truth `OPEN` (21,563 exact finite systems, 0 violations); actual 4D SU(2) Wilson scope unchanged `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
