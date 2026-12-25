# Clean-room exact audit of harvested C18-L1 hot-opening constants and earlier report certificate provenance

## Integrator card

- **Ledger item moved:** C18-L1 (harvest earlier working reports hot openings into exact/certified decisions: coherence `C=1` repair, nonabelian/flat separators, 1027/1028, weighted forcing, moving CFN, K=210/238 Ritz, exact engines) and C18-L5 (certified-engine audit / stale-artifact repair). Status change: hot-opening constants `OPEN-UNVERIFIED -> CERTIFIED EXACT TABLE`; certified-engine provenance `CLAIMED BYTE-REPRODUCIBLE -> ERRATUM RECORDED (artifact mismatch; mathematical certificates survive)`. All actual 4D SU(2) Wilson inputs remain `OPEN`.
- **Opening exploited:** the eight report certified engines (`earlier report/393/401/403/405/406/420/462`) and the report hot-opening reports (`earlier report` K=238/210 Ritz and 1027/1028 boundary; `earlier report` corrected cross-A coherence formulas; `earlier report` clean-room engine table; `earlier report` flat-support rigidity and finite-group table; `earlier report` forcing frontier constants).
- **Exact claims / labels:**
  1. `PROVED` (finite exact arithmetic / certified rational-interval enclosures): a 46-check clean-room pure-stdlib audit reproduces the C18-L1 load-bearing exact constants and identities: tuned-box `delta, a_*`; `1027/1028` boundary `D(1026)>D(1027)>2/137>D(1028)`, `1027<q<1028`, exact finite-group `N_G` table and `45 ln 2 > 2/137`; K=238 full and K=210 even Ritz ratios/thresholds with sharp predecessor-grid witnesses; coherence closed forms and corrected 4-star/perpendicular tables; forcing/moving-CFN constants; report engine series/seam constants; earlier report precision erratum re-measurement.
  2. `ERRATUM` (new, non-mathematical provenance): the shipped earlier report `certificates.json` is not reproducible from the shipped `certify.py`. Rebuilding is deterministic across `PYTHONHASHSEED=0,1,2` (sha256 `3d142811...`), but differs from the shipped file (`81f0931e...`) at 82/1671 node endpoints and 15/15 interval summaries; 35 exact claims, 32 comparisons and metadata are identical. Both artifacts pass the standalone verifier (69 PASS / 0 FAIL). No mathematical claim changes; regenerate/re-verify the artifact or pin the builder revision.
  3. `ERRATUM` (numeric display, non-material): earlier report states the `C_1027` contrast ratio `D_full/D(1027)` is "numerically about 21269"; the exact value is `21375.2777...` (certified lower bound `> 20000` is correct).
- **Scope:** all certified results are finite exact algebra, finite enumeration, rigorous rational-interval enclosures, or reduced-model/restricted-class computations (constant-mode local-chart Ritz; restricted-flat finite-group layers; product-Gaussian/straight-path testbed; finite-dimensional transfer models). None is an actual 4D SU(2) Wilson existence, coherence, `(B0)`, `E`, or mass-gap theorem; all eleven actual-Wilson consumer targets remain `OPEN`; Clay `OPEN`.
- **Constants:** `delta in [0.0001220777633837710765, 0.0001220777633837710766]`; `a_* = 9.01085231150215730609079738967...`; `1027 < q = 1/(exp(2/2055)-1) = 1027.0000811030... < 1028`; `D(1027)-2/137 = 1.1522974e-9...`; `2/137-D(1028) = 1.41928619e-5...`; `N_G` table `C2:16 C3:81 C4:256 V4:256 C6:1296 S3:126 D8:736 Q8:736 A4:576 2T:5856`; `B238_lb/delta_ub = 684.827802336...`; `B210_lb/delta_ub = 671.583487917...`; `log(B238/delta) > 6.528581` (and `> 6.528`); thresholds `8839/100000`, `4421/50000`, `51/200`, `813/5000`, `511/2000`; `gamma_2=51/121`; `c_G=0.371511006688572...`; `c_*=0.058173899443211...`; `D_full/D(1027)=21375.2777...`.
- **Files:** `audit_c18l1.py` (clean-room audit script), `checks.log` (**46 PASS / 0 FAIL**), `corroborate_w39.log` (independent reruns: earlier report `71 PASS / 0 FAIL`; earlier report `94 PASS / 0 FAIL`), `rerun_405/` (deterministic rebuild and standalone-verifier transcripts).
- **One-line public summary:** A clean-room exact-rational audit certifies the harvested hot-opening constants (coherence, separators, 1027/1028, Ritz thresholds, forcing) at 46/0 checks and exposes a non-mathematical earlier report certificate-provenance mismatch while all certificates and 4D SU(2) Wilson targets remain properly scoped.
- **Opening -> result -> ledger change:** earlier working reports certified-engine constants and hot-opening reports -> independent 46-check certified table + one new provenance erratum + one minor display erratum -> C18-L1 exact-engine harvest certified; C18-L5 engine audit updated; no actual-Wilson input closed (still `OPEN`).

