# Centre-sector-resolved two-sided compression optimum for the Wilson character-cutoff transfer operator

## Integrator card

| Field | Entry |
|---|---|
| **Claims / labels** | **Theorem 1 (`PROVED`, exact operator algebra):** on a Hilbert space graded by `Z_2^3`, for block-diagonal `D = D_P \oplus D_Q \ge 0`, block-diagonal self-adjoint `K` with `mI <= K <= MI` (`0 < m < M`), and `T = D^{1/2} K D^{1/2}`, `B = PTP` with `P` block-diagonal, one has `||T - B|| <= M max_{e in Z_2^3} a_e^2 C(b_e/a_e, mu)`, where `a_e = ||D_{P,e}^{1/2}||`, `b_e = ||D_{Q,e}^{1/2}||`, `mu = m/M`, and `C(s,mu)` is the exact two-sided compression constant; the bound is the exact supremum in the centre-block-diagonal two-sided class (attained at the maximizing sector). **Proposition 2 (`PROVED`, actual 4D SU(2) Wilson `(1,1,1)` slice):** `K = omega([U,V]) omega([V,W]) omega([W,U])`, `D`, and every character cutoff `P_N` commute with the three link sign-flip involutions, so the actual Wilson transfer operator splits into the eight centre sectors `e = (n_1 mod 2, n_2 mod 2, n_3 mod 2)` with retained/omitted diagonal maxima `a_e^2 = prod_i c_{e_i}` and `b_e^2 = a_e^2 max_i c_{n_i^{next}(e_i)}/c_{e_i}`. **Corollary 3 (`PROVED` + certified rational enclosures):** `||T - P_N T P_N|| <= U_C^sec(beta,N) := e^{3 beta} max_e a_e^2 C(b_e/a_e, e^{-6 beta})`; at odd `N` this equals the previous global two-sided bound `U_C`, while at even `N` it is strictly smaller on the certified grid `beta in {1/2,1,3/2,2,3}`, `N=1..10` (up to a factor `2.84x`, e.g. `beta=1/2,N=4`; `2.03x` at `beta=1,N=4`; `1.51x` at `beta=2,N=4`). **Asymptotic corollary (`PROVED`):** for fixed cutoff as `beta -> infinity`, `U_C^sec` diverges as `(2/pi)^{3/2} e^{6 beta} beta^{-9/2}` and the sector gain tends to `1`, so no moving-box bound follows. |
| **Scope** | Theorem 1 is exact finite/infinite-dimensional compression algebra. Proposition 2 and Corollary 3 are statements about the actual 4D SU(2) Wilson transfer operator restricted to the finite one-site spatial torus `(1,1,1)` at finite lattice coupling `beta > 0`, with character cutoff `N`; the operator-norm tail bounds are valid for the actual Wilson multiplication operator `K`, not a relaxed class. The exact sharp constant for the actual Wilson `K` beyond centre-block data, the weak-coupling moving principal box `T_N = Ns`, `beta_N -> infinity`, the tuned-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, and the mass gap remain **OPEN**. |
| **Exact constants** | `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.010852311502157...`; `C(s,mu) = s[(1+mu)s + 2 sqrt((1-mu)^2 + s^2 mu)]/(4-s^2)` for `s^2 <= 1-mu`, `C = s^2` for `s^2 >= 1-mu`; `c_n(beta) = 2 I_{n+1}(beta)/beta`; `mu = e^{-6 beta}`, `M = e^{3 beta}`; at `beta=1,N=4`: `U_C^sec in [0.04501662058, 0.04501662058]` (dominant single-wrap class), global `U_C in [0.09154886568, 0.09154886568]`, norm-only `delta_N^sharp in [0.09177491795, 0.09177491795]`; at `beta=2,N=4`: `U_C^sec in [17.36387282, 17.36387282]` vs global `U_C in [26.16302652, 26.16302652]`, `delta_N^sharp in [26.16318217, 26.16318217]`; at `beta=1`: `U_C^sec(N=8) in [1.564884e-4, 1.564884e-4] > delta` and `U_C^sec(N=9) in [6.800970e-5, 6.800970e-5] < delta`, so the minimal operator-norm cutoff `N=9` is unchanged. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library: `fractions`, `math`, `sys`; exact rational outward-rounded interval arithmetic; deterministic; no file reads), `checks.log` (captured run, **216 PASS / 0 FAIL**, exit 0). |
| **One-line public summary** | Resolving the centre `Z_2^3` sectors of the one-site 4D SU(2) Wilson transfer operator gives the exact sharp two-sided compression constant in the centre-block class and strictly improves the certified finite-slice operator-norm truncation tail by up to a factor `2.84` at even cutoffs, while leaving the moving principal tuned box open. |
| **Opening exploited** | The exact two-sided-class compression optimum `C(s,mu)` and its explicitly named next step: determine the sharp constant in the sector-resolved/centre-symmetry classes by the same two-sided feasibility reduction; the centre-sector decomposition and `beta=1` sector maxima `a_e^2,b_e^2`; the link-sign-flip invariance of the Wilson commutator product. |
| **Ledger item moved** | The campaign item "sharp norm-only tails vs Wilson-specific tail improvement; decide whether the norm-only/two-sided ceilings are sharp for Wilson" moves from the global two-sided optimum (attained by an arbitrary two-valued weight) to the exact **centre-symmetry-sector-resolved two-sided optimum** `U_C^sec`, with strict finite-slice operator-norm tail improvement at every even cutoff on the certified grid; the item "exact symmetry-reduced transfer/character truncation for finite 4D Wilson boxes at beta~1 with certified bounds" receives the sharper certified operator-norm truncation tail `U_C^sec` at `beta~1`. The actual-Wilson exact sharp constant outside the centre-block two-sided class and all moving principal-box tuned targets remain **OPEN**. |

