# Exact E-handoff frontier for the Balaban-Smith fixed-box seed: contraction lemma, sharp one-cutoff split, and two-box comparison

## Summary card

- **Exact claims and labels:**
  1. **Sharp Defect-Contraction Lemma:** if `|D_N − D_K| ≤ δ` for all `N ≥ K`, then `sup_{N≥K} |D_N| ≤ |D_K| + δ`, attained; the inference `∀N |D_N| ≤ s` holds for all sequences obeying the bound iff `|D_K| + δ ≤ s`. One-sided variant: `D_N − D_K ≤ δ ⇒ sup_N D_N ≤ D_K + δ`. **`PROVED`**.
  2. **Smith fixed-box split reconciled:** Smith's Prop. 3.32(d) gives `|D_N(h;S) − D_K(h;S)| ≤ C_B(S,h)e^{−dK}` with `C_B = 16ℓ_{S,h}^{−1}C_S + ℓ_{2S,h}^{−1}C_{2S}`. The exact one-cutoff two-sided frontier is `|D_K(h;S)| + C_B(S,h)e^{−dK} ≤ 2/137`; the printed pair `D_K ≤ 3/274`, `C_B e^{−dK} ≤ 1/274` satisfies `3/274 + 1/274 = 4/274 = 2/137` with equality and is a sharp frontier point. Any split `a + b = 2/137` is sharp. **`PROVED`**.
  3. **Two-box `17ε` versus direct contraction:** from `D_N − D_K = 16ρ_{N,K}(S) − ρ_{N,K}(2S)`, the two-box premise `|ρ(S)|,|ρ(2S)| ≤ ε` gives the sharp bound `|D_N − D_K| ≤ 17ε` (attained at `(ε,−ε)` in an explicit abstract canonical positive-partition family). The two-box handoff therefore has exact ceiling `|D_K| + 17ε ≤ 2/137` (`ε ≤ 2/2329` at `D_K = 0`; `ε ≤ 1/4658` at `|D_K| = 3/274`). Using only a uniform two-box bound `ε = C_B e^{−dK}` loses exactly the factor `17` relative to Smith's direct weighted bound. **`PROVED`** / **`PROVED-CONDITIONAL`** consumer cards.
  4. **Exact minimal Card E-1 cutoff:** under `|ρ_{N,K}(S)| ≤ C_p^D S^p L^{−γK}` and two-sided `|D_∞(ℓ_0)| < 2/137`, with `ε_0 = 2/137 − |D_∞(ℓ_0)| > 0`, the exact minimal integer cutoff is `K_0^* = max(1, ⌈(1/γ) log_L(C_p^D ℓ_0^p / ε_0)⌉)`. The certified instance `C=1, ℓ_0=1, p=1, ε_0=1/137, L=2, γ=19/10` has `K_0^* = 4`, certified by `2^{57} < 137^{10} ≤ 2^{76}`; the ceiling is sharp in the abstract rate class. **`PROVED`** / **`PROVED-CONDITIONAL`**.
  5. **One-sided literal split counterexample (abstract class) and Wilson positivity collapse:** the family `log Z_r(S) ≡ −1/15` has `ρ ≡ 0`, all rate bounds with zero constants, `|D_N − D_K| = 0 ≤ C_B e^{−dK}`, `D_K = −1 ≤ 3/274`, `D_N = −1 ≤ 2/137`, yet `|D_N| = 1 > 2/137`; the exact threshold is `c < −2/2055` (`D = 15c`). In actual Wilson the defect is strictly positive (`D_N(h;S) > 0`, Smith Lemma 10.75), so one-sided and two-sided seed forms coincide and Smith Prop. 10.76 is not refuted in its Wilson scope. **`COUNTEREXAMPLE`** abstract / **`PROVED`** Wilson scope.
  6. **Actual 4D SU(2) Wilson existence, UV-OS transfer, continuum measure, seed `E`, mass gap and the Clay problem:** **`OPEN`**.
