# Boundary audit of 2D SU(2) Wilson strip/character series and two-loop couplings

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (exact algebra; 2D SU(2) model class).** Open `n`-plaquette strip weight `W_n(V;x)=Σ_{k≥0} c_k(x)^n/(k+1)^{n-1} χ_{k/2}(V)`, `c_k(x)=(k+1)I_{k+1}(2x)/x`; `W_n(e)=Σ_k c_k(x)^n (k+1)^{2-n}=Tr(T^n)` with transfer eigenvalues `c_k/(k+1)` of multiplicity `(k+1)^2`. Boundaries `n=1` (single plaquette, `Δ_k≡0`) and `x=0` (`W_n≡1`) are exact. The 2D SU(2) torus normalization `Z_1=(2/β)Σ_{d≥1}I_d(β)=(e^β−I_0(β))/β=1+β/4+β²/6+5β³/192+β⁴/120+11β⁵/11520+…` is reproduced exactly.
  2. **PROVED (exact series + certified intervals + exact large-`x` asymptotics).** Strip nonclosure begins with `Δ_2^{(n)}=D_n x^{2n}+…`, `D_n=(2^{n-1}−3^{n-1})/(2^{2n-1}3^{n-1})<0`, and `Δ_3^{(n)}=2^{-(3n-2)}(3^{-n}−1/3)x^{3n}+…<0` for `n=2..6`. Certified 60-digit outward-rounded intervals give `Δ_2,Δ_3<0` for `n∈{2,3}`, `x∈{1/2,1,2}`. For `x→∞`, `Δ_k^{(n)}(x) ~ (k+1)c_3(n,k)/(8x³)<0`, with exact `c_3(n,k)` negative for `n=2..6`, `k=2,3` (`-10,-45,-40,-180,-100,-450,-200,-900,-350,-1575`). A global all-real-`x` no-crossing theorem remains OPEN.
  3. **COUNTEREXAMPLE (sign-sector boundary).** Blanket negativity of all strip-induced higher-spin couplings over all real `x` is false: the exact parity law is `Δ_k^{(n)}(−x)=(−1)^{nk}Δ_k^{(n)}(x)`. At `n=3,k=3`, `Δ_3^{(3)}(x)=−x^9/432+…`, so `Δ_3^{(3)}(−1)=+5.89335995×10^{-4}>0` while `Δ_2^{(3)}(−1)<0`. Nonclosure survives because the mismatch is nonzero.
  4. **ERRATUM / repaired asymptotic check.** An earlier unfinished red-team test compared the large-`x` mismatch with `c_3/(8x³)` and failed; the missing factor is the Wilson limit `p_k(y)→k+1`. The corrected leading formula `(k+1)c_3(n,k)/(8x³)` matches numerical `Δ` at `x=1000` within 2% for `(n,k)=(2,2),(2,3),(3,2),(3,3),(4,2)` (ratios to the old prediction `2.9972,3.9807,2.9921,3.9681,2.9880`). This is a test-prefactor erratum, not a defect of strip nonclosure.
  5. **PROVED / ERRATUM (single- vs two-loop).** The open strip has one boundary holonomy, so its generated couplings are single-loop higher-spin characters `χ_{k/2}(V)`; calling those "multi-loop" is an overstatement for the open strip. Genuine two-loop couplings occur for the closed annular strip `W_L(A,B;x)=Σ_{k≥0} c_k(x)^L/(k+1)^L χ_{k/2}(A)χ_{k/2}(B)`. Independently verified: double-character series through degree 20, `W_L(A,e)=W_L^{open}(A)` (`L=1..4`), `W_2(e,e)=c_0(2x)`, `W_1(e,e)=e^{2x}`, nonzero rank-2 minor `α_0α_1` (`α_k=c_k^L/(k+1)^L`), `S_L=−log(W_L/W_L(e,e))` mixed leading `σ_{1,1}=−x^L/2^L+O(x^{L+2})` (`L=1..4`), `L=2` coefficient `[x^4]σ_{1,1}=1/12`, off-diagonal mixed terms, and independent `S_3` brute-force agreement for `L=1,2,3`. At `x=0`, `α_k=0` for `k≥1` and the two-loop coupling vanishes.
