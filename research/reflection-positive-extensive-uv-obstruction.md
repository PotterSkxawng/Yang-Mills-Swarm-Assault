# Reflection-positive obstruction to the extensive-only UV-stability route: nonnegative defects and a two-sector topological model with defect 15 log 2

## Integrator card

- **Exact claims / labels:**
  1. **Reflection-positive defect interval (`PROVED`).** For a reflection-positive finite-torus family with the two-sided extensive partition envelope `e^{-E_- |T|} <= Z_T <= e^{E_+ |T|}` and four successive coordinate doublings from volume `S^4` to `(2S)^4`, the finite-box defect satisfies `0 <= D(S) = 16 log Z(S) - log Z(2S) <= 16(E_+ + E_-) S^4`. The upper bound is the seeded endpoint calculation; the lower bound `D(S) >= 0` is new here for the RP relaxation and follows from positivity of every doubling bracket `2 log Z_i - log Z_{i+1} >= 0`.
  2. **Scope refinement/erratum to the unfiltered extensive-only interval (`PROVED`).** The seeded full interval `[-16(E_++E_-)S^4, +16(E_++E_-)S^4]` is correct for arbitrary pairs of log-partition values in the envelope, but its negative half is **not attainable by any reflection-positive torus family**. Reflection positivity removes exactly the negative endpoint. The residual interval `[0, 16(E_++E_-)S^4]` still fails to force the seed.
  3. **Explicit RP/topological-sector separator (`PROVED` model-class `COUNTEREXAMPLE`).** For every integer `d >= 2` there is a reflection-positive, translation-invariant and `B_4`-covariant family of finite-torus weights on `d` constant topological sectors (uniform weight `1` per sector; transfer matrix `I_d`) with uniform `E_\pm = log d` (independent of torus volume and cutoff) whose partition function is `Z_T = d` at every torus size and whose defect is exactly `D(S) = 15 log d` for all `S`. For `d = 2`, `D = 15 log 2 = 10.3972077... > 2/137 = 0.0145985...` (ratio `~712.21`), for every `S >= 1` and every cutoff.
  4. **No-go corollary for the UV-stability route to the continuum/gap (`PROVED` model-class no-go / bridge).** Adding reflection positivity, translation invariance and hyperoctahedral covariance to the `E_\pm` extensive envelope still does not imply the finite-size seed `D <= 2/137` or the clustering input `E`. The remaining obstruction is a vacuum-sector/topological degeneracy of exact size `15 log d` independent of volume. Actual 4D `SU(2)` Wilson existence, mass gap, `E`, `(I1)` and `(I2)` remain **`OPEN`**; the separator is not a Wilson model.
- **Scope:** exact finite-dimensional transfer/reflection-positivity algebra and an explicit model-class family; no actual-Wilson counterexample and no Clay-level claim.
- **Constants:** volume `|T| = S^4`; doubling count `16 = 2^4`; RP interval half-width `16(E_+ + E_-) S^4` (`= 512` at `S=2, E_+=E_-=1`; ratio `35072` to `2/137`); RP lower endpoint `0`; topological defect `15 log d`; minimal violating integer `d = 2`; `D_2 = 15 log 2`; certified `712 < D_2/(2/137) < 713`; transfer spectrum for `d=2` is `{1,1}` (zero gap, two degenerate vacua); sector correlator `1` at all distances.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `CLAIM.md`.
- **Public summary:** Even reflection positivity, translation and hyperoctahedral symmetry do not repair the extensive UV-stability bound: a two-sector reflection-positive model satisfies the bound uniformly and has defect `15 log 2`, far above the seed `2/137`.
- **Opening exploited:** the exact `E_\pm` extensive defect interval and the reflection-positive telescoping identity `2 log Z_i - log Z_{i+1} >= 0`; the chessboard/extensive-bound transfer used for the terminal factor in the continuum construction.
- **Ledger item moved:** model separators and no-go for extensive-only/interval/band relaxations; `E_\pm` UV stability and the construction of the continuum measure; bridge to the mass-gap/seed input frontier.
- **Reproduction:** `python3 checks.py > checks.log` (pure Python 3 standard library, exact `Fraction` arithmetic, deterministic; all checks PASS).

