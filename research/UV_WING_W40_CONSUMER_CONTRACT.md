# UV-wing report consumer bridge contract: critical Theorem-64 frontier, report lane interfaces, and exact missing hypotheses

## Integrator card

- **Exact claims / labels.**
  1. **Bridge Theorem 1 - Critical Theorem-64 frontier (`PROVED-CONDITIONAL` on quoted Theorem 64, finite-range plaquette-product lattice gauge class, which contains actual 4D SU(2) Wilson).** Let `O_p=1−½ReTr U_p`, `s=4`, `M=2`, `κ_k=⌊d_k/n_k⌋−2`, `q_n=(2+1/n)^4`, and `c_k=c_0 k^{−A}d_k^{−B}` (`A,B≥0`, `c_0>0`) along the UV-wing sequence `β_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, `d_k=⌊√(n_kL_k)⌋`. Put
     `T_k=(e^2 q_{n_k}/κ_k) log((4e+κ_k/e^2)/c_k)`.
     If an actual-Wilson lower bound `λ_{n_k}(μ_k)≥Ω_k` holds for all large even `k` and `Ω_k>T_k` for all large even `k`, then `(CD-poly-W)` fails (for every fixed `(A,B,c_0)`). Consequences:
     - **Subcritical power (`r<1/6`):** `Ω_k=c_*L_k^{−r}` with any `c_*>0` refutes `(CD-poly-W)` for every `(A,B,c_0)`; the `L_k^{−r}` exponent frontier is `r_c=1/6` because `κ_k=(1+o(1))L_k^{1/6}/√n_0`.
     - **Critical boundary (`r=1/6`) sharpened by one logarithm:** `Ω_k=c_*L_k^{−1/6}log L_k` refutes `(CD-poly-W)` whenever `c_*>C_crit(B,n_0):=16e^2√n_0(1+5B)/6` (the limit `T_k/(L_k^{−1/6}log L_k)→C_crit(B,n_0)`; `A` and `c_0` only affect lower-order terms). Without the `log L_k` factor, every `c_*L_k^{−1/6}` fails to refute because `T_k/(L_k^{−1/6})=Θ(log L_k)→∞`.
     - **`(SVG-W)` ceiling:** any lower bound `λ_{n_k}≥c_*L_k^{−r}` forces any `(SVG-W)` exponent to obey `γ≤3r` (`r=1/6⇒γ≤1/2`; `r=2⇒γ≤6`, recovering the free-Maxwell/Gaussian ceiling).
     - **`(CD-subexp-subseq-W)`:** no fixed polynomial power `L_k^{−r}` refutes it; it requires the stronger sequence-dependent condition `Ω_k > (e^2q_{n_k}/κ_k) log((e+κ_k s^2/(64e^2))M^2/c_m)` for every allowed subexponential `c_m` (equivalently a lower bound exceeding the Cor. A1 threshold `(1+o(1))e^2q_{n_k}(n_k/r_m)[log(1/c_m)+log r_m]`).
  2. **Bridge Theorem 2 - report consumer acceptance contract (`PROVED` algebra/interface; actual-Wilson premises `OPEN`).** Every Wall-II `(CD-poly-W)`/`(CD-subexp-subseq-W)`/`(SVG-W)` claim is reduced to a single explicit inequality against `T_k` and the exact `(SVG-W)` exponent ceiling `γ≤3r`; the Gaussian/bounded-density comparison budget becomes `B_k=(m_k/M_k)Λ_k(a_k,b_k)→0` with the sharp class constant `Λ_k` replacing `a/b`, and `(SVG-W)` comparison requires `(m_k/M_k)Λ_k≤(C/c)(n_k/L_k)^γ`. Exact finite end-to-end acceptance rows are listed in §2.
  3. **Bridge Lemma 3 - Exact mixture resampling identity (`PROVED`).** For `μ=∑_i w_i μ_i` and cube conditional expectation `P_x^μ`, with posterior weights `p_i(x)=dμ_i|_{F_{V_x^c}}/dμ|_{F_{V_x^c}}`,
     `E_n^μ(f)=∑_i w_i E_n^{μ_i}(f)+(1/n^4)∑_x E_μ[∑_i p_i(x)(E_{μ_i}[f|F_{V_x^c}]−E_μ[f|F_{V_x^c}])^2] ≥ ∑_i w_i E_n^{μ_i}(f)`.
     The second term is nonnegative and is the exact posterior-weighted gap missing from naive decompositions; exact finite check in §7.
  4. **report lane interface map.** Fixed-torus flat-cocycle theorem (the fixed-torus flat-cocycle lane claim) maps only to a `β→∞`, fixed-`L` corner `V/β→0`, not to the UV wing `V/β→∞`; full-support E4 obstruction (the full-support E4 lane claim, `ε=2^{−10k}`) keeps `0<a_k/b_k→0` and therefore sits outside the bounded-density barrier; finite mixture/`Q8` tables (the mixture/Q8 certification lane claim) calibrate the exact identity in claim 3 but give no actual-Wilson edge; bounded-density sharp constant (the bounded-density extremal lane claim) enters only through `Λ_k`; the subcritical-frontier certification lane’s subcritical `r<1/6` statement is the corollary of Theorem 1 and is sharpened here at `r=1/6` by the logarithmic critical constant.
  5. **Wall-I / existence verdict (`PROVED` source verdict).** No C16→Wall-I (`E`/FVC) edge and no C16→constructive-existence edge; `2/137`, FVC, L10, `(O4c)`, `(I1)/(I2)`, OS inputs are untouched. Missing bridge hypothesis named in §5.
  6. **Ledger item moved:** the C16 bridge ledger item (Bridge to C05/C06/C08/E): bridge contract delivered with a new proved conditional frontier theorem and exact report interface clauses; actual-Wilson edges remain `OPEN` (Chief owns ledger write). Cross-links the downstream C16 ledger items.
- **Scope:** actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, full-range `(H2)_diag`, `E`, and Clay remain `OPEN`; only the explicit conditional frontier theorem, model-class algebra, and interface verdicts are proved. No toy, finite-model, Gaussian, or conditional result is presented as an actual-Wilson proof.
- **Constants:** `r_c=1/6`; `κ_k=(1+o(1))L_k^{1/6}/√n_0`; `T_k=(e^2q_{n_k}/κ_k)log((4e+κ_k/e^2)/c_k)`; `C_crit(B,n_0)=16e^2√n_0(1+5B)/6`; sample `C_crit(8,2)=(328/3)e^2√2∈(1142.4899,1142.5707)`; `γ≤3r`; Wall-II endpoint `ϖ=min(1/2,1/C_A)/Γ`, sample `Γ≤1.792002`, `ϖ≥0.279017`; budget `(m/M)Λ(a,b)`; coarse master `(2n_0^4)^{−1}`; averaged local `2M^2(n_0/L_0)^{d′}`; winding `8n_0^2 2^{−k}`, `8n_0 2^{−k/2}`; smooth family ratio `(3ε^2+ε^4)/(1+ε^2)`; Wilson mixture `64n_0^4Δ^{−2}2^{−2k}`; global Wilson density exponent `12βL^4`; `δ_k=2+(1−11log2/(2π^2))k`, slope `0.613732289750…`; `2/137=0.0145985…`.
- **Files:** `REPORT.md`, `checks.py` → `checks.log` (pure Python 3 stdlib; rational `Fraction` interval arithmetic for `π,log2,e,log n,exp`, exact integer powers/isqrt; **117 PASS / 0 FAIL**, exit 0; 7 tamper checks rejected).
- **One-line public summary:** Exact report consumer bridge contract: a sharp critical Theorem-64 frontier (subcritical exponent 1/6 and log-critical constant), lane-by-lane report interface clauses, mixture identity, and every missing Wilson hypothesis.
- **Opening exploited:** the report quantitative CD-to-λ threshold Theorem A/Corollaries A1-A2 (quantitative CD-to-`λ` threshold); the report class no-go and exponent-ceiling Theorems 1-3 (uniform class no-go, all-k crossover, `γ≤6`); the report bridge map B1-B4 (Wall-II endpoint, coarse-visibility master, comparison budget, no Wall-I/existence edge); the report seed reports as carried by the report bridge map; `research/UV_H2_NOGO.md` §1, `research/CD_POLY_PROOF.md` §0-1, `research/MASTER_IMPLICATION_GRAPH.md` §§0-1; report C16 sibling claims used only as interface contracts, not as accepted theorems.
- **Ledger item moved:** the C16 bridge ledger item (bridge to C05/C06/C08/E), with named downstream transfers to the downstream C16 ledger items.

---

## 0. Pinned objects and exact quantifiers

On `Λ_L=(Z/LZ)^4`, SU(2) Wilson measure `μ_{L,β}` with `S(U)=∑_p(1−½ReTr U_p)`, `β_W=4/g²`. For even `k≥12`, `n_0≥2` (certified at `n_0=2`):

\[
\beta_k=k+2,\quad L_{0,k}=2^{k/2},\quad L_k=2^{3k/2},\quad n_k=2^k n_0,\quad d_k:=\lfloor\sqrt{n_k L_k}\rfloor,\quad \kappa_k:=\lfloor d_k/n_k\rfloor-2 .
\tag{0.1}
\]

`E_n^μ(f)=n^{−4}∑_x E_μ Var_μ(f|F_{V_x^c})`, `λ_n(μ)=inf_{f bounded gi, Var>0} E_n^μ(f)/Var_μ(f)`, `BP(n,ϖ)⇔λ_n(μ)≥ϖ`. Quoted inputs: Cor. 166 (`BP(n_0,1/2)` on the straight-path coarsest block law), Cor. 102 (`BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`), Theorem 64 (covariance decay under `BP(n,ϖ)` at link distance `d≥3n−2`):

\[
|\mathrm{Cov}_\mu(f,g)|\le\Bigl(e+\frac{\kappa |S_f||S_g|}{64e^2}\Bigr)\|f\|_\infty\|g\|_\infty e^{-\varpi\kappa/(e^2 q_n)},\qquad q_n=\Bigl(2+\frac1n\Bigr)^4\le 19\ (n\ge12).
\tag{0.2}
\]

All quoted v7 inputs (Cor. 166/102/Theorem 64) are used with their exact hypotheses; no re-proof is claimed. `(CD-poly-W)` targets `r_m=d_{k_m}`, `c_m=c_0k_m^{−A}d_{k_m}^{−B}` (`A,B≥0`, `c_0>0`); `(CD-subexp-subseq-W)` targets `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`; `(SVG-W)` targets bounded gauge-invariant `f_k` with `Var(f_k)≥cβ_k^{−2}`, `E_{n_k}(f_k)≤C(n_k/L_k)^γβ_k^{−2}`.

---

## 1. Bridge Theorem 1 - exact subcritical and critical Theorem-64 frontier

**THEOREM 1 (`PROVED-CONDITIONAL` on quoted Theorem 64; finite-range plaquette-product class, containing actual Wilson).** Let `μ_k` be measures in the quoted class on `Λ_{L_k}`, and let `Ω_k>0` be a lower bound `λ_{n_k}(μ_k)≥Ω_k` for all large even `k`. Fix `O=O_p=1−½ReTr U_p` (`|S_O|=4`, `‖O‖_∞≤2`), `A,B≥0`, `c_0>0`, `c_k=c_0k^{−A}d_k^{−B}`. Define

\[
T_k:=\frac{e^2q_{n_k}}{\kappa_k}\log\frac{4e+\kappa_k/e^2}{c_k}.
\tag{1.1}
\]

If `Ω_k>T_k` for all sufficiently large even `k`, then `(CD-poly-W)` fails for every fixed `(A,B,c_0)`.

*Proof.* `BP(n_k,Ω_k)` holds by definition. Apply (0.2) to `O_0,O_{d_k e_0}` (link distance `d_k'=d_k−2`, `κ_k=⌊d_k/n_k⌋−2`, `|S_f|=|S_g|=4`, `‖O‖_∞≤2`): covariance ≤ `(e+κ_k·16/(64e^2))·4·exp(−Ω_kκ_k/(e^2q_{n_k}))`. The pre-exponential factor is `e+κ_k/(4e^2)`; multiplying by `4` and comparing with `c_k` gives `c_k ≤ (4e+κ_k/e^2) exp(−Ω_kκ_k/(e^2q_{n_k}))`. Taking logs gives `Ω_k ≤ T_k`. Contrapositive: `Ω_k>T_k` contradicts `(CD-poly-W)` at that `k`; if it holds for all large even `k`, the sequence fails everywhere eventually. ∎

