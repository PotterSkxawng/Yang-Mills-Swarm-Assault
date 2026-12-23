# Certified 2D SU(2) principal-box benchmark and independent C03 reproducibility package

**Campaign C03, Formalization/Reproducibility 2 (F2).** All code is pure Python 3 standard library (`fractions`, `decimal`, `math`, `itertools`, `random`); no external files or packages are required. No the public repository edits are made by this package.

## 0. Verdict

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here proves or disproves principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, or Smith `E`; no 4D claim is made.
2. **Deliverable 1 - interval-certified 2D SU(2) Wilson benchmark (`PROVED` by exact integer Bessel series + outward-rounded Decimal).** We rigorously enclose the tuning solutions \(\beta_N\), the excited levels \(E_m^{(N)}\), the sector traces \(L_{0,N}(1),L_{1,N}(1)\), and \(X_N(1)\) for the exact 2D SU(2) Wilson principal-tuned transfer spectrum at \(\sigma=1,s=t=1\) and \(N=4,8,16,32\), and certify the continuum threshold roots \(s^*_{\mathrm{SU}(2)},s^*_{\mathbb Z_2}\) in intervals of width \(1.6\times10^{-27}\). This upgrades the floating-point 2D benchmark of earlier working reports to a reproducible interval certificate.
3. **Deliverable 2 - independent exact rerun suite (`66 PASS / 0 FAIL`).** `checks_c03.py` independently re-derives the campaign's finite/exact certificates: PTE(4,3) and Thue-Morse barriers, Newton rank-\(K\) reconstruction, escape/threshold tables, 2D \(\mathbb Z_2\)/SU(2) formulas, exact 2D \(\mathbb Z_2\) and \(\mathbb Z_3\) block-spin pushforward partition + centre-twist identities, a nonabelian \(Q_8\) centre-twist lift check for every block factor \(L=2,\dots,6\), and selected inherited-constant audits.
4. **Deliverable 3 - runnable manifest.** `manifest.json` records commands, exact stdlib-only dependencies, expected pass counts, runtimes, and SHA-256 hashes of scripts and logs; `run_all.sh` reruns everything.

## 1. Certified 2D SU(2) Wilson principal-box benchmark

Use the exact 2D SU(2) Wilson transfer data (report §3; report §2.4.2). On a spatial cycle of \(L=2Ns\) links the gauge-invariant transfer operator has one state per half-integer spin \(j\in\frac12\mathbb N_0\), multiplicity \(1\), centre charge \((-1)^{2j}\), and normalized ratio
\[
r_j^{(N,s)}=\Bigl(\frac{I_{2j+1}(\beta_N)}{I_1(\beta_N)}\Bigr)^{2Ns},\qquad
E_j^{(N,s)}=-N\log r_j^{(N,s)}=-2N^2s\log\frac{I_{2j+1}(\beta_N)}{I_1(\beta_N)}.
\tag{1.1}
\]
With \(m=2j\in\mathbb N_0\), define \(E_m^{(N,s)}=-2N^2s\log(I_{m+1}(\beta_N)/I_1(\beta_N))\) (so odd \(m\) is the flux sector, even \(m\ge2\) the neutral excited sector). The exact principal tuning is the unique \(\beta_N>0\) solving
\[
N^2\Bigl[-\log\frac{I_2(\beta_N)}{I_1(\beta_N)}\Bigr]=\sigma .
\tag{1.2}
\]
Then \(E_1^{(N,s)}=2\sigma s\) identically, and for every fixed \(m\ge1\), \(E_m^{(N,s)}\to(8\sigma s/3)j(j+1)=\frac{2\sigma s}{3}m(m+2)\). At the physical time \(s\), \(X_N(s)=\log(1+L_{0,N}(s_N)+L_{1,N}(s_N))\) with \(X_{\rm cont}(s)=\log\sum_{m\ge0}e^{-(2\sigma s^2/3)m(m+2)}\).

