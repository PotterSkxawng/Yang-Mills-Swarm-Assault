# Chief Referee: Product-Gaussian Coherence Adjudication, Corrected Weighted Tables, and Wave Standards Audit

**Scope and labels.** All new `PROVED` statements below are exact product-Gaussian testbed algebra, finite-volume/finite-dimensional computation, or abstract model-class statements; none is an actual 4D SU(2) Wilson theorem. Labels: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Actual 4D SU(2) Wilson coherence, seam/common-mode, fibre margin, SDPI, continuum existence, mass gap and Clay remain `OPEN`.

---

## 0. Verdict

1. **Product-Gaussian coherence `C=1` is proved, but only by the pair-certificate repair, not by the earlier `A`-seam orthogonality proof.** The `A`-seam orthogonality step is false: for `alpha=(1,1)`, `<W_{e,+},W_{ef,++}>=+1/8 != 0`, so the earlier sign-Gram proof was gapped and its finite multi-edge table was wrong. The pair-certificate proof handles all nonzero cross-`A` Gram entries and proves `R_coh(g)<=n'^3` for every mean-zero coarse `g` in the 4D product-Gaussian straight-path testbed, sharply. This report independently re-derives and checks the proof (`1309` exact assertions) and reconciles conflicting campaign reports.
2. **Corrected finite coherence table.** Aligned transverse pairs, `n'=4,6,8` (limit): `He_1He_1 = 1/11, 4/21, 9/34 -> 2/3` (correct as originally printed); `He_2He_2 = 55/111, 92/189, 143/282 -> 14/15` (not `13/37, 20/63, 95/282`); `He_1He_2 = 11/35, 8/21, 43/98 -> 6/7` (not `1/5, 16/63, 31/98`); `He_3He_3 = 73/137, 100/219, 951/2170 -> 62/63` (not `415/959, 508/1533, 663/2170`). At `n'=214`, corrected `He_2He_2 = 80380/90201`.
3. **Corrected weighted star values.** The weighted coherence/star computations in two reports omitted the same negative cross-`A` terms. Corrected `R_w` for `k` orthogonal paths at one vertex, `alpha=(1,...,1)`: `k=2` perpendicular pair: `99/316, 243/668, 11/28, 723/1756` at `n'=4,6,8,10` (diagonal formula gave `131/316,...`); `k=3`: `11911/22496, 61351/103632, 195079/311232, 477607/735920`; `k=4`: `1044495/1572608, 3976709/5308224, 67076111/83885056, 51187203/61439680`. Corrected 4-star closed form for `n'>=4`:
   `R_w = (n'^6 - n'^3/4 + 15/256) / [n'^2 (n'^4 + 2n'^3 - 1/16)]`.
   The asymptotic `K_W>=1` lower bound and `K_W=1/4` refutation survive; the finite `n'=10` claim `>5/6` is false (`51187203/61439680 < 5/6`).
4. **Standards audit.** Across 235 wave reports: 0 missing labels, 0 unhedged mass-gap/Clay claims, 0 unhedged revival of retired constants. Public inbox snapshot: 300 submission dirs, 8 missing manifests, 41 multi-submission slots, 4 destinations with conflicting content, 62 duplicate-hash files, 0 title/summary overclaims. Campaigns C23/C24 had no landed report at snapshot; C25 had four non-overclaiming reports (all four check reruns exited 0).

---

## 1. Exact full Gram and counterexample to `A`-seam orthogonality (`PROVED`/`COUNTEREXAMPLE`)

For a coarse Hermite monomial `He_alpha(c)=prod_{e in S} He_{m_e}(c_e)` in the 4D product-Gaussian straight-path testbed (`b=2`, cube side `n'`), a contributing cube has cut set `A subset S` and signs `sigma in {±}^A`, with

`W_{A,sigma} = (prod_{e in A} lambda_e He_{m_e}(u_{e,sigma_e})) prod_{f in S\A} He_{m_f}(c_f) - (prod_{e in A} lambda_e^2) He_alpha(c)`, `lambda_e=2^{-m_e/2}`.

Factoring over edges gives (`PROVED`):

