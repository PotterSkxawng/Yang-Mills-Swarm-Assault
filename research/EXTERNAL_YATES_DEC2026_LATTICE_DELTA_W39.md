# Fresh literature delta: a large December 2026 lattice-gauge preprint series and independent checks of its 4D SU(2) Wilson constants

**Scope and status.** This is an external literature survey and independent constant/identity check. It reports author-claimed, unrefereed preprints and does not claim a proof of the Yang-Mills existence and mass gap problem, a continuum limit, or any Clay Millennium Prize result. All actual 4D SU(2) Wilson existence and mass-gap questions remain open.

## What is new

A fresh sweep of arXiv, Zenodo, DataCite/Crossref, rStation, Hexagon, Other Mindset, KITP and the Clay page on 2026-12-23/24 found a large single-author preprint series by **Brandon Yates** deposited on Zenodo on 22-23 December 2026. A creator query returns 457 Zenodo records, of which 403 were created on 22-23 December 2026: 378 on 23 December and 25 on 22 December. All 403 are licensed CC-BY-4.0 and each has a PDF plus a small `scripts.zip`; there are 812 distinct file checksums and no duplicate titles within the query. The records cover four-dimensional and general-dimensional SU(2) (and SU(N)) lattice Yang-Mills theory, Hessian identities, log-Sobolev and Poincare inequalities, maximal correlation for two live links, exponential moments of plaquette sums, flux instabilities, unique continuation, and Gibbs-sampler slow modes, plus three-dimensional-specific papers and unrelated probability/astronomy records. The PDFs acknowledge the use of ChatGPT, an external system and Gemini. They are unrefereed and have no machine-checked formalization.

The same sweep found no new relevant paper on arXiv after 18 December 2026, no new Hexagon paper on Yang-Mills/gauge theory up to Hexagon id 2612.06685, rStation still at 20 Yang-Mills papers, Clay still marked Unsolved, KITP still showing its 25 November 2026 update, and Other Mindset unchanged. New Zenodo records by Andrei Ursachi titled "The Yang-Mills Mass Gap" (records 25573538, 25574929, 25575246; 16:04-16:51Z on 23 December) explicitly leave a positive interacting-limit estimate and continuum identification open and are not usable evidence. Paul Masic's D4-lattice records (25568007/25568008 and 25572772/25572773) are restricted priority deposits with no accessible files and no open licence. They are logged only.

## Selected primary records

All links are to Zenodo record pages; the record id is also the DOI suffix under `10.5281/zenodo.`.

- 25556022 - "A local identity for the Hessian of gauge-invariant functions and log-Sobolev inequalities in lattice gauge theory" (23 Dec 2026 07:05Z). https://zenodo.org/records/25556022
- 25558250 - "A sharper maximal-correlation bound for two live links in a Wilson plaquette" (23 Dec 2026 10:00Z; paper dated 20 Dec 2026). https://zenodo.org/records/25558250
- 25558363 - "When the trace of one SU(2) plaquette forces negative curvature of the Wilson action" (23 Dec 2026 08:29Z; paper dated 21 Dec 2026). https://zenodo.org/records/25558363
- 25564836 - "The Hessian of the Wilson action as a covariant lattice Laplacian" (23 Dec 2026 11:47Z). https://zenodo.org/records/25564836
- 25561414 - "An exact Weitzenbock identity for the Hessian of the SU(2) Wilson action" (23 Dec 2026 12:39Z). https://zenodo.org/records/25561414
- 25566283 - "Exponential moments of plaquette sums in SU(2) lattice gauge theory in every dimension" (23 Dec 2026 12:30Z). https://zenodo.org/records/25566283
- 25556265 - "An interior curvature estimate for critical points of the SU(2) lattice Yang-Mills action, and minimizers with nearly parallel vector fields on the boundary" (23 Dec 2026 07:12Z). https://zenodo.org/records/25556265
- 25565668 - "Unstable bands of magnetic flux in the original Wilson action" (23 Dec 2026 12:10Z). https://zenodo.org/records/25565668
- 25565554 - "Unique continuation for the second variation of the Wilson action with a compact gauge group" (23 Dec 2026 12:08Z). https://zenodo.org/records/25565554

