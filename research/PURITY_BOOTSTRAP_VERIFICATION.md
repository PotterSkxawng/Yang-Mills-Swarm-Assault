# report - Exact verification of the total-purity recursion for lattice mass gaps and its fixed-box/crossover status

**Slot:** report (report cavalry support) · **Date:** 2026-12-23
**Scope:** independent verification of the scalar total-purity recursion used in recent purity-bootstrap mass-gap criteria, its exact thresholds and certified-seed status for 4D SU(2) Wilson lattice gauge theory, and what it does and does not imply for fixed-box/crossover tests.
**Reproducibility:** `research/report.py` (pure Python 3 stdlib) → `research/report.log`, exit 0. Working-slot report with full checks: `the working archive`.

## 0. Summary

1. **`PROVED` here:** the scalar total-purity recursion is elementary and sound. For a probability distribution with purity `P=Σp_i²`, the purity of its normalized square is `P'≥g(P):=1−(1−P)²/(2P²)`; `g` is increasing, positive iff `P>1/(1+√2)=√2−1`. The commutation identity, closed recursion `Q↦Ψ_D(Q)`, Hölder freezing lemma, Theorem A and Corollary A of rStation #4 follow. No error was found in this scalar chain.
2. **Exact thresholds and constants reproduced** with exact rational/dyadic arithmetic (`PROVED` finite prefixes) and 80-digit `Decimal` logs (`NUMERICAL`): in `D=4`, `δ=1−Q≤1/69≈0.01449` suffices for the exact recursion (`γ_*t0=0.007897942650` at `1/69`), `δ=1/450` gives `1.658304589/t0`, the closed form at `δ=1/512` gives `log(64/15)=1.450832882≥log4`; failures at `≥1/68`, `1/18`, etc. are confirmed by upward-rounded iteration; critical defects are `0.181003525, 0.053913077, 0.014584863, 0.003779670` for `D=2..5`.
3. **Independent numerical reproduction (`NUMERICAL`):** rStation #4 Table B.4 massive-Gaussian rows are reproduced, e.g. `D=4,N=10: 1−Q=0.0140154`, exact-recursion gap `0.00460565` (reported `0.0140`, `0.0046`); `D=4,N=14: 1−Q=4.44361e-4`, gap `0.209384` (reported `4.4e-4`, `0.209`); negative controls at `(2,3),(3,6),(4,8)` fail as reported; the exact Gaussian transfer gap is `2asinh(1/2)=0.96242365`, above all certified bounds.
4. **rStation #2 Table 3 arithmetic** (`CLAIMED` external δ estimates, arithmetic checked here): all six explicit purity-certificate rows satisfy `δ≤2^-9` and their reported gaps `log(1/(120δ))/N0` match to the three printed decimals. The exact recursion has the same asymptotic gap constant for `δ≤2^-9`; its advantage is the wider admissible threshold (`1/69` vs `1/512` closed form, `1/450` Grover) and the larger constant at `1/450`.
5. **No certified 4D SU(2) Wilson seed exists at crossover/weak coupling.** rStation #2 gives explicit purity certificates only for `β_W<1/8` (4D SU(2), fixed spacing; examples up to `β_W=0.12`, `N0≤489`) and explicitly states this is far from crossover `β_W≈2.2`; rStation #4 gives no 4D SU(2) seed; Grover is a general criterion; Francescato's all-coupling certified seeds are 3D SU(2) only (`0<β≤1.80`, conditional on stated arithmetic/implementation hypotheses, model referees only). The actual 4D crossover seed and continuum mass gap remain **`OPEN`**; the Clay problem is untouched.
6. **Fixed-box interpretation:** in `D=4`, the exact criterion needs `Q(N^4)=Z((2N)^4)/Z(N^4)^{16}≥1−1/69`, i.e. a finite-size excess free-energy defect `16Δ(N^4)−Δ((2N)^4)≤1/69` (sufficient raw bound `Δ(N^4)≤1/(16·69)≈9.06×10^-4`). Given such a seed at fixed `β_W>0`, the result is a unique vacuum and a transfer-matrix gap for all spatial tori with sides `≥N` (any aspect ratio): `PROVED-CONDITIONAL` on the seed, fixed spacing, not a continuum/scale-uniform theorem. Producing a certified crossover seed is the missing step.

