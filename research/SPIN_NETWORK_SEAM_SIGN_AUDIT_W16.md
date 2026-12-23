# Certified spin-network sign audit at Z^4 seam weights 12 and 16

**Labels:** `PROVED` (exact finite algebra/computation), `AUDIT`/`ERRATUM`, `OPEN`. All actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and mass-gap targets remain `OPEN`; no 4D Wilson theorem is claimed.

## Result

For finite Z^4 mod-2 closed connected plaquette supports A, let `Amp_A(k_p)=∫∏ χ_{k_p/2}(U_p)dU` and `B_exact(A)=2^{|A|}Amp_A(1,...,1)`. Re-evaluating the complete report finite Z^4 seam lists with the orientation-aware exact evaluator `sn_v3` (calibrated by single-plaquette `∫χ^4=2` and the 2^4 coordinate plane `1/16`) gives strictly positive fundamental amplitudes for all 3,216 seam supports of weights 12 and 16:

| weight | type | classes | degree profile | `B_corr` | legacy |
|---:|---|---:|---|---:|---:|
| 12 | isolated seam (two cubes) | 120 | `(deg2=22, deg4=1)` | 16 | 16 |
| 16 | isolated seam (6,10) | 2880 | `(deg2=30, deg4=1)` | 16 | 16 |
| 16 | meeting seam (6,10) | 192 | `(deg2=28, deg4=2)` | 16 | `176/9` |
| 16 | meeting seam (1,5,5,5) | 24 | `(deg2=24, deg4=4)` | 32 | `1376/27` |

Weight-12 sum `1920`; weight-16 corrected sum `49920` (legacy `459520/9`, excess `10240/9 = (8/27)·3840`). An independent exact invariant-projector evaluator (`spin_integral_v185`) reproduces one representative of every corrected bucket (`B=16` for weight-12, `16` for weight-16 1-seam and 2-seam, `32` for 4-seam). Checks: 18 PASS / 0 FAIL, including corruption tests asserting the legacy buckets and discrepancy.

## Erratum for report / SEAM_ENUMERATION

The weight-16 meeting-seam `B_exact` values in report are legacy orientation-walk artifacts. Corrected replacements: `176/9→16` (192 supports) and `1376/27→32` (24 supports); meeting-seam sum `44800/9→3840`; total weight-16 seam sum `46080+44800/9→49920`. `B_pos_conn`/`B_pos_all` are positive pairing sums and unchanged; marked upper bounds remain conservative but are no longer sharp. All corrected amplitudes remain positive; no sign flip occurs.

## Corollary and scope

Combining the 3,216 seam supports with the 1,594 embedded Z^4 supports of weight `≤16` (all links degree 2; uniform-spin collapse gives all-spin `I(A;β)>0`), every one of the 4,810 Z^4-embeddable mod-2 closed connected supports of weight `≤16` has strictly positive all-fundamental amplitude. This extends the lattice positivity frontier from weight 10 to weight 16; no lattice negative `I(A)` is found through weight 16.

Open: full-spin/mixed-label positivity at seam weights 12 and 16 (weight-12 two-cube seams reduce to uniform `(j,k)` labels; single-face mixed labels vanish by degree-2 freezing); weight `≥18`; non-mod-2 sectors; bridge to coarse kernels `(BL)/(X_avg)/(H2)`. `(CF)_SN` uses absolute values of signed recoupling amplitudes; finite positivity does not prove it. Reproduce with pure-stdlib scripts in the working directory (`audit_z4_w12_seam.py 12|16`, `checks.py`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