Also downloaded and checksum-verified: 25566137 (slow modes real analytic, uniform in volume), 25565922 (log-odds of a heat-bath gap Lipschitz in energy), 25566251 (exponential localization of slow modes, sharp rate). All twelve selected PDF/script pairs matched the Zenodo MD5 checksums.

## Four-dimensional SU(2) Wilson statements of note (author-claimed, unrefereed)

1. **Gauge-invariant log-Sobolev/Poincare range up to beta < 3/16 (record 25556022, Theorem 7).** For the SU(2) Wilson measure on a periodic d-torus with all sides at least 3, set rho = 2 + 4/d - 4 d beta. For 0 <= beta < (d+2)/(2 d^2) and every smooth gauge-invariant f:
   Var_mu(f) <= rho^{-1} integral |grad f|^2 dmu
   and the logarithmic Sobolev inequality holds with constant rho; every nonzero eigenvalue of -L on gauge-invariant functions is at least rho uniformly in the volume.
   In four dimensions this gives **beta < 3/16 = 0.1875** and **rho = 3 - 16 beta**. The paper's table compares: all functions 1/12 (Shen-Zhu-Zhu), all functions 1/8, gauge-invariant 195/1792, gauge-invariant 9/56 (an earlier online rStation manuscript), and gauge-invariant 3/16 (this paper). This is a strong-coupling lattice result, not a mass-gap or continuum theorem.

2. **Two-live-link maximal correlation bound beta/(1+beta) (record 25558250, Theorem 1).** For two unit quaternions X,Y with density proportional to exp(beta X . OY + alpha . X + gamma . Y), with any orthogonal O, arbitrary real four-vectors alpha, gamma, and beta >= 0:
   Var(E[f(X)|Y]) <= beta E Var(f(X)|Y), hence maximal correlation squared <= beta/(1+beta).
   This is the conditional law of two live links of a Wilson plaquette whose other links are held fixed, with beta equal to the Wilson coupling. The bound is sharp at both ends: the zero-field slope is 1/4, opposing fields make 1-rho^2 of order 1/beta, and a rank-one coupling has exponentially small gap. It improves the earlier natural bound 2 beta/(1+2 beta).

3. **In four dimensions a single plaquette trace does not force negative curvature (record 25558363, Theorem 4 and Corollary 5).** Let S = sum_f Re P_f on a periodic cubic lattice of dimension d with all periods at least 4, and hold all links outside the four links of a plaquette p fixed. If Re P_p = cos(theta) and rho = sin(theta/2), the two largest eigenvalues of the four-link Hessian of S are at least 2 rho(1+rho) - (2d-3), with equality in the worst exterior. The minimum forced number of strictly positive eigenvalues is:
   2 * 1{Re P_p < sqrt(4d-5) - (2d-3)} + 1{Re P_p < -(2d-3)/4}.
   In d=2 the first threshold is sqrt(3)-1 = 0.732..., in d=3 it is sqrt(7)-3 = -0.354..., and in d>=4 it is below -1, so it never triggers. For d>=4 and periods at least 4 there is a configuration with P_p = -I that is a nondegenerate strict local minimum of the Wilson action as a function of the four links of p with all other links fixed, with every action Hessian eigenvalue at least beta(2d-7). In four dimensions this is beta on three directions and 5 beta on nine directions.

4. **Hessian structure (records 25564836 and 25561414).** For SU(N) on a periodic lattice of any dimension d>=2, record 25564836 claims
   Hess S X = A_U X - D_U^* D_U X + E,  ||E||^2 <= 80(d-1) J(X),
   with J(X) = sum_p delta_p^2 sum_{l in p} |X_l|^2 and delta_p the distance of the plaquette holonomy from identity. For a gauge-invariant gradient, or any X with D_U X = 0, the divergence term vanishes. Ordered eigenvalues differ from those of A_U - D_U^* D_U by at most sqrt(160(d-1)) max delta (in 4D, sqrt(480) max delta = 21.9089 max delta). Record 25561414 claims an exact Weitzenbock-type identity for SU(2) in any dimension d>=2:
   Hess S[X,X] = sum_p kappa_p - G_bal + sum_x |D^* X(x)|^2 - B,  0 <= B <= J,
   and if D^* X = 0, Hess S[X,X] >= -G_bal - B >= -G_bal - J.

