# Exact blocked transfer operators: fibre/OS reconstruction, finite-abelian memory ceilings, and a certified 2+1D Z2 minimal-dimension witness

## Integrator card

- **Exact claims and labels:**
  1. **Fibre/OS transfer-operator theorem (`PROVED`, operator-lattice identity).** For a positive gauge-invariant lattice gauge action with transfer operator `T_A(LΛ_s)` along time, every integer straight-path block factor `L >= 2`, and every centre sector `e`, the exact blocked transfer operator is the positive operator on the **fine spatial-boundary fibre Hilbert space**
     \[
     \mathbb{T}^{\mathrm{fibre}}_{A,L} := T_A(L\Lambda_s)^L \qquad\text{on}\qquad \mathcal H_{L\Lambda_s},
     \]
     whose powers reproduce all blocked torus partition functions and twisted sector traces:
     \[
     \operatorname{Tr}\bigl(P_e(\mathbb{T}^{\mathrm{fibre}}_{A,L})^M\bigr)
     = Z^{\,e}_{\mathcal B_L A}(M\times\Lambda_s)
     = Z^{\,e}_{A}(LM\times L\Lambda_s)\quad(M\ge1),
     \]
     and whose sector nonzero spectrum is the `L`-th power of the fine sector spectrum, with algebraic multiplicities:
     `spec_{≠0}(\mathbb{T}^{fibre}_{A,L})_e = (spec_{≠0}(T_A(LΛ_s))_e)^L`.
     This is the canonical enlarged-boundary-memory/fibre-OS operator for the exact coarse action; it requires no coarse spatial-link transfer matrix. Along a floor-compatible ray it gives the exact identity of coarse and fine transfer energies/traces and therefore the correct operator formulation of ray `(RG-LIM)`.
  2. **General finite-abelian dimension and memory-order ceiling (`PROVED` finite-group theorem; `COUNTEREXAMPLE` to the literal coarse spatial-link spectral identity).** For finite abelian gauge group `G=Z_q` with `q` prime (in particular `Z_2`), spatial dimension `n>=2`, spatial torus `S^n`, and every `L>=2`, the gauge-invariant coarse spatial-link Hilbert space has dimension `q^{(n-1)S^n+1}`, while the fine fibre space has dimension `q^{(n-1)(LS)^n+1}`; the dimension ratio is exactly
     \[
     q^{(n-1)(L^n-1)S^n}.
     \]
     If the fine transfer operator is nonsingular (verified below for the 2+1D Z2 testbed and reported for the 4D Z2 testbed; for Z2 Wilson gauge at finite `β` the transfer matrix is nonsingular), **any** operator `\widetilde T` on a hidden space whose powers reproduce `Z_{\mathcal B_L A}(M\times S^n)` for all `M>=1` must satisfy
     `dim(hidden space) >= q^{(n-1)(LS)^n+1}`;
     the fibre operator on `\mathcal H_{(LS)^n}` attains this bound. In particular the naive coarse spatial-link operator is impossible for every `n>=2`, `L>=2`, `S>=1`. A Markov-order-`r` operator built on `r` consecutive coarse spatial-link slices has dimension `q^{r((n-1)S^n+1)}`, giving the exact lower bound
     \[
     r\ge \left\lceil \frac{(n-1)(LS)^n+1}{(n-1)S^n+1}\right\rceil .
     \]
     Examples: 4D Z2 `L=2,S=1`: ratio `2^{14}=16384`, `r>=ceil(17/3)=6`; 2+1D Z2 `L=2,S=1`: dims `32` vs `4`, `r>=ceil(5/2)=3`; 4D Z2 `L=2,S>=2`: `r>=8=L^3`; large-`S` ceiling `r>=L^n`. For `n=1` (2D) the dimensions are equal (`q` vs `q`), so there is no dimension obstruction, consistent with the exact 2D weight-powering class.
  3. **Certified exact 2+1D Z2 minimal-dimension witness (`PROVED` + exact finite computation).** For 2+1D Z2 Wilson gauge on spatial torus `2x2` blocked by `L=2` to `1x1`, with rational weight `u=e^{-2β}=1/2`, the exact integer-scaled `32x32` transfer matrix `T_int=2^{12}T` is strictly positive and invertible (determinant nonzero modulo `1000000007` and `998244353`). Its blocked trace sequence `b_m=Tr(T_int^{2m})` has exact minimal scalar recurrence order `11` (exact Hankel determinant `H_11 != 0`, and the exact matrix polynomial `P(T_int^2)=0`), confirming the previously reported order `11`. However, because torus partition functions are **traces**, trace powers determine `det(I-xA)`; since `deg det(I-xT_int^2)=32`, any hidden operator reproducing the blocked torus traces for all `M>=1` has dimension at least `32`. The `32`-dimensional fibre operator `T_int^2` attains this bound (`minimal hidden dimension = 32`), the coarse `1x1` spatial-link space has dimension `4`, and a coarse-slice memory operator needs order `r>=3` (`4^2=16<32<=4^3=64`). The larger number `32` (vs recurrence order `11`) is exactly the effect of eigenvalue multiplicities invisible to scalar recurrence order but forced for a trace realization.
  4. **Actual 4D SU(2) Wilson scope (`OPEN`).** Actual principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain **OPEN**. This report proves exact operator-lattice identities, finite-abelian dimension/memory obstructions, and an exact 2+1D Z2 certificate; it does not prove or refute any actual 4D SU(2) Wilson principal-box limit and does not promote a finite-group or adjacent-dimension result to it.