**Corollary 1a (subcritical exponent `r<1/6`).** Since `d_k/n_k=(1+o(1))√(L_k/n_k)=L_k^{1/6}/√n_0·(1+o(1))`, `κ_k=(1+o(1))L_k^{1/6}/√n_0`, and `T_k=Θ(L_k^{−1/6}·k)=Θ(L_k^{−1/6}log L_k)`. Hence for `Ω_k=c_*L_k^{−r}`:
- if `0≤r<1/6`, `Ω_k/T_k→∞` (exponential in `k`), so `(CD-poly-W)` fails for every fixed `(A,B,c_0)`; the frontier exponent is `r_c=1/6`;
- if `r>1/6`, `Ω_k/T_k→0`, so this lower bound cannot refute polynomial covariance;
- if `r=1/6` without a logarithmic factor, `T_k/Ω_k=Θ(log L_k)→∞`, so no constant `c_*` suffices.

**Corollary 1b (critical logarithm and exact constant).** With `c_k=c_0k^{−A}d_k^{−B}`,

\[
\frac{T_k}{L_k^{-1/6}\log L_k}\longrightarrow C_{\rm crit}(B,n_0)
:=\frac{16e^2\sqrt{n_0}}{6}(1+5B).
\tag{1.2}
\]

Indeed `log(4e+κ_k/e^2)=(1/6)\log L_k−½\log n_0+O(1)`, `\log d_k=(5/6)\log L_k+½\log n_0+O(1)`, `\log k=O(\log\log L_k)`, `\log(1/c_0)=O(1)`, and `\log L_k=(3k/2)\log2`; the bracket is `[(1+5B)/6]\log L_k+O(\log\log L_k)`. Therefore:
- if `Ω_k=c_*L_k^{−1/6}\log L_k` with `c_*>C_{\rm crit}(B,n_0)`, then `Ω_k/T_k→c_*/C_{\rm crit}>1`, and Theorem 1 refutes `(CD-poly-W)`;
- if `c_*<C_{\rm crit}`, or if `Ω_k=c_*L_k^{−1/6}`, then `Ω_k/T_k→0` (or `→0` like `1/log L_k`), so this method gives no contradiction;
- at `c_*=C_{\rm crit}`, the next-order `O(log k)` terms in `T_k` decide; the sharp all-k criterion is the exact inequality `Ω_k>T_k` of Theorem 1, checkable at finite `k` by the rational intervals in `checks.py` §C-D.

