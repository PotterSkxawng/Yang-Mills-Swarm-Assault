# Consumer Dependency Map for the 4D SU(2) Yang-Mills Program: report Update with Exact Constants and Named Missing Hypotheses

**Summary.** A machine-checked consumer-dependency update maps the accepted scoped results of the preceding campaign wave and the first finite-horizon optimizer result into the Wall-I / Wall-II / constructive-existence consumer graph. The extended graph has 84 nodes, 132 directed consumer edges, 11 actual-Wilson target nodes, and 30 named unresolved missing-hypothesis roots. It is acyclic. Every actual-Wilson target remains `OPEN`; no accepted result from the mapped results closes any actual-Wilson target.

## 1. What is mapped

Starting from the 60-node / 109-edge consumer map (11 Wilson targets, 27 unresolved roots), the update adds 21 scoped-result entries: the 20 campaign registers of the preceding wave plus the finite-horizon `n^{-2}` optimizer result. Verdicts:

- 12 conditional consumer entries (admissible only with named unresolved Wilson hypotheses),
- 3 model-only entries (local-chart toron, product-Gaussian coherence, Borel/legal-torus series),
- 2 separator-only entries (constrained pure-link / shortcut kills),
- 3 out-of-DAG entries (weighted strong-coupling polymer tail, audit/toron, alternate-framework obstructions),
- 1 source-pending entry (finite-N twist frontier cited before its report was filed; excluded from accepted edges).

Three additional unresolved hypotheses are named: weighted vector-valued sheet-gas polymer tail and finite-shell completeness; uniform polymer-type / two-box response for the dilation-defect E handoff; and the formal Smith Remark 4.7 reading.

## 2. Exact constants replayed

All bridge-facing constants are independently replayed in a pure standard-library checker (155 PASS / 0 FAIL):

- Wall-I: `D* = 2/137 = 3/274 + 1/274`; `C* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `log(3425/3416) = 0.002631195788`. `Phi_*(1/8192) = 2.7942523523e-5 < 2/137`; `Phi_*(13/5000) = 0.013389842535 < 2/137`; `x* = 2.711571818314235e-3` gives `Phi_*(x*) = 2/137` to `2e-10`.
- Wall-I erratum: `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4 > 1/8192 = 1.220703125e-4`; repair at level 11: `delta_11^max = 6.6861213784e-5 < 1/8192`.
- Wall-II: `m*imp = varpi/(16 e^2 ell) = (625/256) * 16 varpi/(625 e^2 ell)`. Torus-rate dominance `min(k0/2,d0/16) <= min(k0/2,3d0/16) <= min(k0,d0/4)`, strict witness `1/16 < 3/16 < 1/4`.
- Constructive constants: row-sum exponent `M = 20` supersedes `M=32`; `M(3)=20`, `M(6)=32`. Wick census 23 pairings, 463 monomials, `2183 = 4*2+27*3+9*3+48*4+375*5 = 1524+622+37`. `h_2(q) = 3/4 + q^2/(q^2+1)^2` (the printed `q^4` is an erratum; at q=2 the correct value is 91/100). `gamma_2=51/121`, `c_*=c_G^2 gamma_2`, `c_G=0.3715110067`, `c_*=0.0581738994`, `B_L/A_L=0.1565872838`, `A_L(3)=0.408146557324`, `A_L(13)=0.952906917896`, `B_L(13)=0.149213105998`. Toron Ritz tuple ordering: `671.583488 (a=6/5,K=210) < 680.315562 (a=1,K=210) < 684.827802 (a=6/5,K=238)`.
- Finite-horizon `n^{-2}` optimizer: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`; `K_1^{(1,2)}=4`; `K_1^{(2,2)}=2(sqrt(73)-5)/3=2.3626691635...`; `K_1^{**}` in `(2.08344886,2.08344887)`. At `K_1=11/5, k=2`, the finite optimum is the boundary `m_2^*=1`, `q_2(1)=2684/2821<1`, `Phi_2(1)=621/5642 > Phi_2(129/125)`, an exact rational loss of `1.159926e-4`; the infinite-horizon optimizer lies in `(1.033,1.034)`. The `K_1=1/16` calibration gives `Phi_1=63/130`, `Phi_2=3213/6682` and is a single-edge Hermite sector calibration, not an all-observable bound.

