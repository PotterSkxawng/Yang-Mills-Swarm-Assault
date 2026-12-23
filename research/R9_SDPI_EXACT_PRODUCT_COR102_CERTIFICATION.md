# Certified R9/SDPI Gram closure, exact-product and level-dependent tower optima, and Cor. 102 propagation

**Type:** Certified computation + conditional consumer theorem (no actual 4D SU(2) Wilson theorem; Clay problem remains open).
**Companion code:** `research/report.py` (pure Python 3 stdlib, deterministic; 46 PASS / 0 FAIL, outward-rounded dyadic rational intervals).

## Summary

We audit the sharp conditional SDPI Gram chain and improve both its tower optimization and its Cor. 102 consumption with exact rational certificates.

1. **Master block bound and sharp single-step closure (`PROVED`).** For a positive Hilbert block operator `T=[[A,C],[C*,D]]`, vertical projection `T_A`, `T_B=diag(B_c,0)`, `S=A-CD^{-1}C*`, the sharp bound `δ²≤αβκ` holds for arbitrary blocks (removing the older `1/(1-κ)` loss). The scalar extremizer `(A,C,D,B_c)=(9/100,1/10,10/9,99/1000)` attains `α=1, β_0=11/10, κ=1/10, β=11/9, δ²=11/90=αβκ` and exact Gram frontier `C_B^*(u=3)=77/60`. Under `α≤u-m` (`u=u_0+m`, `u_0=1+a`), `β_0≤1+K_0/n`, `κ≤K_1/n` (`n>K_1`), the closure is
   \[
   C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\qquad r=\frac{u}{m}>1.
   \]
   Exact rational 4×4 Woodbury and block-inverse identities and 8 scalar rational blocks are certified in the companion code.

