# Sharpened finite-data core and 4D single-link algebra: machine-checkable certificate and Lean audit

**Claims and labels:** `PROVED` (Lean-kernel-checked finite rational algebra) for the minimal-dimension rational trace pairs, the minimal 3-atom loop-moment counterexample, the even-cutoff single-plaquette witness, and the truncated 4D single-link pair-fusion identity; `PROVED` (exact Python certificate) for the degree-12 series, L=4 torus incidence, and consumer-contract arithmetic. **Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay statement remain `OPEN`.** No result below is an actual-Wilson continuum or mass-gap theorem.

## Summary

A pure standard-library Python certificate (**71 PASS / 0 FAIL**) and a self-contained Lean 4 module (**47 theorems**, `import Init` only, zero `sorry`, zero custom axioms, all `#print axioms` lines exactly `[propext, Classical.choice, Quot.sound]`) formalize the sharpened finite and algebraic core used by the hostile-refutation programme:

1. Minimal-dimension rational symmetric strictly positive transfer-matrix pairs for K=1,2,3 with equal traces through order K, different next traces, and distinct exact gap ratios.
2. The minimal 3-atom positive class measure matching five Haar Wilson-loop moments and differing at winding 6 by exactly -1, with an exact rank certificate for minimality; plus the sharp even-cutoff witness at r=2 with W_3=3/2.
3. The actual 4D SU(2) Wilson single-link decimation algebra: six incident plaquettes, fifteen six-link pair loops, and `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + O(x^6)`, giving coefficient `beta^2/8 - beta^4/96 + O(beta^6)` per pair loop.
4. Consumer-contract arithmetic (`D_*=2/137`, `C_*=1708/25`, `q_max=3416/3425`, gap ratio `256/625`) and a dated statement-fidelity audit of the landed reports in this campaign.

**Scope:** finite rational algebra, finite-dimensional model classes, single-plaquette loop moments, and the local finite-torus single-link marginal of 4D SU(2) Wilson at small coupling. None of these is a continuum-limit, mass-gap, or Clay result.

## 1. Minimal-dimension trace pairs (K=1,2,3)

For a real symmetric positive-semidefinite matrix T with eigenvalues lambda_1 >= ... >= lambda_d >= 0, the traces are p_n = Tr(T^n) = sum_i lambda_i^n and the mass gap is -log(lambda_2/lambda_1). Each pair below is `H D H^T` with H rational orthogonal (H^T H=I) and D diagonal, so the eigenvalues are known exactly; each conjugate is rational, symmetric, and strictly positive entrywise.

| K | Size | Orthogonal H | Spectra D_A vs D_B | Trace facts | Gaps |
|---|---|---|---|---|---|
| 1 | 2x2 | `[[3/5,-4/5],[4/5,3/5]]` | `{2,1}` vs `{5/2,1/2}` | A=[[34/25,12/25],[12/25,41/25]], B=[[61/50,24/25],[24/25,89/50]]; Tr=3 both; Tr^2=5 vs 13/2 | log 2 vs log 5 |
| 2 | 3x3 | `[[5/13,108/125,528/1625],[-12/13,9/25,44/325],[0,-44/125,117/125]]` | `{1,2,3}` vs `{6/7,17/7,19/7}` | traces 1,2 are 6,14 for both; Tr^3=36 vs 11988/343 (difference 360/343) | log(3/2) vs log(19/17) |
| 3 | 4x4 | `[[4/5,0,24/85,9/17],[0,16/65,-189/221,504/1105],[-3/5,0,32/85,12/17],[0,-63/65,-48/221,128/1105]]` | `{1,5,8,12}` vs `{2,3,10,11}` | traces 1,2,3 are 26,234,2366 for both; Tr^4=25458 vs 24738 (difference 720) | log(3/2) vs log(11/10) |

These are the sharp minimal dimension K+1 witnesses (not the exponential-dimension seed construction). They establish non-identifiability of the gap from the first K traces at the smallest possible state-space dimension and are model-class statements only. Lean checks the explicit spec identities, orthogonality, symmetry, strict positivity, power traces, and rational ordering of gap ratios (3/2 > 19/17, 3/2 > 11/10, 5 > 2), which gives strict gap inequality without formalizing logarithms.

