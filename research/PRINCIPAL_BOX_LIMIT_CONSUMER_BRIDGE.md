# Principal-box limits to Wall-I and Wall-II: single-time certificate, explicit gap floor, Schatten-exponent conversion, and minimal missing-hypothesis frontier

## Integrator card

- **Campaign / role:** Principal-box limit campaign · Bridge/Consumer 1 (B1).
- **Exact claims and labels:**
  - Lemma B1-1 (single-time trace trichotomy and equality boundary): `PROVED` order theory plus `COUNTEREXAMPLE` abstract positive trace-class witness inherited and rechecked.
  - Lemma B1-2 (explicit quantitative gap floor `E_{(k)} >= log(k/delta)/s` under `(CTL)_s` and `X_cont(s) <= c`): `PROVED-CONDITIONAL` on `(CTL)_s`.
  - Lemma B1-3 (Hilbert-Schmidt + Schatten-`p` single-box consumer feed and exact exponent conversion `p < s N_0`): `PROVED-CONDITIONAL` on named kernel, Schatten, floor-compatibility and strict-margin hypotheses.
  - Corollary B1-4 (consumer constants `D_inf <= Phi_*(c)`, `q <= 0.0019090332`, dyadic gap rate `>= 6.261158339/ell_0`; pinned margin rate `>= 7.396678162/ell_0`): `PROVED-CONDITIONAL` on quoted Smith/v4/MAC inputs.
  - Bridge DAG, acyclicity, no-back-edge theorem and minimal missing-hypothesis frontier: `PROVED` finite graph algebra over named inputs.
  - Prime all-ray obstruction sign-convention erratum: `PROVED` finite exact check; obstruction itself unchanged.