**Corollary 1c (`(SVG-W)` exponent ceiling `γ≤3r`).** If `λ_{n_k}(μ_k)≥c_*L_k^{−r}` and `(SVG-W)` holds with test functions `f_k`, then `c_*L_k^{−r}·cβ_k^{−2}≤E_{n_k}(f_k)≤C(n_k/L_k)^γβ_k^{−2}`; using `n_k/L_k=n_0L_k^{−1/3}` gives `(c_*c/C)n_0^{−γ}≤L_k^{γ/3−r}`. Hence `γ/3−r≤0`, i.e. `γ≤3r`. At `r=2` this is the quoted `γ≤6` Gaussian-Maxwell ceiling; at `r=1/6` it gives `γ≤1/2`.

**Corollary 1d (`(CD-subexp-subseq-W)`).** For general `r_m` and `c_m` with `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`, quoted Cor. A1 gives the necessary bound

\[
\lambda_{n_{k_m}}(\mu_{k_m})\le(1+o(1))e^2q_{n_{k_m}}\frac{n_{k_m}}{r_m}\bigl[\log(1/c_m)+\log r_m+O(1)\bigr].
\tag{1.3}
\]

Thus any lower bound `Ω_{k_m}` exceeding the right side of (1.3) for every allowed `(r_m,c_m)` refutes `(CD-subexp-subseq-W)`; no lower bound of fixed polynomial scale `c_*L_k^{−r}` can do this, since for any `r>0`, `c_m=exp(−(r_m/n_{k_m})L_{k_m}^{−r/2})` is allowed and beats `exp(−Θ(L_k^{−r}r_m/n_k))`. At `c_*L_k^{−1/6}` the same holds with `c_m=exp(−θ_m r_m/n_k)`, `θ_m→0`.

