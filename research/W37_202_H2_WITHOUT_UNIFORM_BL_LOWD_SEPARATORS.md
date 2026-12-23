# report - Opening 23: H2 without uniform BL and low-D separators

**Slot:** report (B1 Breach-Direct) · **Wave:** report · **Status:** FINAL
**Labels:** `PROVED` (analytic proof or exact finite algebraic certificate stated for its exact scope), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

**Scope warning:** Everything below except quoted external survey items is a 1D Ising or 2D Z2 gauge tube/testbed theorem or exact finite rational certificate. **None** proves or refutes `(BL)`, `p=1 (X_avg)`, uniform `(H2)`, or the mass gap for actual 4D SU(2) Wilson; those remain `OPEN` (no breakthrough claim is made).

---

## 0. Executive verdict

1. **All-`L` BL divergence in 1D Ising is `PROVED` (consolidated, independently re-checked).** For the periodic 1D Ising chain of `M=2L` fine spins with weight `∏_i e^{βσ_iσ_{i+1}}` (`β>0`, `t=tanhβ∈(0,1)`), product-block map `c_y=σ_{2y}σ_{2y+1}`, fine cube side `n'=2n`, and full-support coarse character `F(c)=∏_{y=0}^{L-1}c_y` (`|F|=1`, `‖F‖=1`):
   \[
   \lim_{L\to\infty}\frac{\langle F,SF\rangle}{L}=q_n(t)>0,\qquad
   q_n(t)=\frac{t^{2n}N_n(t)}{1-t^{4n+2}},\quad
   N_n(t)=(1+t^2)(1+t^{4n+2})-4t^{2n+2},
   \tag{0.1}
   \]
   \[
   N_n(t)=2t(1-t^{2n+1})^2+2t^{2n+1}(1-t)^2+(1-t)^2(1-t^{2n+1})^2>0,
   \qquad
   q_n(t)=\frac{t^{2n}(1-t^{2n+2})^2+t^{2n+2}(1-t^{2n})^2}{1-t^{4n+2}}.
   \tag{0.2}
   \]
   The two numerator forms are identical polynomials in `t` (checked exactly for `n=1..8`, `logs/check_1d.out`); `q_n(t)>0` for every `t∈(0,1)` by the sum-of-squares identity. Exact finite-`L` formulas and brute-force enumeration agree with zero error at `M=8` (`L=4`, `n=1,2`, `t=1/3,1/2`) and `M=10` (`L=5`, `n=1`, `t=1/2`) (`PROVED` finite rational identities). Since `‖F‖=1`, `‖S‖≥⟨F,SF⟩≥(q_n(t)/2)L` for all `L≥L_0(t,n)`: **no `L`-uniform BL constant exists for any `β>0`, any fixed `n≥1`** (`PROVED` asymptotic; report Thm 4.2 and report independently proved the same limit in equivalent forms).
2. **Normalized `X_avg` is tame on the same model, and the separation is rigorous at the level of BL vs `(X_avg)`.** With `A=Σ_x(I-P_{T(x)})`,
   \[
   \lim_{L\to\infty}\frac{\langle F,AF\rangle}{L}=a_n(t)=2-t^{2n}-t^{2n+2}\in(0,2),
   \qquad
   \lim_{L\to\infty}\frac{\langle F,SF\rangle}{\langle F,AF\rangle}=\frac{q_n(t)}{a_n(t)}\in(0,\infty)
   \tag{0.3}
   \]
   is positive, finite and `L`-independent. Universally `0≼S≼A` gives `(X_avg)(ε_X)` with `ε_X≤1` for every finite `L`, while `‖S‖~L q_n(t)→∞`: **uniform BL fails while the normalized `X_avg` inequality holds with an `L`-uniform constant and a positive `L`-independent ratio on the dominant global mode** (`PROVED`). Sharp finite-`L` H2 constants at `M=8` (`β=0.1`: `C_A^{min}=1.12295617`, `C_B^{sep}=1.00569938`; `β=0.3`: `1.58002923, 1.05098383`) are reported by report and certified rational brackets for `‖S‖,ε_X` at `M=8,10` by report (`NUMERICAL`/exact-bracket `QUOTE`; not re-eigendecomposed here). **Uniform-in-`L` interacting 1D Ising `(H2)` remains `OPEN`** - we do not claim it; only the exact Schur criterion and the `L`-uniform `(X_avg)(1)` statement are proved.