- **Scope:** every new lemma is exact algebra/order theory or a conditional bridge for abstract positive transfer operators and the fixed coarse torus. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, `(H2)_diag`, the mass gap and Clay remain `OPEN`.** No 2D, finite-group, abstract-spectrum or conditional result is presented as an actual-Wilson proof.
- **Authoritative constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4`; `a_*=log(1/delta)=9.0108523115021573`; `2/137=0.0145985401459854`; `C_*=1708/25=68.32`; `C_*(2/137)=3416/3425`; `log(3425/3416)=0.00263119578786518`; `Phi_*(c)=2.7942523523224948e-5`; `C_* Phi_*(c)=0.0019090332071067284`; `log(1/(C_* Phi_*(c)))=6.261158339362721`; `Phi_*(p_8)=8.976677691371395e-6` with `p_8=(32/63)^8/64=6.923017938763898e-5`; `log(1/(C_* Phi_*(p_8)))=7.396678162178028`; `x_*=0.002711571818314235`; `R_*=5.170790562716`; `delta_10^max=9.892662648326594e-4`.
- **Files:** `REPORT.md` (this note); `checks.py` → `checks.log` (**72 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files); `bridge_dag.json` (machine-readable nodes/edges/constants); `missing_hypotheses.json` (minimal frontier).
- **One-line public summary:** Machine-checkable bridge from principal-box trace limits to Wall-I (Smith `E`), with exact constants, three new consumer lemmas, and the complete minimal missing-hypothesis frontier for the actual-Wilson walls.
- **Opening exploited:** the preceding principal-box consumer DAG and equality counterexample, the Schatten-tail propagation and tightness-exponent theorems, the all-ray obstruction and block-spin equivariance, and the consumer-chain audit, all mapped onto the fixed Wall-I / Wall-II / existence target statements in `MINIMAL_EQUIVALENT_STATEMENT`, `CIRCULARITY_REDTEAM` and the master implication graph.
- **Ledger item moved:** the principal-box consumer bridge (bridge from principal-box limits to `(B_tun)`, Smith `E`, `(H2)` and the mass gap with constants) from an open-prose consumer sketch to a machine-checked, minimal-hypothesis bridge with exact constants and explicit no-go edges; no actual-Wilson analytic input is closed.

---

## 0. Verdict at a glance

1. **The Wall-I consumer needs strictly less than full `(CTL)`.** There are exactly two minimal abstract `(B_tun)` entry routes from principal-box data: (a) a single finite-`N` supremum margin `limsup_N X_N(s) < c` with no convergence assumption at all; or (b) one-box convergence `(CTL)_s` together with `X_cont(s) < c` at the same box. No `(P)` and no all-`t` `(CTL)` is needed. At `X_cont(s)=c` the limit is provably insufficient even under all-`s` `(CTL)_s` and `(P)_s` (the 8-sector equality family passes or fails `(B_tun)` at identical continuum limits).
2. **Explicit quantitative gap floor (`PROVED-CONDITIONAL`).** If `(CTL)_s` holds and `X_cont(s)<=c` (in particular if `(B_tun)` holds at box `s`), the `k`-th smallest surviving excited limit atom obeys `E_{(k)} >= log(k/delta)/s`; in particular every finite limit atom has `E >= a_*/s = 9.010852311502157/s`. Under strict `X_cont(s)<c` the floor strictly improves. This replaces the qualitative bottom-gap lemma with an exact, checkable constant.
3. **Exact Schatten-exponent conversion (`PROVED-CONDITIONAL`).** On a fixed coarse torus with coarse spacing `N_0`, exact straight-path coarse actions and floor compatibility `N_0 s in N`, Hilbert-Schmidt convergence plus a uniform Schatten-`p` bound gives total excited-trace convergence at every physical time `t > p/N_0` (because `L_K(t)=Tr(R_K^{t N_0})`). Hence a single-box Wall-I feed at box `s` needs only **one** exponent `0 < p < s N_0` and one strict limit margin `X_inf(s) < c`; all-`p` Schatten bounds are not needed for `(B_tun)`. The threshold `t>p/N_0` is sharp: local 2D U(1)/SU(2) gauge families with uniform action convergence have convergence threshold exactly `t_U/N_0` for every `t_U in (0,1)`.
4. **Exact consumer rate constants.** If `X_cont(s)<=c`, the universal PSTS bound gives `D_inf <= Phi_*(c)=2.7942523523e-5`; consequently `q<=C_* Phi_*(c)=0.0019090332` and the Smith dyadic gap rate is at least `ell_0^{-1} log(1/(C_* Phi_*(c)))=6.261158339/ell_0`. If a moving-box `(B_tun)` is pinned to `s=16 t_0` with the strict margin `p_8=6.92301794e-5<c`, the rate strengthens to `7.396678162/ell_0`. Both exceed the generic threshold rate `log(3425/3416)/ell_0=0.0026311958/ell_0`.
5. **Minimal missing-hypothesis frontier (machine-checked).** For actual 4D SU(2) Wilson the complete minimal frontier for Smith `E` has three routes:
   - `{limsup_N X_N(s)<c, MAC/pinning, Smith-Wilson match}`;
   - `{(CTL)_s, X_cont(s)<c, MAC/pinning, Smith-Wilson match}`;
   - `{kernel Hilbert-Schmidt convergence, Schatten-`p` (`p<sN_0`), floor compatibility `N_0 s in N`, coarse limit `X_inf(s)<c`, MAC/pinning, Smith-Wilson match}`.
   Wall-I gap adds `{Smith decay lemmas, Smith existence half}`; scalar Wightman adds `{I2, Balaban B1-B3, beta_B>0/Remark 4.7 reading, marked-source readings 5-6}`. Wall-II has the disjoint frontier `{Cor. 166 H1, (H2)_diag, Def.-44 limit, regularity}`. **No principal-box-limit node feeds Wall-II, `(I1)`, `(I2)`, `O4c`/`L10`/`(SI+)` or continuum/OS existence, and no Wall/consumer/existence node feeds back into any principal-box-limit target.**
6. **Erratum found while rechecking the all-ray obstruction.** The printed spectral-realization formula `E_{N,1}=1+1_{N prime}` in the preceding all-ray report reverses the prime/composite labels relative to its own stated limits (`e^{-t}` on primes, `e^{-2t}` on composites, common ray limit `e^{-2t}`). The corrected convention is `E_{N,1}=2-1_{N prime}` (prime `1`, composite `2`); the all-ray/common-limit obstruction is unchanged. Exact prime/composite checks for `L=2..15`, `N_0=1..40`, `K=1..8` and the ray-limit formula are in `checks.log` §B.

---

## 1. Setting and exact inherited dictionary

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N=floor(N s)`, `s_N=T_N/N -> s`, spatial lattice torus side `2T_N`, and principal-tuned coupling `beta_N`. Let `R_{N,s}=T_{N,s}/||T_{N,s}||` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions with centre decomposition `e in Z_2^3`, excited levels `E_{e,j}^{(N,s)}=-N log r_{e,j}^{(N,s)}`, and ordered indices `j>=j_e` (`j_0=1` neutral, `j_e=0` for `e!=0`). Define
\[
L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}},\qquad
\theta_N(s)=\sum_e L_{e,N}^{(s)}(s_N)=\operatorname{Tr}R_{N,s}^{T_N}-1,\qquad
X_N(s)=\log(1+\theta_N(s)).
\]
These are exact finite-`N` identities (`PROVED` finite algebra; `DICT`). The Wall-I threshold is
\[
c=\frac1{8192}=2^{-13},\qquad \delta=e^c-1,\qquad
X_N(s)\le c \iff \theta_N(s)\le\delta.
\]
The targets are:
- `(CTL)_s`: for every `e` and `t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,infinity)`;
- `(P)_s`: ordered finite spectral convergence `E_{e,j}^{(N,s)}->E_{e,j}^{(inf,s)}<infinity` for every `e,j`;
- `(FV-LIM)_s`: `(CTL)_s` plus infinite atoms sectorwise (equivalently `(CTL)_s and (P)_s` at the cubic box);
- `(RG-LIM)`: fixed-coarse exact coarse actions `A_K^{(N_0)}=B_L^K A_{W,beta_{N_K}}` on `N_K=L^K N_0`;
- `(B_tun)`: `exists s>0, N_0` such that `X_N(s)<=c` for all `N>=N_0`;
- Smith `E`: `exists ell_0 in 2M_B N, K` such that `D_N(h;ell_0)<=2/137` for all `N>=K`.

