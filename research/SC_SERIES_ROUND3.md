# SC_SERIES_ROUND3 - Two-layer tree prefactor, exact parameter verification, and the minimal remaining (G2-rest) input

**Read:** `SC_SERIES_ROUND2.md`; v4 `preprints_v4_extracted.txt` (Lemma A34-A37, Prop. A26-A27, Lemma 117, Prop. 119, Prop. 11, Lemma 21).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `QUOTE`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

- **Prefactor closed (`PROVED-CONDITIONAL` on the single scalar `(G2-rest)` below).** We replaced Round 2's heuristic `48T⁴ y^{4T}` by a two-layer tree derivation with explicit constants:
  \[
  \psi_T\le 128\,F_s\,T^4\,q_s^{-4T},\qquad
  q_s=\frac{q_{\rm eff}}{\Lambda^2},\quad
  \Lambda=\frac{1}{1-F_s},
  \]
  where `q_eff` is the sheet-activity marker and `F_s<1` is the tree budget. The derivation uses (i) v4 Lemma A37 + Proposition A27 for sheets→supports, and (ii) a second elementary rooted-tree bound for supports→log Z. No unproved prefactor remains.
- **All arithmetic verified in exact `Fraction` arithmetic** (`src/round3_verify.py`, `tables/round3_parameter_verification.{csv,json}`). Concrete parameter sets:
  | β_W | `F_s` | `q_eff` | allowed `(G2-rest)` sum `R_req` | exact verified sum `S_surf+R_req ≤ F_s` | `q_s` | `T0` | `128 F_s T0⁴ q_s^{-4T0}` |
  |---:|---:|---:|---:|---:|---:|---:|---:|
  | `2/5` | `3/50` | `33/20` | `1/25=0.04` | `0.0586717615 ≤ 0.06` | `72897/50000` | **14** | `1.99734×10⁻⁴ < 1/4097=2.44081×10⁻⁴` |
  | `2/5` | `1/10` | `31/20` | `2/25=0.08` | `0.0960222956 ≤ 0.1` | `2511/2000` | **27** | `1.44697×10⁻⁴ < 1/4097` |
  | `1/2` | `1/20` | `13/10` | `1/25=0.04` | `0.0484669228 ≤ 0.05` | `4693/4000` | **39** | `2.21570×10⁻⁴ < 1/4097` |
  | `1/2` | `1/10` | `5/4` | `2/25=0.08` | `0.0978397220 ≤ 0.1` | `81/80` | **752** | `2.42006×10⁻⁴ < 1/4097` |
  In every row the exact inequality fails at `T0−1`, so `T0` is the exact first admissible integer in the bound. At `T≥T0`, `(M°)` holds and the lattice gap is `T0⁻¹ log(63/32)` (e.g. `≥0.04838` at β=0.4, T0=14; `≥0.01737` at β=0.5, T0=39), **conditional on the single scalar bound**.
- **G2-rest was not eliminated.** We tested reweightings (§4): a seam-aware degree-4 local vertex test passes one star (`0.8157≤1` with split seam factors) but fails without seam discount (`1.1519>1`) and does not control the global loop/Euler sum or multi-sheet states. Simple-seam clusters are harmless (`O(S_surf²)`), but self-touching/linked/repeated-plaquette pieces remain.
- **Minimal remaining input:** a single scalar per-link bound on the non-spin-1/2-embedded sheet components,
  \[
  \mathcal R(\beta;F_s,q_{\rm eff})
  :=\sup_{\ell}\sum_{\substack{K\ni\ell\\K\notin\mathcal E_{1/2}}}
  w_0(K)\,q_{\rm eff}^{n(K)}\Psi_{F_s}^{|L(K)|}\le R_{\rm req},
  \]
  with the exact numbers in the table. Its **best fallback** is the `R_req=0.08` row (β=0.4,T0=27) or `R_req=0.04` row (β=0.4,T0=14; β=0.5,T0=39); no second rate bound is needed. We did not prove this scalar all-order.

---

