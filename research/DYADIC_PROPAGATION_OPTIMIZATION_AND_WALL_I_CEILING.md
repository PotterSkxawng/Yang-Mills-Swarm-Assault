# Optimal Dyadic Propagation Constant and a Ceiling on Relaxing the Wall-I Seed Threshold

**Theme:** principal · Wave report · Exact optimization and method no-go for the Smith dyadic doubling engine on the route to a 4D SU(2) Wilson mass gap

## 1. Result summary

The Wall-I route to a 4D SU(2) Wilson mass gap consumes a single open finite-volume defect leaf: there exist an admissible physical side `ℓ0` and `K` such that `D_N(h;ℓ0) := 16 log Z_N(ℓ0) − log Z_N(2ℓ0) ≤ 2/137` for all `N≥K`. Smith's dyadic doubling lemma propagates this seed through the recurrence `δ_{j+1} ≤ C δ_j²` with contraction constant `C_* = 1708/25` and margin `q = C_*·(2/137) = 3416/3425 < 1`, giving the conditional gap floor `m_{ℓ0} ≥ ℓ0^{-1} log(3425/3416) ≈ 0.00263120/ℓ0`.

We exactly optimize the contraction constant inside Smith's one-direction quadratic-squaring induction architecture and prove a sharp ceiling on the most natural attempt to weaken the open leaf by raising the seed threshold.

1. **Exact class optimum at the fixed threshold `2/137`.** Using the sharp squaring function `η(v) = −log(1−(e^v−1)²/2)` and the equality recursion `b_0=1`, `c_k = η(b_k s)/s²`, `b_{k+1}=2b_k+c_k s`, `C_opt(s)=8c_0+4c_1+2c_2+c_3`, we certify
   `68.0041806112… < C_opt(2/137) < 68.0041806968…`,
   `q_opt = (2/137) C_opt = 0.9927617619… < 1241/1250 = 0.9928`,
   and the rigorous lower bound `log(1/q_opt) > 0.0072645611458… > 0.007264`.
   Under the unchanged open hypothesis `D_N ≤ 2/137`, the conditional gap floor therefore improves to
   `gap ≥ ℓ0^{-1} log(1/q_opt) > 0.007264/ℓ0` (clean rational corollary `> 0.0072/ℓ0`),
   a factor `2.7609352763…` improvement over Smith's stated `0.00263120/ℓ0`. A previously quoted rational sharpening `C_new = 426149/6250 = 68.18384`, giving `gap > 23/5000 = 0.0046/ℓ0`, is valid but strictly suboptimal.
2. **Sharp method ceiling on relaxing the open seed threshold.** In Smith's induction class every admissible choice satisfies `C_opt(s) > 60` for all `s>0`, so a positive uniform margin `q<1` forces `s < 1/60 = 0.0166667…`, only `+14.2%` above `2/137`. The exact optimum in the class is the unique root of `s C_opt(s)=1`, certified by exact rational arithmetic in
   `1469/100000 < s_opt < 14693/1000000` (`s_opt = 0.0146922681243…`), only `+0.6420%` above `2/137`.
   Keeping Smith's margin `q ≤ 3416/3425` allows at most `s_keep` with `1465/100000 < s_keep < 1466/100000` (`s_keep = 0.0146582604568…`, `+0.4091%`).
   Therefore re-optimizing constants in this propagation engine cannot close or substantially weaken the open Wall-I leaf.

All statements are exact algebra and certified rational arithmetic inside the stated induction architecture. **No actual 4D SU(2) Wilson theorem is proved: the Wall-I defect bound `E`, the split-inequality gate `(H2)_diag`, constructive existence, the mass gap and the Clay problem remain open.**

## 2. Setup and proof

### 2.1 Smith's dyadic doubling engine

On the exact-shooting SU(2) Wilson sequence at spacing `a_N`, physical side `ℓ0`, and dyadic sides `2^j ℓ0`, let `δ_j = D_N(h; 2^jℓ0)`. Smith's Lemma 10.75 states: if `δ_0 ≤ s` and `C` is a valid contraction constant, then `δ_{j+1} ≤ C δ_j²`; when `q := Cδ_0 < 1`, induction gives `0 < δ_j ≤ C^{-1} q^{2^j}` and Proposition 10.76 gives `gap(H_{T^{(j)}}) ≥ ℓ0^{-1} log(1/q)`. Smith's rational constants are `s_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425`.

### 2.2 Sharp squaring function

For finitely many nonnegative `x_i`, with `Ξ_l = Σ x_i^l` and `p` satisfying `e^p = Ξ_1²/Ξ_2`, the algebraic identity `2Ξ_4 − Ξ_2² − 2Ξ_1²Ξ_2 + Ξ_1⁴ ≥ 0` (adjoining a nonnegative `x` changes it by `4x(Ξ_1+x)(Ξ_1²−Ξ_2) ≥ 0`) yields