All actual-Wilson statements above are `OPEN`; the finite dictionary is `PROVED`.

---

## 2. Lemma B1-1 - Single-time trace trichotomy (`PROVED`)

For fixed `s>0` put
\[
\ell(s):=\liminf_{N\to\infty} X_N(s)\in[0,\infty],\qquad
u(s):=\limsup_{N\to\infty} X_N(s)\in[0,\infty].
\]
Then:
1. **Strict upper margin without any limit.** If `exists s>0` with `u(s)<c`, then `(B_tun)` holds at that `s`: taking `eps=(c-u(s))/2>0`, there is `N_0` with `X_N(s)<=u(s)+eps<c` for all `N>=N_0`.
2. **Failure.** If for every `s>0` there are infinitely many `N` with `X_N(s)>c` (in particular if `u(s)>c` for all `s`, or if `u(s)=c` and `X_N(s)>c` infinitely often), then `(B_tun)` fails.
3. **Convergent box.** If `(CTL)_s` holds at `s`, then `X_N(s)->X_cont(s)=log(1+\theta_inf(s))` with `\theta_inf(s)=\sum_e L_{e,\infty}^{(s)}(s)` (shifted-time convergence with `s_N->s` and `|s_N-s|<=1/N`). Hence:
   - `X_cont(s)<c` implies `(B_tun)` at `s`;
   - `X_cont(s)>c` implies `(B_tun)` fails at `s`;
   - `X_cont(s)=c` is undecided by the limit.
4. **Equality is genuinely undecided.** The 8-sector family with weights `w_{e,j}=(delta/8)2^{-(j+1)}` (`j>=0`) and continuum energies
   \[
   E_{e,j}^{(\infty,s)}=\frac{\log(16/\delta)+j\log 2}{s}
   \]
   has `theta_inf(s)=delta` and `X_cont(s)=c` for every `s>0`, with `(CTL)_s` and `(P)_s` at every box. The two finite-`N` shifts
   \[
   E_{e,j}^{(N,s),\pm}=E_{e,j}^{(\infty,s)}\pm\frac{1}{Ns}
   \]
   have the same ordered continuum limits at every box and the same all-`t` continuum traces, yet `theta_N^+(s)=delta e^{-1/N}<delta` (so `(B_tun)` holds) while `theta_N^-(s)=delta e^{1/N}>delta` (so `(B_tun)` fails at every box). Exact sums, signs, `(P)`, and all-`t` traces at `s in {0.5,1,2}`, `N in {2,5,10,100}`, `t in {0.2,0.5,1,2}` are checked in `checks.log` §C (C2-C3). Single-atom boundary `X_N(s)=c\pm 1/N`, `E_N=-log(e^{c\pm 1/N}-1)`, is checked in C4.
5. **All-`s` comparison.** Under `(CTL)_s` for every `s>0`,
   \[
   \exists s>0:\ X_{\rm cont}(s)<c \;\Longrightarrow\; (B_{\rm tun}) \;\Longrightarrow\; \exists s>0:\ X_{\rm cont}(s)\le c .
   \]
   Neither reverse implication holds at equality; `(B_tun) doubleness-arrow exists s X_cont(s)<=c` is false even under all-`s` `(CTL)_s and (P)_s` (item 4). Exact order-theoretic sequences `X_N=c\pm1/N` and the `limsup<c` implication are checked in C1 and C5.

**Consequence.** A finite-`N` uniform bound `sup_{N>=N_0} X_N(s)<c` is already a complete `(B_tun)` certificate with zero convergence hypotheses; the principal-box limit is needed only when one wants to replace that finite-`N` bound by a single continuum number `X_cont(s)`.

---

## 3. Lemma B1-2 - Explicit quantitative gap floor (`PROVED-CONDITIONAL`)