---

## 1. Opening exploited -> result -> ledger status change

Prior work established the exact two-sided compression optimum: for `D = D_P \oplus D_Q >= 0` with `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b = a s <= a` and self-adjoint `K` with `mI <= K <= MI`, `0 < m < M`, putting `mu = m/M`, `t = sqrt(1-mu)`,
\[
\|T - PTP\| \le M a^2 C(s,\mu),\qquad
C(s,\mu)=\begin{cases}
\dfrac{s[(1+\mu)s+2\sqrt{(1-\mu)^2+s^2\mu}]}{4-s^2}, & s^2\le 1-\mu,\\[2mm]
s^2, & s^2\ge 1-\mu,
\end{cases}
\tag{1.1}
\]
and this constant is sharp, already for multiplication by a two-valued weight `W in {m,M}`. That result left open the sharper constant obtainable by resolving the centre symmetry of the Wilson slice (the explicit "sector-resolved/centre-symmetry classes" next step), as well as the equally interesting question whether the `Z_2^3` sectors can be used without losing sharpness.

The opening exploited here is that the actual Wilson weight is **invariant under independent sign flips of the three link variables**:
\[
W(U,V,W)=\omega([U,V])\omega([V,W])\omega([W,U]),\qquad W(\varepsilon_1 U,\varepsilon_2 V,\varepsilon_3 W)=W(U,V,W)\quad(\varepsilon_i=\pm1),
\tag{1.2}
\]
because every commutator `[U_j,U_k]` is unchanged when either argument is replaced by its negative. The three sign-flip involutions `S_i` therefore commute with `K`, while `D` and every character cutoff `P_N` commute with them as well. Consequently the Wilson transfer operator splits into eight orthogonal centre sectors `e in Z_2^3`, and the exact two-sided constant `C(s,mu)` may be applied **sector by sector**, with sector-specific retained/omitted diagonal maxima `a_e,b_e`.

