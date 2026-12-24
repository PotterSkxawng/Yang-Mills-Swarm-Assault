# Exact channel-tail summability theorem, coefficient-growth/truncation phase diagram, and sharpened C19 uniform-OPE hypothesis

**Slot:** earlier report (Exploitation Reserve, Campaign C19: weighted I1/I2, exact OPE subtraction, Ward/F3, reconstruction) · **Wave:** report
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, reads no files) → `checks.log` (**3222 PASS / 0 FAIL**).
**Labels (strict):** `PROVED` = complete elementary proof / exact finite algebra checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved analytic inputs; `COUNTEREXAMPLE` = explicit kinematic/finite model refuting a claimed bound/implication (never a refutation of the actual 4D Wilson measure); `OPEN`. Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `E`, scalar `E1`, Wightman reconstruction and mass gap remain **`OPEN`**; Clay problem unsolved.

---

## 0. Verdict card

| # | Result | Label |
|---:|---|---|
| 1 | **Exact tail-summability criterion.** For nonnegative channel coefficients `c_d` (`d≥8`), `a=L^{-N}`, `s_j=aL^j`, `p=d-7`: `M_N^{(D)}:=Σ_{d=8}^{D} c_d Σ_{j=0}^{N-1} s_j^{p}` is bounded uniformly in `N,D` **iff** `Σ_{d=8}^∞ c_d L^{-p}<∞` (equivalently `Σ c_d/(L^p-1)<∞`). When finite, `lim_{N,D→∞} M_N^{(D)}=Σ_{d≥8} c_d/(L^p-1)`, and `Σ c_d L^{-p} ≤ M_N^{(D)} ≤ [L/(L-1)] Σ c_d L^{-p}` for every `N,D`. | `PROVED` |
| 2 | **Geometric coefficient phase diagram.** For `c_d=R^d`: summability iff `R<L`; exact limit `R^7 E_L(R)`, `E_L(R):=Σ_{p≥1}R^p/(L^p-1)`; explicit uniform bound `M≤R^8 L/((L-R)(L-1))`, sharp. At `R=L` (`c_d=L^d`): exact identity `M_N^{(D)}=L^7[P+Σ_{p≤P}(L^p-1)^{-1}-Σ_{p≤P}L^{-(N-1)p}(L^p-1)^{-1}]` (`P=D-7`), sandwich `L^7P ≤ M ≤ L^7(P+E_L(1))`, `E_L(1)≤L/(L-1)^2`; truncation rate `D(a)` obeys `σ=limsup log D(a)/log(1/a)` for `D→∞`, so `σ<2 ⇔ D(a)=o(a^{-2})`, `σ≤1 ⇔ D(a)=O(a^{-1})` (logarithmic `D=θlog_L(1/a)` gives `σ=0` + one log). For `R>L`, `R^7Σ_{p≤P}(R/L)^p ≤ M ≤ N·R^7Σ_{p≤P}(R/L)^p`; `D=θlog_L(1/a)` gives exact `σ=θlog_L(R/L)`, while any algebraic `D(a)=a^{-β}` gives `σ=∞`. | `PROVED` |
| 3 | **Sharpened uniform tail hypothesis `(H-OPE-sum)`.** Replace the uniform-exponential `(H-OPE-tail)` by the strictly weaker single-scale weighted condition `Σ_{d≥8} C_d L^{-(d-7)}<∞`. It is **necessary and sufficient** for the `m=0,w=7,d≥8` tail sum itself to be uniformly bounded in truncation, and sufficient (with `d=6`, `m=0,1,2` and `{4,5}`/`{0,4,5}` subtraction) for raw `σ=1<2`, `(IB_η)` ∀`η∈(0,1)`, and the unchanged conditional Ward/F3/scalar-reconstruction chain. Strictly weaker: `(H-OPE-tail) ⇒ (H-OPE-sum)`, while `c_d=L^d/p(p+1)` satisfies `(H-OPE-sum)` and violates every `c_d≤C R^d`, `R<L`. | `PROVED` / `PROVED-CONDITIONAL` |
| 4 | **Erratum to earlier report Remark 3.2 general-ε constant.** For `c_d≤C L^{εd}` (`ε<1`) the stated constant `C L/((L-1)^2(1-L^{ε-1}))` is false for `ε>0`: exact counterexample `L=4, ε=1/2, R=2, C=1` has claimed bound `8/9`, while the `d=8` term alone gives `M≥256/3>8/9` and `M_∞=128E_4(2)=151.756475696879…`. Correct bound: `C R^8 L/((L-R)(L-1))=C L^{8ε}/((L-1)(1-L^{ε-1}))`; here `512/3=170.666…`. Also: `c_d=L^d` fails `σ<2` only when `D(a)≳a^{-2}`, not for every growing `D`; and critical rate `ρ=L` is not by itself fatal (`c_d=L^d/(p(p+1))` is summable with exact bound `≤L^8/(L-1)`). | `COUNTEREXAMPLE` (kinematic bound) |
| 5 | **Certified constants.** `E_2(1)=1.606695152415291763…` (Erdős-Borwein constant; improves the crude unit-tail constant `L/(L-1)^2=2` to the exact limit `1.606695…`); `E_3(1)=0.682153502605238…`, `E_4(1)=0.421097686033423…`, `E_5(1)=0.301733853597972…`, `E_7(1)=0.190910062410261…`, `E_16(1)=0.070848711813731…`; all by exact rational interval enclosures. | `PROVED`/`NUMERICAL` (certified rational enclosures) |
| 6 | **Actual Wilson status.** No new actual-Wilson `(I1)/(H-I1-ext)/(H-OPE-ext)/(I2)/E` estimate; everything above is exact algebra/kinematics and a conditional consumer chain. | `OPEN` |

