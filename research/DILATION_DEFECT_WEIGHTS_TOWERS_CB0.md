# Campaign C20 (E1 Computation/Certification): Complete log-weight inverse norms, sharp two-state tower constants, transfer thresholds, and finite-box (CB0) separation

**Role:** Computation/Certification 1 (E1), Campaign C20 · **Wave:** the current campaign · **Workdir:** `the working archive` only.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `ERRATUM` (audit flag), `COUNTEREXAMPLE`, `OPEN`. Everything below is exact operator theory / abstract positive-partition-family algebra or certified computation; **no actual 4D SU(2) Wilson target is closed** (`(R_p)` p<4, log-improved defect bounds, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap all remain `OPEN`). no breakthrough claim.

---

## 0. New results at a glance

1. **Complete cross-weight norm theorem for all `α,β>0` (`PROVED`; closes a prior report's numerical general-α gap).** For `q>1`, `w^{(α)}_j=q^{4j}(j+1)^{-α}`, and `K(w,w')=sup_j w_j^{-1}Σ_{m≥0}q^{-4(m+1)}w'_{j+m}`:
   \[
   K(w^{(α)},w^{(β)})<\infty \iff β-α\ge1,\qquad K(w^{(α)},w^{(β)})=q^{-4}\zeta(β)\quad(β\ge α+1),
   \tag{0.1}
   \]
   attained at `j=0`. This covers every pair, not only a prior report's five integer pairs; in particular all `(α,α+1)`, `α>0`, have exact norm `q^{-4}\zeta(α+1)`, and all `β≥α+1` have exact norm `q^{-4}\zeta(β)` (the supremum does not occur at `N→∞`).
2. **Sharp two-state coexistence tower classification (`PROVED` formula; `NUMERICAL` 70-digit root bracket).** For any positive two-state family `Z_r(S)=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)` with `x_r↓0`, `G_r(S)=log(1+e^{-2x_rS^4})`, `ρ_{N,K}=G_N−G_K`:
   - `(R_4)` holds with sharp constant `C_4=1`;
   - every `(R_p)`, `p<4` (including `p=0`), and every log-improved bound fails; the optimal residual constant grows exactly as `x_K^{-(1-p/4)}`: `Δ x_K^{-(1-p/4)} ≤ sup_{N≥K,S}|ρ|/(S^p x_K) ≤ (log2)^{1-p/4}x_K^{-(1-p/4)}` (and similarly at defect level with `J>0`);
   - the **exact sharp `(R_4^D)` constant over all two-state towers** is
     \[
     C_D^*=\sup_{c\in[0,1],y>0}\frac{|16(g(cy)-g(y))-(g(16cy)-g(16y))|}{y}
     =\max_{y>0}\frac{15\log2-16\log(1+e^{-2y})+\log(1+e^{-32y})}{y},
     \tag{0.2}
     \]
     attained at `c=0` and `y_*=0.300818152089899…`, with `C_D^*=11.3249103441480587…` (certified bracket `11.3249<C_D^*<11.3250`). The inherited crude bound `C_D=32` (a prior report §3) is valid but not sharp. Monotonicity in `c` and the 1D max certificate are proved below; checks §S2.