## 1. Method

`audit_c18l1.py` is pure Python 3 standard library, deterministic, and imports no prior engine. It re-derives from definitions with exact `Fraction`/integer arithmetic:

- certified rational-interval `exp` (halving + Taylor with geometric remainder), `ln` (`atanh` series with geometric tail), `pi` (Machin alternating series with remainder bound), and a 200-bit dyadic interval `exp` for the 237-state Ritz trace;
- exact brute-force enumeration of pairwise-commuting 4-tuples `N_G = |Hom(Z^4,G)|` for explicit multiplication tables of ten finite groups (`C2,C3,C4,V4,C6,S3,D8,Q8,A4,2T`);
- exact rational algebra for coherence closed forms, series/support identities, and forcing/toron constants;
- subprocess provenance test of the earlier report builder/verifier in isolated scratch copies (three hash seeds; shipped and rebuilt certificates verified separately).

Decimals appear only in printed diagnostics; no PASS condition uses floating point.

## 2. Certified hot-opening exact table (46 PASS / 0 FAIL)

| Group | Exact content certified | Label / scope |
|---|---|---|
| Tuned-box `S0.1-S0.3` | `delta=exp(1/8192)-1` rational bracket width `8.97e-59`; `a_*=log(1/delta)` bracket reproduces `9.01085231150215730609079738967...`; inherited earlier report `delta` bracket contains the exact bracket | `PROVED` finite analytic constants |
| 1027/1028 boundary `S1.1-S1.4` | `D(1026)>2/137` (margin `>1.422e-5`), `D(1027)>2/137` (margin `>1.152295e-9`), `D(1028)<2/137` (deficit `>1.419286e-5`), `1027<q<1028` via certified `exp(2/2055)` | `PROVED` exact restricted-flat finite-group boundary |
| Flat-support groups `S1.5-S1.9` | Exact `N_G` table for 10 groups matches earlier report; `N_G>=15|G|-14>=8|G|`, equality `N_G=8|G|` only `C2`; `45 ln 2>2/137`; retention `exp(2/2055)<1001/1000`, retain `<=1001/8000`, exclude `>=6999/8000`; `D_full/D(1027)>20000` exact certified, true value `21375.2777...` | `PROVED` finite-group finite-volume; `ERRATUM` display for "about 21269" |
| K=238/210 Ritz `S2.1-S2.10` | 36 even/210-state + 8 odd/28-state earlier report cluster brackets cover contiguously; certified trace enclosures give `B238_lb/delta_ub=684.827802336...`, `B210_lb/delta_ub=671.583487917...`; `Omega_allow(238,1)>6.528` and `>6.528581` using `X=10001/10000`; all-beta `(B0)` failure `beta>=8839/100000` (K=238 full) and `beta>=4421/50000` (K=210 even); added-potential thresholds `Omega_nz` at `beta>=51/200` (K=238) / `511/2000` (K=210), `Omega_1l` at `beta>=813/5000` (K=238); each immediate predecessor grid point certified non-failing | `PROVED` certified computation, reduced constant-mode local-chart model only |
| Coherence `S3.1-S3.6` | Aligned-pair closed forms `f1(n)=2(n-2)^2/[n(3n+10)]<2/3` (`2/3-f1=(44n-24)/(3n(3n+10))>0`), values `1/11,4/21,9/34`; `f2(n)=2(7n^2+4n+92)/[n(15n+162)]<14/15` (`14/15-f2=12(179n-230)/(15n(15n+162))>0`), values `55/111,92/189,143/282`, `f2(214)=80380/90201`; corrected 4-star/perpendicular closed forms at `n'=4,6,8` (e.g. 4-star `n'=4`: `R_w=1044495/1572608`, `R_coh=1044495/16399`; perpendicular `R_w=99/316`, `R_coh=1584/35`); earlier report 8-star `L=2/(n'+8)`, `R_w=2n'/(n'+8)`, `n'L>1` iff `n'>8`; sharp single-edge `(2^m-2)/(2^m-1)` | `PROVED` product-Gaussian / straight-path testbed finite algebra; earlier report/081 checks independently rerun 71/0 and flat-support 94/0 (`corroborate_w39.log`) |
| Forcing / moving-CFN `S4.1-S4.6` | Machin `pi` certified to 50-digit prefix; `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=c_*/c_G^2=51/121` exact; `B_L/A_L=17/(11pi^2)`; `A_L(3),B_L(3),A_L(13),B_L(13)` reproduce 15-digit report values; repaired sparse-spike exact lower bound `(1/6)ln(1+L_6)>6.796317` at `k=6`; `NUMERICAL` harmonic convolution `q=1,A=2,h=1` at `N=200000` gives `0.5868`, consistent with limit `1/A=0.5` and excluding uncorrected `1` | `PROVED` exact constants + finite bound; `NUMERICAL` corroboration; actual-Wilson `(SI+)`, `(C_const)`, `B_eff<=B_L` remain `OPEN` |
| report engine constants `S5.1-S5.4` | Area-18 supports `101616` (cumulative `122029`), weighted distribution `41081/16384`; `beta^16` split and `beta^18` partial/full difference; seam/Krawtchouk constants; earlier report precision erratum re-measured: only `14/32` brackets have width `<2^-350`, widest `2^-81.00` | `PROVED` finite algebra; `ERRATUM` confirmation |

