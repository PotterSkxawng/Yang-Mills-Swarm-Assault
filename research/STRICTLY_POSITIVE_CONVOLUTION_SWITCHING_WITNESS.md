# Strictly positive convolution-kernel witness for genuine thermal flux-sector switching and the sharp rank-1 obstruction

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (finite exact, rank-1 obstruction): for any symmetric PSD group-circulant kernel on the centre group `K=Z2^3`, each flux sector has rank one with trace `Z_e(T)=lambda_e^T`; hence the full sector ordering is independent of Euclidean time `T` and no thermal switching (not even among nonzero sectors) can occur. Zero-flux dominance holds iff `lambda_0` is the strict maximum.
  2. `COUNTEREXAMPLE` (strictly positive reflection-positive convolution class, NOT actual 4D SU(2) Wilson): on `G=K x Z2=Z2^4` there is an exact rational symmetric **strictly entrywise-positive** group-circulant transfer kernel `R` with full `Z2^3` centre symmetry, **all eight sectors of equal rank 2**, simple Perron eigenvalue `1`, strictly positive spectrum, no residual spatial symmetry, all seven twisted ratios `r_k(T)>0` for every integer `T>=1`, and strict zero-flux dominance `p_0(T)>p_e(T)` for all `T>=1`. Its unique dominant nonzero sector is `e=001` at `T=1,2` and `e=010` for every integer `T>=3`, with fixed gap ordering `E_{010,0}<E_{001,0}`; at `T=1` thermal dominance is anti-correlated with the gap ordering. The switch is genuine thermal (no symmetry relates the two sectors), not symmetry-protected.
  3. `PROVED` (sharpness of rank): rank 1 per sector forbids switching; rank 2 per sector is sufficient even in the strictly positive symmetric group-circulant class. Thus the rank-asymmetric feature of the earlier abstract block witness is not essential, and entrywise positivity plus full centre symmetry plus equal sector dimensions do not forbid genuine nonzero-sector thermal switching.
  4. `AUDIT/CONFIRMED` (no erratum found): the finite-`N` Walsh identity `p_0-p_e=1/4 sum_{k:k.e=1} r_k` underlying the actual-Wilson no-flux-vacuum-switch theorem is exact; the earlier reflection-positive block witness and the reduced free-rotor crossing/boundary numerical constants checked here reproduce.
  5. `OPEN`: actual 4D SU(2) Wilson values `z_N,r_{k,N},Z_{e,N}`, actual nonzero-sector switching, continuum limits, and all principal-box dynamics. The positive group-circulant witness is an abstract finite transfer kernel, not a 4D gauge transfer matrix.
- **Scope:** finite exact algebra and explicit rational 16-state group-circulant kernels; reduced free-rotor numerical audit; no actual-Wilson counterexample or Clay claim.
- **Constants:** `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`; witness eigenvalues in `[1/25,1]`: `lambda_{0,+}=1, lambda_{0,-}=1/25`, and for `e=1..7` the pairs `(lambda_{e,+},lambda_{e,-})= (9/200,43/1000), (13/250,17/500), (11/250,1/25), (9/200,39/1000), (23/500,19/500), (47/1000,37/1000), (6/125,9/250)`; minimum kernel entry `233/4000`; `p_0(1)=520/817`, `p_flux(1)=297/817`, `min_k r_k(1)=0.581395...`; switch margins `Z_1(1)-Z_2(1)=1/500`, `Z_1(2)-Z_2(2)=7/500000`, `Z_2(3)-Z_1(3)=29/3125000`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (58 PASS / 0 FAIL; pure Python 3 stdlib, `fractions` + `decimal`, deterministic).
- **One-line public summary:** A strictly positive symmetric 16-state convolution kernel with full Z2^3 centre symmetry and equal rank-2 sectors shows genuine thermal switching between nonzero flux sectors while zero flux always dominates; rank-1 kernels provably cannot switch.
- **Opening exploited -> result -> ledger status change:** earlier report finite-`N` no-flux-vacuum-switch theorem and earlier report rank-asymmetric thermal-switching witness, plus earlier report anisotropic sector calculus -> exact equal-rank strictly positive convolution-kernel switching witness, sharp rank-1 obstruction theorem, and independent audit of inherited identities/constants -> C04-L5 receives a sharp class boundary: flux-vacuum switching remains absent in every strictly positive transfer kernel (earlier report robust), but genuine nonzero-sector thermal switching survives in the minimal rank-2 strictly positive group-circulant class, so it cannot be excluded by positivity, centre symmetry, equal sector dimensions, or entrywise positivity alone; actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. Setting and the exact witness

