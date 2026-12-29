# C02-L2 independent proof route: reference-free 2D concentration, sector-selective escape, and small-time atom-count ceilings

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) **Uniform reference-free domination and repaired 2D SU(2) sector-pair classification (`PROVED`, 2D compact gauge scope).** For 2D SU(2) lattice gauge with a nonnegative continuous central positive-definite weight $w_N$ having nonnegative character coefficients $c_j^{(N)}\ge 0$, $c_0^{(N)}>0$, define $q_j^{(N)}=c_j^{(N)}/(d_j c_0^{(N)})\in[0,1]$, $d_j=2j+1$. The printed proof of the accepted 2D no-partial-escape theorem propagates concentration only from spin $1/2$ or spin $1$; that proof step fails for general weights (exact counterexamples: $w=\chi_0+\frac12\chi_2$ has $q_1=0,q_2=1/10$; the even U(1) weight $1+\frac12\cos 2\theta$ has $q_1=0,q_2=1/4$). We prove the uniform reference-free inequalities $2-\chi_{1/2}\le 16(1-\chi_j/d_j)$ for all half-integer spins and $3-\chi_1\le 32(1-\chi_j/d_j)$ for all integer spins $j\ge1$, plus the U(1) any-mode propagation $1-q_{mk}\le m^2(1-q_k)$. Consequences under `(CTL)_s`: for 2D SU(2), if the neutral sector has any limit atom then $k_0=\infty$; if the flux sector has any limit atom then $k_1=\infty$ and $k_0=\infty$. Hence the sector atom-count pair obeys $(k_0,k_1)\in\{(0,0),(\infty,0),(\infty,\infty)\}$; $(0,\infty)$ and all finite nonzero pairs are impossible. (2) **Exact sector-selective escape `(infty,0)` (`PROVED`, 2D non-Wilson positive-definite weight; not actual 4D Wilson).** The centre-even SU(2) heat kernel $w_t(g)=(K_t(g)+K_t(-g))/2$ is nonnegative, central, positive-definite with $c_j=d_j e^{-t j(j+1)}$ for integer spins and $0$ for half-integer spins. With $t_N=\sigma/(N L_N)$ it gives exact neutral energies $E_j=\sigma j(j+1)$ ($j\ge1$), $q_{1/2}=0$, `(CTL)_s` at all $t>0$, $k_0=\infty$, $k_1=0$ (flux total escape), so total `(P)_s` fails. Fixed-coupling Wilson realizes `(0,0)`; principal-tuned 2D Wilson realizes `(\infty,\infty)`. (3) **Small-time trace ceiling and atom-count gap law (`PROVED`, abstract positive trace-class under `(CTL)_s`).** For each sector $k_e:=\lim_{t\downarrow0}L_{e,\infty}(t)\in\mathbb N\cup\{\infty\}$; $k_e=m$ finite iff the limit is the integer $m$, and the fixed-box time-shifted trace limit satisfies $\lim_{t\downarrow0}\log(1+\sum_e L_{e,\infty}(t))=\log(1+\sum_e k_e)\in\{0\}\cup\{\log(1+m):m\ge1\}\cup\{\infty\}$. Thus `(P)_s` holds iff this limit is infinite; any surviving atom anywhere forces a limit at least $\log 2$; a uniform small-time sector ceiling $B<1$ forces $k_e=0$; a finite ceiling $B$ forces finiteness with $k_e\le\lfloor B\rfloor$. (4) **Actual 4D SU(2) Wilson C02-L2 status (`OPEN`).** Actual 4D SU(2) Wilson `(P)_s`, `(CTL)_s`, `(FV-LIM)_s`, `(RG-LIM)_s` remain `OPEN`; 2D sector-pair classification does not transfer because the 4D one-step transfer operator is not convolution on one compact group; the missing multi-sector density-of-states/trial-state input is stated explicitly. No 2D, abstract, or finite-group result is promoted to actual 4D Wilson. |
| **Scope** | Theorem 1 and its corollary are exact finite-torus 2D compact-gauge transfer-operator statements for nonnegative positive-definite class weights; Theorem 2 is an exact sector-selective counterexample in that 2D non-Wilson class; Theorem 3 is an abstract positive trace-class/Laplace statement. None is a 4D SU(2) Wilson theorem or counterexample. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`. |
| **Constants** | `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `a_* = log(1/delta) = 9.010852311502157306...`; `log 2 = 0.693147180559945... > c`; `log 2 / c = 5678.26...`; `2/137 = 0.014598540145985...`; `(32/63)^8/64 = 6.9230179388e-5 < c`; uniform domination constants `16` (half-integer reference) and `32` (integer reference), non-sharp; exact 2D example $q_2=1/10$, U(1) $q_2=1/4$. All verified in `checks.py` -> `checks.log` (67 PASS / 0 FAIL). |
| **Files** | `REPORT.md` (this report); `checks.py` (pure Python 3 standard library, deterministic, reads no files); `checks.log` (67 PASS / 0 FAIL). |
| **One-line public summary** | A reference-free repair of the 2D positive-gauge concentration theorem yields the complete 2D SU(2) sector atom pair classification and an exact centre-even heat-kernel `(infty,0)` sector-selective escape example, while a small-time trace ceiling theorem gives a sharp finite/infinite atom-count gap law; actual 4D SU(2) Wilson `(P)_s` remains open. |
| **Opening exploited** | The accepted 2D positive-gauge no-partial-escape theorem and its spin-1/2 and spin-1 reference conventions; the atom dichotomy and Laplace reconstruction under `(CTL)_s`; the counting-function no-escape criterion; the bottom-gap/zero-mode lemma; the moment-Hankel atom criterion; the variational scaling-window obstruction and local 4D finite-group toric-code finite-atom model; the exact 2D SU(2)/Z_q principal-box benchmarks; the reflection-positive finite-matrix realization lemma; and the fixed-coupling 2D Wilson total-escape benchmark. |
| **Ledger item moved** | C02-L2 (actual-Wilson `(P)_s` / no-escape / infinite-atom alternatives): `OPEN -> OPEN (sharpened)`. New results: proof repair of the 2D concentration theorem with uniform reference-free constants, complete 2D sector-pair classification, new exact `(infty,0)` sector-selective escape family, and small-time trace ceiling/gap law; actual 4D SU(2) Wilson `(P)_s` is not proved or refuted, and the exact missing multi-sector input is named. |