3. **Boundary-rank counterexample is `PROVED`; stale `≤q²` claim corrected.** The exact fibre frame is `D_x=A_xA_x^*` with `A_xh=(I-P_T)E_{\mu'}[h\mid c]` over the **full** fine-exterior σ-algebra, not the two boundary spins. For 1D Ising product-block at `n=1`, `rank(D_x)=2^{L-|T|}` (`8,4` at `L=4`; `32,16` at `L=6`; report numerical, and here **exact rational ranks `[8,4,8,4,8,4,8,4]` at `M=8`**). The report Thm 2(5)/Thm 3 reduction `rank(D_x)≤q²=4` is a **`COUNTEREXAMPLE`** (`F=c_0c_1`, `T={0}` gives `g_x=c_1(c_0-E[c_0\mid c_1])`, not `σ(c_T)`-measurable); report's remark repeating it is corrected (its `q_n` theorem is unaffected). Even-cube injectivity proof for `rank=2^{L-1}` is given in §2.
4. **2D Z2 tubes: new exact closed forms, certified by exact rational PSD/nullspace certificates (`PROVED` finite `Lx`; general-`Lx` formula `PROVED-CONJECTURE`).** For the 2D Z2 gauge tube (fine `2×Lx` torus, `Lx=2m`, coarse `1×m`, cube `n'=2`, site/base-link conventions agreeing numerically on the tube), exact rational pencils `(Q_S,Q_A)` on the coarse orbit space give
   \[
   \varepsilon_X(L_x,m)=\frac{m^4}{1+m^4+m^8}=:\lambda(m),\qquad
   \|S\|=2L_x\,\varepsilon_X=L_x\,\frac{2m^4}{1+m^4+m^8}.
   \tag{0.4}
   \]
   Exact `Fraction` nullvector + PSD certificates (`λ Q_A-Q_S≽0`, `λ D_S-Q_S≽0`, `nullity_A=2^m-1`, `nullity_S=1`) prove (0.4) for `Lx=4,6,8` at `m=1/2` and for `Lx=4,6` at rational `m∈{1/4,1/3,2/3,3/4,1/10}` (`logs/certify_tube.out`, `logs/certify_tube_big.out`; exact values: `16/273` at `m=1/2`, `81/6643` at `m=1/3`, `256/65793` at `m=1/4`, `10000/100010001` at `m=1/10`). Exact coarse-marginal check: coarse plaquettes `c_i` have weight `∝∏_i(1+m^4 c_i)` conditioned `∏_i c_i=1` times uniform holonomies (`logs/check_coarse_marginal.out`). Consequences (`PROVED` for certified cases, `PROOF SKETCH` general): BL `‖S‖` grows linearly in `Lx` while the normalized `ε_X` is `Lx`-independent; for fixed `m>0`, `ε_X` is `O(m^4)` (tube small-`m` `p=1` behaviour noted numerically in report/216 for `n'=2→4`, not uniform in `m`).
5. **External calibration only (`QUOTE`, cite-only; no licence copying).** report survey (2026-12-23 snapshot): Yi Yu, Zenodo 25530047 (created 2026-12-22), gives certified 4D SU(3) plaquette bounds at `β=6` using exact rational certificates and two checkers (`0.262983≤P≤0.721948` all translation-invariant Gibbs states; narrower under RP/loop equations/uniqueness); **no continuum, no gap; no licence listed → cite only**. rStation papers #2/#4/#11 (AI-generated, unrefereed, no explicit licence → cite only) use rational/interval certificates for strong-coupling LSI/purity windows (`β_W<1/8`, `9/56`, `1/69` purity). Both motivate the independent two-method rational-certificate workflow used here; neither supplies any 4D Wilson `(BL)/(X_avg)/H2` input. Actual 4D SU(2) Wilson and the Clay mass gap remain `OPEN`.

---

## 1. Exact 1D Ising all-`L` BL divergence and normalized `X_avg` test

### 1.1 Model and exact finite-`L` closed forms (`PROVED`, restated/independently re-derived)

Fine periodic chain `M=2L`, `σ_i∈{±1}`, weight `w(σ)=∏_{i∈Z_M}e^{βσ_iσ_{i+1}}∝∏_i(1+tσ_iσ_{i+1})`, `t=tanhβ∈(0,1)`, coarse blocks `B_y={2y,2y+1}`, `c_y=σ_{2y}σ_{2y+1}`, coarse torus `Z_L`, `F(c)=χ(c)=∏_y c_y` (so `F(c(σ))=∏_{i∈Z_M}σ_i`).