**Lemma.** Fix `s>0` and assume `(CTL)_s`. Let `E_{(1)}<=E_{(2)}<=...` be the multiset of finite limiting excited levels across all eight centre sectors (with multiplicities; if fewer than `k` finite atoms exist, set `E_{(k)}=+infinity`). If `X_cont(s)<=c` (equivalently `theta_inf(s)<=delta`), then for every `k>=1`
\[
E_{(k)}\ge\frac{1}{s}\log\frac{k}{\delta}=\frac{a_*+\log k}{s},
\qquad a_*:=\log(1/\delta)=9.010852311502157\ldots .
\tag{B1-2}
\]
In particular:
1. every finite limiting excited atom satisfies `E>=a_*/s`; hence the bottom gap `gamma_s=inf{E_{e,j}^{(\infty,s)}>0}` exceeds `a_*/s` whenever any finite atom exists (and equals `+infinity` otherwise);
2. for every `eta>0` there is `N_0` such that for all `N>=N_0`, all `e` and every fixed `j>=j_e` with `E_{e,j}^{(\infty,s)}<infinity`, one has `E_{e,j}^{(N,s)}>=a_*/s-eta`;
3. if `X_cont(s)<c` strictly, say `theta_inf(s)<=delta-epsilon` with `epsilon>0`, then the stronger floor `E_{(k)}>=log(k/(delta-epsilon))/s` holds;
4. if `X_cont(s)<=c`, there is no surviving zero-energy excited atom (`E=0` would contribute `1>delta` to `theta_inf(s)`; equivalently `X_cont(s)>=log2=0.693147...>c`).

**Proof.** Under `(CTL)_s`, Laplace reconstruction gives a purely atomic locally finite limit measure `nu` with integer multiplicities and finite total `theta_inf(s)=\sum_{lambda} e^{-s lambda}` (including multiplicities in the sum). If `E_{(k)}<infinity`, at least `k` atoms have energy `<=E_{(k)}`, so
\[
\delta\ge\theta_\infty(s)\ge k\,e^{-sE_{(k)}},
\]
which rearranges to (B1-2). The statements (1)-(4) follow immediately (`log2>1/8192`). Ordered convergence `E_{e,j}^{(N,s)}->E_{e,j}^{(\infty,s)}\in[0,\infty]` (Laplace reconstruction, `PROVED-CONDITIONAL` on `(CTL)_s`) gives (2). ∎

**Consumer reading.** Combine with `(B_tun)` at box `s`: `(B_tun)` gives `X_cont(s)<=c` under `(CTL)_s`, so Wall-I success automatically yields an explicit uniform gap floor at the same box. Numerical checks D1-D6: exact boundary `sE=a_*`; geometric spectrum `w_k=delta 2^{-k}` with `sE_k=a_*+k log2>=a_*+log k`; equal-weight 3-atom saturation; strict-margin improvement; zero-mode comparison.

---

## 4. Lemma B1-3 - Hilbert-Schmidt + Schatten-`p` single-box bridge and exact exponent conversion (`PROVED-CONDITIONAL`)

Let `L>=2`, `N_0>=1`, and `s>0` satisfy the floor-compatibility condition
\[
N_0 s\in\mathbb N .
\tag{B1-3a}
\]
Then `T_{L^K N_0}=L^K T_{N_0}` for every `K>=1` (all-`K` exact straight-path blocking; `PROVED`, checked in E4; non-compatible example `N_0=2,s=3/4,L=2` has `T_4=3!=2T_2` in E5). Let `A_K=B_L^K A_{W,\beta_{N_K}}` be the exact coarse actions on the fixed coarse torus at spacing `1/N_0`, with normalized positive transfer operators `R_K` and excited traces `L_{e,K}(t)=Tr(R_{K,e}^{t N_0})-1` in centre sector `e` (or globally `L_K(t)=\sum_e L_{e,K}(t)`). Assume:
- **(H1) Hilbert-Schmidt convergence:** `||R_K-R_inf||_2->0` (sectorwise, or globally); this follows from uniform convergence of continuous local gauge-invariant actions on the compact coarse link space.
- **(H2_p) Schatten bound at one exponent `p>0`:** `sup_K Tr(R_K^p)<infinity` (or sectorwise).

Then for every physical time `t>p/N_0`,
\[
L_{e,K}(t)\longrightarrow L_{e,\infty}(t)\in[0,\infty)\qquad(\text{all sectors }e),
\tag{B1-3b}
\]
and in particular, if `0<p<s N_0` and the coarse limit obeys
\[
X_\infty(s):=\log\bigl(1+\textstyle\sum_e L_{e,\infty}(s)\bigr)<c,
\tag{B1-3c}
\]
then `X_{N_K}(s)->X_\infty(s)<c` along the ray `N_K=L^K N_0`, so `(B_tun)` holds on that ray (and on the full principal sequence if the same bound is uniform over non-ray cutoffs or if the consumer is the Smith geometric sequence with fixed odd `L>=13`).