- **Scope:** exact algebra and conditional consumer contract for the fixed-box defect/seed handoff, source-locked against Smith's TeX snapshot (Zenodo 24094979, CC-BY-4.0), plus an abstract positive-partition counterexample. No actual-Wilson estimate or continuum measure is proved here.
- **Constants:** `2/137 = 4/274`; `3/274 + 1/274 = 2/137`; `17`; `(2/137)/17 = 2/2329`; `(2/137 − 3/274)/17 = 1/4658`; `17/4658 = 1/274`; `2/137 − 17/4097 = 5865/561289 > 0`; `2/2055 = 2/(15·137)`; `15·(2/2055) = 2/137`; `2^{57} < 137^{10} ≤ 2^{76}`, `K_0^* = 4`; rational-rate `K^* = 7` for `ε = 1/100`.
- **One-line summary:** Exact sharp frontier for the defect-to-seed handoff, reconciling Smith's one-cutoff split and two-box `17ε` handoff with the corrected two-sided `E` contract, plus a certified abstract counterexample to the literal one-sided form.

---

## 1. Opening, definitions, and source locks

The earlier consumer contract defines the fixed-box seed in two-sided form `E: ∃ℓ_0,K_0 ∀N≥K_0 |D_N(ℓ_0)| ≤ 2/137` and proves: (E-1) from a two-sided continuum bound `|D_∞(ℓ_0)| < 2/137` plus a defect rate `(R_p^D)`; (E-2) from two-box responses `|ρ_{N,K_0}(ℓ_0)|,|ρ_{N,K_0}(2ℓ_0)| ≤ ε` the bound `|D_N| ≤ |D_{K_0}| + 17ε`; and a counterexample `log Z_r ≡ −1/15` against a one-sided continuum form. Smith's text states the seed one-sided (`D_N(h;ℓ_0) ≤ 2/137`), with the one-cutoff split `D_K ≤ 3/274`, `C_B e^{−dK} ≤ 1/274` derived from the two-sided fixed-box estimate `|D_N − D_K| ≤ C_B e^{−dK}` (Prop. 3.32(d)), and positivity of the defect in the actual-Wilson setting (Lemma 10.75). This note reconciles those statements to an exact frontier.

At a fixed side `S` and cutoff depth `r` put `Z_r(S) > 0`, `F_r := lim_{S→∞} S^{−4} log Z_r(S)`, `G_r(S) := log Z_r(S) − F_r S^4 = o(S^4)` (canonical), `ρ_{N,K}(S) := G_N(S) − G_K(S)`, and `D_r(S) := 16 log Z_r(S) − log Z_r(2S)`. Then exact cancellation of the `F`-terms gives the dilation identity
`D_N − D_K = 16ρ_{N,K}(S) − ρ_{N,K}(2S)`. (1)

Source locks: Smith Prop. 3.32(d) (`sec03.tex` lines 2883, 2901-2902); Remark on the fixed-box seed (`sec03.tex` lines 3885, 3893-3897); Lemma 10.75 and its positivity sentence (`sec09.tex` lines 4157, 4215-4216); Prop. 10.76 and the seed Remark (`sec09.tex` lines 4304, 4308, 4310-4313, 4352, 4360). Smith's source states the seed one-sided and never in absolute-value form. In the actual-Wilson setting `D_N(h;S) > 0` by Lemma 10.75, so `D_N ≤ 2/137 ⇔ |D_N| ≤ 2/137`; in the abstract positive-partition class (positive `Z_r(S)`, canonical `G_r`), `D_N` may be negative and the two-sided form is strictly stronger.

---

## 2. Theorem 1 - Sharp Defect-Contraction Lemma (`PROVED`)

Let `K` be fixed, `D_N ∈ ℝ` for `N ≥ K`, and `δ ≥ 0`.

**(a) Two-sided.** If `|D_N − D_K| ≤ δ` for every `N ≥ K`, then `|D_N| ≤ |D_K| + δ` for every `N ≥ K`. (2) The bound is attained: set `D_N^* := D_K + sgn(D_K)δ` if `D_K ≠ 0`, and `D_N^* := δ` if `D_K = 0`; then `|D_N^* − D_K| = δ` and `|D_N^*| = |D_K| + δ`.