`<W_{A,sigma}, W_{B,tau}> / alpha! = P(A cup B) 1[sigma=tau on A∩B] - P(A)P(B)`, `P(A)=prod_{e in A} 2^{-m_e}`.

Thus blocks with distinct overlapping cut sets are not orthogonal. At `alpha=(1,1)`, `A={e}`, `B={e,f}`:

`<W_{e,+}, W_{ef,++}> = +1/8`, `<W_{e,+}, W_{ef,-+}> = -1/8`, `||W_{e,+}||^2 = 1/4`, `||W_{ef,++}||^2 = 3/16`.

The former `A`-seam orthogonality proof is therefore an `ERRATUM`/`COUNTEREXAMPLE`; the finite pair values derived from the diagonal-`A` formula are wrong. The corrected table is:

| `R_coh(He_aHe_b)/n'^3` | `n'=4` | `n'=6` | `n'=8` | limit |
|---|---:|---:|---:|---:|
| `He_1He_1` | `1/11` | `4/21` | `9/34` | `2/3` |
| `He_2He_2` | `55/111` | `92/189` | `143/282` | `14/15` |
| `He_1He_2` | `11/35` | `8/21` | `43/98` | `6/7` |
| `He_3He_3` | `73/137` | `100/219` | `951/2170` | `62/63` |

Independent exact verification (`referee_coh.py`, 1309 PASS / 0 FAIL) reproduces all 12 corrected entries and confirms that the diagonal formula yields the stale `13/37, 20/63, 415/959` values.

---

## 2. Pair-certificate repair theorem (`PROVED`, product-Gaussian testbed)

**Theorem.** In the 4D product-Gaussian straight-path testbed, for every mean-zero coarse `g` (all chaoses, all superpositions, all legal no-wrap tori), `R_coh(g) <= n'^3`. The constant is sharp.

**Proof.** By multihomogeneity reduce to `g=He_alpha`. Let types `i=(A_i,sigma_i)`, `u_i=N(A_i,sigma_i)/n'^3>=0`, `P_i=P(A_i)`, `d_i=P_i(1-P_i)`. Geometry gives the capacity constraints

`sum_{(A,sigma): e in A, sigma_e=s} u_{A,sigma} <= 1` for every `e in S`, `s=±`.

Then `R_coh(He_alpha) = n'^3 (u^T K u)/(sum_i u_i d_i)`, with `K_{ij}` the normalized full Gram above. For distinct compatible types define `C_{ij}=sum_{e in A_i∩A_j}(d_i/|A_i| + d_j/|A_j|)`. The pair certificate is `C_{ij} >= 2K_{ij}` (incompatible pairs satisfy `K_{ij}<0<=C_{ij}` trivially). For compatible types put `c=|A∩B|`, `a=|A|`, `b=|B|`, `x=a-c`, `y=b-c`, `P=P(A∩B)`, `P(A)=P Q_A`, `P(B)=P Q_B`. Then `Q_A<=2^{-x}`, `Q_B<=2^{-y}`, `d_i>=P Q_A(1-P)`, `d_j>=P Q_B(1-P)`, and `K_{ij}=P Q_A Q_B(1-P)`. It suffices that `c(2^y/(c+x)+2^x/(c+y))>=2`; using `2^t>=1+t`,

`c((1+y)/(c+x)+(1+x)/(c+y))-2 = [c(c-1)(x+y)+c(x^2+y^2)-2xy]/((c+x)(c+y)) = [(x-y)^2+(c-1)(c(x+y)+x^2+y^2)]/((c+x)(c+y)) >= 0`.

Multiplying the capacity inequality at `(e,sigma_i(e))` by `d_i u_i/|A_i|` and summing over `e in A_i` then over `i` gives `sum_i d_i u_i(1-u_i) >= sum_{i<j} C_{ij}u_i u_j`. Hence

`sum_i u_i d_i - u^T K u = sum_i d_i u_i(1-u_i) - 2 sum_{i<j} K_{ij}u_i u_j >= sum_{i<j}(C_{ij}-2K_{ij})u_i u_j >= 0`,

so `R_coh(He_alpha)<=n'^3`; sector decomposition and density extend to all `g`. Sharpness: single-edge `He_m` gives `(2^m-2)/(2^m-1) -> 1`, and adjacent collinear pairs give `R_coh=n'^3` exactly. QED.

