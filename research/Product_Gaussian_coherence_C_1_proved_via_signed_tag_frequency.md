# earlier report - Exact proof of the sharp product-Gaussian coherence constant `C_*=1` for all chaos via signed-tag frequency expansion

**Slot:** earlier report (Exploitation Reserve: coherence/seam/fibre) · **Campaign:** C10/C11/C15 · **Workdir:** `the working archive report/`.
**Scope:** exact 4D straight-path `b=2` product-Gaussian coherence testbed. No actual 4D SU(2) Wilson or Clay claim.

## 0. Verdict

**`PROVED`: product-Gaussian full-space all-chaos sharp constant is `C_*=1` - for every finite coarse path support `S`, every Hermite multi-index `α=(m_e)_{e∈S}` (`m_e≥1`), every legal cube side `n'` (`n'^3` cubes per signed cut box), and every mean-zero coarse `g`,**
\[
R_{\rm coh}(g):=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\le n'^3.
\]
Sharpness `R_coh=n'^3` is attained by adjacent collinear pairs (and approached by single-edge `He_m`, `m→∞`). This closes the product-Gaussian all-chaos open problem `1≤C_*≤2` left by earlier report/156/158/160/162/163/166/167/169/170. The earlier earlier report/117 `A`-seam orthogonality step is indeed false (`+1/8` cross entry), and earlier report's "sign-Gram C=1" justification is invalid, but the conclusion `C_*=1` is true by the independent signed-tag proof below. It does not prove actual 4D SU(2) Wilson coherence (`OPEN`).

## 1. Exact testbed and general Gram

Fix a finite set `S` of coarse paths (one independent pair of Gaussian half-link variables per `e∈S`; `c_e,d_e` iid standard normals, `u_{e,±}=(c_e±d_e)/√2`). For `He_α(c)=∏_{e∈S}He_{m_e}(c_e)` put `q_e=2^{-m_e}∈(0,1/2]`, `q_A=∏_{e∈A}q_e` (`q_∅=1`), `α!=∏ m_e!`. Each cube anchor `x` has cut set `A_x⊆S` and cut signs `σ_x∈{±1}^{A_x}`; cubes with an edge fully inside (`I(x)∩S≠∅`) contribute `w_x=0`. The exact Gaussian-Wick Gram (earlier report/156/158/160/162/163/166/167) is
\[
G_{xy}:=\langle W_x,W_y\rangle=\alpha!\,q_{A_x}q_{A_y}\Big(\frac{\mathbf 1\{\sigma_x=\sigma_y\ \mathrm{on}\ A_x\cap A_y\}}{q_{A_x\cap A_y}}-1\Big),
\tag{1}
\]
so for compatible pairs (`σ_x=σ_y` on the intersection) `G_{xy}≥0`; for incompatible pairs `G_{xy}=-α!q_{A_x}q_{A_y}≤0`; disjoint `A_x∩A_y=∅` gives `G_{xy}=0`. Diagonal `G_{xx}=α!q_{A_x}(1-q_{A_x})`. Hence
\[
R_{\rm coh}(He_\alpha)=\frac{\sum_{x,y}G_{xy}}{\sum_x G_{xx}}\le \frac{P}{D},\quad
P:=\sum_{\substack{x,y\\ \mathrm{compatible}}}G_{xy},\quad
D:=\sum_x q_{A_x}(1-q_{A_x}),
\tag{2}
\]
(the incompatible block is `≤0`, so dropping it only increases the numerator).

## 2. Signed-tag expansion and frequency bound (`PROVED`)

For a set `B` let `w(B):=∏_{e∈B}(1-q_e)/q_e`. For every nonempty `B`, since `1/q_B=∏_{e∈B}(1+(1-q_e)/q_e)`,
\[
\frac{1}{q_B}-1=\sum_{\varnothing\ne T\subseteq B}w(T).
\]
Apply with `B=A_x∩A_y` to compatible pairs:
\[
P=\alpha!\sum_{\varnothing\ne T}w(T)\Big(\sum_{(x,y):\,T\subseteq A_x\cap A_y,\ \sigma\text{ agrees on }T}q_{A_x}q_{A_y}\Big)
\le \alpha!\sum_{\text{signed }T\ne\varnothing}w(T)\Big(\sum_{x\supseteq T}q_{A_x}\Big)^2,
\tag{3}
\]
where a signed tag set `T={(e,τ_e)}_{e∈T}` means cubes `x` with `e∈A_x` and `σ_e(x)=τ_e` for all `e∈T`; relaxing full compatibility to agreement on `T` only enlarges the sum.