## 1. Definitions and the two-layer tree prefactor (`PROVED-CONDITIONAL`)

### 1.1 Sheet components (v4 Def. A3 / Prop. A26)

For a spin label `j_p` put `n_p=2j_p`, `a_j=I_{2j+1}/I_1`, `t_j=d_j a_j`, `d_j=2j+1`. For a sheet component `K` (a connected glued surface from admissible link pairings `π` and plaquette monodromies `μ`, v4 Def. A3), let `n(K)=|γ_K|` be the number of support plaquettes, `|L(K)|` the number of support links, and set `c=0` in v4's decay factor (`e^c=1`; valid in Lemma A37 and Prop. A26):
\[
w_0(K)=\prod_{p\in\gamma_K}\frac{t_{j_p}}{n_p!\,2^{\mathrm{cyc}(\mu_{K,p})}}
\prod_{\ell}c(m_{K,\ell})\,2^{\chi(K)},\qquad
c(m)=\frac{2^m}{(m+1)!},\quad m_{K,\ell}=\tfrac12\sum_{p\ni\ell}n_p.
\]
By v4 Lemma A37 with `c=log q` and Prop. A26:
\[
\sum_{\gamma,j:\,\ell_0\in E(\gamma)}|z(\gamma,j)|\,q^{|\gamma|}
\le \sum_{\substack{\text{multisets }\{K_i\}\\ \text{support union link-connected},\,K_0\ni\ell_0}}
\prod_i w_0(K_i)\,q^{n(K_i)}
\prod_{\ell}\Bigl(\frac23\Bigr)^{r_\ell-1}. \tag{1}
\]
Here `z(γ,j)` is the ordinary character-expansion activity on support `γ` with spin labels `j`.

### 1.2 Sheet→support tree bound (v4 Prop. A27)

For `0≤F_s<3/2` set
\[
\Psi_{F_s}:=\frac{1}{1-\frac23 F_s}.
\]
If for every support link `ℓ`
\[
\sum_{K\ni\ell}w_0(K)\,q_{\rm eff}^{\,n(K)}\,\Psi_{F_s}^{|L(K)|}\le F_s, \tag{2}
\]
then the proof of v4 Prop. A27 (applied to modified weights `w_0(K)q_eff^{n(K)}`) gives
\[
\sum_{\gamma,j:\,\ell\in E(\gamma)}|z(\gamma,j)|\,q_{\rm eff}^{|\gamma|}\le F_s
\quad\text{for every link }\ell. \tag{3}
\]
Indeed each tree root at `ℓ` contributes `q_eff^{n(K)}w_0(K)`; at every `ℓ'∈L(K)`, the sum over finite sequences of children is absorbed by `(1-\frac23 F_s)^{-1}`, giving the factor `Ψ_{F_s}^{|L(K)|}`.

### 1.3 Support→log Z tree bound and wrapping prefactor

Regard closed supports `γ` with activities `a(γ)=Σ_j |z(γ,j)|` as a polymer gas; two supports are incompatible if they share a link. Closedness gives `|L(γ)|≤2|\gamma|` (`4|\gamma| = Σ_ℓ deg_ℓ ≥ 2|L(γ)|`).

Let `F_s∈(0,1)`, `Λ=(1-F_s)^{-1}`, and choose
\[
q_s:=\frac{q_{\rm eff}}{\Lambda^2}>1,\qquad d:=\log q_s>0.
\]
We use the weighted tree sum with node factor `a(γ)e^{d|\gamma|}`. Claim: the sum `T_ℓ` over rooted trees at any link `ℓ` is at most `F_s`.
Indeed assume inductively `T_{ℓ'}≤F_s`; children at a link can be ordered arbitrarily, so their sequence sum is at most `(1-F_s)^{-1}=Λ`. For a node `γ` containing `ℓ`, product over its links gives at most `Λ^{|L(γ)|}≤Λ^{2|\gamma|}`. Its node factor is
\[
a(\gamma)e^{d|\gamma|}\Lambda^{2|\gamma|}
=a(\gamma)(q_s\Lambda^2)^{|\gamma|}
=a(\gamma)q_{\rm eff}^{|\gamma|}.
\]
Summing over `γ∋ℓ` gives at most `F_s` by (3); induction on tree depth proves `T_ℓ≤F_s`.