## 1. Setup and the seeded extensive-only no-go

Let `T` be a four-dimensional torus of side `S` and volume `V = S^4` in lattice units. For a two-sided extensive bound
\[
e^{-E_- |T|} \le Z_T \le e^{E_+ |T|}, \qquad |T| = V,
\]
with `E_\pm` independent of the step, torus and configuration, the normalized defect is
\[
D(S) := 16 \log Z(S) - \log Z(2S),
\]
where `Z(S)` is the partition function on the side-`S` torus and `Z(2S)` on the torus with all four sides doubled (volume `16 V`).

If the bounds on `Z(S)` and `Z(2S)` are used independently, then
`16 log Z(S) in [-16 E_- V, 16 E_+ V]` and `-log Z(2S) in [-16 E_+ V, 16 E_- V]`, giving the interval
\[
-16(E_+ + E_-)V \le D(S) \le 16(E_+ + E_-)V.
\]
At `S=2`, `V=16`, `E_+=E_-=1`, this is `[-512, 512]`, and `512/(2/137) = 35072`. The upper endpoint is realized in the unfiltered pair-of-values model by `log Z(S)=16`, `log Z(2S)=-256`; the lower endpoint by `log Z(S)=-16`, `log Z(2S)=256`. The point of the seeded no-go is that the two-sided extensive envelope contains no finite-size cancellation mechanism: `Z(S)` and `Z(2S)` can point in opposite directions.

## 2. Theorem 1: reflection positivity removes the negative endpoint

**Theorem 1 (`PROVED`).** In the class of reflection-positive finite-torus weights whose four coordinate doublings are represented by normalized positive self-adjoint transfer operators `T_i` with nonnegative eigenvalues and partition functions `Z_i` along the doubling chain (`i=0,1,2,3`, `Z_0 = Z(S)`, `Z_4 = Z(2S)`), one has
\[
0 \le D(S) = 16 \log Z(S) - \log Z(2S) \le 16(E_+ + E_-) S^4.
\]

**Proof.** For one coordinate doubling of a torus, write the two partition functions in terms of the normalized transfer operator `T_i` (spectrum `{\lambda_j >= 0}`) and the identity-loop factor and Perron normalization in the standard way:
\[
Z_i \propto \operatorname{Tr} A_i, \qquad Z_{i+1} \propto \operatorname{Tr} A_i^2,
\]
with `A_i = T_i^{n} P_0` positive and of trace class (the same trace representation used in the telescoping identity for the neutral defect). Since the eigenvalues `a_j >= 0` of `A_i` are nonnegative,
\[
(\operatorname{Tr} A_i)^2 = \Bigl(\sum_j a_j\Bigr)^2 \ge \sum_j a_j^2 = \operatorname{Tr} A_i^2,
\]
so
\[
2\log Z_i - \log Z_{i+1} = \log\frac{(\operatorname{Tr} A_i)^2}{\operatorname{Tr} A_i^2} \ge 0.
\]
Iterating the four coordinate doublings gives
\[
D(S) = \sum_{i=0}^{3} 2^{3-i}\bigl(2\log Z_i - \log Z_{i+1}\bigr) \ge 0.
\]
The upper bound is identical to the unfiltered one: `16 log Z(S) <= 16 E_+ V` and `-log Z(2S) <= 16 E_- V`. ∎

**Scope refinement.** The negative endpoint `-16(E_++E_-)S^4` of the unfiltered interval is unattainable under reflection positivity. In transfer language the failed inequality would require a negative eigenvalue or non-positive transfer trace; in the finite-dimensional test in `checks.py`, a negative eigenvalue `lambda = -2/3` with `+1/3` already violates `(Tr T)^2 >= Tr T^2`, while nonnegative spectra satisfy it exactly. Thus the sharp RP refinement of the seeded interval is `[0, 16(E_++E_-)S^4]`; the positive half remains nontrivial and is realized below.

## 3. Theorem 2: explicit reflection-positive two-sector model with defect 15 log 2

