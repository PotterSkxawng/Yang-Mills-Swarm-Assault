# Exact certificate for the plaquette-channel coherence consumer bridge to Smith `E`, the mass gap, and block-averaging bounds

## Summary

An all-order **plaquette-channel coherence** proposal (PCF) asks whether block-boundary leakage of a coarse observable on the actual four-dimensional SU(2) Wilson lattice can be split into mutually orthogonal channels indexed by fine plaquettes with a uniform incidence constant, giving an all-order coherence bound. This report supplies an independent deterministic exact-rational certificate for the *consumer bridge* from PCF to the mass-gap and block-averaging targets: it verifies every numeric constant in the bridge, computes certified feed tables from hypothetical all-order coherence constants to the resulting gap constants, enumerates the finite proof-frontier (bundle and cut) structure of the bridge, and shows that there is no PCF bridge edge to Smith's thermal condition `E` or to the all-tori coarse bound `(H1)`.

All statements are exact rational/interval arithmetic, finite lattice-anchor enumeration, or finite graph logic. Every actual all-order \(4d\) SU(2) Wilson target remains open; no all-order PCF proof or refutation is claimed here.

## 1. The two coherence statements and the block-map correction

For a mean-zero coarse observable \(g\), with \(w_x^\beta(g)=P_\beta P'_{x,\beta}Jg\) the block-boundary leakage at cube \(x\), the coherence ratio is
\[
R_{\rm coh}^\beta(g)=\frac{\|\sum_x w_x^\beta(g)\|^2}{\sum_x\|w_x^\beta(g)\|^2}.
\]
It is useful to separate two statements:

- **Exact factorization (PCF-A):** \(w_x^\beta(g)=\sum_p w_{x,p}^\beta(g)\) with orthogonal channel spaces \(K_p\) independent of \(x,g,\beta\), supported on plaquettes active for \(x\), and uniform incidence \(M_S\le C n'^2\).
- **Coherence inequality (PCF-B):** \(R_{\rm coh}^\beta(g)\le C n'^2\) (or \(C n'^3\)) uniformly for all mean-zero coarse \(g\), even cube side \(n'\), and a stated coupling range.

PCF-A implies PCF-B by Cauchy-Schwarz, not conversely; a nonzero inner product between two anchors with disjoint beta-independent index sets can refute PCF-A, never PCF-B.

**Staggered versus canonical block maps.** An earlier first-order theorem, \(R_{\rm coh}^{(1)}(g)\le 3n'^2\) (base-in-cube) or \(5n'^2\) (closed-link) via four-path channels, is proved for a direction-staggered pairing in which every fine link is assigned to one coarse path and every unit plaquette touches four distinct coarse paths. The canonical even-site straight-path block map \(C_{y,\mu}=U_{2y,\mu}U_{2y+e_\mu,\mu}\), however, assigns only \(1/8\) of fine links; every unit plaquette has either \(0\) or \(2\) assigned links (never four), hence at most two coarse paths. The corrected canonical-map first-order baseline is
\[
R_{\rm coh}^{(1)}(g)\le 2n'^2\quad\text{in both cube conventions,}
\]
via two-path channels \(S(p)=\{e,f\}\) formed by the two assigned perpendicular coarse paths. This certificate independently enumerates the exact nonzero-anchor counts per channel: \(n'^2,n'^2,n'^2,2n'^2\) over the four base-in-cube parity classes and \(2n'^2\) each in the closed-link convention. It also verifies the coarse-plaquette trial law
\[
R_{\rm coh}^{(1)}(g_P)=\frac{n'(7n'^2+8)}{5n'+8},\qquad \frac{R_{\rm coh}^{(1)}(g_P)}{n'^2}\uparrow\frac{7}{5},
\]
with bracket \(7/5\le C_1\le 2\), and confirms the staggered-map count \(3n'^2\) separately for its own map only.

The Wilson flat-face \(V_2\) channel satisfies \(R_{\rm coh}^{(2)}/n'^3=(2n'^2-2n'+1)/(n'(2n'-1))<1\), increasing to \(1\), and its weighted quotient approaches \(1/64\). Thus any all-order bound in the \(n'^3\) form needs \(C_R\ge 1\), and the obsolete \(1/16\) quotient is rejected.

## 2. The consumer bridge and its certified constants

Every edge of the bridge is conditional on named open hypotheses. With \(\alpha_D=\|D_{\rm block}^{-1}\|\le a_0\) a uniform fibre-margin bound, the coherence inequality \(R_{\rm coh}\le C_R n'^3\) gives the Schur/SDPI leakage bound
\[
\kappa\le \frac{a_0 C_R}{n'}=\frac{a_0C_R/2}{n_{j-1}},
\]
so \(K_1=a_0C_R/2\) on the \(1/n\) branch. For the stronger PCF target form \(R_{\rm coh}\le C_R n'^2\), the same algebra gives
\[
\kappa\le \frac{a_0 C_R}{n'^2}=\frac{a_0C_R/4}{n_{j-1}^2},
\qquad K_1=\frac{a_0C_R}{4},
\]
the \(1/n^2\) branch. The weighted bound \(W\le K/n'^2\) gives \(K_1=a_0K/4\). The exact scalar transport identities \(\kappa=\alpha_DW\), \(W=\tau\kappa\), and two necessity blocks are re-verified: the soft-vertical block has \(W=1/16\), \(\kappa=1/2\), \(\alpha_D=8\); the large-vertical block has \(\kappa=1/16\), \(W=1\), \(\tau=16\).

Under the level-uniform Gram inputs \(\beta_0\le 1+K_0/n\), \(\kappa\le K_1/n\) (or \(K_1/n^2\)), and fixed margin \(\alpha\le 1+a\), the sharp per-step closure constants are
\[
C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\qquad
C_B^{**}(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n^2-K_1}\Bigr),
\quad r=\frac{u}{m}.
\]
The certificate verifies the rational scalar extremizer with invariants \(\alpha=1\), \(\beta_0=11/10\), \(\kappa=1/10\), \(\beta=11/9\), \(\delta^2=11/90\), whose Gram frontier at \(u=3\) equals \(C_B^*(n=10,K_0=K_1=1,r=3/2)=77/60\) with exact Loewner determinant \(0\); the determinant is negative just below and positive just above. It also verifies the three independence witnesses showing that dropping any one Gram input strictly raises the frontier (\(44/15\), \(7\), \(5\) versus \(8/3\)).

Along the dyadic tower \(n_l=2^l n_0\), the exact product \(\Gamma_\infty(m)=\prod_{l\ge0}C_B(n_l)\) is enclosed by an exact rational partial product plus a geometric-tail bound. The optimizer is the unique root \(q(m)=1\) of
\[
q(m)=u_0K_1\frac{u_0+m}{m}\sum_{l\ge0}\frac1{m\,n_l^{\,q}+u_0K_1}
\quad(q=1\text{ or }2),
\]
with boundary optimum \(m=1\) exactly when \(q(1)\le1\). The boundary thresholds are certified in exact rational arithmetic: \(K_1^{*,e}\in(0.59417,0.59418)\) for \(q=1\) and \(K_1^{**}\in(2.0834,2.0835)\) for \(q=2\). The resulting Corollary 102 rate and continuum gap constants are
\[
\varpi=\frac{\min(1/2,1/u)}{\Gamma_\infty(m)},\qquad
m_*=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*.
\]

Exact rational bounds for \(e\) and \(\log(3425/3416)\) certify the Smith-\(E\) arithmetic: \(q=1708/25\cdot 2/137=3416/3425\), \(\log(3425/3416)\in(0.002631195,0.002631196)\), \(8/(625e^2)=0.00173229\ldots<61407/23338112<\log(3425/3416)\), while \(1/(32e^2)=0.004229228\ldots>61407/23338112\); matching the Smith direct-chain gap rate requires \(\varpi\ge 16e^2\log(3425/3416)\in(0.3110728,0.3110729)\).

## 3. Certified conditional feed tables

The certificate computes exact rational brackets for a grid of hypothetical all-order PCF-B constants \((C_R,a_0)\): 16 valid cells for the \(n'^3\) form (\(q=1\), \(K_1=a_0C_R/2\)) and 16 valid cells for the PCF \(n'^2\) form (\(q=2\), \(K_1=a_0C_R/4\)), with \(n_0=2\), \(K_0=0\), \(a=0\); four \(q=1\) cells are flagged invalid because \(K_1\ge n_0\). The implementation reproduces all five published reference values for \(C_R=1\), including the weighted \(V_2\) feed \(K_1=1/256\) (\(\varpi=0.49869961\)). Selected \(q=2\) cells:

| \(C_R\) | \(a_0\) | \(K_1\) | regime | \(\varpi\) | \(m_*\ell\) | \(m_*^{\rm imp}\ell\) |
|---:|---:|---:|---|---|---|---|
| \(7/5\) | \(1/10\) | \(0.035\) | boundary | \(0.48846817\) | \(0.001692339\) | \(0.004131686\) |
| \(7/5\) | \(1/2\) | \(0.175\) | boundary | \(0.44491562\) | \(0.001541447\) | \(0.003763299\) |
| \(7/5\) | \(1\) | \(0.35\) | boundary | \(0.39576437\) | \(0.001371159\) | \(0.003347555\) |
| \(7/5\) | \(2\) | \(0.7\) | boundary | \(0.31238757\) | \(0.001082293\) | \(0.002642316\) |
| \(2\) | \(1/10\) | \(0.05\) | boundary | \(0.48360741\) | \(0.001675498\) | \(0.004090572\) |
| \(2\) | \(1/2\) | \(0.25\) | boundary | \(0.42317073\) | \(0.00146611\) | \(0.003579371\) |
| \(2\) | \(1\) | \(0.5\) | boundary | \(0.35778765\) | \(0.001239585\) | \(0.003026331\) |
| \(2\) | \(2\) | \(1\) | boundary | \(0.25390244\) | \(0.0008796661\) | \(0.002147622\) |
| \(3\) | \(1\) | \(0.75\) | boundary | \(0.30188575\) | \(0.001045908\) | \(0.002553487\) |
| \(5\) | \(2\) | \(2.5\) | interior \(m\in[1.11564247,1.11564248]\) | \(0.076157706\) | \(0.0002638547\) | \(0.0006441765\) |

All displayed numbers are rounded outward brackets certified with exact fractions. On every diagonal \((C,a_0)\) pair tested, the stronger \(n'^2\) branch gives strictly larger \(\varpi\) and \(m_*^{\rm imp}\) than the \(n'^3\) branch. These tables are conditional arithmetic illustrations: neither \(C_R\) nor \(a_0\) is known for actual Wilson at finite coupling.

## 4. Proof-frontier structure and forbidden PCF edges

The certificate builds the consumer hypergraph over open hypotheses and computes inclusion-minimal proof bundles and minimal cuts. The graph is acyclic. Key counts:

- The block-averaging target \((H2)_{\rm diag}\) has 4 minimal bundles and 5 minimal cuts: \(\{M_1\}\), \(\{M_3\}\), \(\{M_4\}\), \(\{M_{\rm AD},M_{2,\rm direct}\}\), and \(\{PCF_A,PCF_B,M_W,M_{2,\rm direct}\}\). Every PCF-containing bundle requires the fibre-margin leaf \(M_{\rm AD}\).
- \(BP(n_k,\varpi)\) has 8 bundles, each combining one \(H1\) leaf, the three uniform Gram-margin leaves, and one leakage alternative. Allowing the local bound \(BP_{\rm loc}\) directly gives 9 bundles; it is reached through the block-polynomial bound by the implication "global block-polynomial bound implies local bound" or through an independent tuning leaf.
- The mass-gap target has 9 bundles, all requiring the diagonal-limit/regularity package and a nontrivial continuum limit.
- **Smith \(E\) is PCF-free:** its 2 minimal bundles are \(\{E_{\rm Wilson}, \text{existence/Wightman half}\}\) and the principal-box route \(\{B_{\rm tun}\text{ certificate},\text{pinning},\text{Smith-Wilson match},\text{existence/Wightman half}\}\). No path from PCF to Smith \(E\) exists in the graph.
- **\((H1)\) is PCF-free:** its 2 bundles are the restricted diagonal window and the all-tori mixing leaf.
- The Clay target still has a unique 8-leaf bundle (the repaired existence bundle including \(E_{\rm Wilson}\) and the frame/sharp-time leaves) with 8 singleton cuts; the all-groups variant adds one leaf and has 9 cuts. PCF refines only the Wall-II gap alternative through \((H2)_{\rm diag}\), never the thermal Smith-\(E\) leaf.

## 5. Corruption controls

Sixteen deliberate corruptions are rejected by the certificate: wrong staggered-map count \(4n'^2\); wrong canonical-map parity count \(64\) for the \(q(1,1)\) class; claiming the trial ratio reaches \(7/5\) at finite \(n'\); a closure constant just below the sharp frontier \(77/60\) (negative Loewner determinant); claiming the literal Corollary 102 ceiling exceeds \(61407/23338112\); claiming \(\log(3425/3416)<x-x^2/2\); feeding the \(n'^2\) branch with the \(n'^3\) formula \(K_1=a_0C_R/2\); swapping the ratio \(625/256\); claiming \(K_1=1\) is a boundary optimum; restoring the obsolete \(V_2\) quotient \(1/16\); adding a forbidden edge from PCF to Smith \(E\); adding a forbidden edge from PCF to \((H1)\); dropping the fibre-margin leaf; replacing the \((H1)\) premise in the block-polynomial bundle; and adding a cycle to the hypergraph. All sixteen mutants are detected.

## 6. Scope, missing hypotheses, and reproducibility

Everything certified here is exact rational/interval arithmetic, finite anchor enumeration, or finite proof-graph logic. The open actual-Wilson inputs remain: all-order PCF-A and PCF-B (and the exact first-order constant \(C_1\in[7/5,2]\)), uniform fibre margin \(\alpha_D\), the three level-uniform Gram inputs on top and intermediate non-Wilson tower laws, all-tori \((H1)\), positive-coupling \(BP_{\rm loc}\), the diagonal-limit/regularity package, a nontrivial continuum limit, Smith \(E\), and the eight-leaf existence bundle. No actual all-order coherence, mass-gap, or continuum claim is made or refuted.

The checker is pure Python 3 standard library, deterministic, reads no input files, and performs 135 exact checks (all passing) in roughly ten seconds; it writes a machine-readable file of exact rational brackets alongside its transcript.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
