# Integrator card - Nonlinear scalar Borel composition at `t=2`: no-cancellation theorem and corrected cost≤18 jet audit

- **Exact claims / labels:**
  - `PROVED` (exact formal Borel algebra, scalar analytic compositions): let `f(z)=f₀+f₁z+…` with `f₁≠0`, and suppose its Borel transform has leading `t=2` log singularity `B f(t) ~ C uʳ log u` (`u=1−t/2`, `C≠0`, `r≥0`, or more generally the first nonzero log term has this form). Let `Φ` be analytic and nonconstant at `f₀`, with first nonzero Taylor coefficient at order `m` (`Φ^{(m)}(f₀)≠0`, lower derivatives vanish). Then
    `B(Φ(f))(t)` has leading singularity `Q_{r+m−1} u^{r+m−1} log u` with
    `Q_{r+m−1} = (−1)^{m−1} 2^{m−1} r! Φ^{(m)}(f₀) C f₁^{m−1} / ((m−1)! (r+m−1)!) ≠ 0`.
    Equivalently, if `Q_j` denotes the `π`-scaled coefficient (`Q_0 = πC`), the `π`-scaled formula is the same with `C` replaced by `Q_0`. Hence no nonconstant analytic scalar composition cancels or moves the `t=2` leading log; finite-order cancellation `Q_0=…=Q_N=0` (for `N≥r`) forces `Φ` to have a zero of order `> N−r+1` at `f₀`, i.e. `Φ^{(j)}(f₀)=0` for `1≤j≤N−r+1`. In particular a nonconstant polynomial `Φ` cannot cancel all orders.
  - `PROVED` (exact rational power/composition certificates): the theorem's coefficient formula was verified against an independent exact `Fraction` Borel-log product-rule engine for all `r∈{0,1,2}`, `m=1..6`, and for analytic `Φ` whose first nonzero Taylor order is `m`, with zero failures (`checks.py` → `checks.log`, 66 PASS / 0 FAIL).
  - `PROVED` (independent corrected cost≤18 audit): summing the boundary-support monomials through area 18, the nine missing even-spin monomial sums, and the 397 cost-18 new-even-spin orbits from the seed tables reproduces exactly `Q_0=−38,000,400`, `Q_1=−1,831,151,992`, `Q_2=−21,234,143,413`, `G_0=1,124,746`, `G_1=−29,498,956`; all three `Q` values are strictly negative (no finite linear cancellation through `u² log u`).
  - `PROVED` (exact nonlinear jet constants on the corrected cost≤18 series): for `Φ(G)=log(1+G)`, `G/(1+G)`, `2G/(1+G)²`, the leading `π`-scaled coefficients are `−38000400/1124747`, `−38000400/1265055814009`, and `+85481519796000/1422867731639180723`, respectively, using `m=1`. For the order-2 and order-3 probes `Φ(G)=(G−G₀)^2` and `(G−G₀)^3`, the leading coefficients are `Q_1=−4,483,888,510,329,600` and `Q_2=−198,405,044,812,677,623,846,400`, both nonzero and matching the theorem and the exact engine.
  - `OPEN` (scope): the result is a statement about scalar analytic composition of a formal power series whose Borel transform has a `t=2` log singularity. It does **not** decide multivariable or operator-valued H2 compositions/convolutions, legal-torus membership `2∈V_crit(L)`, all-order resummation, or any actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/continuum/mass-gap statement. All actual-Wilson targets remain `OPEN`.
