# Sharp cumulant-activity norm conversion constants and exact SU(2) weighted character truncation

**Public candidate - principal theme.** This note sharpens two exact constants used in constructive polymer expansions for lattice gauge theory. First, for scalar polymer norms with exponential weight \(a>0\), it gives the exact sharp two-sided conversion between cumulant norm \(\|K\|_a\) and activity norm \(\|w\|_a\), the exact safe norm radii for an activity budget \(a/4\), and tight single-polymer counterexamples showing that a single budget cannot be applied interchangeably to the two norms. Second, for SU(2) conjugation-invariant class functions and the test function \(\varphi(\theta)=\operatorname{sign}(\cos\theta)\), it gives the exact closed form and truncation tail of the \(1/d\)-weighted character norm. All statements are exact finite algebra or certified rational-interval arithmetic (75 PASS / 0 FAIL in a pure-stdlib deterministic check script). Actual four-dimensional SU(2) Wilson cumulant bounds, terminal landing, and mass gap remain open; no continuum or physical claim is made here.

## 1. Norm convention and main conversion theorem

On finite connected supports \(c\) with \(|c|\ge1\), for \(a>0\) and scalar weights \(z=(z_c)\), put
\[
\|z\|_a:=\sup_x\sum_{c\ni x}|z_c|\,e^{a|c|}.
\]
Let \(K_c\) be the connected cumulant and \(w_c=e^{K_c}-1\) the activity.

Earlier weak bounds \(\|w\|_a\le e^\kappa-1\) (with \(\kappa=\|K\|_a\)) and \(\|K\|_a\le \theta/(1-\theta e^{-a})\) (with \(\theta=\|w\|_a<e^a\)) are not sharp: for a support with \(|c|\ge1\), each polymer obeys \(|K_c|\le\kappa e^{-a|c|}\le\kappa e^{-a}<\kappa\) and \(|w_c|\le\theta e^{-a}<\theta\), so the extremal configuration concentrates on a single minimal polymer rather than filling the whole norm ball.

**Theorem 1 (sharp two-sided conversion).** Let \(a>0\), \(\kappa>0\), and \(0<\theta<e^a\).

1. If \(\|K\|_a=\kappa\), then
   \[
   \|w\|_a\le F_a(\kappa):=e^a\bigl(e^{\kappa e^{-a}}-1\bigr).
   \]
   Equality is attained by a single polymer of size \(|c|=1\) with \(K_c=\kappa e^{-a}>0\).
2. If \(\|w\|_a=\theta<e^a\), then
   \[
   \|K\|_a\le G_a(\theta):=-e^a\log\bigl(1-\theta e^{-a}\bigr).
   \]
   Equality is attained by a single polymer of size \(|c|=1\) with \(w_c=-\theta e^{-a}\).
3. On every finite multi-polymer configuration the bounds are strict unless all norm mass lies on one size-1 polymer; hence \(F_a\) and \(G_a\) are the exact operator constants.

**Proof.** For (1), set \(k_0=\kappa e^{-a}\). Each \(|K_c|\le k_0\), and the function \(t\mapsto(e^t-1)/t=\sum_{n\ge1}t^{n-1}/n!\) is strictly increasing on \(t>0\). Hence \(|w_c|\le |K_c|(e^{k_0}-1)/k_0\). Multiplying by \(e^{a|c|}\), summing over \(c\ni x\), and taking the supremum over \(x\) gives
\[
\|w\|_a\le \frac{e^{k_0}-1}{k_0}\,\|K\|_a=e^a(e^{\kappa e^{-a}}-1).
\]
Equality requires \(|K_c|=k_0\) on the entire norm mass, so exactly one size-1 polymer with \(|K_c|=\kappa e^{-a}\) and positive sign.
For (2), set \(w_0=\theta e^{-a}<1\). Each \(|w_c|\le w_0\), and \(t\mapsto-\log(1-t)/t=\sum_{n\ge0}t^n/(n+1)\) is strictly increasing on \((0,1)\). Hence \(|K_c|=|\log(1+w_c)|\le |w_c|(-\log(1-w_0))/w_0\), and summing gives
\[
\|K\|_a\le \frac{-\log(1-w_0)}{w_0}\,\theta=-e^a\log(1-\theta e^{-a}).
\]
Equality requires one size-1 polymer with \(|w_c|=w_0\) and negative sign. The maximum-over-allocations statement also follows from convexity of \(x\mapsto e^{a|c|}(e^{x e^{-a|c|}}-1)\) and \(x\mapsto -e^{a|c|}\log(1-x e^{-a|c|})\) over the budget simplex. \(\square\)