---

## 0. Verdict at a glance

1. **A genuine proof gap in the accepted 2D theorem, with a full repair.** The accepted 2D no-partial-escape theorem states that continuous 2D positive-gauge transfer operators with nonnegative Fourier/character coefficients cannot have finite nonzero atom counts. Its U(1) proof starts from mode $k=1$, and its SU(2) neutral proof starts from spin $j=1$ (the "lowest neutral excited level"). For a general positive-definite nonnegative class weight, those low modes can vanish identically. We give exact examples: $w=\chi_0+\frac12\chi_2$ has $q_1=0$ and $q_2=1/10$; $w(\theta)=1+\frac12\cos2\theta$ has $q_1=0$ and $q_2=1/4$. The theorem's conclusion nevertheless survives. The repairs are: (i) a uniform reference-free Chebyshev domination lemma with constants $16$ and $32$; (ii) a U(1) any-mode-to-multiples argument. The repaired argument even covers drifting ordered levels, where the spin index of a finite-energy level may grow with $N$.

2. **Complete 2D SU(2) sector-pair classification.** Under `(CTL)_s` in the 2D compact SU(2) positive-definite gauge class, the neutral and flux atom counts satisfy
   $$(k_0,k_1)\in\{(0,0),(\infty,0),(\infty,\infty)\}.$$
   There is no finite nonzero sector atom count, no `(0,\infty)`, and no sector-independent "both agree" law.

3. **All three pairs are realized; `(\infty,0)` is new and exact.** The centre-even heat kernel $w_t(g)=(K_t(g)+K_t(-g))/2$ is nonnegative, central, positive-definite, with character coefficients $d_j e^{-t j(j+1)}$ for integer spins and zero for half-integer spins. Taking $t_N=\sigma/(N L_N)$ makes every neutral fixed-spin energy exactly $\sigma j(j+1)$, $j\ge1$, while every half-integer spin has $q_{1/2}=0$ and escapes. Thus $k_0=\infty$, $k_1=0$, `(CTL)_s` holds at every $t>0$, neutral `(P)` holds, and flux `(P)` fails. This is a sharp counterexample to any sector-blind no-partial-escape assertion inside the 2D positive-definite gauge class. It is not actual 4D Wilson.

4. **Small-time trace ceiling and quantized gap law.** Under `(CTL)_s` for any positive trace-class transfer family, let $k_e=\lim_{t\downarrow0}L_{e,\infty}(t)\in\mathbb N\cup\{\infty\}$. Then the limit is an integer equal to the total number of sectors atoms if finite, and
   $$\lim_{t\downarrow0}\log\Bigl(1+\sum_e L_{e,\infty}(t)\Bigr)=\log\Bigl(1+\sum_e k_e\Bigr)\in\{0\}\cup\{\log(1+m):m\ge1\}\cup\{\infty\}.$$
   Consequently: a time-shifted trace ceiling $B<1$ near $t=0$ forces total escape $k_e=0$ in that sector; a finite ceiling forces finiteness $k_e\le\lfloor B\rfloor$; any surviving atom anywhere forces the limit to be at least $\log2$. This gives an exact finiteness/escape criterion from small-time trace ceilings and a quantized obstruction to limits in the open interval $(0,\log2)$.

5. **Actual 4D SU(2) Wilson C02-L2 remains OPEN.** The 2D concentration proof relies on simultaneous diagonalization of a convolution operator on one compact holonomy; the 4D Wilson transfer operator on a three-torus with $O(N^3)$ spatial links is not such a convolution, and its flux sectors are independent. We record the exact missing multi-sector density/trial-state input and keep all actual 4D Wilson claims `OPEN`.

---

## 1. Setting and inherited facts

Fix $s>0$, $a_N=1/N$, $T_N=\lfloor Ns\rfloor$, $s_N=T_N/N\to s$, spatial lattice torus side $2T_N$. For the 4D dictionary, $R_{N,s}=T_{N,s}/\|T_{N,s}\|$ is the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions, decomposed into centre sectors $e\in\mathbb Z_2^3$, with $H_{N,s}=-N\log R_{N,s}$, ordered excited levels $E_{e,j}^{(N,s)}$,
$$L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad X_N(s)=\log\Bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\Bigr).$$
Here `(CTL)_s` means $L_{e,N}^{(s)}(t)\to L_{e,\infty}^{(s)}(t)<\infty$ for every $e$ and every $t>0$; `(P)_s` means ordered finite spectral convergence $E_{e,j}^{(N,s)}\to E_{e,j}^{(\infty,s)}<\infty$ for every $e,j$; `(B_tun)` means $\exists s>0\,\exists N_0\,\forall N\ge N_0: X_N(s)\le c=1/8192$.

We use the accepted positive-spectrum facts under `(CTL)_s`: Laplace reconstruction gives a unique purely atomic locally finite counting measure $\nu_e=\sum_{j=1}^{k_e}\delta_{E_{e,j}^{(\infty,s)}}$ with finite integer multiplicities and no finite accumulation point, $L_{e,\infty}^{(s)}(t)=\int e^{-tE}\,d\nu_e$, $k_e=\lim_{t\downarrow0}L_{e,\infty}^{(s)}(t)\in\mathbb N\cup\{\infty\}$, and `(P)_s` in sector $e$ iff $k_e=\infty$; the counting function $n_{e,N}(M)=\#\{j:E_{e,j}^{(N,s)}\le M\}$ satisfies $n_{e,N}(M)\to\nu_e([0,M])$ at continuity points $M$ of $\nu_e$. We also use the bottom-gap/zero-mode lemma: a surviving excited zero-energy atom forces $X_{\mathrm{cont}}(s)\ge\log2>c$.

