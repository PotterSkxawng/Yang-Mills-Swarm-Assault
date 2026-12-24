# earlier report - Sharp block-spin obstruction, exact minimal fibre dimension, and repair of C03's all-`L` spectral claim

**Slot:** earlier report (Exploitation Reserve: Toron / fixed-box / CTL) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ADJUDICATION`/`ERRATUM` are audit flags. The counterexample is in finite-group `Z_2` lattice gauge theory, **not** an actual 4D SU(2) Wilson counterexample. Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E` and mass gap remain `OPEN`; no top-tier/a candidate result or Clay claim.

---

## 0. Verdict at a glance

1. **Adjudication of a live C03 conflict (`COUNTEREXAMPLE`/`ERRATUM`).** earlier report refutes the literal all-`L` straight-path spatial-link spectral identity `spec_{≠0}(T_{B_L A}(S))=spec_{≠0}(T_A(LS)^L)` on the coarse spatial-link Hilbert space for `d≥2` (already for `Z_2` Wilson). This directly contradicts the `PROVED` statements still asserted in **earlier report §C3 eq. (2.5)**, **earlier report §4**, **earlier report §1 item 3 / Theorem B proof**, and **`campaigns/report/C03/DOSSIER.md` C4**. Those claims must be repaired (replacement below). The valid core is earlier report Proposition 2.1 (`PROVED` partition-function and twisted-sector equivariance) plus fibre/OS-operator version Corollary 2.3. The C03 consumer DAG edges at **partition-function/twist level** survive; operator-level spectral/gap identifications on the coarse spatial-link space do not.

2. **New general dimension theorem (`PROVED`).** For `Z_2` Wilson on a periodic lattice with `d` spatial dimensions, block factor `L≥2`, coarse spatial side `S≥1`, and every `β>0`, the gauge-invariant spatial-link dimensions are
   \[
   \dim\mathcal H_{S}^{(d)}=2^{(d-1)S^d+1},\qquad
   \dim\mathcal H_{LS}^{(d)}=2^{(d-1)(LS)^d+1}.
   \]
   The fine transfer operator `T_A(LS)` is positive definite (invertible), and for every `d≥2` one has `dim H_{LS} > dim H_S`; the partition identity forces `Z_{coarse}(M)=2^{cM}\operatorname{Tr}(T_A(LS)^{LM})`, whose power traces have `dim H_{LS}` nonzero eigenvalues counted with multiplicity, impossible for an operator on the coarse spatial-link space. Hence the naive spectrum identity fails for **all** `L≥2,S≥1,β>0` when `d≥2` (earlier report gave `L=2,S=1`). For `d=1` the dimensions coincide (`=2`) and the mechanism disappears; at `L=2,S=1,e^β=4` we certify the blocked coarse transfer matrix explicitly with eigenvalues `17^4/32,15^4/32 = 8(2\coshβ)^4,8(2\sinhβ)^4`, so `spec(T_{B_2A}(1))=spec(8T_A(2)^2)` holds exactly there.