Both bounds strictly improve the weak versions for every \(a>0\). At \(a=1\), \(\kappa=\theta=1/4\):
\[
F_1(1/4)=0.261856922902<e^{1/4}-1=0.284025416688,
\]
\[
G_1(1/4)=0.262253598936<0.275321257597=\frac{1/4}{1-e^{-1}/4}.
\]

## 2. Exact safe norm radii for the budget \(a/4\)

If the cumulant norm alone is bounded, Theorem 1 gives the exact condition for the activity norm to stay within the budget \(a/4\):
\[
\|K\|_a\le\kappa_{\max}(a):=e^a\log\bigl(1+(a/4)e^{-a}\bigr).
\]
The previous sufficient rule \(\kappa\le\log(1+a/4)\) is systematically smaller. Similarly, if only the activity norm is bounded, the exact condition for the cumulant norm to stay within \(a/4\) is
\[
\|w\|_a\le\theta_{\max}(a):=e^a\bigl(1-e^{-a/(4e^a)}\bigr),
\]
which improves upon \((a/4)/(1+(a/4)e^{-a})\). Both radii remain strictly below \(a/4\), since \(\log(1+t)<t\) and \(1-e^{-t}<t\).

Certified rational-interval values (each radius, when substituted in \(F_a\) or \(G_a\), brackets \(a/4\)):

| \(a\) | \(\kappa_{\max}(a)\) | previous \(\log(1+a/4)\) | \(\theta_{\max}(a)\) | previous \((a/4)/(1+(a/4)e^{-a})\) |
|---:|---:|---:|---:|---:|
| 1/4 | 0.0610265298 | 0.0606246218 | 0.0610032871 | 0.0595990150 |
| 1/2 | 0.120488142 | 0.117783036 | 0.120378996 | 0.116190837 |
| 1 | 0.239163342 | 0.223143551 | 0.238848247 | 0.228944048 |
| 2 | 0.483809496 | 0.405465108 | 0.483458297 | 0.468310532 |
| 3 | 0.736336482 | 0.559615788 | 0.736170059 | 0.723002856 |
| 4 | 0.990952488 | 0.693147181 | 0.990897836 | 0.982013790 |

For large \(a\), the gain is substantial: at \(a=4\), \(0.990952\) versus \(0.693147\), because the per-polymer cap \(\kappa e^{-a}\) is tiny and \(e^\kappa-1\) is exponentially wasteful there.

## 3. Tight same-budget counterexamples

At \(a=1\) and budget \(1/4\), the exact constants still show that neither norm bound implies the other at the same constant:

| constraint | sharp worst case for the other norm | status |
|---|---:|---|
| \(\|K\|_1=6/25=0.24\) | \(F_1(6/25)=0.250913746308\) | exceeds \(1/4\) |
| \(\|K\|_1=23/100=0.23\) | \(F_1(23/100)=0.240010753451\) | below \(1/4\) |
| \(\|w\|_1=6/25=0.24\) | \(G_1(6/25)=0.251262997297\) | exceeds \(1/4\) |
| \(\|w\|_1=23/100=0.23\) | \(G_1(23/100)=0.240316654153\) | below \(1/4\) |

The sharp transitions lie between \(0.23\) and \(0.24\): \(\kappa_{\max}(1)=0.239163342\) and \(\theta_{\max}(1)=0.238848247\). Thus a single budget \(\theta_W\le a/4\) must explicitly state whether it bounds the cumulant norm or the activity norm, and the sharp safe radii above should be used in place of the weaker logarithmic rule.

A finite-box allocation check (one site, polymer sizes \(1,2,3,4\), budget \(1/4\), 165 rational simplex allocations on grid denominator 8) confirms that every split lies below the single size-1 maximum; the equal split gives \(0.251122254402\) versus \(F_1(1/4)=0.261856922902\).

## 4. Exact SU(2) class-function weighted truncation

Let \(\chi_j\) be the SU(2) characters, orthonormal in \(L^2\), and let \(f(\theta)=\sum_j a_j\chi_j(\theta)\) be a conjugation-invariant class function. For nonnegative weights \(w_j\), Cauchy-Schwarz gives the sharp \(L^2\to\ell^1\) constant \(C_w=(\sum_j w_j^2)^{1/2}\). For the mean-zero test function \(\varphi(\theta)=\operatorname{sign}(\cos\theta)\), the coefficients are \(a_j=0\) for integer spins and, for \(d=2k\) with \(k\ge1\),
\[
|a_{2k}|=\frac{8}{\pi}\frac{k}{4k^2-1}=\frac{2}{\pi}\left(\frac{1}{2k-1}+\frac{1}{2k+1}\right).
\]
For the weight \(w_j=1/d_j\) with \(d_j=2k\), the partial weighted norm telescopes exactly.