- **Scope:** finite exact formal Borel algebra and exact rational checking; no continuum, actual-Wilson, or mass-gap theorem is claimed. Toy/finite/formal results are not lifted to 4D Wilson.
- **Constants:** corrected cost≤18 linear jet `Q=(−38000400, −1831151992, −21234143413)` (`Q_N=πA_N` for `u^N log u`), `G_0=1124746`, `G_1=−29498956`; nonlinear `m=1` descendants above; `(G−G₀)^2: Q_1=−4483888510329600`; `(G−G₀)^3: Q_2=−198405044812677623846400`; leading singular order generally `r+m−1`.
- **Files:** `checks.py` (pure Python 3 stdlib; exact `Fraction` jet engine, theorem checks, seed-table audit, corruption suite), `checks.log` (`66 PASS / 0 FAIL`), `REPORT.md` (this report).
- **One-line public summary:** An exact no-cancellation theorem shows every nonconstant analytic scalar composition preserves a `t=2` Borel log singularity (shifted to order `r+m−1`), and the corrected cost≤18 nonlinear jet constants are certified exactly.
- **Opening exploited:** the seed composition rule had only first-order terms and left the nonlinear convolution/zero-accumulation leaf at `t=2` `OPEN`; the corrected cost≤18 linear jet (`Q_0..Q_2`, `G_0,G_1`) had been assembled but not interrogated at higher composition order or independently re-audited with nonlinear coefficients.
- **Ledger item moved:** campaign item `C17-L7` nonlinear scalar composition leaf moves from `OPEN` to `PROVED` no-go for scalar analytic compositions (formal Borel algebra), with `C17-L2` receiving an exact independent audit of the corrected cost≤18 linear jet and exact nonlinear composition constants; the full `C17-L7` actual-Wilson target and multivariable/operator leaves remain `OPEN`.

---

# 1. Setting and conventions

Let `z=1/β`, `u=1−t/2`, and for a formal power series `f(z)=Σ_{n≥0} f_n z^n` write its Borel transform as `B f(t)=Σ f_n t^n/n!`. The `t=2` log-jet is written

`B f(t) = analytic + Σ_{N≥0} A_N u^N log u + o(u^N log u)`,

and we use the `π`-scaled rational numerators `Q_N = π A_N`. For a single factor `ρ_{n/2}=(n+1)S_{n+1}/S_1`, the seed closed formulas give

`d=n+1`, `a₁=−2d·j(j+1)` (`j=n/2`), `Q_0(ρ_{n/2})=−2d` if `n` is odd and `0` if `n` is even, `Q_1(ρ_{n/2})=3d` if `n` is odd and `−2dn(n+2)` if `n` is even.

The all-order product rule used by the exact engine (from the standard convolution formula `B(fg)=d/dt(Bf * Bg)`) is

`Q_N^{fg} = (1/N!) Σ_{n+m=N} (−1)^m 2^m n! (Q_n^f f_m + Q_n^g g_m)`,

with `f_m=[z^m]f`, `g_m=[z^m]g`. Setting `N=0,1` recovers the seed closed composition and first-subseries formulas.

# 2. Theorem: nonlinear scalar composition cannot cancel or move the `t=2` log

**Lemma 1 (powers of a zero-constant series).** Let `h(z)=a z+O(z²)` with `a≠0`, and suppose `B h(t) ~ C u^r log u` near `t=2` with `C≠0`, `r∈Z_{≥0}` (the remaining terms are analytic or have strictly higher log order). Then for every `m≥1`,

`B(h^m)(t) ~ A_{m,r} C u^{r+m−1} log u`,

where

`A_{m,r} = (−1)^{m−1} m 2^{m−1} r! a^{m−1} / (r+m−1)!`.

*Proof.* For integer `R≥0`, the exact coefficient identity `[x^n](1−x)^R log(1−x) = (−1)^{R+1} R!/[n(n−1)…(n−R)]` for `n>R` (and asymptotic `(−1)^{R+1} R!/n^{R+1}`) gives, with `t=2x`,

`h_n/n! = [t^n]B h(t) ~ C(−1)^{r+1} r!/(2^n n^{r+1})`,

so `h_n ~ C(−1)^{r+1} r! n!/(2^n n^{r+1})`. For `h^m`, the coefficient is

`[z^n]h^m = Σ_{n₁+…+n_m=n, n_i≥1} ∏ h_{n_i}`.