**Certificate method (no floating-point trust).** For rational \(x=p/q>0\),
\[
I_n(x)=\sum_{k\ge0}\frac{(x/2)^{2k+n}}{k!(k+n)!},\qquad
\frac{t_{k+1}}{t_k}=\frac{p^2}{4q^2(k+1)(k+n+1)}.
\tag{1.3}
\]
All terms are positive. Truncating at \(K\) with \(r:=\frac{p^2}{4q^2(K+1)(K+n+1)}\le\frac12\) gives the exact tail bound \(\sum_{k>K}t_k\le t_K\,r/(1-r)\). Using the common denominator \(D=(2q)^{2K+n}K!(K+n)!\), every partial term \(D t_k\) is an integer; the sums are computed in exact Python integers. Here \(K\le1101\) for \(\beta_N\le1536.5\), with relative tail \(<10^{-45}\). Ratios and \(-\\log\) are evaluated with Python's correctly rounded `Decimal` at precision 90, using directed division and outward \(\pm10^{-70}\) safety margins on `exp`/`ln`; a bracket is accepted only when the strict rational inequalities below are checked. Tails in \(m\ge13\) use the standard Bessel ratio bounds \(I_n(x)/I_0(x)\le e^{-n^2/(2(x+n))}\), \(I_0(x)/I_1(x)\le e^{1/x}\) and the monotonicity of \(h(n)=n^2/(2(\beta+n))-1/\beta\), giving an explicit geometric tail bound.

**Certified outputs (`cert_bessel.log`, total 82.7 s).** Brackets are enclosures of the unique root (verified sign changes); printed digits are inward-safe.

| \(N\) | \(\beta_N\) certified bracket | \(E_2^{(N,1)}\) (limit \(16/3\)) | \(E_3^{(N,1)}\) (limit \(10\)) | \(X_N(1)\) certified bracket |
|---:|---|---|---|---|
| 4 | [24.49420979619026184082, 24.49420980364084243774] | [5.329233508156, 5.329233509808] | [9.981625550307, 9.981625553393] | [0.131229494695, 0.131229494776] |
| 8 | [96.49866343289613723755, 96.49866344034671783447] | [5.333088432256, 5.333088432670] | [9.998898203922, 9.998898204698] | [0.131212437261, 0.131212437282] |
| 16 | [384.49967234581708908081, 384.49967235326766967773] | [5.333318203996, 5.333318204099] | [9.999931919037, 9.999931919231] | [0.131211422756, 0.131211422761] |
| 32 | [1536.49991848319768905640, 1536.49991849064826965332] | [5.333332390501, 5.333332390527] | [9.999995757289, 9.999995757338] | [0.131211360129, 0.131211360130] |

All four certified \(E_1\) intervals contain \(2\) (widths \(\le 5.2\times10^{-10}\)). The certified continuum value is
\[
X_{\rm cont}(1)=0.131211355967372207\ \text{(enclosure width }<10^{-17}\text{)} .
\]
Differences \(X_N(1)-X_{\rm cont}(1)\) are certified to lie in intervals \([1.813\,87\times10^{-5},\,1.813\,96\times10^{-5}]\), \([1.0813\times10^{-6},1.0820\times10^{-6}]\), \([6.67\times10^{-8},6.81\times10^{-8}]\), \([4.15\times10^{-9},4.19\times10^{-9}]\) for \(N=4,8,16,32\): ratios \(16.8,16.2,16.1\), certifying the \(O(N^{-4})\) tuned convergence pattern at these four points.

**Certified threshold roots (`cert_bessel.log`).** Using the same outward-rounded Decimal evaluation of the full heat-kernel sum with explicit geometric tails:
\[
s^*_{\mathrm{SU}(2)}\in[2.1225989508054868832175916043,\;2.1225989508054868832175916059],
\]
\[
s^*_{\mathbb Z_2}\in[2.1225989154221008065170026716,\;2.1225989154221008065170026733],
\]
each width \(1.62\times10^{-27}\), with strict certified signs \(X_{\rm cont}(s^*_{\rm lo})>c>X_{\rm cont}(s^*_{\rm hi})\), \(X_{\mathbb Z_2}(s_{\rm lo}^*)>c>X_{\mathbb Z_2}(s_{\rm hi}^*)\), \(c=1/8192\). Their difference is \(3.5383\times10^{-8}\); the \(\mathbb Z_2\) root equals the \(m=1\)-only SU(2) root \(\sqrt{\log(1/\delta)/2}\), while the full SU(2) tower shifts it upward by \(3.54\times10^{-8}\), as report/GAUGEINV_TRACE state.