**2D SU(2) class setting.** On a spatial circle with $L_N=2T_N$ links, time extent $T_N$, the one-step transfer operator on gauge-invariant class functions has eigenvalues $(q_j^{(N)})^{L_N}$ with one state per spin $j\in\frac12\mathbb Z_{\ge0}$. Let $w_N\ge0$ be a continuous central class function (a positive-definite plaquette weight) with character coefficients
$$c_j^{(N)}=\int_{SU(2)} w_N(g)\,\overline{\chi_j(g)}\,dg\ge0,\qquad c_0^{(N)}>0,$$
where $\chi_j(\theta)=\sin(d_j\theta)/\sin\theta$, $d_j=2j+1$, and $dg$ is normalized Haar measure. Put
$$q_j^{(N)}:=\frac{c_j^{(N)}}{d_j c_0^{(N)}}\in[0,1],\qquad E_j^{(N,s)}:=-N L_N\log q_j^{(N)}\in[0,\infty],$$
with $E=\infty$ when $q=0$. The centre sectors are $e=0$ (non-vacuum integer spins $j\in\mathbb Z_{\ge1}$) and $e=1$ (half-integer spins $j\in\frac12+\mathbb Z_{\ge0}$). Define
$$L_{0,N}(t)=\sum_{j\in\mathbb Z_{\ge1}}e^{-tE_j^{(N,s)}},\qquad L_{1,N}(t)=\sum_{j\in\mathbb Z_{\ge0}+\frac12}e^{-tE_j^{(N,s)}}.$$
The accepted 2D Wilson benchmarks are the special case $w_N(\theta)=e^{\beta_N\cos\theta}$, for which $q_j^{(N)}=I_{2j+1}(\beta_N)/I_1(\beta_N)$.

For U(1), an even nonnegative weight $w_N(\theta)$ with Fourier coefficients $\hat w_N(k)\ge0$, $\hat w_N(0)>0$ has $q_k^{(N)}=\hat w_N(k)/\hat w_N(0)\in[0,1]$ and energies $E_k^{(N,s)}=-N L_N\log q_k^{(N)}$; the accepted proof of no-partial-escape starts at $k=1$.

---

## 2. Reference-free concentration and the repaired 2D SU(2) classification

### 2.1 Chebyshev character facts

For $d=d_j=2j+1$ and $\theta\in[0,\pi]$, $\chi_j(\theta)=U_{d-1}(\cos\theta)=\sin(d\theta)/\sin\theta$, with continuous limits $\chi_j(0)=d$, $\chi_j(\pi)=d(-1)^{d-1}$. The standard bound $|\sin(d\theta)|\le d\sin\theta$ gives $|\chi_j(\theta)|\le d$ and $R_d(\theta):=(d-\chi_j(\theta))/d\in[0,2]$. Equality $\chi_j(\theta)=d$ holds only at $\theta=0$ for all spins, and additionally at $\theta=\pi$ for integer spins ($d$ odd). For $d$ even one has $\chi_j(\pi-u)=-\chi_j(u)$ and for $d$ odd $\chi_j(\pi-u)=\chi_j(u)$ ($u=\pi-\theta$).

**Lemma 1 (half-quadrant absolute-sine lemma, `PROVED`).** For every integer $n\ge2$ and every $u\in[0,\pi/4]$,
$$|\sin(nu)|\le n\sin u\cos u.$$

*Proof.* For $n=2$, $\sin(2u)=2\sin u\cos u$ and both sides are nonnegative. Assume the claim for $n\ge2$ and write $x=\cos u\in[1/\sqrt2,1]$. Then
$$|\sin((n+1)u)|=|\sin(nu)\cos u+\cos(nu)\sin u|\le n\sin u\cos^2u+\sin u.$$
We need $nx^2+1\le(n+1)x$, whose difference is $(1-x)(nx-1)\ge0$ because $x\ge1/\sqrt2$ and $n\ge2$ imply $nx\ge\sqrt2>1$. This proves the induction step. $\square$

### 2.2 Uniform reference-free domination (`PROVED`)

**Lemma 2 (uniform half-integer reference domination).** For every half-integer spin $j$ ($d_j\ge2$ even) and every $\theta\in[0,\pi]$,
$$2-\chi_{1/2}(\theta)\le 16\,R_{d_j}(\theta).$$

**Lemma 3 (uniform integer reference domination).** For every integer spin $j\ge1$ ($d_j\ge3$ odd) and every $\theta\in[0,\pi]$,
$$3-\chi_1(\theta)\le 32\,R_{d_j}(\theta).$$

*Proof of Lemmas 2-3.* Both constants are non-sharp; we prove explicit bounds by splitting $[0,\pi]$.

