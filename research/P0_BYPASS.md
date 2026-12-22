# P0_BYPASS - p=0/p=3 residual response for actual Wilson block RG: conditional bypass, sharp obstruction, and what remains OPEN

**Working directory (all outputs):** `[internal archive]`
**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, **OPEN**. Solvable examples are explicitly marked as *not* assertions about the actual 4D SU(2) Wilson measure.

---

## 0. Verdict at a glance

1. **The p=0 / p=3 transfer algebra is exact and unchanged (`PROVED-CONDITIONAL`, re-verified).** If the terminal residual response satisfies
   \[
   \tag{R_p}\qquad |\rho_{N,K}(S)|\le C_p\,S^p x_K,\qquad x_K\le L^{-(a-\upsilon)K}\ (\text{via }H_{\rm vol}\text{ contraction}),
   \]
   then on the growing box \(S_K=L^{(s-1)K}\)
   \[
   |D_N(S_K)-D_K(S_K)|\le (16+2^p)\,C_p\,L^{-[\,a-\upsilon-p(s-1)\,]K}.
   \tag{0.1}
   \]
   Hence \(p=0\) removes the \(s\)-restriction (constant \(17=16+1\), rate \(L^{-(a-\upsilon)K}\)); \(p=3\) gives constant \(24=16+8\) and strict condition \(s<1+(a-\upsilon)/3\). For \(a=2\), \(\upsilon\downarrow0\) and small \(\upsilon\): \(s_{\max}(3)=\frac53-\frac{\upsilon}{3}\approx1.667\) versus \(s_{\max}(4)=\frac32-\frac{\upsilon}{4}\approx1.5\). `checks_output.txt` §2.

2. **On an exact RG orbit the `p=0` residual is identically zero (`PROVED`).** If the exact coarse-graining gives \(Z_N(S)=Q_{N,K}^{S^4}Z_K(S)\) with \(Q_{N,K}\) independent of the side \(S\) (for a probability pushforward \(Q=1\)), then canonical thermodynamic subtraction yields \(G_N(S):=\log Z_N(S)-F_NS^4=G_K(S)\) for every \(S\), i.e. \(\rho_{N,K}\equiv0\), \(D_N(S)=D_K(S)\). This proves `(R_0)` with \(C_0=0\) on a genuine exact orbit. **But actual bare Wilson pairs at Smith's tuned couplings \(\beta_N(h),\beta_K(h)\) are not one exact orbit:** exact shooting fixes one scalar running coordinate \(u_N=h\), and the exact pushforward of a one-plaquette Wilson action is generically not another one-plaquette Wilson action, so \(W_{N,K}:=\mathcal B^{N-K}A_N^W-A_K^W\ne0\). The actual Wilson `(R_0)` is the **off-orbit** finite-size response statement for \(W_{N,K}\). **OPEN.**

3. **No uniform p=0 or p<4 finite-size residual bound for actual Wilson is proved by any audited input (`QUOTE`/`PROVED` reading).** Smith Prop. 4.32's displayed constants are volume-exponential, \(C_B(S,h)\ge C(A_0^{\rm Sm}+2)(1+16S^4)e^{32E_*S^4}\), and do not separate a bulk density from a finite-size response; Bałaban's printed (B3)-(B4) are volume-exponential with no finite-size \(K\)-decay; literal L10 is **OPEN** (`report`, quoting `L10_RECONCILIATION`); the uniform two-loop coefficient work (`report`) constrains \(c_2\), not finite-size free-energy response; report/report only prove the conditional algebra and abstract countermodels. **Actual-Wilson `(R_0)` and `(R_3)` remain OPEN.**

4. **Sharp obstruction to `p=0`: locality + reflection positivity + exact block RG + thermodynamic limit do NOT imply uniform `S^0` response.** In the positive reflection-positive local **4D massless Gaussian** model with a local mass perturbation \(\delta\int\phi^2\), the finite-size excess difference is
   \[
   G(\delta,M)-G(0,M)\simeq \tfrac{\delta}{2}M^2\cdot K_4,\qquad
   K_4:=\lim_{M\to\infty}M^2\bigl(I_4(\infty)-I_4(M)\bigr)\approx0.1392,
   \tag{0.2}
   \]
   i.e. it grows like \(M^2\): exponent \(p=2\), so `(R_0)` fails (while `(R_2)` holds). This is a solvable `NUMERICAL`/`PROVED`-scaling obstruction, not a Wilson counterexample; it shows a gap/massive terminal class (or equivalent spectral input) is indispensable for `p=0`. `checks_output.txt` §5.