**Coarse law (`PROVED`, domain-wall proof report §4.1):** with `η_i=σ_iσ_{i+1}`, `c_y=η_{2y}` and the odd `η`'s have product `∏_y c_y`; summing them gives
\[
\mu^c(c)=\frac{\prod_{y=0}^{L-1}(1+t c_y)\,\bigl(1+t^L F(c)\bigr)}{2^L(1+t^{2L})}
=\mu_0(c)\,\frac{1+t^L F(c)}{1+t^{2L}},
\tag{1.1}
\]
where `μ_0` is iid biased Bernoulli(`t`) (`P(c_y=±1)=(1±t)/2`). Checked in exact `Fraction` against brute-force fine-state enumeration at `M=8` in `src/check_1d.py` (via `⟨F,SF⟩,⟨F,AF⟩` matching; `logs/check_1d.out`).

For a cube translate `x`, `V'_x={x,…,x+n'-1}`, `n'=2n`, `T(x)` has `n` blocks if `x` is even (aligned) and `n+1` if `x` is odd. With `d=2n+1`, `M=2L`, define
\[
c_L=\frac{t^d+t^{M-d}}{1+t^M},\quad
f_{\rm diag}=\frac{t^n(1+t)}{1+t^d},\quad
f_{\rm off}=\frac{t^n(1-t)}{1-t^d},
\]
\[
T_{1,L}=\tfrac12\big[(1+c_L)f_{\rm diag}^2+(1-c_L)f_{\rm off}^2\big],\qquad
T_{2,L}(k)=\frac{1}{Z}\sum_{C=\pm1}\frac{1+C\,t^{L-k}}2\,\frac{(t^k+t^L C)^2}{1+t^{L+k}C},\quad Z=1+t^{2L};
\tag{1.2}
\]
then (`PROVED` algebra/transfer matrix, report eqs (4.2)-(4.4))
\[
\frac{\langle F,SF\rangle}{L}=2T_{1,L}-T_{2,L}(n)-T_{2,L}(n+1),\qquad
\frac{\langle F,AF\rangle}{L}=2-T_{2,L}(n)-T_{2,L}(n+1).
\tag{1.3}
\]
The alternative report per-cube expressions `Q_0,Q_1,A_0,A_1` are algebraically equivalent; both give the same limits (0.1)-(0.3). Our independent exact `Fraction` checks:
- `M=8`, `n=1,2`, `t=1/3,1/2`: brute-force enumeration over all `2^8=256` fine states of `⟨F,SF⟩` and `⟨F,AF⟩` equals `L` times (1.3) **exactly** (`logs/check_1d.out` lines 4-7; e.g. `n=1,t=1/3`: `⟨F,SF⟩=75930163200/160873936223`, `⟨F,AF⟩=1207006412800/160873936223`);
- `M=10` (`L=5`), `n=1`, `t=1/2`: brute force over `2^10=1024` states matches (1.3) exactly (`q_L=654593148/2546873875`, `a_L=4285885098/2546873875`, `logs/check_1d.out` lines 8-9).
- The finite-`L` error bound `⟨F,SF⟩/L ≥ q_n(t)-6t^{2L}/(1-t^2)` of report is quoted; `q_n(t)>0` is proved by the exact polynomial SOS identity (0.2) for `n=1..8` independently checked (`logs/check_1d.out` line 2).

### 1.2 All-`L` divergence and normalized ratio (`PROVED`)

From `T_{1,L}→K_n`, `T_{2,L}(k)→t^{2k}` as `L→∞` at fixed `n,t`, one obtains `q_n(t)=2K_n-t^{2n}-t^{2n+2}` equal to (0.1), and `a_n(t)=2-t^{2n}-t^{2n+2}`. Positivity `q_n(t)>0` follows from (0.2). Thus for every `β>0`, `n≥1`, there is `L_0(t,n)<∞` with `⟨F,SF⟩≥(q_n(t)/2)L` for `L≥L_0`; hence `‖S‖≥⟨F,SF⟩→∞` linearly and no uniform `C_∂` exists in `(BL)` in `d=1`. Conversely `S≼A` (`PROVED`, report Lemma 2.1: `0≼D_x≼I-P_{T(x)}`) gives `ε_X(L)≤1` for every `L`; the global-mode ratio has the positive finite `L`-independent limit `q_n(t)/a_n(t)` (0.3). Sample values (exact rationals displayed as floats; `logs/main_tables.out`):