- **Scope:** exact 2D SU(2) Wilson lattice-gauge model class and finite-group `S_3` verification only. Actual 4D SU(2) Wilson existence, mass gap, H2, O4c, constructive-RG and continuum targets remain OPEN; no toy/2D result is promoted.
- **Constants:** `c_0=1+x²/2+x⁴/12+x⁶/144+…`; `D_2..D_6=-1/24,-5/288,-19/3456,-65/41472,-211/497664`; `[x^9]Δ_3^{(3)}=-1/432`; `Δ_3^{(3)}(1)∈[−0.000589335995,−0.000589335995]`; `[x^4]σ_{1,1}^{(L=2)}=1/12`; `Z_1` coefficients `1,1/4,1/6,5/192,1/120,11/11520`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic, no file/network reads), `checks.log` (`PASS=63 FAIL=0`, exit 0), this report.
- **One-line summary:** Exact boundary audit of 2D SU(2) Wilson strip/character series: nonclosure certified at finite coupling and large `x`, a sign-sector counterexample restricts blanket sign claims, a failed asymptotic check is repaired by restoring the Wilson prefactor, and genuine two-loop couplings are confirmed only for the closed annular strip.
- **Opening exploited:** prior-wave open-strip character convolution and nonclosure, annular two-boundary decimation, an unfinished red-team asymptotic check, and the exact 2D SU(2) torus normalization.

---

## 1. Open strip and boundaries

With `w_x(g)=exp(xχ_{1/2}(g))=Σ_{k≥0}c_k(x)χ_{k/2}(g)`, `x=β/2`, `c_k(x)=(k+1)I_{k+1}(2x)/x`, Schur orthogonality on the `n−1` internal links gives

`W_n(V;x)=Σ_{k≥0} c_k(x)^n/(k+1)^{n-1} χ_{k/2}(V)`.

With `d_k=k+1`, normalized coefficients are `q_k^{(n)}=p_k(x)^n/d_k^{n-1}`, `p_k=c_k/c_0`. At `V=e`, `W_n(e)=Σ_k c_k^n d_k^{2-n}=Tr(T^n)` where `T` has eigenvalues `c_k/d_k` with multiplicity `d_k²`. Exact checks verify the series, Peter-Weyl `Σ_k c_k²=c_0(2x)` through degree 24, `W_2(e,e)=c_0(2x)`, the trace identity for `n=2,3,4`, `n=1` exact Wilsonity (`Δ_k^{(1)}≡0` through degree 24), and `x=0` triviality `W_n(V;0)=1`. The torus normalization `Z_1=(2/β)Σ_{d≥1}I_d(β)=(e^β−I_0(β))/β` reproduces `1+β/4+β²/6+5β³/192+β⁴/120+11β⁵/11520` exactly.

## 2. Nonclosure, large-`x` repair, and sign-sector counterexample

Matching the spin-1/2 coefficient defines the unique formal `y_n(x)` by `p_1(y_n)=q_1^{(n)}`; mismatches are `Δ_k^{(n)}=q_k^{(n)}−p_k(y_n)`. Exact rational series through degree 24 give the universal leading terms `D_n x^{2n}` for `k=2` (`D_n<0`, `n=2..6`) and `2^{-(3n-2)}(3^{-n}−1/3)x^{3n}` for `k=3` (`n=2..6`), reproducing the two-plaquette series `Δ_2^{(2)}=−x⁴/24+x⁶/24−161x⁸/5760+23x¹⁰/1440−…` and `Δ_3^{(2)}=−x⁶/72+x⁸/60−71x¹⁰/5400+…`.

Certified outward-rounded 60-digit Bessel intervals give `Δ_2,Δ_3<0` for all six pairs `n=2,3`, `x=1/2,1,2`; e.g. `Δ_2^{(2)}(1)∈[−0.0175652494,−0.0175652494]`, `Δ_3^{(2)}(1)∈[−0.00498997142,−0.00498997142]`, `Δ_2^{(3)}(1)∈[−0.00605652306,−0.00605652306]`, `Δ_3^{(3)}(1)∈[−0.000589335995,−0.000589335995]`.

