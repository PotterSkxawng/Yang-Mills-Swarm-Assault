# report (C24) - Independent certified-replication engine and report audit

**Slot:** report (Campaign C24, C00 Chief) · **Wave:** report · **Workdir:** `the working archive`
**Pure-stdlib reproducible package:** `certlib.py` (exact rational/interval/Sturm/Bessel/series engine), `audit.py` → `audit.log` (**62 PASS / 0 FAIL**), `ritz84.py` → `ritz84.log` (**18/18 distinct inertia thresholds PASS**).
**Labels are stated once:** certified exact computations below are `PROVED` (finite/certified computation) or `NUMERICAL` where only decimals are quoted; every actual 4D SU(2) Wilson existence, mass-gap, principal-box, mass-gap route/II target remains `OPEN` (Clay `OPEN`).

## 0. Deliverable

A reusable pure-Python-3-stdlib certification engine and an independent replication of headline report constants, series, spectra, LPs, counterexamples and rational certificates across nine campaigns (C01, C02, C03, C04, C07, C08, C09, C10/C14, C12). No `the public repository` edits; no external packages; deterministic.

**Engine primitives (`certlib.py`).** Outward-rounded rational interval arithmetic (`Iv`) over `Fraction`; rigorous `exp` (Taylor + geometric, binary scaling with dyadic outward rounding), rigorous `log` (`2·atanh` with interval rounding and powers-of-2 reduction), rigorous `π` (Machin), rigorous Bessel `I_n(x)` enclosures (positive series + geometric tail); polynomial arithmetic with exact `Fraction` Sturm chains and rational bisection root isolation; exact rational linear algebra (`solve`, `inv`); exact truncated power-series arithmetic.

## 1. Independent replication ledger (all PASS)

| Campaign | Independent recomputation in `audit.py` / `ritz84.py` | Result |
|---|---|---|
| **C01** | Rebuilt exact K=84 pencils from the published monomial basis; fresh exact Fraction symmetric-pivot inertia on all 18 distinct thresholds in `U84_a1.json`; exact rational β=1 and β=23/250, 93/1000 trace bounds | 18/18 inertia checks `nn≥j+1`; B₈₄(1)=7.01804307×10⁻², B/δ_ub=574.882999; β=23/250 ratio 1.03229, β=93/1000 ratio 1.07504 - all reproduce report |
| **C02** | Exact rational verification of sharp compression extremizer (ρ=a/(2a−b), discriminant (ab)², eigenvalue = Ma²b/(2a−b)); tail identity (2√r+r)(2−√r)/√r = 4−r at r=1/100,1/4,1 | both identities exact |
| **C03** | Independent interval arithmetic for δ=e^(1/8192)−1, L=log(1/δ), L+log3, r_req(A=0) at K=3/2,5/4,1,7/8, and 2D SU(2) X_∞=log Σ e^{-(2/3)m(m+2)} | δ=1.2207776338377108e−4; L=9.010852311502157; L+log3=10.1094646; X_∞=0.131211355967372 |
| **C04** | Enumerated all 127 nonempty twist subsets under GL(3,2) (168 elements): 35 non-spanning; exact rational vertex-enumeration LP on all 9 orbits | 9 orbits; spanning table `(size,K,count)`: (3,3/2,28), (4,5/4,28), (4,1,7), (5,1,21), (6,1,7), (7,7/8,1) - exactly matches report |
| **C07** | Rebuilt 78-neighbour cube graph, exact independence polynomial, exact Sturm root isolation of P(−s), rational Bessel enclosures for w_cube(β)=4(I₂/I₁)⁶, all six β thresholds; independent report degree-2 Bessel certificate | n=78, shared {1:60,4:18}, edges 1062, degrees {22:12,24:48,34:6,42:12}; P=(1,78,1941,19624,88479,183258,170107,62136,7332), 532,956 sets, α=8; 8 simple roots, r_min=0.02419025249351126…; thresholds KP 1.402595540094249, Shearer 1.404348147437776, Dobrushin 1.717889646606186, local-zero 1.961620460494024, tree 2.144940249228308; w(2.2)=0.040165819655, w(14)=2.054804000623, ratio 84.943471; Σh=0.028462241012315, 5Σh=0.142311205, B_deg2=1.5388121061×10⁻⁵, tail 1.4038×10⁻¹⁴⁸ |
| **C08** | Exact rational margin test; interval root isolation of g(x)=1/4097; m_*(1/8192); literal UCA rational; seam S₈ amplitudes | rational margin 201277441/4504149265747968 exact; g(1/8192)=2.44125722019798e−4>1/4097; x_*=1.2204796621382701e−4; m_*=0.25009155; 1592/625>2/137; S₈=1/128,1/648,1/2187 |
| **C09** | Independent Fraction power-series recomputation of E_c1(β) through β¹⁸ (partial), split at β¹⁶; exact Borel K ledger; corrected area-16 sum; Machin π for c*=3π²/11 | β⁴…β¹⁴ match; β¹⁶=−3427667/11415217766400 = −4103867/11415217766400+161/2717908992; area-16=15007/4096 over 16568 supports; Borel cumulative K=−8372560; c*=2.691710291206; t_min(7)=2.635571<c*<3=t_min(6) |
| **C12** | Exact rational 4×4 Schur block; scalar extremizer invariants and Gram value; independent rational interval bisection and infinite-product bounds for boundary thresholds K₁** (p=1,2), optimizer root bracket 7/5<m*<14001/10000, Φ(7/5), log Γ∞, K₀ factor G₀ | α=4/3, β₀=2, κ=1/4, β=2<8/3; extremizer α=1, β₀=11/10, κ=1/10, β=11/9, δ²=11/90, Gram=77/60; K₁**(p=1)=0.594173794564…, K₁**(p=2)=2.0834488640…; Φ(7/5)=0.06324573>0.06324; log Γ∞(m*)=1.885232; G₀=2.38423103; Φ(1)=0.02652668 |
| **C10/C14** | Exact aligned-pair formulas; V₂ channel inequality; dense RP Gaussian rational; R9 sharp /4 K₁* | aligned pair 1/11 (n'=4), 4/21 (n'=6); R_coh<n'^3 for n'=2..29; dense RP 720/47 at N=16,V=1,M=16; K₁*=1/2 at n₀=2,a=0 |