3. **Uniform-lag tower table and exact erratum (`PROVED` algebra; `ERRATUM`).** For the prior report tower `x_r=2^{-(19/10)r}`, fixed lag `N=K+m` (uniform in `K`, eliminating any `N(K)→∞` diagonalization) gives at `S_K=2^{(19/40)K}`: `ρ→g(c_m)−g(1)`, `δ→16[g(c_m)−g(1)]−[g(16c_m)−g(16)]`, with `(m,ρ,δ)=(1,0.333751148301,5.339829470802)`, `(2,0.497000475332,7.856224640375)`, `(3,0.547167550643,8.322683075832)`, `(4,0.561078125229,8.363175327081)`. **ERRATUM to a prior report eq. (0.7):** `G_K(2R_K)=g(16)=log(1+e^{-32})=1.2664165549…e−14` is not zero; the exact limit is `J_exact=16Δ−log2+g(16)=8.366359531711632…`, not `J=8.366359531711619…`. All inequalities are unaffected; the decimal discrepancy is `1.2664…e−14`.
4. **Transfer-threshold classification (`PROVED` for each tabulated class).** For `x_K=L^{-γK}` and `S_K=L^{(s−1)K}`, weighted defect bounds `|D_N−D_K|≤Cw(S)x_K` close transfer at `s` whenever `w(S_K)x_K→0`. Exact closure thresholds (sup over `s>1`):
   | weight `w(S)` | `K(w)<∞`? | transfer closes for | endpoint behavior |
   |---|---|---|---|
   | `S^p`, `p<4` | yes (`(16−2^p)^{-1}`) | `s<1+γ/p` | no at `s=1+γ/p` |
   | `S^p`, `p=4` | no | `s<1+γ/4` | no |
   | `S^4/(1+\log_2S)^α`, `α>0` | no | `s≤1+γ/4` | closes at endpoint (`K^{-α}→0`) |
   | `S^4 2^{-c(\log_2S)^a}`, `a=1,c<4` | yes (`(16−2^{4-c})^{-1}`) | `s<1+γ/(4-c)` | - |
   | same, `a>1` | yes | all `s` | super-polynomial decay beats every `L^{p(s−1)K}` |
   | same, `0<a<1` | no | `s≤1+γ/4` | closes at endpoint; grows above |
   | bounded `w` (`p=0`) | yes | all `s` | - |
   Thus `p=0` is not unique among `K(w)<∞` weights for all-`s` transfer (`a>1` curved-log weights also work), while `a<1` shows direct transfer closure is strictly weaker than invertibility `K(w)<∞`.
5. **Finite-box `(CB0)` no-go for every finite box list (`PROVED` abstract positive class).** For any finite set of fixed sides `B` (e.g. all boxes in `(CB0)` for arbitrary `T_0`), choose a prime `q` not dividing any side in `B∪2B`. The positive family with `log I_N(q^K)=(1/16)1_{N≥K+1}` and `0` elsewhere has `D_N(S)=0` on every `S∈B∪2B` (zero action, `X=0≤1/8192`, trivially strong-coupling), yet `D_{K+1}(q^K)−D_K(q^K)=1` and `(R_0)` fails: no finite-box `(CB0)`-type strengthening implies `(R_0)`. For `(CB1)`, the one-box two-state response `Δ=0.566219…` exceeds the entire telescope budget `1/4097` by factor `>2319` (`Δ/(1/4097)=2319.80…`), so an action-norm smallness alone cannot replace the free-energy comparison budget.
6. **Certified computations (`checks.py`, 566 PASS / 0 FAIL).** Exact Fraction checks of finite-window `T_J` and rows; `ζ(2),ζ(3),ζ(4)` exact alternating-series brackets; rational outward enclosures of `log2`, `g(1)`, `g(16)`, `Δ`, `J`, `J_exact`; the rational critical tower (prior reports: `D∈{0,1}`, `(R_4)` C=1/16, `(R_4^D)` C=1, all `p<4` ratios, log ratios); a prior report Prop. 4 exact ratios `C_p^{min}=3^{(4−p)K}`, UPT ratio `3^{4K}`; transfer threshold sign tests; prime-coordinate `(CB0)` model; `(CB1)` budget constants. Transcendental constants use 70-digit Decimal converted to explicit rational outward brackets.

---

## 1. Theorem 1 - complete cross-weight logarithmic norm

**Setting.** On `j≥0`, `(Tf)_j=q^4f_j−f_{j+1}`, `w^{(α)}_j=q^{4j}(j+1)^{-α}`, `α>0`, and the forward series `(Sg)_j=Σ_{m≥0}q^{-4(m+1)}g_{j+m}`. The cross-weight norm is `K(w,w')=sup_j w_j^{-1}Σ_{m≥0}q^{-4(m+1)}w'_{j+m}`.

