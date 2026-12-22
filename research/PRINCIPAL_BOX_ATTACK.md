# PRINCIPAL_BOX_ATTACK - exact transfer/spectral description of `(B°)` in the principal fixed-physical-box limit, renormalized Hamiltonian/spectrum, and data/series decidability

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved items marked **OPEN**.

---

## 0. Verdict at a glance

1. **Principal scaling setup (`QUOTE`/`PROVED-CONDITIONAL`).** Fix `s>0`, put lattice spacing `a_N=1/N`, spatial lattice side `2Ns` (physical `(2s)^3`), time extent `T_N=Ns` (physical time `s`), and tune `β_N→∞` along the asymptotic-freedom trajectory `ℓ(β_N)=log N+C(h)+o(1)`. Then
   \[
   \beta_{\rm eff}(s):=c_1(\ell(\beta_N)-\log(Ns))=c_1(C(h)-\log s)+o(1)=O(1) \tag{0.1}
   \]
   is independent of `N` (`c_1=11/(3π²)`). At fixed `s` the lattice box is a fixed physical box, while `β_N→∞`; the running coupling at the box scale `1/s` is `O(1)`. Equivalently `β_eff(s)=-c_1\log(s\Lambda/C_\Lambda)` up to a scheme constant `C_\Lambda`, so the only continuum variable is `u=s\Lambda`; the principal crossover is `u=O(1)`. The strict weak-coupling branch `u≪1` (`β_eff→∞`) is only the small-`s` end, not the limit.

2. **Exact finite-N transfer/spectral form (`PROVED`).** Let `R_{N,s}:=T_{(2T_N)^3}(\beta_N)/\|T_{(2T_N)^3}(\beta_N)\|` with eigenvalues `1=r_0(N,s)≥r_1(N,s)≥…≥0`, and define the physical lattice Hamiltonian
   \[
   H_{N,s}:=-N\log R_{N,s}\quad\text{(vacuum subtracted)},\qquad
   E_j^{(N,s)}:=-N\log r_j(N,s)\ge0. \tag{0.2}
   \]
   Then **exactly** (with `s_N=T_N/N=s+O(1/N)`):
   \[
   X_{(2T_N)^3}(T_N;\beta_N)
   =\log\!\Bigl(1+\sum_{j\ge1}e^{-s_N E_j^{(N,s)}}\Bigr)
   =\log\!\Bigl(1+\int e^{-s_N E}\,d\mu_{N,s}(E)\Bigr), \tag{0.3}
   \]
   and `X≤c=1/8192` iff `∑_j e^{-s_N E_j}≤δ:=e^c-1=1.2207776338×10^{-4}`. The moving-box quantifier in `(B_tun)` (∃T₀≤Nt₀) is equivalent, up to fixed rescaling `t₁=15t₀` and integer rounding, to a pinned aspect-2 sequence `T_N=Ns` with the same threshold (`QUOTE` v4 Thm. 13(a), report §2.5; re-checked numerically).

3. **Principal-limit renormalized Hamiltonian and spectrum (`PROVED-CONDITIONAL` on (P)).** Assume the finite-volume renormalized continuum limit **(P)** at the chosen fixed `s>0`: there is a self-adjoint renormalized Yang-Mills Hamiltonian `H^{(s)}` on the gauge-invariant spatial torus `(2s)^3` (vacuum energy subtracted) such that the spectra of `H_{N,s}` converge to those of `H^{(s)}`, `E_j^{(N,s)}→E_j(s)`. Then
   \[
   X_N(s):=X_{(2T_N)^3}(T_N;\beta_N)\longrightarrow
   X_{\rm cont}(s):=\log\!\Bigl(1+\sum_{j\ge1}e^{-sE_j(s)}\Bigr)
   =\log\!\Bigl(1+z(s)+\varphi(s)\Bigr), \tag{0.4}
   \]
   where the centre decomposition into `e∈Z_2^3` flux sectors gives `z(s)=∑_{j≥1}e^{-sE_{0,j}(s)}` (zero-flux excitations) and `φ(s)=∑_{e≠0}\sum_j e^{-sE_{e,j}(s)}` (all seven nonzero-flux sectors). In the principal limit the exact one-box criterion is
   \[
   (B^\circ)\text{ at the pinned box }s
   \iff X_{\rm cont}(s)\le\frac1{8192}
   \iff z(s)+\varphi(s)\le\delta. \tag{0.5}
   \]
   Consequently, under (P) at all `s>0`, `(B_tun)` is equivalent to `∃s>0: X_cont(s)<1/8192` (strict, by the pinned replacement). The dimensionless spectrum `ε_j(u)=sE_j(s)` depends only on `u=sΛ`; no closed form is known and constructing `H^{(s)}` is the open 4D continuum-YM problem.

