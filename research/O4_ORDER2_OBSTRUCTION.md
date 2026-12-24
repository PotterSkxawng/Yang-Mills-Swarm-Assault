# earlier report - O(4)-equivariant Taylor-order-2 quotient obstruction in the C19 `K_j`/`d_C=5` subtraction chain

**Slot:** earlier report (Exploitation Reserve, Campaign C19) · **Wave:** report · **Date:** 2026-12-23
**Reproducibility:** `the working archive report/checks.py` (pure Python 3 stdlib, deterministic, exact `fractions.Fraction`/integer arithmetic; no file reads, no floating point in any pass/fail predicate) → `the working archive report/checks.log`: **17 PASS / 0 FAIL** (9.5 s).
**Labels (strict):** `PROVED` = complete finite/exact theorem or certified finite computation checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model, never an actual Wilson statement unless stated; `OPEN`. Actual 4D SU(2) Wilson status is stated once at the end.

---

## 0. Verdict card

| Result | Statement | Label |
|---|---|---|
| **New O(4) theorem (sharpens earlier report)** | Let `S = Sym^2 R^4 ⊗ R^4` (dim 40), `V5 = L20 ⊗ Λ^2 R^4` (dim 120), `D F = im(∂: R^4⊗V4 → V5)` (dim 84), `Q = V5/DF` (dim 36). Exact character/invariant computation gives `dim Hom_{B4}(S,Q)=4`, `dim Hom_{B4+}(S,Q)=16`, `dim Hom_{SO4}(S,Q)=5`, and **`dim Hom_{O4}(S,Q)=1`**. Thus even full `O(4)` symmetry leaves a unique non-total-derivative degree-5 quotient channel at Taylor order `m=2`. | `PROVED` (exact rational certificate) |
| **Explicit O(4)-equivariant witness** | An explicit integer map `M_O4 ∈ Hom_{O4}(S,V5/DF)`, a concrete integer combination `ci` of 16 averaged `B4+`-equivariant maps, is nonzero in `Q`: on the source basis element `E_00 ⊗ e_1 ∈ Sym^2 R^4 ⊗ R^4`, its class reduces modulo `(Bianchi + DF)` exactly to `2904·(e_2⊗F_{02}⊗F_{01} + e_3⊗F_{03}⊗F_{01}) ≠ 0` in `Q`. | `PROVED` (explicit rational certificate) |
| **Consequence for `s07:prop:FT`** | Smith (`sec07.tex:2152-2175`) checks only the order-zero `m=0` degree-5 map `R^4 → V5` lands in `DF` (`Hom(R^4,Q)=0`) and writes `K_j = Σ_{m=0}^2 L^{m(j+1-N)}s^4 Σ_y (\tildeτ^{(m)}(∇^mχ)·W) + R^Tay` with `\tildeτ^{(m)}: Sym^m R^4⊗R^4 → F=V4`. At `m=2`, `Hom_{O4}(S,V4)=0` (central inversion; hence also `Hom_{B4}(S,V4)=0`), while `Hom_{O4}(S,Q)=1`. The `Q` channel survives at order `m=2` with scaling `L^{2(j+1-N)}`, cannot be integrated by parts onto `∇χ`, cannot be absorbed into `R^Tay` (order `≥3`, scaling `L^{3(j+1-N)}`), and is allowed by `B_4`/`O(4)` covariance and parity. This is a proof gap in the printed `(FT1)` reduction, independent of the analytic open inputs. | `PROVED` finite obstruction; abstract `COUNTEREXAMPLE` to the symmetry-only reduction |
| **Consequence for exact `d_C≤5` subtraction** | `Hom_{B4}(S,V5)=26 = 22 (DF) ⊕ 4 (Q)`; under `O(4)`, `Hom_{O4}(S,Q)=1`. Exact coincident subtraction of the `d_C=5` channel cannot be reduced to subtracting `DF`/low total derivatives alone: it must remove or annihilate the `Q` sector (at minimum this `O(4)`-equivariant `m=2` channel). Leaving a nonzero `d_C=5` `Q` channel gives `σ=7-min(5,w)=2` (critical, no `σ<2` margin) for every `w≥5`. | `PROVED` finite module consequence; OPE/subtraction input `OPEN` |
| **Consumer bridge** | Add one explicit term `Σ_y s^4 σ^{(2)}_{Q,j}(∇^2χ;V)` (or assume the actual `K_j` `Q`-component vanishes at `m=2`) to `s07:prop:FT`, and include the `Q` sector in exact `d_C≤5` subtraction. Then the existing conditional chain `(H-I1-ext)+(H-OPE-ext)'(incl. Q)+Floor(κ<1)` ⇒ `σ=1<2` ⇒ `(IB_η)` ⇒ `(FT)` ⇒ `thm:ward`/`F3` ⇒ (with `E`) scalar `E1` and Wightman reconstruction is unchanged. | `PROVED-CONDITIONAL`; actual inputs `OPEN` |