## 2. Independent exact rerun suite (`66 PASS / 0 FAIL`, 21.3 s)

`checks_c03.py` reads no files and uses exact `Fraction`/integer arithmetic for all structural certificates; `Decimal` at precision 70 only for audited numeric values.

1. **Constants and thresholds.** \(\delta=e^{1/8192}-1=1.220777633837710765\ldots\times10^{-4}\), \(a_*=\log(1/\delta)=9.0108523115021573\ldots\), \(\log(3/\delta)=10.109464600170\ldots\), \(\log(7/\delta)=10.956762460557\ldots\); pinning inequality \(u_0^{15}/4096<c^2\) exact with \(u_0=32/63\); total-escape crossing \(K^*=1/[(1-e^{-1})\delta]=12958.76\ldots\) with \(N=12958\) failing and \(N=12959\) passing \(X\le c\); 8-sector thresholds \((8/\delta)=65532.000\ldots\in(65532,65533)\) and \(\sqrt{8/\delta}=255.99\ldots\in(255,256)\), certifying \(N=65533\) (s=1) and \(N=256\) (s=2) as first integer passes.
2. **Finite-sampling barriers (exact rational).** PTE(4,3): \(p_1,p_2,p_3=22,186,1738\) equal and \(p_4\) difference \(720\); mapped \(r_A=\{1,5,8,12\}/13\), \(r_B=\{2,3,10,11\}/13\) give traces \(2,18/13,14/13\) equal, \(t=4\) traces \(25458/28561\) vs \(24738/28561\) (difference \(720/28561\)); elementary symmetric functions agree through \(e_3=(1,2,17/13,4/13)\) and differ at \(e_4=480/28561\) vs \(660/28561\). Thue-Morse \(m=1,\dots,6\): all moments \(p_0,\dots,p_{m-1}\) agree and the leading differences are exactly \((-1,4,-48,1536,-122880,23592960)\). Affine Thue-Morse \(m=4,5\): equal through \(t=m-1\), with differences \(1536/83521\) and \(-40960/13045131\).
3. **Newton rank-\(K\) tightness.** Exact Newton identities recover the \(K=5\) polynomial for \(\{1/2,1/2,2/3,3/5,3/5\}\), the PTE polynomials (which differ only in the constant term), the zero-padded \([1/2,1/3,0,0]\) polynomial \(X^4-\frac56X^3+\frac16X^2\), and 30 deterministic rational spectra of ranks \(2,\dots,7\). Sharpness at \(K=4\) is the PTE(4,3) pair.
4. **Escape / threshold tables.** One-atom-plus-escaping-tower values at \(K=8,64,512,4096\) match \(0.5656,0.3926,0.3710,0.36827\) and decrease to \(e^{-1}=0.367879441\ldots\); alternating \(e^{-2}=0.135335283\ldots\), \(e^{-4}=0.018315639\ldots\).
5. **2D reduced models.** \(X_{\mathbb Z_2}(1)=\log(1+e^{-2})=0.126928011\ldots\); \(X_{\rm SU(2),cont}(1)=0.131211356\ldots\) (full tower); \(\mathrm{SO}(3)\) adjoint trace \(\log(1+\sum_{j\ge1}e^{-j(j+1)})=0.1291143106\ldots\) (the report value \(0.129114\) is this to 6 decimals); \(X_{\rm free}=6\sum_{n\in\mathbb Z^3\setminus0}-\log(1-e^{-\pi|n|})=2.9541078\ldots\) (shell \(R=7\) plus tail bound).
6. **Exact 2D \(\mathbb Z_2\) block-spin pushforward.** Direct enumeration of all fine link configurations for nine datasets \((n_c,T_c;L_x,L_t;t)\) with \(L_x\in\{2,3\}\), \(L_t\in\{1,2\}\), coarse sizes \((1,1),(2,1),(1,2)\), weights \(t=1/2,2/3\): the pushed-forward coarse partition function equals the fine partition function exactly, and the spatial-holonomy twisted sums \(\sum_{\rm conf}w\,(-1)^{k h}\) agree for \(k=0,1\); the fine holonomy at the blocked time row equals the coarse holonomy on every fibre. Representative exact totals: \(Z_f=Z_c=6562\) for \((n_c,T_c;L_x,L_t)=(2,1;2,2)\), \(t=1/2\); \(10016/81\) at \(t=2/3\) for \((2,1;2,1)\).
7. **Exact 2D \(\mathbb Z_3\) block-spin pushforward.** Over \(\mathbb Z[\omega]\) with \(\omega^2+\omega+1=0\), direct enumeration for \(L_x\in\{2,3\}\), \(L_t\in\{1,2\}\) and coarse \((1,1),(2,1),(1,2)\) with single-plaquette formal weight \(u=(4,\frac12,\frac12)\) verifies the total and all three centre-twist partition functions exactly (e.g. \(Z(0)=599481/8\) for \((2,1;2,1)\)).
8. **Nonabelian \(Q_8\) centre-twist lift.** For all \(L=2,\dots,6\), \(S=2,\dots,4\), and deterministic random link words in the quaternion group \(Q_8\) (centre \(\{\pm1\}\)), the product of \(S\) coarse straight-path loop elements equals the length-\(LS\) fine Polyakov product, and twisting the unique fine link crossing the cut by \(-1\) equals multiplying the coarse cut link by \(-1\) in the lifted product. This checks the all-\(L\), nonabelian, even-factor centre-twist lift lemma directly.

