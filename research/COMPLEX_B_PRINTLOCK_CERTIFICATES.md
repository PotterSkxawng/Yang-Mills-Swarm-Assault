# Certified print lock and interval, spectral, and corruption certificates for complex-B holomorphy in Balaban's RG2 and a pinned 2x2 determinant testbed

## Summary card

- **Claims and labels:**
  1. `LINE-LOCKED (text-layer), PROVED-CONDITIONAL`: verbatim statements of Lemma 1, Lemma 2, equation (1.34), and the surrounding proof body of Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions*, Comm. Math. Phys. 116, 1-22 (1988) (Project Euclid `cmp/1104161193`), together with Smith's `sec03.tex` (B3)(b), (B5), and Cauchy-estimate lines, are locked by exact file digests, line and character offsets, raw and normalized span hashes, and token checklists (16 spans). The locked text states that `V'_k(Y,U,J,B)` and `V_k(Y,U,J,B)` are "defined and analytic on the space ... x {B: |B| < eps_1 g_k^{-1} on Y}" (1.34), that the proof body uses complex-valued `s(Y0)`, `g^c`-valued configurations, the Cauchy formula on circle (1.22), analyticity of `H_k(s(Y0),B)` in `s(Y0),B` for `g_k|B|<eps_1`, and `G^c`-valued gauge invariance by analyticity; Smith prints `V_U,W_U` "holomorphic ... on `{|z(b)|<eps_1}`, real for real arguments" and "complex backgrounds being treated as perturbations of real ones". Corruption suite: 15/15 single-edit print-lock mutants and 1/1 corrupted digest entry rejected; baseline 129 PASS / 0 FAIL. **Residual:** the RG2 lock is over a text extraction of the publisher PDF with OCR-level artifacts; page images of journal pp. 9-11 were not acquired, so strict page-image verification remains OPEN.
  2. `CERTIFIED-INTERVAL (PROVED, exact rational outward rounding)`: 50-digit enclosures of `pi, c_G=11/(3 pi^2), c_*=17/(3 pi^4), A_L(L)=c_G log L, B_L(L)=c_* log L` (`L=3,13`), and `B_L/A_L=17/(11 pi^2)`, each of width `< 1e-95`; certified `149/1000 < B_L(13) < 3/20` and `887/6144 < B_L(13) < 521/2048`; 6/6 interval corruption controls rejected.
  3. `PROVED (finite-dimensional algebra)`: the linear extremal `W_N(z)=sqrt(N) sum_i z_i` satisfies the polydisc-polynomial constant `N` on the Euclidean ball `||z||_2<=1` (sup `N`) but has polydisc sup `N^{3/2}>N` for every `N>=2`, violating the polydisc bound by `sqrt(N)`; for `(sum z_i)^2` the polydisc sup is `N^2` vs ball sup `N`. Exact rational and `sqrt(N)` enclosure checks at `N=1,2,4,8,16,32`.
  4. `PROVED (elementary complex analysis certificate)`: for `f(z_1,z_2,z_3)=1+2z_1-3z_1z_2+5z_2^2z_3-7z_1z_2z_3^2+z_3^4` at `R=2`, `sum|c_alpha|R^{|alpha|}=185`, half-radius triangle bound `19<=185`, exact 144-point complex rational grid `max|f|^2=361<=185^2`; sharpness: `f_eps(x)=sqrt(eps^2+x^2)-eps` has `|f_eps'(x)|<1` for all real `x` while `f_eps''(0)=1/eps=10` at `eps=1/10`, so real-analyticity with a first-derivative bound does not replace fixed-radius complex-domain holomorphy. 4/4 corruption controls rejected.
  5. `PROVED (exact finite-model algebra) / COUNTEREXAMPLE (model class only)`: independent PSD/spectral/trajectory certificate for the pinned 2x2 determinant testbed `K=[[2,1/2],[1/2,3]]`, `F=[[1/2,1/8],[1/8,1/4]]`: `det K=23/4`, eigenvalues `(3+-sqrt(2))/8` in `(0.1982233,0.5517767) subset (0,5/8)`, `||F||_inf=5/8<1`, `(I-F)^{-1}=[[48,8],[8,32]]/23`, `ell((I-F)^{-1})=400/529`, fixed-point values `B_eff(g1)=887/6144` at `g1=529/1600` and `B_eff(g2)=521/2048` at `g2=3703/800`, straddling `B_L(13)`; exact 40-step trajectory bound `|c_2(40)-B_eff| < 3.4e-9`; 5/5 corruption controls rejected. This is a local finite model, not a 4D Balaban determinant.
- **Scope:** certified source lock, interval constants, finite-dimensional extremal algebra, and a local finite model. No actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `c_2^infinity=B_L`, history-independence, `B_eff=B_L`/`<=B_L`, mass-gap, or Clay claim is made; those remain OPEN.
- **Constants:** `c_G=0.3715110066885718286275580317690013426493...`; `c_*=0.0581738994432112327385324385136726001370...`; `A_L(3)=0.4081465573235253041295040426481326073513...`; `B_L(3)=0.0639105608080547644704415134585343756658...`; `A_L(13)=0.9529069178957409885215579496135277350227...`; `B_L(13)=0.1492131058978967011003996300530606558626...`; `B_L/A_L=0.1565872838108856467769046249604881692158...`; `gamma_2=51/121`.
- **One-line summary:** Exact line/character/hash print locks and corruption tests certify complex-B holomorphy in Balaban RG2 and Smith source; certified interval constants, polydisc-vs-ball extremals, complexification sharpness, and a pinned 2x2 determinant certificate complete the check suite (129 PASS / 0 FAIL).
- **Opening exploited:** the earlier conditional reading of complex-B holomorphy from an unpositioned OCR extract with no page or line lock, plus the pinned 2x2 Gaussian-determinant `B_eff` straddle `887/6144 < B_L(13) < 521/2048`.
- **Result moved:** complex-B holomorphy moves from OCR-reading-only to a line/character/hash-locked text-layer verdict with an explicit page-image residual, and the pinned 2x2 determinant straddle gains an independent exact PSD/spectral/trajectory certificate with corruption tests.