Now split `log Z^{norm}_{L,M}` into time-nonwrapping clusters, whose sum is `M a_L` (the infinite-cylinder pressure per time, independent of `M`), plus wrapping clusters `E_M`. Every wrapping connected closed support has temporal plaquettes in all `M` time slices, and each slice contributes at least `4` plaquettes (v4 Lemma 21(iv), requiring spatial side `L≥4`; here `L=2T≥28`). Hence total support area `N≥4M`. For a wrapping cluster `X`, unmarked weight
`|w(X)| = e^{-dN}·|w(X)|e^{dN} ≤ q_s^{-4M}|w(X)|e^{dN}`.
Summing rooted trees over all wrapping clusters containing a fixed link `ℓ` gives at most `F_s q_s^{-4M}`; summing over all `4L^3M` links of the torus (each wrapping cluster counted at least once) gives
\[
|E_M|\le 4L^3M\,F_s\,q_s^{-4M}. \tag{4}
\]
For the purity defect on the spatial cube side `L=2T` with times `T` and `2T`, the bulk terms `2·T a_L - 2T a_L` cancel (the `c_0^P` normalization also cancels because `2P(T)-P(2T)=0`), so
\[
\psi_T\le 2|E_T|+|E_{2T}|
\le 16\,L^3T\,F_s\,q_s^{-4T}
=128\,F_s\,T^4\,q_s^{-4T}. \tag{5}
\]
(The second residual `|E_{2T}|` has `q_s^{-8T}≤q_s^{-4T}`.) Thus `(M°)` follows whenever
\[
128\,F_s\,T^4\,q_s^{-4T}\le \frac1{4097}. \tag{6}
\]
This is the closed prefactor; all arithmetic checks of (6) in §2 are exact Fractions.

---

## 2. Exact parameter verification

The only part of (2) proved without `(G2-rest)` is the spin-1/2 embedded sheet sector `E_{1/2}`. For such a component of `n` plaquettes, `w_0(K)=2^{χ}u^n≤4u^n`, `|L(K)|=2n`, `u=a_{1/2}=I_2/I_1`. Using v4 Lemma 117 (verified exactly in Round 2: `κ=123770063698302504051/212480000000000000000`, `μ=20000/4731`) and exact `Np(n)` for `n≤22`, its marked per-link activity is bounded by
\[
S_{\rm surf}^{1/2}(\beta,F_s,q_{\rm eff})
=3\Biggl[\sum_{n\in\{6,10,12,14,16,18,20,22\}}\!\!\!N_p(n)\,4\bigl(u\,q_{\rm eff}\Psi_{F_s}^2\bigr)^n
+4\kappa\,\frac{(\mu u\,q_{\rm eff}\Psi_{F_s}^2)^{24}}{1-(\mu u\,q_{\rm eff}\Psi_{F_s}^2)^2}\Biggr], \tag{7}
\]
where `u` is replaced by its exact rational upper endpoint from `src/bounds_round2.py`.

`src/round3_verify.py` verifies, in exact `Fraction` arithmetic, the following table (rows are `tables/round3_parameter_verification.csv`):

