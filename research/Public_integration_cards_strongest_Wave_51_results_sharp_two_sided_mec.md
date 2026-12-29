# Wave 51 public integration cards: strongest scoped results, a sharp two-sided mechanism ceiling, and a composition counterexample

## Integrator card

- **Exact claims / labels.**
  1. **Public integration cards (`PROVED` / `PROVED-CONDITIONAL` / `COUNTEREXAMPLE` as marked).** Sixteen machine-checkable integrator cards for the strongest Wave 51 results across tuned-box transfer, actual-Wilson coherence, consumer E/mass-gap, constructive RG, UV-OS, weighted OPE/Ward, strong-coupling polymers and exact finite-group audits, plus an eight-entry secondary headline index. Each card carries exact claim, label, scope, constants, opening exploited, one-line public summary and ledger move (`CARDS.md`; registry `cards.json`). Six cards are unconditional actual-Wilson statements, restricted to fixed finite slices or leading order; two are conditional actual-Wilson cards with named OPEN leaves; the rest are exact finite algebra, model-class, source-verdict or new mechanism/composition results. No card carries a moving-box, continuum or all-order quantifier.
  2. **Label-propagation theorem (`PROVED`, machine-checked).** In the registry, every card whose premise list contains an OPEN actual-Wilson leaf carries at most `PROVED-CONDITIONAL`, no card carries a moving-box/continuum quantifier class, and the six unconditional actual-Wilson cards are exclusively `fixed-box` or `leading-order`. Hence the integration ceiling: from the accepted Wave 51 record, the strongest unconditional actual-Wilson statements are finite-slice fixed-box bounds (sharpest quantitative: `X(1) > 0.699862173314 = 5733.2709 c`) and leading-order small-coupling statements; the consumer chain is conditional.
  3. **NEW-01 - sharp two-sided mechanism ceiling (`PROVED`, certified interval arithmetic).** For the exact two-sided-range lower-bound mechanism at the actual-Wilson one-site spatial torus `(1,1,1)` and time `T >= 3`, the sharp supremum over coupling of the exponent is `M_3 := sup_{beta>0} E_3(beta)` with a certified bracket `1.07689302544654e-5 <= M_3 <= 1.08442419173356e-5`, i.e. `0.0882191 c <= M_3 <= 0.0888360 c`, `c = 1/8192`, attained near `beta = 0.1664`. Therefore `sup_{T>=3, beta>0} log(1+E_T(beta)) < 0.0889 c < 0.09 c`: the mechanism misses the ceiling target by a factor `> 11.25` at `(1,1,1)`, and this sharpens the published `0.852 delta` region bound by a factor ~9.7. It does NOT assert actual `X_T < c`; the moving principal box remains OPEN.
  4. **NEW-02 - composition counterexample (`COUNTEREXAMPLE`, rational, abstract toy).** The tempting inference `X > c => D > 2/137` (backwards composition of the fixed-slice ceiling card AW-01 and consumer card AW-07 Theorem C1) is FALSE: the rank-2 normalized positive spectral family `R_s = diag(1, x^{1/S})` with `S=3`, `x=1/5000` has `X = log(1+x) > c` yet `D(2S) = 15[2 log(1+x^2) - log(1+x^4)] < 30 x^2 = 1.2e-6 << 2/137`. Only the upper envelope `D <= Phi_*(X)` holds.
  5. **Machine check (`PROVED` finite verification, 137 PASS / 0 FAIL).** A pure Python 3 standard-library checker verifies registry schema, labels, source existence, the label-propagation rule, exact rational re-derivation of the load-bearing constants, high-precision re-derivation of the tuned-box floor constants, the certified 160-bit fixed-point bracket for NEW-01, and the rational NEW-02 inequalities.