Writing `h_n` in factorial form, the summands with one index `n−m+1` and the other `m−1` indices equal to `1` dominate: each contributes `a^{m−1} h_{n−m+1}`, and there are `m` choices for the large index; any configuration with two indices growing has ratio `O(1/binom(n−1, k−1))` (exponentially smaller), and configurations with a fixed index `k≥2` are polynomially smaller. Thus

`[z^n]h^m/n! ~ m a^{m−1} h_{n−m+1}/n! ~ m a^{m−1} C(−1)^{r+1} r! 2^{m−1}/[2^n n^{r+m}]`.

Comparing with `[t^n]u^{r+m−1} log u ~ (−1)^{r+m}(r+m−1)!/[2^n n^{r+m}]` gives the stated coefficient. ∎

**Theorem 2 (nonlinear scalar composition no-cancellation).** Let `f=f₀+h` with `h(0)=0`, `h′(0)=f₁≠0`, and suppose `B h(t) ~ C u^r log u` with `C≠0`, `r≥0`. Let `Φ` be analytic at `f₀` and nonconstant, and let `m≥1` be the first order with `Φ^{(m)}(f₀)≠0`. Then

`B(Φ(f))(t)` has leading `t=2` singularity `Q_{r+m−1}^{Φ} u^{r+m−1} log u`, where

`Q_{r+m−1}^{Φ} = (−1)^{m−1} 2^{m−1} r! Φ^{(m)}(f₀) C f₁^{m−1} / ((m−1)! (r+m−1)!) ≠ 0`.

In `π`-scaled notation replace `C` by `Q_0=πC`.

*Proof.* Expand `Φ(f₀+h)=Φ(f₀)+Σ_{k≥m} φ_k h^k`, with `φ_m=Φ^{(m)}(f₀)/m!≠0`. By Lemma 1, the `k`-th term has leading exponent `r+k−1` and coefficient `φ_k A_{k,r} C`; these exponents strictly increase with `k`, so the `k=m` term dominates and its coefficient is `φ_m A_{m,r} C`, which equals the displayed formula after inserting `φ_m` and `A_{m,r}`. All coefficients are nonzero because `Φ^{(m)}(f₀), C, f₁` are nonzero. ∎

**Corollary 3 (finite-order cancellation criterion).** With the hypotheses of Theorem 2, the coefficients `Q_j^{Φ}` vanish for all `j<r+m−1` and `Q_{r+m−1}^{Φ}≠0`. Consequently, for `N≥r`, if `Q_0^{Φ}=…=Q_N^{Φ}=0`, then necessarily `r+m−1>N`, i.e. `m>N−r+1`, so `Φ^{(j)}(f₀)=0` for every `1≤j≤N−r+1`. In particular a nonconstant polynomial `Φ` cannot cancel all orders, and finite-order cancellation is possible only by choosing `Φ` with a zero at `f₀` of order greater than `N−r+1`.

**Scope remark.** If the first nonzero log term is an integer-spin `u^1 log u` (`C=Q_0=0`, `r=1`), the same theorem applies with `r=1`. The theorem is a scalar formal-Borel statement; it does not address multivariable or operator-valued convolutions or the actual H2 pushforward.

# 3. Exact engine certificate

`checks.py` implements the exact product-rule jet engine in `fractions.Fraction` (no floating-point input). It checks:

1. **Power lemma:** for `r=0,1,2`, `C∈{−7/3,5/4}`, `a=−3`, and `m=1..6`, the engine's `Q_{r+m−1}(h^m)` equals `A_{m,r} C a^{m−1}` exactly and all lower `Q_j` vanish (`36` checks).
2. **Composition:** for analytic `Φ` with first nonzero Taylor coefficient `φ_m` at order `m=1..6` (two distinct `φ_m` shapes, higher coefficients nonzero), the engine's leading `Q_{r+m−1}` equals `φ_m A_{m,r} C` and all lower coefficients vanish (`12` checks).
3. **Finite-order criterion:** for `m=1..6`, the first `m−1` coefficients vanish and `Q_{m−1}≠0` (`6` checks).
4. **Inherited cost≤18 audit:** rebuilding the corrected series from the seed monomial tables gives `Q_0..Q_2` and `G_0,G_1` exactly equal to the corrected full cost≤18 constants of the seed audit, with all `Q` negative (`5` checks, including the seed-table counts 397 orbits / 20,672 supports and the nine missing monomials).
5. **Nonlinear constants on the corrected `G`:** exact agreement with the `m=1` descendant values and with the exact engine for the order-2 and order-3 probes (`5` checks).
6. **Corruption controls:** dropping missing monomials, wrong combinatorial factors/signs in the theorem formula, and `C=0` mutations are all rejected (`0` escapes across `10` mutations).