---

## 2. Bridge Theorem 2 - Wall-II consumer acceptance contract (exact rows)

| Hypothesized actual-Wilson lower bound on `λ_{n_k}` | Verdict on `(CD-poly-W)` | Verdict on `(CD-subexp-subseq-W)` | Verdict on `(SVG-W)` | Label / missing hypothesis |
|---|---|---|---|---|
| Uniform `λ_{n_k}≥ϖ_0>0` | Fails (all `A,B,c_0`) | Fails | Fails for every `γ>0`, `C` | `PROVED-CONDITIONAL` on Thm 64; hypothesis not known for Wilson |
| `c_*L_k^{−r}`, `0<r<1/6` | Fails (all `A,B,c_0`) | Not refuted | Forces `γ≤3r<1/2` | `PROVED-CONDITIONAL` on Thm 64; any such lower bound is `OPEN` |
| `c_*L_k^{−1/6}log L_k`, `c_*>C_crit(B,n_0)` | Fails (all `A,B,c_0`) | Not refuted unless it beats (1.3) for every subexp `c_m` | Forces `γ≤1/2` | `PROVED-CONDITIONAL`; `C_crit(B,n_0)=16e^2√n_0(1+5B)/6` |
| `c_*L_k^{−1/6}` (no log) or `c_*L_k^{−1/6}log L_k`, `c_*<C_crit` | Not refuted | Not refuted | Forces `γ≤1/2` | Critical boundary; finite-`k` inequality `Ω_k>T_k` decides |
| `Ω_k` exceeding (1.3) for every allowed `(r_m,c_m)` | Fails | Fails | `(SVG-W)` separately needs upper bound | `PROVED-CONDITIONAL` on Thm 64; no audited Wilson lower bound |
| Any actual-Wilson `(CD-poly-W)`/`(CD-subexp-subseq-W)` covariance lower bound | - | - | - | `OPEN` |
| Free Gaussian Maxwell: `λ_{n_k}≥L_k^{−2}`, Wick `r^{−8}` covariance | Compatible (`A=2,B=8`) | Compatible | `γ≤6` necessary; `γ=6` critical | Gaussian benchmark only; not Wilson |

Exact finite acceptance certificate (`n_0=2`, `A=2`, `B=8`, `c_0=1`, `P_O≤13`): `C_crit(8,2)=(328/3)e^2√2∈(1142.4899,1142.5707)`. For `r=0,c_*=1` the log comparison fails at `k=12` (`x=0.021,R=104.23`) and dominates by `k=84` (`x=10562.62,R=669.57`). For `r=1/12,c_*=1`, `x=165.04<R=951.01` at `k=120`, `660.16<1107.27` at `k=140`, then `5281.32>1263.50` at `k=160` and `21125.27>1419.69` at `k=180`; hence a certified all-large-`k` threshold lies `≤160` (tail proof: `x_{k+2}/x_k→2^{1/2−3/12}=2^{1/4}>1` beats the additive `O(log k)` growth of `R_k`). For `r=1/6,c_*=1`, `x→c_*√n_0/(16e^2)=0.0088…` stays below `R_k=Θ(k)` at `k=100,200` (`x=0.00504` with fenced bound). At `r=1/6` with `c_*=3000>C_crit`, `x>R` at `k=20,40,60` (`277.7>167.6`, `626.6>325.0`, `942.5>481.7`). Normalized diagnostics `φ(k)=T_k/(L_k^{−1/6}\log L_k)` approach `C_crit≈1142.47`: `1158.00, 1147.49, 1144.03, 1142.95` at `k=100,400,1600,6400`; with `B=4` the limit is `≈585.3` (`585.60` at `k=6400`). All arithmetic is certified by rational interval enclosures in `checks.py` §C-D.