**(b) Exact threshold.** For fixed `s ≥ 0`, the implication
`∀N≥K (|D_N − D_K| ≤ δ) ⇒ ∀N≥K (|D_N| ≤ s)` (3)
holds for every sequence `(D_N)_{N≥K}` iff `|D_K| + δ ≤ s`. Necessity: if `|D_K| + δ > s`, the sequence `D_N = D_N^*` satisfies the premise and violates the conclusion at every `N`.

**(c) One-sided.** If `D_N − D_K ≤ δ` for all `N ≥ K`, then `sup_{N≥K} D_N ≤ D_K + δ`, sharp by `D_N = D_K + δ`; the implication `∀N (D_N − D_K ≤ δ) ⇒ ∀N (D_N ≤ s)` holds for all sequences iff `D_K + δ ≤ s`.

**Proof.** (a) `D_N = D_K + (D_N − D_K)` gives `|D_N| ≤ |D_K| + |D_N − D_K| ≤ |D_K| + δ`; the extremal sequence attains equality. (b) follows from (a) and the extremal sequence. (c) is the same argument without the lower side. ∎

---

## 3. Theorem 2 - Smith fixed-box split: exact frontier (`PROVED`)

Assume Smith Prop. 3.32(d) at fixed admissible `S` and `h ≥ h_1`: for all `N ≥ K ≥ 1`,
`|D_N(h;S) − D_K(h;S)| ≤ δ_K`, with `δ_K := C_B(S,h)e^{−dK}` and `C_B(S,h) = 16ℓ_{S,h}^{−1}C_S + ℓ_{2S,h}^{−1}C_{2S}`.

1. **Exact two-sided frontier.** By Theorem 1(a), `sup_{N≥K} |D_N(h;S)| ≤ |D_K(h;S)| + C_B(S,h)e^{−dK}`. Hence `|D_N(h;S)| ≤ 2/137` for all `N ≥ K` follows from the Smith bound iff `|D_K(h;S)| + C_B(S,h)e^{−dK} ≤ 2/137`. This is sharp for the implication from the bound alone: if it fails, the extremal sequence `D_N = D_K + sgn(D_K)δ_K` obeys Smith's difference bound and violates the seed.
2. **Printed split on the frontier.** `2/137 = 4/274` and `3/274 + 1/274 = 4/274 = 2/137` with equality. Thus `|D_K(h;S)| ≤ 3/274` and `C_B(S,h)e^{−dK} ≤ 1/274` is the frontier point `(3/274, 1/274)` of the sharp region `{(x,y) ≥ 0 : x + y ≤ 2/137}`. For any `a ∈ [0, 2/137]`, the pair `(|D_K| ≤ a, C_B e^{−dK} ≤ 2/137 − a)` is sharp; the symmetric split is `(1/137, 1/137)`, not the printed 3:1 split. The printed pair is tight: at `|D_K| = 3/274` the remaining allowance is exactly `1/274`.
3. **One-sided vs two-sided.** Smith's printed premises are one-sided in `D_K`: `D_K ≤ 3/274` and `C_B e^{−dK} ≤ 1/274`. Theorem 1(c) gives `D_N ≤ D_K + C_B e^{−dK} ≤ 2/137` for all `N ≥ K`, exactly as printed. If in addition `|D_K| ≤ 3/274` (e.g. in actual Wilson where `D_K > 0` and `D_K ≤ 3/274` gives `|D_K| = D_K`), then `|D_N| ≤ |D_K| + δ_K ≤ 2/137` and the two-sided seed follows. Without a lower bound on `D_K`, the one-sided premises do not control `−D_N`; Theorem 5 supplies the abstract counterexample.

---

## 4. Theorem 3 - Two-box constant `17` and comparison with direct contraction (`PROVED`, abstract sharpness)