Result: `66 PASS / 0 FAIL`.

# 4. Exact corrected cost≤18 audit and nonlinear constants

The boundary-support monomials through area 18 (areas 4,8,10,12,14,16, mixed A/B, area 18) plus the nine missing even-spin monomial sums plus the 397 cost-18 new-even-spin orbits from the seed CSV sum to

`Q_0 = −38,000,400`, `Q_1 = −1,831,151,992`, `Q_2 = −21,234,143,413`,
`G_0 = 1,124,746`, `G_1 = −29,498,956`.

The seed cost-18 CSV check reproduces 397 orbits / 20,672 supports and monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512`; the nine missing sums total `Q_0=−2,104,704`; all match the seed corrected audit.

For the corrected `G`, `r=0`, `Q_0=−38,000,400`, `G_1=−29,498,956`, so Theorem 2 gives:

- `log(1+G)` (`m=1`, `Φ′(G₀)=1/(1+G₀)`): `Q_0^{Φ} = −38000400/1124747`;
- `G/(1+G)` (`m=1`): `Q_0^{Φ} = −38000400/1265055814009`;
- `2G/(1+G)^2` (`m=1`): `Q_0^{Φ} = +85481519796000/1422867731639180723`;
- `(G−G₀)^2` (`m=2`, `Φ″=2`): `Q_1^{Φ} = −4 Q_0 G_1 = −4,483,888,510,329,600`;
- `(G−G₀)^3` (`m=3`, `Φ‴=6`): `Q_2^{Φ} = +6 Q_0 G_1^2 = −198,405,044,812,677,623,846,400`.

All are nonzero; no scalar nonconstant analytic composition cancels the `t=2` log.

# 5. Opening → result → ledger change

- **Opening exploited:** the seed composition analysis stopped at the first two terms and explicitly listed the nonlinear convolution/zero-accumulation leaf `(C2*)` at `t=2` as `OPEN`; the corrected cost≤18 linear jet had not been audited through nonlinear compositions or higher orders.
- **Result:** Theorem 2 proves a general exact no-cancellation statement for all nonconstant analytic scalar `Φ`, with explicit nonzero leading coefficient at shifted order `r+m−1`; Corollary 3 gives the exact finite-order cancellation obstruction. The corrected cost≤18 constants were independently re-audited exactly, and exact nonlinear jet constants were computed for named `Φ` and probes.
- **Ledger change:** `C17-L7` nonlinear scalar composition leaf changes from `OPEN` to `PROVED` no-go in the formal scalar Borel algebra; `C17-L2` receives an independent exact audit of `Q_0..Q_2`, `G_0,G_1` and new nonlinear constants. The global `C17-L7` target (actual-Wilson H2/O4c/mass-gap routeI), multivariable/operator compositions, legal-torus membership, all-order resummation, and all 4D Wilson statements remain `OPEN`.

# 6. Reproducibility and files

- `checks.py` - pure Python 3 stdlib; run `python3 checks.py > checks.log 2>&1`.
- `checks.log` - `SUMMARY PASS=66 FAIL=0`.
- `REPORT.md` - this report.
- Seed data read-only: the cost-18 amplitude CSV and missing-monomial-sum JSON listed in `CLAIM.md`; no sibling code imported, no network, no shared-file edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