The exact pair certificate is checked on degree patterns `(1,1),(2,2),(1,2),(1,1,1),(1,2,2),(2,2,2)` (min margins `3/32, 63/512, 7/128, 1/16, 31/1536, 9/256`), and the scalar identity on `c<=6, x,y<=8`, by `referee_coh.py` (1309 PASS). This is a product-Gaussian testbed theorem only; it does not prove Wilson coherence or any mass-gap routeI hypothesis.

---

## 3. Corrected weighted coherence/star arithmetic (`PROVED` finite)

Direct 4D anchor enumeration with the full Gram formula (instead of the diagonal-`A` formula) gives the corrected orthogonal `k`-star values `R_w` for `alpha=(1,...,1)`:

| `k`-star `R_w` | `n'=4` | `n'=6` | `n'=8` | `n'=10` |
|---|---:|---:|---:|---:|
| `k=2` perpendicular pair | `99/316` | `243/668` | `11/28` | `723/1756` |
| `k=3` star | `11911/22496` | `61351/103632` | `195079/311232` | `477607/735920` |
| `k=4` star | `1044495/1572608` | `3976709/5308224` | `67076111/83885056` | `51187203/61439680` |

For the 4-star (`n'>=4`), the corrected closed form is `R_w = (n'^6 - n'^3/4 + 15/256) / [n'^2(n'^4 + 2n'^3 - 1/16)]`; the previously printed numerator `n'^6+15/256` omitted negative cross-`A` contributions from single-cut versus all-cut cubes. Corrected 4-star `R_coh` at `n'=4` is `1044495/16399` (not `1048591/16399`). Collinear pair (`R_w=1/3`, `R_coh=64` at `n'=4`) and single-edge quadratic (`R_w=2/9` at `n'=4`) are unaffected and verified. The 4-star limit remains `1`, so `K_W>=1` and the refutation of `K_W=1/4` survive; the finite value at `n'=10` is below `5/6`, correcting a printed claim. `referee_weighted.py` passes 32/32 assertions.

---

## 4. Model-class no-go and finite-volume results from the moonshot campaign (triaged)

Four landed reports in the moonshot campaign were label-audited and their pure-stdlib checks rerun (all exit 0; no actual-Wilson overclaim):

- **Exact small-torus wrapping (`PROVED` finite-volume):** on the `2^4` SU(2) Wilson torus, `partial_2` over GF(2) has rank 45 and kernel dimension 51; no weight-2/3 closed 2-chains; 24 weight-4 coordinate 2-tori; `log Z_{2^4} = 96 log c_1 + 24(c_2/c_1)^4 + O(beta^6) = 12 beta^2 - (5/32) beta^4 + O(beta^6)`, wrapping defect `(3/32) beta^4 + O(beta^6)`; weight-6 census has 64 closed chains (8 cube boundaries, 56 wrapping); exact rational-interval Bessel/character certificates. Finite-volume only.
- **Moment-bootstrap no-go (`COUNTEREXAMPLE` abstract transfer class):** for every `K>=2` there are finite-dimensional positive transfer systems with identical autocorrelation moments through order `K`, same rank/dimension, one gapless (atom at `z=1`) and one gapped by `>= log((2K+2)/(2K+1))`; explicit rational `K=2,3` witnesses (Prouhet-Tarry-Escott pair). The inverse-function proof gives continuous gap-`eps` families at fixed moments. Abstract transfer class only, not a Wilson transfer matrix.
- **Sharp one-moment bound and rank threshold (`PROVED`):** for excited `b_s=Tr(T^s)-1`, `sE_1>=-log b_s`; under `X(s)<=1/8192`, `sE_1 >= log(1/(e^{1/8192}-1)) = 9.010852311502...`; rank `r` is determined by moments `b_1..b_r` via Newton identities, and Weyl bounds convert an operator-norm truncation tail into a gap bracket. Literal one-plaquette tensor Schmidt spectrum `s_j=(2/beta)I_{2j+1}(beta)` with multiplicity `(2j+1)^2`; finite-bond-dimension local obstruction certified at `beta=2.2`.
- **Independent replication verdict:** independent re-derivation of the coherence repair and SDPI/compression/series arithmetic (1679 checks), matching this report and flagging the pre-repair open status as stale.