(i) **Small angle $\theta\le\pi/4$.** Lemma 1 with $n=d_j\ge2$ gives $|\chi_j(\theta)|/d_j=|\sin(d_j\theta)|/(d_j\sin\theta)\le\cos\theta$. Hence
$$R_{d_j}(\theta)=1-\frac{\chi_j(\theta)}{d_j}\ge 1-\cos\theta=2\sin^2\frac{\theta}{2}\ge\frac{\theta^2}{8},$$
where the last inequality uses $\sin(\theta/2)\ge\theta/\pi$ (Jordan's inequality) and $\pi<4$: $2\sin^2(\theta/2)\ge2\theta^2/\pi^2>\theta^2/8$. Also $2-\chi_{1/2}(\theta)=2-2\cos\theta=4\sin^2(\theta/2)\le\theta^2$, so $2-\chi_{1/2}\le8R_{d_j}\le16R_{d_j}$ for every $d_j\ge2$. Similarly $3-\chi_1(\theta)=4\sin^2\theta\le4\theta^2\le32R_{d_j}$.

(ii) **Middle region $\theta\in[\pi/4,3\pi/4]$.** Here $\sin\theta\ge1/\sqrt2$, so $|\chi_j(\theta)|/d_j\le1/(d_j\sin\theta)\le\sqrt2/d_j$. For $d_j\ge2$ this gives $R_{d_j}\ge1-\sqrt2/2>1/4$; for $d_j\ge3$ it gives $R_{d_j}\ge1-\sqrt2/3>1/2$. Since $0\le2-\chi_{1/2}\le4$ and $0\le3-\chi_1\le4$ on the whole interval, Lemma 2 follows from $4\le16\cdot(1/4)$ and Lemma 3 from $4\le8\cdot(1/2)\le32\cdot(1/2)$.

(iii) **Near $\pi$, $\theta=\pi-u$ with $0\le u\le\pi/4$.** For $d_j$ odd, $\chi_j(\pi-u)=\chi_j(u)$ and $R_{d_j}(\pi-u)=R_{d_j}(u)$, so the small-angle bound already gives both $4\sin^2u\le32R_{d_j}$ and (trivially, since $2-\chi_{1/2}\le4\le32R$) the half-integer bound if needed. For $d_j$ even, $\chi_j(\pi-u)=-\chi_j(u)$, so
$$R_{d_j}(\pi-u)=1+\frac{\chi_j(u)}{d_j}.$$
If $\sin(d_j u)\ge0$, then $R_{d_j}(\pi-u)\ge1$. If $\sin(d_j u)<0$, then $d_j u>\pi$ and Jordan's inequality gives $d_j\sin u\ge d_j\cdot(2/\pi)u=2(d_j u)/\pi>2$, so $|\sin(d_j u)/(d_j\sin u)|<1/2$ and hence $R_{d_j}(\pi-u)>1/2$. In both cases $R_{d_j}(\pi-u)\ge1/2$, while $2-\chi_{1/2}(\pi-u)=2+2\cos u\le4$, giving $2-\chi_{1/2}\le8R_{d_j}\le16R_{d_j}$. For integer $d_j$, the bound $3-\chi_1(\pi-u)=4\sin^2u\le32R_{d_j}(u)=32R_{d_j}(\pi-u)$ is already covered by (i). Combining (i)-(iii) proves Lemmas 2 and 3. $\square$

**Lemma 4 (U(1) any-mode propagation, `PROVED`).** In the U(1) class, for every fixed $k_0\ge1$ and $m\ge1$,
$$1-q_{m k_0}^{(N)}=\int(1-\cos(mk_0\theta))\,dP_N\le m^2\int(1-\cos(k_0\theta))\,dP_N=m^2(1-q_{k_0}^{(N)}).$$
If $E_{k_0}^{(N,s)}\le M$, then $1-q_{k_0}^{(N)}\le M/(N L_N)$, hence $1-q_{m k_0}^{(N)}\le m^2M/(N L_N)$ and $E_{m k_0}^{(N,s)}\le 2m^2M$ for all large $N$ (using $-\log q\le2(1-q)$ once $1-q\le1/2$). If $k_0$ is fixed this forces every fixed multiple to be shallow; if $k_0=k_0(N)$ drifts, the $r$ distinct modes $k_0,2k_0,\dots,r k_0$ are all eventually bounded by $2r^2M$. In either case, under `(CTL)_s` the counting criterion gives infinitely many atoms, so no finite positive atom count is possible in the U(1) class.

### 2.3 Repaired propagation theorem and proof-gap examples (`PROVED`)

**Theorem 1 (2D no-partial-escape, reference-free proof).** In the 2D SU(2) class of Section 1, assume `(CTL)_s`.
1. If the neutral sector has any limit atom ($k_0>0$), then $k_0=\infty$.
2. If the flux sector has any limit atom ($k_1>0$), then $k_1=\infty$ and $k_0=\infty$.

*Proof.* Under `(CTL)_s`, $k_0>0$ means $\nu_0$ has an atom at some finite $E_*<\infty$. Choose $M\in(E_*,\infty)$ not an atom of $\nu_0$. By the counting criterion, $n_{0,N}(M)\to\nu_0([0,M])\ge1$, so for all large $N$ there is an integer spin $j_N\ge1$ with $E_{j_N}^{(N,s)}\le M$. Put $d_N=2j_N+1$. Then $1-q_{j_N}^{(N)}\le-\log q_{j_N}^{(N)}=E_{j_N}^{(N,s)}/(N L_N)\le M/(N L_N)\to0$. By Lemma 3, with $P_N$ the probability measure with density $w_N/c_0^{(N)}$,
$$1-q_1^{(N)}=\frac{1}{3}\int(3-\chi_1)\,dP_N\le\frac{32}{3}\cdot\frac{1}{d_N}\int(d_N-\chi_{j_N})\,dP_N=\frac{32}{3}(1-q_{j_N}^{(N)})\longrightarrow0.$$
Once $q_1^{(N)}\to1$, the accepted spin-1 domination (Lemma B: $d_j-\chi_j\le d_j^3(3-\chi_1)$ for every fixed integer spin $j$) gives $1-q_j^{(N)}\le 3d_j^2(1-q_1^{(N)})\le 32d_j^2M/(N L_N)$ for every fixed integer spin $j$. Hence for large $N$, $1-q_j^{(N)}\le1/2$ and $-\log q_j^{(N)}\le2(1-q_j^{(N)})$, so $E_j^{(N,s)}\le64d_j^2M$. Thus for every fixed $r$ and integer spins $j=1,\ldots,r$, all $r$ energies are bounded by the finite $64d_r^2M$, so $n_{0,N}(64d_r^2M)\ge r$ eventually; the counting criterion gives $\nu_0([0,64d_r^2M])\ge r$ for every $r$, so $k_0=\infty$.

Now suppose $k_1>0$. Then $\nu_1$ has an atom at some finite energy, so at every large $N$ there is a half-integer spin $j_N$ with $E_{j_N}^{(N,s)}\le M$ for a fixed finite $M$. By Lemma 2,
$$1-q_{1/2}^{(N)}=\frac{1}{2}\int(2-\chi_{1/2})\,dP_N\le\frac{16}{2}\cdot\frac{1}{d_N}\int(d_N-\chi_{j_N})\,dP_N=8(1-q_{j_N}^{(N)})\longrightarrow0.$$
The accepted spin-$1/2$ domination (Lemma A: $d_j-\chi_j\le d_j^3(2-\chi_{1/2})$) gives $1-q_j^{(N)}\le2d_j^2(1-q_{1/2}^{(N)})\le16d_j^2M/(N L_N)$ for every fixed spin $j$, integer and half-integer. Thus $E_j^{(N,s)}\le32d_j^2M$ for every fixed spin $j$; applying the counting criterion to $r$ fixed spins in the flux sector gives $k_1=\infty$, and applying it to $r$ fixed integer spins gives $k_0=\infty$. $\square$

**Corollary 1 (complete sector-pair classification; `PROVED`, 2D SU(2) positive-definite class).** Under `(CTL)_s`,
$$(k_0,k_1)\in\{(0,0),(\infty,0),(\infty,\infty)\}.$$
No finite nonzero atom count is possible, and $(k_0,k_1)=(0,\infty)$ is impossible. All three cases are realized (Section 3).

**Opening/erratum: why the printed proof needed repair.** The accepted proof of the 2D SU(2) theorem uses "if the neutral sector has $k_0=k\ge1$ finite positive, then $E_{0,1}^{(N)}$ (the lowest neutral excited level, spin $j=1$) is bounded" and "if the flux sector has $k_1\ge1$, then $E_{1/2}^{(N)}$ is bounded"; for U(1) it asserts $E_1^{(N)}$ is bounded whenever $k_e\ge1$. Those identifications fail for general weights in the stated class:
- **SU(2) exact weight $w=\chi_0+\frac12\chi_2$.** Here $\chi_2(\theta)=U_4(\cos\theta)=16\cos^4\theta-12\cos^2\theta+1\ge-5/4$; hence $w\ge1-\frac58=\frac38>0$, continuous, central, and has character coefficients $c_0=1$, $c_2=\frac12$, $c_1=0$, all other $c_j=0$, so $w$ satisfies all hypotheses. Then $q_1=0$ (energy $E_1=\infty$) while $q_2=(1/2)/(5\cdot1)=1/10$ (finite energy for every finite $N$); the lowest neutral excited spin is $2$, not $1$.
- **U(1) exact weight $w(\theta)=1+\frac12\cos2\theta=\frac12+\cos^2\theta\ge\frac12$.** Its Fourier coefficients are $\hat w(0)=1$, $\hat w(\pm2)=\frac14>0$, $\hat w(\pm1)=0$, all other zero, even and continuous. Thus $q_1=0$ ($E_1=\infty$) while $q_2=\frac14>0$; the lowest surviving mode is $k=2$, not $k=1$.
- **U(1) even-theta kernel.** $w_t(\theta)=1+2\sum_{m\ge1}e^{-tm^2}\cos(2m\theta)$ is the heat kernel on the circle of circumference $\pi$, nonnegative, even, with Fourier coefficients $e^{-tm^2}\ge0$ at frequencies $\pm2m$ and $0$ at odd frequencies. With $t_N=\sigma/(N L_N)$, every even mode has finite energy $E_{2m}=\sigma m^2$, every odd mode has $E=\infty$, so `(CTL)` holds with $k=\infty$ while the printed proof's "$E_1$ bounded" is false.

In each example the conclusion of the theorem remains true; Lemmas 1-4 supply the corrected proof. $\square$

---

## 3. Exact 2D sector-selective escape and realization of all three pairs

### 3.1 Centre-even heat-kernel weight realizes `(infty,0)` (`PROVED`, 2D non-Wilson weight)

**Theorem 2 (centre-even heat-kernel sector-selective escape `(\infty,0)`; `PROVED`, 2D non-Wilson positive-definite weight).** Let $K_t(g)=\sum_{j\in\frac12\mathbb Z_{\ge0}} d_j e^{-t j(j+1)}\chi_j(g)$ be the standard SU(2) heat kernel ($t>0$), which is smooth, central, strictly positive (standard heat-kernel positivity). Its centre-even part
$$w_t(g):=\frac{K_t(g)+K_t(-g)}{2}=\sum_{j\in\mathbb Z_{\ge0}} d_j e^{-t j(j+1)}\chi_j(g)$$
has only integer-spin characters. Since $K_t(g)>0$ and $K_t(-g)>0$, $w_t(g)>0$ pointwise. Its character coefficients are
$$c_j^{(t)}=\begin{cases} d_j e^{-t j(j+1)},& j\in\mathbb Z_{\ge0},\\ 0,& j\in\frac12+\mathbb Z_{\ge0}.\end{cases}$$
Thus $c_j^{(t)}\ge0$, $c_0^{(t)}=1>0$, and $w_t$ satisfies all hypotheses of the 2D SU(2) class of Section 1. Its normalized transfer eigenvalues are
$$q_j^{(t)}=\frac{c_j^{(t)}}{d_j c_0^{(t)}}=\begin{cases} e^{-t j(j+1)},& j\in\mathbb Z_{\ge0},\\0,& j\in\frac12+\mathbb Z_{\ge0}.\end{cases}$$
Now take the family $t=t_N:=\sigma/(N L_N)$ with fixed $\sigma>0$ and $L_N=2T_N$. Then for every integer spin $j\ge1$,
$$E_j^{(N,s)}=-N L_N\log q_j^{(t_N)}=-N L_N(-t_N j(j+1))=\sigma j(j+1),$$
independent of $N$ exactly. For every half-integer spin, $q_j^{(t_N)}=0$, so $E_j^{(N,s)}=\infty$. Therefore:
- Neutral sector: $L_{0,N}(t)=\sum_{j\ge1}e^{-t\sigma j(j+1)}$ for every $N$; it converges for all $t>0$ to $L_{0,\infty}(t)=\sum_{j\ge1}e^{-t\sigma j(j+1)}$, `(CTL)` holds, ordered energies converge to the finite values $\sigma j(j+1)$ for every $j\ge1$, and $k_0=\infty$ (as $t\downarrow0$, the sum diverges).
- Flux sector: $L_{1,N}(t)=0$ for every $N,t>0$; `(CTL)` holds with zero limit; every flux level escapes ($E=\infty$); $k_1=0$ and `(P)` fails in the flux sector.
- Overall `(CTL)_s` holds at every $t>0$, neutral `(P)` holds, total `(P)_s` fails, and $(k_0,k_1)=(\infty,0)$.

**Scope.** This is an exact 2D lattice-gauge transfer-operator family with a nonnegative positive-definite classical weight; the weight is not the Wilson weight $e^{\beta\cos\theta}$. It is a valid counterexample to sector-blind no-partial-escape statements in the 2D positive-definite gauge class, not an actual 4D SU(2) Wilson model. $\square$

### 3.2 Realization of `(0,0)` and `(\infty,\infty)` (inherited benchmarks, `PROVED` / `NUMERICAL`)

- **`(0,0)` fixed-coupling Wilson.** Take $w(\theta)=e^{\beta\cos\theta}$ with any fixed $\beta>0$ (not principal-tuned). Then $q_j=I_{2j+1}(\beta)/I_1(\beta)\in(0,1)$ is independent of $N$ and tends to $0$ super-exponentially as $j\to\infty$ (Bessel series). For every fixed $t>0$, $E_{j,N}=-N L_N\log q_j\to\infty$ for each fixed spin $j$, and the sum $\sum_j q_j^{tN L_N}$ is dominated by a convergent geometric majorant (using the factorial decay $I_{2j+1}(\beta)=O((\beta/2)^{2j+1}/(2j+1)!)$). Hence $L_{0,N}(t),L_{1,N}(t)\to0$ for all $t>0$: `(CTL)_s` holds with $k_0=k_1=0$, `(P)` fails by total escape in both sectors, and `(B_tun)` holds trivially for every $s$. This is the exact 2D Wilson escape benchmark.
- **`(\infty,\infty)` principal-tuned Wilson.** Take $\beta_N\to\infty$ solving $N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=\sigma>0$ (2D SU(2) principal tuning). Then $q_{1/2}^{(N)}\to1$, the accepted spin-$1/2$ domination gives $q_j^{(N)}\to1$ for every fixed spin $j$ in both sectors, and $E_j^{(N,s)}=-N L_N\log q_j^{(N)}$ converges to finite limits (with $E_{1/2}=2\sigma s$ exactly and $E_j\to(8\sigma s/3)j(j+1)$ for every fixed spin $j$, plus higher-order corrections as in the certified 2D table). Thus `(CTL)_s` and `(P)_s` hold with $k_0=k_1=\infty$; the sector pair is `(\infty,\infty)`.

Together with Section 3.1 all pairs in Corollary 1 occur.

### 3.3 Consequence for the no-escape alternatives

- In 2D continuous SU(2) positive-definite gauge theory, finite nonzero atom counts are impossible, but **sector-selective total escape is possible**: a neutral infinite tower can coexist with a completely escaping flux sector. Thus even within continuous gauge group, nonnegativity, positive-definiteness, reflection positivity on the Euclidean strip, and exact solvability, the neutral and flux sectors need not share an atom-count fate.
- This makes the 4D multi-sector requirement in `(P)_s` essential: proving an infinite neutral tower alone does not imply flux atoms, and no purely abstract "both sectors agree" principle is available.

---

## 4. Small-time trace ceilings and the atom-count gap law (abstract positive trace-class)

**Theorem 3 (`PROVED`; abstract positive trace-class under `(CTL)_s`).** Let $E_{e,j}^{(N)}\ge0$ be a finite-multiplicity spectral family (in a finite number of sectors $e$) with $L_{e,N}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N)}}$ trace-class for every $t>0$, and assume `(CTL)_s`: for every $e$ and every $t>0$, $L_{e,N}(t)\to L_{e,\infty}(t)<\infty$. Put
$$k_e:=\lim_{t\downarrow0}L_{e,\infty}(t)\in\mathbb N\cup\{\infty\},\qquad K:=\sum_e k_e\in\mathbb N\cup\{\infty\},\qquad Y(t):=\log\Bigl(1+\sum_e L_{e,\infty}(t)\Bigr).$$
Then:
1. **Integer atom limit.** For every sector $e$, the limit defining $k_e$ exists (the limit function is nonincreasing in $t$); if $k_e=m<\infty$ then $L_{e,\infty}(t)=\sum_{j=1}^m e^{-tE_{e,j}}$ for a unique finite multiset of energies and $\lim_{t\downarrow0}L_{e,\infty}(t)=m\in\mathbb N$; if $k_e=\infty$ then $\lim_{t\downarrow0}L_{e,\infty}(t)=\infty$. Thus
   $$k_e\le B\iff \limsup_{t\downarrow0}L_{e,\infty}(t)\le B\quad(B\ge0\text{ finite}),\qquad k_e=0\iff \lim_{t\downarrow0}L_{e,\infty}(t)=0.$$
   In particular, a uniform small-time sector ceiling $B<1$ forces total escape $k_e=0$, and any finite ceiling $B<\infty$ forces finiteness $k_e\le\lfloor B\rfloor$.