Use (1). If `|ρ_{N,K}(S)| ≤ ε` and `|ρ_{N,K}(2S)| ≤ ε`, then
`|D_N − D_K| = |16ρ_{N,K}(S) − ρ_{N,K}(2S)| ≤ 17ε`. (4)
The constant is sharp: `max_{|a|,|b|≤ε} |16a − b| = 17ε`, attained at `(a,b) = (ε,−ε)`. At the four vertices `(±ε,±ε)` the values are `15ε, 17ε, −15ε, −17ε`; the convex function `|16a−b|` on the square attains its maximum at a vertex, hence `17ε`.

**Attainment in an abstract canonical positive-partition family.** Fix `S_0 > 0` and `N ≥ K`. Set `F_K = F_N = 0` and, on dyadic scales `2^k S_0`,
`log Z_K(2^k S_0) := 0` for all `k`,
`log Z_N(2^k S_0) := ε` if `k = 0`, `−ε` if `k = 1`, `0` otherwise;
extend by `0` to other `S`. All `Z_r(S) > 0`; `log Z_r(S)/S^4 → 0` as `S → ∞` (bounded numerator), so `F_r = 0`, `G_r = log Z_r = o(S^4)` is canonical. Then `ρ_{N,K}(S_0) = ε`, `ρ_{N,K}(2S_0) = −ε`, `D_K(S_0) = 0`, `D_N(S_0) = 17ε`, attaining `|D_N − D_K| = 17ε`. This family lies in the abstract positive-partition class only; it is not claimed to satisfy Wilson admissibility or Smith Prop. 3.32(d).

**Two-box handoff.** Applying Theorem 1 with `δ = 17ε` gives `|D_N| ≤ |D_{K_0}| + 17ε`; the exact seed threshold is `|D_{K_0}| + 17ε ≤ 2/137`. At `D_{K_0} = 0` the ceiling is `ε ≤ (2/137)/17 = 2/2329`; at `|D_{K_0}| = 3/274` it is `ε ≤ (2/137 − 3/274)/17 = 1/4658`. Both are exact by Theorem 1(b).

**Comparison with Smith's direct weighted bound.** Smith Prop. 3.32(d) gives the single weighted estimate `|D_N − D_K| ≤ C_B(S,h)e^{−dK}` with `C_B = 16ℓ_{S,h}^{−1}C_S + ℓ_{2S,h}^{−1}C_{2S}`. If one discards the weighted structure and keeps only a uniform two-box bound `|ρ(S)|,|ρ(2S)| ≤ C_B e^{−dK}`, the two-box estimate becomes `|D_N − D_K| ≤ 17 C_B e^{−dK}`, a factor `17` weaker than the direct bound; the abstract family above with `ε = C_B e^{−dK}` attains that ratio for the two-box premise. There is no contradiction: the direct bound uses strictly more than the two-box premise; when the direct bound is available it should be preferred, and `17` is unavoidable from the two-box data alone.

---

## 5. Theorem 4 - Exact minimal Card E-1 cutoff (`PROVED` / `PROVED-CONDITIONAL`)

Assume canonical `G_r` and `|ρ_{N,K}(S)| ≤ C_p^D S^p L^{−γK}` for all `N ≥ K ≥ 1`, `S` in the doubling-closed class, `0 ≤ p < 4`. By (1),
`|D_N(S) − D_K(S)| ≤ (16 + 2^p) C_p^D S^p L^{−γK}`. (5)
Passing `K → ∞` at fixed `S` gives `|D_N(S) − D_∞(S)| ≤ (16 + 2^p) C_p^D S^p L^{−γN}`. At `S = ℓ_0`, put `ε_0 := 2/137 − |D_∞(ℓ_0)| > 0` (two-sided premise). Then for every integer `K_0 ≥ 1` with `C_p^D ℓ_0^p L^{−γK_0} ≤ ε_0`, i.e.
`K_0 ≥ K_0^* := max(1, ⌈(1/γ) log_L(C_p^D ℓ_0^p / ε_0)⌉)`, (6)
one has for all `N ≥ K_0`: `|D_N(ℓ_0)| ≤ |D_∞(ℓ_0)| + C_p^D ℓ_0^p L^{−γK_0} ≤ |D_∞(ℓ_0)| + ε_0 = 2/137`. The ceiling is the exact minimal integer.