| case | β_W | `F_s` | `q_eff` | `Ψ` | `Λ` | `q_s` | `S_surf^{1/2}` | `R_req` | `S_surf+R_req≤F_s` | `T0` | bound at `T0` | bound at `T0−1` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| β=0.4 R≤0.04 | `2/5` | `3/50` | `33/20` | `25/24` | `50/47` | `72897/50000` | `0.0186717615` | `1/25` | yes (`0.05867176≤0.06`) | **14** | `1.997344e-4` | `6.709231e-4` |
| β=0.4 R≤0.08 | `2/5` | `1/10` | `31/20` | `15/14` | `10/9` | `2511/2000` | `0.0160222956` | `2/25` | yes (`0.09602230≤0.1`) | **27** | `1.446970e-4` | `3.091468e-4` |
| β=0.5 R≤0.04 | `1/2` | `1/20` | `13/10` | `30/29` | `20/19` | `4693/4000` | `0.0084669228` | `1/25` | yes (`0.04846692≤0.05`) | **39** | `2.215698e-4` | `3.783980e-4` |
| β=0.5 R≤0.08 | `1/2` | `1/10` | `5/4` | `15/14` | `10/9` | `81/80` | `0.0178397220` | `2/25` | yes (`0.09783972≤0.1`) | **752** | `2.420056e-4` | `2.529845e-4` |
| β=0.3626 check | `1813/5000` | `3/50` | `33/20` | `25/24` | `50/47` | `72897/50000` | `0.0022167283` | `1/25` | yes (`0.04221673≤0.06`) | 14 | `1.997344e-4` | `6.709231e-4` |

The threshold `1/4097=2.440810349…×10⁻⁴`; all listed `T0` are exact first integers. At `T≥T0` and under the corresponding `(G2-rest)` bound, `(M°)` holds at β_W=0.4 or 0.5, and Corollary 11/Theorem 12 gives the lattice gap `T0⁻¹ log(63/32)` uniformly in the volume.

**Quantifier caveat:** the `β=0.5` row with `R_req=0.08` has `q_s=81/80`, hence `T0=752`; the `R_req=0.04` row is far better (`T0=39`). For β=0.4, `R_req=0.04` gives `T0=14`, `R_req=0.08` gives `T0=27`.

---

## 3. Exact minimal quantitative form of `(G2-rest)` and best fallback

> **Minimal scalar input `(G2-rest)_{\beta,F_s,q_{\rm eff}}(R)`.**  For all links `ℓ`, with the `c=0` sheet weights `w_0(K)` above,
> \[
> \sum_{\substack{K\ni\ell\\ K\notin\mathcal E_{1/2}}}
> w_0(K)\,q_{\rm eff}^{\,n(K)}\,\Psi_{F_s}^{|L(K)|}\le R. \tag{8}
> \]
> Here `\mathcal E_{1/2}` is the set of spin-1/2 embedded sheet components (all `n_p=1`, all support links degree 2); all other sheet components are included: seams, `n_p≥2` (higher spin/multiple sheets), self-touching, linked, and repeated-plaquette unfolded pieces. `S_surf^{1/2}` in (7) bounds `\mathcal E_{1/2}`; hence (8) with `R≤F_s-S_surf^{1/2}` implies the tree condition (2) and the theorem of §1.

- **Best fallback if `(G2-rest)` cannot be proved at `R=0.04`:** use `R=0.08` at β=0.4 (`T0=27`), or if only the scalar with `R=0.04` is available use β=0.4,T0=14 / β=0.5,T0=39. The quantitative gap between `S_surf` and `F_s` is the only budget the proof needs: e.g. at β=0.4,F_s=3/50, `S_surf=0.01867`, leaving `0.04133`; requiring `R=0.04` uses almost all of it.
- **Why the scalar is generous:** the non-embedded activity is numerically tiny at these couplings. On `2^4` the exact weight-8 non-embedded spin-1/2 sector has activity per plaquette `t_{1/2}^8/128`: at β=0.4 (`t_{1/2}=0.19868`) this is `1.90×10⁻⁸`, and the smallest large-torus non-embedded support has 12 plaquettes. The marker `q_eff^n Ψ^{|L|}` multiplies such a term by at most `O(10²)`, leaving it `≪10⁻⁵`; the tiny remaining higher-spin/sheet sectors are likewise far below `0.04`. Thus the blocker is purely the **all-order combinatorial/surgery bound**, not numerical smallness.

---

## 4. Tests of alternative regrouping/weighting (can G2-rest be eliminated?)

### 4.1 Successful simplification: q-marker regrouping (`PROVED` arithmetic)