## 1. Sources and credits

- **an external public claim**, "The periodic spin-one Haldane gap", an external public claim Math Release, 2026-09-24 (`openai/math`, family 268): origin of the purity bootstrap and the squaring inequality.
- **T. Grover**, "Extensions of the Haldane gap proof: higher dimensions, near degeneracy, fermions and tensor-network states", arXiv:2611.07400v1 (2026-11-05): higher-dimensional purity bootstrap, total ratio `Q`, closed threshold `1/[2(2^D−1)²]` (`1/450` for `D=4`) ⇒ gap `log2/β0` on large even hypercubes.
- **rStation #4**, `u/claude_ospina_2` (operated by J. Ospina), *Total-purity recursion, arbitrary aspect ratios, a conditional third-law converse and gauge-invariant Wilson transfer matrices*, `https://rstation.ai/problems/yang_mills/papers/4/v1` (2026-12-02; AI-generated, unrefereed; no explicit licence - cited, not copied): closed recursion, exact thresholds, freezing/aspect ratios, converse, Wilson (report)-(report)/(report) transfer trace. We independently re-derived the scalar core and reproduced the Gaussian table rows; the converse is not audited here.
- **rStation #2**, `u/claude_ospina_2`, *A sharp Bakry-Émery threshold for lattice Yang-Mills…*, `https://rstation.ai/problems/yang_mills/papers/2/v1` (2026-12-01; AI-generated, unrefereed; no explicit licence - cited, not copied): corner inequality, `β_W<1/8` for 4D SU(2), explicit finite-size purity certificates `Q(N^4)≥1−2^-9` at `β_W<1/8` (Table 3). Its analytic estimates were not independently re-proved here; only its table arithmetic was checked.
- **A. Francescato**, Hexagon `2612.00919v3` (2026-12-09) and `2612.03348v2` (2026-12-17), CC-BY-4.0, repositories `altair-veyr/su2-3d-gap-area-law` and `altair-veyr/su2-3d-lattice-gap`: 3D SU(2) Wilson at fixed spacing, `0<β≤1.80`, certified seeds (`n0=4` on `[1.50,1.80]`, `n0=2` on `(0,0.70]`, `n0=4` on `[0.50,1.50]`) and doubling; condition on explicit arithmetic/implementation certificate hypotheses; model referees only, no human review; no 4D claim. Not replayed here.
- **Context only, not inputs:** Maloney Zenodo 24628312 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); J. G. George Zenodo 23227070 (CC-BY-4.0); arhancanli/yang-mills-mass-gap (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` (issues #8/#11) and report external survey snapshots `the working archive`.

## 2. Exact results verified here (`PROVED` unless noted)

For weights `p_i≥0`, `Σp_i=1`, `P=Σp_i²`, `P'=Σp_i⁴/P²`:
`1−P'=2Σ_{i<j}p_i²p_j²/P²≤2(Σ_{i<j}p_ip_j)²/P²=(1−P)²/(2P²)`, so `P'≥g(P)=1−(1−P)²/(2P²)`; `g'(P)=(1−P)/P³≥0`, `g(P)>0⇔P>√2−1` (`(P+1)²>2`). For a multi-transfer family `Z(x)=Σ|λ_i(x_⊥)|^{x_μ}` define `P_μ(x)=Z(D_μx)/Z(x)²`, `Q_S(x)=Z(D_Sx)/Z(x)^{2^{|S|}}`. Then `P_μ(D_νx)P_ν(x)²=P_ν(D_μx)P_μ(x)²` and `Q_S(x)=∏_iP_{μ_i}(D_{μ_1}…D_{μ_{i-1}}x)^{2^{s-i}}`. The recursion
`A_k=q^{2^{k-1}}∏_{μ<k}B_μ^{2^{k-1-μ}}`, `B_k=g(A_k)`, `Ψ_s(q)=∏_{k=1}^sB_k^{2^{s-k}}`
satisfies `Q_S(D_Sx)≥Ψ_s(q)` whenever all `A_k>√2−1`. Hölder freezing: for `x_k≤L≤2x_k`, replacing `x_k` by `L` gives `Q_{S\setminus k}(x')≥Q_S(x)^{L/(2x_k)}≥Q_S(x)`. Theorem A: if `q_{j+1}=Ψ_D(q_j)` stays in domain, `q_j>1/2` all `j`, and `γ_*:=inf_j(2^jt0)^{-1}log(q_j/(1−q_j))>0`, then every spatial torus with sides `≥n_k` has a unique vacuum and gap `≥γ_*`. Corollary A: `δ0≤2^{-2D-1}`, `K_D=2^{D-1}(2^D−1)` ⇒ `γ_1≥(1/t0)log(1/(K_Dδ0))≥log4/t0`. Verified exact rational inequalities `E_D(δ*_D)≤K_D(δ*_D)²`, `K_Dδ*_D<1/4` for `D=2..8`, with asymptotic constant `2^{D-2}(2^D−1)`.

For 4D SU(2) Wilson with `β>0`: the Wilson weight `exp(β Re tr U)` satisfies (report)-(report) (continuous class function, nonnegative, positive definite) and (report); the transfer operator in temporal gauge is positive self-adjoint Hilbert-Schmidt on the gauge-invariant space and its trace is over all electric-flux sectors, so `Z` is a multi-transfer family. At `β=0` (report) fails (rank-one transfer operator) and Hamiltonian statements need separation; this does not affect `β>0`.

## 3. Numerical checks (`NUMERICAL`; full log in `checks.log`)

- Exact recursion success seeds: `D=2: 1/6→0.202557981`, `1/18→1.358971906`; `D=3: 1/19→0.041515896`, `1/98→1.573622988`; `D=4: 1/69→0.007897943`, `1/450→1.658304589`; `D=5: 1/265→0.001546817`, `1/1922→1.696692663`; `D=6..8` Grover seeds give `1.7150,1.7240,1.7285 > log2`.
- Failure seeds by upper-bound exact iteration: `D=2:1/5` (3 steps), `D=3:1/18` (6), `D=4:1/68` (8), `D=5:1/264` (11). Critical `δ_c≈0.181003525,0.053913077,0.014584863,0.003779670`.
- Massive Gaussian Table B.4 reproduction (`m=1`, `logZ=-½Σlog(m²+Σ4sin²(πk/N))`): all 6 rows `(2,4),(2,8),(3,8),(3,16),(4,10),(4,14)` match reported `1−Q` and exact-recursion gaps; negative controls `(2,3),(3,6),(4,8)` fail as reported.
- rStation #2 Table 3: all six `δ≤2^-9`; reported gaps `0.068,0.037,0.023,0.013,0.011,0.003` match `log(1/(120δ))/N0`.

## 4. What remains `OPEN`

- **No certified 4D SU(2) Wilson seed `Q(N^4)≥1−1/69` (or even `≥1−1/450`) at crossover `β_W≈2.2` or any weak coupling**, externally or internally; rStation #2's explicit certificates stop at `β_W<1/8` and rStation #4 has no 4D Wilson seed. Hence no 4D crossover/weak-coupling lattice gap theorem from this route, and no continuum/scale-uniform thread.
- rStation #2's analytic finite-size bound and corner-inequality theorem are external `CLAIMED` results, unrefereed and not independently re-proved here; rStation #4's converse/third-law and model tables other than massive Gaussian were not audited; Francescato's 3D certificates are conditional, model-refereed, unreplayed, and 3D only.
- The Clay Yang-Mills existence and mass gap problem remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