**Result.** Theorem 1 proves the exact sector-block two-sided optimum `M max_e a_e^2 C(b_e/a_e, mu)` and its sharpness in the centre-block two-sided class. Proposition 2 identifies, for the actual Wilson `(1,1,1)` slice, `a_e^2 = prod_i c_{e_i}` and `b_e^2 = a_e^2 max_i c_{n_i^{next}(e_i)}/c_{e_i}`. Corollary 3 gives the certified bound `U_C^sec`. At odd cutoff it coincides exactly with the previous global two-sided bound; at every even cutoff on the certified grid `beta in {1/2,1,3/2,2,3}`, `N=1..10` it is strictly smaller (e.g. `beta=1/2,N=4`: factor `2.840`; `beta=1,N=4`: `2.034`; `beta=3/2,N=4`: `1.695`; `beta=2,N=4`: `1.507`; `beta=3,N=4`: `1.310`). At `beta=1,N=4` the dominant sector is the single-wrap class `e=(1,0,0)` (and permutations), with `a^2=c_1 c_0^2`, `b^2=c_5 c_0^2`, giving `U_C^sec = 0.04501662058` against global `U_C = 0.09154886568` and norm-only `delta_N^sharp = 0.09177491795`.

**Ledger change.** The sharp-tail item acquires the exact sector-resolved two-sided optimum and a certified Wilson-slice improvement that uses genuine Wilson structure beyond the global spectral range `[m,M]`: the existence of a commuting `Z_2^3` grading with sector-dependent `D` maxima. The finite-box truncation item acquires the sharper certified operator-norm tail `U_C^sec(beta,N)` at `beta~1`. The actual-Wilson sharp constant beyond the centre-block two-sided class and the moving principal tuned-box items stay **OPEN**; in particular, the sector improvement is a finite-`beta` constant-factor gain that vanishes along weak coupling (Section 6).

---

## 2. Setup and notation

Let `beta > 0`, `c_n(beta) = 2 I_{n+1}(beta)/beta > 0` (`I_k` modified Bessel). On the `(1,1,1)` spatial slice with one site and three link variables `U,V,W in SU(2)`, the normalized Wilson transfer operator is
\[
T = D^{1/2} K D^{1/2},\qquad D = \operatorname{diag}\Bigl(\prod_{i=1}^3 c_{n_i}(\beta)\Bigr),\qquad K=\omega([U,V])\omega([V,W])\omega([W,U]),
\]
with `omega(g)=exp(beta cos theta_g)`. Since `cos theta_g in [-1,1]`,
\[
mI\le K\le MI,\qquad m=e^{-3\beta},\quad M=e^{3\beta},\quad \mu=\frac mM=e^{-6\beta}.
\tag{2.1}
\]
The character cutoff `P_N` projects onto link representation labels `n_i <= N`; `Q_N = I - P_N`. We write `D_{P,e}=P_e D P_e`, `D_{Q,e}=Q_e D Q_e` in each centre sector `e`.

---

## 3. Theorem 1: exact centre-block two-sided compression optimum (`PROVED`)

**Theorem 1.** Let `H = \bigoplus_{e\in Z_2^3} H_e` be an orthogonal decomposition. Let `P_e` be projections in `H_e`, `P = \bigoplus_e P_e`, `Q = I-P`, and let `D = \bigoplus_e D_e >= 0` and self-adjoint `K = \bigoplus_e K_e` be block-diagonal with respect to the grading. Put `T = D^{1/2} K D^{1/2}`, `B = PTP`, and for each `e` define
\[
a_e = \|D_{P,e}^{1/2}\|,\quad b_e=\|D_{Q,e}^{1/2}\|,\quad mI \le K_e \le MI \quad (0<m<M).
\]
Then
\[
\|T - B\| \;\le\; M \max_{e\in Z_2^3} a_e^2\, C\Bigl(\frac{b_e}{a_e},\mu\Bigr),\qquad \mu=\frac mM,
\tag{3.1}
\]
with the convention that a term is `0` if `a_e=0`, and `C` as in (1.1). Moreover the constant is exact in the class of block-diagonal `K` with `mI<=K_e<=MI` and block-diagonal positive `D`: for any choice of sector block norms `0<b_e<=a_e`, the supremum of `\|T-B\|` equals the right side of (3.1).

