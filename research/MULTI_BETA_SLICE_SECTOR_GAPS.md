# Certified multi-beta sector-gap brackets and neutral/weight-3 crossing on the truncated 4D SU(2) Wilson 1^3 slice

**Scope:** finite 4D SU(2) Wilson transfer operator on the spatial `1^3` torus with link representation labels `n_i<=4` (sector dimensions `285,3x192,3x134,96`), `N5` quadrature, at beta in {0.5, 0.7, 1.0, 1.3, 1.4, 1.45, 1.5, 2.0}. All interval and ordering checks use exact rational/integer arithmetic (`Q=10^70`, relative decimal-token allowance `PAD=10^-10`); tokens at beta=1.4 and 1.45 were generated with the same truncated N5 scheme and are SHA-256 bound in the certificate. Quadrature entries are floating/N5 and are not interval-certified. No principal-box, continuum, thermodynamic, mass-gap, or Clay claim is made.

**Certified files:** `multi_beta_slice_certificate.json` (machine-checkable exact certificate), `MULTI_BETA_SLICE_SECTOR_GAPS.md` (this report).

---

## 1. Result

For the `nmax=4`, `N5` truncated transfer matrix, conditional on each stored decimal token being within relative `10^-10` of the exact truncated matrix value, exact Bessel/exponential power-series enclosures with geometric tails, exact singlet-multiplicity trace tails, PSD compression bounds, and exact rational ratio comparisons certify the full-operator gap brackets below (display rounded from the exact certificate).

| beta | weight-1 orbit range | weight-2 orbit range | neutral first excitation `Delta_0` | weight-3 `(111)` | certified hierarchy |
|---:|---|---|---|---|---|
| 0.5 | [1.87759455, 1.87762027] | [3.78869619, 3.78871632] | [4.34904104, 4.34905096] | [5.73436636, 5.73438328] | w1<w2<neutral<w3 |
| 0.7 | [1.48754268, 1.48766984] | [3.01638108, 3.01647545] | [3.63192692, 3.63197667] | [4.58906063, 4.58913637] | w1<w2<neutral<w3 |
| 1.0 | [1.07792079, 1.07864630] | [2.20286912, 2.20337964] | [2.89321760, 2.89351619] | [3.38022382, 3.38061306] | w1<w2<neutral<w3 |
| 1.3 | [0.79138033, 0.79404999] | [1.63070793, 1.63253191] | [2.38546227, 2.38664085] | [2.52464964, 2.52599523] | w1<w2<neutral<w3 |
| 1.4 | [0.71452148, 0.71838271] | [1.47692903, 1.47955248] | [2.25075922, 2.25250832] | [2.29335623, 2.29527715] | w1<w2<neutral<w3 |
| 1.45 | [0.67889943, 0.68349725] | [1.40568579, 1.40880322] | [2.18860748, 2.19071781] | [2.18596280, 2.18823819] | w1<w2<w3<neutral |
| 1.5 | [0.64498352, 0.65042513] | [1.33790689, 1.34159038] | [2.12962613, 2.13215714] | [2.08364417, 2.08632523] | w1<w2<w3<neutral |
| 2.0 | [0.37781367, 0.40012739] | [0.81192086, 0.82707672] | [1.67678552, 1.68867030] | [1.28539320, 1.29630658] | w1<w2<w3<neutral |

Every row is backed by exact integer/Fraction comparisons in the certificate; each block certifies strict zero-flux `vacuum_ground`, all 22 pairwise group orderings, and disjoint orbit envelopes (the full per-sector brackets are in the certificate). Here `Delta_0=E_{0,1}` is the first neutral excitation and `E_wh` denotes all flux sectors of Hamming weight `h`.

**Neutral/weight-3 crossing.** At beta=1.4 the certified intervals give `Delta_0 in [2.25075922,2.25250832] < E_{111,0} in [2.29335623,2.29527715]`; at beta=1.45 they give `E_{111,0} in [2.18596280,2.18823819] < Delta_0 in [2.18860748,2.19071781]`. The same endpoint signs hold using truncated-well intervals alone (no tails). Since the finite-dimensional truncated transfer matrices depend continuously on beta, there is `beta* in (1.4,1.45)` where `Delta_0(beta*)=E_{111,0}(beta*)` in this truncated N5 family. Using only the archived seed endpoints gives the coarser bracket `(1.3,1.5)`. No exact root location or physical continuum crossing is claimed.