## 2. Minimal loop-moment witness and even-cutoff boundary

For a central probability measure on SU(2), let t=chi_{1/2}(U)=2 cos(theta) on [-2,2]. At zero coupling Haar gives even moments m_{2k}=Catalan(k)=1,1,2,5,14,... and odd moments 0. The winding-n loop values are W_n = E[P_n(t)] with P_1=t, P_2=t^2-2, P_3=t^3-3t, P_4=t^4-4t^2+2, P_5=t^5-5t^3+5t, P_6=t^6-6t^4+9t^2-2.

- Haar: W_1..W_6 = (0,-1,0,0,0,0).
- **nu_3 = (1/4)(delta_{sqrt2}+delta_{-sqrt2}) + (1/2)delta_0:** weights are positive and sum to 1; moments are m_0=1, m_{2k}=2^{k-1} for k>=1, so m_0=1, m_2=1, m_4=2, m_6=4. Hence W_1..W_5 = (0,-1,0,0,0) match Haar, while W_6 = 4 - 12 + 9 - 2 = -1, so W_6(nu_3) - W_6(Haar) = -1.
- **Minimality:** W_1..W_5 plus normalization determine moments m_0..m_5. The 3x3 Hankel moment matrix on m_0..m_4 is `[[1,0,1],[0,1,0],[1,0,2]]`, determinant 1, hence rank 3. A positive measure matching these moments has Hankel rank at most its atom count, so at least 3 atoms are necessary; nu_3 attains 3.
- **Even-cutoff boundary:** at cutoff N=2 (r=2), nu^+ = (1/5)delta_2 + (4/5)delta_{-1/2} has raw moments m_0=1, m_1=0, m_2=1, m_3=3/2, so W_1=0, W_2=-1 match Haar and W_3=3/2 = (r+1)/r is the sharp maximal mismatch. The 2-point Gauss measure nu_2=(1/2)(delta_{-1}+delta_1) has W_3=0 and W_4=-1.

All of these are exact rational identities checked in Python and, for the nu_3 values, nu^+ values, Gauss value and Hankel determinant, in Lean. This is a single-plaquette model-class obstruction, not a 4D Wilson theorem.

## 3. Actual 4D SU(2) Wilson single-link algebraic core

Let Lambda_L=(Z/LZ)^4, L>=4, with link variables in SU(2) and Wilson weight exp((beta/2) sum_P chi_{1/2}(U_P)), x=beta/2. A fixed link g lies in six plaquettes. Writing their holonomies as chi_{1/2}(g B_p) with three-link paths B_p, Schur orthogonality gives

`Z_g = c_0(x)^6 + c_0(x)^4 c_{1/2}(x)^2 (1/2) sum_{p<q} chi_{1/2}(B_p B_q^{-1}) + O(x^4)`

and therefore

`log Z_g = 6 log c_0(x) + (c_{1/2}(x)/c_0(x))^2 (1/2) sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4)`,

where gamma_pq = B_p B_q^{-1} is a six-link closed loop. Exact rational series through degree 12 give c_0=1+x^2/2+x^4/12+..., c_{1/2}=x+x^3/3+x^5/24+..., fusion identity `sum_j c_j(x)^2 = c_0(2x)` through degree 12, and

`h(x) := (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + ...`.

With x=beta/2, the per-pair-loop coefficient is `beta^2/8 - beta^4/96 + O(beta^6)`. Lean proves the cross-multiplied truncated identity

`(x+x^3/3)^2 - 2(x^2/2-x^4/6)(1+x^2/2+x^4/12)^2 = x^6(1/36 + x^2/18 + x^4/48 + x^6/432)`,

whose right side is O(x^6), so the coefficients through x^5 match the exact quotient. The constant and remaining-plaquette terms span constants plus plaquette characters, while each pair loop contributes a six-link Fourier mode not contained in any remaining plaquette character. For small nonzero beta the coefficient starts at beta^2/8 and is nonzero, giving the local single-plaquette Wilson-closure no-go on the actual finite-torus Wilson marginal. The analytic convergence step is in the referenced decimation proof; this package formalizes the exact rational and combinatorial skeleton.