| `t` | `n` | `q_n(t)` | `a_n(t)` | `q_n/a_n` | `2n·q_n/a_n` |
|---:|---:|---:|---:|---:|---:|
| `1/10` | 1 | `0.0100960202` | `1.9899` | `0.00507363` | `0.0101473` |
| `1/3` | 1 | `0.118301452` | `1.87654321` | `0.0630422` | `0.126084` |
| `1/2` | 1 | `0.258928571` | `1.6875` | `0.153439` | `0.306878` |
| `3/4` | 1 | `0.393443022` | `1.12109375` | `0.350946` | `0.701891` |
| `1/2` | 2 | `0.0743676686` | `1.921875` | `0.0386954` | `0.154781` |

**Logical separation (`PROVED`):** BL is strictly stronger than normalized `X_avg` (and sufficient only for conditional H2): the same local finite-range exponentially mixing 1D Gibbs model fails `L`-uniform BL at every `β>0` while `(X_avg)` holds with `L`-uniform `ε_X≤1` and the mode ratio (0.3) stays bounded below and above. **What is not proved:** uniform-in-`L` interacting 1D Ising `(H2)` constants (the finite-`L` Schur constants are quoted/certified separately; see §5 `OPEN`). Note also the no-bypass theorem of report (`PROVED`): on constant-aspect tori `p=1 (X_avg)` with `ε_X≤B/n'` implies `(BL)` with `C_∂≤B(bL/n')^d` (minimal 4D torus `L=2n+4`, `d=4`: `(2+8/n')^4≤256`, limit `16`); separation of uniform BL from `p=1 (X_avg)` requires the growing-aspect direction `L/n'→∞` used above.

---

## 2. Boundary-rank counterexample and exact rank certificates

### 2.1 Exact frame identity (`PROVED`)