For `z=2x→∞`, `log I_ν(z)=z−(1/2)log(2πz)−(4ν²−1)/(8z)+…`. Expanding the matched ratio in `w=1/z` gives exact `c_3(n,k)` negative for `n=2..6`, `k=2,3`, so `Δ_k^{(n)}(x) ~ (k+1)c_3(n,k)/(8x³)<0`. The factor `k+1` is the Wilson limit `p_k(y)→k+1`; an earlier check that omitted it failed at `x=1000`. With the factor restored, numerical values at `x=1000` match within 2%: `Δ_2^{(2)}=−3.746527×10^{-9}` vs `−3.750000×10^{-9}`; `Δ_3^{(2)}=−2.239162×10^{-8}` vs `−2.250000×10^{-8}`; `Δ_2^{(3)}=−1.496048×10^{-8}` vs `−1.500000×10^{-8}`; `Δ_3^{(3)}=−8.928234×10^{-8}` vs `−9.000000×10^{-8}`; `Δ_2^{(4)}=−3.734977×10^{-8}` vs `−3.750000×10^{-8}`. The old prediction is smaller by the factors `2.9972,3.9807,2.9921,3.9681,2.9880` respectively.

**Sign sector.** Since `c_k(−x)=(−1)^k c_k(x)` and `p_1(−x)=−p_1(x)`, one has `y_n(−x)=(−1)^n y_n(x)` and `Δ_k^{(n)}(−x)=(−1)^{nk}Δ_k^{(n)}(x)` (verified as full series identities). Hence for odd `n` and odd `k`, the sign reverses: `Δ_3^{(3)}(x)=−x^9/432+…`, so `Δ_3^{(3)}(−1)=+0.000589335995…>0`, whereas `Δ_2^{(3)}(−1)=−0.00605652306…<0`. Nonclosure survives because the mismatch is nonzero; blanket negativity over all real `x` is refuted.

## 3. Single-loop open strip versus genuine two-loop annular strip

The open strip is a class function of one boundary holonomy `V`; its terms `χ_{k/2}(V)` are single-loop higher-spin couplings, so describing them as multi-loop is inaccurate. The closed annular strip has two independent boundary holonomies `A,B` and exact weight

`W_L(A,B;x)=Σ_{k≥0} c_k(x)^L/(k+1)^L χ_{k/2}(A)χ_{k/2}(B)`.

Independent checks verify: double-character coefficient matrix diagonal `α_k=c_k^L/(k+1)^L`; `W_L(A,e)` equals the open-strip weight for `L=1..4`; `W_1(e,e)=e^{2x}` and `W_2(e,e)=c_0(2x)`; `S_L=−log(W_L/W_L(e,e))` has `σ_{1,1}=−x^L/2^L+O(x^{L+2})` for `L=1..4` (`−1/2,−1/4,−1/8,−1/16`), `L=2` quartic coefficient `1/12`, and nonzero off-diagonal mixed terms; at `B=e` only the `b=0` column survives (no genuine two-loop coupling); at `x=0`, `c_k(0)=0` for `k≥1` so `W_L=1` and the mixed coupling vanishes. A fresh `S_3` permutation brute force over all vertical links and all `(A,B)` matches the formula exactly for `L=1,2,3`. Thus genuine two-loop non-separability is robust for `x>0` in the 2D annular model class only.

## 4. Verdict table

| Object | Verdict | Evidence |
|---|---|---|
| Open strip series, positivity, `n=1`, `x=0`, transfer trace | PROVED 2D | checks A1-A6, B1-B3 |
| Nonclosure onset `D_n x^{2n}` for `n≥2` | PROVED 2D | checks B1-B3 |
| Finite-`x` signs at `n=2,3`, `x=1/2,1,2`, `k=2,3` | PROVED certified intervals | check E1 |
| Large-`x` sign `Δ_k~(k+1)c_3/(8x³)<0` | PROVED exact asymptotic + numeric x=1000 | checks D1-D3 |
| Global all-real-`x` nonclosure/no-crossing | OPEN (not claimed) | - |
| Blanket negativity for all real `x` | COUNTEREXAMPLE at `n=3,k=3,x<0` | checks C1-C4, E2 |
| Earlier large-`x` test failure | ERRATUM: missing Wilson prefactor `k+1`; repaired | check D3 |
| Open-strip "multi-loop" wording | ERRATUM: open strip is single-loop higher-spin | checks F4-F5 |
| Annular `W_L`, non-separability, `σ_{1,1}` | PROVED 2D, independently replicated | checks F1-F5, G0-G1 |
| Actual 4D SU(2) Wilson targets | OPEN | scope guard |

## 5. Reproduce

`python3 checks.py > checks.log` - pure Python 3 standard library, deterministic, no file/network reads; expected `SUMMARY PASS=63 FAIL=0`, exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