4. **Weak/strong ends of the principal spectrum (`PROOF SKETCH WITH GAPS` + `PROVED` free/rotor formulas).**
   - **Weak box coupling `u→0` (`β_eff→∞`):** free transverse gluons give `X_free=6∑_{n∈Z³\setminus0}-log(1-e^{-π|n|})=2.9541078015` (independent of `u`), and the spatial-holonomy rotor on `T³/Z_2` with `x(s)=1/(4β_eff(s))` gives `X_tor(x)=log[(θ_3(x)^3+1)/2]→(3/2)\logβ_eff+3.10339→+∞`. Hence `X_cont(s)≥2.954+X_tor→+∞`; the weak-coupling principal end cannot satisfy `(B°)`. The rotor alone would cross `1/8192` only at `x*=10.109546`, i.e. `β_eff=0.02473`, `g²=4/β_eff=161.75`, far outside the rotor EFT.
   - **Strong box coupling `u→∞`:** if the continuum theory has a mass gap `m_g>0` and a confining flux gap `Δ_e(s)~σL|v_e|` (`L=2s`, `|v_e|∈{1,√2,√3}`), then
     \[
     sE_{\text{glueball}}\to (L/2)m_g=z\,\frac{m_g}{2\sqrt\sigma},\qquad
     s\Delta_e(s)\to \tfrac12 z^2 |v_e|,\qquad z:=L\sqrt\sigma=2s\sqrt\sigma, \tag{0.6}
     \]
     so both `z(s)` and `φ(s)` and hence `X_cont(s)` decay exponentially to `0`. Thus **if** a gapped confining continuum limit `(P)` exists, `(B_tun)` would hold for all sufficiently large `s`; the content of the problem is proving the continuum/gap input at one finite `s`, not finding an asymptotic obstacle. The actual `s` required is enlarged by the finite-volume momentum/multi-particle towers: in the illustrative glueball-gas + flux model of §4, `z_req=6.44` at `m_{0++}/√σ=3.8` versus the naive one-state estimate `z₁=4.74` (factor `1.358`, controlled by the free-scalar-gas threshold `ms≥12.237`); including five `2++` states raises `z_req` to `6.59`. The seven flux sectors are subdominant at this `z` (`3e^{-z²/2}≈10^{-9}` at `z=6.44`).
   - The renormalized zero-mode (holonomy) Hamiltonian has the form
     \[
     H_{\rm hol}^{(s)}=-\frac{1}{4β_{\rm eff}(s)\,s}\,\Delta_{T³/Z_2}+V_{\rm eff}^{(s)}(\phi)
     \quad\text{(modulo matching),} \tag{0.7}
     \]
     with spectrum `E_m=x(s)|m|²/s` in the free-rotor approximation; at `β_eff=O(1)` the nonperturbative holonomy potential `V_eff` (and coupling to nonzero modes) is unknown. Full `H^{(s)}` is not a free rotor plus free gluons at the principal point.

5. **Can `(B_tun)` be proved/disproved from nonperturbative finite-size data/series? (`PROVED-CONDITIONAL` criterion + logical no-decision from raw data).**
   - **Certified data criterion:** if at one fixed `s>0` one has certified bounds `|X_N(s)-X_cont(s)|≤ε_N` (or directly `X_N(s)≤1/8192` for all large `N`) with margin, then `(B_tun)` is proved. A uniform lower bound `X_cont(s)>1/8192` for all `s>0` would disprove it. Thus a single rigorous finite-size spectral computation plus a convergence/error theorem can decide it in principle.
   - **Raw finite data/series cannot decide:** finite-`N`, finite-`s`, floating-point / Monte-Carlo / truncated-series data alone neither prove a uniform-in-`N` statement nor exclude a better `s`. Finite-order weak-coupling series miss the nonperturbative gap (free gluons `2.954`, toron divergence, renormalon/IR growth); strong-coupling/polymer expansions converge only at small bare `β_W` (the opposite regime to `β_N→∞`); Hamiltonian truncation needs UV extrapolation. Abstract completions (massless free Maxwell/SU(2) gluons, product-exponential PSTS, deconfined topological phases) show that positivity/gap-like finite data can be extended to models failing `(B_tun)`. Actual 4D SU(2) `(B_tun)` remains **OPEN**; no counterexample is claimed.

6. **Tests on 2D/3D gauge and solvable models (`PROVED` exact formulas / finite matrices; `NUMERICAL`).**
   - **2D Z₂ gauge (exact):** transfer eigenvalues give `r=(tanhβ)^n` on spatial cycle `n`; in the principal limit `tanhβ_N=e^{-σ_{\rm phys}/N²}`, `n=2Ns`, `T=Ns`, hence `X_N(s)=log(1+e^{-2σ_{\rm phys}s²})` **exactly independent of `N`**; `(B_tun)`-analogue holds for `s≥2.122599/√σ_{\rm phys}`.
   - **2D SU(2) heat-kernel (exact character sum):** `X_cont(s)=log∑_{m≥0}e^{-(2κs²/3)m(m+2)}`, `κ=σ_{\rm phys}`; same threshold `s≥2.122599/√κ` (first excited `m=1` dominates at the `10^{-4}` level; we checked the full tower).
   - **2+1D Z₂ gauge (exact finite matrices `2×2`,`2×3`):** confined `β=0.2` crosses `1/8192` by `T=4-8`; near self-dual `β≈0.76` gap is small and `X(16)` stays `0.03-0.28`; deconfined `β=1.5` has four near-degenerate topological vacua and `X(16)≈1.26-1.28>1/8192` (no vacuum dominance). The table verifies the spectral identity and shows `(B_tun)`-behaviour requires a gapped, nondegenerate flux spectrum; finite sizes cannot reach the 2+1D critical continuum limit.
   - **Solvable 0+1D rotor/free-gas:** `X_tor` table reproduces report; free massless SU(2) gluons `2.954108>1/8192`; one massive scalar needs `ms≥12.237` and six massive modes `ms≥14.200` on the aspect `2:2:2:1` box, confirming that momentum/multiplicity towers set the quantitative threshold.