**Sharpness in the abstract rate class.** If `K_0 < K_0^*`, then `C_p^D ℓ_0^p L^{−γK_0} > ε_0`. Choose `|D_∞(ℓ_0)| = 2/137 − ε_0` and `D_N(ℓ_0) = D_∞ + C_p^D ℓ_0^p L^{−γN}` for `N ≥ K_0`. Then `|D_N − D_K| = C_p^D ℓ_0^p(L^{−γN} − L^{−γK}) ≤ C_p^D ℓ_0^p L^{−γK}` and `|D_N − D_∞| = C_p^D ℓ_0^p L^{−γN}`, so the rate and contraction hypotheses hold, but at `N = K_0`, `|D_{K_0}(ℓ_0)| = |D_∞| + C_p^D ℓ_0^p L^{−γK_0} > 2/137`.

**Certified instance.** `C_p^D = 1`, `ℓ_0 = 1`, `p = 1`, `ε_0 = 1/137`, `L = 2`, `γ = 19/10`: the condition `2^{−19K/10} ≤ 1/137` is `2^{19K} ≥ 137^{10}`. Exact integers give `2^{57} < 137^{10} ≤ 2^{76}`, hence `K_0^* = 4` (`K = 3` fails, `K = 4` succeeds). The exact rational-rate test `r = 1/2`, `ε_0 = 1/100` gives `K_0^* = 7` (`2^{−6} > 1/100 ≥ 2^{−7}`), with extremal sequence `D_N = D_∞ + 2^{−N}`, `D_∞ = 2/137 − 1/100`, failing at `N = 6` and passing at `N = 7`.

Smith's continuum form assumes only one-sided `D_∞(h;S) < 2/137`. In the abstract positive-partition class this does not give `|D_N| ≤ 2/137` (Theorem 5); in actual Wilson `D_N > 0` gives `D_∞ ≥ 0`, so `D_∞ < 2/137 ⇔ |D_∞| < 2/137` and the exact ceiling applies with the exponential rate supplied by Prop. 3.32(d).

---

## 6. Theorem 5 - Abstract one-sided counterexample and Wilson positivity collapse (`COUNTEREXAMPLE` abstract / `PROVED` Wilson scope)

**(a) Constant negative family.** Fix `c ∈ ℝ` and set `log Z_r(S) := c` for all `r, S`. Then `Z_r(S) = e^c > 0`, `F_r = 0`, `G_r = c = o(S^4)` is canonical, `ρ_{N,K} ≡ 0` (all `(R_p)` and `(R_p^D)` hold with `C_p = C_p^D = 0`), and `D_r(S) = 15c` for all `r,S`, so `D_∞ = 15c` and `D_N − D_K = 0`.

Take `c = −1/15`: `D_r ≡ −1`, `D_∞ = −1 < 2/137`. Smith's one-sided premises hold: `D_K = −1 ≤ 3/274` and `|D_N − D_K| = 0 ≤ 1/274`. Smith's one-sided conclusion `D_N ≤ 2/137` holds (trivially, `−1 ≤ 2/137`). But the two-sided seed `E` fails: `|D_N| = 1 > 2/137` for every `N`. Also the one-sided continuum premise `D_∞ = −1 < 2/137` holds while `|D_N| = 1 > 2/137`. More generally `|D_N| > 2/137 ⇔ |15c| > 2/137`; for `c < 0` this is `c < −2/2055` (`15·(2/2055) = 2/137`); for `c > 0`, `c > 2/2055` violates both the one-sided and two-sided upper seed; `c = ±2/2055` gives `D = ±2/137` exactly. This is an exact counterexample to the claim that the literal one-sided Smith one-cutoff split implies the two-sided seed in the abstract positive-partition class.