2. **Total-trace gap law.** With $\log\infty:=\infty$,
   $$Y(0+):=\lim_{t\downarrow0}Y(t)=\log(1+K)\in\{0\}\cup\{\log(1+m):m\ge1\}\cup\{\infty\}.$$
   Consequently:
   - `(P)_s` (all sectors $k_e=\infty$) holds iff $Y(0+)=\infty$;
   - if `(P)_s` fails with finite total atom count $K=m$, then $Y(0+)=\log(1+m)$;
   - if any atom survives in any sector ($K\ge1$), then $Y(0+)\ge\log2$; in particular no limit in $(0,\log2)$ is possible and $Y(t)$ is eventually at least $\log2-\varepsilon$ for every $\varepsilon>0$;
   - if $Y(t)\le c<1$ for all sufficiently small $t>0$ (time-shifted trace ceiling in the same family), then total escape $K=0$ in all sectors.
3. **Sharpness.** For every $m\ge0$ and every finite multiset $E_1,\ldots,E_m\ge0$ there is an abstract positive trace-class family realizing $K=m$ and $L_{e,\infty}(t)=\sum_{j=1}^m e^{-tE_j}$: in the finite-$N$ dictionary take normalized eigenvalues $r_{N,j}=e^{-E_j/N}$ ($1\le j\le m$) and an escaping tail $r_{N,m+\ell}=e^{-(N+\ell)/N}$ ($\ell\ge1$). Then $L_N(t)=\sum_{j=1}^m e^{-tE_j}+e^{-tN}/(e^t-1)\to\sum_{j=1}^m e^{-tE_j}$ for every fixed $t>0$, while $E_{N,m+\ell}=N+\ell\to\infty$ for every fixed $\ell\ge1$; thus `(CTL)_s` holds and `(P)_s` fails by finite-$k$ escape with $K=m$. For $m=0$ the limit trace is identically $0$. In particular $K=1$ gives $Y(0+)=\log2$; $K=m$ realizes every finite point of the set in (2). This is an abstract positive-spectrum family, not a 4D Wilson statement.

