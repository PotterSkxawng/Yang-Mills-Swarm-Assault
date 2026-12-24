# Certified computation for C19: dictionary-aware OPE subtraction, damped log-endpoint window, all-channel aggregate bound, B4 parity, and C19 dependency certificate

**Role:** Campaign C19, E2 Computation/Certification 2 · **Date:** 2026-12-23
**Source basis (read-only):** A prior report, a prior report, a prior report, a prior report; inherited constants re-derived here, not trusted blindly.

**Labels (strict):** `PROVED` = complete elementary proof or exact finite algebra/representation/graph computation checked by the two independent stdlib scripts in this slot; `PROVED-CONDITIONAL` = finite algebra conditional on explicitly named Smith inputs; `OPEN` = not proved/refuted here (actual 4D SU(2) Wilson inputs and Clay mass gap remain `OPEN`). No finite/conditional result is an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict card

| # | Result | New element vs prior reports | Label |
|---|---|---|---|
| 1 | Exact channel sum with damping: `s_j=a L^j`, `a=L^-N`, `Raw(w,d;κ,θ)=a^{w-7+θ}S(d-w-κ)`, `S(q)=(1-a^q)/(L^q-1)` (`q≠0`), `S(0)=N`; exponent `σ=max(7-w-θ, 7-d+κ-θ)`, critical log iff `d=w+κ` (independent of `θ`) | Unified exact formula + damped exponent; 840 integer + 3,920 fractional exact checks | `PROVED` algebra |
| 2 | **Dictionary-aware subtraction theorem:** for allowed dimensions `D={0}∪{d≥4}` (dimensions 1,2,3 absent in `fiveV`), subtracting `D∩{d≤m}` gives exact worst exponent `max(7-w-θ, 7-d_min(m)+κ-θ)` with `d_min(m)=0` (`m<0`), `4` (`0≤m≤3`), `m+1` (`m≥4`); exact piecewise `m_min(κ,θ)` table and boundary witness at `m_min-1` | Sharp correction to the dense-channel sup `max(7-w,6+κ-m)` for `m=0,1,2`; exact subtraction set classification with damping; 648 (κ,θ,m) grids × boundary witnesses | `PROVED` algebra |
| 3 | **Damped log-endpoint theorem:** worst `d_C=6` channel after `d_C≤5` subtraction with floor `w_j≥c s_j^κ(log)^K` and channel damping `a^θ` has `(IB_η)` ratio `R_j(η)=q_j^{-1}a^{1+θ-η-κ}L^{-(η+κ)j}(1+\log(1/s_j))^{P-K}`; bounded iff `δ:=1+θ-η-κ>0`, or `δ=0` and `P≤K`; exact window `(0,1+θ-κ]` if `P≤K`, `(0,1+θ-κ)` if `P>K`; nonempty iff `κ<1+θ` | Extends a prior report Theorem C1 to damping `θ`; exact at `θ=0`; 280 windows + rational `ln` enclosures | `PROVED` algebra |
| 4 | **All-channel aggregate bound:** if channels `d∈D`, `d≥d0`, have coefficients `≤C`, then `Σ_{d≥d0} Raw ≤ C a^{w-7+θ} (L/(L-1)) S(d0-w-κ)` for every `L≥2`; at `w=7,κ=0,θ=0,d0=6`: `Σ_{d≥6} Raw_d ≤ (L/(L-1))^2 a^{-1}(1-a)`; lattice constant `≤ 9β_N a(1-a)/(8D)` for odd `L≥3` (max at `L=3`), `≤ 2β_N a(1-a)/D` for `L=2` | Exact summable constant for the *full* residual channel tower, not only the worst channel | `PROVED` algebra |
| 5 | `B_4` parity/representation re-certification: `|B_4|=384`; `dim Λ²R⁴=6`, `dim V_4=21`, `dim V_5=120`; invariants `(1,0)`; central signs `(+21,-120)`; `Hom_{B_4}(Sym^mR⁴⊗R⁴,V_4)=(0,3,0,12)`, `…,V_5)=(3,0,26,0)`; parity minima `(7,6,7,6,7)`; `Λ²R⁴` even-dimensional allowed | Independent integer-character recomputation (384 signed permutation matrices) | `PROVED` finite rep theory |
| 6 | **C19 dependency certificate:** 18-node, 23-edge DAG (`H_I1,H_OPE,H_SUB,FLOOR,E,CONT,NT` roots; `SIGMA→IB→FT1→FT→WARD→F3→E1_SCALAR→WIGHTMAN_SCALAR→MASS_GAP_CONDITIONAL`), acyclic, exact root sets; forbidden shortcuts (`E→IB`, `WIGHTMAN→F3`, `H_I1→F3`, `E→SIGMA`) absent | Machine-checkable graph + independent root-set recomputation | `PROVED` graph audit; inputs `OPEN` |
| 7 | Downstream chain with constants: `(H-I1-ext)+(H-OPE-ext)+(H-SUB)+(floor κ<1)` ⇒ `(IB_η)` for every `η∈(0,1-κ)` (endpoint as in #3; at `κ=θ=0` every `η∈(0,1)`, e.g. `η=1/2`) ⇒ `(FT1)` ⇒ `(FT)` ⇒ Ward/stress scalar probe ⇒ `F3`; with `E` ⇒ `(AN)` ⇒ `E1_scalar` on `D_0`; with `CONT,OS` ⇒ scalar Wightman on `H_0`; with nontriviality ⇒ conditional mass gap | Full chain with exact constants and explicit root names; actual Wilson inputs remain `OPEN` | `PROVED-CONDITIONAL`; actual inputs `OPEN` |

**Bottom line.** The algebraic/computational core of C19 is certified: exact finite sums, dictionary-aware minimal subtraction with damping, exact log-endpoint window with damping, an all-channel aggregate constant, independent `B_4` parity data, and an acyclic dependency graph with exact root sets. The analytic Wilson inputs `(I1),(I2)`, the atom-mass/density floor for Wilson, exact coincident subtraction in the actual `R_ν`-frame OPE, `E` (Hyp. 10.16), continuum OS/Wightman existence, and the mass gap remain `OPEN`. Clay remains `OPEN`.

---

## 1. Exact notation and channel-power theorem

Let `L≥2` integer, `N≥1`, `a=L^{-N}`, `s_j=aL^j=L^{j-N}` for `j=0,…,N-1`, and `κ≥0`, `θ≥0`. A residual starting at weighted order `w` with a channel of dimension `d` contributes (Ward prefactor suppressed as in a prior report eq. (3.2)):

```
Raw(w,d;κ,θ) = a^{w-7+θ} S_N(d-w-κ),    S_N(q) = Σ_{j=0}^{N-1} s_j^q.            (1.1)
```

`θ=0` recovers a prior report (3.2); `a^θ` is an optional channel coefficient damping/suppression factor (`θ>0` multiplies the channel by `a^θ`, improving its power).

**Theorem 1.1 (exact sum and exponent).** For real `q` with `L^q≠1`,

```
S_N(q) = (1-a^q)/(L^q-1)  (q≠0),      S_N(0)=N=log_L(1/a).                       (1.2)
```

Writing `q=d-w-κ`:

```
d<w+κ (q<0):   Raw = a^{-(7-d+κ-θ)} (1-a^m)/(1-L^{-m}),   m=w+κ-d>0;
d=w+κ (q=0):   Raw = a^{-(7-w-θ)} N = a^{-(7-d+κ-θ)} N;
d>w+κ (q>0):   Raw = a^{-(7-w-θ)} (1-a^q)/(L^q-1).
```

Hence `Raw = a^{-σ(w,d;κ,θ)} × (bounded factor or log N)`,
```
σ(w,d;κ,θ) = max(7-w-θ, 7-d+κ-θ),                                         (1.3)
```
and a critical logarithm `N` occurs iff `d=w+κ` (independent of `θ`). The `a→0` constants are `(1-L^{-m})^{-1}` for `q<0`, `(L^q-1)^{-1}` for `q>0`, and `N=log_L(1/a)` at `q=0`.

*Proof.* Geometric series `Σ_{j=0}^{N-1} a^q L^{qj}=a^q(L^{qN}-1)/(L^q-1)=(1-a^q)/(L^q-1)` since `a^qL^{qN}=1`. Substituting `q=d-w-κ` gives the three cases; for `q<0`, multiply numerator/denominator by `a^{-q}` to obtain the displayed positive form. The exponent is the larger of the two branches and equality occurs iff `d=w+κ`. ∎

*Certification.* `exact_cert.py` checks (1.2) directly versus the closed form and (1.1) in 840 integer-`q` cases (`L∈{2,3,4,5,7}`, `N=1..7`, `w=5..8`, `d∈{0,4,5,6,7,8,9}`) and 3,920 fractional-`(κ,θ)` cases (`L∈{16,81}`, `κ∈{0,1/4,1/2,3/4,1,5/4,3/2}`, `θ∈{0,1/4,1/2,1,3/2}`), plus 2,400 `σ`-branch entries; `verify_certificate.py` independently recomputes all stored values (43,931 assertions, 0 fail).

Key values at `κ=θ=0` (raw `Raw`, lattice `=β_N a^2/(2D)·Raw`; see a prior report table):

| `w` | `d=0` | `d=4` | `d=5` | `d=6` | `d=7` |
|---:|---|---|---|---|---|
| 7 | `a^{-7}(1-a^7)/(1-L^{-7})` (`σ=7`) | `a^{-3}…` (`σ=3`) | `a^{-2}…` (`σ=2`) | `a^{-1}L(1-a)/(L-1)` (`σ=1`) | `N` (`σ=0`+log) |
| 6 | `σ=7` | `σ=3` | `σ=2` | `a^{-1}N` (`σ=1`+log) | `a^{-1}(1-a)/(L-1)` (`σ=1`) |

For `w=7,d=6`, `Raw=a^{-1}L(1-a)/(L-1)≤(L/(L-1))a^{-1}`, with `L/(L-1)≤3/2` for `L≥3`.

---

## 2. Dictionary-aware minimal subtraction theorem (`PROVED`)

Smith's allowed low channel dimensions are `D={0}∪{d≥4}` (dimensions `1,2,3` are absent: `fiveV_0=R`, `fiveV_{1,2,3}=0`, `dim fiveV_4=21`, `dim fiveV_5=120`; see a prior report §3.4). Suppose all channels with `d∈D` and `d≤m` are subtracted exactly (`m∈ℤ`, `m<0` means none); let `connected` mean the `d=0` constant channel is killed by connected covariance (`D_conn={d≥4}`).

Define the smallest remaining allowed dimension
```
d_min(m) = 0 (m<0), 4 (0≤m≤3), m+1 (m≥4)                    [D]
d_min(m) = 4 (m<4), m+1 (m≥4)                                [D_conn]
```
Then the exact worst exponent is
```
Σ_max(w;κ,θ;m) := max_{d∈D, d>m} σ(w,d;κ,θ) = max(7-w-θ, 7-d_min(m)+κ-θ).      (2.1)
```

**Theorem 2.1 (minimal subtraction; exact piecewise).** Assume `7-w-θ<2` (i.e. `w>5-θ`; otherwise no channel subtraction can give `σ<2`). Then `Σ_max<2` iff
```
d_min(m) > 5+κ-θ.                                                         (2.2)
```
Equivalently the minimal integer `m=m_min` and the minimal subtracted channel set `D∩{d≤m_min}` are:

| Regime (`θ,κ`) | `m_min` | minimal subtracted channels (`D`, general) | connected (`D_conn`) |
|---|---:|---|---|
| `θ>5+κ` | `-1` | none | none |
| `1+κ<θ≤5+κ` | `0` | `{0}` | none |
| `κ<θ≤1+κ` | `4` | `{0,4}` | `{4}` |
| `κ-1<θ≤κ` | `5` | `{0,4,5}` | `{4,5}` |
| `θ≤κ-1` | `⌊4+κ-θ⌋+1` | `{0,4,5,…,m_min}` | `{4,5,…,m_min}` |

At every boundary `m=m_min-1≥-1`, the unsubtracted channel `d=d_min(m)` is an explicit witness with `σ(w,d;κ,θ)≥2` (equality at the threshold `Θ_max=2`); thus each row is sharp. At `θ=0`:
- `0≤κ<1`: `m_min=5`, subtract `{0,4,5}` (or `{4,5}` if `d=0` is killed); worst remaining `d=6` gives `σ=1+κ<2`.
- `κ=1`: `m_min=6`, subtract `{0,4,5,6}`; `κ∈[1,2)`: same `m_min=6`; `κ=2`: `m_min=7`, etc. (`m_min=⌊4+κ⌋+1`).
- The unique inclusion-minimal downward-closed integer set at `κ=0` is `D∩{d≤5}={0,4,5}` (or `{4,5}` connected); unremoved `d=0,4,5` give `σ=7,3,2` at `θ=0`.
- Parity `w≥7` removes only the critical log at `d=w` (for `w=7,κ=0`, `d=7` gives `σ=0`+`log N`; `d=6` already has `σ=1` and no log); it does not replace subtraction of `d≤5`.

*Proof.* `σ` is nonincreasing in `d`, so the maximum over remaining `D` is at the smallest remaining dimension `d_min(m)`, giving (2.1). Inequality (2.2) is `7-d_min+κ-θ<2`. For `D`, `m<0` gives `d_min=0` and `θ>5+κ`; `m=0,1,2,3` all give `d_min=4` and `4>5+κ-θ ⇔ θ>1+κ`, so the first allowed `m` is `0`; `m=4` gives `d_min=5` and `5>5+κ-θ ⇔ θ>κ`; `m≥5` gives `m+1>5+κ-θ ⇔ m>4+κ-θ`, whose smallest integer is `⌊4+κ-θ⌋+1`. Ordering the strict inequalities gives the table. Connected version deletes `d=0`, shifting the first rows. At `m_min-1` the inequality fails, and `σ` at `d_min(m_min-1)` equals the maximum and is `≥2`; when `7-w-θ≥2` no subtraction works. ∎

**Dictionary-gap refinement to the dense-channel sup.** A prior report Cor. B2 quotes `sup_{d≥m+1} σ = max(7-w, 6+κ-m)` (with `θ=0`) and threshold `m≥⌊5+κ⌋`. That dense-channel formula is exact only for `m≥3`; for `m=0,1,2` it includes nonexistent `d=1,2,3`, overestimating by `3,2,1` respectively. The exact sup in (2.1) is `max(7-w-θ, 3+κ-θ)` for `0≤m≤3` (all three thresholds `m=0,1,2,3` remove the same allowed set `{0}` for `D` or nothing for `D_conn`). The `θ=0` threshold `m≥5+κ-0` safely lies in `m≥4`, so prior reports threshold conclusions and minimal set `{0,4,5}` are unchanged; only the exact sup formula for non-threshold `m=0,1,2` needs the dictionary-aware version. Certified in `dictionary_gap_refinement` (4×3 entries).

*Certification.* `exact_cert.py`/`verify_certificate.py` check exact scan over `D` versus (2.1) for `w∈{5,6,7,8}`, `κ∈{0,1/4,…,5/2}`, `θ∈{0,1/4,…,3}`, `m=-1..10`, both connected and nonconnected; monotone predicate `(Σ_max<2)⇔(m≥m_min)` for `m=-1..12`; and boundary witness in all 648 grid rows + named table 48 rows (`tables/subtraction_table.csv`).

---

## 3. Damped logarithmic endpoint window for `(IB_η)` (`PROVED` algebra)

Assume the chain of a prior report §4: exact subtraction of `d_C≤5`, residual `w=7`, worst remaining channel `d_C=6` with coefficient nonzero (or for upper bound), deterministic weight floor `w_j≥c s_j^κ(log(1/s_j))^K`, and optional channel damping `a^θ`. The per-step channel term is
```
B_j^(6) = C β_N a^2 s_j^{-1-κ} a^θ (1+log(1/s_j))^{P-K},
```
whereas Smith's `(IB_η)` RHS per step is `RHS_j^(η)=C' q_j β_N a s_j^{η-1}` (`q_j≥1`). Their exact ratio is
```
R_j(η) = q_j^{-1} a^{1+θ-η-κ} L^{-(η+κ)j} (1+log(1/s_j))^{P-K}.              (3.1)
```
**Theorem 3.1 (exact endpoint).** Let `δ:=1+θ-η-κ`. Because `η>0`, `κ≥0`, `θ≥0`, we have `η+κ>0`, so both factors `L^{-(η+κ)j}` and `(1+\log(1/s_j))^{P-K}` are maximized at `j=0` (for `P-K` any fixed real; the log factor is positive and decreasing in `j`; for `P-K<0` the larger value is at `j=0` because base is largest; for `P-K>0` also largest at `j=0`). Hence
```
R_j(η) ≤ q_j^{-1} a^{δ} (1+\log(1/a))^{P-K} ≤ a^{δ}(1+\log(1/a))^{P-K}.
```
Uniform boundedness over `a≤a_0, 0≤j<N` holds iff:
- `δ>0`: always (`a^δ(log)^{P-K}→0`, any fixed `P-K`);
- `δ=0`: iff `P-K≤0`;
- `δ<0`: never (`a^{-|δ|}(log)^{P-K}→∞`).

Therefore:
- `(IB_η)` window: if `1+θ-κ>0`, it is `(0,1+θ-κ]` when `P≤K`, and `(0,1+θ-κ)` when `P>K`. It is empty if `κ≥1+θ`.
- In particular `(IB_η)` exists for some `η>0` iff `κ<1+θ`. At `θ=0`: iff `κ<1`, with `(0,1-κ]` if `P≤K` and `(0,1-κ)` if `P>K` (a prior report Theorem C1 recovered). At `κ=θ=0`: `(0,1]` if `P≤K`, `(0,1)` if `P>K`; any `η∈(0,1)` works, e.g. `η=1/2`.
- Damping `a^θ` shifts the margin linearly: it buys one unit of floor loss per unit `θ`; combining with subtraction, `κ<1+θ` is the exact survival boundary for the `d_C=6` channel (with `d≤5` subtracted).

*Certification.* 280 grid rows (`κ∈{0,1/4,…,2}`, `θ∈{0,1/4,…,2}`, `P-K∈{-2,-1,0,1,2}`); 7 rigorous rational `ln` intervals via the positive atanh series `ln L=2Σ t^{2k+1}/(2k+1)` with explicit geometric tail bound (`t=(L-1)/(L+1)`, `L∈{2,3,4,5,7,16,81}`, width `<1e-6`); exact rational endpoint samples `R_0=a^δ=L^{-Nδ}` for `δ∈{+1/4,0,-1/4}`; and the exact per-step vs summed witness `L=4,N=4,η=1/2,κ=θ=0` giving `A_per=128`, `A_sum=1920`, ratio `15` (recomputed from (3.1) and the summed RHS, not copied).

---

## 4. All-channel aggregate bound (`PROVED`)

**Theorem 4.1 (aggregate geometric bound).** Fix `L≥2`, `N≥1`, `w∈ℤ`, `κ≥0`, `θ≥0`, and a set of allowed channel dimensions `d≥d0` with `d0≥4` and coefficients `|c_d|≤C`. Then, with `s_j≤L^{-1}<1`,
```
Σ_{d=d0}^∞ |c_d| Raw(w,d;κ,θ)
 = a^{w-7+θ} Σ_{j=0}^{N-1} s_j^{d0-w-κ} Σ_{d=d0}^∞ c_d s_j^{d-d0}
 ≤ C a^{w-7+θ} Σ_{j=0}^{N-1} s_j^{d0-w-κ}/(1-s_j)
 ≤ C (L/(L-1)) a^{w-7+θ} S_N(d0-w-κ).                                        (4.1)
```
The exponent of (4.1) is exactly the largest single-channel exponent `σ(w,d0;κ,θ)=max(7-w-θ,7-d0+κ-θ)`; the all-channel sum costs only the explicit factor `L/(L-1)≤2` (and `≤3/2` for `L≥3`).

**Corollary 4.2 (`w=7,κ=θ=0,d0=6`).** For every `L≥2`, `N≥1`,
```
Σ_{d≥6} Raw(7,d;0,0) = Σ_{j=0}^{N-1} s_j^{-1}/(1-s_j)
 ≤ (L/(L-1))^2 a^{-1}(1-a).                                                (4.2)
```
At `L=3` the factor is `9/4`; for odd `L≥3`, `L/(L-1)≤3/2`. In lattice units `β_N a^2/(2D)`:
```
Σ_{d≥6} B^(d) ≤ β_N a (1-a) L^2/[2D(L-1)^2] ≤ 9β_N a(1-a)/(8D) ≤ 9β_N a/(8D)  (odd L≥3),   (4.3)
```
and `≤ 2β_N a(1-a)/D` for `L=2`. Thus after exact `d_C≤5` subtraction, the *whole* residual tower `d≥6` has the same `σ=1` margin as the worst channel, with explicit constants `9/(8D)` / `2/D`.

*Proof.* Exchange the finite channel/scale sums for positive coefficients; `Σ_{d=d0}∞ s_j^{d-w-κ}=s_j^{d0-w-κ}/(1-s_j)` for `0<s_j<1`. Since `s_j≤s_{N-1}=L^{-1}`, `1/(1-s_j)≤L/(L-1)`, and `Σ_j s_j^{d0-w-κ}=S_N(d0-w-κ)` by (1.2). Taking `|c_d|≤C` gives (4.1). For `w=7,κ=0,d0=6`, `S_N(-1)=Σ_j s_j^{-1}=a^{-1}L(1-a)/(L-1)`; multiplying by `L/(L-1)` gives (4.2). `L↦L^2/(L-1)^2` decreases for integer `L≥2` (cross-multiply `(L+1)^2(L-1)^2 - L^4 = (2L^2-1?)`; directly `L/(L-1)` decreases), with max `4` at `L=2` and max `9/4` for `L≥3`; lattice prefactor gives (4.3). ∎

*Certification.* `aggregate_bound` rows exact at `L∈{2,3,4,5,7}`, `N∈{1,2,4,6,8}`, `w∈{6,7}`, `κ∈{0,1}`, `θ∈{0,1}`: exact infinite-`d` sum `Σ_j s_j^{d0-w-κ}/(1-s_j)` (rational) `≤ L/(L-1)S_N(...)`, finite partial `d≤30 ≤` exact; `constant_rows` exact at `L∈{2,3,4,5,7,16}`, `N∈{1,2,4,8}`; monotonicity of `L^2/(L-1)^2` certified through `L=120`. Tables: `tables/aggregate_bound.csv`.

---

## 5. `B_4` parity certificate (`PROVED` finite representation theory)

Independent exact integer computation over all 384 signed permutation `4×4` matrices (`B_4` order `2^4·4!=384`):
```
dim Λ²R⁴ = 6;   dim V_4 = Sym²(Λ²R⁴) = 21;   dim V_5 = Λ²R⁴⊗(R⁴⊗Λ²R⁴/Λ³R⁴) = 120;
(V_4)^{B_4}=1;   (V_5)^{B_4}=0;
χ_{Λ²}(-I)=+6;   χ_{V_4}(-I)=+21;   χ_{V_5}(-I)=-120;
Hom_{B_4}(Sym^m R⁴⊗R⁴,V_4)_{m=0..3} = (0,3,0,12);
Hom_{B_4}(Sym^m R⁴⊗R⁴,V_5)_{m=0..3} = (3,0,26,0);
parity minima (m=0..4) = (7,6,7,6,7).
```
Characters used: `χ_{V_4}(g)=(χ_W(g)^2+χ_W(g^2))/2` with `W=Λ²R⁴`; `χ_{V_5}(g)=χ_W(g)·χ_{R⁴}(g)(χ_W(g)-det g)`; `Sym^m R⁴` from Newton recurrence on `tr M^k`. In particular the even-dimensional representation `Λ²R⁴` (`dim=6`, `χ(-I)=+6`) is not excluded by central-inversion parity, so parity does not forbid a `d_C=6` channel; subtracting `d_C≤6` would be an additional hypothesis beyond parity (matching a prior report §3.4). `tables/b4_parity.csv`.

---

## 6. C19 dependency certificate and conditional mass-gap chain

The focused 18-node, 23-edge DAG (machine-readable in `certificate.json` under `dag`) is:
```
roots: H_I1, H_OPE, H_SUB, FLOOR, E, CONT, NT
H_OPE,H_SUB -> SIGMA
H_I1,H_OPE,H_SUB,FLOOR,SIGMA -> IB
IB -> FT1 -> FT -> WARD -> F3
E -> AN;  F3,AN,CONT -> E1_SCALAR
E1_SCALAR,OS -> WIGHTMAN_SCALAR;  CONT -> OS, WIGHTMAN_SCALAR
E,WIGHTMAN_SCALAR,NT -> MASS_GAP_CONDITIONAL
```
`verify_certificate.py` independently checks acyclicity, topological order, roots, transitive root sets, required edges, and absence of forbidden shortcuts (`E→IB`, `WIGHTMAN_SCALAR→F3`, `H_I1→F3`, `E→SIGMA`). Root sets:
```
roots(IB)=roots(FT1)=roots(FT)=roots(WARD)=roots(F3)={H_I1,H_OPE,H_SUB,FLOOR}
roots(SIGMA)={H_OPE,H_SUB}
roots(OS)={CONT}
roots(WIGHTMAN_SCALAR)={CONT,E,H_I1,H_OPE,H_SUB,FLOOR}
roots(MASS_GAP_CONDITIONAL)={NT,E,CONT,H_I1,H_OPE,H_SUB,FLOOR}
```

**Conditional chain with all constants (`PROVED-CONDITIONAL`).** Assume the named analytic inputs:
- `(H-I1-ext)`: extended dictionary containing `W_7=a^{-7}R_ν`, lower-mixing partners, and `(I1)`;
- `(H-OPE-ext)`: `R_ν`-frame OPE with singularities `r^{d_C-11}(log)^P`, remainder/uniformity;
- `(H-SUB)`: exact coincident subtraction of all `d_C≤5` channels (including `d_C=0` or its connectedness vanishing);
- `FLOOR`: `w_j≥c s_j^κ(log(1/s_j))^K` on receiving atoms, `κ<1` at `θ=0` (or `κ<1+θ` with damping).

Then with `w=7`, after `d_C≤5` subtraction the remaining channels have `σ_max=max(7-7,1+κ)=1+κ<2`; `Raw` sum over all `d≥6` is bounded by (4.2) with constant `(L/(L-1))^2≤9/4` (`L≥3`), lattice `≤9β_N a/(8D)`. For `η∈(0,1-κ)` (any `η∈(0,1)` when `κ=0`; choose `η=1/2`) the exact ratio (3.1) satisfies `R_j(η)≤a^{1-η-κ}(1+\log(1/a))^{P-K}` and is bounded by Theorem 3.1; hence `(IB_η)` holds. Then Smith's `(FT1)`/`(FT)` (`s07:prop:FT`), stress-tensor Ward (`thm:ward`, scalar-sector probes only), and `F3` follow conditionally. With `E` (Hyp. 10.16), `E⇒(AN)` and `F3` yield `E1_scalar` on `D_0` for `S_{n,≠}`; with `CONT` and `OS` this yields scalar `D_0` Wightman reconstruction on `H_0` (`Thm 11.5`); with nontriviality `NT` the conditional continuum mass-gap conclusion follows. Non-scalar/frame `E1`, sharp-time operator fields, spatial-coincidence contacts, full OS, and `E` itself remain `OPEN`.

**Actual 4D SU(2) Wilson inputs `OPEN`:** `(I1)`, `(I1')_varpi`, atom-mass/density floor for Wilson, `(I2)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(H-SUB)`, `CONT` beyond Smith's conditional chain, `E`, full Wightman/OS, mass gap; **Clay problem `OPEN`.** External credit: A prior report verified survey baseline (no external artifact supplies these inputs); no external unlicensed code/material copied; internal credit prior reports.

---

## 7. Certification package, reproducibility, adversarial tests

All files in `the working archive`; pure Python 3 stdlib (`fractions`, `json`, `hashlib`, `itertools`, `csv`), deterministic, no file reads except certificate verification.

- `exact_cert.py` → `checks.log`: **PASS 28256 FAIL 0**; writes `certificate.json` with `payload_sha256`, `tables/channel_table.csv`, `tables/subtraction_table.csv`, `tables/window_table.csv`, `tables/aggregate_bound.csv`, `tables/b4_parity.csv`. Covers: 840 integer + 3,920 fractional exact sum/raw identities; 2,400 `σ` entries; key raw values; 648 dictionary-aware subtraction grids with boundary witnesses; 4×3 gap refinements; 280 log windows; 7 rational `ln` intervals; endpoint samples; per-step vs summed witness `128/1920`; aggregate bounds; 384-element `B_4`; DAG.
- `verify_certificate.py` → `verify.log`: **VERIFY PASS 43931 FAIL 0**; independent recomputation (does not import `exact_cert.py`), checks payload SHA-256, every claim, DAG acyclicity/root sets, `B_4` characters, rational `ln` enclosures.
- `corrupt.py` → `corruption.log`: **SUMMARY rejected=22 accepted_bad=0 total=22**; adversarial mutation suite covering every certificate section; each semantic mutation is rehashed so rejection tests mathematical recomputation, plus one hash-only mutation; baseline accepted (`43931 PASS / 0 FAIL`).
- Reproduce from `the working archive`:
```
python3 exact_cert.py > checks.log 2>&1
python3 verify_certificate.py > verify.log 2>&1
python3 corrupt.py > corruption.log 2>&1
```
- `LEAN_STATEMENTS.md`: Lean-ready exact theorem statements and rational identities for C23 formalization; not kernel-checked in this slot (no Lean toolchain claim).

**Final labels.** Finite algebra/representation/graph results: `PROVED`. Conditional OPE/Ward/reconstruction chain: `PROVED-CONDITIONAL` on named `OPEN` inputs. Actual 4D SU(2) Wilson `(I1),(I2)`, density floor, `E`, OS/Wightman, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
