# Clean-Room Replay Audit of C16-C20 Finite Cores and Cross-Campaign Headline Computations

## Summary

Independent pure-stdlib replay of the finite cores in the C16-C20 suites confirms the Q8 and 4D `Z_2` flat-connection cores, the K=4 and K=5 Prouhet-Tarry-Escott transfer-matrix spectra, the six-plaquette star-kernel cumulants and certified values, and the finite-volume `L=2` torus Hessian spectrum. The replay also exposes three defects:

1. **Corrected 2D `Z_2` Wilson table (`ERRATUM`; corrected values `PROVED`).** The reported rational values are computed with plaquette weight `(Q-1)^{F-N}`, i.e. `q = 1/(Q-1)`, not `q = 1/Q = e^{-2β}`. The printed `L=2, q=1/10` value `90774/376187` is the value at `q=1/9`; the true `q=1/10` value is `65286400/328662803`. The theorem, scope and all other finite cores of that report reproduce exactly.
2. **Invalid Hessian saturation witness and exact `β_CD=1/12` claim (`COUNTEREXAMPLE` / `ERRATUM`).** A reported claim that the global bound `Hess V_β ≥ -24β g` is saturated by the constant tangent field `X_e=A` on the `L=2` torus is false: at the all-`-I` plaquette configuration the four transported variations per plaquette are `(A,A,-A,-A)`, giving `S=K=0` and `Hess=0`. The claimed sharpness and the exact canonical-metric threshold `β_CD=1/12` are withdrawn. The lower bound `-24βg` remains valid but not sharp; `CD` holds for `β<1/12` and fails for `β>1/8`; the exact `β_CD` remains `OPEN` in `[1/12,1/8]`. The finite-volume spectrum at the all-`-I` configuration is confirmed: per colour `{0:19, 4:12, 8:18, 12:12, 16:3}`, bottom eigenvalue `-16β` of multiplicity `9` across three colours, horizontal harmonic nullity `12`.
3. **Unpropagated variance coefficient (`ERRATUM`, stale artifact).** A queued public note and its certificate still state the variance correction `-β^6/128`; the adopted correction is `-β^6/256` in the `χ_{1/2}` convention and `-β^6/1024` for the half-trace `W=χ_{1/2}/2`. The stale value matches neither convention and the certificate passes only because it checks the wrong expected value.

No toy-to-Wilson promotion was found in the audited cores: 2D/finite-group/finite-model/local finite-volume scopes are labelled correctly, and actual four-dimensional SU(2) Wilson continuum, existence, mass-gap and Clay targets remain `OPEN`.

## Scope and constants

- Scope: clean-room replays from printed definitions of finite cores and headline constants across the C16-C20 suites, plus artifact and errata line locks. No new continuum, mass-gap or Clay claim.
- Corrected 2D `Z_2` ratios at `q=1/Q`: `L=2`: `q=1/10`: `65286400/328662803 ≈ 0.198642497`; `q=1/100`: `64012800640000/30028006600280003 ≈ 0.00213176990`; `q=1/1000`: `64000128000064000000/3000028000066000028000003 ≈ 2.13331769e-5`. `L=3`: `q=1/10`: `7934481624/14138646127 ≈ 0.561191047`; `q=1/100`: `720720144008160024/100390234046202610027 ≈ 0.00717918581`.
- Q8 2D core: `40` gauge-fixed flat reps, `20 480` flat connections, `22` conjugacy classes, `81 920` exterior keys, `0` conflicts. 4D `Z_2`: `curl` ranks `45/240`, flat dimensions `19/84`, pure-gauge `15/80`, holonomy rank `4`, `16+162` exterior pairs with `0` violations.
- Minimal-dimension PTE pairs: K=4 traces `(50,720,11600,195684)`, mismatch `+25200` (`63/781250`); K=5 traces `(120,2932,79920,2307556,68835600)`, mismatch `-1209600` (`-7/17280000`); both gap ratios `>4`.
- Star kernel: `G(y)=y²/2-y⁴/24+y⁶/144-y⁸/720+13y¹⁰/43200+...`; `C_2=4x²-(100/3)x⁴+(2408/9)x⁶+...`, `C_4=-16x⁴+(640/3)x⁶-(9856/5)x⁸+...`, `C_6=320x⁶-3584x⁸+(163072/5)x¹⁰+...`; polynomial certificate `c_3=7680`, all `c_r>0` for `r≥3`; `C_6(1/4)≈0.04356876275057429318`, `C_6(1/2)≈0.93865207189493916267`, `C_6(1)≈8.32285603583548566050`; `C_4(63/100)<0<C_4(127/200)`.
- Files: `replay.py` (pure Python 3 stdlib, no producer imports, no workspace reads), `replay.log` (`RESULT PASS=68 FAIL=0`, deterministic; two runs byte-identical), `sha256.txt`.