**Frequency lemma.** For each signed tag `(e,τ)`, the number of cube anchors `x` with `e∈A_x` and `σ_e(x)=τ` is at most `n'^3`. Indeed in the straight-path cube geometry a fixed sign cuts `e` only on one longitudinal slice `x_d=a_d+1` (or `a_d-n'+1`), with the three transverse anchors in an `n'`-box, giving exactly `n'^3` cube anchors (interior exclusion only removes some). Consequently for every nonempty signed `T`, the set `X_T={x:x\supseteq T}` satisfies `|X_T|≤n'^3`.

By Cauchy-Schwarz, since `X_T⊆{x: e∈A_x, σ_e=τ_e}` for any `e∈T`,
\[
\Big(\sum_{x\supseteq T}q_{A_x}\Big)^2\le |X_T|\sum_{x\supseteq T}q_{A_x}^2\le n'^3\sum_{x\supseteq T}q_{A_x}^2.
\tag{4}
\]
Substitute (4) in (3) and swap sums:
\[
P\le \alpha!\,n'^3\sum_x q_{A_x}^2\sum_{\varnothing\ne T\subseteq A_x,\ \text{signs match }x}w(T)
=\alpha!\,n'^3\sum_x q_{A_x}^2\Big(\frac1{q_{A_x}}-1\Big)
=n'^3\,D.
\tag{5}
\]
Together with (2), `R_coh(He_α)≤n'^3`. Orthogonality of distinct multi-indices `α` in the product-Gaussian measure (earlier report eq. (1.2)) extends the bound to every mean-zero coarse `g=∑a_αHe_α`: numerator and denominator split orthogonally over `α`, so `R_coh(g)≤n'^3`. Sharpness `C_*≥1` is attained by adjacent collinear pairs (`R_coh=n'^3` exactly for all tested degrees; verified in `checks.py`), and single-edge modes give `(2^m-2)/(2^m-1)↑1`. Thus `C_*=1`.

**Why this avoids the cross-`A` gap.** The proof never asserts `A≠A'` orthogonality; it retains all positive compatible cross terms via the exact subset expansion (3) and absorbs them by the per-tag frequency `≤n'^3`. Note the abstract inequality uses only (i) the exact Gram (1), (ii) `q_e≤1/2`, and (iii) the signed-tag frequency bound; geometry beyond (iii) is unnecessary.

## 3. Certified exact checks and red-team audit

`python3 checks.py > checks.log` gives **16 PASS / 0 FAIL** (exact `Fraction`): cross-`A` `±1/8`; single-edge laws `0,2/3,6/7,14/15`; adjacent collinear pair `R=n'^3` for degrees `(1,1),(2,2),(1,2)`; aligned transverse pair corrected values `1/11,55/111,11/35` at `n'=4`; 4-star `1044495/1049536`; an 8-edge dense fan and a mixed L-configuration where the exact tag-expansion certificate `P≤n'^3 D` is verified by enumerating signed-tag subsets and tag frequencies; abstract 3-edge triangle hypergraph frequency `4` with `R=10/3≤4`. `checks.log` reproduces all values.

**Audit/errata.** (i) earlier report/117 and earlier report/360/368 `A`-seam orthogonality is false (exact `1/8` witness; confirmed by earlier report/156/158/160/162/163/166/167/169/170). (ii) earlier report's claim of a "sign-Gram `C=1` proof" is mislabelled/invalid in its justification, but its conclusion is now `PROVED` by §2. (iii) The finite corrected transverse-pair values of earlier report/166 (`55/111,11/35,73/137` at `n'=4`) supersede earlier report's no-cross table; asymptotic limits `2/3,6/7,62/63` survive. (iv) Consumer transfer: with the now-proved `C_R=1`, the conditional chain of earlier report/166/167 improves from `κ≤α_D/n_{j-1}` to `κ≤α_D/(2n_{j-1})` (and `κ≤α_D C_L/n'^2` under weighted denominator bound `L≤C_L/n'`); uniform fibre margin `α_D`, weighted `(W)`, seam/common-mode elimination, and actual 4D SU(2) Wilson coherence remain `OPEN` (no Tier/Clay claim). (v) earlier report's weighted 4-star lower bound `K_W≥1` is unaffected and sharp upper `K_W≤1` follows conditionally on its Lemma L; our theorem supplies its previously unproved `R_coh≤n'^3` input unconditionally in the product-Gaussian testbed.

**Exact labels:** signed-tag expansion + frequency proof of product-Gaussian `R_coh≤n'^3` all chaos, sharp `C_*=1`, exact finite checks, corrected Gram `±1/8`/pair/star values = `PROVED`; `A`-seam orthogonality = `COUNTEREXAMPLE` (to that proof step); earlier report sign-Gram justification = invalid (conclusion `PROVED` by new proof); weighted `(W)`, uniform `α_D`, common-mode elimination, actual 4D SU(2) Wilson coherence/M2/mass gap = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
