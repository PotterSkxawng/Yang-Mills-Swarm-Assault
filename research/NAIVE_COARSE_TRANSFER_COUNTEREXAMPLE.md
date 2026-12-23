# report - Certified counterexample to the naive coarse spatial transfer-spectrum identity, with an exact partition-function repair for all-`L` block-spin equivariance

**Slot:** report (Campaign C03, Computation/Certification E1) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`QUOTE` are audit flags. The counterexample is in the finite-group $\mathbb Z_2$ gauge class covered by the general block-spin theorem, **not** an actual 4D SU(2) Wilson counterexample. Actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s` remain `OPEN`; Clay remains unsolved; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **New `COUNTEREXAMPLE`/`ERRATUM` to the literal all-`L` coarse transfer-operator statement.** `CTL_RG` (report) Theorem 1.1(1)-(2), `RG_CROSSOVER_ATTACK` Lemma 1.3, and the all-`L` sectorwise extensions of report/036/039 assert that for any positive gauge-invariant action $A$ on a 4D periodic torus and any integer $L\ge2$ (straight-path isotropic block map $Q_b$, exact pushforward $A'=\mathcal B_L A$),
   \[
   \operatorname{spec}_{\ne0}\bigl(T_A(LS)^L\bigr)
   =\operatorname{spec}_{\ne0}\bigl(T_{\mathcal B_L A}(S)\bigr),
   \tag{0.1}
   \]
   with $T_{\mathcal B_L A}(S)$ "the transfer operator of the coarse action on the spatial torus of $S$ sites per direction" (acting on coarse spatial-link gauge-invariant wavefunctions). **As stated for arbitrary positive actions and $d\ge2$, (0.1) is false.** Exact 4D $\mathbb Z_2$ Wilson at $L=2$, coarse spatial side $S=1$: the fine spatial $2^3$ electric-basis transfer operator is invertible on a **131072-dimensional** gauge-invariant Hilbert space, while the coarse spatial $1^3$ gauge-invariant space has dimension **8**. The partition-function identity forces $\operatorname{Tr}T_{\text{coarse}}^M\propto\operatorname{Tr}T_{\text{fine}}^{LM}$ for all $M\ge1$; a nonzero spectrum of $T_{\text{fine}}^L$ has 131072 nonzero eigenvalues counted with algebraic multiplicity, impossible for an $8\times8$ operator. The same failure is exhibited by an **exact finite rational computation** in 2+1D $\mathbb Z_2$: fine spatial $2^2$ transfer $T$ is invertible on a 32-dimensional space (four flux sectors of dimension 8), four sector trace sequences of the blocked theory have exact minimal linear-recurrence orders $(5,5,5,3)$ over $\mathbb F_{1000003}$ (total order 11), and a $5\times5$ Hankel determinant is $62542\ne0\pmod{1000003}$; no $4\times4$ coarse spatial-link transfer operator can reproduce them.
2. **What survives (`PROVED` repair).** The exact **partition-function and twisted-sector partition-function** identities
   \[
   Z_{S^3\times M}(\mathcal B_L A)=Z_{(LS)^3\times LM}(A),\qquad
   Z^{k}_{S^3\times M}(\mathcal B_L A)=Z^{k}_{(LS)^3\times LM}(A)
   \tag{0.2}
   \]
   hold for all $L\ge2$, all positive gauge-invariant $A$, and the **same** centre-twist label $k$ (for every compact gauge group with abelian centre grading by spatial 1-cycle twists). Consequently the `X`/`ψ` free-energy scaling identities derived only from partition functions and the $M\to\infty$ free-energy limit (`RG_CROSSOVER_ATTACK` Lemma 1.2) survive unchanged. The nonzero-spectrum identity (0.1) is valid only when $T_{\mathcal B_L A}(S)$ is interpreted as the **fibre/OS transfer operator on the enlarged boundary-memory Hilbert space** (the blocked weight is not Markov of order one in coarse time), or when compact and twisted coarse traces are defined directly from the integer-$M$ partition functions. The naive "coarse spatial-link Hilbert space on $S^3$" interpretation fails; in the explicit 2+1D example the effective coarse state dimension must be at least 11 (not 4), and at least 5 in each flux sector.
3. **Exact certified 2+1D computation.** At the rational coupling $e^\beta=4$ ($u=e^{\beta/2}=2$): $T=DWD$ in electric-flux basis has exact rational entries ($\cosh(\beta/2)=5/4$, $\sinh=3/4$, $2\cosh\beta=17/4$, $2\sinh\beta=15/4$); dimension 32, four flux sectors of dimension 8; rank mod $1000003$ is 32 (invertible); direct enumeration of all $2^{12}$ link configurations on the $2\times2\times1$ torus equals $2^4\operatorname{Tr}T=288102715688449/262144$ exactly. Blocked integer-time trace sequence $Z_{\text{coarse}}(M)=2^{8M}\operatorname{Tr}T^{2M}$ has Berlekamp-Massey order 11 stable (46 and 35 terms), 5×5 Hankel determinant $62542\bmod 1000003\ne0$; sector trace 2×2 Hankel determinants $851736,941573,941573,164135\bmod p\ne0$ (a geometric sequence, required for each 1-dimensional naive coarse flux sector, has zero 2×2 Hankel determinant).
4. **Tightness/escape and constants audited.** $c=1/8192$, $\delta=e^c-1=1.220777633837710765\ldots\times10^{-4}$ (70-digit computation; report's $1.2207776338377108\times10^{-4}$ is rounding, the older $1.220777633836878\times10^{-4}$ differs only at relative $6.8\times10^{-13}$), $\log(1/\delta)=9.010852311502157\ldots$, $r_{\min}=0.999755874275555\ldots$, $r_{\rm all}(8,0)=0.999860499586031\ldots$. Total-escape crossing at $t=1$ is $N_{\rm fail}=12958$ ($1.2208494\times10^{-4}>\delta$) vs $N_{\rm pass}=12959$ ($1.2207552\times10^{-4}\le\delta$); 8-sector escape threshold at $s=1$ is $N_{\min}=65533$. The uniform-tightness/escape taxonomy `(CTL)⇔(U)+(V)` of report and the atomic-measure dichotomy of report/036 are unaffected by the present erratum; they are partition-function/trace-level statements and remain `PROVED` in their stated abstract scope. Actual 4D SU(2) Wilson inputs remain `OPEN`.

---

## 1. The audited claim and why the proof fails

Throughout, $A$ is a positive gauge-invariant action on a periodic $D$-dimensional lattice torus ($D=4$ in `CTL_RG`, $D=3$ spatial $2+1$ testbed below), $Q_b$ is the straight-path isotropic block map
\[
V_{y,\mu}=\prod_{j=0}^{L-1}U_{Ly+j e_\mu,\mu}\qquad(\mu=0,\dots,D-1),
\]
and the exact pushforward coarse action is
\[
e^{-(\mathcal B_L A)(V)}=\int_{Q_b^{-1}(V)}e^{-A(U)}\,d\nu_V(U)
\tag{1.1}
\]
with product conditional Haar probability on the fibre. The partition-function identity
\[
Z_{\Lambda_{Lm}}(A)=Z_{\Lambda_m}(\mathcal B_L A)
\tag{1.2}
\]
is tautological from disintegrating Haar measure and is `PROVED` (`RG_CROSSOVER_ATTACK` Lemma 1.1).

`CTL_RG` Theorem 1.1 then inserts, for the **coarse** action $A'=\mathcal B_L A$,
\[
Z_{S^3\times M}(A')=\operatorname{Tr}T_{A'}(S)^M \qquad(\forall M\ge1)
\tag{1.3}
\]
and concludes from (1.2) that $\operatorname{Tr}(T_A(LS)^L)^M=\operatorname{Tr}T_{A'}(S)^M$ for all $M$, hence (0.1). The hidden hypothesis in (1.3) is that $A'$ is **nearest-neighbour-Markov in the coarse time direction** so that a transfer operator on the coarse spatial-link Hilbert space reproduces every torus partition function as a power trace. Wilson's action $A$ has this property. Its straight-path pushforward $\mathcal B_L A$ generally does **not**: in $d\ge2$ spatial dimensions the map $Q_b$ constrains only the aligned fine links on straight block lines; all transverse/interior fine links are unconstrained fibre variables. Fine time-like plaquettes crossing a coarse time boundary couple interior fine links of two adjacent coarse slabs, so integrating the fibre generates effective interactions of range $>1$ in coarse time. A single coarse spatial-link transfer matrix (dimension $4$ for a $1\times1$ coarse spatial torus, $8$ for $1^3$, etc.) cannot represent all coarse power traces. This is not a pathology of the choice of twist or of centre labels: it is a Hilbert-space/Markov-order obstruction.

The all-$L$ sectorwise extensions report Theorem 1, report Proposition 2.4, report §2 corrected the *odd-$L$* restriction and the twist label (correctly: aligned plane twists lift with the same label for all $L\ge2$), but inherited the same operator identity (0.1) on the coarse spatial-link Hilbert space. The following exact counterexample and repair separate the valid partition/twist statement from the invalid spatial-link spectral statement.

---

## 2. Exact results

### Proposition 2.1 (partition-function and twisted-sector equivariance; `PROVED`)

Let $G$ be a compact gauge group (or finite group with Haar probability), $A$ any positive gauge-invariant action on the periodic torus of side $L m$ (all $D$ directions) with finite partition function, $L\ge2$, and $A'=\mathcal B_L A$ the exact pushforward (1.1). Then for every coarse torus of side $m$:
1. **Untwisted:** $Z_{\Lambda_{Lm}}(A)=Z_{\Lambda_m}(A')$ for every integer torus size, in particular $Z_{(LS)^3\times LM}(A)=Z_{S^3\times M}(A')$ for all $S,M\ge1$.
2. **Twisted sectors:** let $C_k^{c}$ multiply coarse links of direction $\mu$ in an aligned coarse plane $y_\mu=c$ by a centre element $z_k$ (or insert a coarse centre 1-cocycle). Its pullback under $Q_b$ is the fine plane twist $C_k^{f}$ at the aligned fine plane $x_\mu=Lc$ with the same centre element, because the straight-path product of coarse links around the aligned spatial cycle is exactly the fine cycle holonomy (every fine link in the block line is traversed once). Hence for every $k$ in the centre-twist group,
   \[
   \operatorname{Tr}\bigl(C_k^{c}\,T_{A'}(S)^M\bigr)
   =\operatorname{Tr}\bigl(C_k^{f}\,T_A(LS)^{LM}\bigr)
   \tag{2.1}
   \]
   whenever both sides are defined via partition functions with twist insertions, with the **same** label $k$ for every $L\ge2$. Consequently the sector-projected partition functions agree for every centre-sector label $e$ dual to $k$:
   \[
   Z_{e,S^3\times M}(A')=Z_{e,(LS)^3\times LM}(A).
   \tag{2.2}
   \]
3. **Free-energy scaling:** the limits $\lambda_1(S,A'):=\lim_{M\to\infty}Z_{S^3\times M}(A')^{1/M}$ and the normalization $X,\psi$ identities of `RG_CROSSOVER_ATTACK` Lemma 1.2 follow from (2.1)-(2.2) and remain valid. Propagation of a coarse one-box bound to fine boxes (`RG_CROSSOVER_ATTACK` Theorem 1, Lemma 1.2) uses only these identities and is unaffected.

*Proof.* (1) is Fubini/disintegration of Haar measure. (2) the aligned twist identity is the same calculation as report §2 / report §2: fine links at base $x_\mu=Lc$ are exactly the $j=0$ factor of coarse links with $y_\mu=c$; all other coarse factors are untouched, so $Q_b(C_k^{f}U)=C_k^{c}Q_b(U)$ for every $L\ge2$. Inserting the twist into (1.1) and summing over coarse configurations gives (2.1). Projecting with characters of the twist group gives (2.2). (3) take logarithms and $M\to\infty$ in (1) using the partition-function free-energy limit; no transfer operator is required. $\square$

### Theorem 2.2 (failure of the naive spatial-link transfer-spectrum identity; `COUNTEREXAMPLE` in the finite-group class)

**Claim refuted (`COUNTEREXAMPLE` to (0.1) as stated for arbitrary positive gauge-invariant actions).** There exist a 4D periodic lattice gauge theory with finite gauge group ($\mathbb Z_2$ Wilson action, any $\beta>0$) and integer $L=2$, $S=1$ such that the standard fine transfer operator $T_A(2^3)$ on gauge-invariant spatial wavefunctions is invertible on a 131072-dimensional Hilbert space, while the coarse spatial-link Hilbert space on $1^3$ has dimension $8$. Hence no operator $T_{\mathcal B_2 A}(1^3)$ on the coarse spatial-link Hilbert space can satisfy $\operatorname{spec}_{\ne0}(T_{\mathcal B_2 A}(1^3))=\operatorname{spec}_{\ne0}(T_A(2^3)^2)$ with multiplicities.

*Proof (4D rank argument).* For $\mathbb Z_2$ gauge on the fine spatial $2^3$ torus there are $V=8$ vertices, $E_s=3V=24$ spatial links, and Gauss-law constraints of rank $V-1=7$, so the gauge-invariant spatial electric-flux space has dimension $2^{24-7}=131072$. In the electric-flux (Walsh) basis the standard transfer operator is $T=DWD$ with:
- $W$ diagonal with strictly positive eigenvalues $\prod_\ell (2\cosh\beta\text{ or }2\sinh\beta)<\infty$ and $>0$ for every divergence-free electric configuration (both $2\cosh\beta,2\sinh\beta>0$ for $\beta>0$);
- $D=\prod_{p\text{ spatial}}(cI+sF_p)$ where $c=\cosh(\beta/2)>0$, $s=\sinh(\beta/2)$, and $F_p$ flips the four electric links on plaquette $p$; each factor has eigenvalues $c\pm s=e^{\pm\beta/2}>0$ and preserves the divergence-free subspace.
Thus $T_A(2^3)$ is invertible on the 131072-dimensional subspace; so is $T_{\mathcal B_2 A}$? Careful: the identity claimed concerns $T_A(2^3)^2$, also invertible with 131072 nonzero eigenvalues counted with algebraic multiplicity. By contrast the coarse spatial $1^3$ torus has three spatial links and a single vertex whose gauge group acts trivially (abelian conjugation), so its gauge-invariant spatial-link space is all functions on $\mathbb Z_2^3$, dimension $2^3=8$; any linear operator there has at most 8 nonzero eigenvalues counted with algebraic multiplicity. The partition function identity (Proposition 2.1) gives
\[
\operatorname{Tr}T_A(2^3)^{2M}\cdot 2^{V_f\cdot 2M}
=Z_{(2^3)\times 2M}(A)=Z_{(1^3)\times M}(\mathcal B_2 A)
=Z_{\text{coarse}}(M)
\tag{2.3}
\]
(where the temporal-link factor follows from standard $\mathbb Z_2$ transfer: temporal links decouple and give $2^{V M_t}$). If the right side were $\operatorname{Tr}T_{\text{coarse}}^M$ for an $8\times8$ matrix $T_{\text{coarse}}$ on the coarse spatial-link space, equality for all $M$ (Fredholm determinant) would force $\operatorname{spec}_{\ne0}(T_{\text{coarse}})$ to equal a positive scalar multiple of $\operatorname{spec}_{\ne0}(T_A(2^3)^2)$, contradicting 8 < 131072. $\square$

**Explicit exact rational 2+1D certificate (`PROVED` exact arithmetic / `COUNTEREXAMPLE` for $d=2$, which already refutes the dimension-independent lemma and exhibits the same mechanism).**
Take $2+1$D $\mathbb Z_2$ Wilson gauge on the spatial torus $2\times2$, $e^\beta=4$ ($\beta=2\log2$), and block factor $L=2$ to the coarse spatial torus $1\times1$. In the electric-flux basis:
- divergence-free configurations on $2\times2$: $E_s=8$, $V=4$, rank Gauss law $3$, dimension $2^{8-3}=32$, split into four flux sectors $e=(e_x,e_y)\in\mathbb Z_2^2$ of dimension 8 each;
- $u=e^{\beta/2}=2$ gives $c=\cosh(\beta/2)=5/4$, $s=\sinh(\beta/2)=3/4$, $2\cosh\beta=17/4$, $2\sinh\beta=15/4$; $T=DWD$ has exact rational entries, is symmetric, block-diagonal in $e$;
- exact modular rank at $p=1000003$ is 32 (all denominators are powers of 2 invertible mod $p$), hence $\det T\ne0$ over $\mathbb Q$ and $T$ is invertible on the 32-dimensional space;
- direct enumeration of all $2^{12}$ link configurations on the $2\times2\times1$ torus gives
  \[
  Z_{2\times2\times1}=\frac{288102715688449}{262144}=2^4\operatorname{Tr}T
  \tag{2.4}
  \]
  exactly (independent check of the transfer normalization and of the temporal-link factor);
- the blocked coarse partition sequence is $Z_{\text{coarse}}(M)=Z_{2\times2\times2M}(A)=2^{8M}\operatorname{Tr}T^{2M}$. Over $\mathbb F_{1000003}$ its minimal linear-recurrence order is **11** (stable with 46 and 35 terms), and the $5\times5$ Hankel determinant of $(Z_{\text{coarse}}(M))$ is $62542\ne0\pmod{1000003}$; any sequence $\operatorname{Tr}(T_0^M)$ for a $4\times4$ matrix $T_0$ (the coarse spatial $1\times1$ Hilbert space has two $\mathbb Z_2$ links, dimension 4) has linear-recurrence order $\le4$, contradiction;
- sectorwise, the four coarse flux-sector sequences have minimal recurrence orders $(5,5,5,3)$ mod $p$, and their $2\times2$ Hankel determinants are $(851736,941573,941573,164135)\ne0\pmod p$; but a scalar ($1\times1$) operator on each 1-dimensional coarse flux sector would give a geometric sequence with zero $2\times2$ Hankel determinant. Thus even sectorwise coarse spatial-link transfer identification fails.

*Why the Hankel determinants are rigorous over $\mathbb Q$.* The entries of $T$ have denominators powers of 2; all sequence values are rationals with denominators coprime to $p=1000003$. If a Hankel determinant vanished over $\mathbb Q$, its reduction mod $p$ would vanish (clear denominators, reduce). Nonvanishing mod $p$ proves nonvanishing over $\mathbb Q$; hence no order $\le4$ (respectively $\le1$ per sector) rational linear recurrence exists.

**Diagnosis.** The failure is not a centre-label mismatch (Proposition 2.1 and report/036/039 already prove same-label matching for all $L\ge2$). It is that $\mathcal B_L A$ is not Markov of order one in coarse time: $Q_b$ leaves all fine links except aligned straight-path links unconstrained, and interior fine links on coarse time boundaries couple adjacent coarse time slabs. Therefore the coarse action generated by exact pushforward requires a larger/fibre transfer operator; the spatial-link transfer operator on $S^3$ does not capture it.

### Corollary 2.3 (repair: fibre/OS operator; `PROVED` statement of what is true)

Let $A'=\mathcal B_L A$ be an exact blocked action on a coarse torus and let $\mathcal H^{\mathrm{fib}}(S)$ be the boundary/fibre Hilbert space carrying the OS/transfer operator of the blocked Gibbs measure (equivalently, choose a memory window $r\ge1$ matching the temporal interaction range of $A'$ and act on coarse configurations of $r$ consecutive spatial slices; finite dimension for finite group and finite $r$). Then $T^{\mathrm{fib}}_{A'}(S)$ is a positive trace-class transfer operator on $\mathcal H^{\mathrm{fib}}(S)$ with
\[
Z_{S^3\times M}(A')=\operatorname{Tr}\bigl(T^{\mathrm{fib}}_{A'}(S)\bigr)^M\qquad(M\ge M_0),
\tag{2.5}
\]
twisted versions with centre insertions likewise, and the Fredholm determinant gives
\[
\operatorname{spec}_{\ne0}\bigl(T^{\mathrm{fib}}_{\mathcal B_L A}(S)\bigr)_e
=\operatorname{spec}_{\ne0}\bigl(T_A(LS)^L\bigr)_e
\tag{2.6}
\]
with the same centre label $e$ for every $L\ge2$ (using Proposition 2.1 through all twists, hence all sector projections). In the explicit 2+1D $L=2$, $S=1$ example this fibre operator must have dimension at least 11 (not 4), and at least 5 in each flux sector. Consequently:
- `(RG-LIM)_s` must be stated as convergence of partition-function/twisted-partition-function traces of the exact coarse actions $A_K^{(N_0)}$ (or of the fibre/OS transfer operators), **not** as convergence of spectra of a $4$- or $8$-dimensional spatial-link transfer matrix on the coarse torus;
- the implication `(CTL)_s ⇔ (RG-LIM)_s` and physical spectral invariance `E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A)` are valid when both sides use the true (fibre/OS or partition-function-defined) coarse transfer data, by the Fredholm determinant; the equality with a coarse spatial-link transfer operator is false in general.

---

## 3. Red-team audit and scope

1. **Finite-group vs SU(2) Wilson.** The counterexample uses $\mathbb Z_2$ gauge (both 4D rank argument and 2+1D exact matrix). The general theorem `CTL_RG` Theorem 1.1 is stated for "any positive gauge-invariant action ... e.g. any continuous positive action such as Wilson"; finite-group $\mathbb Z_2$ Wilson has positive trace-class transfer operators and satisfies all stated hypotheses, so it is within the theorem's claimed scope. For actual SU(2) Wilson both fine and coarse spatial-link Hilbert spaces are infinite-dimensional, so the rank contradiction does not take this form; however the proof step $Z_{S^3\times M}(\mathcal B_L A)=\operatorname{Tr}T_{\mathcal B_L A}(S)^M$ still lacks the Markov hypothesis, so the theorem as a proof of the all-$L$ spectral equivariance is incomplete for SU(2) too and needs the fibre/OS repair. This report does **not** claim any actual 4D SU(2) Wilson falsehood or counterexample to `(CTL)_s`.
2. **Partition-function identities unaffected.** Proposition 2.1 and `RG_CROSSOVER_ATTACK` Lemma 1.2 (one-box `X`/`ψ` scaling) remain unconditional; the `(B_tun)` one-time trace criterion only uses partition functions and is not affected. The erratum is strictly about identifying the blocked power traces with a coarse **spatial-link Hilbert-space** transfer operator and the resulting spectral/gap identities (Lemma 1.3 / Theorem 1.1(1)-(2) as operator statements).
3. **No escape via redefining $T_{\mathcal B_L A}$.** One may define $T_{\mathcal B_L A}(S)$ abstractly as the operator whose power traces are $Z_{S^3\times M}(\mathcal B_L A)$; then (0.1) is tautologically true via Fredholm determinant, but such an operator is not the transfer operator on gauge-invariant spatial wavefunctions of the coarse torus (its dimension exceeds the spatial-link count, as proved in the exact 2+1D example: 11 distinct powers vs 4 states). The theorem statement and public wording must specify the enlarged/fibre space or stay at partition-function level.
4. **Sectorwise all-$L$ label audit.** Correct: aligned twist pullback $Q_b C_k^{f}(Lc)=C_k^{c}Q_b$ for all $L\ge2$ is valid; our counterexample is blind to parity (it uses even $L=2$) and arises from Markov-order/dimension, not label. Prior report/036/039 exact checks of same-label partition/twist identities stand; what fails is the step from twisted partition traces to spatial-link operator spectra.
5. **Exact arithmetic trust.** All 2+1D computations use exact `fractions.Fraction` at the rational point $e^\beta=4$; modular rank/Hankel nonvanishing at one odd prime not dividing denominators proves exact nonvanishing over $\mathbb Q$; direct enumeration over all $2^{12}$ configurations independently confirms the transfer normalization and $Z(2\times2\times1)$. The 4D rank argument is exact counting (24 links, rank-7 Gauss law, 8 coarse links) and invertibility of $W$, $D$ at any $\beta>0$.
6. **Not done / OPEN.** No computation of actual 4D SU(2) Wilson principal-box traces; no continuum `(CTL)_s` proof; no actual 4D SU(2) principal-tuning counterexample; no Lean formalization. Uniform tightness `(U)`/`(V)` taxonomy carries over from report; no new claim on 4D Wilson spectra.

---

## 4. Consumer bridge

- **C03 chief and proof/adversarial roles:** use Proposition 2.1 as the valid all-$L$, all-sector partition/twist equivariance; replace every assertion of the form "$\operatorname{spec}(T_{\mathcal B_L A}(S))= \operatorname{spec}(T_A(LS)^L)$ on the coarse spatial torus" with the fibre/OS-operator or partition-function formulation (Corollary 2.3). In particular report Attack 3's "smallest fixed coarse torus supporting the even-$L$ sector identity" must be restated: the naive coarse spatial $1^3$ (dim 8) cannot support the fine $2^3$ spectrum; the coarse object needs the fibre/boundary state (or one works directly with $Z_{\text{coarse}}(M)$ for fixed coarse torus).
- **C02/C04/C05/C06:** if any algorithm uses fixed-coarse action transfer matrices on the coarse spatial-link Hilbert space to extract `(RG-LIM)` sector traces or gaps, it must augment the state with boundary/fibre data (or use partition-function traces). One-time trace criteria `X`, `ψ`, `(B_tun)` are unaffected because they use partition functions only.
- **F1/F2/Lean/public:** do not formalize or publish the naive coarse-spatial transfer identity; formalize the partition-function/twisted identity and the fibre-operator version only. No Lean files submitted from this computation slot.

---

## 5. Ledger, reproducibility, and submission

| Item | Label | Location |
|---|---|---|
| Partition-function and twisted-sector equivariance for all $L\ge2$, same twist label $k$, `X`/`ψ` scaling | `PROVED` | Proposition 2.1; `checks.py` S1/S2 context |
| Naive coarse spatial-link transfer-spectrum identity (0.1) refuted in 4D $\mathbb Z_2$ Wilson at $L=2,S=1$ by rank 131072 vs 8 | `COUNTEREXAMPLE` (finite-group; refutes general theorem as stated) | Theorem 2.2 proof; checks S4 |
| Exact 2+1D $\mathbb Z_2$ transfer at $e^\beta=4$: dim 32, four sectors dim 8, exact rational entries, rank 32 mod 1000003, direct $2^{12}$ enumeration matches $2^4\operatorname{Tr}T$ | `PROVED` exact / certified | `checks.py` S2; `checks.log` |
| Blocked sequence BM order 11, 5×5 Hankel det 62542 nonzero mod $p$; sector orders $(5,5,5,3)$, sector 2×2 Hankel dets nonzero | `COUNTEREXAMPLE` / exact certificate | Theorem 2.2; `checks.py` S3 |
| Repair by fibre/OS transfer operator on enlarged boundary Hilbert space; min effective dimension $\ge11$ ($\ge5$ per sector) in example | `PROVED` (conditional only on standard OS/Fredholm existence for the blocked measure) | Corollary 2.3 |
| Constants audit $c,\delta,\log(1/\delta),r_{\min},r_{\rm all}(8,0)$ and escape crossings $N=12959$, $65533$ | `NUMERICAL` exact/specified | `checks.py` S1 |
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` | **`OPEN`** | unchanged |