**(b) Actual-Wilson scope.** In the actual Wilson lattice, Smith Lemma 10.75 expresses `D_N(h;S)` as a positive weighted sum of row terms; the source explicitly states that every term is positive (`sec09.tex:4215`), hence `D_N(h;S) > 0`. Therefore in the actual-Wilson class `D_N ≤ 2/137 ⇔ |D_N| ≤ 2/137`, and the one-sided hypotheses (`D_∞ < 2/137`, or `D_K ≤ 3/274` with `C_B e^{−dK} ≤ 1/274`) do yield the two-sided seed. The negative-constant family is excluded by positivity and is not an actual-Wilson counterexample. The abstract counterexample only forbids reusing the one-sided printed form as a two-sided contract in classes where `D_N` may be negative.

---

## 7. Consumer rules and exact constants

To certify the seed at a fixed side `ℓ_0`, use one of:
1. **All-side defect rate (Card E-1):** `(R_p^D)` at rate `L^{−γK}` and two-sided `|D_∞(ℓ_0)| < 2/137`; set `ε_0 = 2/137 − |D_∞(ℓ_0)|`, `K_0 = max(1, ⌈(1/γ) log_L(C_p^D ℓ_0^p / ε_0)⌉)`. Exact minimal ceiling. If only `(R_p)` is known, replace `C_p^D` by `(16+2^p)C_p`.
2. **Smith direct contraction:** use `|D_N − D_K| ≤ C_B e^{−dK}`; the sharp two-sided frontier is `|D_K| + C_B e^{−dK} ≤ 2/137`. The printed `(3/274, 1/274)` is one frontier point; any `(a, 2/137 − a)` works. Under positivity `|D_K| = D_K` for `D_K ≥ 0`.
3. **Two-box response (Card E-2):** if `|ρ_{N,K_0}(ℓ_0)|,|ρ_{N,K_0}(2ℓ_0)| ≤ ε` for all `N ≥ K_0`, then `|D_N| ≤ |D_{K_0}| + 17ε`; threshold `|D_{K_0}| + 17ε ≤ 2/137`. `17` is sharp from the two-box premise alone. If the direct weighted bound is also available, use item 2: specializing with `ε = C_B e^{−dK}` loses the factor `17`.
4. **Abstract-class warning:** without a lower bound `D_N ≥ 0`, the literal one-sided Smith conditions imply only `D_N ≤ 2/137`, not `|D_N| ≤ 2/137`. Use the two-sided frontier or add `D_N ≥ −2/137`; actual Wilson positivity supplies this automatically.

Constants certified by exact rational/integer arithmetic: `2/137 = 4/274`; `3/274 + 1/274 = 2/137`; `(2/137)/17 = 2/2329`; `(2/137 − 3/274)/17 = 1/4658`; `17/4658 = 1/274`; `2/137 − 17/4097 = 5865/561289 > 0`; `2/2055 = 2/(15·137)`; `15·(2/2055) = 2/137`; `D = −1` for `log Z ≡ −1/15`; `2^{57} < 137^{10} ≤ 2^{76}`; `K_0^* = 4`; rational-rate `K^* = 7` at `ε = 1/100`. The deterministic pure-standard-library check suite uses exact fractions/integers with corruption controls in every section; a read-only source audit verifies the Smith TeX SHA-256 and exact line locators.

**Credits.** A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), `sec03.tex` and `sec09.tex`; T. Bałaban, Comm. Math. Phys. 109/116/119 (context via Smith's citations). No external code copied.

**Final labels.** Theorems 1-2 and frontier algebra: `PROVED`. Theorem 2's actual-Wilson application and Theorem 5(b) positivity collapse: `PROVED` conditional on Smith Prop. 3.32(d)/Lemma 10.75 as printed. Theorems 3-4: `PROVED` at abstract/contract level, consumer cards `PROVED-CONDITIONAL` on named rate/response hypotheses. Theorem 5(a): `COUNTEREXAMPLE` in the abstract positive-partition class only. Actual 4D SU(2) Wilson existence, UV-OS continuum, seed `E`, mass gap, and the Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