---

## 1. Setting and relation to the emerging C19 chain

Fixed block factor `L≥2`, depth `N≥1`, `a=L^{-N}`, `s_j=aL^j=L^{j-N}` for `j=0,…,N-1`, so `s_0=a`, `s_{N-1}=1/L`, and `0<s_j≤1/L`. In the residual-`R_ν` Ward source (Smith `s07:lem:parity-ward`, `s07:rem:IB`; earlier report/earlier report; earlier report):

- weighted order `w`, Taylor order `m∈{0,1,2}` with parity `w≡m+1 (mod 2)`, `w>5`;
- a dimension-`d_C` channel contributes, after dividing by the Ward prefactor `β_N a^2/(2\mathrm D)`, the raw step-`j` factor `a^{w-7}L^m s_j^{m+d_C-w}` up to `(1+\log(1/s_j))^P`;
- exact subtraction of the low channels `d_C∈{0,4,5}` (single-field `d_C=0` killed; `{4,5}` after that) leaves worst channel `d_C=6`, giving raw exponent `σ=\max(7-w,7-m-d_C)`, so `σ=1<2` at `(m=0,w=7,d_C=6)` and `(m=1,w=6,d_C=6)` (identical raw factors), while `m=2` is `σ≤0`.

The new issue isolated by earlier report is the sum over **all remaining channels** `d_C≥8` and over the truncation dimension `D` (Smith's OPE theorem is stated for a finite dictionary and truncation `D`, with constants `C_D,C_{n,D}` depending on `D`). earlier report proved the kinematic counterexample `c_d=L^d` at `D=a^{-3}+7` (`σ=3`) and proposed the uniform hypothesis `(H-OPE-tail)` (a single `C R^d`-type bound with `R<L`). Here we determine the **exact** criterion and phase diagram, which sharpens both the sufficient hypothesis and the reading of the counterexample.

Write `p=d-7≥1` for `d≥8`. The unit-coefficient channel sum for `w=7,m=0` is
```
S_p(L,N) := Σ_{j=0}^{N-1} s_j^p = (1-a^p)/(L^p-1).                                  (1.1)
```
The proof is immediate: `a^p Σ_{j=0}^{N-1}L^{pj}=(1-a^p)/(L^p-1)`.

---

## 2. Theorem 1 - exact tail-summability criterion (`PROVED`)

**Theorem 1.** Let `c_d≥0` for `d=8,9,…` and `M_N^{(D)}:=Σ_{d=8}^{D} c_d S_{d-7}(L,N)`.
1. For every `d≥8`, `p=d-7`, every `N≥1`:
   ```
   L^{-p} ≤ S_p(L,N) ≤ [L/(L-1)] L^{-p},          (2.1)
   ```
   with `S_p(L,N) ↑ 1/(L^p-1)` as `N→∞`.
2. The following are equivalent:
   (a) `sup_{N,D} M_N^{(D)}<∞`;
   (b) `Σ_{d=8}^{∞} c_d L^{-(d-7)}<∞`;
   (c) `Σ_{d=8}^{∞} c_d/(L^{d-7}-1)<∞`.
3. If any (hence all) holds, then for every `N≥1,D≥8`:
   ```
   Σ_{d=8}^{D} c_d L^{-(d-7)} ≤ M_N^{(D)} ≤ [L/(L-1)] Σ_{d=8}^{D} c_d L^{-(d-7)},   (2.2)
   ```
   and the monotone limits coincide:
   ```
   lim_{N→∞,D→∞} M_N^{(D)} = Σ_{d=8}^{∞} c_d/(L^{d-7}-1) ∈ [ Σ c_d L^{-(d-7)}, [L/(L-1)] Σ c_d L^{-(d-7)} ].      (2.3)
   ```
   If (b) fails, `M_N^{(D)}→∞` as `N,D→∞` (monotone divergence).

*Proof.* (2.1): Since `a=L^{-N}≤L^{-1}`, `a^p≤L^{-p}`, so `1-a^p≥1-L^{-p}=(L^p-1)/L^p`, giving `S_p=(1-a^p)/(L^p-1)≥L^{-p}`. Also `1-a^p≤1` and `L^p-1=L^p(1-L^{-p})≥L^p(L-1)/L`, giving `S_p≤L^{-p}L/(L-1)`. Monotonicity in `N` is `a^p` decreasing; limit `a^p→0`. Statements (2)-(3) follow by summing (2.1) over `d=8,…,D`, using monotone convergence (nonnegative terms) for (2.3), and the termwise comparison `1/(L^p-1)≍L^{-p}`. `q.e.d.`

**Reading.** The sharp object is not merely the exponential rate; it is the single series `Σ c_d L^{-(d-7)}`. In the OPE, `S_{d-7}(L,N)` is the sum over the `N` scales of `(s_j)^{d-7}`; at the top scale `s_{N-1}=1/L`, channel `d` weighs `L^{-(d-7)}`. Thus the tail sum over all channels is uniformly bounded over scales and truncations iff the coefficient bounds are summable against `L^{-(d-7)}`.

---

## 3. Theorem 2 - geometric-growth phase diagram and critical asymptotics (`PROVED`)

Define `E_L(R):=Σ_{p=1}^{∞} R^p/(L^p-1)` for `0≤R<L`.

**Theorem 2.** Fix `L≥2`, `P:=D-7≥1`.
1. **(Subcritical `0<R<L`.)** For `c_d=R^d`:
   ```
   M_N^{(D)}(R) = R^7 Σ_{p=1}^{P} R^p (1-a^p)/(L^p-1),
   ```
   it is increasing in `N,D`, bounded uniformly by
   ```
   M_N^{(D)}(R) ≤ R^8 L / [(L-R)(L-1)],                                              (3.1)
   ```
   and `lim_{N,D→∞} M_N^{(D)}(R)=R^7 E_L(R) <∞`. For `c_d≤C R^d` the same bound holds with factor `C`. For every `ε>0`, `c_d≤C L^{εd}` gives `C L^{8ε}/((L-1)(1-L^{ε-1}))`.
2. **(Critical `R=L`, `c_d=L^d`.)** Put `P=D-7`. For all `L≥2,N≥1,P≥1`:
   ```
   M_N^{(D)} = L^7 [ P + Σ_{p=1}^{P} 1/(L^p-1) - Σ_{p=1}^{P} L^{-(N-1)p}/(L^p-1) ],      (3.2)
   ```
   hence
   ```
   L^7 P ≤ M_N^{(D)} ≤ L^7 (P + E_L(1)) ≤ L^7 (P + L/(L-1)^2).                          (3.3)
   ```
   Consequently, for `D=D(a)≥8` with `D(a)→∞`,
   ```
   σ_tail(D(a)) := limsup_{a→0} log M_N^{(D(a))}/log(1/a) = limsup_{N→∞} log D(a)/(N log L),  (3.4)
   ```
   (so `σ_tail=0` for subpolynomial `D`, `=β` for `D≍a^{-β}`, `=∞` for faster than any power). Hence the total raw pairing (dominated by `d_C=6`, `a^{-1}`) has exponent `σ_total=max(1,σ_tail)` and:
   - `σ_total<2 ⇔ D(a)=o(a^{-2})`;
   - `σ_total≤1 ⇔ D(a)=O(a^{-1})` up to subpolynomial factors;
   - logarithmic `D(a)=θ log_L(1/a)` gives `M≈L^7 θ log(1/a)/log L`: `σ_tail=0` with one log power (`Q=1`).
3. **(Supercritical `R>L`, `c_d=R^d`.)** With `q:=R/L>1`:
   ```
   R^7 Σ_{p=1}^{P} q^p ≤ M_N^{(D)} ≤ N R^7 Σ_{p=1}^{P} q^p,                             (3.5)
   ```
   so `M_N^{(D)} ≥ R^7 (R/L)^{D-7}`. For `D=θ log_L(1/a)=θN+O(1)`: `σ_tail=θ log_L(R/L)` exactly (with one log from `N`); for any algebraic `D(a)=a^{-β}` (`β>0`), `σ_tail=∞`.
4. **(Non-geometric critical-rate sequences.)** At geometric rate `L`, summability depends on the factor:
   - `c_d=L^d/[p(p+1)]` (`p=d-7`) satisfies `Σ c_d L^{-p}=L^7<∞`, with `M_N^{(D)}≤L^8/(L-1)`: **harmless even for `D=∞`**;
   - `c_d=L^d/p` satisfies `M_N^{(D)}≥L^7 H_P` (`H_P=Σ_{p=1}^P1/p`): **logarithmic divergence `~L^7 log D`**;
   - more generally the exact criterion of Theorem 1 is `Σ c_d L^{-(d-7)}<∞`; exponential rate `ρ:=limsup c_d^{1/d}<L` guarantees it, `ρ>L` violates it, `ρ=L` is decided by the series.

*Proof.* (1)-(3) follow from (1.1) and direct geometric summation. For (3.2): `L^{p+7}(1-L^{-Np})/(L^p-1)=L^7(1-L^{-Np})/(1-L^{-p})=L^7[1+1/(L^p-1)-L^{-(N-1)p}/(L^p-1)]`; sum `p=1..P`. The lower bound in (3.3) is `1/(L^p-1)-L^{-(N-1)p}/(L^p-1)≥0`; the upper bound drops the negative term and uses `Σ_{p≤P}1/(L^p-1)≤E_L(1)≤Σ_{p≥1}L^{-p}L/(L-1)=L/(L-1)^2`. Equation (3.4) follows from (3.3): `M=L^7 P(1+O(1/P))` for `P→∞`, and `P=D-7~D`. Supercritical: `Σ_{p=1}^P(R s_j)^p` is maximized at `s_j=1/L` and bounded above by `Σ_{p=1}^P q^p`, summed over `N` scales; the lower bound is the single `j=N-1` term. Non-geometric items follow from Theorem 1; for `c_d=L^d/[p(p+1)]`, `L^p/(L^p-1)≤L/(L-1)` and `Σ_{p=1}^P1/[p(p+1)]=1-1/(P+1)<1` give `M≤L^7·L/(L-1)=L^8/(L-1)`; for `L^d/p`, `L^p/(L^p-1)≥1` gives `M≥L^7 H_P`. `q.e.d.`

**Exact constants (certified).** `E_L(1)` equals the `q`-series `Σ_{p≥1}1/(L^p-1)`; at `L=2` this is the **Erdős-Borwein constant** `E_2(1)=1.606695152415291763…`. Certified rational enclosures (`checks.py` §4, `P=80`, tail bound `L^{1-P}/(L-1)^2`):

| `L` | `E_L(1)` certified | `L/(L-1)^2` (crude upper) |
|---:|---|---:|
| 2 | `1.606695152415291763…` | `2` |
| 3 | `0.682153502605238…` | `0.75` |
| 4 | `0.421097686033423…` | `4/9=0.4444…` |
| 5 | `0.301733853597972…` | `5/16=0.3125` |
| 7 | `0.190910062410261…` | `7/36=0.1944…` |
| 16 | `0.070848711813731…` | `16/225=0.0711…` |

Thus the exact unit-coefficient (`c_d=1`, `L=2`) full tail limit is `E_2(1)=1.606695152415291763…`, strictly sharpening earlier report's `≤2`. For `L=4,R=2`: `E_4(2)=1.185597466381867…`, `M_∞=2^7 E_4(2)=151.756475696879…`.

---

## 4. Theorem 3 - sharpened uniform C19 hypothesis and conditional chain (`PROVED` / `PROVED-CONDITIONAL`)

**Definition `(H-OPE-sum)`.** There exist constants `C_d<∞` for `d≥8`, a small-distance radius `r_0>0`, and a fixed integer `P≥0` such that on scaled cluster tests, for all `0<r≤r_0` and all channels `d≥8`,
```
|C^C_{W_7,B}(r)| ≤ C_d r^{d-11} (1+|\log μr|)^P,      Σ_{d=8}^{∞} C_d L^{-(d-7)} < ∞,      (4.1)
```
with finitely many coarse scales `s_j>r_0` bounded by a fixed constant (absorbed into a fixed log power). `(H-OPE-sum)` keeps the fixed-`d_C≤5` exact subtraction and the remainder bound of `(H-OPE-ext)`, and `(H-I1-unif)` (single joining-scale constant) as in earlier report.

**Theorem 3.**
1. **(Sufficiency, `PROVED-CONDITIONAL`.)** Under `(H-I1-unif)+(H-OPE-sum)` with exact subtraction of `{0,4,5}` (or `{4,5}` after the single-field `d_C=0` vanishing), the `m=0,1,2` post-subtraction channel sum is bounded by
   ```
   C'' β_N a (1+\log(1/a))^{P+1}
   ```
   with `C''` independent of `N,a,D`; raw pairing is `O(a^{-1}(1+\log(1/a))^{P+1})`, i.e. `σ=1<2`. Hence `(IB_η)` holds for every `η∈(0,1)` (endpoint `η=1` iff `P=0`, else fails by the log), then `(FT1)` and Smith `thm:ward` on scalar-sector probes, `s08:F3`, and with independent `E` scalar `E1` and Wightman reconstruction on `(H_0,\mathfrak D_0)`.
2. **(Necessity for the tail, `PROVED`.)** For the `m=0,w=7,d≥8` channel family alone, with the natural single-channel scaling `|C^C(r)|~C_d r^{d-11}`, a bound uniform over `N` and truncation `D` exists iff `Σ_{d≥8} C_d L^{-(d-7)}<∞` (Theorem 1). If the top-scale values realize `C_d` and the series diverges, no uniform-in-`D` constant exists: the top-scale partial sum diverges as `D→∞`.
3. **(Strict weakening of `(H-OPE-tail)`, `PROVED`.)** `(H-OPE-tail)` (`C_d≤C R^d`, `R<L`) implies `(H-OPE-sum)` because `Σ_{d≥8}R^d L^{-(d-7)}=R^8/(L-R)<∞`. The converse fails: `C_d=L^d/[p(p+1)]` (`p=d-7`) satisfies `(H-OPE-sum)` (sum `=L^7<∞`) but violates every exponential bound `C_d≤C R^d` with `R<L` (since `C_d^{1/d}→L`). Thus Theorem 3 strictly enlarges the uniform admissible class.

*Proof.* Combine Theorem 1 with the `d=6` exact raw factors `a^{-1}L(1-a)/(L-1)` for `(m=0,w=7)` and `(m=1,w=6)`, the `d=7` sum `N`, and the `m=2` bound `O(L^2/(L-1))`; the `Σ_j` versions of (2.2) give the stated uniform bound. The consumer arrows are the quantifier-audited ones of earlier report/earlier report/earlier report (`s07:prop:FT`, `thm:ward`, `s08:F3`, `s10:reconstruction-thm`). Nothing here discharges `(I1)/(H-I1-ext)/(H-OPE-ext)/(H-OPE-sum)` for actual Wilson or `E`. `q.e.d.`

**Scope notes (load-bearing, unchanged).**
- `d_C=0` remains an independent item unless the single-field identity `μ_a(A_0^χ)=0` is invoked; multi-field probes can leave a connected correlator of remaining fields. Formal minimal subtraction `{0,4,5}`, reduced `{4,5}` after that.
- `m=0,1,2` Taylor truncation is load-bearing: retaining all odd `m` with `w=6,d_C=6` gives `~a^{-1}` per `m` (each `m` contributes `Θ(a^{-1})`), so termwise Taylor resummation diverges.
- The logarithmic endpoint remains as in earlier report/earlier report: with `P>0`, `η=1` (or `η=1-κ`) fails; all `η∈(0,1)` hold.

---

## 5. Counterexample/erratum to earlier report Remark 3.2 and corrected reading of the critical counterexample (`COUNTEREXAMPLE`, kinematic)

**Claim audited (earlier report Remark 3.2).** "More generally, coefficients satisfying a single uniform bound `c_d≤C L^{εd}` with `ε<1` give geometric convergence with constant `C L/(L-1)^2·(1/(1-L^{ε-1}))`."

**Exact counterexample.** Take `L=4`, `ε=1/2`, `R=L^ε=2`, `C=1`. The claimed constant is `L/((L-1)^2(1-L^{ε-1}))=4/(9·(1-1/2))=8/9`. Already the single channel `d=8` (`p=1`) with `c_8=R^8=256` gives, since `S_1(L,N)=(1-a)/(L-1)` increases to `1/3`,
```
M_N^{(D=8)} = 256(1-a)/3 ↑ 256/3 = 85.333… > 8/9.
```
The exact full limit is `M_∞=R^7 E_4(2)=2^7·1.185597466381867…=151.756475696879… > 8/9` (certified rational interval in `checks.py` §5). The error is a missing factor: the correct uniform bound for `c_d≤C R^d` (`R<L`) is `C R^8 L/((L-R)(L-1))`, i.e. `C L^{8ε}/((L-1)(1-L^{ε-1}))`; at `L=4,R=2` this is `512/3=170.666… ≥151.756…`, which holds. At `ε=0` (`R=1`) the two formulas coincide with `L/(L-1)^2`; for `ε>0` the displayed earlier report formula omits the factor `L^{8ε-1}(L-1)` (here `192`). The corrected statement is
```
c_d ≤ C L^{εd} (ε<1), R=L^ε  ⇒  M_N^{(D)} ≤ C L^{8ε} / [(L-1)(1-L^{ε-1})] = C R^8 L / [(L-R)(L-1)].
```

**Corrected reading of `c_d=L^d` at growing `D`.** earlier report's Theorem 3.1 (fixed-`D` constants `C_D` do not give a `D`-independent bound) is confirmed. Its explicit choice `D=a^{-3}+7` gives `σ=3>2` and fails; but the sharp failure boundary is different:
- `c_d=L^d`, `D(a)=a^{-1}+7`: `M=L^7(D-7)(1+o(1))≈L^7 a^{-1}` gives `σ=1<2`; `(IB_η)` still holds for every `η∈(0,1)` (with log power `Q=2` from `d=7`/conversion).
- `D(a)=a^{-2}`: `σ=2` (critical failure); `D(a)=a^{-2}/(\log)^q` still fails `σ<2`; any `D(a)=o(a^{-2})` passes `σ<2`.
- `D(a)=a^{-β}`: `σ=β`; logarithmic `D(a)=θ\log_L(1/a)` gives `M≈L^7θ\log(1/a)/\log L`, `σ=0` with one log, so even the critical sequence is harmless at logarithmic truncation. Thus a `D(a)`-growing truncation is not automatically incompatible with `σ<2`; the obstruction is the **rate** (or any `D`-independent constant when `C_D→∞`).

**Critical-rate non-geometric correction.** earlier report's phrase "coefficients at the critical rate `c_d≈L^d` produce the linear-in-`D` divergence" is true for exactly `c_d=L^d` (or `c_d L^{-d}` with a non-summable limit), but the rate `ρ=L` alone is not decisive:
- `c_d=L^d/[p(p+1)]`: `M_∞≤L^8/(L-1)<∞`, so `ρ=L` yet the full infinite channel tail is harmless;
- `c_d=L^d/p`: `M_N^{(D)}≥L^7H_P~L^7\log D` diverges logarithmically;
- exact criterion: `Σ c_d L^{-(d-7)}<∞` (Theorem 1).

**Supercritical truncations.** For `c_d=R^d`, `R>L`, even supercritical coefficients remain compatible with `σ<2` if `D(a)` grows only logarithmically with the precise rate `θ<2/\log_L(R/L)` (`σ=θ\log_L(R/L)`); any algebraic `D(a)=a^{-β}` produces super-polynomial growth (`σ=∞`). This completes the phase diagram in the `(R,D(a))` plane.

---

## 6. Stochastic/kinematic status and what is *not* claimed

These are finite/exact channel-count and coefficient-summability statements (existence-side kinematics) plus a conditional consumer chain; they are **not** estimates for the actual 4D SU(2) Wilson measure and do not construct a Wilson OPE. Specifically:
- Actual Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(H-OPE-sum)`, `(I2)`, `E` (Hyp. 10.16), scalar `E1`, Wightman reconstruction, sharp-time operator fields, full-frame/nonscalar `E1`, mass gap: **`OPEN`**.
- `(H-OPE-sum)` is a genuine weakening of `(H-OPE-tail)` as an abstract hypothesis on channel coefficients, but whether the actual Wilson OPE coefficients satisfy it is part of the open `(H-OPE-ext)` input (Smith's dictionary does not contain `R_ν`).
- No top-tier/a candidate result actual-Wilson result is claimed.

---

## 7. Certified computation and cross-checks

Run `checks.py` (pure stdlib, exact `Fraction`, deterministic) → **3222 PASS / 0 FAIL**. Coverage:
1. **Channel sums/bounds:** closed form `S_p(L,N)=(1-a^p)/(L^p-1)` and two-sided `L^{-p}≤S_p≤[L/(L-1)]L^{-p}`; limit identity `S_p+a^p/(L^p-1)=1/(L^p-1)`; monotonicity `N`; exact `N=1` value.
2. **Tail criterion:** direct double sum vs closed sum for unit, `R=1/2`, sparse, polylog, and `R=2 (L=4)` profiles; exact two-sided bounds; monotonicity in `D`; full unit tail bound.
3. **Phase diagram:** subcritical closed form and bound `R^8 L/((L-R)(L-1))` over rational `L,R,N,P`; critical exact identity (3.2), sandwich (3.3); supercritical two-sided bounds (3.5).
4. **Certified enclosures:** `E_L(1)` for `L=2,3,4,5,7,16` with exact tail bound; `E_2(1)=1.606695152415291763…` verified in a 15-digit rational interval; `E_L(R)` for `(L,R)=(2,1/2),(4,2),(4,3),(3,2),(16,8)`; `M_∞(4,2)=151.756475696879…`.
5. **Counterexample:** exact `L=4,ε=1/2,C=1` constants `claimed 8/9`, `d=8` term `256/3`, correct bound `512/3`, certified `M_∞` bracket.
6. **Borderline sequences:** `L^d/[p(p+1)]` exact telescoping and uniform bound; `L^d/p` harmonic lower bound `L^7H_P`.
7. **Independent cross-checks of inherited arithmetic:** earlier report `D=71` witness (`L=2,N=2`, `M≥L^7(D-7)`, `a^2M≥L^7/a`), `m=0,1,2` raw table and `m=0,d=6 = m=1,d=6`; earlier report aggregate bound `Σ_j s_j^q/(1-s_j)≤[L/(L-1)]S_q`; earlier report `w=8,d=6` factor `5/4` refuting `a^{-1}/(L-1)` and confirming `≤L/(L-1)`; earlier report partial sum `Σ_{n=0}^4 81^n=43584805`; earlier report `√7` bracket and `U_2` bracket `9/16<U_2<19/32`.

No files outside this slot's dedicated directory are modified.

---

## 8. Dependency edges, exact labels, and handoff

```
(H-I1-unif) + (H-OPE-sum) + exact {0,4,5} subtraction + w>=6 (parity gives 7) + P fixed
  ⇒ m=0,1,2 raw channel sum O(a^{-1}(log)^{P+1}) (σ=1<2)     [Theorem 1 + Theorem 3, PROVED-CONDITIONAL]
  ⇒ (IB_η) for every η∈(0,1)  ⇒ (FT1),(FT)  ⇒ thm:ward (scalar probes)  ⇒ F3
  ⇒ [with independent E] E1_scalar  ⇒ [with E0',E2,E3] Wightman reconstruction on (H_0, D_0)
exact channel-tail criterion: sup_{N,D} Σ_{d=8}^D c_d S_{d-7}(L,N)<∞ ⇔ Σ c_d L^{-(d-7)}<∞   [PROVED]
geometric phase: c_d=R^d: R<L summable with limit R^7 E_L(R); R=L: M≈L^7 D, σ<2 ⇔ D=o(a^{-2});
                 R>L: M≍(N or 1)(R/L)^D; critical-rate non-geometric c_d=L^d/[p(p+1)] summable [PROVED]
earlier report Remark 3.2 general-epsilon constant: refuted (L=4, eps=1/2: 8/9 < 256/3 <= M_inf=151.756…) [COUNTEREXAMPLE kinematic]
actual Wilson (I1),(H-I1-ext),(H-OPE-ext),(H-OPE-sum),(I2),E,E1,Wightman,gap: OPEN
```

**Handoff items for the C19 chief/integrator:** (i) patch earlier report Remark 3.2's general-`ε` constant and the reading of the `c_d=L^d` truncation threshold (`D=o(a^{-2})`, not "any growing `D`"); (ii) use `(H-OPE-sum)` as the sharp minimal uniform tail hypothesis (or `(H-OPE-tail)` for a simpler sufficient version); (iii) use certified `E_2(1)=1.606695152415291763…` as the exact unit-tail constant instead of `≤2`; (iv) keep the strict labels above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