---

## 3. Bridge Theorem 3 - exact mixture decomposition and lane interfaces

**Lemma 3 (`PROVED`).** For `μ=∑_{i=1}^r w_i μ_i` on a finite space, `f` bounded and `P_x^μ` the conditional expectation given links outside cube `V_x`, let `p_i(x)=dμ_i|_{F_{V_x^c}}/dμ|_{F_{V_x^c}}` and `m_i(x)=E_{μ_i}[f|F_{V_x^c}]`. Then with `m̄(x)=∑_i p_i(x)m_i(x)=E_μ[f|F_{V_x^c}]`,

\[
E_n^\mu(f)=\sum_i w_i E_n^{\mu_i}(f)+\frac1{n^4}\sum_x E_\mu\Bigl[\sum_i p_i(x)(m_i(x)-\bar m(x))^2\Bigr]\ \ge\ \sum_i w_i E_n^{\mu_i}(f).
\tag{3.1}
\]

*Proof.* For each exterior `F`, the conditional law is `∑_i p_i(x) μ_i(·|F)`; the law of total variance gives `Var_μ(f|F)=∑_i p_i Var_{μ_i}(f|F)+∑_i p_i(m_i−m̄)^2`. Integrate, use `E_μ[p_i·Var_{μ_i}(f|F)]=w_i E_{μ_i} Var_{μ_i}(f|F)`, and average over `x`. ∎

Exact finite check: `μ_1` even parity and `μ_2` odd parity on `{±1}²`, `w_1=w_2=½`, `f=x_0x_1`: `E_1^μ(f)=1`, `E_1^{μ_i}(f)=0`, posterior gap `=1`; tampering gap to `0` breaks the identity. This pins the correction to the failed naive mixture formula in the the mixture/Q8 certification lane seed family: the cross term uses posterior weights `p_i(x)`, not the prior mixture weights alone. Finite `Q8`/`Z2` hidden-mode tables can certify model-class `E_n=0<Var` or mixture decompositions, but give no actual-Wilson edge (the actual-Wilson posterior weight `p_i(x)` is a ratio of quenched Gaussians, not constant).

**report lane interface clauses (map, not acceptance).** No report sibling report was accepted on disk at submission time; each row states the exact plug-in interface and missing hypothesis to be checked when the lane is accepted.

| report lane (claimed opening) | DAG edge if accepted | Exact constants / scope | Missing hypothesis / caution |
|---|---|---|---|
| the fixed-torus flat-cocycle lane fixed-torus flat-cocycle `(ND_flat)` | Actual-Wilson fixed-torus theorem: `lim_{β→∞}λ_n(μ_{L,β})=0` for every `1≤n<L` | Z2 cocycle symmetries of Wilson action; no rate in `β,L`, no UV-wing consequent | Fixed-torus large-`β` has `V/β→0`; UV wing has `V/β=2^{6k}/(k+2)→∞` (exact corner separation §7). Missing uniform-in-`L` transfer; cannot touch `(CD-poly-W)`/`(SVG-W)` |
| the bounded-density extremal lane bounded-density extremal `Λ(a,b)` | Plug into budget `B_k=(m_k/M_k)Λ_k(a_k,b_k)` and `(SVG-W)` condition `B_k≤(C/c)(n_k/L_k)^γ` | `Λ(a,b)≤a/b`; inherited parity `a/b=(1−ε)/(1+ε)` is non-sharp | Improving `a/b` cannot change a uniform positive lower bound into `→0`; needs `κ_kR_k→∞` for `(GC*)`; Wilson density ratio is `e^{−12βL^4}`, no uniform floor |
| the full-support E4 lane full-support E4 obstruction (`ε=2^{−10k}`) | Abstract E4 contract: positive density floor `a_k=2^{−10k}>0`, `a_k/b_k→0`, yet `E'_{n_k}(\bar W)/Var→0` | Any uniform `a/b≥c_0` bars E4 (bounded-density barrier); full support alone does not | Actual-Wilson E4 still needs uniform `E'_{n_k}(\bar W_{j,k})/Var≥c_0>0`; none proved |
| the mixture/Q8 certification lane exact Z2/mixture and `Q8` hidden-loop tables | Calibrate Lemma 3 and model-class `E_n=0<Var`; exact rational table values | Exact `Fraction` identities apply to any finite mixture | Nonabelian finite-group `Q8` ≠ SU(2) Wilson; no actual-Wilson hidden mode or covariance witness |
| the subcritical-frontier certification lane subcritical frontier `r_c=1/6` | Same as Theorem 1 Cor. 1a; this report adds Cor. 1b log-critical constant `C_crit` and exact finite certificates | `T_k=Θ(L_k^{−1/6}log L_k)`; `C_crit=16e^2√n_0(1+5B)/6` | `r=1/6` alone is not the sharp boundary; `c_*L^{−1/6}log L` with `c_*>C_crit` is sufficient; actual-Wilson lower bound `OPEN` |
| the scope, formalization, rerun, scout and audit lanes | Scope, formalization, rerun, scout and audit interfaces; no new consumer edge | Their accepted constants must pass the exact inequalities of §2 and §7 | No toy/conditional result may enter a Wilson premise; re-run certificates before ledger upgrade |