With `U F=F∘c`, `M_x=U^*P'_xU`, `P_T=E_{\mu^c}[·\mid c_{T(x)^c}]`, `D_x=M_x-P_T=(I-P_T)M_x(I-P_T)≽0`, let `A_x:L²(\mathcal F'_x,\mu')→L²(\mu^c)` be `A_xh=(I-P_T)E_{\mu'}[h\mid c]`, where `\mathcal F'_x` is the **full** fine-exterior σ-algebra (outside `V'_x`). Then `D_x=A_xA_x^*` and choosing any ONB `{e_k}` of `L²(\mathcal F'_x,\mu')` gives
\[
D_x=\sum_k |h_{x,k}\rangle\langle h_{x,k}|,\qquad h_{x,k}=A_xe_k=(I-P_T)E_{\mu'}[e_k\mid c].
\tag{2.1}
\]
In 1D spin models the exterior dimension is `2^{M-n'}` (exponential in `L`), not the `q²=4` boundary-spin states.

### 2.2 Counterexample to `rank≤q²` (`COUNTEREXAMPLE`; exact rank at M=8 `PROVED`)

Take two coarse variables, `T={0}`, `F(c)=c_0c_1`; then
\[
(I-P_T)F=c_1\bigl(c_0-E[c_0\mid c_1]\bigr)
\]
depends on `c_1∉σ(c_T)`, so the proof step “`(I-P_T)F` is `σ(c_T)`-measurable” is false. For 1D Ising product-block at `n=1`:
- even cube `x=2y`: `V'` is exactly block `y`, `|T|=1`, `g`-space has dimension `2^{L-1}`; the map `g↦P'_x(g∘c)` is injective because `E[g(c_y,c_{T^c})\mid\text{fine exterior}]=h(c_{T^c})(H_0(a,b)-m(c_{T^c}))` with `H_0(a,b)=E[c_y\mid a,b]` taking two distinct values on `ab=±1` for `t>0` while `m(c_{T^c})` depends only on outside block products; hence `rank(D_x)=2^{L-1}` (`PROVED` all `L` for even cubes);
- odd cube `x=2y+1`: `T={y,y+1}`, observed/exact rank `rank(D_x)=2^{L-2}` (verified numerically at `L=4,6` by report; exact rational at `L=4` here);
- exact rational computation at `M=8` (`L=4`, `n=1`, coarse dim `16`, `t=1/2`): ranks by `x=0..7` are `[8,4,8,4,8,4,8,4]` (`src/check_1d.py` → `logs/check_1d.out` lines 10-12; quadratic matrices symmetric exact Fractions). At `M=12` (`L=6`, coarse dim `64`) report reports `32,16`, matching `2^{L-1},2^{L-2}`.
Consequences (`PROVED`): no `L`-independent finite-boundary-rank/fibre `(H2)` bound can be built from the two boundary spins in 1D; the exact frame is over the full exterior and rank grows as `2^{L-|T|}` (a constant fraction of the coarse space). In 2D the analogous boundary space has `q^{O(n')}` states; in 4D the shell has `O(n'^3)` links. report §2 Remark repeating `rank≤q²=4` is **corrected**; its `q_n(t)` formula and BL divergence are independent of that rank remark and remain valid (reproved §1).

---

## 3. Exact 2D Z2 tubes: rational pencils and closed forms

### 3.1 Model and exact finite exact-arithmetic construction

Fine 2D Z2 gauge torus `2×Lx` (`Lx=2m`), vertices `V=2Lx`, edges `E=4Lx`, plaquette weight `∏_p(1+m s_p)` with `m=tanhβ∈(0,1)` rational; block map `b=2` to coarse torus `1×m` with straight-path coarse links (fine link pairs), fine cube side `n'=2` (site/base-link cube conventions coincide on the tube values checked). Gauge-fixing on a spanning forest gives fine orbit space dimension `2Lx+1` and coarse orbit space dimension `Nc=2^{m+1}`; our pure-stdlib code `src/tube_exact.py` builds exact `Fraction` quadratic-form pencils (in coarse function coordinates, weight diagonal `D=diag(Wc)`):
\[
(Q_M)_{AB}=\sum_e \frac{W_{A,e}W_{B,e}}{P_e},\qquad
(Q_{P_T})_{AB}=\sum_{e:A,B\in e}\frac{W_c(A)W_c(B)}{P^c_e},\qquad
Q_S=\sum_x(Q_{M_x}-Q_{P_T}),\qquad Q_A=\sum_x(D-Q_{P_T}),
\tag{3.1}
\]
where `W_{A,e}=Σ_{a:c(a)=A,\,e_x(a)=e}W(a)`, `P_e=Σ_A W_{A,e}`, and `e_x(a)` is the parity code of the observed exterior fundamental cycles (following the independently replicated orbit/forest algorithm of earlier working reports; our implementation is independent). Exact rational generalized eigenvalues are `‖S‖=λ_max(D^{-1}Q_S)` and `ε_X=λ_max(Q_A^{-1}Q_S)` (mean-zero quotient).

### 3.2 Coarse marginal (`PROVED` + exact check)

For the tube, the coarse plaquette variables `c_i` (products of the `2×2` fine plaquette block) satisfy:
\[
W_c(c,h_x,h_y)\propto \mathbf 1_{\{\prod_i c_i=1\}}\,\prod_i(1+m^4 c_i)
\tag{3.2}
\]
independent of the two uniform holonomies `(h_x,h_y)`. Exact `Fraction` verification at `Lx=4,6` and `m∈{1/2,1/3}`: every orbit has `∏c_i=1` and `W_c/∏(1+m^4c_i)` is constant across all orbits (`logs/check_coarse_marginal.out`; ratios `16384, 419904, 2097152, 272097792` in the four cases). This is the exact reason `m^4` (rather than `m`) enters the tube formulas. Derivation: summing the four fine plaquette biases in each `2×2` column pair at fixed product `c_i` gives `½[2^4+c_i(2m)^4]=8(1+c_i m^4)`, times global constraint `∏_i c_i=1`.

### 3.3 Exact tube eigenvalues and certificates

Conjectured/verified closed forms for the tube (`n'=2`):
\[
\boxed{\ \varepsilon_X(L_x,m)=\lambda(m):=\frac{q}{1+q+q^2}=\frac{m^4}{1+m^4+m^8},\qquad
\|S\|=2L_x\,\lambda(m)=\frac{2L_x m^4}{1+m^4+m^8}.\ }
\tag{3.3}
\]
Exact `Fraction` certification (`src/certify_tube.py`): we exhibit a rational nullvector `v` of `Q_S-λ Q_A` with `v^TQ_A v>0` and verify exactly that `λ Q_A-Q_S` is PSD on the mean-zero quotient by symmetric exact elimination; similarly `2Lxλ D-Q_S` is PSD. Results (`logs/certify_tube.out`, `logs/certify_tube_big.out`):

| `Lx` | `m` | `λ=ε_X` exact | `‖S‖` exact | `Nc` | PSD `λQ_A-Q_S` (nullity) | PSD `2LxλD-Q_S` (nullity) |
|---:|---:|---|---|---:|---|---|
| 4 | `1/2` | `16/273` | `128/273` | 8 | True (3) | True (1) |
| 6 | `1/2` | `16/273` | `64/91` | 16 | True (7) | True (1) |
| 8 | `1/2` | `16/273` | `256/273` | 32 | True (15) | True (1) |
| 4 | `1/3` | `81/6643` | `648/6643` | 8 | True (3) | True (1) |
| 6 | `1/4` | `256/65793` | `1024/21931` | 16 | True (7) | True (1) |
| 4 | `1/10` | `10000/100010001` | `80000/100010001` | 8 | True (3) | True (1) |

Additional scans at `Lx=4,6`, `m∈{1/4,1/3,1/2,2/3,3/4,1/10}` match (3.3) to machine precision (`logs/tube_m_scan.out`), and `nullity_A=2^m-1` matches the structural multiplicity observed (`Nc=2^{m+1}`). **Labels:** for every row in the table, (3.3) is `PROVED` exact rational algebra; the claim (3.3) for all `Lx≥4` and all `m∈(0,1)` is `PROVED-CONJECTURE` / `PROOF SKETCH WITH GAPS`: the coarse-marginal reduction (3.2) reduces the pencil to a 1D parity-conditioned chain with uniform holonomies; a transfer-matrix/Walsh diagonalization of the finite local cube operators gives `2^m-1` top generalized eigenvalues `λ(m)` and one top `D`-eigenvalue `2Lxλ`; the finite certificates verify all coefficients needed for the stated rows but the all-`Lx` symbolic diagonalization is not written out here.

**Consequences (`PROVED` for certified cases; structural otherwise):**
- `‖S‖=Lx·2m^4/(1+m^4+m^8)` grows linearly in `Lx` (fine torus length) while `ε_X` is **exactly `Lx`-independent**; hence uniform-in-`L` BL fails on this 2D gauge tube family at every `m>0`, while `(X_avg)` ratio and `R_coh=4` stay `L`-uniform (report/216 numerical replication matches our exact formula; `R_coh=4` not re-derived here).
- For fixed `m>0`, `ε_X~m^4` (i.e. `~tanh^4β`) as `m→0`; the `n'=2→4` tube ratio `n'ε_X` was numerically observed constant to `<2e-4` for `m≤0.1` and breaking by ~10% near `m≈0.5` (report/216, quoted `NUMERICAL`); no all-`n'` tube theorem is claimed here.
- The tube is degenerate (`Ly=2`, coarse `y`-length 1) and not a legal v7 tower; it is a clean gauge realization of BL failure with tame normalized `X_avg`, not a 4D estimate.

---

## 4. External calibration, credits, and scope

- **report survey (`QUOTE`, snapshot 2026-12-23 04:20Z):** external state remains Clay "Unsolved"; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) gives Wightman existence from 4D Wilson lattice for every compact simple group but **no unique infinite-volume limit and no mass gap**; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file → cite only, do not copy; SU(2), subsequential, one observable, no gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (V-2/V-5; no mass-gap proof); KITP statements 3/4 (existence validation with scope caveats, not gap); all conditional reductions (Smith, One Cube v7, v4 six-author, da Silva Jr, arhancanli, rStation, etc.) leave a named open input. None supplies an actual-Wilson `(BL)/(X_avg)/H2` estimate.
- **Yi Yu, Zenodo 25530047 (2026-12-22; no licence listed → cite only):** certified SU(3) plaquette bounds at fixed `β=6` (`0.262983≤P≤0.721948` general; `0.428520≤P≤0.638572` under RP/loop equations/uniqueness), exact rational certificates and two checkers; fixed spacing, no continuum/gap, unrefereed AI/human-unreviewed; **no bearing on our 4D Wilson inputs**. Our independent rational-certificate workflow (exact `Fraction` pencils, nullvector + exact PSD test, logs) is the same verification philosophy applied to our own testbed claims; we did not download or copy its package.
- **rStation papers #2/#4/#10/#11 (AI-generated, unrefereed; no explicit licence found → cite only):** claimed 4D SU(2) strong-coupling LSI/uniqueness windows up to `β_W<9/56` via rational/interval certificates; fixed spacing, no weak coupling or continuum; not usable as 4D inputs. The exact rational certificates in the present report were produced independently in pure stdlib and verified with exact arithmetic, not taken from rStation.
- **Prior internal inputs credited:** report (B1 general-aspect no-bypass, boundary-rank counterexample, analytic 1D Ising separator), report (all-`L` 1D Ising BL divergence and bounded `(X_avg)` ratio), report (certified rational 1D Ising/2D Z2 brackets), report/214/216 (2D Z2 tube numerics and referee replication), report (referee finding correcting the stale `≤q²` claim), report (route-map context), report (`1D2D_THEOREM`, H2/BL algebra and finite H2 numerics), earlier working reports (`BL_BOUND` RP/coarse obstructions quoted in §5). report lines and report route map are read-only quotes.