**Theorem 1 (`PROVED`).** For all `α,β>0`:
1. `K(w^{(α)},w^{(β)})=q^{-4}sup_{N≥1}N^α Σ_{n≥N}n^{-β}`.
2. This is finite iff `β≥α+1`; if `β≤1` every term series diverges; if `1<β<α+1`, `N^αΣ_{n≥N}n^{-β} ~ N^{α−β+1}/(β−1)→∞`.
3. If `β≥α+1`, the sequence `f(N)=N^αΣ_{n≥N}n^{-β}` is strictly decreasing in `N`; hence `K=q^{-4}ζ(β)`, attained at `j=0`. (At `β=α+1` the limit is `f(∞)=1/α`; for `β>α+1` it is `0`.)

**Proof of monotonicity (`PROVED`, all α,β with γ:=β−α≥1).** Write `Σ_{n≥N}n^{-β}=Γ(β)^{-1}∫_0^∞ t^{β-1}e^{-Nt}/(1−e^{-t})dt`. Substituting `u=Nt` and `x=u/N`:
\[
f(N)=\frac{N^\alpha}{\Gamma(\beta)}\int_0^\infty\frac{t^{\beta-1}e^{-Nt}}{1-e^{-t}}dt
=\frac1{\Gamma(\beta)}\int_0^\infty u^{\alpha-1}e^{-u}\frac{x^{\gamma}}{1-e^{-x}}\,du,\qquad x=\frac uN .
\tag{1.1}
\]
For `γ≥1` and `x>0`, `d/dx log[x^γ/(1−e^{-x})]=γ/x−1/(e^x−1)>0`, because `0<1/(e^x−1)<1/x≤γ/x`. Hence `h_γ(x)=x^γ/(1−e^{-x})` is strictly increasing and `x=u/N` decreases with `N`; the integrand decreases pointwise in `N`, giving `f(N)>f(N+1)` (dominated convergence). For `γ<1`, `h_γ(x)~(x^{γ−1})→+∞` as `x↓0` and the tail asymptotic gives divergence as stated. ∎