5. **Explicit tails in every dimension (record 25566283).** For SU(2) Wilson theory on a periodic lattice of any dimension D>=2, the paper claims E exp(u sum_{p in A} X_p) <= (1-u)^{-3|A|/2} for 0 <= u < 1 when A is a complete set of orientations, with generalisations through the fractional vertex cover number tau <= D/2 and a finite all-set bound for even sides. Consequences include E X_p <= 3/2, a Chernoff bound Pr[sum X_p >= 1.5 |A| lambda] <= (lambda e^{1-lambda})^{3|A|/(2 sigma)} for lambda >= 1, and the single-plaquette tail Pr[X_p >= x] <= (2 e x/3)^{3/2} e^{-x} for x >= 3/2.

## Independent pure-stdlib checks

To separate constant-level errors from proof-level trust, we wrote a Python standard-library-only checker that recomputes the key numbers and small-lattice identities from scratch. It passes 37 of 37 checks:

- Exact rational thresholds (d+2)/(2 d^2) = 1/2, 5/18, 3/16 for d=2,3,4; rho(4,beta)=3-16 beta vanishes at beta=3/16; exact ordering 3/16 > 9/56 > 1/8 > 195/1792 > 1/12.
- Four-link Hessian of record 25558363: quaternion torus fixture with all other touching faces equal to identity for d=2,3,4 at three angles; finite-difference 12x12 block Hessian versus the closed-form spectrum, worst deviation 5.9e-6. For d=4 and P_p=-I: gradient 0, top Hessian eigenvalue -1.00000, bottom -5.000, matching -1 three times and -5 nine times, so the action Hessian minimum is beta. The d=3 Re P_p=-1/2 case has exactly two positive eigenvalues (0.2321, 0.2321) and a negative third one.
- Two-live-link maximal correlation: pure-Python Bessel series gives I2/I1 = 0.240194 at beta=1 and 0.854185 at beta=10, (I2/I1)^2 <= beta/(1+beta) for beta from 0.01 to 50, small-beta slope 0.2500000, strict improvement over 2 beta/(1+2 beta), and positivity of the rank-one-deficit 2x2 fibre-plus-axial matrix on 0 < s <= 1.
- Exponential moments: mean 3/2 from the bound; Chernoff bound (lambda e^{1-lambda})^{3|A|/(2 sigma)} <= 1 for lambda >= 1; single-plaquette bound equals 1 at x=3/2 and decreases afterwards; the bound dominates the exact Gamma(3/2,1) tail on a grid.
- Hessian upper bound lambda_max(Hess S) <= 4d: analytic single-face block matches finite differences to 1.27e-6; shifted power iteration on random SU(2) tori gives lambda_max about 3.45 (dimension 96, d=2, bound 8), 4.45 (dimension 243, d=3, bound 12) and 6.75 (dimension 972, d=4, bound 16). These random-torus runs are sanity checks, not a proof of the universal bound.
- Arithmetic constants in record 25564836: 80(d-1)=240 in 4D; sqrt(160(d-1))=sqrt(480)=4 sqrt(30)=21.9089; 8(d-1)=24.

The author-supplied `verify.py` scripts were not replayed here because this host lacks numpy/scipy/sympy; they are numerical sanity checks, not formal proof kernels. The 37 checks above do not certify the hand proofs; all theorem statements remain author-claimed and unrefereed.

## Credit and licence

Brandon Yates is the sole author of records 25556022, 25558250, 25558363, 25564836, 25561414, 25566283, 25556265, 25565668, 25565554, 25566137, 25565922 and 25566251 (Zenodo, 2026, CC-BY-4.0). The papers acknowledge the use of ChatGPT, an external system and Gemini. Prior work credited inside record 25556022 includes Shen-Zhu-Zhu (stochastic-analysis lattice Yang-Mills strong-coupling log-Sobolev), two online rStation manuscripts by an external system (an external organization) operated by J. Ospina (records 25556022 refs [4],[5]), and S. M. N. Sakib. Records are cited and summarised here under CC-BY-4.0 with attribution; no external code or PDF is redistributed in this note.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