**Scope sentence (once):** all results above are exact finite representation/module theorems and explicit abstract counterexamples; no actual 4D SU(2) Wilson `(I1)`, weighted density floor, `R_ν`-frame OPE/coincident subtraction, `(I2)`, `E`, Ward/F3, scalar reconstruction, or mass gap is proved or refuted; Clay remains `OPEN`.

---

## 1. Exact module setup and exact quotient computation

All modules are real `B_4`-modules (`B_4` = 384 signed permutation matrices; `B_4+ = B_4 ∩ SO(4)`, order 192). They are identified with Smith's low-grade spaces as in `sec07.tex:2152-2175`:

- `R^4` vector (`dim 4`), `Λ²R^4` (`dim 6`);
- `V4 = Sym²(Λ²R^4) = F` frame space (`dim 21`);
- `L20 = (R^4⊗Λ²R^4)/Λ³R^4` (`dim 20`);
- `V5 = L20 ⊗ Λ²R^4 = fiveV_5` (`dim 120`, confirmed exact character at identity);
- `DF = im(∂: R^4⊗V4 → V5)` (`dim 84`; Smith quotes `dim D F=84`);
- `Q = V5/DF` (`dim 36`);
- source `S = Sym²(R^4) ⊗ R^4` (`dim 40`), the domain of Taylor-order-2 degree-5 coefficient maps.

**Explicit tensor model used by `checks.py`.** An element of `R^4⊗Λ²R^4⊗Λ²R^4` is a tensor `T_{μ,ab,cd}`, `μ∈{0,1,2,3}`, `(a,b),(c,d)` coordinate planes (6 each): 144 coordinates. The Bianchi subspace is `B = Λ³R^4 ⊗ Λ²R^4` (4 triples × 6 planes = 24 dimensions), spanned by `e_i⊗F_{jk} − e_j⊗F_{ik} + e_k⊗F_{ij}` tensored with each `F_{cd}`. The total-derivative subspace is `DF = {e_λ⊗F_A⊗F_B + e_λ⊗F_B⊗F_A}` for `λ∈{0..3}`, `A≤B` (84 vectors). Exact/modular rank computation gives

\[
\dim B=24,\qquad \dim DF=84,\qquad \dim(B+DF)=108,\qquad \dim V5/B=120,\qquad \dim Q=120-84=36,
\]

with `B ∩ DF = 0` (since `24+84=108`). The quotient map is `q(v) =` the 36 non-pivot coordinates of `v` reduced by the exact rational row-reduced basis of `B+DF`.