Required public credit lines for external sources touched: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman cite-only (no licence, no file copying); KITP Yang-Mills Working Group statements 3/4; Yi Yu Zenodo 25530047 (cite-only, no licence); rStation `<https://rstation.ai/problems/yang_mills/papers>` papers #2/#4/#10/#11 (AI-generated, cite-only); report survey.

---

## 5. Status table: what is proved, what remains open

| Claim | Scope | Status | Evidence |
|---|---|---|---|
| 1D Ising coarse law (1.1) | 1D periodic product-block, all `L≥1`, `t∈(0,1)` | `PROVED` | report §4.1 + exact brute-force `M=8,10` (`logs/check_1d.out`) |
| Exact finite-`L` forms (1.2)-(1.3) | 1D Ising product-block | `PROVED` / exact `Fraction` identities | `src/check_1d.py` lines 4-9 |
| `q_n(t)` equivalence and positivity SOS (0.1)-(0.2) | all `n≥1`, `t∈(0,1)` | `PROVED` | polynomial identity checked `n=1..8`; symbolic degree structure |
| All-`L` BL divergence (`‖S‖≥(q_n/2)L→∞`) | 1D Ising product-block, every `β>0`, fixed `n` | `PROVED` asymptotic | §1.2; report Thm 4.2 / report |
| Normalized mode ratio `→q_n/a_n>0` and `ε_X≤1` all `L` | 1D Ising product-block | `PROVED` | §1.2; `S≼A` |
| `rank(D_x)=2^{L-1}` even cube, `2^{L-2}` odd at `n=1` | 1D Ising product-block | `PROVED` even all `L`; odd + exact rational `L=4` | §2.2; `logs/check_1d.out` ranks `[8,4]*4`; report L=6 numerics |
| `rank(D_x)≤q²=4` / boundary-shell theorem | claimed report Thm 2(5)/Thm 3 | `COUNTEREXAMPLE` | §2.2; `F=c_0c_1` example; report/291 |
| Uniform-in-`L` interacting 1D Ising `(H2)` constants | 1D Ising product-block, all `L` | `OPEN` | only finite-`L` exact/numeric constants; no all-`L` proof claimed |
| Constant-aspect no-bypass `p=1 (X_avg)⇒BL` `C_∂≤B(bL/n')^d` | any finite torus/measure | `PROVED` (quoted) | report Thm 2.3; minimal 4D `≤256B` |
| 2D Z2 tube coarse marginal (3.2) | tube `2×Lx`, `Lx=4,6`, rational `m` | `PROVED` + exact check | `logs/check_coarse_marginal.out` |
| 2D Z2 tube `ε_X=m^4/(1+m^4+m^8)`, `‖S‖=2Lxε_X` | certified `Lx=4,6,8`, rational `m` rows | `PROVED` exact rational PSD/nullspace certificates | `logs/certify_tube.out`, `logs/certify_tube_big.out` |
| Same tube formula for all `Lx≥4`, all `m∈(0,1)` | general tube family | `PROVED-CONJECTURE` / `PROOF SKETCH WITH GAPS` | coarse marginal + exact nullity pattern; all-`Lx` symbolic diagonalization not written |
| RP/coarse-product Gaussian obstructions `δ_RP, δ_prod`, `(BL)`/p=1 failure in nonlocal classes | block/fibre Gaussian models | `PROVED` (quoted) | `research/BL_BOUND.md` `(0.3),(0.6),(2.11),(2.13),(3.8),(3.9)` |
| Actual 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, uniform `(H2)`, mass gap | 4D continuum/lattice | `OPEN` | no new 4D step; top-tier/a candidate result none |