**Theorem 2 (exact weighted truncation).** For every integer \(K\ge1\),
\[
W_K:=\sum_{k=1}^K\frac{|a_{2k}|}{2k}
=\frac{2}{\pi}\sum_{k=1}^K\frac{1}{2k}\left(\frac{1}{2k-1}+\frac{1}{2k+1}\right)
=\frac{2}{\pi}\sum_{k=1}^K\left(\frac{1}{2k-1}-\frac{1}{2k+1}\right)
=\frac{2}{\pi}\left(1-\frac{1}{2K+1}\right).
\]
Hence the infinite weighted norm is exactly
\[
W_\infty=\frac{2}{\pi}=0.6366197724\ldots<1,
\]
and the exact truncation tail is
\[
T_K:=W_\infty-W_K=\frac{2}{\pi(2K+1)}.
\]

**Proof.** The rational identity \(1/(2k-1)-1/(2k+1)=2/(4k^2-1)=(1/(2k-1)+1/(2k+1))/(2k)\) holds for all \(k\ge1\); summing over \(k=1,\ldots,K\) telescopes to \(1-1/(2K+1)\). \(\square\)

Using \(333/106<\pi<355/113\), so \(2/\pi\in(226/355,212/333)=(0.6366197183\ldots,0.6366366366\ldots)\):

| \(K\) | partial \(W_K=(2/\pi)(1-1/(2K+1))\) | exact tail \(T_K=2/(\pi(2K+1))\) |
|---:|---|---|
| 1 | [0.4244131455, 0.4244244244] | [0.2122065728, 0.2122122122] |
| 2 | [0.5092957746, 0.5093093093] | [0.1273239437, 0.1273273273] |
| 3 | [0.5456740443, 0.5456885457] | [0.0909456740, 0.0909480910] |
| 5 | [0.5787451985, 0.5787605788] | [0.0578745199, 0.0578760579] |
| 10 | [0.6063044936, 0.6063206063] | [0.0303152247, 0.0303160303] |
| 100 | [0.6334524560, 0.6334692902] | [0.0031672623, 0.0031673465] |
| 1000 | [0.6363015675, 0.6363184774] | [0.0003181508, 0.0003181592] |

The previously stated tail bound \((2/\pi)/K\) is valid but loose by the exact factor \((2K+1)/K\approx2\): at \(K=10\) the exact tail is at most \(0.030316\) versus \(0.063664\); at \(K=100\), \(0.00316735\) versus \(0.00636637\); at \(K=1000\), \(0.000318159\) versus \(0.000636637\). Direct summation of the coefficients agrees with the closed form at \(K=10,100\), and the unweighted \(L^2\) partial sums \(0.96142327\) (\(K=10\)) and \(0.99602005\) (\(K=100\)) remain below \(\|\varphi\|_2^2=1\). The existence of one function with finite \(1/d\)-weighted norm does not contradict the operator threshold: for general weights \(w_j\sim d_j^{-\alpha}\), admissibility is \(\alpha>1/2\), while \(\varphi\) has coefficient decay \(1/k\).

## 5. Scope and caveats

The conversion constants concern scalar polymer norms on finite connected supports; they are not a cumulant estimate for actual four-dimensional Wilson partition functions and do not supply a reference KP hypothesis or a weighted spin-network cumulant bound. The finite-box allocation table is a finite rational testbed, not a partition-function theorem. The SU(2) results concern conjugation-invariant class functions with one character coefficient per irreducible representation (multiplicity one); for general matrix-valued Peter-Weyl sectors or open spin-network tensors, multiplicities \(d_j^2\) or edge indices change the Cauchy-Schwarz constant to \((\sum_j w_j^2 m_j)^{1/2}\). No actual four-dimensional SU(2) Wilson spin-network convergence, terminal landing, uniform mass gap, or continuum limit is asserted here.

## 6. Reproducibility

All numbers and comparisons above are reproduced by a deterministic pure-Python standard-library check script using exact rational interval arithmetic for \(\exp\), \(\log\), and \(\pi\) (75 PASS, 0 FAIL). The script reads no files and performs exact rational certificates for every tabulated bound, witness, and telescoping identity.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