## 3. Exact block-spin equivariance proposition (`PROVED`; with exact finite checks)

**Proposition 3.1 (all-\(L\) sectorwise twist lift).** Let \(A\) be a positive gauge-invariant action on a 4D periodic torus with trace-class transfer operators, and let \(L=(L_0,L_1,L_2,L_3)\in\mathbb N^4\) be any anisotropic block vector (in particular any isotropic \(L\ge2\), even or odd). For the straight-path block map \(V_{y,\mu}=\prod_{j=0}^{L_\mu-1}U_{Ly+je_\mu,\mu}\) and the exact pushforward action \(\mathcal B_L A\), for every centre twist \(k\in\mathbb Z_2^3\) and every \(M\ge1\),
\[
\operatorname{Tr}\bigl(\Pi_e^{\rm coarse}T_{\mathcal B_L A}(S)^M\bigr)
=\operatorname{Tr}\bigl(\Pi_e^{\rm fine}T_A(L_{\rm sp}S)^{L_0M}\bigr)\qquad(e\in\mathbb Z_2^3).
\]
Hence \(\operatorname{spec}_{\ne0}(T_A(L_{\rm sp}S)^{L_0})\cap e=\operatorname{spec}_{\ne0}(T_{\mathcal B_L A}(S))\cap e\), normalized eigenvalues satisfy \(r^{\rm coarse}=(r^{\rm fine})^{L_0}\) sectorwise, and field redefinition gives equal physical energies and all sector traces \(L_{e,N_0/L_0}^{(s)}(t;\mathcal B_L A)=L_{e,N_0}^{(s)}(t;A)\).

