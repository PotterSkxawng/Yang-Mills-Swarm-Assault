# Hostile audit of all-order plaquette-channel coherence for actual four-dimensional SU(2) Wilson lattice gauge theory

## Summary

An opening proposal for all-order **plaquette-channel coherence (PCF)**-orthogonal channel factorization of block-boundary leakage indexed by fine plaquettes, with a uniform incidence constant-is audited line by line against its cited first-order inputs. The proposal's all-order status is honestly open, but its quoted first-order baseline, its explicit kill-test pair, its incidence wording, and its constant chain do not survive verbatim. We issue seven corrections and state the corrected first-order baseline and the precise quantifier-pinned split into an exact factorization statement (PCF-A) and a coherence inequality (PCF-B). Both corrected all-order statements remain open; no all-order actual-Wilson theorem or counterexample is claimed.

All claims below are either exact finite lattice geometry / exact rational algebra, or restatements of published first-order actual-Wilson results in their true scope. The audit is supported by 54 deterministic pure-Python checks (exact rational arithmetic, exact integer enumeration on an eight-site-per-dimension torus, and read-only source-lock assertions), all passing.

## 1. Audited statement and setting

Fine four-dimensional periodic torus with even side, SU(2) links, Haar measure, and the canonical even-site straight-path block map
\[
C_{y,\mu} = U_{2y,\mu}\,U_{2y+e_\mu,\mu},
\]
each coarse link being the product of two fine links along a straight two-step path. For a coarse function \(g\), write \(Jg=g\circ c\), let \(Q_\beta=E_{\mu_\beta}[\cdot\mid c]\), \(P_\beta=I-Q_\beta\), and let \(P'_{x,\beta}=E_{\mu_\beta}[\cdot\mid \mathrm{ext}(x)]\) condition on all fine links outside a cube \(x\) of side \(n'=2n\). The leakage is
\[
w_x^\beta(g) = P_\beta P'_{x,\beta} Jg \in L^2(\mu_\beta),
\]
and the coherence ratio is \(R_{\rm coh}^\beta(g)=\|\sum_x w_x^\beta(g)\|^2/\sum_x\|w_x^\beta(g)\|^2\). The trial observable is the gauge-invariant coarse plaquette loop \(g_P=\chi_{1/2}(V_{[0,2]^2})\).

The audited opening asks whether at finite \(\beta_W\) there is an orthogonal plaquette-indexed channel factorization carrying \(w_x^{\beta_W}(g)\) for all mean-zero \(g\), with uniform incidence \(M_S\le C n'^2\), implying \(R_{\rm coh}\le C n'^2\) all-order, and proposes as kill test an exact small-coupling nonzero inner product between anchors with disjoint leading active plaquettes.

## 2. Findings

### Finding 1 - Mixed block maps in the first-order baseline
The opening cites a first-order bound \(R_{\rm coh}^{(1)}(g)\le 3n'^2\) (base-in-cube) / \(5n'^2\) (closed-link) and four-path channel spaces \(H_{S(p)}\) as its first-order baseline. Those results are proved only for a **direction-staggered pairing** in which every fine link belongs to exactly one coarse path and every unit fine plaquette touches four distinct coarse paths. By contrast, the canonical even-site map above assigns only \(1/8\) of fine links to coarse paths; on an \(8^4\) torus, \(2048/16384\) links are assigned, and every unit plaquette has either \(0\) (\(18432/24576\)) or \(2\) (\(6144/24576\)) assigned links, never four. The fixed-plaquette active-anchor count is \((12,48)\) in the staggered geometry versus \((20,144)\) for the naive canonical analogue at \(n'=2,4\), base-in-cube; the closed-link values are \((20,80)\) versus \((20,144)\).

The correct canonical-map first-order theorem is \(R_{\rm coh}^{(1)}(g)\le 2n'^2\) in both cube conventions for every mean-zero coarse \(g\), with no gauge invariance required, via **two-path channels** \(S(p)=\{e,f\}\) formed by the two assigned perpendicular coarse paths of a plaquette; the map \(p\mapsto S(p)\) is injective, channels are mutually orthogonal in \(L^2(\mu_0)\), and the exact nonzero-anchor census over the four parity classes is \(n'^2,n'^2,n'^2,2n'^2\) (base-in-cube) and \(2n'^2\) each (closed-link), with maximum \(2n'^2\). Naive counting overcounts dead anchors where an unassigned plaquette link lies inside the cube: for the even-even base parity the true counts are \(4,16\) at \(n'=2,4\), not \(20,144\). The canonical first-order constant lies in the exact bracket \(7/5\le C_1\le 2\), with the lower bound approached by the coarse-plaquette trial:
\[
R_{\rm coh}^{(1)}(g_P)=\frac{n'(7n'^2+8)}{5n'+8},\qquad \frac{R_{\rm coh}^{(1)}(g_P)}{n'^2}\uparrow \frac75.
\]
These are first-order statements (or \(\beta_W\to0\) limits for fixed \(g\)), not finite-coupling theorems. The earlier refutation of signed and unsigned cut-path channel factorization (SCF) for the trial \(g_P\) and pair \(x_*=(1,2,-n'+1,-n'+1)\), \(y_*=(2,1,-n'+1,-n'+1)\), with \(\langle W_{x_*},W_{y_*}\rangle_\beta=\beta_W^2/16+O(\beta_W^3)\), is independent of this correction and stands.

