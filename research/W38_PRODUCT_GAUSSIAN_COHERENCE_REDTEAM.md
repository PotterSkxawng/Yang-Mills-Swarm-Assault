# Full-Gram Audit of Product-Gaussian Coherence and Corrected Pair Table (report)

**Scope and labels.** All `PROVED` items are exact finite/rational algebra or explicit model-class (product-Gaussian/Gaussian, non-Wilson) theorems; actual 4D SU(2) Wilson targets remain `OPEN`. No actual-Wilson theorem is claimed.

## 1. Cross-A Gram audit and correction of the report adjudication table
For the 4D product-Gaussian straight-path testbed, the sign-Gram proof of `R_coh(g)≤n'^3` (`C=1`) used the claim `<W_{A,σ},W_{B,τ}>=0` for `A≠B`. This is false. For `g=He_1(c_e)He_1(c_f)` (`alpha=(1,1)`),
`<W_{e,+},W_{ef,++}>=1/8 ≠ 0`.
The exact full Gram formula (`PROVED`) is
`<W_{A,σ},W_{B,τ}> = alpha! * (t_{A∪B} δ_{σ=τ on A∩B} − t_A t_B)`, `t_X=∏_{e∈X}2^{-m_e}`.
Equivalently, an exact fine-Hermite channel identity decomposes numerator and denominator orthogonally over fibre patterns `b`, giving an exact full-Gram computation engine (pure stdlib).

Consequently the finite transverse-pair table printed in the report adjudication (`He_2He_2`: `13/37,20/63,95/282` at `n'=4,6,8`; `He_1He_2`: `1/5,16/63,31/98`; `He_3He_3`: `415/959,508/1533,663/2170`) is wrong because it omitted cross-A terms. Corrected values (`PROVED` exact):
- `He_2He_2`: `55/111, 92/189, 143/282` (`n'=4,6,8`); at `n'=214`, `80380/90201 = 0.891121` (not `0.8723`); limit `14/15` survives.
- `He_1He_2`: `11/35, 8/21, 43/98`; limit `6/7`.
- `He_3He_3`: `73/137, 100/219, 951/2170`; limit `62/63`.
- `He_1He_1`: `1/11, 4/21, 9/34`; limit `2/3` (unchanged).

## 2. Exact pair, star, chain theorems; status of `C=1`
For two aligned parallel transverse paths (displacement `d=2`, `N=(n'-2)n'^2`, `X=2n'^2`, `t_i=2^{-m_i}`), with `A0=t1(1-2t1)+t2(1-2t2)`, `B0=t1t2(1-2t1t2)`, `C0=t1t2[(1-2t1)+(1-2t2)]`, `D0=t1(1-t1)+t2(1-t2)`, `E0=t1t2(1-t1t2)`:
`R_coh/n'^3 = [ε²A0+(1-ε)²B0+2ε(1-ε)C0]/[εD0+(1-ε)E0]`, `ε=2/n'`. It is `<1` for finite `n'`, tending to `(1-2t1t2)/(1-t1t2)<1` (`↑1` as `m1+m2→∞`). For a star of `r≤4` coordinate edges sharing a coarse site, exact counts give `R/n'^3<1`, `→1`; the 8-edge in+out star and collinear chains attain `R_coh=n'^3` exactly for every tested order.

**No counterexample to `C=1` was found:** all 323 two-edge configurations at `n'=4` (offsets `{-1,0,1}^4`, directions, `m≤3`) give `R_coh≤n'^3` (equality only collinear adjacent); maximum non-collinear `14271/14588`. The remaining gap is isolated as a finite signed-packing inequality `(SIG-PACK)` on counts with per-edge-sign marginals `≤1`; it holds for all 0/1 packings through `k=4` (10,899 valid k=4 partitions, max `1`) and sample fractional vertices (`5/6`), but remains `OPEN` for general fractional counts. Thus full-space product-Gaussian `C_*=1` is `OPEN` in `[1,2]` (report's "PROVED C=1" was a `PROOF SKETCH WITH GAPS`), not a proved theorem.

## 3. Weighted coherence, M2 transport, seam and common modes
`PROVED` exact: `Lambda/lambda_max(D) ≤ kappa ≤ alpha_D Lambda` and `W=n'^2 Lambda`, so `(W)_K ⇒ M2_{alpha_D K}` with sharp cost `alpha_D` (reverse cost `lambda_max(D)`; S1/S2/T1/T2/T3 sharp blocks show neither factor drops). RP `a`-family: `a=1,rho=1/16` gives `kappa=675/3619`, `Lambda=675/69184`, `alpha_D=1472/77`; `a=0` gives `kappa=0` (the `1/2209` formula is wrong). Two-limit `V=1,N→∞` has `alpha_D→∞` while `kappa→1/5`. Wilson `V_2`: `R_coh^(2)=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3→n'^3`, `q_2→1/64`, `A_0→1`. Seam: `W_actual=64n'^3-216n'^2+248n'-97`, `R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` (`65` at `n'=4`; old `175` wrong). Dense RP common-mode Gaussian: `R_coh(F)=3N(N-V)/(3N-V)` (`720/47` at `N=16,V=1`), and `R_coh/n'^3→∞` on fixed-aspect 4D tori, confirming common-mode elimination is load-bearing. All actual-Wilson coherence/seam/M2 targets remain `OPEN`.

Reproducibility: 78/78 exact rational checks pass (`core.py`, `fastcoh.py`, `pair_formula.py`, `scan2edge.py`, `checks_w165.py`; logs in slot).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