---

## 1. Principal scaling limit: exact finite transfer matrix and continuum Hamiltonian

### 1.1 Lattice geometry, tuning, and the single continuum variable

Use SU(2) Wilson coupling `β=β_W=4/g_0²`, weight `exp(β cos θ_p)`. Fix `s>0`; choose
\[
a_N=\frac1N,\qquad L_N=2Ns\ \text{(lattice spatial side)},\qquad T_N=Ns\ \text{(lattice time extent)}. \tag{1.1}
\]
The physical box is `(2s)^3×s` (aspect `2:2:2:1`). Let `β_N→∞` satisfy the two-loop tuning
\[
\ell(\beta_N)=\frac{\beta_N}{c_1}-\frac{51}{121}\log\!\Bigl(1+\frac{\beta_N}{4}\Bigr)
=\log N+C(h)+o(1),\qquad c_1=\frac{11}{3\pi^2}=0.3715110067\ldots \tag{1.2}
\]
(`QUOTE` report eq. (1.2)). Then at fixed `s` the running coupling at the box scale is finite:
\[
\beta_{\rm eff}(s):=c_1(\ell(\beta_N)-\log(Ns))=c_1(C(h)-\log s)+o(1)=O(1). \tag{1.3}
\]
At one loop `1/g²(1/s)=β_eff(s)/4+O(\logβ_N/β_N)` (`QUOTE` report (1.2)). Equivalently, define the physical scale `Λ` by `e^{-\ell(\beta_N)}=\Lambda_{\rm lat}/N`; then `u:=s\Lambda` is the only scale-invariant combination, and `β_eff(s)` is a scheme-dependent monotone function of `u` (at one loop `β_eff=-c_1\log(u/C_\Lambda)`). Changing `C(h)` only shifts `u` by a constant; the continuum function `X_cont(u)` is universal.

**Exact finite-N transfer operator.** Let `T_{(2T_N)^3}(\beta_N)` be the positive self-adjoint Wilson transfer matrix on gauge-invariant wavefunctions on the spatial torus `(2T_N)^3` (`QUOTE` Smith Prop. 3.5 / v4; `PROVED` PSTS positivity). Put
\[
R_{N,s}:=\frac{T_{(2T_N)^3}(\beta_N)}{\|T_{(2T_N)^3}(\beta_N)\|},\qquad
1=r_0(N,s)\ge r_1(N,s)\ge\cdots\ge0, \tag{1.4}
\]
\[
H_{N,s}:=-N\log R_{N,s}\quad\text{on the excited complement},\qquad
E_j^{(N,s)}:=-N\log r_j(N,s)\in[0,\infty). \tag{1.5}
\]
Then `e^{-s_N H_{N,s}}` has eigenvalues `r_j(N,s)^{T_N}=e^{-s_N E_j^{(N,s)}}` with `s_N:=T_N/N=s` (or `⌊Ns⌋/N=s+O(1/N)` if floors are used). Therefore, **exactly for every finite `N`**,
\[
X_N(s):=X_{(2T_N)^3}(T_N;\beta_N)
=\log\operatorname{Tr}R_{N,s}^{T_N}
=\log\!\Bigl(1+\sum_{j\ge1}e^{-s_N E_j^{(N,s)}}\Bigr)
=\log\!\Bigl(1+\int_{[0,\infty)}e^{-s_NE}\,d\mu_{N,s}(E)\Bigr), \tag{1.6}
\]
where `μ_{N,s}:=∑_{j≥1}δ_{E_j^{(N,s)}}`. This is the exact transfer-matrix/spectral description; it uses only positivity and trace class, no approximation. Labels: `PROVED`.

**Pinned-box replacement.** The statement in B_ALONG_TUNING (0.1)/(B_tun) allows `∃T₀≤Nt₀` at each `N`. By v4 Theorem 13(a) (`QUOTE`, independently re-derived in report §2.3 and report §2.5), if `X_{(2T₀)^3}(T₀)≤c` then for every integer `T₁≥T₀`,
\[
X_{(2T₁)^3}(T₁)<\frac{u_0^{T₁/(2T₀)}}{64},\qquad u_0=\frac{32}{63}. \tag{1.7}
\]
Taking `T₁=⌈15Nt₀⌉` gives `X(T₁)<u_0^{15/2}/64=9.713835×10^{-5}<1/8192` for all large `N`; conversely a pinned bound at `T_N=⌊Ns⌋` implies `(B_tun)` with `t₀=s`. Thus existentially over `t>0`,
\[
(B_{\rm tun})\iff \exists t_0>0\ \forall N\gg1:\quad
X_{(2T_N)^3}(T_N;\beta_N)\le\frac1{8192},\quad T_N=\lfloor Nt_0\rfloor\ \text{(or pinned }Ns\text{)}. \tag{1.8}
\]
`PROVED` (using `QUOTE` Thm 13(a)); floors only shift `s` by `O(1/N)` and are absorbed by the strict margin.

### 1.2 Principal continuum limit (P) and the renormalized Hamiltonian