`p_μ(v+e_μ) ≤ η(p_μ(v))`,   `η(v) := −log(1 − (e^v−1)²/2)`,   `0 ≤ v < log(1+√2)`.

This is the exact Step-2 squaring bound and dominates Smith's rational majorant.

### 2.3 Exact optimum inside the induction class

Smith's Step-5 contraction uses only `b_0 ≥ 1`, `c_k ≥ sup_{0<δ≤s} η(b_k δ)/δ²`, `b_{k+1} ≥ 2b_k + s c_k`, and `C = 8c_0+4c_1+2c_2+c_3`. Since `η(v)=Σ_{n≥1} a_n v^n` with all `a_n ≥ 0`, the ratio `η(v)/v²` is increasing. Hence the componentwise minimal admissible choice is the equality recursion

`b_0 = 1`,   `c_k(s) = η(b_k(s) s)/s²` (`k=0,1,2,3`),   `b_{k+1}(s) = 2 b_k(s) + s c_k(s)` (`k=0,1,2`),   `C_opt(s) = 8 c_0 + 4 c_1 + 2 c_2 + c_3`.

Every other admissible tuple satisfies `b_k ≥ b_k(s)` and `c_k ≥ c_k(s)`, so `C ≥ C_opt(s)`. This proves optimality inside the induction class without restriction on the rational majorant. If `δ_0 ≤ s` and `s C_opt(s) < 1`, the doubling and gap conclusions hold with `C_opt(s)` and `q ≤ s C_opt(s)`.

### 2.4 The `s < 1/60` method ceiling

Because `e^v−1 ≥ v` and `−log(1−t) ≥ t`, we have `η(v) ≥ v²/2`. Hence `c_k(s) ≥ b_k²/2`; from `b_0=1` and `b_{k+1} ≥ 2b_k` we get `b_k ≥ 2^k` and `c_k ≥ 2^{2k−1}`. Therefore

`C_opt(s) ≥ 8·(1/2) + 4·2 + 2·8 + 32 = 60`, strictly for every `s>0`.

Thus `q = s C_opt(s) > 60s`, and `q<1` forces `s < 1/60 = 0.0166666…`. This ceiling holds for every one-direction quadratic-squaring bound in the architecture, independent of any choice of `b_k, c_k`.

### 2.5 Certified values

Rational enclosures for `η`, obtained by truncating its positive series in the stated direction, were propagated with exact `Fraction` floor/ceil arithmetic:

- lower bound on `η(u)`: `e^u−1 ≥ Σ_{n=1}^6 u^n/n!` and `−log(1−t) ≥ Σ_{n=1}^4 t^n/n`;
- upper bound on `η(u)`: `(e^u−1)/u ≤ Σ_{n=0}^5 u^n/(n+1)! + u^6/(7!(1−u/8))` and `−log(1−t) ≤ t+t²/2+t³/3+t⁴/(4(1−t))`.

At `s = 2/137` this gives the certified brackets

`68.0041806112… < C_opt(2/137) < 68.0041806968…`,
`0.9927617607… < q_opt < 0.9927617619…`.

In particular `q_opt < 1241/1250`, so `1−q_opt > 9/1250 = 0.0072`. Evaluating the exact rational lower bound `2 atanh((1−q_hi)/(1+q_hi))` at the upper bracket `q_hi` gives `log(1/q_opt) > 0.0072645611458… > 0.007264 > 23/5000`.

For the threshold boundary `s C_opt(s)=1`:

- **Lower bracket `1469/100000`:** explicit rational constants `(b_0,b_1,b_2,b_3) = (1, 2.00746, 4.04542, 8.21858)` and `(c_0,c_1,c_2,c_3) = (0.507437, 2.07587, 8.69445, 38.3106)` satisfy all seven induction inequalities in exact rational arithmetic; `C_0 = 8c_0+4c_1+2c_2+c_3 = 17015619/250000 = 68.062476`, and `s_0 C_0 = 24995944311/25000000000 = 0.99983777244 < 1`. Hence `s_opt > 1469/100000`.
- **Upper bracket `14693/1000000`:** the exact rational lower recursion gives `C_lower > 68` and `hi·C_lower(hi) > 1`; hence no admissible constants work at `hi`, so `s_opt < 14693/1000000`.

The high-precision display value is `s_opt = 0.014692268124327772…` (`+0.64203665%` over `2/137`). On the constant-margin slice `s C_opt(s)=3416/3425`, exact lower/upper recursion proves `1465/100000 < s_keep < 1466/100000` (`s_keep = 0.0146582604568…`, `+0.409084%`).

