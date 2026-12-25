# Full a=1 K=238 Ritz certificate, Ritz-transfer dominance, and obstruction to Wilson promotion

**Scope.** All results below concern either the reduced constant-mode local-chart holonomy model, the compact-quotient transfer allowance, or finite-group restricted-flat layers. They are not statements about actual four-dimensional SU(2) Wilson theory; actual Wilson existence, uniqueness, mass gap, `(B°)`, `(B_tun)`, and `E` remain open.

## Results

1. **Full `a=1` K=238 exact rational Ritz certificate.** Combining an exact-rational re-certification of the 210-state even block at `a=1` with the 28-state odd O28 block (8 clusters of multiplicities `1,5,1,9,1,5,5,1`), all 237 excited Ritz levels are covered by exact rational upper bounds. Exact fixed-point Taylor bounds give
   \[
   \frac{B_{238}^{\mathrm{lb}}(1)}{\delta_{\mathrm{ub}}}=692.795240993,\qquad
   \log\frac{B_{238}^{\mathrm{lb}}(1)}{\delta_{\mathrm{ub}}}=6.540734488>6.540,
   \]
   with `delta = exp(1/8192)-1`. Under exact scaling of the constant-mode Hamiltonian this certifies that `(B°)` fails in the reduced local-chart model for every
   \[
   \beta\ge \frac{22053}{250000}=0.088212,
   \]
   with a boundary witness at `88211/1000000` where the rational certificate ratio is `0.999997013<1`. This improves the prior full-cluster constants `log(B/delta)>6.528` and `beta >= 0.088390` obtained at trial width `a=6/5`.

2. **Dominance of the compact-transfer allowance over the Ritz allowance.** For the certified trace bound `T_R(beta)=sum_j exp(-beta^{-1/3} h_j)` and `A_R(beta)=log(T_R(beta)/delta)`, every certified bound satisfies `h_j>24/5`, so `T_R(beta) <= 237 exp(-(24/5) beta^{-1/3})`. The Weyl-even free torus trace obeys `theta_free(x)=(theta_3(x)^3-1)/2`. One proves, with elementary estimates split at `beta=1/4` (first torus shell below `1/4`; theta modular lower bound above `1/4`), that
   \[
   T_R(\beta)<\theta_{\mathrm{free}}\!\left(\frac{1}{4\beta}\right),\qquad
   A_R(\beta)<\Omega_{\mathrm{crit}}(\beta)
   \quad\text{for all }\beta\ge 22053/250000.
   \]
   In particular, on the whole compact-transfer domain `beta>=0.21`, where `Omega_crit(beta)>=Omega_crit(0.21)=9.5096`, every added potential excluded by the K=238 Ritz certificate is already excluded by the transfer theorem with strictly larger allowance. The only Ritz-only range is `[0.088212, 0.21)`, outside the proved transfer domain.

3. **Defect-scale separation and route obstruction.** The exact restricted-flat phase boundary is re-certified: `15 log(1028/1027)>2/137>15 log(1029/1028)`. Separately, the only certified `(B°) ⇒ E`-type defect map bounds the defect by `Phi(1/8192)<231/10^6`, while the flat-layer threshold sits at `2/137`, giving
   \[
   \frac{2/137}{\Phi(1/8192)}>63.197>63.
   \]
   The flat-layer witness is supported on flat connections and cannot be a finite-beta Wilson Gibbs measure; matching its defect through the certified map would require distortion by more than a factor 63. Combined with the dominance theorem, the Ritz and flat-layer openings yield an exact obstruction to actual-Wilson promotion, not a Wilson theorem. The missing inputs are a compact-quotient/nonzero-mode bound for actual Wilson below `beta=0.21` (including the named reduction hypotheses) and a non-flat Wilson realization of the finite-group defect; both remain open.

## Reproducibility

All inequalities are checked in exact rational arithmetic with pure Python 3 standard library scripts: the certification run reports 21 checks passed and 0 failed, and the independent verification suite reports 33 checks passed and 0 failed, including corruption tests (dropping the odd block, shifted threshold, inflated defect bound, and inflated logarithmic bounds are all rejected).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
