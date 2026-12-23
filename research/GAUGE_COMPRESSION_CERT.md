# Certified compression/frontier computation for full vs gauge-invariant H2, exact β=0 2D Z2 spectra, and rational m=1/2 boundary witnesses

**Role:** Campaign C15, Computation/Certification E2

## 0. Verdict at a glance

1. **Exact full-vs-gauge-invariant H2 splitting (`PROVED`).** On any finite lattice with gauge-invariant μ', gauge averaging is an exact reducing compression, but **full-space H2 is not equivalent to gauge-invariant H2**: full-space H2 holds iff gauge-invariant H2 holds *and* `C_A >= C_A^{gd} := 1/λ_gd`, where `λ_gd = inf σ(L'|_{(A')⊥})`. Thus the full-space frontier is `(max(C_A^{gi}, C_A^{gd}), C_B^{gi}(C_A))`. This corrects the equivalence sentence in PURE_GAUGE_MODES Thm. 2.1(2) (their operator compression remains `PROVED`).
2. **Exact β=0 Fourier diagonalization of 2D Z2 H2 on 4×2 and 4×4 (`PROVED`, exact integer/Fraction enumeration).** At m=tanh β=0 the whole gauge-invariant cycle space (512 states on 4×2; 131072 states on 4×4) is diagonal. Exact frontiers: 4×2 `C_A^{min}=1, C_B^{sep}=1, min S(1,1)=0`; 4×4 `C_A^{min}=1/2, C_B^{sep}=1, min S(1,1)=0`. The exact feasible regions are `{C_A>=1, C_B>=1}` (4×2) and `{C_A>=1/2, C_B>=1}` (4×4); minimum products 1 and 1/2. These reproduce a prior report's m=0 numbers exactly and correct its scanned "best product" (0.53) to the exact boundary value 1/2 at `(C_A,C_B)=(1/2,1)`.
3. **Exact gauge-dependent gap and explicit full-space counterexample (`PROVED`/`COUNTEREXAMPLE`).** At β=0 on both tori, `λ_gd=1` exactly, so `C_A^{gd}=1`. On the 4×4 torus the pair `(C_A=1/2,C_B=1)` is feasible on `A'` but fails on full `L²` (explicit gauge-dependent single-link character: `Q_A=Q_f=||f||²`, `(1/C_A)Q_A=2||f||²>Q_f`). This is a gauge artifact, not a physical fibre obstruction.
4. **Exact rational m=1/2 boundary witnesses on 4×2 (`PROVED` certificate by exact evaluation).** Among the 511 nontrivial cycle characters, exact evaluation gives `C_B^{sep} >= 273/257` (S=21760,4352), `C_A^{min} >= 273/289` (S=8704), and `min S(1,1)` witness `S=21760` with `(Q_f-Q_A-Q_B)/Var = -32/273 < 0`; `S=4352` gives `-346800/6010459`. These are exact rational proofs of `S(1,1)` failure at m=1/2; an earlier campaign's full gauge-invariant optima (`C_B≈1.12451`, `S11≈-0.22290`) remain `NUMERICAL`.
5. **Certificates and corruption tests (`PROVED` check harness).** Exact mode tables, rational witness tables, two corruption tests (bad block pairing gives forbidden `Q_B>Q_f`; sign flip of the S11 numerator), and machine-checkable assertions are in `corruption_tests.log` (`ALL CERTIFICATES VERIFIED`).

## 1. Full-space vs gauge-invariant H2: exact splitting theorem

Let `Ω=G^E`, μ' gauge-invariant, `R'` the gauge-group average, `A'=Ran R'`, and `A'_0=A'∩{μ'-mean 0}`. Let `U F=F∘c`, `Q=UU*`, `P=I-Q`, `T_c=UL_cU*`, `L'=(1/n'^d)Σ_x(I-P'_x)`. Recall `Q_A(f)=Var(f|c)=⟨Pf,f⟩`, `Q_f(f)=E'_{n'}(f)=⟨L'f,f⟩`, `Q_B(f)=E_n^c(E[f|c])`.

**Theorem 1.1 (`PROVED`, full/gauge splitting).** Suppose `P'_x,Q,T_c,L'` commute with `R'` (the compression identity of PURE_GAUGE_MODES Thm. 2.1(1)). On mean-zero `L²(μ')=A'_0 ⊕ (A'_0)⊥`:
1. For `f∈(A'_0)⊥`, `Qf=0` and `T_c f=0`, hence `P f=f`; the H2 inequality reduces to `(1/C_A)||f||² <= ⟨L'f,f⟩`.
2. Define `λ_gd:=inf σ(L'|_{(A'_0)⊥})` and `C_A^{gd}:=1/λ_gd` (∞ if `λ_gd=0`), and let `C_A^{gi}:=sup_{f∈A'_0} Q_A(f)/Q_f(f)`, `C_B^{gi}(C_A):=inf{C_B: Q_f-Q_A/C_A-Q_B/C_B>=0 on A'_0}`. Then the **full-space** H2 feasible set is exactly
   \[
   \{(C_A,C_B): C_A\ge \max(C_A^{gi},C_A^{gd}),\quad C_B\ge C_B^{gi}(C_A)\}.
   \]
3. Consequently full-space H2 ⇒ gauge-invariant H2 with the same constants; the converse fails unless `C_A^{gd}<=C_A^{gi}`.

*Proof.* (1) `Q=UU*` with `U:A^c→A'`. For `f∈(A'_0)⊥`, for every `F∈A^c`, `⟨U*f,F⟩_{μ^c}=⟨f,UF⟩_{μ'}=0` since `UF∈A'`; so `U*f=0` and `Qf=0`; then `T_cf=0` and `Pf=f`. (2) The quadratic H2 inequality splits orthogonally into its `A'_0` part (defining `C_A^{gi},C_B^{gi}`) and its `(A'_0)⊥` part (equivalent to `(1/C_A)I <= L'`, i.e. `C_A>=C_A^{gd}`). Constants are in the common kernel. ∎

**Erratum / clarification.** PURE_GAUGE_MODES Theorem 2.1(2) states that restricting the H2 inequality (2.2) to `A'` is equivalent to the full-space inequality on all `L²(μ')`. The compression is exact in the direction used there (operators preserve/reduce `A'`; all gauge-invariant constants are unchanged), but the full-space equivalence is false at the same `(C_A,C_B)` whenever `C_A^{gd}>C_A^{gi}`; Theorem 1.1 gives the exact extra term. At finite positive density on a finite torus `λ_gd>0` (no nonconstant function measurable w.r.t. every cube exterior), but it is generally not ≥`1/C_A^{gi}`.

## 2. Exact β=0 Fourier theorem and certified tables for 2D Z2

At m=0 (β=0) the fine measure is product Haar. Let `E=2LxLy`, `V=LxLy`, cycle space `Z_1=ker ∂_1` of dimension `E−V+1` (9 on 4×2, 17 on 4×4). The functions `χ_S(U)=∏_{e∈S}U_e` for cycles `S` form an orthonormal basis of `A'_0 ∪ {1}`. Let `k(S)` be the number of fine cubes `x` whose block `x+[0,n')²` meets the base set of `S`; let `T` be the coarse cycle with `S=B^T T` when `S∈im B^T`, and `h(T)` the number of coarse `n`-cubes meeting the base set of `T`.

**Theorem 2.1 (`PROVED`, β=0 diagonalization).** With `m=0`, `n'=2`, `n=1`:
\[
Q_f(\chi_S)/\|\chi_S\|^2 = k(S)/n'^2,\qquad
Q_A(\chi_S)/\|\chi_S\|^2 = \mathbf 1_{S\notin im B^T},\qquad
Q_B(\chi_S)/\|\chi_S\|^2 = \mathbf 1_{S\in imB^T}\, h(T)/n^2.
\]
*Proof.* Conditional expectation `P'_x` on an independent link set keeps `χ_S` iff `S` has no link inside `V_x`, else sends it to 0; averaging `(I-P'_x)` gives the fraction of cubes meeting `S`, `k(S)/n'^2`. `Qχ_S=χ_S` iff `S` is in the row space `im B^T` of the linear block map `B`; otherwise 0. For `S=B^T T`, `χ_S(c)=χ_T(c)`, and the coarse `n=1` cube form keeps `χ_T` on cubes disjoint from `T`. ∎

**Exact 4×4 mode classes** (`z2_cycle_m0.log`; 131072 cycles, 13 distinct `(λ_f,λ_A,λ_B)` classes; counts sum to 131071 nonzero cycles):

| `λ_f=k/4` | `λ_A` | `λ_B` | count | witness mask |
|---:|---:|---:|---:|---:|
| 2 | 0 | 2 | 4 | 15 |
| 2 | 1 | 0 | 20 | 1610620930 |
| 5/2 | 1 | 0 | 32 | 805363713 |
| 11/4 | 1 | 0 | 96 | 1342226435 |
| 3 | 0 | 3 | 4 | 286326799 |
| 3 | 1 | 0 | 120 | 4026572805 |
| 13/4 | 1 | 0 | 528 | 160465008 |
| 7/2 | 0 | 2 | 2 | 1141967875 |
| 7/2 | 1 | 0 | 2158 | 53534736 |
| 15/4 | 0 | 3 | 12 | 1426064131 |
| 15/4 | 1 | 0 | 9092 | 3274743828 |
| 4 | 0 | 4 | 9 | 3855 |
| 4 | 1 | 0 | 118994 | 1699799090 |

**Exact 4×2 mode classes** (512 cycles, 5 classes):

| `λ_f` | `λ_A` | `λ_B` | count | witness mask |
|---:|---:|---:|---:|---:|
| 1 | 0 | 1 | 2 | 4352 |
| 1 | 1 | 0 | 2 | 8704 |
| 3/2 | 1 | 0 | 20 | 24610 |
| 2 | 0 | 2 | 5 | 15 |
| 2 | 1 | 0 | 482 | 12513 |

**Corollary 2.2 (exact frontiers, β=0).** Mode-by-mode feasibility `λ_f >= λ_A/C_A + λ_B/C_B` gives:
- 4×2: feasible iff `C_A>=1, C_B>=1`; `C_A^{min}=1`, `C_B^{sep}=1`, `min S(1,1)=0`, min product `1`.
- 4×4: feasible iff `C_A>=1/2, C_B>=1`; `C_A^{min}=1/2`, `C_B^{sep}=1`, `min S(1,1)=0`, min product `1/2` at `(1/2,1)`.
These are exact, matching a prior report's m=0 extrema. an earlier campaign's scanned best product `0.52998` on 4×4 was a grid artifact: the boundary point `(1/2,1)` itself is feasible (at `C_A=1/2` the only tight modes have `λ_B=0`; at `C_B=1` the tight modes have `λ_A=0`).

**Theorem 2.3 (gauge-dependent gap; `PROVED`).** At m=0, in full `L²` every link-character `χ_S` (`S` any nonempty link subset) has `Q_f(χ_S)/||χ_S||² = k(S)/n'^2 >= 1`, because each link base lies in exactly `n'^2` translates of the cube. A single link attains `k=n'^2`, so `λ_gd=1` and `C_A^{gd}=1` on both 4×2 and 4×4. (At general β, each cube term satisfies `Var(f|ext)<=E[f²|ext)`, hence `λ_gd<=1` and `C_A^{gd}>=1` always.)

**Explicit full-space counterexample (`COUNTEREXAMPLE`).** On 4×4 at m=0, `(C_A=1/2,C_B=1)` is gauge-invariant feasible but not full-space feasible: for a single-link `f=U_e`, `Q_f(f)=||f||²`, `Q_A(f)=||f||²` (conditioning on the straight-block coarse product sets the pair mean to 0), so `C_A=1/2` gives `(1/C_A)Q_A=2||f||²>Q_f`. This is the exact gauge-artifact gap; no gauge-invariant function witnesses it.

## 3. Exact rational m=1/2 witnesses on 4×2

Using the exact orbit/environment tables of `z2_h2_cert.Model(F(1,2))` (8 fine cubes, 8×512 exterior classes, 2 coarse cubes) and exact `Fraction` evaluation of cycle characters on the 512 gauge orbits (`witness_m05.log`):

| mask S | `Var` | `Q_A` | `Q_f` | `Q_B` | `Q_A/Q_f` | `Q_B/Q_f` | `(Q_f-Q_A-Q_B)/Var` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4352 | 1 | 0 | 21675/23387 | 65025/66049 | 0 | `273/257` | `-346800/6010459` |
| 8704 | 1 | 225/257 | 21675/23387 | 7200/66049 | `273/289` | 8736/74273 | `-346800/6010459` |
| 21760 | 65025/66049 | 0 | 43350/23387 | 130050/66049 | 0 | `273/257` | `-32/273` |

**Corollary 3.1 (`PROVED`, exact rational witnesses).** At m=1/2 on 4×2: `S(1,1)` fails (`Q_f-Q_A-Q_B = -32/273·Var <0` for S=21760), `C_B^{sep}>=273/257≈1.06226` (S=21760/4352), and `C_A^{min}>=273/289≈0.94464` (S=8704). The full gauge-invariant optima reported numerically in an earlier campaign (`C_A=1`, `C_B≈1.12451`, `S11≈-0.22290`) are larger and remain `NUMERICAL`; the exact witnesses already settle failure and give rational lower bounds.

## 4. Reproducibility, certificates, and corruption tests

Run in `the working archive` (all pure Python 3 stdlib, deterministic):

```sh
python3 z2_cycle_m0.py > z2_cycle_m0.log      # exact β=0 frontiers, mode tables
python3 z2_eval_witness.py 1 2 > witness_m05.log # exact Fraction witnesses at m=1/2
python3 corruption_tests.py | tee corruption_tests.log
```

Files: `z2_cycle_m0.py` (exact cycle-space enumeration, integer/Fraction), `z2_h2_cert.py` (exact orbit/environment model and rational forms; no floating point in certificates), `z2_eval_witness.py` (exact cycle-character quadratic evaluation), `corruption_tests.py` (assertions + corruption tests), and logs `z2_cycle_m0.log`, `witness_m05.log`, `corruption_tests.log`.

**Corruption tests (both detected).** (i) A wrong block-pair rule produced a diagonal mode `(λ_f=3,λ_A=0,λ_B=4)` on 4×4, i.e. `Q_B>Q_f`, contrary to the product-Haar baseline `C_B<=1`; the assertion `λ_B<=λ_f` rejects it. (This corruption occurred in development and was fixed; the corrected mode table above passes.) (ii) Flipping the sign of the exact S11 numerator for S=21760 turns `-693600/6010459` into a positive value; the sign assertion rejects it. Additional audit: A prior report's CSV columns labelled `qa_min/max` and `qb_min/max` are actually spectra of `Q_F - Q_A/1e9` and `Q_F - Q_B/1e9` (near `Q_F`, e.g. `qa_max=2`), not `Q_A/Q_B` spectra - harmless to their bisection constants but an errata on those sanity columns.

## 5. Consumer bridges and exact scope

- **H2/block-averaging route (C11/C12/C15):** the physically correct H2 constants are the gauge-invariant compression `(C_A^{gi}, C_B^{gi})`; the extra full-space condition `C_A>=1/λ_gd` is a gauge artifact (charged-sector cube energy). In a dyadic tower one must not confuse a possible degeneracy of `L'` on `(A')⊥` with the fibre gap `λ_⊥=inf σ(P L' P|_V)` on gauge-invariant `V=ker Q`; they are different operators on different sectors. Conversely pure-gauge elimination alone does not bound `λ_⊥`, `PL'U`, or the physical Schur complement.
- **Toron/flux diagnostics:** physical flat torons and centre/flux sectors are gauge-invariant (`PURE_GAUGE_MODES` §3.4, `GAUGEINV_TRACE` §3) and sit inside `A'`, not in the gauge-artifact sector `(A')⊥`; the β=0 exact cycle-space diagonalization above includes all winding cycles (e.g. mask 15 is a straight winding cycle) and shows they are benign on the flat/product law.
- **Scope:** exact results here are for the 2D Z2 gauge testbed (4×2, 4×4) and for the general compression identity; they do not establish or refute 4D SU(2) Wilson H2. The general splitting theorem (Thm. 1.1) holds for every gauge-invariant finite-lattice measure.

## 6. Labels

| Claim | Label |
|---|---|
| Full vs gauge-invariant H2 splitting theorem (Thm. 1.1); correction of PURE_GAUGE_MODES Thm. 2.1(2) | `PROVED` |
| β=0 Fourier diagonalization and exact 4×2/4×4 frontiers and Pareto sets | `PROVED` |
| λ_gd=1, C_A^{gd}=1 at β=0; explicit full-space counterexample on 4×4 | `PROVED` / `COUNTEREXAMPLE` |
| Exact rational m=1/2 cycle-character witnesses (`S11=-32/273`, lower bounds) | `PROVED` |
| an earlier campaign full gauge-invariant m>0 optima (`C_A=1`, `C_B≈1.12451`, `S11≈-0.22290`) | `NUMERICAL` (inherited, not interval-certified here) |
| Actual 4D SU(2) Wilson H2 | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