**Quadrature caveat.** Stored N5 entries have uncontrolled quadrature error: at beta=0.5 the same `nmax=4` N6 grid gives neutral gap `4.34630` versus N5 `4.34905`, a shift about `2.75e-3`, comparable to the beta=1.45 neutral/weight-3 separation `2.6e-3`. The refined `(1.4,1.45)` bracket is therefore a property of the fixed N5 scheme and may move under quadrature refinement; the coarse `(1.3,1.5)` bracket has separations `0.138` and `0.043`, an order of magnitude above that observed N5/N6 shift.

## 2. Method

1. **Exact interval engine.** `c_n(beta)=2 I_{n+1}(beta)/beta` and `exp(x)` are enclosed by exact rational power series with geometric tail majorants at scale `Q=10^70`; printed decimals are converted exactly to fractions and padded relatively by `10^-10`. This handles the `I_1(2)` series ratio exactly `1/2` correctly.
2. **Sector truncation tails.** With `T=D_c^{1/2} K D_c^{1/2}` and projection `P` onto `n_i<=4`, the complement norm obeys `||Q_e T_e Q_e|| <= mu_e = exp(3 beta) max_i c_{next} prod c_{e_j}`, and `Tr(Q_e T_e Q_e) <= delta_e = exp(3 beta) tau_e`. `tau_e` is enclosed using exact trivalent-singlet multiplicities `m(n_1,n_2,n_3)` for labels `<=16`, a union-bound remainder, and a weighted geometric tail covering all labels `>32`; multiplicity totals reproduce dimensions `15,99,421,1359` at `nmax=1..4` and nmax=4 sector dimensions `285,192,192,192,134,134,134,96`.
3. **PSD compression bounds.** With `tail_e=min(mu_e,delta_e) >= ||Q_e T_e Q_e||`: for top eigenvalues `lambda_max(PTP) <= lambda_max(T) <= lambda_max(PTP)+tail_e`; for the neutral second eigenvalue Cauchy interlacing gives the lower bound and the Fan-Pall principal-submatrix inequality gives the upper bound `lambda_2(T) <= lambda_2(PTP)+tail_e`. Ratios `lambda/lambda_0` are enclosed by outward scaled-integer division; `E_a<E_b` is proved exactly by `ratio_a.lo > ratio_b.hi`. Display decimals never enter a proof.
4. **PSD/Sturm witnesses.** Exact Sylvester and all-principal-minor tests certify the witness matrix `[[4,1,0],[1,4,1],[0,1,4]]`; exact Sturm chains certify its characteristic polynomial root counts `(0,3)=1,(3,5)=1,(5,6)=1,(0,6)=3` and the cubic `(x-1)(x-2)(x-3)` counts `(0,3/2)=1,(3/2,5/2)=1,(5/2,4)=1,(0,4)=3`.
5. **Verification and corruption tests.** An independent verifier recomputes every tail, `mu`, `delta`, `lambda`, ratio, ordering flag, crossing flag, source hash, and PSD/Sturm witness from the stored raw tokens and constants; it accepts the certificate with zero errors. The corruption suite applies 43 tampering families (schema, constants, hashes, raw tokens, sector bounds, ratios, displays, truncated ratios/flags, ordering flags, claims, crossing flags, engine witnesses, source-file tamper, forged certificate) and rejects all 43. The full check log is 81 PASS / 0 FAIL.

## 3. Interpretation and scope

- **Established:** exact conditional interval bounds and exact rational ordering for the finite `1^3`, `nmax=4`, N5 truncated transfer matrix across beta=0.5-2.0, and a certified neutral/weight-3 ordering switch in `(1.4,1.45)` for the same truncated N5 family.
- **Not established:** any actual 4D SU(2) Wilson principal-box or continuum gap value, ordering theorem, crossing, anisotropic thermal switching, `(P_sec)/(B_tun)`, or mass-gap statement. Quadrature error is not interval-bounded, and the `1^3` slice is a finite-volume truncated computation.
- **Consumer note:** reduced free-rotor ordering places the neutral excitation above weight-3 for all couplings; this finite Wilson slice instead has the neutral excitation below weight-3 through beta=1.4 and crossing above it near beta=1.45. Sector-budget analyses must use measured beta-dependent ordering rather than a fixed reduced-model hierarchy.
- **Open input:** actual-Wilson quantitative sector gaps at beta~1 require sector-resolved spectral or multi-time trace data with certified control of quadrature, cutoff, and continuum error at the principal box, plus a proof that the finite-slice ordering/crossing survives those limits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