Let `K=Z2^3` with characters `chi_e(x)=(-1)^{e.x}` and `G=K x Z2 = Z2^4`. A symmetric group-circulant kernel on `G` is `R_{u,v}=k(u+v)` with `k(g)=k(-g)>=0` (automatic since `G` is exponent 2); its Fourier eigenvalues are
\[
\lambda_{e,s}=\sum_{g\in G}\chi_{e,s}(g)k(g)\ge0,\qquad \chi_{e,s}(x,t)=\chi_e(x)(-1)^{st}.
\]
The centre `K` acts by translation on the first three bits; the sector-`e` subspace has the two characters `(e,0),(e,1)` and rank 2, with sector trace
\[
Z_e(T)=\lambda_{e,0}^T+\lambda_{e,1}^T,\qquad
a_e:=\frac{\lambda_{e,0}+\lambda_{e,1}}2,\quad b_e:=\frac{\lambda_{e,0}-\lambda_{e,1}}2,\quad \lambda_{e,0}=a_e+b_e=:\lambda_{e,+},\ \lambda_{e,1}=a_e-b_e=:\lambda_{e,-}.
\]
Explicitly set
\[
(a_0,b_0)=\Bigl(\frac{52}{100},\frac{48}{100}\Bigr),\quad
(a_1,b_1)=\Bigl(\frac{44}{1000},\frac{1}{1000}\Bigr),\quad
(a_2,b_2)=\Bigl(\frac{43}{1000},\frac{9}{1000}\Bigr),\quad
(a_e,b_e)=\Bigl(\frac{42}{1000},\frac{e-1}{1000}\Bigr)\ (e=3,\dots,7),
\]
and `lambda_{e,\pm}=a_e \pm b_e`. Then the 16 kernel entries are
\[
k(x,0)=\frac18\sum_{e=0}^7 a_e\chi_e(x),\qquad k(x,1)=\frac18\sum_{e=0}^7 b_e\chi_e(x).
\]
Exact rational evaluation gives `k(x,t)>0` for all 16 entries, with minimum `233/4000>0`; `sum k=1`; all 16 Fourier eigenvalues are positive with minimum `17/500`; `lambda_{0,+}=1` is the unique top eigenvalue (second `13/250`). Hence `R` is symmetric, strictly entrywise positive, positive definite (reflection positive), row-stochastic, primitive with simple Perron eigenvalue `1` and constant Perron vector. Rows of `R` are indexed by `(x,t)` and equal exact rationals from the displayed inverse transform.

**Eigenvalue table.** For `e=0`: `(1,1/25)`; `e=1:(9/200,43/1000)`; `e=2:(13/250,17/500)`; `e=3:(11/250,1/25)`; `e=4:(9/200,39/1000)`; `e=5:(23/500,19/500)`; `e=6:(47/1000,37/1000)`; `e=7:(6/125,9/250)`.

**Exact sector traces and switching.** `Z_e(T)=lambda_{e,+}^T+lambda_{e,-}^T`. Numerical values (exact rationals in `checks.log`):

| T | Z0 | Z1 | Z2 | Z7 | argmax nonzero |
|---:|---:|---:|---:|---:|---:|
| 1 | 1.040000 | 0.088000 | 0.086000 | 0.084000 | 1 |
| 2 | 1.001600 | 0.003874 | 0.003860 | 0.003600 | 1 |
| 3 | 1.000064 | 0.000170632 | 0.000179912 | 0.000157248 | 2 |
| 4 | 1.00000256 | 0.000007519 | 0.000008648 | 0.000006988 | 2 |
| 5 | 1.000000102 | 0.000000332 | 0.000000426 | 0.000000315 | 2 |

- At `T=1,2`, `Z_1(T)>Z_e(T)` for all `e in {2,...,7}` (exact margins `1/500` and `7/500000`).
- For `T=3,...,9`, `Z_2(T)>Z_e(T)` for every `e != 2` (exact margins checked in `checks.log`; e.g. `29/3125000` at `T=3`).
- For `T>=10`, `lambda_{2,+}=52/1000`, every other nonzero sector has `lambda_{e,+}<=48/1000` and `lambda_{e,-}<=43/1000`, and `(52/1000)^T>(48/1000)^T+(43/1000)^T` holds at `T=10`; because `a>b,c>0` and `a^T>b^T+c^T` implies `a^{T+1}-b^{T+1}-c^{T+1}=(a-b)b^T+(a-c)c^T>0`, it holds for all `T>=10`. Hence `e=2` is the unique dominant nonzero sector for every integer `T>=3`.

**Gap ordering and thermal/gap inversion.** Ground gap `E_{e,0}=-log lambda_{e,+}` for `e!=0`. Since `lambda_{2,+}=13/250` exceeds every other nonzero `lambda_{e,+}` (max others `6/125`), sector `2` has the unique lowest nonzero gap while sector `1` has a larger gap; at `T=1` sector `1` nevertheless thermally dominates (`Z_1(1)=0.088>Z_2(1)=0.086`). Thus the switch from `1` to `2` is a thermal/gap inversion at `T=1` followed by true lowest-gap dominance for `T>=3`.