*Proof.* Under `(CTL)_s`, Laplace reconstruction gives $L_{e,\infty}(t)=\sum_{j=1}^{k_e}e^{-tE_j}$ with finite multiplicities and no finite accumulation, so $L_{e,\infty}(t)$ is nonincreasing in $t$ and its $t\downarrow0$ limit is $\sum_{j=1}^{k_e}1=k_e$ if $k_e<\infty$; if $k_e=\infty$, partial sums give $\liminf_{t\downarrow0}L_{e,\infty}(t)\ge r$ for every $r$, hence limit $\infty$. This proves (1). For (2), if $K<\infty$, then $\sum_e L_{e,\infty}(t)=\sum_{j=1}^K e^{-t\widetilde E_j}\to K$ by finiteness, so $Y(t)\to\log(1+K)$. If $K=\infty$, some sector has $k_e=\infty$, so $\sum_e L_{e,\infty}(t)\to\infty$ and $Y(t)\to\infty$. The displayed set and consequences follow from $K\in\mathbb N\cup\{\infty\}$; monotonicity $Y(t)\ge$ its limit as $t\downarrow0$ gives the eventual lower bound. Item (3) follows by direct summation; the escaping tail contributes $o(1)$ to fixed-$t$ traces because its energies tend to $\infty$. $\square$