Exact characters over all 384 elements give (independently reproducing earlier report's `m=0..2` table and extending it):

\[
\begin{array}{c|cccc}
m & \operatorname{Hom}_{B_4}(S,V_4) & \operatorname{Hom}_{B_4}(S,V_5) & \operatorname{Hom}_{B_4}(S,DF) & \operatorname{Hom}_{B_4}(S,Q)\\ \hline
0&0&3&3&0\\
1&3&0&0&0\\
2&0&26&22&4\\
3&12&0&0&0\\
4&0&89&71&18
\end{array}
\]

plus `dim Hom_{B4}(S,Q)=4` and `dim Hom_{B4+}(S,Q)=16` at `m=2`; central signs `χ_{V4}(−I)=+21`, `χ_{V5}(−I)=−120`, `χ_{DF}(−I)=−84`, `χ_Q(−I)=−36`, source at `m=2` central sign `(−1)^{2+1}=−1`. At `m=1`, `Hom_{B4}(S,Q)=0`; at `m=2`, `Hom_{B4}(S,V4)=0`, so `m=2` is the minimal order with a quotient obstruction and there is no `B_4`-equivariant `\tildeτ^{(2)}:S→F`.

---

## 2. New theorem: the obstruction survives full O(4) symmetry

**Theorem (earlier report).** Let `S=Sym²R^4⊗R^4`, `Q=V5/DF` as above, with the natural `O(4)` actions. Then:

1. `dim Hom_{SO(4)}(S,Q)=5`, `dim Hom_{O(4)}(S,Q)=1`, and `dim Hom_{O(4)}(S,V4)=0`.
2. There exists an explicit integer matrix `M_O4: S→V5` (40 source basis vectors → 144 ambient coordinates) such that its composition with `V5→Q` is nonzero and `O(4)`-equivariant:
   \[
   \bar M_{O4}(\rho_S(R)x)=\rho_Q(R)\bar M_{O4}(x)\qquad(R\in O(4),\ x\in S).
   \]
3. Explicitly, writing the source basis as `E_{ij}⊗e_ν` (`E_{ii}=e_ie_i^T`, `E_{ij}=e_ie_j^T+e_je_i^T` for `i<j`; `i,j,ν∈{0,1,2,3}`),
   \[
   \bar M_{O4}(E_{00}\otimes e_1)
   =2904\,[\,e_2\otimes F_{02}\otimes F_{01}+e_3\otimes F_{03}\otimes F_{01}\,]\pmod{B+DF}\neq0,
   \]
   using the plane order `F_0=F_{01}, F_1=F_{02}, F_2=F_{03}`. The class is nonzero in `Q`; the reduced ambient representative has exactly two nonzero coordinates (`(μ,A,B)=(2,1,0)` and `(3,2,0)`), both equal to `2904`.

**Proof/certificate (`checks.py`, 17 PASS / 0 FAIL).**

- `B4+` averaging: average 16 independent seed maps over the 192 orientation-preserving signed permutations `B_4+`; the resulting integer maps span the full 16-dimensional `Hom_{B4+}(S,Q)` (rank 16 verified mod 1,000,003; each map is exactly `B4+`-equivariant and its image in `Q` is computed via exact rational reduction modulo `B+DF`).
- `SO(4)` constraints: impose `L_J M = M L_J^S` for the six Lie-algebra generators `J_{ab}` on the 16-dimensional span. Eleven independent exact rational rows (selected by mod-`P` rank and recomputed exactly over `Q` via the exact quotient projection) have rank 11 over `Q`, leaving exact nullspace dimension 5. Standard `SU(2)×SU(2)` branching gives the matching upper bound and decomposition:
  - `S|_{SO4}=(3/2,3/2)\oplus(3/2,1/2)\oplus(1/2,3/2)\oplus2(1/2,1/2)` (dims `16+8+8+8=40`);
  - `Q|_{SO4}=(3/2,3/2)\oplus(3/2,1/2)\oplus(1/2,3/2)\oplus(1/2,1/2)` (dims `16+8+8+4=36`);
  - hence `dim Hom_{SO4}(S,Q)=1+1+1+2=5`, so the exact rank is 11 and the nullspace is exactly `Hom_{SO4}(S,Q)`.
- Reflection: the exact reflection `r=diag(-1,1,1,1)∈B_4` acts on the 16-dimensional `B_4+` space by an exact rational `16×16` matrix (computed from `q(r·M)`); restricted to the 5-dimensional `SO(4)` nullspace it has fixed-space dimension exactly 1 over `Q`. Therefore `dim Hom_{O4}(S,Q)=1`; the unique (up to scalar) fixed map is obtained from the rational null vector `sol5=(43/279, 1, −157/279, 10/93, 1)` expressed in the 5 nullspace maps.
- The resulting integer combination of the 16 averaged maps is
  \[
  ci=(-38,-119,-836,119,662,-119,-1050,-855,-219,214,-414,43,279,-157,30,279).
  \]
  `M_O4 = Σ_i ci_i · map_i` has max entry `17184`. Exact rational reduction verifies `M_O4` is `SO(4)`-equivariant modulo `B+DF` for all six `J_{ab}` and all 40 source basis vectors, reflection-equivariant modulo `B+DF`, and nonzero in `Q` at the explicit witness above. Hence it is `O(4)`-equivariant (and in particular `B_4`-equivariant in `Q`) and the class is nonzero. ∎

**Sharpness / relation to earlier report.** earlier report independently found `Hom_{B4}(S,Q)=4` and the `26=22+4` split at `m=2`; earlier report confirms this table and proves that `O(4)` symmetry reduces the obstruction space from 4 (`B4`) to exactly 1 (not 0). The four `B4`-equivariant channels and the five `SO(4)`-equivariant channels are different subspaces of the 16-dimensional `B4+` space: their intersection is the unique `O(4)` channel. Thus the quotient obstruction is not a lattice-`B4` artifact.

---

## 3. Abstract counterexample and the exact gap in `s07:prop:FT`

Smith `sec07.tex:2152-2175` correctly observes at Taylor order zero that `Hom_{B4}(R^4,V5)=Hom_{B4}(R^4,DF)=3`, so every order-zero degree-5 coefficient lands in `DF`; and `DF={∂_λ⟨F_A,F_B⟩}` are total derivatives summed by parts onto `∇χ`. The printed expansion is

\[
K_j(V_{j+1})=\sum_{m=0}^{2}L^{m(j+1-N)}s_{j+1}^4\sum_{y}\bigl(\tildeτ_j^{(m)}(\nabla^mχ^{(\nu)})\cdot W\bigr)+R^{\rm Tay}_j,
\qquad \tildeτ_j^{(m)}:\operatorname{Sym}^mR^4\otimes R^4\to F,
\]

with `‖R^Tay_j‖≤C‖χ‖_{C^3}L^{3(j+1-N)}‖K_j‖`. At `m=2`:

- `Hom_{B4}(S,V4)=Hom_{SO4}(S,V4)=Hom_{O4}(S,V4)=0` by central inversion (source sign `−1`, `V4` sign `+1`). Hence no equivariant `\tildeτ^{(2)}` can carry any order-2 degree-5 term.
- `Hom_{B4}(S,V5)=26`; 22 land in `DF` and can be integrated by parts once onto `∇^3χ` (order 3, same scaling as `R^Tay`), but the 4-dimensional `B4` quotient (1-dimensional `O4` quotient) cannot: `Q` has no total-derivative preimage, and the surviving term scales as `L^{2(j+1-N)}`, strictly larger than the claimed `L^{3(j+1-N)}` remainder.
- Parity does not kill it: central inversion has eigen `−1` on both source (`Sym²⊗R^4`) and `Q` (`χ_Q(−I)=−36`).

**Explicit abstract counterexample (`COUNTEREXAMPLE`, not actual Wilson).** Define a degree-`≤5`, linear-in-`χ`, `B_4`/`O_4`-covariant local jet-polynomial coefficient `K` whose degree-5 Taylor expansion has only the `m=2` term with coefficient map `M_O4` (all other Taylor coefficients zero). It satisfies every algebraic hypothesis used in the printed reduction (degree `≤5`, joint `B_4` covariant, central-inversion parity, vanishing of `m=0`/`m=1` quotient), yet it is not representable as `Σ_{m=0}^2 L^{m(j+1-N)}s^4Σ_y(\tildeτ^{(m)}(∇^mχ)\cdot W)+R^Tay` with `\tildeτ^{(m)}:S→F` and `R^Tay=O(L^3)`: its `m=2` `Q` component is nonzero and order 2. This does not assert that the actual Wilson `K_j` has nonzero `Q`-component; that remains `OPEN`.

**Two valid repairs.**

1. **(Structural, preferred)** Add the quotient term
   \[
   \sum_y s_{j+1}^4\,\sigma^{(2)}_{Q,j}\bigl(\nabla^2χ^{(\nu)};V_{j+1}(y)\bigr),
   \qquad \sigma^{(2)}_{Q,j}\in\operatorname{Hom}_{O4}(S,Q)\otimes(\text{degree-5 words}),
   \]
   with its own covariance/boundedness estimate (or verify that the actual Ward-source lattice `K_j` projects to zero in this 1-dimensional `O4` quotient).
2. **(Vanishing hypothesis)** Assume explicitly that the actual `K_j` at Taylor order 2 has zero `Q`-component. This is a new finite-dimensional input not supplied by `B_4`/`O(4)` symmetry, gauge invariance, or `P_{\le5}` alone.

Either repair preserves the channel-power theorem and conditional chain; neither is proved for actual Wilson here.

---

## 4. Consumer bridge: exact `d_C≤5` subtraction must include the `Q` sector

The allowed low-grade OPE space is `{0,4,5}` with `fiveV_4=V4` (`dim 21`) and `fiveV_5=V5` (`dim 120`); `DF` is only `84` dimensions. The 36-dimensional quotient `Q` is a genuine non-total-derivative part of the `d_C=5` channel. The theorem above shows that even after imposing full `O(4)` covariance, one nonzero `m=2` `Q` channel survives.

- If only `DF` is subtracted from `fiveV_5`, a leftover `d_C=5` `Q` channel contributes raw exponent `σ=7-min(5,w)=2` for every `w≥5` (critical: lattice `β_N a^{0}` times logs; no `σ<2` margin), so `(IB_η)` for every `η>0` fails to follow.
- If exact coincident subtraction removes the entire `fiveV_5` including `Q` (as `{0,4,5}` in earlier report/earlier report/earlier report already demands), the existing exact channel theorem gives `σ=1<2` for `w≥7` (and `σ=1` with critical log for hypothetical `w=6`), and `(H-OPE-ext)'(iii)` must explicitly cover the `Q` sector at `m≥2`.
- The corrected conditional implication chain is
  ```
  (H-I1-ext) + (H-OPE-ext)'(incl. Q-sector subtraction)
      + corrected s07:prop:FT decomposition (σ_Q^(2) term, or Q-component vanishing on K_j)
      + floor κ<1 + (H-OPE-unif)
    ⇒ σ=1<2 ⇒ (IB_η) ⇒ (FT) ⇒ thm:ward / F3
    ⇒ [with E = Hypothesis 10.16] scalar E1 on D_0 ⇒ scalar Wightman reconstruction.
  ```
  Unchanged open leaves: `(I1)`, weighted/pointwise density floor, `(H-I1-ext)`, `(H-OPE-ext)` including `Q`, `(H-OPE-unif)`, `E`, nonscalar/frame hypotheses and actual Wilson mass gap. Labels: finite module theorems `PROVED`; chain `PROVED-CONDITIONAL`; actual Wilson `OPEN`.

---

## 5. Red-team audit and constants check

- **Independent implementation:** `checks.py` uses no imports from earlier report or any upstream slot; exact characters over all 384 signed permutations and exact rational row reduction over `Q`; modular arithmetic only to select independent rows/maps and then recomputed/verified exactly (pivot sets match mod `P`).
- **Inherited constants checked:** Smith's quoted dimensions `dim fiveV_4=21`, `dim fiveV_5=120`, `dim D F=84`, and `Hom_{B4}(R^4,Q)=0` all reproduce exactly. earlier report's `m=0..4` table and `26=22+4` split reproduce exactly. The channel exponents `σ=max(7-w,7-d_C+κ)`, critical `d_C=5` value `σ=2`, and minimal subtraction set `{0,4,5}` are unchanged from earlier report/earlier report/earlier report/earlier report.
- **No overclaim:** the unique `O(4)` obstruction is an algebraic statement about the space of covariant degree-≤5 jet-polynomial coefficient maps. It is not a statement that the actual Wilson Ward source `T_jI_j` has nonzero `Q`-projection. The explicit `K` with nonzero `Q` component is an abstract finite/kinematic counterexample to a symmetry-only reduction, not a counterexample to Wilson `(FT1)` or to Smith's theorem conditional on the missing OPE/subtraction inputs.
- **Companion C19 emerging results (context only):** earlier report's contact-space count `dim Hom_{B4}(Λ²,End(V19))=10` with canonical orbit 3 and 7-dimensional noncanonical gap is a separate finite obstruction in the frame-`F3` gate (`s08:F3`), not used in the proof above. earlier report's `B_4` quotient obstruction is contained in (and sharpened by) Theorem earlier report.

**Final labels:** finite module theorem and explicit witness `PROVED`; abstract counterexample to symmetry-only `K_j` reduction `COUNTEREXAMPLE`; corrected consumer chain `PROVED-CONDITIONAL`; actual 4D SU(2) Wilson inputs and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