**Strict zero-flux dominance and positive twists.** At `T=1`, `p_0=520/817=0.636475...`, `p_flux=297/817=0.363525...<1/2`, and every `p_e<0.054`; hence `r_k(1)=1-2 sum_{k.e=1}p_e >= 1-2p_flux = 223/817>0` (actual minimum `0.581395...`). For `T>=2`, `p_flux(T)` strictly decreases (all nonzero eigenvalues are `<=0.052<lambda_{0,+}=1`), and `p_0(T)>p_e(T)` holds at every `T>=1`; exact checks for `T=1..8` and monotonicity from `0<lambda_{e,+-}<1` give all `T>=1`. Thus all seven twisted ratios are strictly positive at all integer times and zero flux strictly dominates every individual nonzero sector, as in any strictly positive transfer kernel.

**No symmetry protection.** The seven nonzero sectors have distinct pairs `(Z_e(1),Z_e(2))` (and distinct eigenvalue pairs), so no permutation of coordinates/sectors preserves the kernel and exchanges `1` with `2`; moreover their gap ordering is fixed. The switch is therefore a genuine thermal crossing, not a symmetry-protected tie. (The kernel's only visible internal symmetry acts within each rank-2 sector and does not permute flux sectors.)

## 2. Sharp rank-1 obstruction

Let `R` be a symmetric PSD group-circulant kernel on `K=Z2^3` itself. Its Fourier characters are one-dimensional, so each sector has rank 1 and `Z_e(T)=lambda_e^T` with `lambda_e>=0`. For `e,f`, if `lambda_e>lambda_f`, then `lambda_e^T>lambda_f^T` for every `T>=1`; if equal, the two sectors are exactly tied for all `T`. Therefore the complete sector ordering, and in particular the dominant nonzero sector, is independent of `T`: no thermal switching of any kind exists in rank-1 symmetric convolution kernels. Exact random checks over 50 nonnegative spectra and 13 strictly positive inverse kernels confirm the statement. Combined with the rank-2 witness of §1, rank 2 per sector is the exact minimal sector rank permitting genuine thermal switching, and this remains true inside the strictly positive symmetric group-circulant class with full `Z2^3` centre symmetry and equal sector ranks.

## 3. Audit of inherited C04-L5 claims

1. **Walsh identity / no flux-vacuum switching (`earlier report`).** For any probability vector `(p_e)`, `r_k=sum_e chi_e(k)p_e` gives exactly `p_0-p_e=(1/4)sum_{k:k.e=1}r_k`; verified on 100 exact rational random data and throughout the witness. Consequently `r_k>0` for all `k` implies `p_0>p_e` for every `e!=0`, and under `X<=c` the margin is `r_min=(1-delta)/(1+delta)`. This claim is robust; our witness confirms zero-flux dominance although nonzero-sector thermal switching occurs.
2. **earlier report witness.** Exact rational replication: `R_0=[1]`, `R_1=[2/5]`, `R_2=diag(1/4,1/4)`, `R_3..7=[1/100]` has `Z_2(1)=1/2>Z_1(1)=2/5` and `Z_1(2)=4/25>Z_2(2)=1/8`, zero-flux dominance and all seven twists positive for `T=1..12`. Our construction shows its rank asymmetry (`d_1=1 != d_2=2`) and non-entrywise-positive form are not essential: the same qualitative phenomenon occurs with equal rank 2 and a strictly positive convolution kernel.
3. **Free-rotor boundary constants (`earlier report` Theorem 2.1).** Independent 70-digit `Decimal` theta evaluation confirms: `F(x,2)` crosses `1` between `x=0.3012` and `0.3013` (reported root `0.3012530401926599`), with `F>1` below and `F<1` above; `c_+=0.4982703142376498` satisfies `(pi/4)theta_3(4c_+)=1` to `5e-17`; `r=1.2` is safe (`F>1`) at `x=0.1,1,10`; `r=0.5` crosses between `x=0.05` and `0.1`; `r=1.42` crosses between `x=1` and `2`. No erratum was found.

## 4. Verdict table

| Question | Verdict | Label |
|---|---|---|
| Rank-1 symmetric PSD convolution kernel on `K=Z2^3`: switching possible? | No; sector ordering independent of `T` | `PROVED` exact |
| Rank-2 strictly positive symmetric group-circulant kernel on `K x Z2`: genuine nonzero-sector thermal switching? | Yes; exact rational witness, equal ranks, full centre symmetry, trivial sector symmetry | `COUNTEREXAMPLE` finite kernel class |
| Flux-vacuum (`p_e>p_0`) switching in strictly positive kernels? | Impossible (`r_k>0 => p_0>p_e`) | `PROVED-CONDITIONAL` on twist positivity |
| Actual 4D SU(2) Wilson nonzero-sector switching/gaps/values | Undecided | `OPEN` |

**Reproducibility.** From this directory run `python3 checks.py` (pure stdlib, deterministic). Output ends `SUMMARY PASS=58 FAIL=0` / `ALL CHECKS PASSED` (`checks.log`). Sections: S0 inherited constants; S1 exact rational witness, positivity/PSD/row-sum, sector traces/dominance/tail proof, gap ordering, twist positivity; S2 rank-1 obstruction; S3 inherited witness and Walsh-identity audit; S4 70-digit free-rotor boundary audit.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