**Remark (relation to the box-time trace).** For fixed box scale $s$, the standard continuum box trace is the single time-shifted value $X_{\mathrm{cont}}(s)=Y_s(s)=\log(1+\sum_e L_{e,\infty}^{(s)}(s))$, and `(B_tun)` bounds this value at $t=s_N$ (converging to $s$), not at $t\downarrow0$. The gap law in Theorem 3 concerns $\lim_{t\downarrow0}Y_s(t)$ at the **same** fixed family; it is not a statement about varying the box scale $s$. In particular it is compatible with the accepted blindness of one box-time trace budget `(B_tun)` to all atom alternatives: for every fixed $s$ and every $m\in\mathbb N\cup\{\infty\}$ there are positive-spectrum families with $X_{\mathrm{cont}}(s)\le c$ and total atom count $K=m$. The new content here is the exact finite/infinite ceiling criterion and the quantized gap law for the $t\downarrow0$ limit.

**Exact sanity examples (`checks.log` S4).** With $c=1/8192$ and $\delta=e^c-1$: the finite-$m$ families $E_j=\log(m/(\delta/2))/s$ have $\sum_{j=1}^m e^{-sE_j}=\delta/2$ and $Y_s(s)\le c$ for every finite $m$; the infinite geometric family $E_j=\log(4/\delta)/s+j\log2/s$ has $\sum_{j\ge0}e^{-sE_j}=\delta/2$; and $\log(1+\delta/2)<c$ (the computed value is $6.1037\times10^{-5}<1.2207\times10^{-4}$). All are exact rational/Decimal checks in `checks.py`.

---

## 5. Actual 4D SU(2) Wilson C02-L2 obstruction map

### 5.1 What is proved and what remains open

The repaired 2D theorem and the `(infty,0)` example live in the 2D compact gauge class. For **actual 4D SU(2) Wilson** at principal tuning, the transfer operator acts on gauge-invariant functions of $3(2T_N)^3$ spatial link variables (with Gauss-law constraints), is not a convolution on one compact holonomy, and has no scalar character-eigenvalue representation. The following remain `OPEN`:

| Object / target | Actual 4D SU(2) Wilson status |
|---|---|
| `(CTL)_s` all $s,e,t$ | `OPEN` |
| `(P)_s` ordered finite-level convergence / no escape | `OPEN` (the present item) |
| `(FV-LIM)_s`, `(RG-LIM)_s` | `OPEN` |
| `(B_tun)`, Smith `E`, mass gap, Clay | `OPEN` |

### 5.2 Exact obstruction to transplanting the 2D proof