**Definition (principal spectral convergence (P)).** For a fixed `s>0`, (P) holds if there exists a self-adjoint positive operator `H^{(s)}` with compact resolvent on a Hilbert space `𝓗^{(s)}` (the gauge-invariant continuum Hilbert space on the spatial torus `(2s)^3`, vacuum energy subtracted) such that the finite-`N` spectra converge:
\[
E_j^{(N,s)}\xrightarrow[N\to\infty]{}E_j(s)\quad(j=1,2,\ldots),\qquad
\text{no spectral weight escapes to }E\to\infty\text{ at fixed }s. \tag{1.9}
\]
Equivalently, `R_{N,s}^{⌊Ns⌋}→e^{-sH^{(s)}}` in trace norm on the excited subspace. Then (1.6) gives
\[
X_N(s)\longrightarrow X_{\rm cont}(s):=\log\!\Bigl(1+\sum_{j\ge1}e^{-sE_j(s)}\Bigr). \tag{1.10}
\]
Label: `PROVED-CONDITIONAL` on (P); **(P) is OPEN for actual 4D SU(2) Wilson** (it contains the continuum-limit/renormalized-Hamiltonian construction).

`H^{(s)}` is the **renormalized Hamiltonian** of pure SU(2) Yang-Mills on spatial `T³` of side `2s`, in the standard Hamiltonian/transfer-matrix normalization (physical energies; vacuum subtracted). Its spectrum is the finite-volume many-body spectrum: zero-flux glueballs and multi-glueball states, plus electric-flux/torelon sectors. Rescaling lengths by `1/s` gives the dimensionless Hamiltonian
\[
\widehat H(u):=sH^{(s)}\quad\text{on the unit-aspect torus of side }2,\qquad
\epsilon_j(u):=sE_j(s), \tag{1.11}
\]
whose spectrum depends only on `u=sΛ`. At the principal point `u=O(1)` this is the full nonperturbative crossover Hamiltonian; no explicit closed form is available.

**Center decomposition.** The `Z_2^3` center of SU(2) decomposes the spatial Hilbert space and `H^{(s)}` into eight electric-flux sectors:
\[
𝓗^{(s)}=\bigoplus_{e\in\mathbb Z_2^3}𝓗_e^{(s)},\qquad
H^{(s)}=\bigoplus_{e\in\mathbb Z_2^3}H_e^{(s)},\qquad
\{E_{e,j}(s)\}_{j\ge0}. \tag{1.12}
\]
`E_{0,0}(s)=0` is the unique vacuum in the trivial sector; `E_{0,j}(s)>0` are zero-flux glueball/multi-particle excitations; `E_{e,0}(s)>0` are the bottom energies of the seven nonzero-flux sectors (assuming confinement/nondegeneracy). Define
\[
z(s):=\sum_{j\ge1}e^{-sE_{0,j}(s)},\qquad
\varphi(s):=\sum_{e\ne0}\sum_{j\ge0}e^{-sE_{e,j}(s)},\qquad
Z_e(s):=\sum_{j\ge0}e^{-sE_{e,j}(s)}, \tag{1.13}
\]
so `Z_0=1+z`, `Z=Z_0+φ=1+z+φ`, and
\[
X_{\rm cont}(s)=\log Z=\log(1+z(s)+\varphi(s)). \tag{1.14}
\]
The center-sector weights are `p_e(s)=Z_e(s)/Z(s)` and the twist ratios are
\[
r_k(s):=\sum_{e\in\mathbb Z_2^3}(-1)^{k\cdot e}p_e(s)\qquad(k\in\mathbb Z_2^3). \tag{1.15}
\]
In the principal limit the exact `(B°)` criterion is therefore (0.5). Labels: exact algebra `PROVED`; spectral interpretation `PROVED-CONDITIONAL` on (P).

**Necessary and sufficient spectral consequences (specialized from report Theorem 3.1/3.3, report §3).** Under `(B°)` at box `s`:
\[
E_{e,0}(s)\ge\frac{\log(1/\delta)}{s}=\frac{9.0108523}{s}\quad(e\ne0),\qquad
E_{0,1}(s)\ge\frac{9.0108523}{s},\qquad
E_j(s)\ge\frac{\log(j/\delta)}{s}, \tag{1.16}
\]
\[
\nu_s(E)\le\delta\,e^{sE}\quad(E>0),\qquad
r_k(s)\ge1-2\delta=0.9997558\ldots\ (k\ne0). \tag{1.17}
\]
Conversely, a uniform gap `E_j(s)≥m` plus a subexponential density `ν_s(m+E)≤A e^{γE}` with `γ<s` implies `(B°)` whenever `A(1-γ/s)^{-1}e^{-(1-γ/s)sm}≤η_0` (report Theorem 3.3; `PROVED`), and the FVC split/twist criteria (FVC_THEOREM Theorem 2.2) apply verbatim. `(B°)` is exactly an `L¹` bound on the Laplace transform of the finite-volume density of states at temperature `1/s`, not a gap-only statement.

The `(B_tun) ⇔ ∃s X_cont(s)<1/8192` equivalence: `(B_tun)` at `t₀` implies via (1.7) a pinned bound at `t₁=15t₀` with strict margin `u_0^{15/2}/64<1/8192`, hence `X_cont(t₁)≤u_0^{15/2}/64<1/8192` under (P). Conversely if `X_cont(s_0)<1/8192`, (1.10) gives `X_N(s_0)<1/8192` for all large `N`, hence `(B_tun)` with `t₀=s_0` (and pinned replacement). Label: `PROVED-CONDITIONAL` on (P).

---

## 2. Renormalized spectrum: weak coupling, strong coupling, and the holonomy Hamiltonian

### 2.1 Weak box coupling `u→0` (`β_eff→∞`)