- **Scope:** exact blocked transfer-operator reconstruction in any spatial dimension; finite abelian `Z_q` (`q` prime, in particular `Z_2`) gauge-invariant dimensions and memory ceilings for `n>=2`; certified exact rational 2+1D Z2 Wilson finite-torus matrix computation. The finite-group dimension theorem does not apply to compact continuous SU(2) (whose spatial-link Hilbert space is infinite-dimensional); for SU(2) the fibre/OS theorem is the valid operator definition and actual Wilson RG-LIM remains OPEN.
- **Constants:** 4D Z2 `L=2,S=1` fine/coarse exponents `17/3`, dimensions `2^17=131072` vs `2^3=8`, ratio `2^14=16384`, memory lower bound `ceil(17/3)=6`; 2+1D Z2 `L=2,S=1` exponents `5/2`, dimensions `2^5=32` vs `2^2=4`, memory lower bound `ceil(5/2)=3`; `4^2=16<32<=64=4^3`; 4D Z2 `L=2,S>=2` memory bound `8=L^3`, limit `L^n`; rational weight `u=1/2`, scaling `2^12=4096`; primes `1000000007`, `998244353`; exact recurrence order `11`, minimal hidden trace dimension `32`.
- **Files:** `REPORT.md` (this note); `checks.py` -> `checks.log` (`SUMMARY PASS=43 FAIL=0`, pure Python 3 standard library, deterministic, no file reads, no network).
- **One-line public summary:** The exact blocked transfer operator is the `L`-th power of the fine transfer operator on the fine boundary fibre; for finite abelian gauge in spatial dimension at least two no smaller coarse spatial-link operator can reproduce the blocked torus trace sequence, with sharp memory-order lower bounds and an exact certified 2+1D Z2 minimal-dimension witness.
- **Opening exploited:** the prior exact coarse-operator dimension counterexamples (4D Z2 and 2+1D Z2) and the open deliverable to define the coarse operator rigorously via the fibre/OS transfer operator; prior all-`L` straight-path partition-function/twisted-sector identity and aligned-plane centre twist intertwining (all `L>=2`); prior exact floor-alignment ray theorem and 2D exact coarse-action weight-powering/ray `(RG-LIM)` classification; prior order-`11` 2+1D Z2 blocked trace recurrence/Hankel obstruction.
- **Ledger item moved:** principal-box campaign item on `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance. It is sharpened from two finite counterexamples plus the partition-function repair to: (a) the proved fibre/OS operator theorem; (b) a general finite-abelian dimension and memory-order ceiling for all `n>=2`, `L>=2`, `S>=1`; (c) an exact certified minimal-hidden-dimension and memory-order computation for 2+1D Z2. Actual 4D SU(2) Wilson `(RG-LIM)/(FV-LIM)` remains `OPEN`.

---

## 1. Setting and inherited exact identities

Let `Λ` be a spatial torus (in the principal-box problem, the spatial lattice on three directions) and let `A` be a positive gauge-invariant lattice gauge action on the spacetime torus `(Z/MZ)\times Λ`, with transfer operator `T_A(Λ)` along the time direction (a positive trace-class operator for compact Wilson actions on a finite torus; a positive matrix for a finite gauge group). Write `Z_A(M\times Λ)=Tr T_A(Λ)^M`.

For an integer `L>=2`, let `Q_L` be the straight-path block map
\[
V_{y,\mu}=\prod_{j=0}^{L-1} U_{L y+j e_\mu,\mu},
\]
and let `\mathcal B_L A` be the exact pushforward action defined by integrating `e^{-A(U)}` over the fibre `Q_L^{-1}(V)` with the conditional Haar measure. The inherited exact partition-function/twisted-partition-function identity (disintegration of Haar measure; finite-group counting version) is
\[
Z_{\mathcal B_L A}(M\times\Lambda)=Z_A(LM\times L\Lambda),\qquad
Z^{k}_{\mathcal B_L A}(M\times\Lambda)=Z^{k}_A(LM\times L\Lambda)
\tag{1.1}
\]
for every `M>=1`, every `L>=2`, every centre character/twist `k` (aligned-plane centre twist `C_k^{fine}(Lc)` satisfies `Q_L C_k^{fine}(Lc)=C_k^{coarse}(c)Q_L` for every `L>=2`, even or odd). The alignment hypothesis on the geometry is `T_{LN}=L T_N` in the principal-box notation; along a floor-compatible ray `N_K=L^K N_0` this holds for all `K` iff `N_0 s\in\mathbb Z`.

The inherited floor-aligned transfer identities for a single block step are
\[
E_{e,j}^{(LN_0,s)}(\mathcal B_L A)=E_{e,j}^{(N_0,s)}(A),\qquad
L_{e,N_0}^{(s)}(t;\mathcal B_L A)=L_{e,LN_0}^{(s)}(t;A)
\tag{1.2}
\]
for every sector `e`, level `j` and `t>0`. Iterating along a floor-compatible ray `N_K=L^K N_0`, with `A_K^{(N_0)}=\mathcal B_L^K A_{\beta_{N_K}}`, gives
\[
L_{e,N_0}^{(s)}(t;A_K^{(N_0)})=L_{e,N_K}^{(s)}(t;A_{\beta_{N_K}}).
\tag{1.3}
\]
The unresolved issue after the finite dimension counterexamples was the **operator** interpretation: the literal coarse spatial-link operator `T_{\mathcal B_L A}(S)` on the coarse gauge-invariant spatial Hilbert space does not carry the spectrum in spatial dimension `>=2`. The next section gives the exact replacement.

---

## 2. Fibre/OS transfer-operator theorem (`PROVED`)

**Theorem 1 (blocked fibre transfer operator).** Let `L>=2` and let `Λ_s` be a spatial torus with gauge-invariant boundary Hilbert space `\mathcal H_{\Lambda_s}`. Assume `A` has a well-defined positive transfer operator `T_A(\Lambda_s)` on `\mathcal H_{\Lambda_s}` (finite matrix, or trace-class operator on a finite torus for compact Wilson actions). Define the **fibre/OS blocked transfer operator**
\[
\boxed{\ \mathbb T^{\mathrm{fibre}}_{A,L}:=T_A(L\Lambda_s)^L\quad\text{on}\quad \mathcal H_{L\Lambda_s}.\ }
\tag{2.1}
\]
Then for every integer `L>=2`, every `M>=1`, and every centre sector `e` (with `P_e` the centre Fourier projection),
\[
\boxed{\ \operatorname{Tr}\bigl(P_e(\mathbb T^{\mathrm{fibre}}_{A,L})^M\bigr)
= Z_{\mathcal B_L A}^{\,e}(M\times\Lambda_s)
= Z_A^{\,e}(LM\times L\Lambda_s),\ }
\tag{2.2}
\]
and, with algebraic multiplicities,
\[
\boxed{\ \operatorname{spec}_{\ne0}\bigl(\mathbb T^{\mathrm{fibre}}_{A,L}\bigr)_e
=\bigl(\operatorname{spec}_{\ne0}(T_A(L\Lambda_s))_e\bigr)^L.\ }
\tag{2.3}
\]
Equivalently, every coarse transfer eigenvalue of `\mathcal B_L A` in sector `e` is the `L`-th power of a fine transfer eigenvalue in the same sector, and the coarse energies satisfy `E_{e,j}^{(N_0,s)}(\mathcal B_L A)=E_{e,j}^{(LN_0,s)}(A)` as in (1.2).

**Proof.** For integers `M`, the trace of the right side of (2.1) to the `M`-th power is
\[
\operatorname{Tr}\bigl((T_A(L\Lambda_s)^L)^M\bigr)
=\operatorname{Tr}\bigl(T_A(L\Lambda_s)^{LM}\bigr)
=Z_A(LM\times L\Lambda_s)
=Z_{\mathcal B_L A}(M\times\Lambda_s),
\]
where the last equality is (1.1). Inserting the centre projection `P_e=(1/|K|)\sum_k \chi_e(k) C_k` (or Fourier inversion over the finite centre `K`) and using the aligned-plane twist identity `Q_L C_k^{fine}(Lc)=C_k^{coarse}(c)Q_L` term by term gives the sector version `Tr(P_e(\mathbb T^{fibre}_{A,L})^M)=Z^e_{\mathcal B_L A}(M\times\Lambda_s)=Z^e_A(LM\times L\Lambda_s)`. Since two finite-dimensional (or trace-class) operators with equal trace powers `Tr X^M` for all `M>=1` have the same nonzero spectrum with algebraic multiplicities (for finite matrices this is the Newton-identity/generating-function argument: `-x d/dx log det(I-xX)=\sum_{M>=1}Tr(X^M)x^M` determines the characteristic polynomial up to the zero eigenvalue; for trace-class operators the same Lidskii/Dunford-Schwartz identity applies to the nonzero eigenvalues), taking `X=T_A(L\Lambda_s)` and `X^L` gives (2.3). The diagonalisation of `T_A`'s action on the eigenvalue `\lambda` gives eigenvalues `\lambda^L` with the same Jordan block sizes (hence same algebraic multiplicities) under the `L`-th power map. QED.

**Remark 2.1 (what the fibre space is, and what it is not).** `\mathcal H_{L\Lambda_s}` is the gauge-invariant `L^2` space of spatial-link configurations on the fine spatial torus `L\Lambda_s` at a coarse time boundary (equivalently, coarse spatial links together with the internal spatial fibre data of one blocked slab). It is the boundary-memory Hilbert space generated by one blocked time step. It is **not** the gauge-invariant spatial-link Hilbert space `\mathcal H_{\Lambda_s}` of the coarse torus; identifying the two is exactly the invalid step exposed by the 4D/2+1D finite-group dimension counterexamples. Equation (2.3) says that `\mathbb T^{\mathrm{fibre}}_{A,L}` is the canonical Markov-order-`dim` fibre transfer operator for the exact pushforward `\mathcal B_L A`; no nearest-neighbour coarse spatial-link operator is asserted.

**Remark 2.2 (ray RG-LIM reformulation).** Along a floor-compatible ray `N_K=L^K N_0` (`N_0 s\in\mathbb Z`), the exact coarse action `A_K=\mathcal B_L^K A_{\beta_{N_K}}` has fibre operator
\[
\mathbb T^{\mathrm{fibre}}_{A_K,L^K}
=\bigl(T_{A_{\beta_{N_K}}}(L^K\Lambda_{N_0})\bigr)^{L^K}
=T_{A_{\beta_{N_K}}}(\Lambda_{N_K})^{L^K},
\]
with `\mathbb T^{\mathrm{fibre}}_{A_K,L^K}` acting on the fine boundary space `\mathcal H_{\Lambda_{N_K}}`. Its sector traces are exactly the fine-box traces in (1.3), so `(RG-LIM)` along the ray is precisely convergence of the finite traces of these fibre operators (all `e,t>0`). This is a structural reformulation, not a proof of convergence: actual 4D SU(2) Wilson `(RG-LIM)` remains OPEN.

---

## 3. Finite-abelian dimension and memory-order ceiling (`PROVED` / `COUNTEREXAMPLE`)

Let `G=\mathbb Z_q` with `q` prime (in particular `q=2`), spatial dimension `n>=1`, and spatial torus `S^n` with `S>=1` lattice sites in each direction. There are `V=S^n` vertices and `E=n S^n` spatial links. Gauge transformations `G^V` act on link configurations `G^E`; on a connected graph the image of the incidence map has size `q^{V-1}` (the kernel is the constant gauge transformations, size `q`; for `V=1` with only self-loops the image has size `1=q^{V-1}`). Hence the number of gauge orbits, i.e. the dimension of the gauge-invariant spatial-link Hilbert space `\mathcal H_{S^n}`, is
\[
\dim\mathcal H_{S^n}
=\frac{q^{E}}{q^{V-1}}
=q^{\,nS^n-S^n+1}
=q^{\,(n-1)S^n+1}.
\tag{3.1}
\]
The fine spatial torus `(LS)^n` has dimension `q^{(n-1)(LS)^n+1}`. For `n>=2`, `L>=2`, `S>=1`,
\[
\frac{\dim\mathcal H_{(LS)^n}}{\dim\mathcal H_{S^n}}
=q^{\,(n-1)(L^n-1)S^n}>1.
\tag{3.2}
\]
For `n=1` the two dimensions are both `q` (the spatial gauge-invariant data are just the Polyakov holonomy), so there is no dimension mismatch; this is exactly the dimension reason why the 2D exact weight-powering class works.

**Theorem 2 (hidden-dimension and memory-order lower bound).** Let `G=\mathbb Z_q` (`q` prime), `n>=2`, `L>=2`, and let `A` be a positive gauge-invariant action on the torus `(Z/MZ)\times (LS)^n` whose fine transfer operator `T:=T_A((LS)^n)` is nonsingular (for Z2 Wilson gauge at finite `β` this is the standard nonsingular quantum transfer matrix; it is verified exactly for the 2+1D testbed in §4, and was reported invertible for the 4D Z2 testbed). Put `B:=T^L` on `\mathcal H_{(LS)^n}`. Then:

1. **No coarse spatial-link operator:** there is no operator `\widetilde T` on `\mathcal H_{S^n}` (dimension `q^{(n-1)S^n+1}`) satisfying
   \[
   \operatorname{Tr}(\widetilde T^M)=Z_{\mathcal B_L A}(M\times S^n)
   \qquad\text{for all }M\ge1.
   \]
2. **Sharp hidden-dimension bound:** any finite-dimensional operator `\widetilde T` on any hidden space `\mathcal K` satisfying `\operatorname{Tr}(\widetilde T^M)=Z_{\mathcal B_L A}(M\times S^n)` for all `M\ge1` obeys
   \[
   \boxed{\ \dim\mathcal K\ \ge\ \dim\mathcal H_{(LS)^n}=q^{(n-1)(LS)^n+1}.\ }
   \tag{3.3}
   \]
   The fibre operator `B=T_A((LS)^n)^L` on `\mathcal H_{(LS)^n}` attains equality; hence the minimal trace-realizing hidden dimension is exactly `q^{(n-1)(LS)^n+1}`.
3. **Markov memory-order bound:** an operator constructed on `r` consecutive coarse spatial-link slices has dimension `(\dim\mathcal H_{S^n})^r=q^{r((n-1)S^n+1)}`. Therefore necessarily
   \[
   \boxed{\ r\ \ge\ \left\lceil\frac{(n-1)(LS)^n+1}{(n-1)S^n+1}\right\rceil .\ }
   \tag{3.4}
   \]

**Proof.** For any finite-dimensional `X`, the formal identity
\[
-\frac{x\,d}{dx}\log\det(I-xX)=\sum_{M\ge1}\operatorname{Tr}(X^M)x^M
\tag{3.5}
\]
shows that the trace powers `M>=1` uniquely determine the polynomial `det(I-xX)` (with constant term `1`). By Theorem 1, `Tr(B^M)=Z_{\mathcal B_L A}(M\times S^n)` for all `M>=1`. If `\widetilde T` on `\mathcal K` has the same trace powers, (3.5) gives `det(I-x\widetilde T)=det(I-xB)` as polynomials. Since `T` is nonsingular, so is `B=T^L`, and `\deg\det(I-xB)=\dim\mathcal H_{(LS)^n}` (all eigenvalues nonzero, counted with algebraic multiplicity). The degree of `det(I-x\widetilde T)` is at most `\dim\mathcal K`, proving (3.3) (and (1) since the coarse dimension is strictly smaller by (3.2)). Equation (3.4) is the specialisation `q^{r((n-1)S^n+1)} >= q^{(n-1)(LS)^n+1}`, with `dim(\mathcal H_{S^n}^{\otimes r})=(\dim\mathcal H_{S^n})^r`. QED.

**Table of exact values (checked in `checks.py` A).**

| Model | `n` | `L` | `S` | fine dim | coarse dim | ratio | memory bound |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4D Z2 torus `2^3 -> 1^3` | 3 | 2 | 1 | `2^17=131072` | `2^3=8` | `2^14=16384` | `ceil(17/3)=6` |
| 4D Z2 torus `4^3 -> 2^3` | 3 | 2 | 2 | `2^129` | `2^17` | `2^112` | `ceil(129/17)=8` |
| 4D Z2 torus `3^3 -> 1^3` | 3 | 3 | 1 | `2^55` | `2^3` | `2^52` | `ceil(55/3)=19` |
| 2+1D Z2 torus `2^2 -> 1^2` | 2 | 2 | 1 | `2^5=32` | `2^2=4` | `2^3=8` | `ceil(5/2)=3` |
| 1D (2D gauge) spatial cycle | 1 | any | any | `2` | `2` | `1` | `1` (no obstruction) |

In 4D with `L=2`, the bound (3.4) equals `6` at `S=1` and `8=L^3` for every `S>=2`; generally its large-`S` limit is `L^n`, the number of fine spatial sites per coarse spatial site in the spatial lattice direction (`L^n`). For `n=2,L=2,S=1` the exact trace-realizing bound is `32/4=8`, i.e. `r>=3`; the scalar recurrence order alone would give only `11` distinct eigenvalues and `r>=2`, which is weaker-§4 shows the trace constraint forces dimension `32`.

**Remark 3.1 (relation to inherited counterexamples and to 2D).** The 4D Z2 `L=2,S=1` dimension pair `131072` vs `8` and the 2+1D Z2 pair `32` vs `4` are the `n=3,S=1,L=2` and `n=2,S=1,L=2` entries of (3.1)-(3.2); Theorem 2 extends them to every finite abelian `Z_q` (`q` prime), every `n>=2`, every `L>=2`, every `S>=1`, and upgrades the obstruction from full spectral identity to the weaker trace-sequence requirement. The `n=1` equality explains why 2D exact blocking (where the gauge-invariant spatial Hilbert space is only the `q`-dimensional Polyakov holonomy space) has no such obstruction. This theorem is a finite-group statement; for compact continuous SU(2) the spatial-link Hilbert space is infinite-dimensional and no dimension count applies.

---

## 4. Certified exact 2+1D Z2 minimal-dimension witness

### 4.1 Exact model and transfer matrix

Take 2+1D Z2 lattice gauge theory on the spatial torus `S_x=S_y=2` (4 vertices, 8 spatial links; gauge group `Z_2^4` with global constant kernel of size 2, orbits of size `2^3=8`, hence `256/8=32` gauge-invariant spatial link configurations). Let the spatial plaquettes at time slice `t` contribute `u` per unsatisfied plaquette and the spacetime plaquettes in a slab between slices `t` and `t+1` contribute `u` per unsatisfied plaquette, with the rational choice
\[
u=e^{-2\beta}=\frac12\qquad(\beta=\tfrac12\log 2).
\]
This is an exact positive anisotropic Wilson slab transfer matrix with rational entries. Concretely, on orbit representatives `\sigma,\sigma'`,
\[
T_{\sigma,\sigma'}=u^{\,\#\mathrm{sp}(\sigma)}
\sum_{\tau\in\mathbb Z_2^{4}}
u^{\,\#\mathrm{ts}(\sigma,\sigma',\tau)},
\tag{4.1}
\]
where `sp(σ)` counts the 4 spatial plaquettes with XOR product `1`, and `ts(σ,σ',τ)` counts the 8 spacetime plaquettes (one for each vertex and each of the two spatial directions) with XOR product `σ_{v,i}\oplus σ'_{v,i}\oplus τ_v\oplus τ_{v+e_i}=1`. The sum over the four temporal links `τ_v` is gauge-invariant under independent gauge transformations of `σ,σ'` after re-indexing `τ`, so `T` descends to the 32-dimensional gauge-orbit space and `Tr T^M=Z(M\times 2\times2)`.

Because at most `4+8=12` plaquettes occur in one slab, `T_int:=2^{12}T` is an integer `32x32` matrix. `checks.py` B builds `T_int` from first principles (orbit enumeration, plaquette counts, temporal-link sums) and verifies:

- `dim = 32` gauge orbits, each of size `8`; `T_int` strictly positive.
- `det(T_int) mod 1000000007 != 0` and `det(T_int) mod 998244353 != 0`; hence `det(T_int)!=0` and `T` is nonsingular.
- Exact traces `b_m:=Tr(T_int^{2m})` for `m=1..24` (these are `2^{24m}Z_{\mathcal B_2 A}(m\times 1\times1)`, the blocked integer-time partition functions on the coarse `1x1` spatial torus).

The first values (exact integers) are:
```
b_1 = 4876442128
b_2 = 21135786911792898112
b_3 = 97021547947139639971918037248
b_4 = 445806086879340102337803442595246113792
```
(and further values in `checks.log`).

### 4.2 Exact recurrence, Hankel determinant, and matrix certificate

Berlekamp-Massey over the rationals on `b_1..b_24` returns exact linear complexity
\[
\boxed{L_{\mathrm{rec}}=11}
\]
with characteristic coefficients `C=[1, c_1,\dots,c_{11}]` (printed in `checks.log`). The check verifies:

- the recurrence `b_m+\sum_{i=1}^{11} c_i b_{m-i}=0` on all available terms `m>=11` (13 independent exact identities);
- the exact `11x11` Hankel determinant `det(b_{i+j})_{0<=i,j<=10}` is nonzero (computed by exact integer Bareiss elimination), so no shorter scalar recurrence exists; the minimal scalar recurrence order is exactly `11`;
- the exact matrix polynomial identity
  \[
  P(B)=B^{11}+c_1 B^{10}+\cdots+c_{11}I=0,\qquad B:=T_{\mathrm{int}}^2,
  \]
  holds entrywise as an integer matrix identity (after clearing denominators). In particular all eigenvalues of `B` are roots of the degree-11 polynomial `P`, while `B` is invertible, so `spec(B)` consists of at most (in fact exactly, by `L_rec=11`) 11 distinct nonzero eigenvalues, with algebraic multiplicities summing to `dim=32`.

This recovers and certifies from first principles the previously reported order-`11`/nonzero `5x5` Hankel obstruction, and strengthens it to an exact all-M recurrence and `11x11` Hankel certificate.

### 4.3 Why the minimal hidden dimension is `32`, not `11`

The recurrence order `11` is the minimal dimension of a general scalar linear system `u^T A^m v` producing the sequence. A transfer operator partition function is **not** a general matrix element: it is the trace `Tr(A^m)`. Equation (3.5) then gives:

- `B=T_int^2` is nonsingular and `32x32`, so
  `\deg\det(I-xB)=32`;
- if any matrix `\widetilde T` on a `d`-dimensional hidden space has `Tr(\widetilde T^m)=Tr(B^m)` for all `m>=1`, then `\det(I-x\widetilde T)=\det(I-xB)`, forcing `d>=32`.

Therefore the minimal hidden dimension is exactly
\[
\boxed{\dim_{\min}=32,}
\]
attained by the fibre operator `B=T_A(2\times2)^2` on the 32-dimensional fine boundary fibre Hilbert space `\mathcal H_{2\times2}`. The naive coarse `1x1` spatial-link space has dimension `4`; no `4x4` matrix can reproduce the blocked trace sequence. A Markov-order-`r` operator built on `r` consecutive coarse spatial-link slices has dimension `4^r`, so
\[
4^1=4<32,\qquad 4^2=16<32\le64=4^3\quad\Longrightarrow\quad \boxed{r\ge3.}
\]
This is a concrete exact instance of Theorem 2 (`n=2,L=2,S=1`), and it shows that the fibre operator on the fine boundary space is not merely a convenient construction but is dimension-minimal.

---

## 5. Reproducibility and coverage

From this report's package directory:

```sh
python3 checks.py > checks.log
```

`checks.log` records `SUMMARY PASS=43 FAIL=0` and `ALL CHECKS PASSED`, deterministic, pure Python 3 standard library, no file reads, no network. Coverage:

- **A (dimensions / memory ceiling):** GF(2) incidence rank `V-1` and dimension exponent `(n-1)S^n+1` for `n=1,2,3` and `S=1,2,3`; exact 4D Z2 `131072` vs `8`, ratio `16384`, `r>=6`; 2+1D Z2 `32` vs `4`, `r>=3`; ratio exponent formula `(n-1)(L^n-1)S^n` for representative `(n,L,S)`; 4D Z2 `L=2` memory bounds `S=1..8 = [6,8,8,8,8,8,8,8]` and limit `L^3=8`.
- **B (exact transfer matrix):** gauge-orbit enumeration/dimension `32`; positive integer-scaled `T_int=2^{12}T`; invertibility mod `1000000007` and `998244353`; exact traces `b_m`; BM self-tests; BM order `11`; exact recurrence on available terms; exact `H_11 != 0` by Bareiss; exact matrix polynomial `P(T_int^2)=0`; `4^2<32<=4^3`; positivity of blocked fibre traces.
- **C (BM self-tests):** Fibonacci and geometric-sum recurrence order/coefficient checks.

**Label summary.** Theorem 1: `PROVED` (exact operator-lattice identity). Theorem 2: `PROVED` finite-group dimension/determinant theorem; `COUNTEREXAMPLE` to the literal coarse spatial-link transfer identity in `n>=2`. §4: `PROVED` + exact rational computation/certificates. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