*Proof.* The coarse twisted torus partition function with spatial centre twist \(k\) lifts through the straight-path map to the fine twisted torus: a coarse link crossing the spatial cut is the ordered product of \(L_i\) fine links, of which exactly one crosses the fine cut and carries the central factor \(z^k\); every other factor is untwisted. Thus the coarse twist frame pulls back to the fine twist with the same \(k\), with the factor \(z^k\) occurring exactly once, independently of the parity or value of \(L_i\). The equality of twisted power traces for all \(M\ge1\) gives, by Fourier inversion \(\Pi_e=8^{-1}\sum_k(-1)^{e\cdot k}C_k\) and the Fredholm determinant \(\det(I-zT|_e)=\exp(-\sum_{M\ge1}\operatorname{Tr}(\Pi_eT^M)z^M/M)\), equality of nonzero spectra with multiplicities sectorwise. The energy and trace identities follow from \(L_0\) powers and \(H_{\rm coarse}=-N'\log T_{\rm coarse}=-N\log T_{\rm fine}\). \(\square\)

The odd-\(L\) restriction in CTL_RG Theorem 1.1/CTL_LIMIT §2 is therefore unnecessary for the straight-path map (confirming report and report by a second proof route). Corollary: \((CTL)_s\) is equivalent to fixed-coarse-spacing trace convergence for every \(L\)-adic cofinal sequence \(L^K m\) (\(L\nmid m\)); convergence along a single cofinal sequence is strictly weaker (the exact 2D \(\mathbb Z_2\) alternating-\(\sigma\) example).

## 4. Red-team audit and consumer bridge

- **No mathematical error found in the checked C03 exact claims.** All PTE/Thue-Morse rational identities, Newton reconstructions, escape thresholds, 2D \(\mathbb Z_2\)/SU(2) formulas, and block-spin/twist identities reproduce independently. Selected inherited numeric constants agree at printed precision: \(\delta=1.2207776338377108\times10^{-4}\), \(a_*=9.010852311502157\), \(X_{\rm cont}(1)=0.131211356\), \(s^*_{\rm SU(2)}=2.122598950805\ldots\), \(s^*_{\mathbb Z_2}=2.122598915422\ldots\) (the last is the \(\mathbb Z_2\)/\(m=1\) root, not the full SU(2) tower root - keep these distinct in citations), SO(3) \(0.12911431\ldots\approx0.129114\).
- **What is new vs inherited.** earlier working reports reported floating-point 2D SU(2) tables and a prose Bessel proof. Here: (i) every finite-\(N\) value and root is enclosed in a certified interval with exact integer Bessel sums and explicit outward-rounded transcendental bounds; (ii) the exact \(\mathbb Z_2/\mathbb Z_3\) pushforward and \(Q_8\) all-\(L\) twist-lift checks are new independent exact certificates; (iii) all source claims are rerun from scratch in a manifest-backed package.
- **Limits / non-stdlib requirements.** None non-stdlib; no missing artifacts. Runtime ~83 s (`cert_bessel.py`; dominated by exact integer arithmetic at \(N=32\)) and ~21 s (`checks_c03.py`). The 2D SU(2) certificate uses standard Bessel ratio inequalities and monotonicity of \(I_{m+1}/I_1\); these are the only inherited analytic inputs beyond exact arithmetic/Decimal rounding.
- **Consumer bridge.** C03/earlier working reports can cite (`cert_bessel.log`, `checks_c03.log`, `manifest.json`): the certified 2D SU(2) benchmark and threshold; the sharp finite-sample barrier and Newton rank-\(K\) tightness (finite-time samples alone cannot certify `(CTL)_s` without a uniform rank bound); the all-\(L\) sectorwise block-spin equivariance and RG-limit reformulation; and the exact threshold/escape arithmetic feeding `(B_tun)`/Smith `E`. None of these supplies or replaces the missing actual 4D SU(2) Wilson principal-tuned estimate.

## 5. Labels

- `PROVED` (exact finite algebra/computation and certified interval enclosures; 2D SU(2) finite-\(N\) brackets and threshold roots; Proposition 3.1 conditional on standard Bessel monotonicity/ratio bounds for the analytic tail estimate).
- `COUNTEREXAMPLE` (abstract/finite positive-spectrum PTE(4,3) and Thue-Morse finite-sampling obstructions; 2D lower-dimensional escape/oscillation families).
- `OPEN` (actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, continuum Hamiltonian and mass gap).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