On the small-`s` perturbative branch, the finite-volume spectrum in dimensionless units `sE` consists of:
- **Free transverse gluons:** three gauge bosons × two polarizations with spatial momenta `k=πn/s`, `n∈Z³\setminus0`, `sE=π|n|`; their normalized trace is
  \[
  X_{\rm free}=6\sum_{n\in\mathbb Z^3\setminus\{0\}}-\log(1-e^{-\pi|n|})
  =2.9541078015\ldots \tag{2.1}
  \]
  (`NUMERICAL`/`PROVED` free lattice sum; matches X_PINNED_BOX and B_ALONG_TUNING). It exceeds `1/8192` by `24198×`, independent of `s`.
- **Constant holonomies (torons):** the exact constant-mode rotor is `T³/Z_2` with heat-kernel time per total box `x(s)=1/(4β_eff(s))` in the scheme of report (equivalently energies `E_m=x(s)|m|²/s`, `m∈Z³` mod Weyl). The reduced-model trace is
  \[
  Z_{\rm tor}(x)=\frac{\theta_3(x)^3+1}{2},\qquad
  X_{\rm tor}(x)=\log Z_{\rm tor}(x),\qquad
  \theta_3(x)=\sum_{n\in\mathbb Z}e^{-xn²}. \tag{2.2}
  \]
  As `x→0`, `θ_3(x)~√(π/x)` gives `X_tor=(3/2)\log(1/x)+(3/2)\logπ-\log2+o(1)=(3/2)\logβ_eff+3.103389+o(1)→+∞`. Numerically `X_rotor(x)=1/8192` at `x*=10.10954598` (`β_eff=0.024729`, `g²=161.75`; checks.log §1), far outside the rotor EFT.

Thus on the weak-coupling branch `X_cont(s)≥X_free+X_tor→+∞`; `(B°)` cannot hold there. Label: free-gluon/rotor formulas `PROVED` in the reduced model; identification with Wilson at `β_eff→∞` is `PROOF SKETCH WITH GAPS` (as in report) and the conclusion is a perturbative obstruction, not a theorem at strong coupling.

### 2.2 Strong box coupling `u→∞` (`sΛ→∞`)

If (P) holds and the continuum theory is gapped and confining, the low-lying dimensionless spectrum behaves as follows (`CONJECTURE`/standard confinement picture, not proved):
- Zero-flux lightest glueball with mass `m_g`: momentum modes `k=πn/s` give
  \[
  sE_{g,n}(s)=\sqrt{(s\,m_g)^2+\pi^2|n|^2}\sim \frac{z}{2}\frac{m_g}{\sqrt\sigma}\quad(z=L\sqrt\sigma=2s\sqrt\sigma). \tag{2.3}
  \]
- Nonzero flux sectors `e∈Z_2^3`: minimal winding representative `v_e∈Z³` modulo 2 has length `|v_e|L`; a flux tube of string tension `σ` has bottom energy `Δ_e(s)≈σL|v_e|`, hence
  \[
  s\Delta_e(s)\approx \frac{\sigma L²}{2}|v_e|=\frac{z²}{2}|v_e|,\qquad
  |v_e|=1\ (3\text{ sectors}),\ \sqrt2\ (3),\ \sqrt3\ (1). \tag{2.4}
  \]
- Multi-particle/momentum towers multiply the zero-flux contribution by the full bosonic gas factor; in the free-scalar approximation
  \[
  X_{\rm scalar}(ms)=\sum_{n\in\mathbb Z^3}-\log\!\bigl(1-e^{-\sqrt{(ms)^2+\pi^2|n|^2}}\bigr),\qquad ms=\frac{z}{2}\frac{m}{\sqrt\sigma}. \tag{2.5}
  \]
All exponents in (2.3)-(2.4) grow linearly/quadratically in `z`, so `X_cont(s)→0` as `s→∞`. Hence a gapped confining continuum would imply `(B_tun)` (choose `s` large enough); conversely failure of `(B_tun)` would require either no continuum limit (P), a gapless spectrum (free gluons/CFT), or degenerate flux vacua (deconfined/topological phase), cf. §4. Label: `CONJECTURE`/`PROOF SKETCH WITH GAPS` for actual SU(2); exact free/rotor spectra `PROVED`.

### 2.3 Renormalized holonomy/zero-mode Hamiltonian at finite `β_eff`

The zero-mode sector of the finite-`N` transfer operator reduces in weak box coupling to a quantum mechanics on `T³/Z_2` (`PROOF SKETCH WITH GAPS` for Wilson; exact in the reduced model). In the principal scaling variables the rotor Hamiltonian is
\[
H_{\rm hol}^{(s)}=-\frac{1}{2I(s)}\Delta_{T³/Z_2},\qquad
\frac{1}{2I(s)}=\frac{x(s)}{s}=\frac{1}{4β_{\rm eff}(s)s}, \tag{2.6}
\]
with periodic identifications `φ→φ+πk` (centre twists) and Weyl inversion `φ→-φ`; its eigenvalues are `x(s)|m|²/s` and its trace `X_tor` is (2.2). The full renormalized zero-mode Hamiltonian includes a nonperturbative periodic holonomy potential generated by nonzero modes and flux sectors:
\[
H_{\rm hol,full}^{(s)}=-\frac{1}{4β_{\rm eff}(s)s}\Delta_{T³/Z_2}+V_{\rm eff}^{(s)}(\phi), \tag{2.7}
\]
with `V_eff` invariant under `T³/Z_2` and centre shifts, and coupled to glueball/torelon states. At `β_eff=O(1)` `V_eff` is not perturbatively computable; its minima determine whether the eight centre sectors are split and whether torons acquire a gap. Label: reduced model `PROVED`; full `V_eff` **OPEN**.