---

## 4. Bridge B4-report - coarse visibility, budgets, and comparison threshold

Inherited exact conditional results (quoted Cor. 166/102) remain unchanged; restated here as consumer interfaces:

- **Wall-II endpoint:** under full-range `(H2)_diag` with uniform `C_A<∞`, `Γ≥1`, quoted Cor. 102 gives `λ_{n_k}(μ_k)≥ϖ=min(1/2,1/C_A)/Γ>0`. Sample chain (`n_0=2`, `a_0=α_D≤2`, `K_W=1`, `K_0=0`, `r=2`): `K_1=a_0K_W/8=1/4≤K_1^*=1/2`, `logΓ≤2K_∞/n_0+8rK_1^2/(3n_0^2)=7/12`, `Γ≤e^{7/12}≤1.792002`, `ϖ≥½e^{−7/12}=0.279017546…` (certified by rational `exp` bounds). Missing actual-Wilson hypotheses: uniform `α_{D,j}≤a_0` `(F)`, weighted coherence `W_j≤K_W` `(W)`, SDPI coarse margin `α_{SDPI,j}≤u−m` `(S)`, relative coarse excess `β_{0,j}≤1+K_0/n_{j−1}` `(B)`, plus quoted Cor. 102/Theorem A′ inputs; all `OPEN`.
- **Coarse-visibility master and fine/fibre necessity:** `Var_{μ^c}(f)≤(2n_0^4)^{−1}∑_x osc_x(f)^2`; local averaged `d′`-subtorus observables `Var≤2M^2(n_0/L_0)^{d′}=2M^2(n_0 2^{−k/2})^{d′}→0`; winding `Var(\bar W_{0,k})≤8n_0^2 2^{−k}`, `Var(\bar W_{1,k})≤8n_0 2^{−k/2}`. Every BP-failing witness with nonvanishing variance is either asymptotically pure fine/fibre or has nonvanishing coarse oscillation budget. Missing Wilson input: fixed-coupling fibre/oscillation estimate (or obstruction).
- **Comparison budget with sharp class constant:** if a consumer proves `μ_k≪ν_k`, `ν_k` centered Gaussian with `m_kI⪯C_k⪯M_kI`, and density ratio `R_k=b_k/a_k`, then `λ_{n_k}(μ_k)≥(m_k/M_k)(a_k/b_k)=(κ_kR_k)^{−1}` (`κ_k=M_k/m_k`). Replacing `a/b` by a sharp bounded-density constant `Λ_k` gives `λ_{n_k}≥(m_k/M_k)Λ_k`. Consequently a Gaussian/density comparison can witness `(GC*_1)` only if `(m_k/M_k)Λ_k→0` (`κ_kR_k→∞` in the `a/b` version), and can witness `(SVG-W)` only if `(m_k/M_k)Λ_k≤(C/c)(n_k/L_k)^γ`. For free Maxwell `m_k/M_k=sin^2(π/L_k)/4≥L_k^{−2}` and `(n_k/L_k)^6=n_0^6L_k^{−2}` exactly (`n_0=2`), so `γ≤6`; all actual-Wilson hypotheses (existence of `ν_k`, quantitative `m_k,M_k`, `R_k`, non-Gaussian error) are `OPEN`.
- **Covariance-only obstruction:** parity (`Cov=I`, `λ_1=0`) and smooth isotropic full-support `X=Y+Z` (`Cov=(1+ε^2)I_3`, `λ_1≤(3ε^2+ε^4)/(1+ε^2)→0`, exact `13/20, 301/10100, 30001/100010000` at `ε=1/2,1/10,1/100`) show no implication `λ_n≥Φ(Cov)` with `Φ(I)>0`; any consumer proof must add a genuine non-Gaussian/fixed-coupling hypothesis.

---

## 5. Wall-I (`E`/FVC) and constructive existence - exact missing-hypothesis verdict

**Wall-I (`E`).** `E` is `∃` admissible `ℓ_0,K` with `D_N(h;ℓ_0)≤2/137` for all `N≥K`, equivalently FVC package up to dyadic dilation, equivalently `(B°)` along tuning with trajectory/admissibility matching (`research/MASTER_IMPLICATION_GRAPH.md` §§0-1). C16 data are UV-wing finite-torus resampling constants (`β_k=k+2`, `L_k=2^{3k/2}`, `n_k/L_k=n_0 2^{−k/2}`); they do not control `D_N(h;ℓ_0)`, transfer-trace purity, twist moments, or finite-box gaps. In the audited graph no arrow exists in either direction: `(GC*_1)`/`(CD-subexp-subseq-W)` is not an input to `E`, FVC, `(B°)`, `(P)`, `(M°)`, or Smith’s identity, and `E` does not imply a bound on `λ_{n_k}`. A new bridge theorem linking UV-wing `λ_{n_k}` (or a `(CD-)` covariance lower bound) to `D_N(h;ℓ_0)`/FVC at a fixed dyadic box is the missing hypothesis; none is proved. Constants `2/137=0.0145985…`, FVC `C_opt=2054.50004`, `s_5=0.787912`, flux gap `log(m_f/q*)` are untouched. **Verdict: no C16→Wall-I edge; `E` `OPEN`.**