5. **Sharp obstruction to `p=3`: the surface/subadditivity estimate does not give `(R_3)`, and a first-order coexistence model actually violates `(R_3)` in the entire p=3 improvement window.**
   - The universal lattice surface bound (report Lemma 4.1) gives, for each cutoff separately, \(|G_r(S)|\le C(\beta_r)L^{3r}S^3\). The difference coefficient is \(C(\beta_N)L^{3N}+C(\beta_K)L^{3K}\sim N L^{3N}\), which **grows** with the cutoffs; no single decaying \(L^{-(a-\upsilon)K}\) coefficient follows (`PROOF SKETCH WITH GAPS` + arithmetic, §3.2).
   - In a 4D positive local first-order coexistence model on a periodic torus (two-state/Peierls regime; e.g. low-temperature 4D Ising on the coexistence line), take the allowed terminal residual to be a small bulk field \(h_K=1/(mM_K^4)\) (set \(m=1\) below). Then the finite-size response is \(O(1)\) - explicitly \(\Delta G=\log(\cosh1)-1=-0.566219\ldots\) - while \(h_K M_K^3=M_K^{-1}\to0\). Embedded with \(x_K:=L^{-(a-\upsilon)K}\) and \(S_K=L^{(s-1)K}\) for any
     \[
     s_{\max}(4)<s<s_{\max}(3)\qquad\bigl(1+\tfrac{a-\upsilon}{4}<s<1+\tfrac{a-\upsilon}{3}\bigr),
     \tag{0.3}
     \]
     the allowed residual satisfies the \(H_{\rm vol}\) norm bound and `(R_4)` (indeed \(S_K^4x_K\ge1\), and \(\to\infty\) for \(s>s_{\max}(4)\), while \(h_K L^{4K}\le x_K\)) but **violates `(R_3)`**: \(S_K^3x_K\to0\) whereas \(|\Delta G|\sim0.566\). Thus the p=3 barrier improvement is broken by first-order/coexistence finite-size response. `COUNTEREXAMPLE` in the positive local first-order class (not SU(2)); `NUMERICAL`/exact algebra §3.3, `checks_output.txt` §4.

6. **Even granted for actual Wilson, `p=3` is a weak improvement; `p=0` is the only one that removes the exponent barrier for the crude direct-seed scale.** A direct seed with exponent \(x\) requires \(x<s<s_{\max}(p)\). For \(a=2,\upsilon\downarrow0\), \(s_{\max}(3)=5/3\): the crude \(x\approx2\) scale gets **no** window even from `p=3`; only a true-scale seed \(x<5/3\) would benefit. `(R_0)` removes the upper bound for every finite \(x>0\). `checks_output.txt` §3.

7. **What would actually give `p=0` for actual Wilson (`PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`).** Terminal strong-coupling/polymer landing of the exact coarse action at scale \(K\), uniformly in \(K\), with the residual \(W_{N,K}\) inside the same analytic polymer class, implies by polymer analyticity that wrapping-polymer (finite-size) contributions are Lipschitz in \(\|W\|_{\rm poly}\) with an \(S\)-uniform constant (the surface/volume factor is beaten by \(e^{-mS/a_K}\)). Hence `(R_0)` holds with \(C_0=O(1)\). But this terminal landing is precisely `(TL)`/`(CB0)` of `RG_CROSSOVER_ATTACK.md` §5, already sufficient for `E` via exact propagation; it is **OPEN**, not a new shortcut. An alternative terminal uniform-gap/mixing hypothesis has the same status. For actual SU(2): **no Tier-1/a candidate result result; `(R_0)` and `(R_3)` OPEN.**

---

## 1. Exact residual-response reduction for actual Wilson block RG

### 1.1 Objects

Let \(L\ge2\) be the block factor, \(a_r=L^{-r}\) the lattice spacing at depth \(r\), \(S\) the physical side of a periodic 4-torus, and \(n_r=Sa_r^{-1}=SL^r\) the lattice side. Let
\[
D_N(h;S):=16\log Z_N(S)-\log Z_N(2S),\qquad
\log I_N(S):=\log Z_N(S)-v_N(h)S^4,
\tag{1.1}
\]
with \(v_N(h)\) side-independent (`QUOTE` Smith Prop. 4.32; `E_RG` §1.2). Then \(D_N=16\log I_N-\log I_N(2S)\) and, for \(N\ge K\ge1\),
\[
D_N(S)-D_K(S)=16\Delta_{N,K}(S)-\Delta_{N,K}(2S),\qquad
\Delta_{N,K}(S):=\log I_N(S)-\log I_K(S).
\tag{1.2}
\]
For any side-independent scalar \(c_{N,K}\) put \(\rho_{N,K}(S):=\Delta_{N,K}(S)-c_{N,K}S^4\). Then
\[
D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S).
\tag{1.3}
\]
This is report Lemma 1 / report Lemma 1 (`PROVED`; rechecked in `checks_output.txt` §1).