The 2D proof uses simultaneous diagonalization of the spatial transfer operator with scalar character eigenvalues $q_j^{(N)}$ and pointwise domination between characters of one compact group. In 4D:
1. The spatial slice has a growing number of link variables $3(2T_N)^3$; the transfer operator is not a compact-group convolution and its spectrum is not indexed by a fixed irreducible-character list.
2. Centre flux sectors $e\in\mathbb Z_2^3$ are implemented by twisted boundary conditions and are dynamically independent; no analogue of the 2D implication "flux atom $\Rightarrow$ all fixed spins in both sectors shallow" is available. The finite-group 4D toric-code model has $(k_0,(k_e)_{e\ne0})=(0,(1,\ldots,1))$, already showing that 2D continuous-sector exclusions do not hold in 4D local models.
3. The 2D `(\infty,0)` example relies on a non-Wilson centre-even heat-kernel weight whose character coefficients vanish identically for all half-integer spins; the Wilson weight has strictly positive coefficients for every spin and is therefore not of this type.

### 5.3 Exact missing actual-Wilson input

Under `(CTL)_s`, the accepted counting criterion reduces `(P)_s` to the multi-sector density-of-states lower bound
$$(\mathrm{MST})_s:\qquad \forall e\in\mathbb Z_2^3,\ \forall r\ge1,\ \exists M_r<\infty,\ \exists N_0:\quad n_{e,N}(M_r)\ge r\quad\forall N\ge N_0.$$
The variational formulation identifies the sufficient trial-state input: for every $e$ and every finite set of $r$ low-energy modes, one needs $r$ orthonormal gauge-invariant trial states in sector $e$ whose continuum Rayleigh quotients stay uniformly bounded. The previously isolated vacuum-sector trial-state lemma (photon-trial-state lemma) covers at most the vacuum sector $e=0$; it does not imply any flux-sector atom, and Section 3.3 shows that even in 2D continuous positive-definite gauge theory the flux sector can be in total escape while the neutral sector has an infinite tower. Thus any proof of actual 4D Wilson `(P)_s` needs either (a) multi-sector trial towers in all eight sectors, or (b) a genuinely 4D sector-propagation theorem, or (c) a direct counting/entropy lower bound proving $(\mathrm{MST})_s$.

The small-time gap law adds a necessary analytic condition: if actual 4D Wilson satisfies `(CTL)_s` and `(P)_s`, then the fixed-box time-shifted total trace must obey
$$\lim_{t\downarrow0}\log\Bigl(1+\sum_e L_{e,\infty}^{(s)}(t)\Bigr)=\infty,$$
whereas finite-$k$ escape would give the finite value $\log(1+k)$. This is strictly stronger than a one-time bound `(B_tun)` at $t=s$.

### 5.4 Ledger status change for C02-L2

- **Before:** C02-L2 `OPEN`, with an accepted 2D no-partial-escape theorem whose proof had a low-mode reference gap for general positive-definite weights; no 2D sector-selective `(\infty,0)` example; no small-time ceiling/finiteness criterion; actual 4D Wilson `(P)_s` `OPEN`.
- **Now:** C02-L2 `OPEN (sharpened)`: proof gap repaired with uniform reference-free constants; complete 2D SU(2) sector-pair classification $(k_0,k_1)\in\{(0,0),(\infty,0),(\infty,\infty)\}$; exact new `(\infty,0)` escape family; exact small-time trace ceiling/gap law; exact obstruction map for actual 4D Wilson with the missing multi-sector input `(\mathrm{MST})_s` named. Actual 4D SU(2) Wilson `(P)_s` remains `OPEN`.

---

## 6. Reproducibility, checks, and credits

From this report directory:
```sh
python3 checks.py > checks.log
```
Pure Python 3 standard library only, deterministic, reads no files. `checks.log`: **67 PASS / 0 FAIL**.
Sections of `checks.py`:
- **S0:** exact inherited constants `c=1/8192`, `delta`, `a_*`, `log2>c`, `log3>c`, `2/137>c`.
- **S1:** exact Chebyshev polynomial identities $U_n(1)=n+1$, $U_n(-1)=(-1)^n(n+1)$ for $n\le12$; exact positivity/minimum of $w=\chi_0+\frac12\chi_2$ ($\min w=3/8$, $q_1=0$, $q_2=1/10$); exact U(1) even weight coefficient data; heat-kernel coefficient positivity/normalization sample.
- **S2:** grid verification of Lemma 1 (half-quadrant absolute-sine inequality) on $n\le60$; grid verification of Lemmas 2-3 (uniform constants 16 and 32; observed maxima $\approx5.0$ and $\approx5.1$); middle-region lower bound; exact rational special point $d=5,\theta=\pi/2$ realizing ratio 5.
- **S3:** Decimal verification of exact heat-kernel energies $E_j=\sigma j(j+1)$ (error `<1e-50`); positivity grid check of $K_t^+$; neutral trace finiteness/divergence partial sums; fixed-coupling Wilson $0<q_j<1$; large-$\beta$ both-sector shallow check.
- **S4:** gap-law inequalities $\log(1+m)\ge\log2$ and no integer limit in $(0,\log2)$; ceiling examples; exact `(B_tun)`-blindness finite/infinite examples $\log(1+\delta/2)<c$; exact geometric-sum identities; small-ceiling escape examples.

**Internal credits (by result, no external data).** Accepted finite-$N$ dictionary, Laplace reconstruction, atom dichotomy and bottom-gap/zero-mode lemma; counting-function no-escape criterion; 2D positive-gauge no-partial-escape theorem and its spin-$1/2$/spin-1 reference proof; moment-Hankel atom criterion; variational/scaling-window formulation and vacuum trial-state obstruction; local 4D finite-group toric-code finite-k model and 4D free-Maxwell infinite-atom benchmark; exact 2D SU(2) and $Z_q$ principal-box benchmarks; reflection-positive finite-matrix realization lemma; standard SU(2) character theory, Chebyshev-polynomial identities, Jordan's inequality, and heat-kernel positivity. No external source closes actual 4D Wilson `(P)_s`, and no unlicensed material is copied.

**Scope guardrail (final).** Every unconditional theorem here is about 2D compact-gauge transfer operators with nonnegative positive-definite class weights, exact 2D benchmark weights, or abstract positive trace-class spectra. None is a 4D SU(2) Wilson proof or counterexample. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