**Constructive existence/UV branch.** Inputs are Balaban `(B1)-(B3)`, Smith exact-shooting/one-loop chain, `(I1)/(I2)`, literal L10 `(E1)/(L10-NF)`, `(O4c)/LOC2`, `c_2^∞=B_L`, `(CB0)/(CB1)`, and OS/UV reconstruction. C16 supplies none. The only shared term is `(SVG-W)`: a quantitative actual-Wilson `(SVG-W)` would combine with quoted Cor. 166/102/Theorem 64 to make the full-range `(H2)_diag` no-go decisive (Wall-II), not to prove `E` or a mass gap. Theorem 1 can also refute `(CD-poly-W)` from a proven spectral lower bound, but that is again Wall-II only. **Verdict: zero C16→existence edges; all existence inputs unchanged `OPEN`.**

---

## 6. Consumer matrix (exact constants and every missing hypothesis)

| Consumer / ledger | What C16 report gives | Exact constant / identity | Missing actual-Wilson hypothesis | Label / scope |
|---|---|---|---|---|
| Wall-II C08/C07 `(CD-poly-W)` | Theorem 1 frontier no-go from a lower bound | `T_k=(e²q_{n_k}/κ_k)log((4e+κ_k/e²)/c_k)`; `r_c=1/6`; `C_crit=16e²√n_0(1+5B)/6`; sample `(1142.4899,1142.5707)` | prove `Ω_k>T_k` eventually (e.g. `λ_{n_k}≥c_*L_k^{−r}`, `r<1/6`, or log-critical `c_*>C_crit`); none known | `PROVED-CONDITIONAL` on Thm 64; actual `OPEN` |
| Wall-II `(CD-subexp-subseq-W)` | Cor. 1d exact threshold | `λ_{n_{k_m}}≤(1+o(1))e²q_{n_{k_m}}(n_{k_m}/r_m)[log(1/c_m)+log r_m+O(1)]` | lower bound beating this for every allowed `(r_m,c_m)`; none known | conditional; actual `OPEN` |
| Wall-II `(SVG-W)` | Exponent ceiling `γ≤3r`; budget | `γ≤3r` (`r=2⇒γ≤6`, `r=1/6⇒γ≤1/2`); `(m/M)Λ(a,b)≤(C/c)(n/L)^γ` | actual-Wilson `λ_{n_k}` lower bound with `r` + `(SVG-W)` test functions; quantitative Gaussian comparison with `κ_kR_k→∞` | conditional/method class; actual `OPEN` |
| Wall-II full-range `(H2)_diag` endpoint | Quoted Cor. 166/102 chain | `λ_{n_k}≥ϖ=min(1/2,1/C_A)/Γ`; sample `Γ≤1.792002`, `ϖ≥0.279017` | uniform `C_A,Γ` on every rung; `(F),(W),(S),(B)`; actual `OPEN` | `PROVED-CONDITIONAL` |
| C05 coherence / C06 fibre margin / C07 SDPI | Budget `(m/M)Λ`, coarse master, covariance-only obstruction | `(2n_0^4)^{−1}`; `2M^2(n_0/L_0)^{d′}`; `8n_0²2^{−k}`, `8n_0 2^{−k/2}`; smooth ratio `(3ε²+ε⁴)/(1+ε²)` | non-Gaussian/density-floor or fixed-coupling spectral/correlation hypothesis; actual Wilson `OPEN` | model `PROVED`/`COUNTEREXAMPLE`; Wilson `OPEN` |
| the E4 ledger item E4 route | Full-support floor contract `ε=2^{−10k}`; bounded-density barrier | `a_k/b_k→0`; uniform `a/b≥c_0` bars E4 | uniform `E′_{n_k}(\bar W)/Var≥c_0>0` for Wilson; none known | abstract obstruction; Wilson `OPEN` |
| Mixture/resampling consumers (the mixture ledger item) | Lemma 3 exact identity | `E_n^μ=∑w_iE_n^{μ_i}+(1/n^4)∑_xE_μ[∑_ip_i(m_i−m̄)²]` | posterior weights `p_i(x)` for actual Wilson; finite tables only | `PROVED` identity; Wilson `OPEN` |
| Wall-I `E`/FVC | None | no C16 constant enters `2/137`, FVC, `(B°)`, `(P)`, `(M°)` | new bridge theorem linking `λ_{n_k}`/`(CD-)` to `D_N(h;ℓ_0)`/FVC | source verdict: no edge; `E` `OPEN` |
| Existence/UV branch | `(SVG-W)` threshold only | `(m/M)Λ→0` or `κ_kR_k→∞` | quantitative `(SVG-W)` with spectral/density/non-Gaussian error; not an existence input | unchanged `OPEN` |

---

## 7. Certified checks (`checks.py` → `checks.log`)