## 1. Corrected 2D `Z_2` finite-volume Wilson table

For 2D `Z_2` Wilson weight `μ_β(U) ∝ exp(β Σ_P χ(P)) = e^{βF} e^{-2βN} ∝ q^N` with `q=e^{-2β}` and `N` the number of nonflat plaquettes, the exact weight at `q=1/Q` is proportional to `Q^{F-N}`. The source check script instead uses `(Q-1)^{F-N}`, the weight at `q=1/(Q-1)`. Clean-room enumeration of all `2^{2L^2}` configurations grouped by anchored-link exterior patterns reproduces every printed rational exactly with base `Q-1` (five independent checks) and gives the corrected values above. The `β=0` product control (`q=1`, ratio `2`) is unaffected.

| `L` | claimed `q` | printed rational (actual `q=1/(Q-1)`) | corrected exact rational at `q=1/Q` |
|---|---|---|---|
| 2 | 1/10 | 90774/376187 | 65286400/328662803 |
| 2 | 1/100 | 156945379734/72158095357367 | 64012800640000/30028006600280003 |
| 2 | 1/1000 | 165669495337997334/7750290793476585748667 | 64000128000064000000/3000028000066000028000003 |
| 3 | 1/10 | 1136561/1722987 | 7934481624/14138646127 |
| 3 | 1/100 | 216488992197101/29556737722149867 | 720720144008160024/100390234046202610027 |

**Action:** correct the five table entries/labels (report, public copy and check script); retain the theorem and all other finite cores.

## 2. Hessian saturation witness and `β_CD` adjudication

The disputed claim states that on the `L=2` periodic torus, the configuration `U*_{(x,μ)}=(-1)^{Σ_{ν>μ} x_ν} I` (all 96 plaquettes `-I`) and the constant tangent field `X_e=A` attain `Hess V_β(X,X) = -1536β|A|² = -24βg(X,X)` exactly, yielding the exact canonical-metric threshold `β_CD=1/12`.

**Refutation.** For the plaquette holonomy `U_p=U_{l1}U_{l2}U_{l3}^{-1}U_{l4}^{-1}` at `U*` (`±I`, trivial adjoint transport), a link tangent field `X_e` induces transported variations `B=(X_{l1}, X_{l2}, -X_{l3}, -X_{l4})`. For the constant raw field `X_e=A`, `B=(A,A,-A,-A)`: `S=0`, `K=0`, so `Hess V_p=β(p_0|S|²-2p·K)=0`, and total Hessian is `0`, not `-1536β|A|²`. The source check hardcodes `A_i=(A,A,A,A)` per plaquette, which no torus link field realises. Moreover, the valid local inequality `Hess V_p ≥ -4βr_p²` sums to `Hess V_β ≥ -24βg`; equality requires equality on every plaquette, hence `P_p=-I` and `B_1=B_2=B_3=B_4` on all plaquettes. On the `L=2` torus the three independent equations per plaquette form a `288×64` integer system of rank `64/64`, so only `X=0` solves it. Thus `-24βg` is a valid lower bound but is not attained by any nonzero tangent field.

**Exact spectrum at `U*`.** Fourier decomposition over `k∈{0,π}^4` of `Q=d^*d` gives per colour `{0:19, 4:12, 8:18, 12:12, 16:3}` (rank `45`, nullity `19`); across three colours the bottom is `-16β` with multiplicity `9`, plus `57` zero modes (`45` gauge + `12` horizontal harmonic). All 96 plaquettes are `-I` with `24` minus links.

**Corrected status.** Retain: sharp per-plaquette envelope `4`, global lower bound `Hess V_β ≥ -24βg`, `CD(ρ,∞)` for `β<1/12` with `ρ_β=2-24β`, failure for `β>1/8` at `U*`, and the bracket `1/12 ≤ β_CD ≤ 1/8`. Withdraw: "sharp global `-24βg`", the constant-field saturation witness, and "exact `β_CD=1/12` / failure for every `β>1/12`". The exact `β_CD` remains `OPEN`.