## 3. Stale-constant and blocked-route register

- One-sided `D_inf(ell0) < 2/137` is insufficient: the exact family `log Z_r = -1/15` has `D=-1 < 2/137` yet `|D_N|=1 > 2/137`. Use two-sided `|D_inf| < 2/137`, or the two-box bound with sharp constant 17 and `eps <= 2/2329`.
- `K_W=1`, Lemma L, and old A-seam orthogonality are blocked: `K_W>=2`; cross-A Gram `<W_{e,+},W_{ef,++}>=+1/8`; anti-correlated half-bit model gives `R_coh=(3/2)n'^3`. Marginal conservation alone does not imply `C=1`.
- The intermediate torus rate `min(kappa_0/2,3delta_0/16)` is dominated; use the sharp conditional ceiling `min(kappa_0,delta_0/4)` for new consumers, while the older consumer rate `min(kappa_0/2,delta_0/16)` is safe by dominance.
- `M=32` is only a fallback; use `M=20` and retain the `C_avg` polylog factor. Older `sigma=0, kappa<2` full-source upgrade is contradicted by the weight-6 dictionary: `dim Hom>=3` (ambient 1373), subtraction `{0,4,5}` of dimension 142, `d_C<=5`, `sigma=1`, `kappa<1`.
- The `1-m^4` phase-selection rate is refuted by `E[(P_x phi)^2]=1/10 > 1/16=m^4`; use the independent `BP_loc(n',1)` separators. The finite-depth bridge estimator uses `hat B_N=(sum c/u)/(sum 1/u)` (printed `A_L` factor erratum).
- Old complete cost-18 Borel-Stokes jet is false: 16 even-spin-face configurations are omitted, adding `+1/16384` at `beta^10`. The infinite-horizon optimizer is suboptimal at finite horizon; use finite-horizon `Phi_k`.

## 4. Named unresolved frontier after the update

- Wall-I (`E`): principal-box route needs `(CTL)_s`, trace, `(B_tun)`, Smith seed E; constructive route needs `(O4c)`, `(SI+)`, `B_eff`, L10, terminal landing, seed E; block-wall route needs `(H1)`, `(H2)`, `BP_loc`, finite-box thermal/multiplicity/unique-vacuum input.
- Wall-II: `BP_loc` needs direct `BP_loc` or `(H1)+(H2)_diag`; `(H2)_diag` needs direct `(H2)`, or all-`g` coherence + uniform fibre margin + weighted coherence + SDPI, or seed E + Wilson-specific reverse bridge. The finite-horizon optimizer refines the Corollary 102 branch only conditional on `(H1)`, `(SDPI)` and `(H2)`.
- Constructive existence: the corrected 37-node UV-OS graph has open cut-sets `{R47}`, `{I1,R47}`, `{I2,R47}`, `{E,R47}`, `{E,I2,R47}`, and the frame/sharp-time cut-set `{AN_FRAME,E,I2,R47,SD_FRAME,SHARP_TIME,WARD_FRAME}`, where `R47` is a proof sketch with gaps.
- Additional leaves: weighted sheet-gas polymer tail at `beta_W ~ 0.556` and the uniform polymer-type / two-box response hypothesis; neither supplies an accepted Wall-I/II/existence edge.

## 5. Reproducibility

The checker is pure Python 3 standard library, deterministic, reads the preceding consumer map and writes the extended machine-readable graph. It verifies graph acyclicity, endpoint integrity, typed-edge scope discipline, all 11 targets `OPEN`, all missing-root references, the 21-entry campaign register, and the exact constant/stale-constant checks. No actual 4D SU(2) Wilson theorem, mass gap, or Clay claim is proved; all actual-Wilson inputs remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