Pure Python 3 stdlib, deterministic, no file reads; rational `Fraction` interval arithmetic for `π` (Machin/alternating arctan), `log2` (`2 atanh(1/3)` with geometric tail), `e`/`exp(x)` (positive Taylor with tail bound), `ln n` (`s log2+2 atanh((m−1)/(m+1))`), exact integer powers and `isqrt`. Run `python3 checks.py`: **117 PASS / 0 FAIL**, exit 0.

- **§A (29 checks):** `π`, `log2`, `e` rational brackets; slope `0.6137<1−11log2/(2π²)<0.6138` and `c_G∈(0.3715,0.3716)`; for every even `k=12..60`: Cor. 166 legality `2n_0+4≤L_{0,k}` and `17k²log2≤2^{k+1}`, `d_k=⌊√(n_kL_k)⌋` with `3n_k−2≤d_k≤L_k/4`, `κ_k=⌊d_k/n_k⌋−2≥1`, `δ_k=β_k−c_G log L_k>0` via interval bounds.
- **§B (10 checks):** sample Wall-II constants `K_1=1/4≤1/2`, `logΓ=7/12`, rational `exp(7/12)≤1.792002`, `ϖ≥0.279017`, generic Cor. 102 endpoint `ϖ=min(1/2,1/C_A)/Γ` for `C_A∈{1/3,1/2,1,2,10}`.
- **§C (14 checks):** exact log-comparison of `λ`-lower fenced against `R_k` at `k=12,84,120,140,160,180,100,200,20,40,60`; `C_crit` bracket `(1142.4899,1142.5707)`; `1<C_crit<3000`.
- **§D (6 checks):** normalized threshold `φ(k)→1142.47` at `k=100,400,1600,6400`; leading limit independent of `A,c_0`; `B=4` limit `≈585.3`; all printed diagnostics use exact integer `d_k,κ_k` and high-precision `Decimal`.
- **§E (11 checks):** `γ≤3r` feasible/infeasible pairs `(r,γ)`; exact `L_k^{1/6}=8` at `k=12`; Gaussian-Maxwell `L∈{2,4,8,16,64}` `sin²(π/L)/4≥1/L²`.
- **§F (27 checks):** budget `(1/2)(1/3)=1/6`; free-Maxwell `L^{−2}=(n/L)^6/n_0^6`; uniform ratio `1/2>(n/L)^6`; coarse local averaged constants for `n_0∈{2,3,5}`, `d′∈{1,2,3,4}`; winding ordering; coarse master `1/32`; `2/137` value.
- **§G (3 checks):** exact mixture identity `E_1^μ=0+1=1`, law of total variance.
- **§H (4 checks):** corner separation UV wing `V/β=2^{6k}/(k+2)>2^k` vs fixed-torus `V/β<1`; Wilson global density exponent `12βL^4=12(k+2)2^{6k}` at `k=12,20`.
- **§I (4 checks):** full-support floor `ε=2^{−10k}>0` and geometric ratio `2^{−10}`.
- **§J (7 checks):** tampered bounds (`π>3.1416`, shifted `log2`, `exp`, `C_crit` shifted to `1000`/`2000`, false domination at `k=12,r=1/12`, mixture gap set to `0`) are all rejected.

The `checks.py` script is the machine-checkable certificate for the rational enclosures and finite comparisons; the asymptotic limits `T_k/(L_k^{−1/6}log L_k)→C_crit`, `T_k/Θ(...)`, and the `γ≤3r` algebra are proved analytically in §1 and illustrated by §D.

---

## 8. Exact labels and remaining OPEN items

- **`PROVED-CONDITIONAL`** (on quoted Theorem 64/Cor. 166/102 or finite-range class): Theorem 1 and Corollaries 1a-1d; Wall-II endpoint B1; comparison-budget tests; coarse master / fine-fibre necessity; mixture identity §3 is unconditional. No actual-Wilson covariance lower bound or spectral lower bound is proved.
- **`PROVED`** (algebra/model classes): exact frontier constants `r_c=1/6`, `C_crit`, `γ≤3r`; Wall-II sample constants; rational interval foundations; free-Maxwell spectral/benchmark statements; finite mixture identity; fixed-corner exponent arithmetic; tamper rejection. **`COUNTEREXAMPLE`** (abstract/model classes only, never actual Wilson): parity `a=0`; degenerate Gaussian; smooth isotropic full-support family; covariance-only obstruction; random-environment mixture witness.
- **`OPEN` (actual 4D SU(2) Wilson):** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, full-range `(H2)_diag`, all C05/C06/C07/C08 Wilson margins/coherence, `E`/FVC/`(B°)`, `(P)/(M°)`, `(I1)/(I2)`, literal L10, `(O4c)/LOC2`, `c_2^∞=B_L`, OS reconstruction, Clay mass gap.
- **Next decider:** for Wall-II, prove or refute an actual-Wilson lower bound `Ω_k>T_k` (e.g. `λ_{n_k}≥c_*L_k^{−r}`, `r<1/6`, or log-critical `c_*>C_crit(B,n_0)`), or prove `(CD-poly-W)` by a genuine covariance lower bound; for `(SVG-W)`, prove a quantitative comparison with `(m/M)Λ→0` and non-Gaussian error; for Wall-I/existence, produce the missing bridge theorem; none of these is supplied by any accepted or claimed report result.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