## 3. Theorem cards

**Card A - method ceiling (proved).** Inside Smith's one-direction quadratic-squaring induction architecture: (i) `C_opt(s) > 60` for every `s>0`, so the positive-gap threshold satisfies `s<1/60`; (ii) the exact optimum is `s_opt ∈ (1469/100000, 14693/1000000)` (`+0.6420%` over `2/137`); (iii) preserving Smith's margin `q ≤ 3416/3425` allows at most `s_keep ∈ (1465/100000, 1466/100000)` (`+0.4091%`). Constant optimization in this engine cannot close or substantially weaken the open Wall-I defect leaf. This is a method-class obstruction, not a statement that `2/137` is sharp for Wilson.

**Card B - improved conditional gap floor (proved exact arithmetic).** Assume the open Wall-I leaf `D_N(h;ℓ0) ≤ 2/137` for all `N≥K` at admissible `ℓ0`. Then `C_opt(2/137) ∈ (68.0041806112, 68.0041806968)`, `q ≤ q_opt < 1241/1250 < 1`, `δ_j ≤ C_opt^{-1} q_opt^{2^j}` for all `j≥0`, and the conditional gap floor is

`gap(H_{T^{(j)}}) ≥ ℓ0^{-1} log(1/q) ≥ ℓ0^{-1} log(1/q_opt) > 0.0072645611458/ℓ0 > 0.007264/ℓ0`

(clean rational corollary `> 0.0072/ℓ0`), a factor `2.7609352763…` over Smith's stated `0.0026311958…/ℓ0`. The trace prefactor changes only from `2/C_* = 0.0292740…` to `2/C_opt = 0.0294100…` (`+0.46%`).

**Card C - threshold-margin tradeoff (proved).** With `s_keep ∈ (0.01465, 0.01466)` (`0.0146582604568…`), `s_keep C_opt(s_keep) = 3416/3425`, so the seed threshold rises `+0.4091%` while the `log(1/q)` floor stays exactly `0.0026311958…/ℓ0`. At `s_opt` the threshold rises `+0.6420%` but the `log(1/q)` worst-case floor degenerates to `0`.

**Supersession (not an erratum).** An earlier internal sharpening `C_new = 426149/6250 = 68.18384` and its consequence `1−q_new = 1976/428125 > 23/5000` are arithmetically correct (`q_new = 426149/428125`), but strictly suboptimal: `C_opt(2/137) < C_opt^{upper} < 68.0043 < C_new`, `q_opt < 1241/1250 < q_new`, and the certified floor `>0.007264/ℓ0` improves `23/5000 = 0.0046/ℓ0` by a factor `>1.579`.

## 4. Reproducibility

The accompanying pure-Python-3 standard-library script (`dyadic_propagation_opt_checks.py`, also catalogued as `checks.py`; deterministic, no file reads, no network) writes `checks.log` and reports **39 PASS / 0 FAIL**. It certifies: Smith's baseline constants (`C_*=1708/25`, `q_max=3416/3425`, all seven rational inequalities exact); rational `η` enclosures; `68 < C_opt(2/137) < 68.0043`; `0.9927 < q_opt < 1241/1250`; `1−q_opt > 0.0072`; `log(1/q_opt) > 0.007264` via exact `atanh` rational lower bound; the explicit rational threshold certificate at `1469/100000`; the upper threshold certificate at `14693/1000000`; the `s_keep` bracket; the comparison `C_opt < C_new`; the `s=1/60` ceiling check; and six deliberately false assertions that the checker must reject.

Run:

```
python3 dyadic_propagation_opt_checks.py
```

(or `python3 checks.py` in the source directory). Everything is exact `Fraction` arithmetic except clearly marked 90-digit `Decimal` display values, which are not used as proof premises.

## 5. Scope, credits, and limits

- **Scope.** Exact algebra, exact rational/interval certificates, and optimization inside the named Smith Lemma 10.75 induction architecture. `s_opt` is transcendental (nested `exp`/`log`) and is characterized by `s C_opt(s)=1`. Sharpness of `2/137` for actual Wilson `E` is not claimed.
- **Open leaves.** Actual 4D SU(2) Wilson `E` (Wall-I defect bound), `(H2)_diag`, `BP_loc`, constructive existence, the mass gap, and the Clay problem remain **OPEN**. No toy, finite-model, or conditional result is presented as an actual-Wilson theorem.
- **Credits.** Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 Nov 2026, Zenodo 24094978; CC-BY-4.0), quoted via internal seed reports, for Lemma 10.75, Proposition 10.76 and the constants `C_*=1708/25`, `2/137`. Internal prior threshold-optimization notes and independent consumer-bridge certificates are credited as read-only inputs; no external file or unlicensed material was copied, and no network was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