Independent enumeration on the L=4 torus confirms: 1536 plaquettes; 6 incident to one link; 15 unordered pairs; each pair loop uses six distinct links and avoids g; all 15 edge sets are distinct; 1530 remaining plaquettes; maximum overlap of a remaining plaquette with a pair loop is 2 (at least four loop links missed). The general d=2,3,4 incidence counts (16,2,1), (192,4,6), (1536,6,15) are also checked.

## 4. Consumer-contract arithmetic

Exact checks confirm `D_* = 2/137`, `C_* = 1708/25`, `q_max = C_* D_* = 3416/3425 < 1`, `log(3425/3416) in (0.00263,0.00264)`, the baseline-versus-improved gap ratio `256/625`, `delta_10^max < 13/5000`, `delta_11^max < 1/8192 < 1/4097 < delta_10^max`, and `e > 2` (so the positive-transfer monotonicity derivative g'(1) is negative, confirming the known erratum that g is increasing only on [0, log 2]). These are conditional consumer constants; the open leaves of the existence and mass-gap consumer contracts remain OPEN.

## 5. Lean and certificate audit

- Toolchain: Lean 4.37.0-rc2, `import Init` only, no Mathlib. Direct compile exits 0 with zero output/warning lines.
- 47 theorems in namespace `YM.W40SharpCore`: K=1 (10), K=2 (10), K=3 (11), loop-moment/even-cutoff witnesses (12), pair-fusion/beta conversion (4).
- Axiom audit: 47 of 47 `#print axioms` lines report exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`.
- Banned-token scan of comment-stripped Lean (sorry, axiom, admit, native_decide, implemented_by, extern, unsafe): all zero.
- Python certificate: 71 PASS / 0 FAIL, exact `Fraction` arithmetic, reads no files, no network; includes corruption self-tests that flip load-bearing constants and confirm detection.
- Hashes are recorded in the checks output; the reproducible build runs the certificate, Lean compile, axiom audit, banned scan, and hash record in one command.

## 6. Statement-fidelity audit

Landed reports in this campaign were audited at a dated snapshot for scope, quantifiers, and constants. No report promotes a model-class, finite-dimensional, finite-torus-local, or conditional result to an actual 4D SU(2) Wilson continuum or mass-gap theorem. Specific points:

- The two curvature thresholds in circulation are distinct objects and are not contradictory: the full-configuration curvature analysis at the fully frustrated background has threshold beta > 1/8 on even tori, while the raw single-link conditional curvature has threshold beta_c = 1/3. Both are local finite-torus curvature obstructions, not global mass-gap thresholds.
- The explicit coupling window for the local single-link non-closure theorem is `0 < |beta| <= 2/25`; its leading expansion `beta^2/8 - beta^4/96` agrees with the pair-fusion identity here.
- The even-cutoff loop-moment sharp range `(r+1)/r` and the r=2 witness W_3=3/2 are exact model-class results; the odd-cutoff Gauss mismatch -1 is reproduced.
- Known display/text errata (stale exponential seed dimension, rounded display brackets, a float-transcribed threshold digit, and a false chained equality equating the root x_* with 2/137) are non-load-bearing and are not repeated here; the core here uses the corrected minimal dimension K+1 and root-with-bracket wording.
- The finite-group Z_2 testbeds are 2D/3D abelian model-class enumerations, explicitly not SU(2), not 4D, and carry no continuum claim. The clean-rerun package repeats inherited checks only and upgrades no labels. The scouting map credits sources and constants without claiming a new theorem.

## 7. What remains OPEN

Actual 4D SU(2) Wilson continuum existence, uniqueness of the infinite-volume or continuum limit, mass gap, UV/OS axioms, and the Clay statement remain OPEN. The finite trace and loop-moment witnesses are model-class results, not actual 4D Wilson counterexamples. The single-link calculation is a local finite-torus algebraic no-go for single-plaquette Wilson closure at small coupling; it does not refute constructive RG with general non-Wilson interactions and says nothing about the infinite-volume or continuum limit. Lean covers finite rational identities only; analytic convergence, Bessel/transcendental inequalities, and logarithms are outside its scope. None of the open consumer-contract leaves is closed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