**Theorem 2 (`PROVED` model-class `COUNTEREXAMPLE`).** Fix an integer `d >= 2`. On every four-dimensional torus `T_S` of side `S` (volume `V=S^4`) define the configuration space to consist of `d` constant sector configurations `\Omega_d = \{0,\dots,d-1\}` with unnormalized Boltzmann weight `w_s = 1` for every sector, so
\[
Z_S = \sum_{s=0}^{d-1} 1 = d
\]
for every `S` and every cutoff step. Then:

1. **Reflection positivity.** For any hyperplane reflection `\theta` of the torus and any bounded function `F` of the links on one side of the reflection plane, `\theta` fixes every constant sector. With normalized weights `1/d`,
   \[
   \langle \Theta_\theta F, F\rangle = \frac{1}{d}\sum_{s=0}^{d-1}\overline{F(s)}\,F(s) \ge 0.
   \]
   Hence the family is reflection-positive with respect to every coordinate hyperplane.
2. **Translation and `B_4` invariance.** Translations and all signed coordinate permutations in the hyperoctahedral group `B_4` fix each constant sector. Therefore every `n`-point function is constant and invariant under translations and `B_4`.
3. **Uniform `E_\pm` envelope.** Normalize each sector weight to `\rho = 1/d`; then `log \rho = -\log d` and `log Z_S = \log d` for all `S`. With `E_+ = E_- = \log d`,
   \[
   e^{-E_- V} \le \rho \le e^{E_+ V}, \qquad e^{-E_- V} \le Z_S \le e^{E_+ V}
   \]
   for every `V >= 1` (the left inequalities are immediate and the right inequalities reduce to `1/d <= d^V` and `d <= d^V`, true since `V >= 1` and `d >= 1`).
4. **Exact defect.** Since `Z(S) = Z(2S) = d`,
   \[
   D(S) = 16\log d - \log d = 15\log d
   \]
   for every `S` and every cutoff, independent of volume.
5. **Seed violation.** For `d=2`, `D(S) = 15\log 2 = 10.3972077...` while the seed is `2/137 = 0.01459854...`; exact rational bounds give `712 < D/(2/137) < 713`, so the seed fails by a factor larger than `712` on every box.
6. **Why the gap/clustering input cannot be derived from this data.** The transfer operator is `T = I_d` with spectrum `\{1,\dots,1\}` (`d` copies). For `d>=2` there are `d` degenerate vacua and spectral gap `0`; for the sector observable `O(s)=(-1)^s` (when `d=2`), `\langle O(x)O(0)\rangle = 1` for all separations, so exponential clustering and Hypothesis `E` fail as well. This is consistent with the no-go: `E_\pm` plus reflection positivity, translation and `B_4` cannot produce the unique-vacuum/clustering input `E`.

**Proof of all items** is immediate from the finite sum `\Omega_d`; exact rational checks for `d=1,\dots,7`, `Z_S=2`, the envelope at `S=1,\dots,5`, the RP Gram form, the spectrum `{1,1}`, the constant sector correlator, and the ratio `D/(2/137)` are in `checks.log`.

**Sharpness in the integer sector count.** The formula `D = 15\log d` shows `d=1` gives `D=0` (the seed is satisfied), `d=2` is the smallest integer model violating the seed, and the defect grows without volume dependence with each additional degenerate sector. The obstruction is precisely a topological/vacuum-sector degeneracy term and is not a boundary artifact that shrinks with `S`.

## 4. Consequence for the extensive-only, interval and UV-stability relaxations