---

## 3. Can `(B_tun)` be proved or disproved from nonperturbative finite-size data/series?

### 3.1 Certified data criterion (`PROVED-CONDITIONAL`)

**Proposition 3.1.** Fix `s>0` and suppose (P) holds at `s`, with a computable certified error bound
\[
|X_N(s)-X_{\rm cont}(s)|\le\varepsilon_N\quad\text{for all }N\ge N_0,\qquad \varepsilon_N\to0. \tag{3.1}
\]
(a) If for some `N≥N0` a certified computation gives `X_N(s)+ε_N<1/8192`, then `(B_tun)` holds (with `t₀=s` up to pinned rescaling); the same follows from `X_cont(s)<1/8192` plus (3.1).
(b) If a certified lower bound gives `X_{\rm cont}(s)>1/8192` for every `s>0`, then `(B_tun)` fails.
*Proof.* Immediate from (1.6)-(1.10) and the pinned equivalence (1.8). ∎

Thus **in principle** a complete nonperturbative finite-size spectral dataset with rigorous error control (both UV continuum extrapolation and thermodynamic limit) could decide `(B_tun)`: it suffices to certify one `s` with margin. The needed spectral datum is exactly (0.5)/(1.16)-(1.17); gap plus density or the FVC package (FVC_THEOREM Thm 2.2) would suffice. Actual certification of (3.1) for 4D SU(2) along `β_N→∞` is **OPEN**.

### 3.2 Why raw nonperturbative data/series alone cannot decide it

1. **Finite data are not uniform in `N`.** `(B_tun)` is `∃t₀ ∀N≥N₀ ∃T≤Nt₀`. Data at finitely many cutoffs `N₁,…,N_k` and floating-point precision cannot exclude a violation at some larger `N` (e.g. a crossover/oscillation or a slow drift of the tuned coupling). A numerical continuum extrapolation is a model-dependent fit, not a proof of (3.1).
2. **Finite data cannot exclude a better box.** Even if a scan over a finite `s`-grid finds `X>1/8192`, one needs a lower bound for all `s` (including larger `s` where a gapped theory decays); conversely finding one `s` below threshold needs control of the full infinite spectrum and cutoff errors.
3. **Series limitations.**
   - Weak-coupling perturbation is asymptotic/IR-renormalon-limited; at any finite order the free-gluon term `X_free=2.954` and the toron rotor `(3/2)logβ_eff` dominate `1/8192`; finite-order truncation cannot produce the nonperturbative mass/holonomy gap.
   - Strong-coupling/polymer/character expansions converge at small bare `β_W` (`β_W≲0.3626` in v4 star windows; SZZ `β_W<1/12`), whereas along the principal tuning `β_N∼c₁log N→∞`; the expansion domain does not reach the principal trajectory. (They can supply a landing zone at strong coupling, not the principal point.)
   - Finite-volume Hamiltonian truncation / DMRG / series in a basis need a UV cutoff extrapolation and truncation-error bound; without those, they are numerical evidence.
   - Monte Carlo finite-size spectroscopy likewise gives statistical samples plus continuum extrapolation, not a certified inequality.
4. **Abstract completions can match finite evidence but fail `(B_tun)`.** Free massless lattice Maxwell/SU(2) gluons satisfy locality, gauge invariance, reflection positivity and continuum scaling but give `X≥0.5301`/`2.954` for every `s` (`COUNTEREXAMPLE`, B_ALONG_TUNING §5.1, X_PINNED_BOX §2); the simple reflection-positive PSTS `Z_N(n)=1+e^{-α_N|n|/N^4}` fails `(B_tun)` for every `t₀` when `α_N→0` (`COUNTEREXAMPLE`, B_ALONG_TUNING §5.2); deconfined 2+1D Z₂ gauge has `X(T)→log4` from topological flux degeneracy (checks.log §6). These are not SU(2) counterexamples-they prove that generic positivity/finite-size data cannot decide the inequality; actual SU(2) dynamics is needed.
5. **What would count as proof/disproof.** Proof: a rigorous renormalized Hamiltonian/spectrum at one fixed physical box `s` showing `z(s)+φ(s)≤δ` uniformly along `N` (via (P) plus a certified computation, or via FVC/gap+density estimates). Disproof: a rigorous uniform lower bound `z_N(s)+φ_N(s)>δ` for all `s` and all large `N` along the tuning (e.g. a massless phase or exact topological degeneracy). Neither exists for actual 4D SU(2). **Status: OPEN**; standard confinement expectations predict `(B_tun)` true, not false.

### 3.3 Relation to the standard one-box problem

This analysis is just the principal-scaling restatement of `(B_tun)`: the finite-`N` spectral identities (1.6), the exact threshold `δ`, and the conditional principal criterion (0.5) are equivalent formulations, not a new proof. The only new content is isolating the renormalized Hamiltonian/spectrum and showing exactly why a gapped continuum limit would automatically make `(B_tun)` true at large `s` (and why raw data/series cannot replace that input).

---

## 4. Tests on 2D/3D gauge and solvable models (checks.log)

### 4.1 Exact 2D Z₂ gauge in the principal scaling limit (`PROVED`)