*Proof.* Because `K`, `D`, `P` are block-diagonal, so is `T`, and `T - B = \bigoplus_e (T_e - P_e T_e P_e)`. The norm of a direct sum of self-adjoint operators is the supremum of the block norms:
\[
\|T-B\|=\sup_{e\in Z_2^3}\|T_e - P_e T_e P_e\|.
\]
In each sector, `T_e = D_e^{1/2} K_e D_e^{1/2}` and `K_e` obeys `mI <= K_e <= MI`; applying the exact two-sided compression theorem (1.1) in `H_e` with `a=a_e`, `b=b_e` gives
\[
\|T_e - P_e T_e P_e\|\le M a_e^2 C(b_e/a_e,\mu).
\]
Taking the supremum over `e` proves (3.1).

For sharpness, choose `e_*` maximizing the right side (if several, any one). Apply the attaining two-state construction of (1.1) inside `H_{e_*}`: take a two-dimensional subspace spanned by `u in H_{P,e_*}` and `v in H_{Q,e_*}` with `D_{P,e_*}` rank one of norm `a_{e_*}`, `D_{Q,e_*}` rank one of norm `b_{e_*}`, and `K_{e_*}` on that 2D subspace equal to the scaled extremal matrix with spectrum `{m,M}`, extended by `m I` on the orthogonal complement of `H_{e_*}`. On all other sectors set `D_e=0` and `K_e=m I`. Then `K` is self-adjoint block-diagonal with `mI<=K<=MI`, `D>=0` block-diagonal, and the only nonzero contribution to `T-B` is the extremal block, whose norm is exactly `M a_{e_*}^2 C(b_{e_*}/a_{e_*},\mu)`. Hence the supremum equals the right side of (3.1). `square`

**Remark 3.1 (why the grading helps).** Without the grading, one is forced to use the global `D_{P}^{max},D_Q^{max}`; a large omitted `D` maximum in a sector with small retained maximum (for example an odd parity sector) contaminates the global bound. Theorem 1 replaces each sector by its own `a_e,b_e`, removing that contamination. In the Wilson slice, the global omitted maximum at even `N` comes from odd labels `N+1` in a sector whose retained maximum is only `c_1 c_0^2`; sectors with the larger retained maximum `c_0^3` have their first omitted state at the next even label `N+2`, where `c_{N+2}` is much smaller (Section 5).

---

## 4. Centre-sector decomposition of the actual Wilson slice (`PROVED`)

**Proposition 2.** On the `(1,1,1)` Wilson slice, the three involutions
\[
(S_1\psi)(U,V,W)=\psi(-U,V,W),\quad (S_2\psi)(U,V,W)=\psi(U,-V,W),\quad (S_3\psi)(U,V,W)=\psi(U,V,-W)
\]
preserve the gauge-invariant Hilbert space, commute with each other, with `K`, with `D`, and with every character cutoff `P_N`. Their joint eigenspaces
\[
\mathcal H_e := \{\psi : S_i\psi = (-1)^{e_i}\psi,\ i=1,2,3\},\qquad e\in Z_2^3,
\]
are exactly the spaces spanned by character states with representation labels `n_i \equiv e_i (mod 2)`. With respect to `P_N` and `Q_N` the extreme diagonal values in sector `e` are
\[
a_e^2 = \prod_{i=1}^3 c_{e_i}(\beta),\qquad
b_e^2 = a_e^2\,\max_{i=1,2,3}\frac{c_{n_i^{next}(e_i)}(\beta)}{c_{e_i}(\beta)},
\tag{4.1}
\]
where `n_i^{next}(e_i)` is the least integer `> N` of parity `e_i` (equivalently: the least even integer `>N` when `e_i=0`, the least odd integer `>N` when `e_i=1`). Both maxima are attained by genuine gauge-invariant states.