## 2. Erratum found (non-material)

**E-C24-01 (report C12 report, scalar extremizer sentence).** report §1 writes for `(A,C²,D,B_c)=(9/100,1/100,10/9,99/1000)` that `S=1`. With the report's own definitions `S=A−CD⁻¹C*` and `D_A=D−C*A⁻¹C`, direct exact rational evaluation gives
`S = 9/100 − (1/100)·(9/10) = 81/1000`, while `D_A = 10/9 − (1/100)·(100/9) = 1`.
Thus the printed `S=1` should read `D_A=1` (equivalently `α=1/D_A=1`); all listed invariants `α=1, β₀=11/10, κ=1/10, β=11/9, δ²=11/90` and `Gram=77/60` are correct and unaffected. No theorem or downstream constant changes.

Display-precision notes (not errata): report's displayed `B_deg2 ≤ 1.538812106×10⁻⁵` is the 10-significant-digit rounding of the certified exact upper bound `1.5388121061…×10⁻⁵` (our tighter Bessel enclosure); report's optimizer table `log Γ∞=1.885232` is at `m*=1.4000636` (at the rounded sample `m=1.40006` one gets `1.8852339`).

## 3. Audit verdict and remaining OPEN

- **All replicated report headline constants/certificates passed** with exact rational or outward-rounded interval arithmetic; no material arithmetic discrepancy was found in the audited claims.
- **OPEN:** actual 4D SU(2) Wilson principal-box transfer, `(B°)`/`(B_tun)`, `(CTL)`, `(P)`, `E`, H2/BL/X_avg, mass gap and Clay - unchanged and untouched by these finite/certified replications.
- **Next-wave target:** extend the engine to replicate C02's certified `(1,1,1)` conditional brackets and C01's independent model-matrix derivation (beyond rechecking the published exact pencils), and package the `certlib.py` interval/Sturm primitives for Lean-rational-core cross-checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