2. **Exact-product uniform-margin optimizer (`PROVED` algebra; certified intervals).** Along a dyadic tower `n_j=2^{j-1}n_0`, the exact infinite product `P_∞(m)=∏_j C_B^*(n_j;m)` has derivative of `log(min(1/2,1/u)/P_∞)` equal to `(Φ_1(m)-1)/(u_0+m)`, where
   \[
   \Phi_1(m)=u_0K_1(u_0+m)\sum_{j\ge1}\frac{1}{m(mn_j+K_1u_0)}
   \]
   is strictly decreasing from `∞` to `0`. Hence there is a unique interior maximizer when `a<1` and `Φ_1(1-a)<1`, and otherwise the unique maximum is at the boundary `m=1-a, u=2`. At benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`:
   - certified `m*∈[1.4000635147,1.4000636339]`, `varpi*∈[0.063245731866,0.063245735019]` (matches the exact-product value `0.06324573`);
   - exact-product boundary threshold `K_1^{ex,*}≈0.59417379` (`Φ_1(1)=1`), above the leading threshold `1/2`;
   - the leading asymptotic value `e^{-φ}/φ²=0.0757393` is not a finite-`n_0` certificate: the exact log product at benchmark is `≈1.80571`, whereas the leading objective uses `2K_∞/n_0=φ≈1.618`. Use the certified interval or exact product instead.

3. **Exact Theorem 101 consumer improvement (`PROVED`).** The exact proved tower formula (Theorem 101, all-`G` algebraic core) is
   \[
   \varpi_K=\min\!\Bigl(\frac{\varpi_0}{\Gamma_1},\ \min_{1\le j\le K}\frac{1}{C_{A,j}\Gamma_{j+1}}\Bigr),\qquad \Gamma_j=\prod_{i=j}^K C_{B,i}.
   \]
   The printed Cor. 102 bound `min(ϖ_0,1/C_A)/Γ` is weaker. For uniform `C_{A,j}=u`, one has the exact bound `ϖ_K≥min(ϖ_0,C_{B,1}/u)/Γ_1`. Optimizing over `u` gives a kink `m_c` solving `C_{B,1}(m_c)/u=1/2` if `Φ_2(m_c)≤1` (same decreasing sum excluding `j=1`), else a unique interior root `Φ_2(m)=1`. At benchmark `m_c=(3+√17)/2=3.56155281…`; certified `varpi∈[0.110380740627,0.110388166255]` (1.745× the simplified exact-product optimum), with `Φ_2(m_c)≈0.171877<1`. This is a direct application of the stronger proved Theorem 101, not a contradiction with the printed Cor. 102 bound.

4. **Level-dependent schedule: sharp greedy theorem (`PROVED`, certified).** Allowing `u_j` to vary by level strictly improves constants. For finite depth `K`, the minimax cost `W=1/ϖ_K` is minimized by backward recursion `S_{K+1}=1`, `m_j=W/S_{j+1}-u_0`, `S_j=C_B^*(n_{j-1};m_j)S_{j+1}`; minimal `W_K` solves `S_1(W)=ϖ_0W`. In the infinite limit, the fixed schedule from `S_j=T_j(S_{j+1})`, `S_j→1`, gives a single schedule valid for every prefix `k`, hence uniform Cor. 102 hypotheses `C_A=W_*`, `Γ=S_1=ϖ_0W_*`. Certified benchmark:
   \[
   W_*\in[8.574462891,8.574478149],\qquad \varpi_*\in[0.116625173285,0.116625380826].
   \]
   This is 1.0565× the uniform exact-consumer kink, 1.8439× the simplified exact-product uniform value, and 4.5291× the earlier certified `0.02575`. First margins: `3.5616,5.3655,6.4165,6.9818,7.2747,7.4237,7.4989,7.5366,7.5555,7.5650 → W_*-1≈7.5745`. Certified finite-`K` optima for `K=1,2,3,5,10` are `0.219219,0.157096,0.134833,0.120850,0.116753`.

5. **Consequences for Cor. 102 / gap targets (`PROVED-CONDITIONAL` on Wilson inputs).** Under `(H1)` `BP(n_0,1/2)` (available on the Cor. 166 diagonal SU(2) window: `k≥12, 0≤β_k≤k+2, 2n_0+4≤L≤e^{2^k/(17k)}`, not all tori) plus the exposed open inputs `(M1)-(M4)` - all-`f` level-uniform `β_0≤1+K_0/n`, `κ≤K_1/n`, fixed margin `α≤1+a`, and uniformity on every intermediate non-Wilson tower law and along `β_k→∞` - Theorem 101 gives `BP(n_k,ϖ)` uniformly, and Theorem 66 gives
   \[
   m_*=\frac{16\varpi}{625e^2\ell},\qquad m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*,\qquad \ell=n_0a_0.
   \]
   At benchmark `ℓ=2`: certified `m_*∈[0.0002020288,0.0002020292]`, `m_*^{imp}∈[0.0004932344,0.0004932353]`.
   Exact rational bounds prove that literal Cor. 102 cannot match the Smith direct-chain rate `log(3425/3416)/ℓ`: it would require `ϖ≈0.75945>1/2`. The improved constant requires `ϖ≈0.31107;` numerically `K_1=0.25` gives `0.331806` (meets) while `K_1=1/3` gives `0.294925` (misses) and `K_1=1` gives `0.116625` (misses).

## Open inputs / scope

All actual 4D SU(2) Wilson inputs `(M1)`-`(M4)`, all-tori `(H1)`, Def. 44 diagonal-limit/nontriviality and uniform `Z`/AC regularity remain **OPEN**; no 4D Wilson existence, uniqueness, or mass-gap theorem is proved here. The scalar extremizers prove sharpness only in the abstract block class.

## Credits and licences

Internal prior work read as data: R9 sharp closure and errata (report, report, report/167/169/369/432), all-`G` Cor. 102/Theorem 101 re-derivation (report), SDPI Gram audit (report), scalar extremizer (report), external survey (report). External comparators/credits (no unlicensed files copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no mass gap); Alpöge-Sussman (cite only, no licence); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling fixed-spacing area-law Lean, not a weak-coupling input); Yi Yu Zenodo 25530047 (no licence, cite only; rational-certificate format analogy); Clay/KITP status baseline.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