**Proof.** For a coarse transfer operator with energies `E_{K,j}=-N_0\log r_{K,j}`, the physical-time excited trace is `L_K(t)=\sum_j e^{-tE_{K,j}}=\sum_j r_{K,j}^{tN_0}=Tr(R_K^{tN_0})-1`. Apply the Schatten-tail lemma: Hilbert-Schmidt convergence gives `R_K->R_inf` in operator norm and `r_{K,j}->r_{\infty,j}` for every fixed `j`. Fix `t>p/N_0`, so `tN_0>p`, and `eps>0`. Choose `J` with `(2r_{\infty,J+1})^{tN_0-p} C<eps/2`, where `C=sup_K Tr(R_K^p)<infinity`. For large `K`, `r_{K,J+1}<=2r_{\infty,J+1}`, hence
\[
\sum_{j>J} r_{K,j}^{tN_0}
\le r_{K,J+1}^{tN_0-p}\sum_{j>J} r_{K,j}^{p}
\le (2r_{\infty,J+1})^{tN_0-p}C<\frac{\eps}{2}.
\]
The first `J` terms converge termwise, so the traces Cauchy-converge to `Tr(R_\infty^{tN_0})`. Sectorwise follows by applying the same argument to the blocks `R_{K,e}` (block HS convergence and block Schatten bounds are implied by the global hypotheses). ∎

**Exact exponent statement and sharpness.**
- `(H2_p)` is literally `sup_K L_K(p/N_0)<infinity`, i.e. `t_U<=p/N_0` in the layer-cake tightness exponent of the fixed coarse torus. The lemma converts this into trace convergence for all `t>p/N_0`, not at `t=p/N_0`; monotonicity gives a uniform bound for `t>=p/N_0`.
- The strict condition `p<sN_0` is exactly what is needed for a single-box feed at `s`. If one has a sequence of exponents `p_k\downarrow0` with uniform Schatten bounds, one obtains all-`t` trace convergence on the ray.
- **Sharpness.** In the local 2D U(1) gauge family (rational Poisson kernel plus a positive cosine perturbation of height `a_K=2^{-K}` on modes `1..M_K=2^{\lfloor K/4\rfloor}`) the actions converge uniformly in `C^0`, `(P)` holds, `||R_K-R_\infty||_2->0`, and the convergence threshold is `t_U=1/4` (for every `c in (0,1)` an analogous family with threshold `t_U=c` exists; 2D SU(2) rational Poisson characters give the same). Under the conversion `t_phys=t/N_0`, this realizes `t_U=c/N_0` while `(H2_p)` holds for `p>=c` and fails for `p<c`; choosing `c=p` shows the threshold `t>p/N_0` cannot be relaxed to `t>=p/N_0` or below. Uniform `C^0` action convergence alone gives only the ceiling `t_U<=1/N_0`, and Hilbert-Schmidt (`p=2`) alone gives only `t_U<=2/N_0`.
- Exact conversion identity `e^{-t(-N_0\log r)}=r^{tN_0}`, the exact Fraction tail inequality, sample threshold table, floor-compatibility checks, and the 2D U(1) lower-bound growth check are in `checks.log` §E (E1-E8).

**Unnamed-hypothesis warning.** If `N_0 s` is not an integer, exact blocking does not hold at every level; a floor-correction continuity argument is a separate open input (generic-`s` floor compatibility), not supplied by Lemma B1-3. Likewise `(H1)+(H2_p)` alone do not supply uniformity over non-ray cutoffs if the intended target is the full principal sequence rather than the Smith geometric sequence.

---

## 5. Corollary B1-4 - Exact Wall-I constants and gap rate (`PROVED-CONDITIONAL` on quoted consumer inputs)

Assume the quoted Smith/v4/MAC inputs (`SMITH_DECAY`, `MAC_PINNING`, `SMITH_WILSON_MATCH`) and suppose `X_cont(s)<=c` at an admissible cubic box (in particular this follows from `(B_tun)` plus `(CTL)_s`). The universal PSTS bound for every `S>=3` and `x=X_{(2S)^3}(S)` is
\[
D(2S)\le\Phi_*(x):=2\sum_{i=0}^3 2^{3-i}\log\!\left(1+\left(e^{3^i x}-1\right)^2\right).
\tag{B1-4a}
\]
Then:
1. `D_inf <= Phi_*(c) = 2.794252352322495e-5 < 2/137` (A11).
2. `q := C_* D_inf <= C_* Phi_*(c) = 0.0019090332071067284 < 3416/3425` (A15).
3. Every dyadic gap rate `m < ell_0^{-1}\log(1/(C_* D_inf))` is available; in particular
   \[
   m\ \ge\ \frac{1}{\ell_0}\log\frac{1}{C_*\Phi_*(c)}
   =\frac{6.261158339362721}{\ell_0}
   \]
   (strictly above the generic threshold rate `log(3425/3416)/ell_0=0.00263119578786518/ell_0`).