*Proof.* A gauge transformation at the single site conjugates all three links; conjugation commutes with the central sign flips `U_i -> -U_i`, so `S_i` preserves gauge invariance. For any `j,k`, `[U_j,U_k]` is unchanged by replacing either argument by its negative:
`[-U_j,U_k] = (-U_j)U_k(-U_j)^{-1}U_k^{-1} = U_j U_k U_j^{-1} U_k^{-1}` (using `(-U_j)^{-1}=-U_j^{-1}`), and similarly `[U_j,-U_k]`. Since `omega(g)=exp(beta cos theta_g)` is a class function of `g`, `K` commutes with all `S_i`. On the representation space `End(V_n)` of one link, left translation by `-I` is the representation matrix of the central element `-I`, namely the scalar `(-1)^n`; hence `S_i` acts on a character state with link label `n_i` by `(-1)^{n_i}`. `D` is diagonal in those labels and `P_N` retains labels `n_i<=N`, so both commute with `S_i`, and the joint eigenspaces are exactly the parity sectors `n_i mod 2 = e_i`.

For `a_e`, every retained state has `n_i<=N` and parity `e_i`, so `n_i>=e_i`; since `c_n` is strictly decreasing in `n` and `c_{n_i}<=c_{e_i}`, `D_n<=prod_i c_{e_i}`. The state with `n_i=e_i` for all `i` and internal coupling labels `j=(0,0,0)` is gauge invariant and has multiplicity at least `1`, so the bound is attained. For `b_e`, any omitted state has some coordinate `n_i>N` with parity `e_i`, hence `n_i>=n_i^{next}(e_i)`, while every other coordinate `n_j>=e_j`; therefore `D_n <= c_{n_i^{next}(e_i)} prod_{j!=i} c_{e_j} = a_e^2 c_{n_i^{next}(e_i)}/c_{e_i}`. Conversely the state with `n_i=n_i^{next}(e_i)`, other coordinates equal to `e_j`, and `j=(0,0,0)` is gauge invariant, lies in sector `e`, is omitted, and attains this value. Taking the maximum over `i` gives (4.1). `square`

**Corollary 3 (centre-sector-resolved Wilson tail; `PROVED`).** For the actual Wilson transfer operator on `(1,1,1)` at `beta>0` and character cutoff `N`,
\[
\|T - P_N T P_N\| \;\le\; U_C^{sec}(\beta,N) := e^{3\beta}\max_{e\in Z_2^3} a_e^2\, C\Bigl(\frac{b_e}{a_e}, e^{-6\beta}\Bigr),
\tag{4.2}
\]
with `a_e^2`, `b_e` from (4.1). By axis permutation symmetry the eight sectors reduce to four classes:
\[
\begin{array}{c|c|c}
\text{class }e\text{ (multiplicity)} & a_e^2 & s_e^2=b_e^2/a_e^2\\ \hline
(0,0,0)\ (1) & c_0^3 & c_{n_0}/c_0\\
(1,0,0)\ (3) & c_1 c_0^2 & \max(c_{n_1}/c_1,\ c_{n_0}/c_0)\\
(1,1,0)\ (3) & c_1^2 c_0 & \max(c_{n_1}/c_1,\ c_{n_0}/c_0)\\
(1,1,1)\ (1) & c_1^3 & c_{n_1}/c_1
\end{array}
\tag{4.3}
\]
where `n_0` is the least even integer `>N` and `n_1` the least odd integer `>N`.

*Proof.* Apply Theorem 1 to the decomposition of Proposition 2; insert (4.1) and `M=e^{3\beta}`, `mu=e^{-6\beta}`. Symmetry under coordinate permutations identifies sectors with the same parity Hamming weight. `square`

**Odd/even cutoff structure.** If `N` is odd, then `n_0=N+1`; hence the `(0,0,0)` term in (4.2) is exactly `M c_0^3 C(sqrt(c_{N+1}/c_0),\mu)`, the global two-sided bound `U_C`. The other three classes have strictly smaller `a_e^2`; on the certified grid direct interval comparison shows the `(0,0,0)` class dominates, so `U_C^{sec}=U_C`. If `N` is even, `n_0=N+2` and `n_1=N+1`: the `(0,0,0)` term replaces the global `c_{N+1}/c_0` by the much smaller `c_{N+2}/c_0`, while the nonzero classes have `s_e^2=c_{N+1}/c_1` (for `beta` in the certified grid) but a reduced retained maximum `a_e^2` (largest for the single-wrap class, `c_1 c_0^2`). The certified evaluations below show that at every tested even `N` the single-wrap class dominates and the resulting `U_C^{sec}` is strictly smaller than `U_C`.