On a spatial cycle of `n` links, the gauge-invariant Hilbert space has dimension 2 (holonomy `P=±1`); a one-step transfer calculation gives eigenvalues
\[
\lambda_+ =2^{2n}(\coshβ)^n,\qquad \lambda_-=2^{2n}(\sinhβ)^n,\qquad
r:=\frac{\lambda_-}{\lambda_+}=(\tanhβ)^n. \tag{4.1}
\]
Hence `X_n(T)=log(1+r^T)=log(1+(\tanhβ)^{nT})` (exact; matches the 2D Z₂ partition function). Principal scaling: take `n=2Ns`, `T=Ns`, and tune `tanhβ_N=e^{-σ_{\rm phys}/N²}` (i.e. `β_N≈log N`, the 2D analogue of (1.2)). Then exactly
\[
r^T=\exp\!\Bigl(-(2Ns)(Ns)\frac{\sigma_{\rm phys}}{N²}\Bigr)=e^{-2σ_{\rm phys}s²},\qquad
X_N(s)=\log(1+e^{-2σ_{\rm phys}s²}), \tag{4.2}
\]
independent of `N`; the physical lattice gap `E=-N\log r=2σ_{\rm phys}s` stays finite while `r→1`. For `σ_phys=1`, the threshold `X≤1/8192` is `s≥2.122599` (checks.log §5a). X is decreasing to `0`, so the 2D analogue of `(B_tun)` holds: the 2D Z₂ model is solvable and its principal scaling gives exact vacuum dominance at large box. Note that `β_N∼log N` alone does not obstruct `(B_tun)`; 2D Z₂ has the same logarithmic scaling and passes.

### 4.2 Exact 2D SU(2) heat-kernel gauge (`PROVED` formula / `NUMERICAL` sums)

From FVC_THEOREM §4.2.2, on the aspect `2:2:1` box (`L=2s`, `T=s`),
\[
X_{\rm SU(2)}(s)=\log\sum_{m\ge0}\exp\!\Bigl(-\frac{2\kappa s²}{3}m(m+2)\Bigr),\qquad \kappa=\sigma_{\rm phys}, \tag{4.3}
\]
with `m=1` the lightest flux state and gap `sΔ_flux=2κs²`. At `s=1` the full tower gives `X=0.1312` vs Z₂ `0.1269`; at `s≥2` the `m=1` term dominates and both agree to `10^{-12}`; the threshold is `s≥2.122599/√κ` (checks.log §5b). The principal scaling limit is exact and the 2D analogue of `(B_tun)` holds.

### 4.3 Exact 2+1D Z₂ gauge transfer matrices (`PROVED` finite matrix construction; `NUMERICAL` eigenvalues)

Using the exact cycle-basis transfer matrix `T_s` on spatial tori `2×2` (dim 32) and `2×3` (dim 128) (`report`/FVC construction, reproduced in `checks.py`), with `X(T)=log Tr(T_s/λ₀)^T` and gap `E₁=-log(λ₁/λ₀)`, checks.log §6 gives:

| spatial | β | gap E₁ | X(2) | X(4) | X(8) | X(16) |
|---|---:|---:|---:|---:|---:|---:|
| 2×2 | 0.2 | 3.159 | 6.22e-3 | **9.83e-6** | 2.67e-11 | ≈0 |
| 2×2 | 0.6 | 0.616 | 5.68e-1 | 1.71e-1 | 1.46e-2 | 1.05e-4 |
| 2×2 | 0.7605 | 0.261 | 9.60e-1 | 6.19e-1 | 2.40e-1 | 3.07e-2 |
| 2×2 | 0.8 | 0.213 | 1.03 | 7.24e-1 | 3.42e-1 | 6.57e-2 |
| 2×2 | 1.5 | 0.00709 | 1.37 | 1.35 | 1.32 | 1.26 |
| 2×3 | 0.2 | 3.156 | 4.77e-3 | **7.24e-6** | 1.86e-11 | ≈0 |
| 2×3 | 0.6 | 0.453 | 5.79e-1 | 1.77e-1 | 2.68e-2 | 7.17e-4 |
| 2×3 | 0.8 | 0.0727 | 1.09 | 8.22e-1 | 5.30e-1 | 2.79e-1 |
| 2×3 | 1.5 | 0.00829 | 1.37 | 1.36 | 1.33 | 1.28 |