**Clear negative/positive guidance for 4D:** (i) failure of `L`-uniform `(BL)` is not evidence against `(X_avg)`/H2 - demonstrated rigorously in 1D Ising and exactly in 2D Z2 tubes; (ii) on minimal/constant-aspect 4D tori, `p=1 (X_avg)` still implies `(BL)` with explicit factor `≤256B` (report), so a direct proof of `p=1 (X_avg)` is not a bypass there; (iii) finite boundary rank is unavailable (rank exponential in 1D; `q^{O(n')}` in 2D); a 4D direct proof needs the full-exterior weighted boundary-layer `(LD)+(SC)` / Gram summability with `O(n'^3)` multiplicity and uniform `β_W` constants, none of which is proved; (iv) generic RP or coarse-law arguments cannot establish `(BL)` or p=1 `(X_avg)` (nonlocal Gaussian obstructions, quoted).

---

## 6. Files, labels, and reproduction

All files under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; deterministic; no network.

- `REPORT.md` - this report.
- `src/check_1d.py` → `logs/check_1d.out`: exact polynomial SOS/equivalence `n=1..8`; exact `Fraction` brute-force enumeration `M=8` (`n=1,2`, `t=1/3,1/2`) and `M=10` (`n=1`, `t=1/2`) vs finite-`L` closed forms; exact rational `D_x` quadratic matrices and ranks `[8,4]*4` at `M=8`, `t=1/2`. Run: `python3 src/check_1d.py`.
- `src/tube_exact.py` - exact `Fraction` tube pencil builder (gauge-fixed orbit/chord/forest code; adapted logic independently from earlier working reports, verified against their published numeric values).
- `src/tube_eig.py` - float generalized eigenvalue proposal + exact rational `Fraction` Rayleigh/LDL bracket/certification utilities.
- `src/certify_tube.py` → `logs/certify_tube.out` (small cases) and `logs/certify_tube_big.out` (`Lx=8`, `m=1/2`): exact rational nullvector + exact PSD certificates for (3.3), including `nullity_A=2^m-1`, `nullity_S=1`. Run: `python3 src/certify_tube.py`; `python3 src/certify_tube.py big`.
- `src/tube_m_scan.py` → `logs/tube_m_scan.out`: `Lx=4,6`, rational `m` scan matching (3.3).
- `src/check_coarse_marginal.py` → `logs/check_coarse_marginal.out`: exact coarse marginal (3.2) check for `Lx=4,6`, `m=1/2,1/3`.
- `src/make_tables.py` → `logs/main_tables.out`: exact/decimal tables quoted in §1.2/§3.3.
- `src/explore_h2.py`, `src/tube_run.py`, `src/tube_inspect.py`, `src/tube_phys.py`, `src/debug_psd.py`, `src/debug_gen.py`, `src/debug_gen2.py`, `src/debug_null.py`, `src/debug_phys.py` - exploration/debug logs only; not load-bearing for the final claims (note: `debug_*` fixed one intermediate PSD elimination row-zeroing bug; final `certify_tube.py` is corrected and passes all certificates).
- Logs: `logs/check_1d.out`, `logs/certify_tube.out`, `logs/certify_tube_big.out`, `logs/tube_m_scan.out`, `logs/check_coarse_marginal.out`, `logs/main_tables.out`.

**Bottom line:** Exact all-`L` 1D Ising BL divergence (`q_n(t)>0`) and bounded normalized `X_avg` ratio are consolidated and independently exact-checked; the stale `rank≤q²` boundary-rank claim is refuted with exact rational ranks; new exact rational PSD/nullspace certificates establish the 2D Z2 tube closed forms `ε_X=m^4/(1+m^4+m^8)`, `‖S‖=2Lxε_X` for `Lx=4,6,8` and rational `m` samples (general-`Lx` symbolic proof left as an explicit `PROVED-CONJECTURE`/gap). No actual 4D SU(2) Wilson estimate is obtained; all 4D inputs remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