### 1.2 The actual Wilson off-orbit defect

Let \(A_N^W:=A_W(\beta_N(h))\) be the bare Wilson action at depth \(N\), and let \(\mathcal B\) be the exact block pushforward (all four directions; `RG_CROSSOVER_ATTACK` Lemma 1.1-1.2). Define on the scale-\(K\) lattice
\[
W_{N,K}:=\mathcal B^{N-K}A_N^W-A_K^W.
\tag{1.4}
\]
Exact partition-function invariance gives, for every compatible physical side \(S\),
\[
\log Z_N(S;A_N^W)=\log Z_K^{(A_K^W+W_{N,K})}(S).
\tag{1.5}
\]
Let \(f_{K,W}\) and \(f_K\) be the infinite-volume free-energy densities (physical units; standard thermodynamic limits at fixed finite-range lattice action) and
\[
G_{K,W}(S):=\log Z_K^{(A_K^W+W_{N,K})}(S)-f_{K,W}S^4,\qquad
G_K(S):=\log Z_K^{(A_K^W)}(S)-f_KS^4.
\tag{1.6}
\]
Then choosing \(c_{N,K}\) to absorb the bulk density difference gives the **exact Wilson residual identity**
\[
\boxed{\ \rho_{N,K}(S)=G_{K,W_{N,K}}(S)-G_K(S)\ }
\tag{1.7}
\]
(`PROVED` algebra). Thus for actual Wilson, `(R_p)` is exactly the statement
\[
\tag{FSR_p}\qquad
\sup_S\bigl|G_{K,A_K^W+W_{N,K}}(S)-G_{K,A_K^W}(S)\bigr|
\le C_p\,S^p\,x_K\qquad(N\ge K),
\]
with \(x_K\) a bound on the terminal discrepancy norm (Smith's Step 2 \(x_K\le A_0^{\rm Sm}\varrho^K\); report/H_vol \(x_K\le A_0L^{-(a-\upsilon)K}\)). Here \(S\) is physical and \(G\) is dimensionless; equivalently in scale-\(K\) lattice units \(M=S/a_K=SL^K\), a local residual of lattice coupling \(w_K\) has volume-normalized norm \(x_K\sim w_K L^{4K}\).

**Consequences (`PROVED`).**
- If \(W_{N,K}=0\) (exact Wilson orbit; not expected), \(\rho_{N,K}\equiv0\) for every \(S\), hence `(R_0)` with \(C_0=0\).
- If \(W_{N,K}\) is a pure side-independent volume term (only changes \(f\)), \(\rho_{N,K}\equiv0\) as well; this is the exact-orbit normalization mode.
- For a generic off-Wilson defect, the canonical bulk subtraction removes only \((f_{K,W}-f_K)S^4\); the finite-size part (1.7) is a genuine response estimate not implied by thermodynamic-limit existence or exact RG invariance.

### 1.3 Conditional transfer theorem (recalled)

Assume `(FSR_p)` with \(x_K\le A_0L^{-(a-\upsilon)K}\) (i.e. `H_vol^pure(a,υ;p)` of report). Then by (1.3), on \(2S_K\) the bound \(S\mapsto2S\) gives factor \(2^p\), and
\[
|D_N(S_K)-D_K(S_K)|\le (16+2^p)C_pA_0\,L^{-[a-\upsilon-p(s-1)]K}.
\tag{1.8}
\]
This is `PROVED-CONDITIONAL`; `checks_output.txt` §2-3. The term \(c_{N,K}S^4\) cancels identically because \(16S^4-(2S)^4=0\). For \(p=0\), \(\Gamma_0=a-\upsilon>0\) for every \(s\in\mathbb R\); for \(p=3\), \(\Gamma_3=a-\upsilon-3(s-1)>0\) iff \(s<1+(a-\upsilon)/3\).

---

## 2. p=0: exact orbit yes, actual Wilson OPEN, sharp obstruction

### 2.1 Exact-orbit cancellation (`PROVED`)

Suppose an exact block trajectory satisfies
\[
Z_N(S)=Q_{N,K}^{S^4}Z_K(S)\qquad(N\ge K\ge1,\ \text{all sides }S)
\tag{2.1}
\]
with \(Q_{N,K}>0\) independent of \(S\) (for a probability pushforward \(Q_{N,K}=1\); for a local per-site normalization \(Q\) collects the local factors). Dividing by \(S^4\) and letting \(S\to\infty\) gives \(F_N-F_K=\log Q_{N,K}\), where \(F_r:=\lim_{S\to\infty}S^{-4}\log Z_r(S)\). Therefore
\[
G_N(S)-G_K(S)=\log Z_N-\log Z_K-(F_N-F_K)S^4=(\log Q_{N,K})S^4-(\log Q_{N,K})S^4=0.
\tag{2.2}
\]
Hence \(\rho_{N,K}(S)=0\) for **all** \(S\), `(R_0)` holds with \(C_0=0\), and \(D_N(S)=D_K(S)\) for every \(S\). This uses no subadditivity, no mass gap, no uniform-in-\(S\) estimate. It agrees with report Theorem 1.

**But it does not bound \(D_N(S)\) itself** (e.g. critical 1D Ising has \(G=\log2\), \(D=\log2\) on every orbit), and it does **not** apply to two independent bare Wilson actions at \(\beta_N(h),\beta_K(h)\) unless \(W_{N,K}\) is pure volume. `QUOTE`/`PROVED`: Smith's exact shooting \(\beta_N(h)=\min\{\beta:u_N(\beta)=h\}\) fixes one scalar running-coupling coordinate (`E_RG` §1.2, `TRAJECTORY_PINNING`), not the full block-RG orbit; exact block RG of a one-plaquette Wilson action generates multi-plaquette/higher-derivative terms, so \(W_{N,K}=0\) is not proved and is generically false in 4D.

### 2.2 Sharp obstruction: 4D massless Gaussian gives p=2, not p=0 (`NUMERICAL`/`PROVED` scaling)

Let \(A_0\) be the 4D periodic-lattice massless scalar action \((\beta/2)\sum_x\sum_\mu(\phi_{x+\hat\mu}-\phi_x)^2\) (zero mode removed) and \(A_\delta=A_0+\frac{\delta}{2}\sum_x\phi_x^2\) a local mass perturbation (Reflection-positive, positive local action, exact momentum-shell/decimation block RG exists). On a lattice torus of side \(M\) (spacing \(1\)),
\[
\partial_\delta\log Z_M(\delta)\big|_{\delta=0}
=-\frac12\sum_{k\in(2\pi\mathbb Z/M)^4\setminus\{0\}}\frac{1}{\hat k^2},
\qquad
\hat k^2:=4\sum_{\mu=1}^4\sin^2\frac{k_\mu}{2}.
\tag{2.3}
\]
The infinite-volume free-energy density derivative is \(-\frac12\int_{\mathrm{BZ}}\frac{d^4k}{(2\pi)^4}\frac{1}{\hat k^2}=-\frac12 I_4(\infty)\). Define \(I_4(M):=M^{-4}\sum_{k\ne0}\hat k^{-2}\). Then
\[
\partial_\delta G_M(\delta)\big|_0=-\frac12 M^4\bigl(I_4(M)-I_4(\infty)\bigr)
=\frac12 M^2\cdot M^2\bigl(I_4(\infty)-I_4(M)\bigr).
\tag{2.4}
\]
A 4D finite-mode computation gives \(I_4(M)\uparrow I_4(\infty)\) with \(M^2(I_4(\infty)-I_4(M))\to K_4\approx0.1392\), so \(\partial_\delta G_M|_0\approx0.0696\,M^2\) and
\[
G_M(\delta)-G_M(0)\simeq 0.0696\,\delta M^2\qquad(\delta\to0,\ M\to\infty).
\tag{2.5}
\]
Thus the finite-size response scales as \(S^2\delta\) (p=2), not \(S^0\delta\): `(R_0)` fails for this local positive RP 4D model. `checks_output.txt` §5 lists \(I_4(M)\) for \(M=4,6,8,10,12,16,24\), the Richardson value \(I_4(\infty)=0.15493157\ldots\), \(M^2(I_4(\infty)-I_4(M))\approx0.1392\), and \(\partial_\delta G_M/M^2\approx0.0696\). (This is a solvable non-gauge toy; it refutes any claim that locality+RP+exact block RG+thermodynamic limit alone imply `(R_0)`, not a claim about SU(2).)

A complementary exact-block-RG off-orbit counterexample is the 1D massless Gaussian with decimation at fixed bare coupling, where \(G_N-G_K=-\frac{N-K}{2}\log2\) independent of \(S\) (report §3.2); it violates `(R_0)` for every finite \(C_0,\gamma>0\) even though exact block RG and canonical thermodynamic subtraction hold. The 4D example above is stronger in that the response grows as a power of the physical side rather than being a cutoff artifact independent of \(S\).

### 2.3 What would give p=0 for actual Wilson (`PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS`)

Suppose at the terminal scale the reference Wilson action \(A_K^W\) lies in a strong-coupling/polymer class with uniform constants and the off-orbit defect \(W_{N,K}\) lies inside the same analyticity domain with norm \(x_K\). In a convergent polymer expansion the log partition function is a sum over connected polymers; the bulk (non-wrapping) part contributes the free-energy density \(f_{K,W}S^4\), which cancels in \(G\); the finite-size excess is the sum over wrapping polymers, whose weights decay exponentially in the coarse lattice side \(M=S/a_K=SL^K\). For a local perturbation of norm \(x_K\), the derivative of each wrapping weight is bounded by a polymer-size factor times its weight; the sum is dominated by the smallest wrapping surface and is \(O(x_K e^{-cM})\) (or \(O(x_K M^3e^{-cM})\)), uniformly in \(S\). Hence
\[
|G_{K,A_K^W+W_{N,K}}(S)-G_{K,A_K^W}(S)|\le C_{\rm poly}\,x_K\qquad\text{uniformly in }S,
\tag{2.6}
\]
i.e. `(R_0)`. Thus
\[
\text{(TL-poly) terminal strong-coupling polymer landing at scale }K\quad\Longrightarrow\quad (R_0)\text{ for actual Wilson}.
\tag{2.7}
\]
Status: `(TL-poly)` is **OPEN**; it is a form of `(TL)`/`(CB0)` in `RG_CROSSOVER_ATTACK.md` §5, already sufficient (with exact propagation) for the fixed-box seed route to `E`. So `p=0` is not a new shortcut independent of terminal landing; it is a consequence of the same open IR/crossover input. The same conclusion holds under any terminal uniform gap/mixing hypothesis strong enough to give an \(S\)-uniform Lipschitz control of finite-size excess. For actual Wilson, **p=0 remains OPEN**.

---

## 3. p=3: sharp obstruction and why the surface bound is not enough

### 3.1 Conditional transfer and direct-seed window (`PROVED-CONDITIONAL` / arithmetic)

With `(R_3)`, (1.8) reads
\[
|D_N(S_K)-D_K(S_K)|\le24\,C_3A_0\,L^{-[a-\upsilon-3(s-1)]K},
\qquad s<1+\frac{a-\upsilon}{3}.
\tag{3.1}
\]
Table for \(a=2,\upsilon=1/10,L=3\) (`checks_output.txt` §2):
\[
\begin{array}{c|ccccc}
p&0&1&2&3&4\\ \hline
s_{\max}(p)&\infty&1+(a-\upsilon)&1+\frac{a-\upsilon}{2}&1+\frac{a-\upsilon}{3}&1+\frac{a-\upsilon}{4}\\
&\infty&2.9&1.95&1.6333\ldots&1.475\\
16+2^p&17&18&20&24&32
\end{array}
\]
A direct seed \(X_K\le C_XL^{xK}\) gives a usable window iff \(x<s_{\max}(p)\) (`SIGMA_TRANSFER_PORT`). For the crude scale \(x\approx2\) quoted in report §2, **even p=3 gives no window** (\(2>5/3\)); only a true-scale seed \(x<5/3\) would benefit. `(R_0)` removes the upper bound for every \(x\). `checks_output.txt` §3.

### 3.2 The surface/subadditivity estimate does not supply `(R_3)`

report Lemma 4.1 (`PROOF SKETCH WITH GAPS`, based on block/subadditivity with bounded plaquette action) gives for a fixed cutoff \(r\) and lattice side \(M_r=S/a_r=SL^r\):
\[
|G_r(S)|\le C(\beta_r)M_r^3=C(\beta_r)L^{3r}S^3,\qquad C(\beta)=O(\beta)+O(1).
\tag{3.2}
\]
For the difference of two cutoffs \(N\ge K\) the triangle inequality gives only
\[
|G_N(S)-G_K(S)|\le\bigl[C(\beta_N)L^{3N}+C(\beta_K)L^{3K}\bigr]S^3.
\tag{3.3}
\]
This has no decaying \(L^{-(a-\upsilon)K}\) coefficient: along Smith's tuning \(\beta_r(h)\sim (h+A_Lr)/2\) with \(A_L=c_G\log L>0\) (exact shooting; `E_RG` §1.2), \(C(\beta_r)\sim r\) and \(L^{3r}\) grows geometrically. Numerically (`checks_output.txt` §6): with \(h=20,L=3,A_L=\log3\), the coefficient \(C(\beta_r)L^{3r}\) is \(3.12\times10^2\) at \(r=1\), \(1.97\times10^8\) at \(r=5\), \(3.40\times10^{15}\) at \(r=10\); the difference coefficient for \((K,N)=(1,3),(3,5),(5,7)\) is \(2.49\times10^5,1.97\times10^8,1.55\times10^{11}\). Even a *cutoff-uniform* \(C S^3\) bound for each action would give \(2CS_K^3=2CL^{3(s-1)K}\), which grows for \(s>1\) and has no \(K\)-decay. The surface bound is therefore logically incapable of yielding `(R_3)`. To get `(R_3)` one needs the *difference* response to be Lipschitz in the terminal norm: \(|G_{A+W}-G_A|\le C S^3\|W\|\) with \(C\) independent of \(S\) and of the perturbation's bulk mean-a new input.

### 3.3 Sharp obstruction: first-order coexistence violates `(R_3)` in the p=3 window

Consider a 4D positive local lattice model with a first-order coexistence transition and order parameter \(m>0\), on a periodic 4-torus of lattice side \(M\) (spacing \(1\)). At zero bulk field the two pure phases have equal free-energy density \(f_0\); for \(M\) large the periodic partition function is dominated by the two pure phases (mixed interfaces cost \(\sigma M^3\) and are exponentially suppressed; standard Peierls contour bound for low-temperature 4D Ising, `PROOF SKETCH WITH GAPS`). Adding a bulk field \(h\):
\[
Z_M(h)=e^{-f_0M^4}\bigl(e^{hmM^4}+e^{-hmM^4}\bigr)\bigl(1+O(Me^{-cM^3})\bigr)
=2e^{-f_0M^4}\cosh(hmM^4)\bigl(1+o(1)\bigr).
\tag{3.4}
\]
The thermodynamic free-energy density is \(f(h)=f_0-|h|m\) for \(h\ne0\), so
\[
G_M(0)=\log2+o(1),\qquad
G_M(h)=\log\bigl(2\cosh(hmM^4)\bigr)-|h|mM^4+o(1).
\tag{3.5}
\]
Put \(y:=hmM^4\). Then
\[
G_M(h)-G_M(0)=\log\cosh y-y+o(1).
\tag{3.6}
\]
Take the local residual field \(h=h_M\) with \(y=1\), i.e. \(h_M=1/(mM^4)\). Then the response is the nonzero \(O(1)\) constant
\[
\Delta G=\log\cosh1-1=-0.5662191695\ldots
\tag{3.7}
\]
while the surface-linear scale is \(h_M M^3=1/(mM)\to0\): the pointwise Lipschitz bound \(|\Delta G|\le C h_M M^3\) fails for every fixed \(C\) as \(M\to\infty\) (`COUNTEREXAMPLE`; exact algebra in `checks_output.txt` §4 gives the ratio \(|G|/(hM^3)\to\infty\) linearly in \(M\)).

Now embed this in the `H_vol` variables. Let \(x_K:=L^{-(a-\upsilon)K}\) (the allowed terminal norm bound, \(A_0=1\)) and physical box \(S_K=L^{(s-1)K}\), so the scale-\(K\) lattice side is \(M_K=S_K/a_K=L^{sK}\). The \(H_{\rm vol}\) volume-linear normalization permits a residual local lattice coupling \(w_K\le x_KL^{-4K}\) (because its total action on the box is \(w_KM_K^4\le x_KS_K^4\)). Choose \(w_K:=h_{M_K}=1/(mM_K^4)=M_K^{-4}\) (take \(m=1\)); its volume-normalized norm is \(w_KL^{4K}=L^{-4(s-1)K}\). It respects the allowed bound iff \(L^{-4(s-1)K}\le L^{-(a-\upsilon)K}\), i.e. \(4(s-1)\ge a-\upsilon\), equivalently \(s\ge s_{\max}(4)\). For any \(s\) in the p=3 improvement window
\[
1+\frac{a-\upsilon}{4}\le s<1+\frac{a-\upsilon}{3},
\tag{3.8}
\]
we have
\[
S_K^3x_K=L^{[3(s-1)-(a-\upsilon)]K}\longrightarrow0,
\tag{3.9}
\]
while (3.7) stays \(O(1)\). Hence `(R_3)` **fails** in this model for every \(s\) in the p=3 window, despite the residual satisfying the `H_vol` norm bound and `(R_4)` (indeed \(S_K^4x_K=L^{[4(s-1)-(a-\upsilon)]K}\ge1\), and grows for \(s>s_{\max}(4)\), so `(R_4)` has room). `checks_output.txt` §4 verifies the exact exponents for \(a=2,\upsilon=1/10,L=3,s=8/5\): \(3(s-1)-(a-\upsilon)=-1/10<0\), \(4(s-1)-(a-\upsilon)=1/2>0\), and \(w_KL^{4K}=L^{-2.4K}\le L^{-1.9K}=x_K\) for every \(K\).

**Scope and label.** The two-state formula (3.4)-(3.7) is `PROVED` algebra for the two-state periodic model; its realization as the low-temperature asymptotics of a 4D positive local finite-range reflection-positive model (4D Ising at coexistence) is standard Peierls theory, labelled `PROOF SKETCH WITH GAPS`; the conclusion is a `COUNTEREXAMPLE` to deriving `(R_3)` or the pointwise surface-Lipschitz bound from locality/positivity/RP/block RG/first-order thermodynamics. It is **not** a claim about the actual 4D SU(2) Wilson measure (whose phase diagram is believed to have no first-order coexistence).

### 3.4 Why p=3 is not a consequence of unitarity/CFT scaling alone (`PROOF SKETCH WITH GAPS` / `CONJECTURE`)

In a unitary 4D CFT, a translation-invariant local perturbation by a scalar primary of dimension \(\Delta\) changes the finite-size free energy by \(\lambda S^{4-\Delta}\) (the integrated one-point function on the torus), so the largest growth allowed by the scalar unitarity bound \(\Delta\ge1\) is \(S^3\) (p=3); an irrelevant residual with \(\Delta>4\) gives \(\lambda S^{4-\Delta}\to0\) at large \(S\) (p=0-like), a massless free scalar mass perturbation has \(\Delta=2\) (p=2, §2.2), and a first-order coexistence field has scaling dimension \(y=4\) with a non-analytic \(|h|\) term giving \(O(1)\) at \(hS^4=1\) (p=4 effectively, §3.3). Thus various terminal classes realize p=0, p=2, p=3, or p=4 responses; unitarity alone does not force p=3 or p=0, and actual Wilson could be in any class without a proved IR/spectral theorem. This is a heuristic classification, not a proof for SU(2).

### 3.5 Consequence if `(R_3)` were granted for actual Wilson

Granting `(R_3)` for actual Wilson would give (3.1) for \(s<1+(a-\upsilon)/3\), improving the barrier from \(s<3/2-\upsilon/4\) to \(s<5/3-\upsilon/3\) (a=2). It would **not** supply the seed \(D_K(S_K)\le\varepsilon_0\) or fixed-box \(E\), and it would not rescue a direct-seed exponent \(x\ge5/3\). So even a proof of `(R_3)` would be a partial improvement, not a closure of `E` or the mass gap; and the coexistence counterexample shows it cannot come from generic Wilson/block-RG structure without a new phase/spectral input. **`(R_3)` for actual Wilson is OPEN.**

---

## 4. Sharp obstruction summary and missing inputs

| Question | Answer | Status / witness |
|---|---|---|
| Does `H_vol^pure(a,υ;p)` give transfer with constant \(16+2^p\), threshold \(s<1+(a-\upsilon)/p\) (p>0) and no threshold (p=0)? | Yes | `PROVED-CONDITIONAL`, (1.8), report Thm 2.2; checks §2 |
| Does exact block RG give `(R_0)`? | Yes: \(Z_N=Q^{S^4}Z_K\Rightarrow G_N=G_K\), \(\rho=0\), \(D_N=D_K\) | `PROVED`, §2.1; checks §1 |
| Are actual bare Wilson pairs at \(\beta_N(h),\beta_K(h)\) an exact RG orbit? | No proof; scalar exact shooting does not force \(W_{N,K}=0\); off-orbit defect \(W_{N,K}\) generic | `QUOTE`/`PROVED` algebraic obstruction, §1.2, §2.1 |
| Does locality/RP/exact block RG/thermodynamic limit imply `(R_0)`? | No: 4D massless Gaussian mass perturbation has \(\Delta G\simeq0.0696\,\delta M^2\) (p=2) | `NUMERICAL`/`PROVED` scaling, §2.2; checks §5; toy, not SU(2) |
| Does the standard lattice surface bound imply `(R_3)`? | No: coefficient \(C(\beta_N)L^{3N}+C(\beta_K)L^{3K}\) grows with cutoffs, no \(K\)-decay | `PROOF SKETCH WITH GAPS` + arithmetic, §3.2; checks §6 |
| Can a positive local 4D first-order/coexistence model violate `(R_3)` in the p=3 window while satisfying `H_vol` norm and `(R_4)`? | Yes: \(w_K=M_K^{-4}\) gives \(|\Delta G|=\log\cosh1-1=0.5662\ldots\) while \(S_K^3x_K\to0\) | `COUNTEREXAMPLE` (first-order model, not SU(2)), §3.3; checks §4 |
| Does `(TL-poly)` terminal strong-coupling polymer landing imply `(R_0)`? | Yes (polymer analyticity + wrapping exponential decay) | `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`, (2.7) |
| Is `(TL-poly)`/terminal landing proved for actual Wilson? | No; it is `(TL)`/`(CB0)`, open and already sufficient for `E` via exact propagation | **OPEN**, `RG_CROSSOVER_ATTACK` §5 |
| What do Smith/Bałaban/report/report supply for `(R_p)`? | Nothing for finite-size response: Smith \(C_B\ge C(1+16S^4)e^{32E_*S^4}\) (volume-exponential); Bałaban (B3)-(B4) density bounds; report \(c_2\) uniform; report literal L10 open | `QUOTE`/`PROVED` reading, §0.3; checks §7 |
| Would `(R_3)` rescue the crude direct seed \(x\approx2\)? | No: window needs \(x<5/3\) (a=2,υ→0); only `(R_0)` helps at \(x\ge5/3\) | `PROVED` arithmetic, §3.1; checks §3 |
| Actual Wilson `(R_0)` and `(R_3)` | Unproved | **OPEN**; no Tier-1/a candidate result claim |

**Named missing inputs (all OPEN for actual Wilson).**
- **(FSR-0)** Uniform terminal finite-size response \(|G_{K,A_K^W+W_{N,K}}(S)-G_{K,A_K^W}(S)|\le C_0 x_K\) for all \(S,N\ge K\), or the stronger terminal strong-coupling/polymer landing `(TL-poly)` that implies it.
- **(FSR-3)** The same with \(C_3S^3x_K\); not implied by the lattice surface bound or by locality/RP/first-order thermodynamics (first-order counterexample), and not proved for SU(2) where no first-order coexistence is known.
- **Terminal landing `(TL)`/`(CB0)`** of `RG_CROSSOVER_ATTACK.md` §5: already sufficient for `E` by exact propagation and for `(R_0)` by polymer analyticity; remains the core open crossover/IR problem.

---

## 5. Files and reproducibility

All files are in `[internal archive]`.

- `P0_BYPASS.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic, reads no files. Sections:
  1. exact `Fraction` dilation/kernel algebra and residual identity;
  2. `p=0,2,3,4` threshold/constant table at \(a=2,\upsilon=1/10,L=3\) and \(K_\eta\) example;
  3. direct-seed window table for \(x=6/5,3/2,5/3,2\);
  4. first-order two-state coexistence model: \(G_h-G_0=\log\cosh y-y\), ratio \(|G|/(hM^3)\to\infty\) at \(h=M^{-4}\), and embedding into the `H_vol`-compatible p=4/p=3 window with exact exponents;
  5. 4D massless Gaussian finite-mode sums \(I_4(M)\), Richardson \(I_4(\infty)\), \(M^2(I_4(\infty)-I_4(M))\to0.1392\), and \(\partial_\delta G_M/M^2\approx0.0696\) (NUMERICAL mode arithmetic);
  6. cutoff-scaled surface coefficient \(C(\beta_r)L^{3r}\) and difference coefficient growth;
  7. Smith \(C_B\) super-exponential arithmetic at \(S=2,4,8\);
  8. exact rational check of the report/report p=4 saturation datum (\(L=4,a=2,\upsilon=1,s=3/2,r=1/8,a_0=1,\varepsilon=1/3,X_0=1,A_0=3/2\), V1 recursion through \(t=11\), \(L^{4(s-1)}r=2>1\)).
- `checks_output.txt` - raw output of `python3 checks.py > checks_output.txt`; all **56 checks PASS** (`SUMMARY: PASS=56 FAIL=0`).

---

*End of P0_BYPASS.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