4. If a moving-box `(B_tun)` is converted to the pinned box `s=16t_0` with the exact strict margin `p_8=(32/63)^8/64=6.923017938763898e-5<c`, then
   \[
   D_\infty\le\Phi_*(p_8)=8.976677691371395\times10^{-6},\qquad
   m\ge\frac{7.396678162178028}{\ell_0}.
   \]
5. Exact threshold brackets and certificates: `x_*` (root of `Phi_*(x)=2/137`) satisfies `0.002711571818314 < x_* < 0.002711571818315` (A12); `delta_10^max=(25/1708)(3416/3425)^{1024}=9.892662648326594e-4` lies in `(c,x_*)` and satisfies `Phi_*(delta_10^max)<2/137` (A13); `R_*=5.170790562716` (A14); the `15/2` pinning margin satisfies the exact rational square inequality `(32/63)^{15}/64^2 < c^2` and equals `9.71383545350417e-5<c` (A7-A8); `0<Phi_*(c)<c<delta<2/137<log2` (F3). The zero-mode exclusion `log2/c>5678` is A19.

These are consumer constants, not estimates on actual Wilson dynamics; `X_cont(s)<=c`, `(B_tun)`, `E` and the mass gap remain `OPEN`.

---

## 6. Consumer bridge DAG, no-back-edge certificate and missing-hypothesis frontier

`bridge_dag.json` contains the complete machine-readable graph (65 nodes, 21 AND-hyperedges) built from accepted results and named inputs; `checks.py` §G verifies all properties without reading the file.