- **Reflection-positive repair fails.** The seeded extensive-only no-go left the negative half of the defect interval. Adding reflection positivity independently would be the natural repair: it does remove the negative endpoint (`D >= 0`). But the positive half is genuinely realized by a reflection-positive, translation-invariant, `B_4`-covariant family with uniform `E_\pm`; its exact defect `15 log d` exceeds the seed for every `d >= 2`.
- **UV stability `E_\pm` is not a seed and not a gap.** The same model satisfies the two-sided density envelope uniformly in volume and cutoff and fails both the seed `D <= 2/137` and clustering `E`. Therefore `E_\pm` (equivalently the extensive terminal bound) supplies neither the finite-size defect nor the mass-gap input; the consumer frontier `GAP = {BAL, R47, E}` cannot be shortened by replacing `E` with `E_\pm` plus reflection positivity/translation/`B_4`.
- **Continuum construction.** The model has a perfectly well-defined constant continuum limit (all Schwinger functions constant; trivial measure, degenerate vacuum). Thus `E_\pm` plus positivity does not control nondegeneracy or the unique-vacuum/mass-gap step of the continuum construction either: one needs an independent IR/clustering input excluding degenerate vacuum sectors.
- **Not a counterexample to Wilson.** The construction is a model-class separator (constant sectors, no local gauge action, no asymptotic-freedom trajectory). It does not refute any Balaban or Smith theorem and does not address actual 4D `SU(2)` Wilson existence or mass gap, which remain `OPEN`.

## 5. Relation to the terminal extensive bound and chessboard localization

The terminal-factor lemma converts `E_\pm` into `|Y_{N,\ell}(J)| <= exp(K_T |\mathcal B_N|)` with `K_T` containing `E_+ + E_- + c_{\mathcal A} h + 4 log(1/\nu_G(\mathcal O))`. Reflection positivity then enters twice: (i) local reflection positivity yields the chessboard estimate and the localized bound `exp(C_2 N(J) + K_T q(J))`; (ii) the same positivity gives the doubling-bracket lower bound `D >= 0`. Theorem 2 shows that neither the extensive envelope nor positivity plus symmetry fixes the vacuum-sector normalization constant across `S` and `2S`: a `d`-sector degeneracy shifts `log Z` by `log d` at every volume and produces the positive defect `15 log d`. Consequently an independent control of the vacuum/ground-state sector (uniqueness, clustering or the seed `E`) is logically required and cannot be replaced by the extensive `E_\pm` input.

## 6. Source anchors and credits

- Local read-only Smith TeX snapshot: `sec03.tex` records the neutral-defect telescoping `D_r(h;S) = D_0 + F` and the doubling brackets `2 log Q_n - log Q_{2n}` with nonnegative neutral parts; the twist proof uses `(\operatorname{Tr} A)^2 >= \operatorname{Tr} A^2` for nonnegative transfer eigenvalues. `sec04.tex` states Lemma "Extensive bound on the terminal factor" (`|Y_{N,\ell}(J)| <= exp(K_T |\mathcal B_N|)`) and the chessboard estimate used to localize it. Locators verified read-only by `checks.py`.
- Seed constant calculation `16(E_+ + E_-) S^4 = 512` at `S=2, E_+=E_-=1`, ratio `35072` to `2/137`, and the exact `E_\pm` terminology are from the seeded dossier/report; credits to T. Balaban (CMP 85/86/99/102/109/116/119/122), A. T. Smith (Zenodo 24094979, CC-BY-4.0), and the external verification packages listed in the seeded report are unchanged and not copied here.
- No external code was copied. All checks in `checks.py` are pure standard library and exact rational arithmetic.

## 7. Reproduction, labels and final status

```sh
python3 checks.py > checks.log
```

The checker certifies: exact `log 2` rational enclosure; `15 log 2 > 2/137` and ratio bracket `(712, 713)`; seeded interval half-width `512` and ratio `35072`; positivity of all doubling brackets on sample nonnegative spectra; strict failure example for a negative transfer eigenvalue; the explicit two-sector model envelope for `S=1..5`; the RP Gram form; transfer spectrum `{1,1}`; constant sector correlator `1`; and read-only source locators.

**Labels:** Theorem 1 (RP interval and negative-endpoint exclusion) `PROVED`; Theorem 2 explicit RP/topological-sector family and seed violation `PROVED` model-class `COUNTEREXAMPLE`; no-go for deriving the seed or mass-gap input from `E_\pm` plus RP/translation/`B_4` `PROVED` model-class no-go; actual 4D `SU(2)` Wilson existence, mass gap, seed `E`, `(I1)`, `(I2)`, all-field reconstruction and Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