(`2×3, β=0.2, T=4` matches FVC's `b_full=1.449×10^{-5}` via `b=2X(4)-X(8)`; `T=16` values below `1.22e-4` at β=0.2, near threshold at 2×2 β=0.6, slowly decaying near `β≈0.76`, and stuck near `log4=1.386` in the deconfined phase β=1.5.)

Reading: the exact spectral identity holds; in the confined gapped phase (`β=0.2`) `X(T)` drops below `1/8192` by modest `T`; near the self-dual/critical region (`β≈0.76-0.8`) the gap is small and `X` decays slowly; in the deconfined phase (`β=1.5`) four near-degenerate topological vacua keep `X(T)≈log4` - a concrete gauge counterexample to "all sectors gapped and positive twists imply small trace", and an indication that a gapless critical continuum limit (3D Ising CFT, the continuum limit of 2+1D Z₂ gauge at its self-dual point) would have `O(1)` dimensionless gaps and fail a `(B_tun)` analogue. Finite `2×2/2×3` matrices do not reach that continuum limit; the test is of the exact spectral mechanism and phase dependence, not a 4D claim.

### 4.4 Solvable rotor and free-gas benchmarks (`NUMERICAL`/`PROVED` formulas)

- **Rotor (0+1D on `T³/Z₂`):** table in checks.log §2 reproduces report: `X_rotor(x)` at `x=0.22463` (`s=0.05,C=0`) is `3.2828`; at `x=10.1095` it is `1/8192`. Using bare `β_N` instead of `β_eff` would give `x→0` and `X_tor→(3/2)logβ_N→∞` (`6.558, 10.011, 13.465` at `β=10,100,1000`), confirming report's uniformity correction.
- **Free massless SU(2) gluons:** `6∑_{n≠0}-log(1-e^{-π|n|})=2.9541078011` (checks.log §3); fails `(B°)` by `24198×`.
- **Free massive scalar gas on the aspect `2:2:2:1` box** (`X(ms)=∑_{n∈Z³}-log(1-e^{-√((ms)²+π²|n|²)})`): threshold `ms≥12.23745` for one scalar with zero mode; `ms≥13.46670` for three scalars; `ms≥14.19973` for six no-zero modes (reproduces X_PINNED_BOX §2.2 values).
- **Illustrative 4D SU(2) confining toy** (lightest `0++` scalar glueball gas with full momentum tower + seven flux ground states with energies `(1/2)z²|v_e|`, `z=2s√σ`; `NUMERICAL`/`CONJECTURE`, not data): for `r₀=m_{0++}/√σ=3.4, 3.6, 3.8, 4.0`, the box solving `X=1/8192` is `z_req=7.20, 6.80, 6.44, 6.12` (vs one-state `z₁=2\log(1/δ)/r₀=5.30, 5.01, 4.74, 4.51`; ratio `1.3581` set by scalar-gas threshold `ms=12.237`); adding five light `2++` states at `1.25 m₀` shifts `z_req` to `7.37, 6.96, 6.59, 6.26`. This quantifies the finite-volume momentum/multiplicity penalty hidden by a lowest-state estimate and gives the scale at which nonperturbative data would have to certify `(B°)`; it is not a prediction of the actual SU(2) spectrum.

---

## 5. Files, reproducibility, limitations

**`checks.py` / `checks.log`** (pure Python stdlib: `math`, `decimal` only; deterministic; ~18 s):
1. Constants `δ`, `log(1/δ)=9.0108523115`, log ratios, rotor threshold `x*=10.10954598`, `β_eff=0.024729`, `g²=161.753`.
2. Principal running table `β_eff(s)=c_1(C-\log s)`, N-independence check, bare-β vs effective-β rotor table.
3. Free-gas shell sums (`X_free=2.9541078011`), massive scalar thresholds.
4. Illustrative 4D glueball+flux spectral toy (`z_req` table, `z_req/z₁=1.3581`, sensitivity to `2++`).
5. Exact 2D Z₂ and 2D SU(2) principal-limit formulas and thresholds.
6. Exact 2+1D Z₂ transfer matrices `2×2`,`2×3` at five/four β values, spectra/gaps and `X(T)`.
7. Exact finite-spectrum identity `X=log(1+Σe^{-sE})`, Laplace-integral identity, monotonicity sample, and the certified-data criterion.

**Labels / limitations.**
- `PROVED`: finite-`N` spectral identity (1.6); exact threshold `X≤c ⇔ D≤δ`; center decomposition identities; exact 2D Z₂/2D SU(2) formulas and principal scaling results; exact finite 2+1D Z₂ matrix construction (eigenvalues numerical, double precision); free-gas formulas and rotor reduced-model identities.
- `PROVED-CONDITIONAL`: principal Hamiltonian/spectrum (1.9)-(1.15) and equivalence `(B_tun)⇔∃s X_cont(s)<1/8192`, conditional on (P) (continuum spectral convergence, **OPEN** for 4D SU(2)); certified data criterion Proposition 3.1.
- `PROOF SKETCH WITH GAPS`: identification of actual Wilson transfer with free gluons + holonomy rotor at weak box coupling; full renormalized holonomy potential `V_eff`; actual strong-coupling confining asymptotic (2.3)-(2.4) and the claim that a gapped continuum implies `(B_tun)`.
- `NUMERICAL`: all tables, thresholds, toy optimization, finite-matrix eigenvalues, free sums; 2+1D finite matrices are exact constructions but diagonalization is double precision.
- `COUNTEREXAMPLE`: massless free Maxwell/SU(2) gluons fail `(B_tun)` for every `s`; product-exponential PSTS fails; deconfined 2+1D Z₂ gauge has `X(T)≈log4>` threshold (finite/thermodynamic topological degeneracy); critical gapless CFT scaling would keep `X=O(1)`.
- **OPEN:** actual 4D SU(2) `(B_tun)`; existence (P) of the renormalized continuum Hamiltonian/spectrum and mass gap; uniform spectral/gap/density or FVC inputs; actual 4D glueball/torelon finite-volume spectrum and nonperturbative holonomy potential. No proof of `(B_tun)` and no actual-SU(2) counterexample is claimed; no a candidate result breakthrough is claimed.

**Final one-line status.** The principal box fixes a clean renormalized-Hamiltonian spectral problem `X_cont(s)=log(1+z+φ)≤1/8192`, but actual 4D SU(2) `(B_tun)` remains **OPEN**; finite-size data/series alone cannot decide it-only a certified continuum/gap theorem (or a uniform lower bound) can.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