**Derivations (labels in parentheses):**
- `(CTL)_s + X_cont(s)<c -> (B_tun)` (consumer theorem C2(2)); `limsup_N X_N(s)<c -> (B_tun)` (B1-1).
- `(B_tun) -> (B_tun)_ray`; `{(H1),(H2_p),N_0 s in N, X_inf(s)<c} -> (B_tun)_ray` (B1-3).
- `(B_tun)_ray + {MAC/pinning, Smith-Wilson match} -> Smith E` (quoted v4 Thm 13(a)/Smith-Wilson equivalence; Smith's exact-shooting sequence is itself the geometric ray with fixed odd `L>=13`).
- `Smith E -> E4_coord`; `Smith E + {Smith Lemma 10.75, Prop 10.76, Thm 10.18} + Smith existence half -> Wall-I gap`.
- `Smith E + (I2) -> E1_scalar`; `Smith E + (I2) + E1_scalar + OS Hilbert -> scalar Wightman`.
- `Wall-II gap`: `{Cor. 166 H1, (H2)_diag, Def.-44 limit, regularity} -> Wall-II gap`.
- Existence branch: `Balaban B1-B3 -> containment Thm 4.8(i)-(iv)`; `+ 0<beta_B<=1/7 and Remark 4.7 reading -> UV stability Thm 4.8(v)`; `+ marked-source readings 5-6 -> continuum Schwinger Thm 5.50 -> OS Hilbert`; `+(I1) -> OPE Thm 7.43`; `(I2) -> (FT) Prop 8.35`; `(I2)+(FT)+CONT -> Ward Thm 8.46`.
- `(CTL)_s + (B_tun) -> gap floor E_(k)>=log(k/delta)/s` (B1-2).

**Graph checks (G1-G17):**
- 65 nodes · 21 hyperedges · acyclic (Kahn topological order covers all nodes); every derived node has an incoming hyperedge.
- **No back-edge:** no Wall/consumer/existence node reaches any principal-box open target/input `CTL_s, CTL_ALL_S, P_s, RG_LIM_s, FV_LIM_s, U_tight, INT_CONV, LIMSUP_LT_C, XCONT_LT_C, XINF_RAY_LT_C, ALIM_MOD_C, KERNEL_HS, SCH_p`.
- **Wall separation:** no principal-box/bridge node reaches `(H2)_diag`, `BP_loc`, Wall-II gap, `(X_avg)+(BL)` or SDPI alternatives; no principal-box/bridge node reaches `(I1)`, `(I2)`, `O4c`, `(SI+)`, literal L10, `CONT_SCHWINGER`, `OPE`, `WARD`, `FT`, UV stability or containment. Wall-II does not reach Smith `E`/`(B_tun)`/Wall-I; the `O4c` branch does not reach Smith `E`/`(B_tun)`/`(CTL)_s`. Wall-I reaches `E4_coord`, scalar Wightman (with `(I2)`/OS) and the Clay mass-gap node only through the separately named existence/OS inputs.
- **Minimal missing-hypothesis frontier** (inclusion-minimal leaf sets; each leaf is either actual-Wilson `OPEN` or a named quoted/restriction input):
  - `(B_tun)`: `{limsup_N X_N(s)<c}` or `{(CTL)_s, X_cont(s)<c}`.
  - `(B_tun)_ray`: the two above plus `{KERNEL_HS, SCH_p, FLOOR_N0s, XINF_RAY_LT_C}`.
  - Smith `E`: each ray route union `{MAC_PINNING, SMITH_WILSON_MATCH}`.
  - Wall-I gap: each Smith `E` route union `{SMITH_DECAY, SMITH_EXIST_HALF}`.
  - Wall-II gap: `{H1_COR166, H2_DIAG, DEF44_LIMIT, REGULARITY}`.
  - Scalar Wightman: each Smith `E` route union `{I2, BALABAN_B1B3, BETA_B_REMARK47, READINGS_56}` (plus shared `(I2)` already listed).
- The frontier is an antichain for every target; named quoted inputs appear explicitly (`MAC_PINNING`, `SMITH_WILSON_MATCH`, `SMITH_DECAY`, `SMITH_EXIST_HALF`, `H1_COR166`, `BALABAN_B1B3`, `BETA_B_REMARK47`, `READINGS_56`, `FLOOR_N0s`); actual-Wilson open leaves are exactly `CTL_s, CTL_ALL_S, P_s, RG_LIM_s, FV_LIM_s, U_tight, INT_CONV, LIMSUP_LT_C, XCONT_LT_C, XCONT_LE_C, XINF_RAY_LT_C, ALIM_MOD_C, KERNEL_HS, SCH_p, SMITH_E, H2_DIAG, BP_LOC, DEF44_LIMIT, REGULARITY, XAVG_BL, SDPI_M1M2, I1, I2, O4C_L10, SI_PLUS, L10_LITERAL`.

**What each named missing hypothesis means for actual Wilson.**
- `CTL_s`, `CTL_ALL_S`, `P_s`, `RG_LIM_s`, `FV_LIM_s`: the open actual principal-box convergence/spectral/block-spin limits.
- `KERNEL_HS`, `SCH_p`, `XINF_RAY_LT_C`: analytic/Schatten inputs on the fixed coarse torus; `SCH_p` at one exponent `p<sN_0` suffices for a single-box `(B_tun)` feed (Lemma B1-3), while all-`t` convergence needs `p_k\downarrow0`.
- `FLOOR_N0s`: floor-compatibility restriction `N_0 s in N`; generic-`s` floor correction is separate and open.
- `LIMSUP_LT_C`, `XCONT_LT_C`: single-box trace margin decisions; no `(P)` or all-`t` input required.
- `MAC_PINNING`, `SMITH_WILSON_MATCH`, `SMITH_DECAY`, `SMITH_EXIST_HALF`: quoted external v4/Smith/MAC inputs (universal `MAC(2)`, strict pinning margins, Smith-Wilson identity, Lemmas 10.75/Prop 10.76/Thm 10.18 and the existence half).
- `H1_COR166`, `H2_DIAG`, `DEF44_LIMIT`, `REGULARITY`: Wall-II inputs; `H2_DIAG` quantifies over all intermediate non-Wilson tower laws and uniform/summable constants, and Def.-44 limit/nontriviality/regularity are separate.
- `I1`, `I2`, `O4C_L10`, `SI_PLUS`, `L10_LITERAL`: existence/UV/OPE/stress branches, independent of the principal-box campaign and of Wall-I/II except that `(I2)` enters scalar `E1`/Wightman and OS existence enters Clay reconstruction.
- `BALABAN_B1B3`, `BETA_B_REMARK47`, `READINGS_56`: quoted existence-chain inputs; `beta_B>0`, Remark 4.7 and the marked-source readings are `PROOF SKETCH`/hypothesis-level, not proved here.

---

## 7. Exact checks (`checks.py` → `checks.log`, 72 PASS / 0 FAIL)

Run from this report's directory: `python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files; also writes `bridge_dag.json`, `missing_hypotheses.json`, `checks.log`). Sections:

- **A (20 checks):** exact Fraction/Decimal constants and brackets: `c`, `delta`, `a_*`, `log2`, `13log2-a_*`, pinning margins `p_8`, `p_15` (exact rational square inequality), `C_*`, `C_*2/137=3416/3425`, `log(3425/3416)`, `Phi_*(c)`, root `x_*`, `delta_10^max`, `R_*`, `C_*Phi_*(c)`, rates `6.261158...` and `7.396678...`, orderings, zero-mode ratio.
- **B (4 checks):** prime/composite non-initial ray cases (4466 exact cases, 0 primes), corrected sign convention `E_{N,1}=2-1_{N prime}`, spectral ray limit `e^{-2t}` with decaying tail, distinct prime/composite limits.
- **C (5 checks):** exact `c\pm1/N` sequences, equality-family signs and all-`t` geometric traces, single-atom boundary inversion, `limsup<c` implication.
- **D (10 checks):** boundary `exp(-s a_*/s)=delta` for five scales, geometric spectrum `k`-th atom bound, equal-atom saturation, strict-margin improvement, counting identity, zero-mode comparison.
- **E (8 checks):** exact Fraction tail inequality, conversion identity, threshold table, floor-compatibility all-`K` identity and counterexample, 2D U(1) threshold lower-bound growth, physical `t_U` conversion, ceiling statements.
- **F (4 checks):** consumer rate constants and strict-margin orderings.
- **G (21 checks):** DAG acyclicity, node/edge sanity, no-back-edge, Wall separation, exact minimal frontiers for `(B_tun)`, `(B_tun)_ray`, Smith `E`, Wall-I gap, Wall-II gap, Wightman scalar; antichain checks and deterministic artifact writing.

All checks verify finite exact algebra, arithmetic brackets, finite graph properties and explicit finite-dimensional counterexample arithmetic; they do not prove any actual-Wilson analytic estimate.

---

## 8. Scope, labels, credits and reproducibility

- **`PROVED`:** finite-`N` dictionary (inherited); Lemma B1-1 abstract order theory; all exact rational/Decimal constant brackets and closures; DAG acyclicity, no-back-edge and minimal-frontier computation; prime-ray finite check and sign-convention erratum.
- **`PROVED-CONDITIONAL`:** Lemma B1-2 on `(CTL)_s`; Lemma B1-3 on `(H1)+(H2_p)+N_0 s in N + X_inf(s)<c`; Corollary B1-4 on quoted Smith/v4/MAC inputs; all conditional consumer implications in the DAG.
- **`COUNTEREXAMPLE`:** abstract 8-sector equality family (same all-`s` `(CTL)+(P)` and `X_cont=c`, opposite `(B_tun)`); finite-time PTE/Thue-Morse separation and prime/all-ray separation (inherited and rechecked); local 2D U(1)/SU(2) `t_U=c` families establishing sharpness of `p<sN_0` and the `t_U` ceilings (inherited).
- **`NUMERICAL`:** none new; all values are exact Fraction/Decimal enclosures.
- **`OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, `(H2)_diag`, `BP_loc`, `(H1)` for all tori, `(I1)`, `(I2)`, literal L10, `(SI+)`, `O4c`/`c2`, Def.-44 limit/regularity, mass gap and Clay.

**Lineage.** Inherited internal results are credited by document/topic: the continuum-Hamiltonian and renormalized-spectrum packages (finite-`N` dictionary, Laplace reconstruction, `(FV-LIM)`, shifted-time convergence); the principal-box attack and all-ray obstruction; the preceding principal-box obstruction/tightness report (prime obstruction, finite-group `Z_q` limit, block/Schatten identities); the Schatten-tail propagation and tightness-exponent report (Lemma 2.1, Cor. 2.2, Theorems 3.1-3.2, 4.1-4.2, 5.1); the consumer-chain B1 theorem and equality counterexample; the B2 consumer theorem, Theorem AP, exact rational `(B_tun)`-without-`(CTL)` witness and previous 45-node DAG; the minimal single-cubic-torus equivalence; the master implication graph and circularity red-team map; and the existence-chain audit (`O4c/L10`, `(I1)/(I2)`, Ward/OS, `(SI+)`). Where an inherited formula conflicted with its stated conclusion (prime indicator in the all-ray spectral realization), the erratum is recorded above and the corrected exact form is checked in `checks.py` §B.

**External credits / licence.** No external data, code or unlicensed material was copied or used as a proof input. External context remains as recorded in the consumer/minimal-equivalence syntheses: an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence/subsequence only, no unique limit, no mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol, no gap); Alpöge-Sussman (no licence, cite only); Cohen "One phase or many?" (cite only); arhancanli/yang-mills-mass-gap (no licence, cite only; work in progress, "mass gap NOT proved"; its `2^{-13}` numerical coincidence is a false friend for `c`); 3D comparators `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon preprints (CC-BY-4.0) are adjacent-dimension only. No breakthrough or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