3. **Sharpening earlier report's dimension bound (`PROVED` exact certificate; `ERRATUM`/refinement).** In the exact 2+1D `Z_2` example (`spatial 2×2`, `L=2`, `S=1`, `e^β=4`, `T=DWD` on the 32-dimensional gauge-invariant electric-flux space), exact integer characteristic polynomials over `Q` (no mod-`p` step) give:
   - exact minimal linear-recurrence orders of the four flux-sector coarse trace sequences: `(5,5,5,3)`, and total sequence: `11` (confirming earlier report's mod-`p` orders over `Q`);
   - the four sector blocks and `T` are positive definite, so their nonzero eigenvalues counted with algebraic multiplicity sum to `8` per sector and `32` total. Power traces determine the nonzero spectrum with algebraic multiplicity (via `log det(I-zT)=Σ Tr(T^m)z^m/m`). Therefore **any** linear operator (in particular any positive trace-class fibre/OS operator) reproducing the blocked partition/twist traces has exact minimal dimension **`32` total and `8` per flux sector**, not merely `≥11` / `≥5`. earlier report's `≥11` / `≥5` are valid recurrence-order lower bounds but not sharp dimension bounds; correct/replace them by `32` / `8`.

4. **Repair package for C03 (`PROVED`).**
   - Retain **partition-function/twisted identities** (`earlier report` Prop. 2.1) as the all-`L`, all-`Z_2^3`-sector statement.
   - Replace every claim of the form `spec(T_{B_LA}(S))=spec(T_A(LS)^L)` on the coarse spatial-link space by the **fibre/OS (or partition-function-defined) operator** statement (earlier report Cor. 2.3 / our Theorem 1).
   - In earlier report Theorem B, the equality `E_{e,j}^{(N_0,s_0)}(A_K)=E_{e,j}^{(N_K,s_0)}(A_{W,β})` used in the proof must be defined via the fibre/OS operator (or partition-function traces); it is false on the naive coarse spatial-link space in `d≥2` finite-group gauge. The abstract trace-norm/fractional-moment theorem A and the `T`-invertibility/`(P)` rank criterion survive on the corrected operator.
   - The `X/ψ` free-energy scaling from partition functions (`(B_tun)` consumer path) is unaffected.

5. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Nothing below proves or refutes actual-Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, or a mass gap; the results are finite-group lattice gauge exact mathematics plus an audit repair.

---

## 1. The conflict and adjudication

earlier report Theorem 2.2 proves that for `Z_2` Wilson at `L=2`, coarse spatial side `S=1`:

- 4D spatial `2^3`: fine gauge-invariant dimension `2^{24-7}=131072`, `T_A(2^3)` invertible;
- coarse spatial `1^3`: dimension `2^3=8`;
- exact partition identity `Z_{(2^3)\times 2M}=Z_{(1^3)\times M}(B_2A)` forces the coarse trace sequence to equal `Tr((c\,T_A(2^3)^2)^M)`, which has `131072` nonzero eigenvalues counted with multiplicity; no operator on an `8`-dimensional space can do that (Fredholm determinant/Newton identities).
- Exact 2+1D `Z_2` certificate at `e^β=4`: fine spatial `2×2` transfer `T` is invertible on `32` states (four flux sectors of dimension `8`), while naive coarse spatial `1×1` flux sectors are `1`-dimensional each; blocked trace sequences have recurrence order `>1` in every sector and order `11` total.

Meanwhile the following still assert the opposite as `PROVED`:

- **earlier report §C3 eq. (2.5):** `spec_{≠0}(T_A(LS)^L)_e = spec_{≠0}(T_{\mathcal B_L A}(S))_e` and energy equality for any positive gauge-invariant action with trace-class transfer operators.
- **earlier report §4:** exact rational block/Schatten identity `r_i^c=(r_i^f)^L`, verified only on the toy `P=(I+J)/5` and 2D `Z_2` partition identities (not a blocked `d≥2` spatial-link operator).
- **earlier report §1 item 3 and Theorem B proof:** "sectorwise nonzero spectra and energies match identically on exact rescaled tori" and `E_{e,j}^{(N_0,s_0)}(A_K)=E_{e,j}^{(N_K,s_0)}(A_{W,β})`.
- **C03 dossier C4:** cites earlier report, earlier report, earlier report C3, earlier report §4 as `PROVED`.

**Adjudication (`ADJUDICATION`; earlier report upheld).** The partition/twisted identities are `PROVED`; the spatial-link operator spectral identity is `COUNTEREXAMPLE` (finite-group `Z_2` Wilson lies in the stated general-action scope) and cannot be used as stated for C03 Theorem B or public claims. Our independent exact certificate (`certify.py`) reproduces earlier report's transfer matrix, sector decomposition, recurrence orders and adds exact charpolys/positive definiteness; no gap was found in earlier report's rank/Fredholm argument. The misstatement is the operator interpretation of the coarse trace sequence, not the finite-sample/rigidity/AP theorems or the one-time `(B_tun)` path.

---

## 2. Proofs

### Theorem 1 (spatial-dimension threshold; `PROVED`)

Let `A` be `Z_2` Wilson on a periodic spatial torus of `d` spatial dimensions and integer temporal period, `L≥2`, `S≥1`, `β>0`. Let `T_A(K)` denote the standard electric-basis transfer operator on gauge-invariant spatial-link wavefunctions of spatial side `K` (in the convention `T=DWD` of earlier report, where `D=∏_{spatial\ plaquettes}(cI+sF_p)`, `c=cosh(β/2)`, `s=sinh(β/2)`, `W` diagonal with link weights `2coshβ,2sinhβ>0`, and temporal-link factor `2^{V}` per time step, `V=K^d`).

1. **Dimension formula.** On `S^d`, `V=S^d`, `E=dS^d`; the `Z_2` vertex gauge action on edge fields has image of dimension `V-1` on the connected torus graph, so the number of gauge orbits (equivalently the gauge-invariant spatial-link Hilbert-space dimension) is
   `\dim\mathcal H_S =2^{E-(V-1)}=2^{(d-1)S^d+1}`.
   (For `d=1`: `2`, one state per spatial electric flux, matching the transfer diagonalization; for `d=2,S=1`: `4`; `S=2`: `32`; for `d=3,S=1`: `8`; `S=2`: `131072`.)
2. **Invertibility/positivity.** For `d≥2`, spatial plaquettes exist; each factor `cI+sF_p` is symmetric positive definite (involution `F_p` has eigenvalues `±1` giving `c±s=e^{±β/2}>0`; distinct plaquette flips commute as XOR masks), so `D` is symmetric positive definite. `W` is strictly positive diagonal. Hence `T_A(K)=DWD` is symmetric positive definite and invertible.
3. **Dimension obstruction.** The exact straight-path partition identity gives, for all `M≥1`,
   `Z_{S^d×M}(B_LA)=Z_{(LS)^d×LM}(A) = (2^{?})^{M}\operatorname{Tr}(T_A(LS)^{LM}) = \operatorname{Tr}((c(A,L,S,d)\,T_A(LS)^L)^M)`
   for a positive scalar `c` fixed by the temporal-link factor convention. If an operator `T'` on `\mathcal H_S` satisfied `\operatorname{Tr}(T'^M)=Z_{S^d×M}(B_LA)` for all `M≥1` (the naive spatial-link transfer identity), then by the log-determinant identity `\operatorname{Tr}(T'^m)=\operatorname{Tr}((cT_A(LS)^L)^m)` for all `m≥1` forces the nonzero eigenvalues of `T'` and `cT_A(LS)^L` to agree with algebraic multiplicity. The latter is invertible on `\dim\mathcal H_{LS}` dimensions, giving `\dim\mathcal H_{LS}` nonzero eigenvalues, while `T'` has at most `\dim\mathcal H_S`. For `d≥2` and `L≥2`, `(LS)^d>S^d`, so `\dim\mathcal H_{LS}>\dim\mathcal H_S`, contradiction. This holds for every `L≥2,S≥1,β>0` (and for every finite abelian centre group by replacing `2` with `q`).
4. **`d=1` exception.** Here `\dim\mathcal H_S=\dim\mathcal H_{LS}=2` (one state per spatial flux `e∈{0,1}`). The one-step `Z_2` transfer is diagonal with eigenvalues `(2\coshβ)^S,(2\sinhβ)^S`; the blocking partition identity gives a `2×2` blocked transfer operator with eigenvalues `2^{(L^2-1)S}(2\coshβ)^{L^2S}` and `2^{(L^2-1)S}(2\sinhβ)^{L^2S}`. At `L=2,S=1,e^β=4`, explicit enumeration of the blocked action on the `1×2` coarse torus (`2^{16}` fine configs of the `2×4` torus) gives coarse action weights `A'(0,0,0,0)=4498787329/1024=(67073/32)^2`, `A'(0,0,1,0)=264196=514^2`, hence blocked transfer matrix
   `T_{B_2A}(1)=\begin{pmatrix}67073/32&514\\514&67073/32\end{pmatrix}`
   with eigenvalues `83521/32=17^4/32` and `50625/32=15^4/32`, exactly `spec(8T_A(2)^2)`. Thus the failure mechanism is genuinely `d≥2`, not a universal feature of blocking. `∎`

### Theorem 2 (exact 2+1D spectrum and sharp minimal dimension; `PROVED` certified computation)

In the exact 2+1D `Z_2` example of earlier report (`spatial 2×2`, `L=2`, `S=1`, `e^β=4`, rational `c=5/4,s=3/4`, `2\coshβ=17/4`, `2\sinhβ=15/4`):

- `T=DWD` is a `32×32` rational symmetric positive definite matrix, block diagonal in the four electric-flux sectors `(0,0),(0,1),(1,0),(1,1)` of dimension `8` each.
- Exact integer characteristic polynomials (computed from exact power sums and Newton identities after clearing the common denominator `2^{27}`) yield
  \[
  \deg\operatorname{sf}(\chi_{T_{(0,0)}})=\deg\operatorname{sf}(\chi_{T_{(0,1)}})=\deg\operatorname{sf}(\chi_{T_{(1,0)}})=5,\qquad
  \deg\operatorname{sf}(\chi_{T_{(1,1)}})=3,
  \]
  and `\deg\operatorname{sf}(\chi_T)=11`, with all four determinants strictly positive.
- Because `T` and its principal flux blocks are positive definite, `T_e^2` has the same number of distinct positive eigenvalues as `T_e`; the coefficients (algebraic multiplicities) in every trace sequence `\operatorname{Tr}((256T_e^2)^M)=Σ_i m_i λ_i^m` are positive integers. Hence these squarefree degrees are exactly the minimal linear-recurrence orders over `Q`: `(5,5,5,3)` sectorwise, `11` total (no mod-`p` inference needed).
- Since `256T^2` is positive definite on `32` dimensions (and `256T_e^2` on `8`), the log-determinant identity forces any linear operator with the same blocked partition traces for all `M≥1` to have at least `32` nonzero eigenvalues counted with multiplicity (`8` per flux sector). Thus the exact minimal trace-realization dimension is `32` total and `8` per sector; earlier report's `≥11`/`≥5` are sharpened. `∎`

---

## 3. Certified computation summary (`certify.py` → `certify.log`: 17 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, reads no files. Sections:

- Exact `2+1D` `Z_2` transfer `T=DWD` on the `32`-state divergence-free electric-flux space; exact rational entries; symmetry; four `8`-state flux blocks; common denominator `2^{27}`.
- Exact integer charpolys per sector via exact power sums + Newton identities; constant terms nonzero and positive definite; exact squarefree degrees `5,5,5,3`; product charpoly squarefree degree `11`.
- Exact dimension formula checks for `d=1,2,3` (`L=2,3,4`, `S=1,2,3`): equality `2=2` at `d=1`, strict inequality at `d=2,3`.
- Exact enumeration of the blocked `1×2` coarse action (`2^{16}` fine configs) at `L=2,S=1,e^β=4`; temporal-holonomy invariance; exact transfer matrix entries and eigenvalues matching `8(2\coshβ)^4,8(2\sinhβ)^4`.
- Summary line `ALL CHECKS PASSED`.

Reproduce from the repository root: `python3 the working archive report/certify.py`.

---

## 4. Consumer bridge and required repairs

1. **C03 dossier C4 / earlier report C3 / earlier report §4 / earlier report §1 item 3, Theorem B proof:** replace the `PROVED` spatial-link spectrum identity with:
   - `PROVED`: partition-function and twisted-sector partition-function identities `Z_{S^d×M}(B_LA)=Z_{(LS)^d×LM}(A)`, same centre label all `L≥2` (earlier report Prop. 2.1);
   - `PROVED-CONDITIONAL`/`PROVED`: the fibre/OS or partition-function-defined operator spectral identity on the enlarged boundary Hilbert space (earlier report Cor. 2.3; Theorem 1 above explains the failure on the naive coarse spatial-link space for `d≥2`);
   - `COUNTEREXAMPLE`: finite-group `Z_2` Wilson `d≥2` (all `L≥2,S≥1,β>0`; explicit 2+1D rational certificate, exact minimal dimension `32`/`8`).
2. **earlier report Theorem B:** state the conclusions on the corrected fibre/OS operator (or define `R_K` via partition-function traces with `(M_q)` uniform fractional moments); its abstract Theorems A, B and the `(P)` rank/infinite-rank criterion remain valid after this relabeling. Do not assert `E_{e,j}` equality on the coarse spatial-link space.
3. **Downstream unaffected:** `(B_tun) ⇔ Smith E` / `X,ψ` free-energy scaling uses partition functions and is unchanged; `(CTL) ⇔ (U)+(V)` and AP/Müntz-Blaschke results are abstract trace-level statements and unchanged. Actual 4D SU(2) Wilson inputs remain `OPEN`.
4. **Public text:** do not publish "spectral equivariance on coarse spatial-link Hilbert space" as a proved theorem; publish only partition/twisted equivariance and the fibre/OS repair, with the finite-group `Z_2` counterexample clearly scoped away from actual 4D SU(2) Wilson.

**Final labels once:** Theorem 1 (dimension obstruction `d≥2`, `d=1` explicit transfer realization), Theorem 2 (exact charpolys, recurrence orders `(5,5,5,3)`, minimal dimension `32`/`8`), and the conflict adjudication/repair are `PROVED`/`COUNTEREXAMPLE` in the stated finite-group `Z_2` lattice-gauge class; earlier report's `≥11`/`≥5` dimension wording is refined/`ERRATUM` (not sharp); actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap `OPEN` (Clay unsolved).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