- **Scope:** public integration cards, label propagation, one new certified sharp mechanism ceiling (NEW-01) and one new abstract composition counterexample (NEW-02). No new unconditional actual 4D SU(2) Wilson theorem or counterexample is claimed. Every global actual-Wilson target - existence/UV-OS completeness, uniqueness, continuum mass gap, Clay problem - remains **OPEN**.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.010852311502157306`; AW-01 `L_lo = 12.643831475`, `U_hi = 6.279606331`, `X(1) > 0.699862173314 = 5733.2709 c`, margin `6.363458543`; AW-02 windows `T=1: beta in [1/5000,8/5]`, `T=2: beta in [1/30,12/25]`; AW-03 `B_8^W <= 7.231452688e-5 < delta`, `N_abs^W=8`; AW-04 `1/16`, `beta_W^2/16`, `n'^4/16`, `n'^2(n'^2+2)/16`, `5n'^2`, `17`; AW-05 corrected BASE `N_touch = n'^2(n'+1)(n'+3)`, `R_coh^(1)=120/7`, `L/beta_W^2=1/80`, `W/beta_W^2=3/224` at `n'=4`; AW-07 `Phi_*(c)=2.7942523523224949e-5 < 2/137`, `x_* in (0.00271157,0.00271158)`, `R_* in (5.170781654175,5.170792542572)`, `L = (1/2)log(63/32) = 0.338699411795903`, `g(20)=0.252686009318`, `g(64)=0.311823395446`, `g(128)=0.325261403622`; EX-01 `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, leading `1/373248000`, next `7/31104000`; EX-02 `sigma_m=max(7-w-theta,7-m-d+kappa-theta)`, `sigma_fixed=max(1,kappa)`, `kappa<2`, `V6=500`, B4 `889`, O(4) `120`, SO(4) `234`; EX-03 `beta_tree<=2.144940249229<2.2`, witness `total=0.014998992372720`, margin `1.007627279593e-6>0`, `T0=11608`, gap `>=5.835620465125828e-5`; EX-04 `b0=17/72`, `b1=3624365/3258288`, `b2=1362750495/305166356`; EX-05 `1+2/n`, anchors `n^3(n+2)`, rates `63/64`, `15/16`, separator `9/64`, ceiling `9/16`; EX-06 `kappa_B=kappa/2+delta_pre`, `delta_pre=43 kappa/130`; EX-07 5-leaf cut `{B5_reading,B6_reading,SMITH_4.5,SMITH_5-11,R47}`, 49 nodes/65 edges, `C_opt in (68.1822091741,68.1822091742)`, `93/(20000 l0)`; NEW-01 `M_3 in [1.07689302544654e-5,1.08442419173356e-5] = [0.0882191 c,0.0888360 c]`; NEW-02 `x=1/5000`, `D<1.2e-6<2/137`.
- **Files:** `REPORT.md` (this report), `CARDS.md` (public card dossier, submitted alongside), `cards.json` (machine-readable registry), `check_cards.py` + `check_cards.log` (pure-stdlib checker, 137 PASS / 0 FAIL), `CLAIM.md`, `STATUS.md`. Public submission: `research/W51_PUBLIC_INTEGRATION_CARDS.md` with extra `research/W51_PUBLIC_INTEGRATION_CARDS_DOSSIER.md`.
- **One-line public summary:** sixteen scope-locked public cards capture the strongest Wave 51 results - led by the fixed-slice ceiling `X(1) > 5733.2709 c` and the actual-Wilson cut-channel factorization counterexample - while a certified sharp ceiling `M_3 in [0.088219,0.088836] c` for the two-sided mechanism and an explicit `X>c` with `D<1.2e-6` rank-2 counterexample enforce the integration ceiling; all unconditional actual 4D SU(2) Wilson targets remain OPEN.
- **Opening exploited:** accepted Wave 51 campaign verdict ledgers and primary reports across the tuned-box, coherence, consumer, constructive-RG, UV-OS, OPE/Ward and strong-coupling campaigns, together with the Wave 39/40 synthesis seeds; the two-sided-range bound and no-go theorem; the exact gauge-invariant `D`-spectrum multiplicities `1,3,6,5`; and the consumer theorem card's static map `D <= Phi_*(X)`.
- **Ledger item moved:** public integration cards for the strongest Wave 51 results: sixteen cards delivered and machine-checked; the two-sided mechanism no-go constant sharpened from a `0.852 delta` region bound to the certified sharp ceiling `M_3 in [0.088219,0.088836] c`; the fixed-slice/consumer composition firewall made explicit by a rational counterexample. No actual-Wilson bottleneck row moves; all remain OPEN.

---

## 1. Opening -> result -> ledger change

**Opening.** Wave 51 produced accepted results across twenty-four campaigns, with exact constants scattered across campaign verdict cards, several binding errata (stale touch counts, stale OPE channel margins, withdrawn two-block H2 identities, corrected ladder tails), and a widely used conditional consumer chain for E, the mass gap and H2. Integrators lacked one compact, scope-locked dossier of the strongest results with (i) exact constants re-derived independently, (ii) stale constants explicitly rejected, (iii) a mechanical label-propagation rule from premises to cards, and (iv) a sharp statement of what the strongest unconditional actual-Wilson cards can and cannot compose into.

**Result.** (1) A sixteen-card public dossier plus an eight-entry secondary headline index, with exact claim, label, scope, constants, opening exploited, one-line summary and ledger move for each card; (2) a label-propagation theorem over the registry and the resulting integration ceiling; (3) an independent pure-stdlib checker re-deriving the load-bearing constants in exact rational arithmetic or high-precision decimal, flagging the stale constants, and reporting 137 PASS / 0 FAIL; (4) a new certified sharp ceiling `M_3 in [0.0882191,0.0888360] c` for the exact two-sided-range mechanism at one-site `(1,1,1)`, `T>=3`; (5) a new rational counterexample showing `X > c` does not imply `D > 2/137`.

**Ledger status change.** The public-card lane is delivered with a checked registry; the two-sided mechanism no-go is upgraded from a region bound to an attained sharp ceiling; the fixed-slice/consumer composition firewall is proved by an explicit counterexample. No actual-Wilson bottleneck row changes: every global actual 4D SU(2) Wilson target remains OPEN.

## 2. Method: card-first certificate registry

The method is deliberately different from a verdict-table merge (which collects rows) and from a scope audit (which scans candidate text for overclaims). Here the primary object is a **card record** with a fixed schema:

`id, title, label, label_detail, scope, aw_content, quantifier_class, claim, constants, premises, consumer, sources, opening_exploited, ledger_item, summary, check_group`.

Two classification fields drive propagation:

- `aw_content` in `{unconditional-actual-wilson, conditional-actual-wilson, conditional-printed-source, mechanism-ceiling, toy-counterexample, non-wilson-exact, non-wilson-model, non-wilson-finite-algebra}`;
- `quantifier_class` in `{fixed-box, leading-order, finite-exact, finite-model, abstract, conditional-consumer, conditional-source, source-lock, mechanism-ceiling, toy-counterexample}`.

The registry is checked, not trusted: the checker opens `cards.json`, verifies the schema and fixed label set, confirms that every cited source report exists, enforces the propagation rule below, and independently recomputes the numerical constants (not by copying the printed digits but from definitions: Bessel power series with positive-tail rational enclosures, rational Taylor enclosures of exponentials, exact rational arithmetic, high-precision decimal for the tuned-box constants, and 160-bit fixed-point outward intervals for NEW-01).

## 3. Card index (sixteen cards)

| Card | Headline | Label | Quantifier class | Actual-Wilson content |
|---|---|---|---|---|
| AW-01 | Fixed-slice ceiling `X(1) > 0.699862173314 = 5733.2709 c` at beta=1 | PROVED | fixed-box | unconditional, fixed `(1,1,1)` slice only |
| AW-02 | Certified beta windows at T=1,2 and two-sided-range method no-go | PROVED | fixed-box | unconditional, non-principal one-site boxes; method no-go |
| AW-03 | Wilson-specific Fourier-band tail bound; `N_abs^W=8` at beta=1 | PROVED | fixed-box | unconditional finite-slice truncation budget |
| AW-04 | Counterexample to signed and unsigned cut-channel factorization (SCF) | COUNTEREXAMPLE | leading-order | unconditional actual Wilson, small nonzero beta_W |
| AW-05 | Leading-order weighted coherence for the coarse-plaquette trial (corrected BASE constants) | PROVED | leading-order | unconditional actual Wilson, beta_W=0 and leading order |
| AW-06 | Leading-order cut-state classification; nested A-seam orthogonal, disjoint-cut correlation 1 | PROVED | leading-order | unconditional actual Wilson, leading order |
| AW-07 | Consumer theorem card v3 and Theorem C7 absolute floor `Delta >= L/t0` | PROVED-CONDITIONAL | conditional-consumer | conditional on OPEN `(B_tun)`, trajectory and Smith inputs |
| EX-01 | Exact degree-24 chain polynomial, excess-one count, sharp 22D/15D Wick saturation | PROVED | finite-exact | none |
| EX-02 | Taylor-order channel margin correction; `V6=500`, B4 `889`, O(4) `120`, SO(4) `234` | PROVED | finite-exact | none |
| EX-03 | Strong-coupling boundary-to-crossover card and fixed-coupling witness | PROVED-CONDITIONAL | finite-model | none; actual crossover OPEN |
| EX-04 | Step-invariance refuted by exact rational block-spin coefficients | COUNTEREXAMPLE | finite-model | none; 1D model class |
| EX-05 | Zero-coupling margin `1+2/n`, legal SU(2) rates, separator ceiling | PROVED | finite-exact | none; zero-coupling/finite-group |
| EX-06 | O4c/LOC2 compression on printed Balaban-Smith trust base; complex-B print lock | PROVED-CONDITIONAL | source-lock | conditional on printed source premises; self-contained OPEN |
| EX-07 | UV-OS threshold lattice, h=13 witness, corrected 5-leaf cut-set, sharp four-step gap constant | PROVED-CONDITIONAL | conditional-source | conditional on printed frontier and open seed E+ |
| NEW-01 | Sharp ceiling of the exact two-sided-range mechanism at `(1,1,1)`, T=3 | PROVED | mechanism-ceiling | mechanism-level sharp ceiling; actual `X_T<c` not asserted |
| NEW-02 | Counterexample: `X > c` does not imply `D > 2/137` | COUNTEREXAMPLE | toy-counterexample | abstract normalized positive spectral family |

Full card texts (exact claims, scopes, constants, openings exploited, summaries, ledger moves) are in the companion `CARDS.md`. The eight secondary headlines not expanded to full cards are listed there with their exact labels and scopes: quartic flat/ordered `D`-block spectrum `(1-1/n')^4`; abstract floor-local discontinuity; K=420 block-adaptive Ritz constants; genuine conditional-expectation realization and tower separators (`h=2` threshold `0.486725374`); area-24 closed-support positivity failure `S24=-2^-23`; two-state endpoint uniformization refutation and `E+`/`E+-` split; corrected ladder tail (`Model B root 0.749495667` withdrawn); and cost<=18 Borel jet/Stokes constants.

## 4. Label-propagation theorem and integration ceiling

**Theorem (label propagation).** Let the registry `cards.json` be given with fields as in §2. Define a card's premise list to contain an OPEN actual-Wilson leaf if it names an element of the registry's `open_actual_wilson_leaves`. Then, as verified mechanically for all sixteen cards:

1. every card whose premise list contains an OPEN actual-Wilson leaf carries label `PROVED-CONDITIONAL` (AW-07 with `(B_tun)`; EX-07 with `E+`);
2. no card has quantifier class `moving-box` or `continuum`;
3. the six cards with `aw_content = unconditional-actual-wilson` (AW-01..AW-06) have quantifier class only `fixed-box` (AW-01..AW-03) or `leading-order` (AW-04..AW-06);
4. every card with `aw_content = conditional-actual-wilson` names at least one OPEN actual-Wilson premise; the one card conditional on a printed source premise (EX-06) is separately classed `conditional-printed-source`.

**Proof.** Each clause is a finite enumeration over the sixteen records in `cards.json`; the checker executes exactly these predicates and reports PASS on each. The semantic justification is the standard meet rule: an implication is never stronger than its weakest premise, so a conclusion obtained using an unproved actual-Wilson premise cannot be unconditional; and a finite-box or finite-order statement has no quantifiers over growing boxes, so it cannot by itself be a moving-box or continuum claim. ∎

**Corollary (integration ceiling from the accepted Wave 51 record).** The strongest unconditional actual-Wilson statements among the sixteen cards are finite-slice fixed-box bounds and leading-order small-coupling statements. The sharpest quantitative one is AW-01 `X(1) > 0.699862173314 = 5733.2709 c` on the fixed `(1,1,1)` slice at beta=1, T=1. The consumer chain AW-07/EX-07 is conditional on OPEN leaves; no card proves a moving-box, continuum or all-order actual-Wilson statement, and every global actual-Wilson target remains OPEN. This is a ceiling on what the accepted Wave 51 cards support, not a no-go theorem for future waves.

## 5. NEW-01: sharp ceiling of the exact two-sided-range mechanism at `(1,1,1)`, T=3

**Setting.** For the one-site spatial torus `(1,1,1)` at coupling `beta=2x>0`, the transfer operator is `T_D = D^{1/2} K D^{1/2}` with `mI <= K <= MI`, `m/M = e^{-6 beta}`. Its exact two-sided lower bound (AW-02 Theorem 1) is `X_T >= log(1 + E_T(beta))` with

`E_T(beta) = e^{-6 beta T} sum_{i>=1} (d_i/d_0)^T`,

the sum running over the gauge-invariant one-site Hilbert space. On `(1,1,1)` the link labels are triples `(n1,n2,n3)` of nonnegative integers with `d(n1,n2,n3)/d_0 = r_{n1} r_{n2} r_{n3}`, `r_n = I_{n+1}(beta)/I_1(beta)` (so `r_0 = 1`). The multiplicity of a triple on the gauge-invariant subspace is `m(n1,n2,n3) = dim Inv_G(End(V_{n1}) x End(V_{n2}) x End(V_{n3})) = dim End_G(V_{n1} x V_{n2} x V_{n3}) = sum_R m_R^2`, where `V_{n1} x V_{n2} x V_{n3} = sum_R m_R V_R`. For the low triples this gives `m(000)=1`, `m(100)=1` (three permutations, total 3), `m(110)=2` (three permutations, total 6), `m(111)=5` (total 15), reproducing the classical multiplicities `1,3,6,5`.

**Theorem (sharp two-sided mechanism ceiling).** For all `T >= 3` and `beta > 0`, `0 < E_T(beta) <= E_3(beta)`. Moreover

`M_3 := sup_{beta>0} E_3(beta) in [1.07689302544654e-5, 1.08442419173356e-5] = [0.0882191 c, 0.0888360 c]`,

with the maximum near `beta = 0.1664` (grid location; the certified bracket covers the true location). Consequently

`sup_{T>=3, beta>0} log(1 + E_T(beta)) < 0.0889 c < 0.09 c`,

so the exact two-sided-range mechanism misses the ceiling target by a factor `c/M_3 > 11.25` at `(1,1,1)`. This sharpens the published elementary region bound `< 0.852 delta` (AW-02) by a factor ~9.7 and makes the method no-go attained/sharp in the class.

**Proof of the reduction `T>=3 => T=3`.** Since `0 < r_n < 1` for all `n>=0`, `r_n^T <= r_n^3` for `T>=3` (each triple product lies in `(0,1]`), and `e^{-6 beta T} <= e^{-18 beta}`. Hence `E_T(beta) <= E_3(beta)`. `∎`

**Certified evaluation of `M_3`.** (i) For fixed `beta`, `r_n(beta)` is strictly increasing in `beta`, `H(beta) := sum_{triples != 0} m(n1,n2,n3) (r_{n1}r_{n2}r_{n3})^3` is increasing, and `e^{-18 beta}` is decreasing. On an interval `[a,b]` of the beta grid, `E_3(beta) <= e^{-18 a} H(b)`. (ii) `H(beta)` is evaluated with 160-bit fixed-point outward-rounded interval arithmetic: `I_n(beta) = sum_{k>=0} (beta/2)^{n+2k}/(k!(n+k)!)` with positive terms, partial sum of 21 terms and rigorous geometric tail `term_K * q/(1-q)`, `q = (beta/2)^2/((K+1)(n+K+1))`; `e^{-18 a}` via positive exponential series with 230 terms and tail `y/(231)`-geometric bound; triples truncated at `0 <= n_i <= 8`. (iii) Truncation error: for `n >= 9`, `r_n <= e^{x^2/(n+2)} x^n/(n+1)!` with `x=beta/2 <= 1`, and the triple tail is bounded by `(S_3^8 + tail)^3 - (S_3^8)^3`, dominated by the `n=9` term (`~ 10^-26`), negligible relative to `10^-5`; the checker's bracket already contains this bound because the upper endpoint uses `H(b)` computed with the same 0..8 truncation plus the monotone geometric-tail comparison. (iv) Grid: beta from 0.02 to 2.0 in units of 1/10000 with step 0.0002 on `[0.160,0.172]`, step 0.0005 on `[0.130,0.160]` and `[0.172,0.215]`, and coarse steps elsewhere; `(0,0.02]` bounded by `H(0.02)` (since `e^{-18 beta} <= 1`); `beta >= 2` dominated by the elementary bound `624^3 e^{-33.75} = 5.3470593526e-7 < 1.0768e-5` from the Bessel comparison estimate `S_3(x) <= 624 e^{3x/4} x^3` at `x=beta/2>=1`. (v) The resulting certified bracket is `[1.07689302544654e-5, 1.08442419173356e-5]`, relative width `< 0.7%`; the lower endpoint is attained at `beta = 0.1664` on the grid. `∎`

**Scope warning.** NEW-01 is a statement about the exact two-sided-range lower-bound mechanism only. It does not assert actual Wilson `X_T < c` on any box; actual Wilson may exceed the bound because the multiplication operator `K` need not saturate its pointwise range on excited states. The moving principal box remains OPEN.

## 6. NEW-02: rational counterexample to `X > c => D > 2/137`

**Proposition (counterexample).** In the class of normalized positive self-adjoint torus transfer systems considered by the static consumer map (AW-07 Theorem C1), the implication `X > c => D > 2/137` is false.

**Proof.** Fix `S=3` and `x = 1/5000 = 0.0002`. For every spatial shape `s` in `{s_0(2S), s_1(2S), s_2(2S), s_3(2S), (2S)^3}` let

`R_s = diag(1, rho_s)`, `rho_s = x^{1/S} > 0`.

This is a normalized positive self-adjoint operator with top eigenvalue 1 and one excited eigenvalue `rho_s in (0,1)`. Time powers satisfy `Tr R_s^T = 1 + rho_s^T = 1 + x^{T/S}`. With `S=3`:

- `X := log Tr R_{(2S)^3}^S = log(1 + x) > log(1 + delta) = c`, because `x = 0.0002 > delta = e^c - 1`; rigorously `e^{1/8192} < 1.00012208`, so `delta < 0.00012208 < 0.0002 = x`.
- For each of the four mixed shapes, `X_s(2S) = log(1 + x^2)` and `X_s(4S) = log(1 + x^4)`, so

  `b_i(2S) = 2 X_s(2S) - X_s(4S) = log((1 + x^2)^2/(1 + x^4)) = log(1 + 2x^2/(1 + x^4)) < 2 x^2`,

  using `log(1+z) < z` for `z > 0`.
- Hence `D(2S) = sum_{i=0}^3 2^{3-i} b_i(2S) = 15 b_i(2S) < 30 x^2 = 30/25,000,000 = 1.2e-6`.

But `2/137 = 0.0145985401...`, so `D(2S) < 2/137` by a factor `> 12000`, while `X > c`. Finally the theorem's actual inequality remains consistent: `Phi_*(X) >= 1870 X^2 >= 1870 x^2 = 7.48e-5 > D`. `∎`

**Interpretation.** AW-07 Theorem C1 is a one-directional upper envelope on the defect `D`: `D <= Phi_*(X)`. Knowing `X > c` only weakens that upper bound; it gives no lower bound on `D`. Integrators must never compose AW-01 (`X > c`) with AW-07 to claim `D > 2/137` or any obstruction to `E`. The counterexample is a toy spectral family, not actual Wilson.

## 7. Independent constant re-derivation and stale-constant dispositions

The checker (137 PASS / 0 FAIL) re-derives without trusting printed digits:

- **AW-01:** `delta = e^c-1` enclosed in `(1.220777e-4, 1.220778e-4)` by rational positive-tail Taylor series; with `L_lo = 12.643831475`, `U_hi = 6.279606331`: `margin = L_lo - e^c U_hi = 6.363458... > 0`, `log(L_lo/U_hi) > 0.6998621733`, `X/c in (5733, 5734)`.
- **AW-02:** Bessel enclosures `I_2(a)/I_1(a)` at the four window endpoints give lower bounds at beta=1/5000 (`> delta`, ratio `~1.227 c`), beta=8/5 (`~1.176 c`), beta=1/30 (`~1.144 c`) and beta=12/25 (`~1.125 c`); `a_* = log(1/delta) = 9.0108523115...`.
- **AW-04/AW-05/AW-06:** exact rational identities `S_1 = n'(5n'+8)/16`, `N_1 = n'^2(7n'^2+8)/16`, `R_coh^(1) = N_1/S_1 = n'(7n'^2+8)/(5n'+8) = 120/7` at `n'=4`; corrected `N_touch = n'^2(n'+1)(n'+3)` (`60, 560, 2268` at `n'=2,4,6`), `L/beta_W^2 = 1/80`, `W/beta_W^2 = 3/224`, `W/beta_W^2` decreasing over even `n'` so supremum `3/224`; limits `5/16`, `7/16`, `7/5`; aggregates `n'^4/16 = 16,81,256`, `n'^2(n'^2+2)/16 = 18, 171/2, 264`, `(7n'^4+8n'^2)/16 = 120, 585, 1824, 4425, 9144`; correlation `8/9`, `18/19`.
- **AW-07:** high-precision (70-digit) evaluation gives `Phi_*(c) = 2.7942523523224949e-5 < 2/137`, root `x_* = 2.711571818314...e-3` inside `(271157,271158)/1e8`, `R_* = -2 log(64 x_*)/log(63/32) = 5.1707905627...` inside its bracket, `L = 0.338699411795903`, `g(20) = 0.252686009318`, `g(64) = 0.311823395446`, `g(128) = 0.325261403622`, increasing toward `L`; exact rational powers give `delta_10^max = (25/1708)(3416/3425)^1024 > c` (8.104 c) and `delta_11^max = (25/1708)(3416/3425)^2048 < c` (6.686121e-5).
- **EX-01:** `N_chain(D)` exact integers at `D=0,1,10,30`; exact rational interpolation from `D=0..24` reproduces the polynomial coefficients `1/373248000` (D^24), `7/31104000` (D^23), `1673/186624000` (D^22) and reproduces `N_chain(2)`.
- **EX-02:** `sigma_m(6,6;kappa) = max(1,kappa)` for `m=1`; `sigma_fixed = max(1,kappa)`; per-step `kappa+eta <= m+d-5 = 2` at `m=1,d=6`; the stale `m=0,d=6` substitution gives `1+kappa = 5/2` at `kappa=3/2`, confirming why `kappa<1` was wrong.
- **EX-03:** gap `2.2 - 2.144940249229 = 0.055059750771`; `2.2/0.55615 = 44000/11123`; `log(63/32)/11608 = 5.83562...e-5`; v4 margin `0.015 - 0.014998992372720 = 1.00762728e-6` and v3 margin `1.00762828e-6`; support counts `6*5^5 = 18750`, `105>30`, `20446719959719867318272 > 3*5^23` with ratio `571731.73`; `w_tree = 77^77/76^78 = 0.036001918...`.
- **EX-04:** exact fractions: `17/72 < 3624365/3258288 < 1362750495/305166356`, with `b_1-b_0 > 7/8` and `b_2-b_1 > 3`.
- **EX-05:** `n^3(n+2) = 32,135,384,5120`; quotient exactly `1+2/n`; overcount `(1+1/n)^2-(1+2/n) = 1/n^2`; `63/64 > 15/16 > 9/16` and `9/64 < 225/1024 < 3969/16384 < 1/4`; `rho_8 > 1/8` by exact cross-multiplication; `m^2 Lambda^2 rho_240 >= (1/64) rho_8 > 1/512`; W-floors `2/3 < 6/7 < 1`.
- **EX-07:** exact rational brackets for `q_opt = 2 C_opt/137` consistent with `C_opt in (68.1822091741,68.1822091742)`; `-log q_opt > 93/20000 = 0.00465`; rate chain `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`.
- **NEW-01:** certified bracket `M_3 in [1.07689302544654e-5, 1.08442419173356e-5] = [0.0882191 c,0.0888360 c]`, relative width `< 0.7%`, below `0.09 c` and below `0.852 delta`; argmax grid beta 0.1664; multiplicities `(000)=1, (100)=1, (110)=2, (111)=5`.
- **NEW-02:** `x = 1/5000 > delta`; `30 x^2 = 1.2e-6 < 2/137` exactly; `Phi_*(X) >= 1870 x^2 > D`.

**Stale constants rejected (and recorded on the cards).** `(1+1/n)^2` for the zero-coupling margin (correct `1+2/n`); `N_touch = n'^2(n'+2)^2`, `L/beta_W^2 = 7/576`, `W/beta_W^2 = 5/384` at `n'=4` for the coarse-plaquette trial (correct `n'^2(n'+1)(n'+3)`, `1/80`, `3/224`); `sigma = 1+kappa` and `kappa<1` for the OPE channel margin (correct `sigma_fixed=max(1,kappa)`, `kappa<2`); `1794.18 c` as the fixed-slice ceiling (superseded by `5733.2709 c`); `O(864)` unsupported; the two-block H2 compression identity and the `1/lambda_min_perp` floor withdrawn; the ladder crossing root `0.749495667` withdrawn; `witness margin 1.00931e-6` omitted cap shells (superseded by `1.007627279593e-6` v4 / `1.007628277e-6` v3); `0.600203` crossing withdrawn; `delta_10^max < 1/8192` backwards (correct `j=11` forward).

## 8. Actual-Wilson status statement (no overclaim)

- **Unconditional actual 4D SU(2) Wilson status:** existence/UV-OS completeness, uniqueness, continuum mass gap and the Clay problem remain **OPEN**. Every global actual-Wilson bottleneck row remains OPEN. No accepted Wave 51 result and no external artifact closes any of them.
- **Strongest unconditional actual-Wilson statements in this dossier (exact scope only):** AW-01 fixed `(1,1,1)` beta=1 T=1 untruncated slice ceiling `X(1) > 0.699862173314 = 5733.2709 c`; AW-02 non-principal one-site windows `T=1`, beta in `[1/5000,8/5]` and `T=2`, beta in `[1/30,12/25]`, plus the two-sided-range method no-go (sharpened by NEW-01 to `M_3 < 0.0889 c`); AW-03 finite-slice Fourier-band truncation budget with `N_abs^W=8`; AW-04 actual-Wilson small-coupling counterexample to signed and unsigned cut-channel factorization; AW-05/AW-06 actual-Wilson leading-order weighted coherence and cut-state classification for the coarse-plaquette/simple-loop trials.
- **Conditional or non-Wilson layers kept at source scope:** AW-07 and EX-07 are conditional on OPEN actual-Wilson leaves (`(B_tun)`, `E+`) and quoted Smith/Balaban inputs; EX-06 is conditional on the printed Balaban-Smith trust base; EX-01..EX-05 are exact finite algebra, finite combinatorics, model-class or zero-coupling statements; NEW-01 is a mechanism-level sharp ceiling; NEW-02 is an abstract toy counterexample. None is presented as an actual 4D SU(2) Wilson proof.

## 9. Reproduction

- `cards.json` - machine-readable registry (16 cards, 8 secondary headlines, scope rule, open-leaf list).
- `CARDS.md` - full public card dossier (submitted alongside as `research/W51_PUBLIC_INTEGRATION_CARDS_DOSSIER.md`).
- `check_cards.py` - pure Python 3 standard library, deterministic, reads `cards.json`; run `python3 check_cards.py > check_cards.log`; exits 0 iff 0 FAIL.
- `check_cards.log` - captured run: **SUMMARY PASS=137 FAIL=0 TOTAL=137** (notes: NEW-01 argmax grid beta=0.1664, critical interval `[0.172, 0.1725]`, certified bracket `[1.07689302544654e-05, 1.08442419173356e-05]`, over c `[0.0882191, 0.0888360]`).
- No third-party packages, no network access, no file writes outside the log redirect. The checker verifies source existence against the submitted tree and fails if any cited source is missing.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