## 1. Locked source spans

The lock verifier hashes three read-only sources (SHA-256 prefixes): the RG2 text extraction `973c8a5295799079...` (53162 chars, 485 lines, header "Number of Pages: 22", "Commun. Math. Phys. 116, 1-22 (1988)"); a second copy of the same extraction `3145eee62e132ad8...` differing only by the 11-character URL slug `-II-Cluster` (lines 186-232 agree 47/47); Smith's TeX source `53f6e6ef49e66f55...` (234429 chars). No independent second OCR exists, and the PDF-like files in the acquisition directory are HTML/XML error pages; screenshots are page 1.

Key locked spans (file, lines, char span, raw SHA-256 prefix):

| Span | Lines | Chars | SHA-256 | Locked content |
|---|---:|---|---|---|
| RG2 Lemma 1 | 186-194 | [23592,24224) | `b395c89e65f637ab` | (1.33)-(1.36); "defined and analytic on the space ... x {B: |B|<eps_1 g_k^{-1} on Y}" (1.34) |
| RG2 Lemma 1 (1.34) | 190 | [23764,24064) | `6c4b2177d89d0666` | exact (1.34)-(1.35) sentence |
| RG2 Lemma 2 | 222-233 | [28111,28841) | `cbd3a0c35af124ee` | (1.41)-(1.43); "defined and analytic on the space (1.34)"; `Gc`-valued gauge invariance |
| RG2 proof p. 5 | 86-90 | [11537,12190) | `e44c4055c7330f70` | Cauchy formula; `g^c`-valued `X`; "parameters `s(Y0)` are complex valued" |
| RG2 proof p. 7 | 150 | [17315,17590) | `e90dd11eca4c54df` | differentiate in `t_D`; Cauchy formula; circle (1.22) |
| RG2 proof pp. 8-9 | 134-142 | [16309,16622) | `5c3a6dd35697337f` | "analytic function of `s(Y0),B`", `g_k|B|<eps_1` |
| RG2 p. 15 | 334-336 | [37508,37925) | `ecfd128dfb7bece3` | analytic in complex parameters; `A',J` values in `g^c` |
| RG2 p. 22 | 478-479 | [51963,52488) | `bb0edba0126f69fa` | analytic in `(U,J)`; extends gauge invariance to `G^c`-valued transformations |
| Smith (B3)(b) | 168-186 | [9818,10960) | `108840770fb6b3ba` | `V_U,W_U` holomorphic on `{|z(b)|<eps_1}`, real for real arguments |
| Smith (B5) | 229-251 | [13447,14991) | `8fd22807c2b14606` | holomorphic on complex domains; "complex backgrounds being treated as perturbations of real ones" |
| Smith Cauchy estimate | 1090-1094 | [64392,64741) | `f50acba24e6103f9` | Cauchy estimate on complex lines: `|f_n(z)|<=m(Xi(z)/eps_1)^n` |
| Smith complex domain | 1076-1078 | [63783,63992) | `6a3feb385bd4b3b1` | complex `A` with `|A(b)|<r_0` in `U^c_{k+1}` |

Verdict: joint holomorphy in complex `B` on the product polydisc `{|B(b)|<eps_1/g_k}` is line-locked at the text-layer and TeX-source level. OCR noise in the extraction (`gk-1`, `10 T, Balaban`, `s(Y 0)`) and the absence of page images of pp. 9-11 keep strict page-image verification OPEN. Corruption suite: 15/15 mutants rejected plus a corrupted digest entry; baseline accepted.

## 2. Certified interval constants

Pure rational interval arithmetic with explicit alternating/geometric series remainder bounds (Machin `pi = 16 arctan(1/5) - 4 arctan(1/239)`; `ln 3 = 2 atanh(1/2)`; `ln 13 = 8 atanh(1/3) + 2 atanh(-3/29)`) certifies all constants to width `< 1e-95` (pi `< 1e-99`, ln 3 `< 1e-128`, ln 13 `< 1e-202`). Lower and upper 40-decimal strings agree; certified straddles `149/1000 < B_L(13) < 3/20` and `887/6144 < B_L(13) < 521/2048`; 6/6 corruption controls rejected.

## 3. Extremals, complexification, and pinned determinant

- Polydisc vs Euclidean ball: exact finite-dimensional checks prove `W_N=sqrt(N) sum z_i` has ball sup `N` and polydisc sup `N^{3/2}` (violation `sqrt(N)` for `N>=2`), so the `N_b^{3/2}` linear extremal is ball-only and the polydisc bound has linear `N_b`.
- Real-analytic complexification: exact majorant and grid sweep certify the half-radius bound, while `sqrt(eps^2+x^2)-eps` shows real-analyticity with `|f'|<=1` does not bound `f''(0)=1/eps` uniformly; fixed-radius complex holomorphy is load-bearing.
- Pinned 2x2 determinant testbed: exact rational PSD, spectral, inverse, fixed-point, straddle, and 40-step contraction certificates; 5/5 corruption controls rejected. Finite model only; the 4D pinned Balaban determinant remains OPEN.

## 4. Reproducibility

A pure Python 3 standard-library checker reproduces every digest, offset, hash, interval, PSD/spectral identity, and corruption test deterministically with no network access. Result: 129 PASS / 0 FAIL. All actual-Wilson renormalization-group, `B_eff`, and mass-gap targets remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