## 3. Stale variance-coefficient erratum

The cube-cluster correction report, its public note, certificate script and queued public package still assert variance correction `-β^6/128`, and its certificate reports `66/0` because the variance check asserts that wrong expected value. The independent audit adopted by the campaign shows the correction is `-β^6/256` in the `χ_{1/2}` convention and `-β^6/1024` for half-trace `W=χ_{1/2}/2`; the stale `-1/128` matches neither convention (`(-1/256)/4 = -1/1024`). The mean correction and the refutation of the inherited finite-lattice identity stand. **Action:** correct the variance coefficient and the check before the queued public package is committed.

## 4. Confirmed clean-room replays

- **PTE transfer-matrix pairs.** K=4 spectra `{19,15,11,3,2}` vs `{18,17,9,5,1}`: equal `p1..p4=(50,720,11600,195684)`, `p5` difference `+25200`, normalized `Z_5` difference `63/781250`, characteristic polynomials `x^5-50x^4+890x^3-6700x^2+19629x-18810` and `...-13770`, `(19/15)>(18/17)^4` (`gap` ratio `>4`). K=5 spectra `{32,31,21,19,9,8}` vs `{33,29,24,16,11,7}`: equal `p1..p5=(120,2932,79920,2307556,68835600)`, `p6` difference `-1209600`, normalized `Z_6` difference `-7/17280000`, characteristic polynomials `x^6-120x^5+5734x^4-138720x^3+1779289x^2-11395560x+28498176` and `...-11395560x+28296576`, `(33/29)>(32/31)^4`. Parent PTE identities `(1,11,12)` vs `(4,9,13)`: `p2=266`, `p4=35378`, `p6` difference `-604800`; raw K4 `{-8,-7,1,5,9}` vs `{-9,-5,-1,7,8}`: `p1..p4` equal, `p5` difference `+25200`.
- **Star kernel.** `P(t)=(1+36t)(1+4t)^{15}-(1+16t)^6` has `c_0=c_1=c_2=0`, `c_3=7680`, `c_4=414720`, `c_5=9363456`, all `c_r>0` through `r=16`. Positive-series rational intervals plus 90-digit logarithm brackets give `C_6(1/4)∈[0.04356876275057429318,0.04356876275057429319]`, `C_6(1/2)∈[0.93865207189493916266,0.93865207189493916267]`, `C_6(1)∈[8.32285603583548566050,8.32285603583548566051]`; `C_4(63/100)≈-0.0014366553462323535<0`, `C_4(127/200)≈+0.00314827732962308968>0`.
- **Torus/Hessian geometry.** `64` links, `96` plaquettes, incidence `6`; `U*` makes all `96` plaquettes `-I` with `24` minus links; exact `Q` spectrum as in §2.

## 5. Scope audit

| Source claim | Claimed scope | Verdict |
|---|---|---|
| 2D `Z_2` finite testbed; finite-group flat sector; actual UV wing `OPEN` | finite testbed / finite group | Scope labels PASS; table `q`-label erratum |
| Minimal-dimension transfer-matrix model class; actual Wilson `OPEN` | finite-dimensional model | PASS, values confirmed |
| Local finite-volume 4D SU(2) Wilson star kernel; continuum/gap `OPEN` | local finite-volume | PASS, values/signs confirmed |
| Finite-volume canonical-metric curvature; continuum/Clay `OPEN` | finite-volume actual Wilson | Valid lower bound retained; sharpness/exact `β_CD=1/12` refuted |
| Finite-lattice strong-coupling expansion; continuum `OPEN` | finite-lattice | Mean/scope PASS; variance constant stale in artifacts |

No audited result promotes a toy, 2D, finite-group, finite-model or conditional claim to an actual four-dimensional SU(2) Wilson theorem. Actual-Wilson continuum/existence/mass-gap/Clay targets remain `OPEN`.

## 6. Reproducibility

`replay.py` is pure Python 3 standard library, imports no producer code, reads no workspace files, and embeds only definitions and constants printed in the audited reports. Exact `fractions.Fraction`/integer arithmetic is used throughout; certified star-kernel values use positive-series rational intervals for `F(y)=I_1(2y)/y` with a geometric tail bound and 90-digit `Decimal` logarithm brackets. `python3 replay.py > replay.log` produces `RESULT PASS=68 FAIL=0`; two runs are byte-identical (`sha256.txt` pins both files).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
