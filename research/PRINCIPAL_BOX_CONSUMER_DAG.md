# Principal-box limit: consumer-ready theorem package, non-circularity DAG, and arithmetic-progression tightness criterion

**Campaign:** report C03 - Principal-box limit: `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`
**Role:** Bridge/Consumer 2 (B2)

**Verdict in one paragraph.** The finite-`N` principal-box dictionary, the exact transfer/spectral equivariance under straight-path blocking for every block factor `L≥2`, and the conditional implications to the canonical finite-volume Hamiltonian and to the finite-`N` trace core `(B_tun) ⇔ Smith E` are consistent and acyclic. No implication from any existence/UV/OPE/Lean consumer back into `(CTL)_s` or `(P)_s` exists or is needed. The new analytic result is a sharp Blaschke/Montel determination theorem: convergence of the sector traces at all positive integer multiples of one fixed coarse time plus uniform exponential tightness `(U)` already forces full all-`t` `(CTL)_s`; without `(U)` an exact rational positive-spectrum family has convergence at all integer times (and `(B_tun)` at box `s=1`) while failing `(CTL)_s` for every `s>0`. A zero-energy excited atom surviving under `(CTL)_s` forces `X_cont(s)≥log 2>1/8192`. Actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s` remain `OPEN`; no actual-Wilson principal-tuning counterexample is constructed.

---

## 1. Exact finite-`N` principal-box dictionary

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial lattice torus side `2T_N`, and tuned `β_N` (the finite-`N` identities hold for every `β_N>0`). Let `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T‖` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions, with centre decomposition `⊕_{e∈Z_2^3}` and excited sector levels `E_{e,j}^{(N,s)}` (`j≥j_e`, `j_0=1`, `j_e=0` for `e≠0`). Put
\[
H_{N,s}:=-N\log R_{N,s}\ge0,\qquad
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),
\]
\[
\theta_N(t):=\sum_e L_{e,N}^{(s)}(t),\qquad
X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\!\bigl(1+\theta_N(s_N)\bigr).
\tag{1.1}
\]
These are exact finite-`N` identities (`PROVED` finite algebra; quoted from `CONTINUUM_HAM`, `RENORMALIZED_SPECTRUM`).

**Definitions (all `OPEN` for actual 4D SU(2) Wilson along the principal tuning).**
- `(CTL)_s`: for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)` converges in `[0,∞)`.
- `(P)_s`: ordered finite spectral convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for every `e,j`, no escaping weight.
- `(FV-LIM)(ℓ)`: sector-resolved convergence of all renormalized finite-volume traces on physical torus shape `ℓ` and every `t>0` to a discrete-spectrum finite-volume Hamiltonian with compact resolvent and trace-class Gibbs semigroup. At cubic shape `ℓ=(2s,2s,2s)`, `(FV-LIM)(ℓ)` is literally `(CTL)_s` with `Z_{e,N}=\delta_{e,0}+L_{e,N}` (`PROVED`; `report` Result 1).
- `(RG-LIM)_s`: along `N_K=L^K N_0`, fixed coarse spacing `1/N_0`, the exact coarse actions `A_K^{(N_0)}=\mathcal B_L^K A_{W,\beta_{N_K}}` have convergent fixed-coarse traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` for all `e,t>0`.
- `(B_tun)`: `∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c`, with `c=1/8192=2^{-13}=1.220703125×10^{-4}`.

---

## 2. Consumer-ready theorem package

### C1. Laplace reconstruction, canonical `H^{(s)}`, compactness, and bottom gap - `PROVED` (conditional on `(CTL)_s` only)

Assume `(CTL)_s`. Then:
1. For each `e`, there is a unique purely atomic locally finite counting measure `ν_e=Σ_j δ_{E_{e,j}^{(\infty,s)}}` with finite positive integer multiplicities, no finite accumulation point, `E_{e,j}^{(\infty,s)}→+∞`, and
   \[
   L_{e,\infty}^{(s)}(t)=\sum_j e^{-tE_{e,j}^{(\infty,s)}}\quad(t>0),\qquad
   E_{e,j}^{(N,s)}\to E_{e,j}^{(\infty,s)}\in[0,\infty]\quad(\forall j).
   \]
2. The canonical diagonal Hamiltonian `H^{(s)}` on `⊕_e ℓ^2` with those eigenvalues exists. `(P)_s` holds iff every sector limit has infinitely many atoms; under `(CTL)_s ∧ (P)_s`, `H^{(s)}` has compact resolvent on every sector and trace-class Gibbs semigroup, and `(FV-LIM)_s ⇔ (CTL)_s ∧ (P)_s`.
3. **Bottom-gap / zero-mode lemma.** Define `γ_s:=inf{E_{e,j}^{(\infty,s)}>0}` over all finite surviving atoms (inf over empty set `=+∞`). Then `γ_s>0` (or `+∞`), and `∃N_0 ∀N≥N_0`: every excited level `E_{e,j}^{(N,s)}≥γ_s/2` (with the obvious meaning if `γ_s=∞`: `min_{e,j}E_{e,j}^{(N,s)}→+∞` on each fixed level truncation). If any excited zero-energy atom survives (i.e. `E_{e,j}^{(\infty,s)}=0` for some excited `(e,j)`), then with `M_0` the integer multiplicity of zero-energy excited atoms,
   \[
   X_{\rm cont}(s):=\log(1+\theta_\infty(s))\ge\log(1+M_0)\ge\log 2>\frac1{8192}=c.
   \tag{2.1}
   \]
   Hence a box passing the strict `(B_tun)` trace margin cannot have a surviving zero-energy excited atom.

*Proof.* Items 1-2 are `CONTINUUM_HAM` Thm 2.1-2.2/Rmk 2.2a and `report` Thm 3.1. For (3): each `ν_e` has no finite accumulation point; over finitely many sectors, the set of strictly positive atoms has a positive minimum (or is empty), and extended-real ordered convergence gives `E_{e,1}^{(N,s)}→E_{e,1}^{(\infty,s)}` in every sector; if a sector's limit is empty, all its fixed levels escape and their minimum tends to `+∞`. If an excited atom sits at energy `0`, it contributes `1` to `θ_∞(s)` at every `s>0`, so `1+θ_∞(s)≥2`; `log 2>1/8192` is certified in `checks.log` §A/§E. ∎

Consequences for consumers: `(CTL)_s` alone gives a discrete spectrum with a positive finite-box bottom gap unless a zero mode survives; `(P)_s` upgrades finite rank/escape to infinite atoms and trace-class Gibbs; `(CTL)_s` is strictly stronger than `(B_tun)` (§C4 below) and `(P)_s` is not implied by it.

### C2. `(B_tun)` ⇔ Smith `E` and the single-time consumer criteria - `PROVED` / `PROVED-CONDITIONAL` on named limits

1. **Finite-`N` equivalence (`PROVED`, quoted from v4 Thm 13(a)/earlier working reports).**
   \[
   (B_{\rm tun})\iff \exists s>0\ \exists N_0\ \forall N\ge N_0:\ X_N(s)\le c
   \iff \text{Smith }E\text{ (at admissible } \ell_0\text{)},
   \]
   with pinning constant: moving-box `(B_tun)` at scale `t_0` implies the pinned bound
   \[
   X_N(s)\le \frac{(32/63)^8}{64}=6.9230179387639\ldots\times10^{-5}<\frac1{8192}
   \tag{2.2}
   \]
   at `s=16t_0` for all large `N` (`s=15t_0` and margin `(32/63)^{15/2}/64=9.7138354535×10^{-5}` is the slightly weaker older version; both are exact rational inequalities checked in `checks.log` §A). Reverse direction: pinned bound at `s` gives `(B_tun)` with scale `s+1`.
2. **Strict continuum sufficient condition without `(P)` (`PROVED-CONDITIONAL` on `(CTL)_s` at one box).** If `(CTL)_s` holds at one fixed `s>0` (or merely `X_N(s)→X_cont(s)`) and `X_cont(s)<c`, then `(B_tun)` holds, hence Smith `E`, with no `(P)_s` input and no all-`s` hypothesis. If `X_cont(s)>c`, then `(B_tun)` fails at that parameter scale.
3. **Equivalence under all-`s` `(CTL)` (`PROVED-CONDITIONAL`).** If `(CTL)_s` holds for every `s>0`, then
   \[
   (B_{\rm tun})\iff \exists s>0:\ X_{\rm cont}(s)<\frac1{8192}.
   \tag{2.3}
   \]
   Equality `X_cont(s)=c` is undecided by limits: single-atom positive spectra with `L_N(s)=e^{c\pm1/N}-1` have `X_N(s)→c` with one side eventually passing and one failing. If `X_cont(s)>c` for every `s>0`, then `(B_tun)` fails.
4. **Continuum Smith criterion (`PROVED-CONDITIONAL` on `(FV-LIM)` at the four Smith shapes).** Let `b_{i,N}=2\log Z_{i,N}(\ell_0)-\log Z_{i,N}(2\ell_0)≥0`, weights `w_i=2^{3-i}`, `D_N(h;\ell_0)=Σ_{i=0}^3 w_i b_{i,N}`. Under `(FV-LIM)` on the four shapes, `D_N→D_\infty`. If `D_\infty<2/137`, then Smith `E` holds at `\ell_0` for all large `N`, and every dyadic gap rate
   \[
   m<\frac1{\ell_0}\log\frac1{C_*D_\infty},\qquad C_*=\frac{1708}{25},
   \tag{2.4}
   \]
   is available. If `D_\infty>2/137`, `E` fails; `D_\infty=2/137` is undecided by convergence. For the exact threshold constant `C_*=1708/25`, `C_*D_*=3416/3425`, and Smith's displayed bound is `m_{\ell_0}≥\ell_0^{-1}\log(3425/3416)=\ell_0^{-1}(0.0026312\ldots)`. No claim is made that `(FV-LIM)` follows from Smith `E` or from a Def.-44 continuum limit.

**Proof of (2)-(3).** `(CTL)_s` gives `X_N(s)→X_cont(s)` by shifted-time convergence (`CONTINUUM_HAM` Lemma 2.3, since `s_N→s`). Strict `<c` then gives eventual `≤c`. Conversely, if `(B_tun)` holds at some `t_0`, pinning gives `X_N(16t_0)≤(32/63)^8/64<c` for all large `N`; convergence at `s=16t_0` (guaranteed by all-`s` `(CTL)`) yields `X_cont(16t_0)≤(32/63)^8/64<c`, proving (2.3). The equality examples are positive one-atom spectra with `E_N(s)=-\frac1s\log(e^{c\pm1/N}-1)` (for large `N`); smooth with a rank-one vacuum. Item 4 is `RENORMALIZED_SPECTRUM` Lemma 2.2/Prop. 2.4 and the exact `b_i` sandwich. ∎

### C3. All-`L` block-spin equivariance and `(RG-LIM)` - `PROVED`

For the straight-path block map `Q_b:V_{y,\mu}=∏_{j=0}^{L-1}U_{Ly+je_\mu,\mu}`, any integer `L≥2` (even or odd), any positive gauge-invariant action with trace-class transfer operators, and any centre sector `e∈Z_2^3`,
\[
\operatorname{spec}_{\ne0}(T_A(LS)^L)_e=\operatorname{spec}_{\ne0}(T_{\mathcal B_L A}(S))_e,\quad
E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A),\quad
L_{e,N/L}^{(s)}(t;\mathcal B_L A)=L_{e,N}^{(s)}(t;A).
\tag{2.5}
\]
The odd-`L` restriction in early write-ups is unnecessary: the coarse spatial centre holonomy is the fine holonomy on the aligned slice (blocks partition the cycle once; no factor `L`), and aligned plane twists intertwine exactly. Composition holds: `\mathcal B_M\mathcal B_L=\mathcal B_{L\circ M}`. Consequently, along `N_K=L^K N_0`,
\[
(CTL)_s\text{ restricted to }N_K\quad\Longleftrightarrow\quad
(RG\text{-}LIM)_{s,L,N_0}\quad\text{for every }L\ge2.
\tag{2.6}
\]
**Full-sequence warning (`PROVED`).** Convergence along every geometric cofinal sequence `{L^K N_0}` (`L≥2`, all bases `N_0`) does not by itself imply full `(CTL)_s`: the indicator sequence `a_N=0` on powers of `2` and `1` otherwise is eventually constant on every such sequence and does not converge. Full `(CTL)` needs a uniform/analytic input; `(ALIM-mod-C)` (uniform local action convergence modulo constants plus uniform Schatten bounds) suffices, as does Theorem AP below.

### C4. New Theorem AP (arithmetic-progression traces + tightness ⇒ full `(CTL)`) - `PROVED`

> **Theorem AP.** Fix `s_0>0`. Let `E_{N,j}≥0` have finite multiplicities for each `N`, and assume `L_N(t)=Σ_j e^{-tE_{N,j}}<∞` for all `t>0`. Assume:
> (i) **Uniform exponential tightness `(U)`:** `∀t>0`, `sup_N L_N(t)<∞`;
> (ii) **Discrete-time convergence:** `L_N(m s_0)` converges in `ℝ` for every integer `m≥1`.
> Then `L_N(t)` converges in `[0,∞)` for every `t>0`. More generally, any set `Z⊂(0,∞)` with `Σ_{z∈Z}1/z=∞` in place of `{m s_0}` gives the same conclusion.

*Proof.* Fix `a>0` and `a<t`. For complex `z` with `Re z>a`, put `F_N(z)=Σ_j e^{-zE_{N,j}}`; the series is holomorphic on `H_a={Re z>a}` and uniformly bounded there by `sup_N L_N(a)=:C_a<∞`. By Montel's theorem, every subsequence has a locally uniformly convergent subsubsequence; any limit `F` is bounded holomorphic on `H_a` with `|F|≤C_a`. If `F,G` are two subsequential limits, `H=F-G` is bounded holomorphic on `H_a` and vanishes at `z_m=ms_0` for all `m>a/s_0`. With `w=z-a`, these are positive zeros `w_m=ms_0-a` on the right half-plane, and
\[
\sum_{m>a/s_0}\frac{\operatorname{Re}w_m}{1+|w_m|^2}
=\sum_{m>a/s_0}\frac{ms_0-a}{1+(ms_0-a)^2}=\infty
\]
(terms are asymptotic to `1/(ms_0)`). The Blaschke uniqueness theorem for bounded holomorphic functions on a half-plane forces `H\equiv0`. Hence all subsequential limits agree; therefore `F_N→F` locally uniformly on `H_a`. Evaluating at real `t>a` and letting `a↓0` gives convergence for every `t>0`; finiteness follows from `(U)`. The general `Z` statement uses the same Blaschke divergence if `Σ_{z∈Z}1/z=∞`. ∎

**Application to coarse actions (`PROVED-CONDITIONAL`).** If the exact coarse actions `A_K` converge uniformly on the fixed coarse torus (so all integer-time traces converge; `report` Cor. 3.1) and a uniform fractional bound `sup_K L_K(t_0)<∞` holds for every `t_0>0` (or at a sequence `t_0↓0`), then Theorem AP upgrades this to full `(CTL)_s` for all `t>0`. Without the fractional bound only `t>1` is obtained from the automatic `M=1` bound (`report`).

**Sharpness and strong `(B_tun)`/`(CTL)` separation - `PROVED` exact rational family (`COUNTEREXAMPLE` in abstract positive trace-class class, not 4D Wilson).** Take `N=4j`, one energy level
\[
E_N:=4j\log 2\quad\text{with multiplicity }M_N:=8^j.
\]
Then `L_N(m)=8^j(2^{-4j})^m=2^{(3-4m)j}`; for every integer `m≥1`, `L_N(m)≤2^{-j}→0`, so discrete-time convergence holds. But at `t=1/2`,
\[
L_N(1/2)=8^j\,2^{-2j}=2^j\to\infty,
\]
so `(U)` fails and `(CTL)_s` fails for every `s>0` (the same spectral sequence realizes each `(CTL)_s` failure). At the same time `X_N(1)=\log(1+2^{-j})<\frac1{8192}` for all `j≥13` (at `j=13`, `L_N(1)=1/8192` and `\log(1+x)<x`), so this single family satisfies `(B_tun)` at `s=1` while failing `(CTL)_s` for every `s>0`. Rank-one smoothing with `\epsilon_N\ll 1` makes the kernels positivity improving without changing any conclusion. Exact rational checks are in `checks.log` §D. ∎

### C5. Logical independence table

| Relation | Status | Exact witness |
|---|---|---|
| `(CTL)_s ⇒ (P)_s` | false | vacuum-only escape `E_{N,j}=\log N+j-1`: traces `→0`, all levels escape; or `E_{N,1}=1`, higher `log N+j-2` |
| `(P)_s ⇒ (CTL)_s` | false | `E_{N,j}=j` for `j≤N`, `M_N=⌊e^{c_0N}⌋` levels at `E=N` (`c_0=3/4`): ordered limits `E_j=j`, traces diverge at `0<t<c_0` |
| `(CTL)_s ⇒ (B_tun)` | false | exact `E_N=4j\log2`, mult `8^j`: `(CTL)_s` fails; also 2D `Z_2` zero-gap limit `X_cont=\log2>c` with `(CTL)` holding, `(P)` failing |
| `(B_tun) ⇒ (CTL)_s` | false | same exact family: `X_N(1)<c` for all `j≥13` but `L_N(1/2)=2^j→∞` |
| `(B_tun)` at one box ⇒ `(P)` | false | vacuum-only escape passes every finite-time trace bound while `(P)` fails |
| total trace convergence ⇒ sector `(CTL)` | false | sector-swap alternation between `e=0` and `e=1` (report) |
| finite integer trace samples ⇒ `(CTL)` without rank bound | false | PTE(4,3) equal at `t=1,2,3`, differ at `t=4` by `720/28561`; Thue-Morse for every `M` |
| rank `≤K` and `K` integer traces ⇒ full spectral convergence | true | Newton identities (`report` Thm 2.2); sharp at `K=4` by PTE(4,3) |
| `(CTL)_s ∧ (P)_s ⇔ (FV-LIM)((2s)^3)` | true | `PROVED` dictionary, §C1 |
| zero-energy excited atom at box `s` ⇒ `X_cont(s)>c` | true | `X_cont≥log2>1/8192`; `checks.log` §E |
| `(CTL)` all `s` gives `(B_tun) ⇔ ∃s X_cont(s)<c` | true | §C2(3), strict pinning margin |
| all cofinal geometric sequences converge ⇒ full `(CTL)` | false | indicator of powers of `2`; §C3 |
| `Cor` fixed-coarse action convergence ⇒ `t>1` traces | true | Montel + Blaschke at integer times (`report`) |
| `Cor` + `(U)` at all small `t` ⇒ full `(CTL)` | true | Theorem AP |

---

## 3. Consumer-chain map and non-circularity certificate

The machine-readable DAG is `consumer_dag.json` (45 nodes, 26 AND-hyperedges; verified acyclic by `checks.py` §F). Its semantics: each hyperedge has premises that must all be derivable; the directed graph formed by premise→conclusion edges is acyclic (topological sort covers all nodes). The verified implications relevant to this campaign are:

1. **C03 internal/derived:** `CTL_s → RG_LIM_s (cofinal, all L≥2)`, `CTL_s → H_canonical_s`, `CTL_s∧P_s → FV_LIM_s`, `CTL_s∧P_s → H_compact_traceclass_s`, `CTL_s → ZeroMode_no_box_c`, `CTL_s → [X_N(s)→X_cont(s)]`, `U_tightness∧ArithProg_trace_s0 → CTL_s` (Theorem AP), `ALIM_modC → CTL_s`.
2. **Core A interface:** `CTL_s ∧ (∃s X_cont(s)<c) → CoreA` where `CoreA` denotes the equivalent finite-`N` forms `(B_tun) ⇔ Smith E ⇔ B_*(x) ⇔ directed-box FVC`. Under `CTL all s`, `CoreA → (∃s X_cont(s)<c)` via the pinning margin `(32/63)^8/64<c` (stored as a separate theorem node to keep the DAG acyclic).
3. **Existence/UV/OPE consumers:** `CoreA + Balaban_inputs → Smith_gap`, `CoreA → E4_coord`, `CoreA + I2 → E1_scalar`, `I1 → OPE`, `I2 → FT`, `I2 + CONT → Ward`, `CONT → OS_Hilbert`, `OS_Hilbert + CoreA + I2 → Wightman_scalar`; and on the separate branches `Balaban_inputs → O4c → c2`, `c2 + SI_plus → CFN_L10 → T1/T2`, `H2_diag → BP_loc → WallII_gap`. `p_dilation`, `E1_frame`, `H2_diag`, `I1`, `I2`, `CONT`, `Balaban_inputs`, `SI_plus` are separate roots; no edge connects them to `CTL_s` or `P_s`.
4. **No circularity (`PROVED` graph certificate).** The checker proves:
   - the graph is acyclic (topological order exists);
   - no set of downstream/adjacent roots (including `CoreA`, `Balaban_inputs`, `I1`, `I2`, `CONT`, `H2_diag`, `O4c`, `c2`, `SI_plus`, `CFN_L10`, `T1`, `T2`, `BP_loc`, `WallII_gap`, `Xcont_below_c`, external comparators and Lean core) derives `CTL_s`, `P_s`, `RG_LIM_s`, or `FV_LIM_s`;
   - `CTL_s` alone derives none of `I1`, `I2`, `OPE`, `FT`, `Ward`, `OS_Hilbert`, `Wightman_scalar`, `O4c`, `c2`, `CFN_L10`, `T1`, `T2`, `H2_diag`, `BP_loc`, `WallII_gap`; `CTL_s ∧ P_s` derives none of them either;
   - `CTL_s` alone does not derive `CoreA` or `∃s X_cont(s)<c`; `CoreA +` existence/UV/mass-gap routeI roots does not derive `CTL_s`, `P_s`, `FV_LIM_s`, `RG_LIM_s`, or `H_canonical_s`.

   Thus the C03 continuum-limit hypotheses are neither needed for, nor implied by, the UV existence/OPE/Ward/OS chain, the `O4c→c2→CFN/L10` branch, the dilation branch, or mass-gap routeI. C03 feeds the consumer chain only through the conjunction `(CTL)_s` + strict trace bound `X_cont(s)<c` to `CoreA` (equivalently Smith `E`), and through the standalone finite-volume Hamiltonian `H^{(s)}` under `(CTL)_s`.

**Lean consumer interface.** `lean/YM/report/{FiniteSpectrum,PinnedBox,PrincipalLimit}.lean` are kernel-checked, no `sorry`, standard axioms; they formalize (a) finite spectral identities, (b) `(B_tun) ⇔ pinned (B°)` with the exact `u^8/64` margin, and (c) the abstract equivalence `(∃t_0 (B_tun)) ⇔ ∃s X(s)<1/8192` under `PrincipalConvergence` plus sector-level gap lower bounds. They do **not** formalize actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, Balaban inputs, or any unconditional gap. They are consumer-side abstract certificates only.

---

## 4. Certified computations (`checks.py` → `checks.log`)

`python3 checks.py` runs in under a second with pure stdlib (`fractions`, `math`, `json`, `os`) and writes a log; all assertions pass (`SUMMARY CHECKS=205 FAILS=0`). Sections:

- **A. Exact rational enclosures.** `c=1/8192`; `δ=e^c−1` with interval `[0.00012207776338377108, ...]`; `a_*=log(1/δ)=13log2−log(δ/c)` bracketed at `9.010852311502157`; `log2>c` proved rationally; both pinning margins `(32/63)^{15/2}/64=9.7138354535×10^{-5}` and `(32/63)^8/64` are exact rational `<c`; `C_*D_*=3416/3425` exact; `log(3425/3416)=0.0026311958`.
- **B. Finite-sampling barrier.** Exact `Fraction` PTE(4,3): equal traces `2,18/13,14/13` for `t=1,2,3`, difference `720/28561` at `t=4`; Thue-Morse moments equal for `k<m` and nonzero difference at `k=m` for `m=1,…,7` (differences `−1,4,−48,1536,−122880,23592960,−10569646080`); affine Thue-Morse `m=4,5` exact.
- **C. Rank-`K` Newton.** Exact reconstruction of the `K=5` polynomial `X^5−(43/15)X^4+(983/300)X^3−(28/15)X^2+(53/100)X−3/50`; zero-padded escape polynomial; PTE pair `e_1,e_2,e_3=(1,2,17/13,4/13)` agree and `e_4=480/28561` vs `660/28561` differ.
- **D. Sharp AP/`(B_tun)` separation.** Exact rational check for `j=1..19`, `m=1..5`: `L_N(m)=2^{(3-4m)j}`; at `j=13`, `L_N(1)=1/8192`, `X_N(1)=log(1+1/8192)<1/8192`, `L_N(1/2)=2^{13}`; eventual strict `X_N(1)<c` for `j≥13`.
- **E. Zero-mode floor.** `log2>c` with exact bounds; ratio `log2/c=5678.3`.
- **F. Consumer DAG.** Acyclicity of 45 nodes; AND-semantics derivability tests listed in §3; JSON cross-check.
- **G. Numerical 2D sanity (`NUMERICAL` only).** `X_cont(1)=0.131211355967372` and `s_*=2.122598950805` at `σ=1` for the tuned 2D SU(2) benchmark.

---

## 5. Exact reduced-model testbeds and toy-to-Wilson guardrails

These are exact model-class or abstract results and are **not** actual 4D SU(2) Wilson theorems:

1. **2D SU(2) Wilson (principal-tuned, `PROVED`):** transfer weight `e_j(β)=2I_{2j+1}(β)/β`, one state per `j∈½Z≥0`, centre `(-1)^{2j}`. Tuning `N²[-log(I_2(β_N)/I_1(β_N))]=σ>0` gives `E_{1/2}=2σs` exactly, `E_j→(8σs/3)j(j+1)` with exact `O(N^{-4})` remainder and `O(N^{-2})` term identically zero, all-`t` sector trace convergence `(CTL)_s+(P)_s`, and
   \[
   X_{\rm cont}(s)=\log\sum_{m\ge0}e^{-(2\sigma s^2/3)m(m+2)},\qquad
   s_*(\sigma=1)=2.122598950805\ldots .
   \]
   A separate scale-tuned family with oscillating `σ_N∈{1,2}` fails `(CTL)_s`. For 2D `Z_2`, `σ_N→0` gives the finite-rank zero-gap limit `X_cont=\log2>c`; for 2D SU(2), `σ_N→0` makes every ordered level tend to `0` while every sector trace diverges for every `t>0`, an exact counterexample to “ordered-level convergence ⇒ trace convergence”.
2. **2D `Z_2` Wilson (`PROVED` exact):** `X_n(T)=log(1+(\tanh\beta)^{nT})`, `r=(\tanh\beta)^n`; isotropic block `\tanh\beta_c=(\tanh\beta_f)^{L^2}` exact for all `L≥2`; fixed-`β` escape `E_1=2N^2s|\log\tanh\beta|→∞`; tuned `\tanh\beta_N=e^{-\sigma_N/N^2}` gives `E_1=2\sigma_Ns`, `X=\log(1+e^{-2\sigma_Ns^2})`, `(CTL)` iff `\sigma_N` converges in `[0,\infty]`; `σ_N→0` gives zero gap, finite-rank limit, `X_cont=\log2>c`.
3. **Abstract reflection-positive/exact-block-spin families (`COUNTEREXAMPLE`):** eigenvalues `{1}∪{e^{-(\log K+j-1)}}` give `(CTL)` with zero trace limit and full escape; alternating `O(1)` first level `E_{K,1}∈{1,2}` destroys `(CTL)`; exact block-spin root `S_K=R_K^{1/N_K}` and positivity improving survive.
4. **Enlarged-tree/finite-rank/escape regimes:** vacuum-only, finite-atom partial escape, infinite-atom no-escape, oscillating limit, and UV pile-up are all separated by the table in §C5. The exact rational `E_N=4j\log2`, mult `8^j` family is the certified `(B_tun)`-without-`(CTL)` witness.
5. **Actual 4D SU(2) Wilson:** at `β=0` the transfer operator is rank one (`PROVED`); for fixed `0≤β_W<β_c=0.00183686636…` quoted KP/FVC bounds give a uniform lattice gap and total escape, `L_{e,N}(t)→0` (`PROVED-CONDITIONAL` on quoted KP/FVC bounds). Both are fixed-bare-coupling escapes, not the principal tuning `β_N∼c_1^{-1}\log N`.
6. **Toy-to-Wilson guard:** no 2D, finite-group, abstract positive-transfer, or fixed-coupling result above is an actual 4D principal-tuned Wilson proof or counterexample. Conversely no actual-Wilson principal-tuned theorem is claimed. Actual 4D SU(2) Wilson status is `OPEN`.

---

## 6. Exact consumer constants (authoritative table)

| Constant | Exact / certified value | Use |
|---|---|---|
| `c` | `1/8192 = 2^{-13} = 1.220703125×10^{-4}` | `(B_tun)` trace threshold |
| `δ` | `e^c−1 = 1.2207776338377108×10^{-4}` (rational interval) | `θ_∞=z+φ` threshold |
| `a_*` | `log(1/δ)=9.010852311502157…` | gap-sufficient threshold `sγ≥a_*` |
| `log 2` | `0.693147180559945… > c` | zero-mode exclusion; ratio `5678.3` |
| pinning margin | `(32/63)^8/64≈6.9×10^{-5} < c`; `(32/63)^{15/2}/64=9.7138354535×10^{-5}` | `(B_tun)⇒` pinned strict box |
| Smith `D_*` | `2/137=0.0145985401…` | `E` threshold |
| `C_*`, `C_*D_*` | `1708/25=68.32`; `3416/3425=0.997372…` | gap rate `ℓ_0^{-1}\log(1/(C_*D_∞))` |
| dyadic rate | `log(3425/3416)=0.0026311958…` | Smith lower bound at `D_*=2/137` |
| 2D SU(2) `s_*` | `2.122598950805…/\sqrt{σ}` at `c=1/8192` | reduced-model benchmark only |
| 2D SU(2) `X_cont(1)` | `0.131211355967372…` at `σ=1` | reduced-model benchmark only |
| PTE(4,3) | equal `t=1,2,3`; difference `720/28561` at `t=4` | finite-sampling sharpness |
| `K=5` Newton poly | `X^5−43/15 X^4+983/300 X^3−28/15 X^2+53/100 X−3/50` | rank-`K` tightness check |

---

## 7. Credits, external statements, and audit flags

- **Internal lineage (quoted/proved where cited):** `CONTINUUM_HAM` (Laplace reconstruction, `(B_tun)` criterion), `RENORMALIZED_SPECTRUM` (`(FV-LIM)`, `D_∞`), `CTL_LIMIT`/`CTL_RG` (2D SU(2), exact block equivariance), `PRINCIPAL_BOX_ATTACK`, `BTUN_SPECTRAL`, `report/032/033/034/035/036/039`, `report/399` consumer-chain audits. Corrections incorporated: odd-`L` restriction removed for straight-path blocking; full-sequence upgrade of cofinal `(RG-LIM)` rejected; `(FV-LIM)` on fixed box equals `(CTL)`; `(P)` and `(CTL)` incomparable; Theorem AP added.
- **OpenAI October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0: Wightman existence from Wilson lattice, explicit no unique infinite-volume limit and no mass gap; existence-only consumer, not a `(CTL)/(P)/(FV-LIM)` input.
- **Cohen, “One phase or many?”**: claimed one-phase/uniqueness equivalences only; not `(CTL)_s`, `(P)_s`, `(FV-LIM)`, or a gap theorem; no licence asserted on the copy → cite only.
- **arhancanli/yang-mills-mass-gap**: unlicensed (cite only), WIP conditional one-box reduction; threshold `0.058` and `1/46` are different functionals from `X_N(s)` and `c=1/8192`; its README states “mass gap is NOT proved”. The numerical coincidence `2^{-13}=1/8192` with `c` is a false friend for its threshold.
- **3D comparators (Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0; Francescato 3D SU(2) Hexagon CC-BY-4.0; etc.)**: adjacent-dimension only; not 4D Wilson.
- **No external verified estimate closes a 4D Wilson step** in C03; no breakthrough/Clay claim.

---

## 8. Labels and reproducibility

- **`PROVED`:** finite-`N` dictionary (quoted/re-derived); Laplace reconstruction C1(1-2) conditional on `(CTL)_s`; bottom-gap/zero-mode lemma C1(3); all-`L` block-spin equivariance C3; Theorem AP C4; sharp exact rational family C5/§4D (abstract class); PTE/Thue-Morse/Newton exact certificates; DAG acyclicity/non-circularity; exact constants and enclosures in §4/§6.
- **`PROVED-CONDITIONAL`:** C1 compact/trace-class under `(CTL)_s∧(P)_s`; C2(2)-(4) on named single-box/all-`s` `(CTL)` or `(FV-LIM)` limits; Smith `E⇒` gap uses quoted Balaban inputs (`report` chain); fixed-strong-coupling 4D escape conditional on quoted KP/FVC.
- **`COUNTEREXAMPLE`:** abstract positive-transfer families proving all non-implications in §C5 and the `(B_tun)`-without-`(CTL)` exact family; 2D tuned oscillating-parameter failures; 2D zero-gap finite-rank limits; PTE/Thue-Morse finite-sampling barriers; all explicitly NOT actual 4D Wilson.
- **`NUMERICAL`:** 2D SU(2) `X_cont(1)`, `s_*` values; smearing numerics inherited from cited reports.
- **`OPEN`:** actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, canonical `H^{(s)}`, and any actual-Wilson principal-tuned counterexample; all existence/UV/OPE/mass-gap routeI roots in §3. Clay remains unsolved.

**Reproduce:** `python3 checks.py` in this slot directory; log `checks.log`; DAG `consumer_dag.json`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