**Checks/corollaries.** Recovers a prior report's `ζ(b)/q^4` (take `α=b−1, β=b`, `b>1`), a prior report's listed `(1,2),(2,3),(3,4),(1,3),(2,4)` pairs, and proves its general-`α` monotonicity conjecture. Sample exact values: `K(w^{(1/2)},w^{(3/2)})=ζ(3/2)/q^4`, `K(w^{(2)},w^{(5)})=ζ(5)/q^4` (the latter `β−α=3>1` is finite with norm `q^{-4}ζ(5)`, showing a prior report's pairing restriction was unnecessary). Checks §S1: `ζ(2)/16=0.102808…`, `ζ(3)/16=0.075128…`, `ζ(4)/16=0.067645…`; float monotonicity grid for `α∈{1/2,…,3}`.

**Erratum/scope note.** A prior report Theorem 3 stated exact `ζ(β)/q^4` only for `β=α+1`, `α∈{1,2,3}` and `(1,3),(2,4)`, leaving general `α` numerical; (0.1) closes that gap and extends to all `β≥α+1`. A prior report's weaker statement that `D_b` closes for `b>1` is consistent.

---

## 2. Theorem 2 - sharp two-state coexistence towers and exact constants

Let `x_r>0` be strictly decreasing to `0`, `F_0∈R`, `S>0`, and
\[
Z_r(S)=e^{(F_0+x_r)S^4}\,2\cosh(x_rS^4),\quad F_r=F_0+x_r,\quad
G_r(S)=\log(1+e^{-2x_rS^4})=:g(x_rS^4),\quad \rho_{N,K}=G_N-G_K.
\tag{2.1}
\]
Then `Z_r>0`, `F_r=lim S^{-4}\log Z_r`, `G_r=o(S^4)`, and `D_N−D_K=Tρ`.

**Theorem 2 (`PROVED`; value bracket `NUMERICAL`).**
1. `g(t)=log(1+e^{-2t})` is positive, decreasing, `|g'|≤1`; hence for `c=x_N/x_K∈(0,1)`, `0≤ρ=g(cx_KS^4)−g(x_KS^4)≤(1−c)x_KS^4≤x_KS^4`: **`(R_4)` holds with sharp constant `C_4=1`** for all two-state towers (independent of `x_r`). The bound is approached as `c→0,y=x_KS^4↓0`.
2. For every `p<4`, all `(R_p)` and log-improved bounds fail: at `S_K=x_K^{-1/4}` and `N→∞`, `ρ(S_K)→θ−g(1)=Δ=0.566219169517…`, while `S_K^p x_K=x_K^{1-p/4}→0`. For every fixed `K` and `N≥K`:
   \[
   \Delta\,x_K^{-(1-p/4)}\ \le\ \sup_{N\ge K,S>0}\frac{|\rho_{N,K}(S)|}{S^px_K}\ \le\ (\log2)^{1-p/4}x_K^{-(1-p/4)},
   \tag{2.2}
   \]
   (using `0≤ρ≤min(y,\log2)` with `y=x_KS^4`, and optimizing `min(y,\log2)/y^{p/4}` at `y=\log2`). Thus the exponent `1−p/4` is exact and sharp for every two-state tower. Defect level: at `S_K`, `N→∞`, `δ→16Δ−θ+g(16)=J+g(16)=8.366359531711632…>0`, giving lower bound `(J+g(16))x_K^{-(1-p/4)}` and the same exponent.
3. **Sharp `(R_4^D)` constant.** For `y=x_KS^4` and `c∈[0,1]`, set `δ(c,y)=16[g(cy)−g(y)]−[g(16cy)−g(16y)]`. Since `−g'(t)=2/(e^{2t}+1)` is decreasing in `t`, `16[g(cy)−g(y)]−[g(16cy)−g(16y)]≥0`, and `∂_cδ=16y[g'(cy)−g'(16cy)]≤0` (`g'` increasing). Hence the supremum over `c` is at `c=0`, where `δ(0,y)=15\log2−16g(y)+g(16y)`:
   \[
   C_D^*=\sup_{y>0}\frac{15\log2−16\log(1+e^{-2y})+\log(1+e^{-32y})}{y}
   \approx 11.3249103441480587\ldots
   \tag{2.3}
   \]
   The maximum is interior and unique, at `y_*=0.3008181520898991…` (`N(y_*)−y_*N'(y_*)=0`, `N(y)=15\log2−16g(y)+g(16y)`, `N'(y)=32[(e^{2y}+1)^{-1}−(e^{32y}+1)^{-1}]`). Checks §S2 verify the bracket `11.3249<C_D^*<11.3250` and derivative sign; the proof of uniqueness of the root is the explicit derivative formula plus 45-step Decimal bisection (numerical certification).
4. **Fixed-lag uniformity / erratum.** Taking `x_r=L^{-γr}` and `N=K+m` fixed gives uniform-in-`K` limits at `S_K=x_K^{-1/4}`: `ρ→g(L^{-γm})−g(1)`, `δ→16[g(L^{-γm})−g(1)]−[g(16L^{-γm})−g(16)]`. Table for `L=2,γ=19/10` is in §0.3/checks. **ERRATUM (a prior report eq. (0.7)):** its claimed limit `D_N(R_K)−D_K(R_K)→J=16Δ−θ` dropped `g(16)=log(1+e^{-32})=1.2664165549…e−14`, since `G_K(2R_K)=g(16)≠0`; exact limit `J+g(16)`. Numeric J values agree to 13 decimals; no inequality or tower conclusion changes.

**Scope.** Every statement is for the abstract two-state positive-partition family, not actual SU(2); its bivariate response recovers prior reports towers as special cases and sharpens the (`R_4^D`) constant from 32 to 11.32491.

---

## 3. Theorem 3 - transfer-threshold table

With `x_K=L^{-γK}`, `S_K=L^{(s−1)K}` (`s>1`), a uniform defect bound `|D_N−D_K|≤Cw(S)x_K` yields `|D_N(S_K)−D_K(S_K)|≤Cw(S_K)x_K`. Evaluating the weights gives the table in §0.4. The proofs are elementary exponent comparisons:
- `S^p`: `w(S_K)x_K=L^{[p(s−1)−γ]K}`; positive exponent fails, negative decays.
- log weight `S^4(1+\log_2S)^{-α}`: exponent `4(s−1)−γ`; at `s=1+γ/4` the prefactor `K^{-α}→0` closes the endpoint.
- curved-log `S^4 2^{-c(\log_2S)^a}`: log of `w(S_K)x_K` equals `(4(s−1)−γ)K\log L − c((s−1)K\log_2L)^a\log2`. For `a>1` the second term beats every linear term (all `s` close); for `a<1` it closes at `s=1+γ/4` and grows for `s>1+γ/4`; for `a=1` reduces to `S^{4−c}`.
- bounded `w`: `w(S_K)x_K→0` for every `s`.
Checks §S5 verify the exact threshold rationals and sign tests. This is an exact classification of which weighted defect bounds could close transfer; it supplies no actual-Wilson estimate, and `K(w)<∞` is needed only for residual inversion, not for direct transfer (`a<1` has `K(w)=∞` yet `s≤1+γ/4` transfer closes).

---

## 4. Theorem 4 - finite-box `(CB0)` separation and `(CB1)` budget

**Theorem 4 (`PROVED` in the abstract positive-partition class).** Let `B` be any finite set of positive integer sides (arbitrary fixed boxes). Let `P` be the finite set of primes dividing any element of `B∪2B`, and choose a prime `q∉P`. On integer sides define `log I_N(S)= (1/16)1_{N≥K+1}` if `S=q^K` for some `K≥1`, and `0` otherwise; `log Z_N(S)=v_N S^4+\log I_N(S)` (e.g. `v_N=0`). Then:
1. `Z_N(S)>0`, `F_N=v_N`, `G_N=log I_N∈[0,1/16]` bounded (`o(S^4)`).
2. For every `S∈B∪2B`, `G_N(S)=G_N(2S)=0` for all `N` (unique factorization and choice of `q`), so `D_N(S)=0`: every fixed box has zero action and transfer trace `X=0≤1/8192`, trivially strong-coupling, satisfying `(CB0)` on any finite list of boxes simultaneously.
3. At `S_K=q^K`: `D_{K+1}(S_K)−D_K(S_K)=1`; for every finite `C_0`, once `q^K>17C_0` the `(R_0)` inequalities at `S_K` and `2S_K` are incompatible (`|1/16−cS_K^4|` vs `|c(2S_K)^4|` bounds), so `(R_0)` fails. Hence no finite-box `(CB0)` data implies `(R_0)`.
Checks §S6 verify for `B={1,2,3,4,6,12,1012,2024}` with `q=5` (prime outside `P`) through `K=20`, all box `D=0`, unit defect at `q^K`, and `(R_0)` contradiction for `C_0=1,10,100,10^6`.

**`(CB1)` budget arithmetic (`PROVED` exact).** `2/8192−1/4097=1/16781312>0`, `2/8192−3/8192^2−1/4097=4093/274945015808>0`. The two-state response `Δ=0.566219…` at the coexistence box exceeds the full `ε_*<1/4097` budget by factor `2319.8…>2000`; hence action-norm smallness of a residual `W` does not control the free-energy comparison error appearing in `(CB1)` (consistent with prior reports). Finite-box `(CB0)`/`(CB1)` actually imply `E` when they hold; both are `OPEN` for actual Wilson.

---

## 5. Inherited-constant audit (`ERRATUM` summary)

- **Verified exact:** `16+2^p` and `1/(16−2^p)` (`17,18,20,24,32`; `1/15,1/14,1/12,1/8,∞`); `ζ(b)/16` for `b=2,3,4`; `Δ=1−log cosh1=0.5662191695…`; a prior report Prop. 4 `R=Δ`, `(V2_4)` `C_norm=1`, `(R_4)` `C=1`, `(R_4^D)` `C_D=16`, `C_p^{min}=3^{(4−p)K}`, UPT ratio `3^{4K}`; prior reports critical tower `D∈{0,1}`, `(R_4)` C=1/16, `(R_4^D)` C=1, unit defect, thresholds; `2/8192−1/4097`.
- **ERRATUM E1 (a prior report eq. (3.4)/(0.7)):** dropped `g(16)=log(1+e^{-32})=1.2664165549…e−14`; exact defect limit `J+g(16)=8.366359531711632…`. No inequality/tower violation changes.
- **Sharpening (a prior report §3):** two-state `(R_4^D)` constant is not `32`; exact sharp constant over all two-state towers is `C_D^*=11.3249103441…` (proof (2.3)); `32` is a valid non-sharp triangle bound.
- **Closure (a prior report Thm 3):** listed-pair explicit norm extends to all `β≥α+1` with proof of general-α monotonicity (Theorem 1); earlier `NUMERICAL` label removed.
- **No error found** in a prior report's single-orbit universal obstruction (`K(w)<∞` all defeated), a prior report's threshold-endpoint tower, a prior report's curved-log `K(w)<∞⇔a≥1`, or the prior reports `p>4` surjectivity repair.

---

## 6. Consumer bridge and status ledger

| Item | Status | Locator |
|---|---|---|
| Cross-weight log operator norm all `α,β>0`, exact `q^{-4}ζ(β)` iff `β≥α+1`, monotone proof | `PROVED` | Thm 1; checks §S1 |
| Two-state tower `(R_4)` sharp C=1; all `p<4`/log bounds fail; growth `x_K^{-(1-p/4)}` sharp | `PROVED` | Thm 2(1-2); checks §S2/S4 |
| Two-state sharp `(R_4^D)` constant `C_D^*=11.324910344148…` (formula + monotonicity proof; 70-digit bisection) | `PROVED` formula; `NUMERICAL` bracket | Thm 2(3); checks §S2 |
| Fixed-lag uniform table; `J_exact=J+g(16)` erratum | `PROVED` / `ERRATUM` | Thm 2(4); checks §S7 |
| Weighted transfer-threshold classification (power/log/curved-log/bounded) | `PROVED` | Thm 3; checks §S5 |
| Finite-box `(CB0)` separation for every finite box list; `(CB1)` budget ratio `2319.8` | `PROVED` abstract positive class | Thm 4; checks §S6-S7 |
| Actual Wilson `(R_p)` p<4, log defect bounds, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap | **OPEN** | throughout; no Wilson claim |

**Consumer implications.** (i) Any future Wilson defect estimate can be tested against Theorem 1's exact constants and Theorem 3's threshold table without redoing inversion algebra. (ii) The two-state constant `C_D^*` and fixed-lag table give sharp benchmark numbers for any claimed `(R_4^D)`/tower-uniformity certificate. (iii) Theorem 4 shows finite-box `(CB0)` cannot replace all-torus `(UPT)`/uniform response; a constructive path to `E` must either prove actual `(CB0)/(CB1)` with a genuine strong-coupling terminal class and summed free-energy budget, or prove uniform all-torus `(UPT)`/`(R_0)` plus an independent seed. None of these actual-Wilson inputs is supplied here.

---

## 7. Reproducibility

From `the working archive`:
```sh
python3 checks.py
# SUMMARY: PASS=566 FAIL=0
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, reads no files, no auxiliary workers, no shared/the public repository edits. Sections: constants/rational brackets; finite-window `T_J`/rows/inverse; `ζ(2..4)` exact alternating brackets; cross-weight monotonicity samples; two-state sharp constant/derivative bracket/lag table; critical rational tower `D∈{0,1}` and ratios; a prior report tower ratios; transfer thresholds; prime-coordinate `(CB0)` model; `(CB1)` budget constants.

**Labels at end:** the new exact results are `PROVED` (algebra/operator theory/abstract positive-partition class; one numeric root bracket explicitly `NUMERICAL`); the two inherited corrections are `ERRATUM`; genuine 4D SU(2) Wilson `(R_p)` (all finite p<4), log-improved defect bounds, `(UPT)`, `(CB0)/(CB1)`, `E`, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