---

## 5. Wave standards audit and required public corrections

**Report scan (235 reports).** Zero reports missing labels; zero tiny/skeleton; zero unhedged sentences claiming a proved/solved mass gap or Clay problem; zero unhedged revival of retired constants (`C=2`, `10/9`, `0.50832`, `1+14/n`, `3.3sqrt(V)`). All actual-Wilson targets remain `OPEN`; no breakthrough claim is made found.

**Public inbox snapshot (300 directories, 292 valid manifests).** 8 missing manifests; 41 slots with multiple submissions; 4 conflicting destinations (including one cross-slot collision); 62 duplicate-hash files; 0 title/summary overclaims; 1 Markdown manifest without labels.

**Required public corrections:**

1. **Hold/correct coherence certificate reports repeating the diagonal formula:** the reports claiming "orthogonal `A` blocks / sign-Gram `C=1` proved" and printing `13/37, 20/63, 95/282, 415/959, 508/1533, 663/2170` are wrong. Any associated rational "Lean core" is valid only as single-block sign-Gram algebra and cannot be applied across blocks without the full Gram and pair certificate; its report/table/commentary must be corrected or withheld.
2. **Pair-certificate repair report:** theorem valid; fix an intermediate printed `K_{ij}` expression to `K_{ij}=P Q_A Q_B(1-P)` and replace a stale `13/37` mention with `55/111` at `n'=4`.
3. **Weighted-coherence reports:** attach the corrected star/perp table and corrected 4-star closed form; retain the valid asymptotic `K_W>=1` result; correct the finite `n'=10 >5/6` claim.
4. **Pre-repair reports:** add an erratum noting that their `C_*=1 OPEN in [1,2]` status is superseded by the valid pair-certificate repair; retain their correct cross-`A` counterexample and corrected pair table.
5. **Earlier chief-referee report:** patch its "C=1 not proved" line to cite the repair, and withdraw its statement that the finite 4-star weighted arithmetic was verified. Its other cross-`A`, finite-table and errata findings stand.
6. **Reader-facing wave summary:** attribute `C=1` to the pair-certificate repair, not the refuted `A`-seam orthogonality proof, and use the corrected finite pair table.
7. **Inbox hygiene:** quarantine the 8 missing-manifest directories; resolve the 4 conflicting destinations (latest version per slot; single owner for the cross-slot file); export only the latest submission per multi-submission slot; exclude non-report manifests lacking labels from the public research index.

---

## 6. Reproducibility

Pure Python 3 stdlib deterministic checks written for this audit: `referee_coh.py` (1309 PASS / 0 FAIL: full Gram, counterexample, corrected/diagonal pair table, pair certificate, scalar identity); `referee_weighted.py` (32 PASS / 0 FAIL: direct 4D anchor enumeration, corrected star table and closed form, collinear/single-edge controls); `audit_global.py` (labels, overclaim/retired-term scan, inbox manifest/destination conflict audit, exit 0 with assertions). Reruns of landed report check scripts all exited 0 (`9942`, `1679`, `78`, `21`, `60`, `all assertions`, `all checks`, `52` passes respectively). No external unlicensed material copied; external credits unchanged from the public source ledger.

**Exact status.** Full cross-`A` Gram `(G)` and counterexample `+1/8`; pair-certificate repair theorem and product-Gaussian `C_* = 1`; corrected finite pair and weighted star tables; finite `2^4` wrapping theorem; abstract moment-bootstrap no-go/rank threshold and single-plaquette Schmidt obstruction: `PROVED`/`COUNTEREXAMPLE` in the stated testbeds/classes. Old `A`-orthogonality proof, stale pair table, diagonal weighted finite values: `COUNTEREXAMPLE`/`ERRATUM`. Actual 4D SU(2) Wilson coherence, seam/common-mode, fibre margin, SDPI, continuum existence, mass gap, Clay: `OPEN`. Unlanded formalization/certification-engine campaign outputs at snapshot: `OPEN`/unlanded.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