**Block-refinement remark.** The bound (4.2) is already exact in the two-sided relaxation after resolving the cubic `S_3` symmetry blocks of the symmetry-reduced truncation. Indeed, at the dominant single-wrap sector `e=(1,0,0)` the stabilizer `S_2` swaps axes 2 and 3; the retained state `n=(1,0,0)`, `j=(0,0,0)` and the omitted state `n=(n_1,0,0)`, `j=(0,0,0)` (with `n_1` the least odd integer `>N`) are both fixed by this transposition with phase `(-1)^{j_1}=+1`, so both belong to the **even** `S_2` block. That block therefore carries the same `a^2=c_1 c_0^2` and `b^2=c_{n_1} c_0^2` as the whole sector. Similarly, at odd `N` the trivial `S_3` block of the `000` sector contains both `n=(0,0,0)` and the symmetric orbit combination of `(N+1,0,0)`, so it carries the same `a,b` as the global bound. Hence further symmetry-block splitting cannot lower the *two-sided-class* constant below `U_C^{sec}`. (The actual Wilson operator's true norm may of course be smaller than the class supremum; determining its exact sharp constant remains open.)

---

## 5. Certified computations

**Method.** `checks.py` uses exact rational `Fraction` intervals with outward rounding. Modified Bessel functions are enclosed by the positive series `I_n(x)=sum_{k>=0} (x/2)^{2k+n}/(k!(k+n)!)` with rigorous geometric tail bounds; `exp` uses the positive series with geometric tail; `sqrt` uses integer square-root floor/ceil bounds at 50 decimal digits; `ln` uses argument reduction and the positive `atanh` series. Intervals are propagated through (1.1) with an explicit branch certificate `s^2 < 1-\mu` (equivalently `s^2 > 1-\mu`). At the working precision interval widths are `<10^{-37}`, far below the strict gaps certified. `python3 checks.py` prints one `PASS`/`FAIL` line per assertion and exits `0` only on zero failures. The captured log (`checks.log`) has **216 PASS / 0 FAIL**.

**5.1 Inherited constants and beta=1 sector table.** Certified `delta in [1.2207776338377108e-4, 1.2207776338377109e-4]` and `a_* in [9.0108523115021573, 9.0108523115021574]`; `c_0(1)=1.13031820798497...`, `c_1(1)=0.2714953395341...`, `r=c_1/c_0 in (0.24019,0.24020)`, and the inherited `Q=1+3r+6r^2+5r^3` encloses `2.13602683409403`. At `beta=1,N=4` the certified sector constants reproduce the inherited symmetry-reduced sector table:

| class | `a_e^2` | `b_e^2` | `s_e` | `C(s_e,e^{-6})` | `U_C^{(e)}` |
|---|---:|---:|---:|---:|---:|
| `(0,0,0)` | 1.4441163026 | 4.086383998e-6 | 1.682164650e-3 | 8.397072601e-4 | 0.0243564239 |
| `(1,0,0)` x3 | 0.3468676724 | 5.746389368e-5 | 1.287109844e-2 | 6.461384974e-3 | **0.0450166206** |
| `(1,1,0)` x3 | 0.08331543793 | 1.380246661e-5 | 1.287109844e-2 | 6.461384974e-3 | 0.0108127097 |
| `(1,1,1)` | 0.02001184529 | 3.315265854e-6 | 1.287109844e-2 | 6.461384974e-3 | 0.0025971450 |

The `a_e^2` and `b_e^2` columns agree with the inherited exact symmetry-sector table to all printed digits (checked in `checks.py`). At `beta=1,N=4`:
`U_C^sec in [0.04501662058, 0.04501662058]`, global `U_C in [0.09154886568, 0.09154886568]`, norm-only `delta_N^sharp in [0.09177491795, 0.09177491795]`, hence
\[
U_C^{sec} < U_C < \delta_N^{sharp},\qquad \frac{U_C}{U_C^{sec}}=2.03367\ldots
\]
with strict disjoint rational intervals. The single-wrap class strictly dominates the other three (certified pairwise).

**5.2 Canonical grid `beta in {1/2,1,3/2,2,3}`, `N=1..10`.** At every odd `N` the certified interval for `U_C^sec` equals the global `U_C` interval exactly; at every even `N` the three strict inequalities `U_C^sec < U_C < delta_N^sharp` are certified and the single-wrap class dominates. Selected certified values (decimal midpoints; intervals in `checks.log`):

| `beta` | `N` | `U_C^sec` | `U_C` (global) | `delta_N^sharp` | `U_C^sec / U_C` |
|---:|---:|---:|---:|---:|---:|
| 1/2 | 4 | 9.486609e-4 | 2.693921e-3 | 2.834900e-3 | 0.3521 |
| 1/2 | 8 | 8.323118e-7 | 2.366297e-6 | 2.490281e-6 | 0.3517 |
| 1 | 4 | 4.501662e-2 | 9.154887e-2 | 9.177492e-2 | 0.4917 |
| 1 | 8 | 1.564884e-4 | 3.192980e-4 | 3.200914e-4 | 0.4901 |
| 3/2 | 4 | 9.916909e-1 | 1.680545e+0 | 1.680749e+0 | 0.5901 |
| 3/2 | 8 | 7.636439e-3 | 1.301670e-2 | 1.301831e-2 | 0.5867 |
| 2 | 4 | 1.736387e+1 | 2.616303e+1 | 2.616318e+1 | 0.6637 |
| 2 | 8 | 2.327547e-1 | 3.536238e-1 | 3.536260e-1 | 0.6582 |
| 3 | 4 | 4.353693e+3 | 5.704506e+3 | 5.704506e+3 | 0.7632 |
| 3 | 8 | 1.242140e+2 | 1.647661e+2 | 1.647661e+2 | 0.7539 |

The largest certified even-cutoff gain on the grid is at `beta=1/2` (factor `2.840` at `N=4`, improving to `2.843` at `N=8,10`); at every even row the gain factor is `1/(U_C^sec/U_C)` between `1.31` and `2.84`. The `N=8`, `N=10` ratios approach `sqrt(c_1(\beta)/c_0(\beta))` as expected from `C(s,\mu)\approx s(1-\mu)/2` for small `s` and the dominance of the single-wrap class (`sqrt(c_1/c_0)=0.4901...` at `beta=1`).

**5.3 Thresholds and beta=2,N=4 cross-check.** At `beta=1`:
- `N=8`: `U_C^sec in [1.564884e-4, 1.564884e-4] > delta = 1.220778e-4` (not below `delta`);
- `N=9`: `U_C^sec in [6.800970e-5, 6.800970e-5] < delta` (certified).
Thus the first cutoff with `U_C^sec < delta` is `N=9`, the same `N_abs(1)=9` as for the global bound; the sector refinement lowers the `N=8` tail by a factor `2.04` but does not cross `delta`. At `beta=2,N=4`, `U_C^sec in [17.36387282, 17.36387282]`, reproducing the previously reported sector-sharp tail `17.36` for the single-wrap flux class, versus global `U_C in [26.16302652, 26.16302652]` and `delta_N^sharp in [26.16318217, 26.16318217]`.

**5.4 Exact rational witness and corruption tests.** The inherited rational witness `s=2/11`, `mu=3/4` gives `D=(1-mu)^2+s^2 mu=169/1936=(13/44)^2` and `C=1/24` exactly; the two-state matrix `K/M=[[41/48, sqrt(35)/48],[sqrt(35)/48,43/48]]` has determinant `3/4=mu` (eigenvalues `3/4,1`) and characteristic root `lambda=1/24`. All exact arithmetic checks pass. Corruption controls: replacing `delta` by `delta/2` flips the `N=9` pass to a reject; replacing the parity-aware next label by the wrong label `N+1` for even `N` yields a weaker bound; the strict even-`N` gain remains real under rational interval arithmetic (not rounding).

---

## 6. Asymptotic and obstruction corollary; scope

**Proposition 4 (weak-coupling behavior; `PROVED`).** Fix `N`. As `beta -> infinity`, for every fixed `n`, `c_n(beta) = 2 I_{n+1}(beta)/beta ~ e^{beta} sqrt(2/(pi beta^3)) (1+O(1/beta))`, so `c_{n+1}/c_n -> 1`. Hence in every sector `s_e(beta) -> 1` and `a_e^2 -> c_0^3`; since `mu=e^{-6 beta} -> 0`, `C(s_e,\mu) -> C(1,0)=1`, and
\[
U_C^{sec}(\beta,N)\sim e^{3\beta}c_0(\beta)^3
\sim \Bigl(\frac{2}{\pi}\Bigr)^{3/2}\frac{e^{6\beta}}{\beta^{9/2}},
\qquad
\frac{U_C^{sec}(\beta,N)}{U_C(\beta,N)}\longrightarrow 1 .
\tag{6.1}
\]
Thus the centre-sector improvement is a finite-`beta` constant-factor gain only; at fixed cutoff it disappears as `beta -> infinity`, and `U_C^sec` diverges exponentially like the norm-only tail. Along any asymptotic-freedom tuning `beta_N -> infinity`, no fixed or slowly growing cutoff can certify a tuned-box bound from these operator-norm ceilings. In particular, the sector-resolved theorem gives no bound on the moving principal tuned box `T_N=Ns`, and neither proves nor refutes `(B_tun)`/`(FL_princ)`; those actual 4D SU(2) Wilson targets remain **OPEN**.

**What is and is not claimed.**
- `PROVED`: Theorem 1 (exact centre-block two-sided compression optimum and sharpness in that class); Proposition 2 (centre-sector decomposition and exact `a_e,b_e` for the actual Wilson slice); Corollary 3 (upper bound `U_C^sec` for the actual Wilson operator at every cutoff); Proposition 4 (weak-coupling asymptotic); exact rational witnesses.
- `PROVED / CERTIFIED` (finite-slice rational interval arithmetic): the sector table at `beta=1,N=4`, the canonical-grid enclosures and strict inequalities, the threshold checks at `beta=1`, and the `beta=2,N=4` cross-check. No floating quadrature or diagonalization enters any of these assertions.
- `OPEN`: the exact sharp constant of the actual Wilson operator `K` outside the centre-block two-sided class (it may be strictly below `U_C^sec`); the moving principal tuned-box criterion `X_N(s) <= 1/8192`; `(B_tun)`, `(B°)`, `(P)`, `(FL_princ)`, Smith `E`, and the mass gap. No claim about continuum or weak-coupling Wilson dynamics is made from the finite-slice bounds.

---

## 7. Files, reproducibility, credits

- `checks.py`: pure Python 3 standard library (`fractions`, `math`, `sys`), deterministic, no file reads, no network, exits 0 iff every assertion passes; includes an exact rational interval library (Bessel positive series, exponential/log series, integer-square-root `sqrt`), the sector theorem evaluation, inherited-table cross-checks, threshold checks, and corruption tests.
- `checks.log`: complete captured run, **216 PASS / 0 FAIL**, exit 0. Reproduce with `python3 checks.py`.
- `REPORT.md`: this report.

Credits/lineage: the exact two-sided compression constant `C(s,mu)` and its two-state/multiplication extremizer, the sharp norm-only tail `delta_N^sharp`, the centre-sector decomposition and `beta=1` sector table, and the `(1,1,1)` Wilson slice operator/constants are prior results of the campaign, used with attribution; this work supplies the sector-block theorem, the centre-invariance proof for the Wilson weight, the sector-resolved constant `U_C^sec`, the certified grid/threshold computations, and the asymptotic corollary. No external code or unlicensed material was copied; no third-party packages or network resources were used.

**Final label summary.** Theorem 1, Proposition 2, Corollary 3, Proposition 4, and the exact rational witness: **PROVED**. The finite-slice rational interval evaluations, sector table, canonical-grid inequalities, and threshold checks: **PROVED / CERTIFIED** (exact arithmetic). The actual-Wilson sharp constant beyond the centre-block class and all moving principal tuned-box targets: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
