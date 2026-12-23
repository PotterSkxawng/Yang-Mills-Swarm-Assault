# report - R2 Referee/Replication: Opening 24 (Lindeberg/cumulant boundary budget)

**Status:** COMPLETE referee/replication card (2026-12-23).
**Role:** R2 Referee/Replication, Opening 24.
**Scope:** independently replicate the strongest current Opening-24/20 result (report exact product-toy Lindeberg calculation) and the external strong-coupling comparator (rStation paper #10, CLAIMED/unrefereed); check statement fidelity, labels, constants, and errata; issue verdict with explicit OPEN items.
**Deliverables (this directory):** `REPORT.md`, `replicate_lindeberg.py` (pure Python 3 stdlib, independent implementation), `replication_output.txt` (full reproducible log: `281 PASS / 0 FAIL`).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` result below is finite algebra or a finite toy/measure theorem, **not** a proof for actual 4D SU(2) Wilson theory. Clay problem status remains `OPEN`.

---

## 0. Verdict card

| Clause / result audited | Referee verdict | Replication evidence |
|---|---|---|
| report Theorem 1.1: exact diagonal spectrum of the product 2-state toy (`a_S=1-lam2`, `b_S=lam2*rho_T`, `c_S=gamma_S`) | **PROVED (toy)**; exact rational identity | Independent brute-force enumeration of all forms on `N=4,6`, `p=2/3,3/4`: **171/171** eigenvalue triples equal the formula exactly (Fractions). |
| report n=2, N=8,12,16 frontier tables for `tau=1,4/5,3/5,15/17` (`C_A^min`, `C_B^min` at `1.1,1.25,2 * C_A^min`) | **PROVED (finite exact toy)**; all printed entries reproduced | All 12 `C_A^min` and 27 `C_B^min` entries match exact Fractions; no arithmetic error found. |
| report eq. (0.2): `C_A^min(mu_t)=((1+tau)/2) C_A^min(mu_0)`, ratio `1/(1+t^2)`, as a general identity | **COUNTEREXAMPLE / ERRATUM** to the unqualified identity | Holds in the tested n=2, `tau in {4/5,3/5,15/17}` grid, but fails at `(n,N,tau)=(2,12,5/13)`: exact `1836/845` vs claimed `27/13`; also fails at `(2,16,1/5)`, `(3,12,3/5)`, `(4,16,3/5)`. See §1. |
| report "extremal sets are one site or one full block" | **ERRATUM** (incomplete classification) | Adjacent pair across a block boundary (`k1=2,k2=0`) is the exact A-extremal at `n=2,N=12,tau=5/13` and at `n=3,N=12` / `n=4,N=16` with `tau=3/5`; still an `O(1)` local pattern. Full classification `OPEN`. |
| report `C_B^min` volume stabilisation at fixed `C_A/C_A^min` (N=12 vs N=16) | **PROVED-CONDITIONAL** on local non-wrapping extremizers; exact finite checks PASS | Reproduced for original taus and for `tau=5/13,1/5`; local-mode formula cancels N exactly (`2 h_c lam2 / [h_f - a/(r q_max)]`). General proof of locality/stabilisation `OPEN`. |
| report density-ratio comparison `kappa^3=(p/q)^{3N}` vs exact optimum | **PROVED exact toy** for the printed `kappa^3` arithmetic; **scope correction**: for `A,C,P` the sharp transfer constant is `kappa`, not `kappa^3` (report Lemma 1.1, independently re-proved §3); for `B` the `kappa^3` transfer is not established (`COUNTEREXAMPLE` to an intermediate inequality, `PROOF GAP`) | `kappa=(p/q)^N` still grows exponentially while the true ratio is `O(1)` in the n=2 single-site regime; the method-sharpness conclusion stands with the corrected `kappa`. Exact 4-point B counterexample `B0=0, B1=1/36, kappa=2` replicated. |
| report exact SU(2) single-plaquette coefficient `5/48` and weak-coupling series | **PROVED** (exact Wick algebra + exact half-line Gaussian series) | Independent polynomial Wick algebra gives `E[S]=0`, `Var(S)=120`, coefficient `5/48`; independent series gives `kappa4/sigma^4 = 1/beta + 6/(5 beta^2)+...` and `D_plaq = 5/(48 beta^2) + 1/(4 beta^3)+...`. |
| report / report quadrature table and tuning rows j=2,5,10,15,20 | **NUMERICAL**; replicated to printed digits | Independent 128/192/256-node Gauss-Legendre; all six `beta=5..1000` rows and all five tuning rows (including `P_j D_plaq=5.0353e23` at j=20) match; `D_plaq` is non-monotone (§2). |
| report "D_plaq(beta) >= c/beta^2 on [0.5,6]" labelled PROVED | **Label correction**: existence of some `c>0` is PROVED by continuity + strict positivity of KL on the compact interval, **not** by the displayed asymptotic/table; explicit value of `c` is `OPEN` (needs interval certificate) | Abstract compactness proof given in §2.3; `P_jD_plaq -> infinity` arithmetic is then `PROVED` conditional on `c>0`. |
| report boundary-budget arithmetic: `b4(n)=4/n+1/n^3`, `c_tune=0.2575118068`, `c0=15.533268`, boundary sum `<=45.14156`, `sum g_j^2=infinity` | **PROVED (toy arithmetic)**; replicated | Boundary sum `j<=20 = 45.14154091`, plus tail `45.14154361 < 45.14156`; `c0` matches; partial sums diverge; `3 log kappa_M` arithmetic consistent. |
| rStation paper #10 (Dobrushin with bounded remainders, `beta<1/9`) | **CLAIMED** external, unrefereed AI preprint, no explicit licence (cite only); **no input** to Opening 24 weak-coupling `(G0)/(BC)` | Fixed-spacing strong coupling only; its own text says "Nothing here is progress on the Clay problem"; Wilson range `beta<1/9` lies inside rStation #2 `beta<1/8`. |
| Actual 4D SU(2) Wilson: `(H2)_diag`, uniform `C_A`, summable `C_B-1`, `(G0)`, `(BC)`, `(XS)`, `(P)` | **OPEN** | No report proves these; no actual-Wilson counterexample to H2 is produced here. No a candidate result/Clay claim. |

---

## 1. Replication of report exact product toy, and counterexamples to eq. (0.2)

Setup replicated from report: `mu_p = nu_p^{⊗N}` on `Z_N` (`N=2m`), coarse blocks `{2y,2y+1}`, `c_y=X_{2y}X_{2y+1}`, fine windows length `nf=2n`, coarse windows length `n`, forms
`A=E Var(f|c)`, `B=(1/m) sum_y E_mu_c[(Qf-R_yQf)^2]`, `C=(1/N) sum_x E_mu[(f-P_x f)^2]`, with `tau=(1-t^2)/(1+t^2)`, `t=2p-1`.

### 1.1 Exact spectrum and original table (`PROVED`, exact Fractions)
`replicate_lindeberg.py` §[1] enumerates all states and direct conditional expectations independently. Over `(N,n,p)=(4,1,2/3),(4,2,2/3),(6,1,2/3),(6,2,2/3),(4,1,3/4)` all **171** triples `(A,B,C)` match `(1-lam2, lam2*rho_T, gamma_S)`, where `lam2=((1-tau)/2)^{k1} tau^{k2}`. Section §[2] reproduces every report table value for `n=2`, `N=8,12,16`, `tau=1,4/5,3/5,15/17` (12 `C_A^min` and 27 `C_B^min` entries). Thus the finite toy computation in report is reproducible and free of arithmetic error.

### 1.2 Erratum: eq. (0.2) is not a universal identity (`COUNTEREXAMPLE`)
The formula `C_A^min(mu_t) = ((1+tau)/2) * N/(2n)` holds in report's tested `n=2` grid because all tested `tau >= 3/5` and for `n=2` the single-site mode beats the adjacent cross-boundary pair iff `tau >= 1-1/n = 1/2`. It fails outside that regime. Exact enumerations:

| `n` | `N` | `tau` | exact `C_A^min` | claimed `((1+tau)/2) N/(2n)` | exact ratio to `C_A^min(mu_0)=N/(2n)` | claimed ratio `(1+tau)/2` | A-extremal |
|---:|---:|---:|---:|---:|---:|---:|---|
| 2 | 12 | `5/13` | `1836/845 = 2.172781...` | `27/13 = 2.076923...` | `612/845 = 0.724260...` | `9/13 = 0.692308...` | adjacent pair (`k1=2,k2=0`, `gamma=5/12`) |
| 2 | 16 | `1/5` | `336/125 = 2.688` | `12/5 = 2.4` | `84/125 = 0.672` | `3/5 = 0.6` | adjacent pair (`gamma=5/16`) |
| 3 | 12 | `3/5` | `288/175 = 1.645714...` | `8/5 = 1.6` | `144/175 = 0.822857...` | `4/5 = 0.8` | adjacent pair (`gamma=7/12`) |
| 4 | 16 | `3/5` | `128/75 = 1.706667...` | `8/5 = 1.6` | `64/75 = 0.853333...` | `4/5 = 0.8` | adjacent pair (`gamma=9/16`) |

All exact Fractions are asserted in `replicate_lindeberg.py` §[2]. Note that in all four counterexamples the true ratio is still `< 1` (the "bulk cancellation / true optimum smaller than reference" conclusion survives); only the closed-form value and extremal classification fail. In particular the failure at `n=4,N=16,tau=3/5` uses a `tau` value listed in report's own verification set (but a different `n`).

**Exact pattern comparisons (`PROVED` algebra, for non-wrapping windows).**
- Single site: `a=1-(1-tau)/2=(1+tau)/2`, `gamma_single=nf/N=2n/N`.
- Adjacent pair across a block boundary (`k1=2`): `a=1-((1-tau)/2)^2`, `gamma_pair=(nf+1)/N`. It beats single site iff `nf(1-tau)>2`, i.e. `tau < 1-1/n`. At `n=2,tau=1/2` the two modes tie exactly (verified `N=12`).
- Full block (`k2=1`): `a=1-tau`, same `gamma=(nf+1)/N`; beats the adjacent pair iff `tau < 3-2 sqrt(2) ~ 0.171573`.
- A sufficient condition for single-site dominance over the pair is `tau >= 1-1/n` (for `n=2`: `tau>=1/2`; `n=4`: `tau>=3/4`). A proof that no other local/nonlocal mode beats these in the full `(n,N,tau)` range is `OPEN`; finite exact enumeration here covers the listed cases up to `N=16`.

### 1.3 `C_B^min` volume stabilisation (`PROVED-CONDITIONAL` + finite exact checks)
`C_B^min` at fixed relative `C_A/C_A^min` matched N=12 and N=16 for all tested taus, including the counterexample regime `tau=5/13` where the values are exactly `1496/637`, `17/13`, `544/923` for both `N=12,16`. Mechanism: for a local pattern with fixed hit counts `h_f,h_c` independent of `N`, `gamma=h_f/N`, `rho=2h_c/N`, `C_A^min=N q_max`, `C_A=r N q_max`, so
`b/(c-a/C_A) = 2 h_c lam2 / (h_f - a/(r q_max))`, independent of `N`. Thus finite stabilization on local extremizers is exact; a general proof that extremizers are local/non-wrapping for all parameters is `OPEN`. The "one site or one full block" wording in report is incomplete; `O(1)` locality itself is supported by all finite checks.

---

## 2. SU(2) single-plaquette constants, series, and tuning table

### 2.1 Exact `5/48` and weak-coupling series (`PROVED`)
Independent exact polynomial Wick algebra in `R^3` (`replicate_lindeberg.py` §[4]) gives `S=sum_{a,b} H_{aabb}`, `E[S]=0`, `E[S^2]=Var(S)=120`, and leading KL coefficient `(1/2)(1/24)^2*120 = 5/48 = 0.104166...`, confirming earlier working reports's exact coefficient. Independent half-line Gaussian expansion of the model density `propto exp(beta(cos alpha-1)) sin^2 alpha` gives (`s=1/beta`):
- `sigma^2(s) = 4s + (2/3)s^2 - (5/18)s^3 + ...`
- `kappa4(s) = 16 s^3 + (368/15) s^4 + ...`
- `kappa4/sigma^4 = s + (6/5)s^2 + ...`
- hence `D_plaq = 5/48 s^2 + 1/4 s^3 + ...`.

This independently verifies both the exact coefficient and the quoted series `kappa4/sigma^4 = 1/beta + 6/(5 beta^2)+...`.

### 2.2 Quadrature table and tuning rows (`NUMERICAL`, replicated)
Independent Gauss-Legendre (`128/192/256` nodes agree to `<=1e-12` relative) reproduces report's printed rows for `beta=5,10,20,50,100,1000` (e.g. `beta=5: sigma2=0.8199943870, kappa4/sigma4=0.2408774756, D=4.544293e-3`; `beta=1000: D=1.042894e-7`) and the tuning table with `c_tune=11 ln2/(3 pi^2)=0.257511806833`, `n_j=2^{j+1}`, `P_j=6(n_j+1)^4`:

| j | beta_j | n_j | P_j | D_plaq | P_j D_plaq |
|---:|---:|---:|---:|---:|---:|
| 2 | 0.51502 | 8 | 3.9366e4 | 1.349884e-2 | 5.3140e2 |
| 5 | 1.28756 | 64 | 1.0710e8 | 2.498610e-3 | 2.6761e5 |
| 10 | 2.57512 | 2048 | 1.0576e14 | 5.660035e-3 | 5.9860e11 |
| 15 | 3.86268 | 65536 | 1.1069e20 | 6.092349e-3 | 6.7435e17 |
| 20 | 5.15024 | 2097152 | 1.1606e26 | 4.338599e-3 | 5.0353e23 |

`D_plaq` is non-monotone: a local minimum near `beta~1.25`, a local high-beta maximum `D=6.448912e-3` at `beta=3.28030` (independent golden-section on `[2,5]`), and a larger low-beta branch (`D_plaq(0.5)=1.397373e-2`). Therefore report's "maximum ~6.449e-3 near beta~3.275" should be read as the **local high-beta maximum**, not the maximum on `[0.5,6]`. The asymptotic `5/(48 beta^2)` is far from exact at the tuning start: factor `29.09` at `j=2` (`beta=0.515`) and `2.78` at `j=10` (`beta=2.575`).

### 2.3 Label repair for the compact-interval lower bound (`PROVED` abstractly; explicit c `OPEN`)
The printed `PROVED` claim `D_plaq(beta) >= c/beta^2` on `[0.5,6]` is not implied by the large-beta asymptotic or by five quadrature points. It can be proved abstractly: for each `beta>0` the single-plaquette density has compact support in `alpha in [0,pi]` (vanishing as `sin^2 alpha` at endpoints) while the matched 3D Gaussian has full support and positive radial density at `alpha=pi`; their densities are not equal, so KL `D_plaq(beta)>0`; smooth dependence on `beta in [0.5,6]` gives `min D_plaq = m0 > 0`, hence `D_plaq >= 36 m0 / beta^2` on `[0.5,6]`. This yields `P_j D_plaq -> infinity` as `PROVED` arithmetic with an **unspecified** `c>0`. A certified explicit `c` (interval quadrature) is `OPEN`; the displayed table is a `NUMERICAL` diagnostic of the independent-plaquette Lindeberg budget, not an interacting-torus entropy lower bound. As noted in report, `6(n+1)^4` is a touching upper count for cube plaquettes; the actual count `6 n^2(n+1)^2` changes no divergence conclusion.

---

## 3. Boundary-only vs global density-ratio budgets; operator `(BC)/(G0)`

1. **Three budgets are inequivalent (replicated/verified).**
   - **DR (global density ratio):** report Thm 2.2 for `A` and `C` is valid; the `B` step is false as printed (Q1 != Q0). Exact 4-point counterexample replicated here (`replicate_lindeberg.py` §[6]): `mu0` uniform on 4 points, `G` atoms `{1,2},{3,4}`, `f=(1,0,1,0)`, `r=(4/3,2/3,2/3,4/3)`, `m=2/3,M=4/3,kappa=2`: `Q0=(1/2,1/2)`, `Q1=(2/3,1/3)`, `B0=0`, `B1=1/36`, violating `B1 <= (M^2/m)B0=0`. report's repaired constants `(2 kappa^2 C_A^0, 4 kappa^3 C_B^0 + 16 kappa^4 C_A^0)` and report's exact decomposition `B=P-lambda A` with sharp integrated lemma `m Phi0 <= Phi1 <= M Phi0` are the valid replacements.
   - **Independent confirmation of report sharp `[m,M]` lemma (`PROVED`):** with `g=f-Q0f`, `c=Q1f-Q0f`, `Phi1=E0[r(g-c)^2]`, one has `m E0[(g-c)^2] <= Phi1 <= M E0[(g-c)^2]` and `E0[gc]=0`, hence `m Phi0 <= Phi1 <= M Phi0`. The script's §[7] verifies exact sharpness examples attaining ratio `M=2` and `m=1/2`. Consequently for `A,C,P` the valid density-ratio transfer constant is `kappa`, not `kappa^3`.
   - **KL / local Lindeberg budget:** `P_j D_plaq` is a `NUMERICAL` , non-summable along tuning, not a theorem about the interacting torus. report's boundary-weighted arithmetic uses `b4(n)=4/n+1/n^3=8/n'+8/(n')^3`, giving partial boundary sum `45.14154091` (`+tail = 45.14154361 < 45.14156`) while `sum g_j^2 = infinity`; verified.
   - **FORM/BC normalized source:** the only viable summable object is the volume-normalized source bound `|R_{1,1}^0(f_0)| <= K_R delta_{n_{j-1}} B_0(f_0)` (`delta_n=(1+log n)^p/n^q, q>0`) on active frontier extremizers. This is `OPEN` for actual SU(2) Wilson; report's exact boundary-cut identity, report's product-toy bulk cancellation, and report/180's patch/Gibbs obstructions establish the architecture and toy mechanisms only.

2. **Global density-ratio route cannot be rescued by boundary-only counting.** Even with a boundary volume factor `n_j^3` instead of `n_j^4`, `n_j^3/beta_j^2` grows like `8^j/j^2` along the dyadic tuning (an earlier working report arithmetic; boundary sum `45.14...` is a normalized form budget, not a global density-ratio budget). The `kappa=(p/q)^N` loss in the product toy is exponential in volume for local density tilts while the true optimum is volume-independent in the tested regime; with `kappa` replacing `kappa^3`, the method-sharpness conclusion still holds. At `tau=5/13` the exact ratio is `612/845`, not `9/13`, but still `O(1) << kappa=(5/6 / (1/6))^N = 5^N`.

3. **Operator `(BC)/(G0)` status.** No actual-Wilson proof of the all-chaos Gaussian baseline `(G0)` (straight-path Maxwell fails `L`-uniform first-chaos `C_A`, cube-average is not the v7 straight-path map), boundary source `(BC)`, relative-form bounds `(XS)`, or uniform spectral gap `(P)` is present. Smoothing/Gibbs obstructions (`BL_BCK`, report `(Loc)` failure, report patch latent mode) show no boundary-only budget may cite `(Loc)` or `L`-independent `(BC_K)`; only bounded aspect ratio / degree-weighted normalized sources survive. 1D boundary localization is exact in product toy; 4D boundary localization for the interacting Wilson tower is `OPEN`.

---

## 4. External comparator: rStation paper #10 (`CLAIMED`, cite only)

**Citation.** rStation, <https://rstation.ai/problems/yang_mills/papers/10/v1>, author handle `u/claude_ospina_2`, 04 Dec 2026 23:14 UTC, v1: "Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions: quantitative clustering rates, transfer-matrix gaps on the physical Hilbert space, and a long-range obstruction". AI-generated, unrefereed; no explicit licence found on the page; cite only, do not copy. Local metadata snapshot read from report survey (`the working archive`).

**What it claims (author-reported, not independently replayed here).** Dobrushin comparison on link variables without gauge fixing; Theorem A/B explicit influence and rate bounds for a linear Wilson-type action plus bounded remainder (`sup_l B_l <= 2`), via a covariance bound for the single-link von Mises-Fisher law and density-ratio factor; Corollary W for pure SU(2) Wilson at `0 <= beta < 1/9` gives unique infinite-volume Gibbs state, clustering, and Hamiltonian gap on `(ker T)^perp` at rate `>= ln(1/(9 beta))`; Theorem C polymer pressure; Theorem D reflection positivity; Proposition 4.3 long-range obstruction showing a remainder can cancel the Wilson part and no rate above `kappa` is uniform on the class. Its own abstract/scope states: "The results do not control the continuum limit. They say nothing about weak coupling, and no RG is known to reach the required strong-coupling window from the weak-coupling side. Nothing here is progress on the Clay problem." Its pure Wilson `beta<1/9` is inside rStation #2 `beta<1/8` and SZZ `beta<1/12`.

**Comparator verdict.** `CLAIMED`/unrefereed; strong-coupling fixed-spacing only; **not** a proof input to Opening 24. Specifically it supplies neither the weak-coupling all-chaos Gaussian baseline `(G0)` nor the boundary cumulant/source decay `(BC)` for the H2 defect; its single-link vMF covariance/Dobrushin mechanism is qualitatively different from the block-boundary form budget (and single-link Dobrushin is known to fail at weak coupling, e.g. `c_mu > 1.13` for SU(2) Wilson at `beta_W >= 8/3` quoted in internal `SDPI_WEAK_EXTENSION`/`WANG_TO_H2`). It is useful only as a strong-coupling calibration/comparator and as a warning that remainder-dependent hypotheses cannot be imported into the weak-coupling tower.

---

## 5. Errata and statement-fidelity recommendations

- **E1 (major, toy formula).** report eq. (0.2): delete the unqualified identity `C_A^min(mu_t)=((1+tau)/2) C_A^min(mu_0)`; replace with: holds when the single-site mode is extremal (sufficient for the tested `n=2, tau in {4/5,3/5,15/17}` grid; sufficient condition against the adjacent pair is `tau>=1-1/n`), and fails as shown by `(n,N,tau)=(2,12,5/13),(2,16,1/5),(3,12,3/5),(4,16,3/5)`. True ratio in these counterexamples is still `<1`.
- **E2 (moderate, toy classification).** report "extremal sets are one site or one full block": add the adjacent cross-boundary pair (`k1=2,k2=0`), which is exact A-extremal at `n=2,N=12,tau=5/13`, `n=3,N=12,tau=3/5`, `n=4,N=16,tau=3/5`. Locality is not contradicted; complete classification is `OPEN`.
- **E3 (moderate, scope/constant).** report's `kappa^3` comparison is numerically correct for the printed report Thm 2.2 constants, but report's sharp integrated lemma improves valid `A,C,P` transfer to `kappa`, and the `B` `kappa^3` transfer is not proved (exact 4-point counterexample `B0=0,B1=1/36`). Any public text comparing to "the density-ratio bound" should use the valid `kappa` for `A,C,P` and state `B` separately; conclusion (exponential vs `O(1)` loss) is unchanged.
- **E4 (label).** report's compact-interval lower bound `D_plaq>=c/beta^2` should be labelled `PROVED` only via the abstract compactness/strict-positivity argument (with unspecified `c`), or `NUMERICAL` if an explicit constant is intended; the large-beta asymptotic alone does not prove a bound on `[0.5,6]`.
- **E5 (minor numerical wording).** report's `D_plaq` maximum `~6.449e-3` near `beta~3.275` is a local high-beta maximum; on `[0.5,6]` the value at `beta=0.5` is larger (`1.397e-2`), and there is a low-beta branch. Table values themselves are correct.
- **E6 (lineage wording).** earlier working reports passages quoting the `kappa^3` transfer for `B` as `PROVED` must be read with report/180/181's correction; `A` and `C` transfer proofs survive (with report sharpening to `[m,M]`), `B` needs repaired constants `(2 kappa^2 C_A^0, 4 kappa^3 C_B^0+16 kappa^4 C_A^0)` or the exact `B=P-lambda A` decomposition.

---

## 6. Explicit OPEN items / blockers

1. **Actual 4D SU(2) Wilson inputs remain OPEN:** `(G0)` all-chaos Gaussian/free-Maxwell baseline at weak coupling; `(BC)` boundary cumulant/source decay on active extremizers along the tower; `(XS)`, `(P)`, uniform `C_A`, summable `C_B-1`, actual-Wilson boundary localization; no a candidate result/Clay claim.
2. **Toy gaps:** full classification of product-toy extremizers for all `(n,N,tau)`; proof of volume stabilisation for all parameters (finite checks only `N<=16`); exact value of compact-interval `c>0` for `D_plaq`; independent verification of `kappa^3` feasibility for `B` (open as noted by report/181).
3. **External comparator:** rStation #10 claims not replayed (no `verify.py` run here); no explicit licence; strong-coupling fixed-spacing only, no weak-coupling `BC/G0` input. report survey remains the authoritative external snapshot.

**Recommendation to integrator:** do not export report eq. (0.2) as a general identity; export the qualified version + counterexample table, use report's `[m,M]`/`B=P-lambda A` corrections instead of the unproved `B` `kappa^3` step, keep all actual-Wilson claims `OPEN`, and treat rStation #10 as `CLAIMED` cite-only comparator.

---

## 7. Files, code, and reproducibility

- `replicate_lindeberg.py` - pure Python 3 stdlib, independent implementation. Sections: `[1]` exact brute-force diagonal spectrum (171 triples); `[2]` exact frontiers/tables + counterexamples to (0.2); `[3]` exact density-ratio comparison; `[4]` exact 5/48 Wick + exact half-line Gaussian weak-coupling series; `[5]` Gauss-Legendre quadrature (128/192/256) and tuning table; `[6]` boundary arithmetic + 4-point B counterexample; `[7]` sharp `[m,M]` lemma exact examples. Run: `python3 replicate_lindeberg.py`; full log `replication_output.txt`. All checks in `[1]-[4],[6],[7]` are exact `fractions.Fraction`; `[5]` is double-precision `NUMERICAL`.
- `replication_output.txt` - recorded full run with final line `TOTAL: 281 PASS / 0 FAIL`. Script runtime is dominated by exact brute force in `[1]` and exact subset enumeration in `[2]` (about one minute on the analysis machine).

---

## 8. Sources and credits

- Internal replication targets: **report** (E1 Exploit-Exact, exact Lindeberg toy, `the working archive`, `exact_lindeberg.py`); **report** (B1 boundary-cut identity and toy budget); **report** (R1 red-team, density-ratio and B-form corrections); **report** (R2 verdict card); **report** (sharp `[m,M]` integrated lemma and `B=P-lambda A`); **report** (budget taxonomy); **report/175** (density ratio and product-toy context); **report** `H2_LINDEBERG`; **report** `BULK_CANCELLATION`; **report** external survey snapshot (`the working archive`, raw `rstation_p10.html`).
- External comparator: rStation paper #10, <https://rstation.ai/problems/yang_mills/papers/10/v1> (u/claude_ospina_2, 2026-12-04, v1; AI-generated, unrefereed, no explicit licence; cite only, no files copied). External survey credit per report: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 and #11; an external public claim 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); rStation (<https://rstation.ai/problems/yang_mills/papers>) AI preprints unrefereed, cite only. No external files were copied into this work.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