**Reproduce.** From this directory: `python3 checks.py > checks.log` (pure Python 3 stdlib; deterministic; reads no files). `checks.log`: **17 PASS / 0 FAIL**, `ALL CHECKS PASSED`. Noise/scratch exploration scripts (`explore_*.py`, `search_pte.py`) are non-deliverable and not required.

**Credit.** Internal lineage: report `CTL_RG` (block-spin equivariance and its odd-$L$ convention), report/036/037/039 (all-$L$ sectorwise correction, finite-sampling/rank-$K$/tightness taxonomy, exact 2D/2+1D checks), report (sector-splitting algebra and finite-group conventions), report `RG_CROSSOVER_ATTACK` (partition-function scaling lemmas), report `CTL_LIMIT` and report `CTL_TOYS` (2D/2+1D testbeds). No external source was used as a mathematical input; no unlicensed material was copied. Public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme principal`; `submission.log` records the inbox path.

**Final status labels.** Proposition 2.1 and Corollary 2.3 (partition/twist/fibre statements): `PROVED`; Theorem 2.2: `COUNTEREXAMPLE` for the general finite-group positive-action transfer-spectrum claim (`ERRATUM` to `CTL_RG` Theorem 1.1(1)-(2) as literally stated), not actual 4D SU(2) Wilson; exact computations: `PROVED` exact rational/modular certificates; actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