## 3. New engine finding: earlier report certificate provenance mismatch (`ERRATUM`, non-mathematical)

Running the shipped `certify.py` on its shipped `certificates.json` does not regenerate that artifact:

- Shipped `certificates.json`: sha256 `81f0931e89373ee214fa996738dfef33896e26c5c93ee8b66a6f31e69107b483`.
- Rebuilt output with the shipped `certify.py`: sha256 `3d1428115a0f313cc1016496a792f47433a09cd52c93fddaab1b5c1922536de9`, identical across `PYTHONHASHSEED=0,1,2`.
- Structural comparison: both have 1671 PCI nodes, 35 exact claims, 32 comparisons and identical `meta`; 82/1671 node endpoints differ and all 15 `interval_summaries` differ. Over the 82 changed nodes the shipped artifact is about 70x tighter (median width `3.59e-42` vs `2.41e-40`), consistent with a different builder revision/precision rather than random drift.
- Both artifacts pass the standalone `verify_certificates.py` (`ALL CERTIFICATE CHECKS PASS`, exit 0; 69 PASS / 0 FAIL), and `exact_claims` and `comparisons` are byte-identical. Therefore every certified mathematical claim and every comparison survives; only the reproducibility claim "`certify.py -> certificates.json`" fails for the shipped pair. Repair: regenerate `certificates.json` with the shipped builder (and re-run the verifier), or record the builder revision/precision that produced the shipped artifact.

This root-causes the earlier manifest-rerun sha256 mismatch for this package; no other engine showed a certificate mismatch in that rerun.

## 4. Actual-Wilson decision per harvested opening

| Opening | Exact/certified decision obtained | Actual 4D SU(2) Wilson status |
|---|---|---|
| Coherence `C=1` repair | Product-Gaussian/straight-path corrected closed forms, `C=1` sharp table, 8-star `K_W>=2` / `L=2/(n'+8)` identity certified | `OPEN` - requires actual-Wilson all-`g` `R_coh<=n'^3` and weighted `(W)` beyond product/symmetric product laws |
| Nonabelian / flat separators | Exact `N_G` table, `45 ln 2` vs `2/137`, retention `1001/8000`, `D_full/D(1027)>20000` | `OPEN` for continuum Wilson; restricted-flat finite-group `1027/1028` boundary and finite-volume rigidity only |
| 1027/1028 | Exact finite-group rational boundary `D(1027)>2/137>D(1028)`, `1027<q<1028` | `OPEN` - not a finite-`beta` Wilson defect; Wilson threshold is dynamical `beta_c` |
| K=210/238 Ritz | Certified ratios and sharp grid thresholds for reduced constant-mode local-chart model | `OPEN` - principal-box `(B0)/(B_tun)`, non-zero-mode/holonomy transfer remain open |
| Weighted forcing / moving CFN | Exact constants `gamma_2=51/121`, `A_L,B_L` intervals, repaired spike bound; numerical `1/A` confirmation | `OPEN` - actual-Wilson `(C_const)`, `(SI+)`, `B_eff<=B_L`/`=B_L`, transient remain missing |
| Certified engines | 46/0 clean-room checks over shared constants; earlier report provenance erratum isolated; earlier report/360 checks rerun 71/0, 94/0 | No actual-Wilson input certified; all remain `OPEN` |

## 5. Reproduction

```sh
python3 audit_c18l1.py > checks.log 2>&1          # 46 PASS / 0 FAIL (from the submission directory)
python3 <w39-coherence-checks>/checks.py | tail -2 # PASS=71 FAIL=0
python3 <w39-flat-support-checks>/checks.py | tail -1  # 94 PASS / 0 FAIL
```

Final labels: `PROVED` finite exact/certified constants and identities; `ERRATUM` earlier report certificate-artifact provenance mismatch and earlier report numeric-display "about 21269"; `NUMERICAL` harmonic-convolution illustration; `OPEN` all actual 4D SU(2) Wilson targets and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