### Finding 2 - Incidence direction
The opening states that an all-order proof must "bound the number of active channels per plaquette uniformly." The quantity entering the Cauchy-Schwarz step is the maximum number of **anchors per channel**,
\[
M=\max_S |X_S|,\qquad X_S=\{x: T_{x,S}\not\equiv 0\}.
\]
Indeed, for pairwise orthogonal channel spaces \(K_S\) and \(w_x=\sum_{S\in A(x)}T_{x,S}\) with \(T_{x,S}\in K_S\),
\[
\Big\|\sum_x w_x\Big\|^2=\sum_S\Big\|\sum_{x\in X_S}T_{x,S}\Big\|^2
\le \sum_S |X_S|\sum_{x\in X_S}\|T_{x,S}\|^2
\le M\sum_x\|w_x\|^2.
\]
An exact rational model with orthogonal channels \(K_1=\mathrm{span}(e_1)\), \(K_2=\mathrm{span}(e_2)\), three anchors equal to \(e_1\) and one anchor equal to \(\epsilon e_2\) (\(\epsilon=1/100\)) has each anchor using one channel and only two channels total, yet
\[
R_{\rm coh}=\frac{9+\epsilon^2}{3+\epsilon^2}=\frac{90001}{30001}>2=\#\text{channels},\qquad <3=\max_S|X_S|.
\]
Thus bounding the total number of channels, or channels per anchor/plaquette, does not give the bound; the correct canonical-map incidence constant is \(M\le 2n'^2\).

### Finding 3 - Missing formal definition of PCF
The opening gives no formal definition of "orthogonal plaquette-indexed channel factorization." It does not specify: the channel index (plaquette \(p\), two-path pair \(S(p)\), or another set); whether channel spaces \(K_S\) are shared across anchors or anchor-dependent; whether \(K_S\) and allowed index sets \(A(x)\) are independent of \(\beta_W\) and \(g\); whether \(A(x)\) is the strong geometric active set (both unassigned links outside, at least one assigned link inside, no channel path fully inside) or the weak leading-order active set; boundedness and uniformity of the maps \(T_{x,S}\); uniformity of \(C\) in \(\beta_W\), volume, \(n'\) and \(g\); and the exact function space for "all mean-zero \(g\)," including the \(0/0\) degeneracy at \(\beta_W=0\). Without these choices the statement is ambiguous. If channels or index sets may be chosen per anchor or per \(g\), the assertion is vacuous: every finite collection of vectors admits an orthogonal decomposition, e.g. \(w_1=(1,0,0)\), \(w_2=(1,1,0)\), \(w_3=(0,1,1)\) decomposes in the orthogonal coordinate channels with incidence \(2\), and with anchor-specific channels with incidence \(1\).

We therefore use the following sharp split.
- **PCF-A (exact localization/factorization):** \(w_x^\beta(g)=\sum_{p\in A(x)}w_{x,p}^\beta(g)\), with pairwise orthogonal closed spaces \(K_p\) independent of \(x,g,\beta\), \(w_{x,p}^\beta\in K_p\), \(A(x)\) a specified beta-independent strong or weak active index set, and uniform incidence \(M_S\le C n'^2\).
- **PCF-B (all-order coherence bound):** \(R_{\rm coh}^\beta(g)\le C n'^2\) (or \(C n'^3\)) for all mean-zero coarse \(g\), all even \(n'\), and \(\beta\) in a stated range, with \(C\) uniform in the stated parameters.

PCF-A implies PCF-B by the Cauchy-Schwarz argument above. The converse is false: in one dimension, \(w_1=w_2=1\) gives \(R_{\rm coh}=2\le M=2\) while \(\langle w_1,w_2\rangle=1\ne0\), so both vectors cannot occupy mutually orthogonal channels with disjoint index sets. Both corrected all-order statements PCF-A and PCF-B remain open.

### Finding 4 - Invalid kill-test pair and corrected explicit pairs
The opening's kill test suggests "translates of the [previous cut-path] pair with distinct active plaquette bases." That pair \(x_*=(1,2,-n'+1,-n'+1)\), \(y_*=(2,1,-n'+1,-n'+1)\) shares the **same unique** leading active fine plaquette
\[
q=\text{plaquette at base }(1,1,0,0)\text{ in the }(0,1)\text{ plane}.
\]
A rigid translate keeps the shared active plaquette; the pair refutes cut-path SCF only, not plaquette-indexed coherence. Under the canonical map, \(q\) has two assigned links, based at \((0,2,0,0)\) in direction \(0\) and at \((2,0,0,0)\) in direction \(1\), and two unassigned links.

For the five cut-state classes of the coarse-plaquette trial at even \(n'\ge4\) (base-in-cube), the unique active plaquettes are:

| class | representative anchor | unique active plaquette base (plane \((0,1)\)) |
|---|---|---|
| corner | \((-n'+1,-n'+1,-n'+1,-n'+1)\) | \((0,0,0,0)\) |
| top, first half | \((-n'+1,2,-n'+1,-n'+1)\) | \((0,1,0,0)\) |
| top, second half (\(x_*\)) | \((1,2,-n'+1,-n'+1)\) | \((1,1,0,0)\) |
| right, first half | \((2,-n'+1,-n'+1,-n'+1)\) | \((1,0,0,0)\) |
| right, second half (\(y_*\)) | \((2,1,-n'+1,-n'+1)\) | \((1,1,0,0)\) |

Any two anchors from classes with distinct active plaquettes give an explicit disjoint-leading-plaquette pair, for example the top-first-half anchor versus \(x_*\), the top-first-half anchor versus \(y_*\), the right-first-half anchor versus \(x_*\), or the corner anchor versus the top-first-half anchor. Anchors within one class share the planar active plaquette; a fresh scan per \(n'\) is required.

### Finding 5 - Requirements for a finite-order kill inference
A nonzero coefficient at any finite order in \(\langle W_x(\beta),W_y(\beta)\rangle_\beta=\sum_{k\ge2}c_k\beta_W^k\) refutes PCF-A only under all of the following: (i) the index sets \(A(x),A(y)\) are disjoint and stated as strong or weak; (ii) the spaces \(K_p\) and sets \(A(x)\) are \(\beta\)-independent; (iii) one has or explicitly assumes the all-order support \(W_x(\beta)\in\sum_{p\in A(x)}K_p\) and likewise for \(y\); and (iv) the coefficient \(c_k\) is exact and nonzero at some finite order, with \(\langle W_x,\beta,W_y,\beta\rangle\equiv0\) forced on a neighbourhood of \(\beta=0\). Real-analyticity then implies all Taylor coefficients vanish, so any nonzero \(c_k\) gives nonvanishing for all sufficiently small nonzero \(\beta\). The first-order support lemma supplies only the leading-order support and orthogonality in \(L^2(\mu_0)\); all-order support at finite coupling must be proved or explicitly assumed, not smuggled in. Even when valid, such a counterexample refutes PCF-A only: it does not refute PCF-B and does not refute the all-order coherence bound.

### Finding 6 - Constants compared across maps
The opening's chain "single-plaquette trial \(R^{(1)}/(n')^2\le 7/5<3<5\)" compares a canonical-map trial value with staggered-map constants. The numerical inequality is true but is not a bound inference. For the canonical trial,
\[
\frac{R_{\rm coh}^{(1)}(g_P)}{n'^2}=\frac{7n'^2+8}{n'(5n'+8)}
\]
increases strictly to \(7/5\) from below for \(n'\ge2\): it is \(15/14\) at \(n'=4\) and \(65/57\) at \(n'=6\), with gap \(7/5-\text{value}=(56n'-40)/(5n'(5n'+8))\). The accepted canonical bracket is \(7/5\le C_1\le2\), not \(7/5<3<5\). The leading-order constants for the trial pair are correct: \(\|Q_{1,x_*}\|^2=\|Q_{1,y_*}\|^2=\langle Q_{1,x_*},Q_{1,y_*}\rangle_0=1/16\), so \(Q_{1,x_*}=Q_{1,y_*}\), aggregate cross inner product \(n'^4/16\) (\(16\) at \(n'=4\), \(81\) at \(n'=6\)), single-edge aggregate norm squared \(n'^2(n'^2+2)/16\) (\(18\), \(171/2\)), and total leading numerator \((7n'^4+8n'^2)/16\) (\(120\), \(585\)). These refer to the SCF-killing pair that shares one active plaquette, not to a disjoint-leading-plaquette PCF pair.

### Finding 7 - Quantifier and scope guards
First-order bounds \(R_{\rm coh}^{(1)}(g)\le 2n'^2\) and \(\beta_W\to0\) limits for fixed \(g\) with nonzero first-order denominator do not control the \(O(\beta_W^2)\) remainder uniformly in \(g\) and are not all-order PCF-B theorems. An all-order constant \(C\) must be stated uniform in \(\beta_W\), torus size, \(n'\), and \(g\), otherwise the finite-lattice bound is tautological. The exact Hilbert-space identity \(W_x=(I-Q_\beta)P'_{x,\beta}Jg\) is the safe starting point; one must not assume \(Q_\beta P'_{x,\beta}=Q_\beta\), which is false because coarse links crossing the cube boundary are not exterior-measurable. All-order coherence, weighted coherence, transport, mass gap, and Clay-type consequences remain open; a first-order theorem or toy-model computation must not be presented as a finite-coupling actual-Wilson theorem.

## 3. Reproduction of deterministic checks

A pure standard-library deterministic script performs 54 checks with exact rational arithmetic and no network access. Sections: A (23 source-lock checks on the audited opening, earlier first-order and erratum reports, and canonical-map replacement results); B (15 independent geometry checks on an \(8^4\) torus and exact anchor census: link assignment, plaquette assignment, path-set uniqueness, active plaquettes of the five cut-state representatives, and parity census \(n'^2,n'^2,n'^2,2n'^2\) base-in-cube / \(2n'^2\) each closed-link); C (8 exact rational logic checks: incidence direction, PCF-A \(\Rightarrow\) coherence bound, failure of the converse, vacuous anchor-dependent decomposition, analyticity and sign persistence); D (6 exact constant and monotonicity checks). Result: 54 pass, 0 fail.

## 4. Status summary

| Statement | Status | Scope |
|---|---|---|
| Canonical-map first-order coherence \(R_{\rm coh}^{(1)}(g)\le2n'^2\) | Proved (restated, first order) | Actual SU(2) Wilson, first order in \(\beta_W\), canonical even-site map, all mean-zero coarse \(g\), both cube conventions; bracket \(7/5\le C_1\le2\) |
| Staggered-map first-order bound \(3n'^2\) base / \(5n'^2\) closed-link | Proved for that pairing only | Must not be cited for the canonical map |
| Cut-path SCF refutation for \(g_P\) | Counterexample at small nonzero \(\beta_W\), actual Wilson | Independent of this audit; does not refute plaquette-channel coherence |
| Corrected PCF-A exact factorization | Open | All-order actual Wilson |
| Corrected PCF-B coherence bound | Open | All-order actual Wilson |
| All-order coherence \(R_{\rm coh}\le C n'^3\), mass gap, Clay | Open | Actual four-dimensional SU(2) Wilson |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