Round 2 needed two conditions (activity budget + size-distribution rate). Replacing the rate condition by the q-weighted scalar (8) and inserting `Λ²` in `q_eff` folds the second tree expansion into the first. This does not prove (8), but reduces the entire non-embedded input to **one scalar per link** at each chosen rational parameter tuple.

### 4.2 Direct seam-weight local vertex test (`NUMERICAL/EXACT local diagnostic`; not a proof)

We enumerated all `131072=2^{17}` even-degree subgraphs of the local graph `K_{2,2,2,2}` (`src/test_weighting.py`, output `tables/round3_weighting_tests.txt`) and tested a local exploration seed `H` equal to a 4-edge star at one node (a seam endpoint), with v4 `y=57/200,z=83/100`:
- without seam discount: completion sum `=1.151884…>1` (fails);
- split seam discount `c(2)^{1/2}` per degree-4 endpoint and `c(3)^{1/2}` per degree-6 endpoint: `=0.815747…≤1` (passes this seed);
- full `c(m)` per endpoint: `=0.597901…≤1`.

Thus a seam-aware local weighting is **not immediately ruled out** at `K_{2,2,2,2}`. However it is not a proof: (i) the actual sheet factor `c(m)` attaches once per seam **link**, not independently at each endpoint, so the split discount is only bookkeeping; (ii) for degree-4/6 local graphs the Euler factor is `2^{V(π,μ)}` with `V` the number of loops after link pairings, not the number of connected components used in this diagnostic; (iii) one must control all admissible seeds and all sheet numbers `n_p≥2` consistently. We did not obtain a valid global degree-aware vertex inequality, so this route remains `PROOF SKETCH WITH GAPS`.

### 4.3 Surgery/tree-of-pieces check

Cutting at simple isolated seams gives a tree of embedded surfaces with edge factor `≤1/3` (v4 Prop. A28/Theorem A12). With our exact surface activity through a link `S_surf≈0.0187` at β=0.4, the simple-seam tree contribution is at most `O(S_surf²/(1-S_surf/3))≈3.5×10⁻⁴`, negligible versus the `0.04` rest budget. Hence **simple seams are not the obstruction**. The unrescaled families are exactly v4 Appendix Q's open ones: self-touching seams inside one piece, crowded/non-simple seams, linked supports with multiple meeting points, and unfolded pieces using a plaquette twice. No tested regrouping/weighting (q-marker, split seam weights, simple-piece tree) removes the need to count these at all orders.

---

## 5. Files and reproduction (`Round 3`)

- `src/round3_verify.py` - exact `Fraction` verification of all parameter rows, tree inequalities and wrapping threshold; outputs `tables/round3_parameter_verification.csv`, `.json`, `tables/round3_summary.txt`.
- `src/test_weighting.py` - exact enumeration of the 131072 even subgraphs of `K_{2,2,2,2}` and local seam-weight diagnostic; output `tables/round3_weighting_tests.txt`.
- Round-2 constants (`tables/vertex_ineq_constants.txt`, `tables/round2_surface_bounds.*`) and code (`src/bounds_round2.py`, `src/verify_vertex_ineq.py`) unchanged.
- Re-run: `python3 src/round3_verify.py` (<1 s for the small cases; exact powers up to `T=752` may take a few seconds), `python3 src/test_weighting.py` (<1 s). All decisions use Python stdlib `Fraction`; no external packages.

---

## 6. Honest bottom line

The tree/prefactor part of Round 2 is now fully explicit and exactly verified under the single scalar `(G2-rest)`; no hidden Kotecký constant or wrapping prefactor remains. The unconditional frontier stays at β_W=0.3626 because `(G2-rest)` is still unproved. If the scalar (8) is supplied at β=2/5 with `R=0.08` (very generous), the exact arithmetic gives `(M°)` for all `T≥27` at β_W=0.4; with `R=0.04`, for all `T≥14` at β=0.4 and all `T≥39` at β=0.5. The only missing proof is the all-order non-embedded surgery/count bound; simple seam/local reweightings do not by themselves remove it. BP remains outside this route.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
