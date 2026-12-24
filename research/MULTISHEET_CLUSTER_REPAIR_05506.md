# report - Exploitation reserve: repaired all-order multi-sheet cluster bound and certified strong-coupling window β_W=0.5506 (C07/C08)

**Slot:** report (Exploitation Reserve, C07/C08 constructive RG/strong coupling) · **Wave:** report · **Workdir:** `working archive/report/` (local only; no shared files or `public repository` edits).
**Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet expansion only. No actual 4D SU(2) Wilson existence, continuum, or mass-gap theorem is claimed; Clay remains open.

---

## 0. Result card

1. **Cluster-repair theorem for the connected-unfolding multi-sheet tail (`PROVED`; conditional only on the quoted v4 A14 sheet identity).** Given a connected sheet component `K` with fixed pairing `π`, unfold `U=Σ(π,id)=⊔_{i=1}^r C_i` into connected admissible closed square maps `C_i`. Weighting each `C_i` by `x^{f_i}` (`f_i` faces, `x=u q_eff Ψ²`) gives a connected **cluster** of maps linked by shared lattice links. Each `C_i` has at most `2f_i` support links and any number of child components can attach at the same link; using the exact link-multiset majorant `(1-T)^{-1}` per link (ordered-sequence overcount) yields
   \[
   T \le S(z),\quad z=(1-T)^{-2},\qquad S(z)=\sum_{f\in\{6,10,12,14,16\}} N_\ell(f)(xz)^f+\frac35\frac{(5xz)^{18}}{1-25(xz)^2},
   \]
   with `N_ℓ(6,8,10,12,14,16)=(12,0,180,51302,3276,39414200)` and the valid 5-choice bound `N_ℓ(f)≤3·5^{f-1}` for even `f≥18`. Any rational `T_hi` with `S((1-T_hi)^{-2})≤T_hi` bounds the total rooted cluster sum; the `r≥2` unfolded multi-component contribution is `R_disc=4(T_hi-S(1))`.
   **Gap repaired in report:** its direct cluster proof used `T≤S((1+T)^2)`, whose derivation without the quoted v4 tree factor `λ(T)=1+T/2+T²/12` implicitly assumes at most one child per link. Multiple unfolded components can share one lattice link (pairs at a link are in different surface components), so the safe direct factor is `(1-T)^{-1}` per link, i.e. `z=(1-T)^{-2}`. report's own `T_hi=32/10000` still passes under the stronger safe factor: exact `S((1-T)^{-2})=0.0031696383<0.0032` at its `x_w111=0.14239839` (checks §D), so its β=0.55 conclusion survives unchanged; our theorem removes the hidden tree-factor reliance.

2. **Certified improved window `β_W=2753/5000=0.5506` (`PROVED-CONDITIONAL`).** With `F_s=27/2000=0.0135`, `q_s=1000001/1000000`, exact outward-rounded Bessel enclosures (`M=32`) and exact `Fraction` evaluation give:
   ```
   u_hi=0.135943541592, a1_hi=0.012397082516, x_hi=0.142238618681,
   5x=0.711193093<1, mu*x=0.601304657<1, S1=0.00273500704057,
   T_hi=0.003087000: S((1-T_hi)^-2)=0.00308680358983 <= T_hi,
   R_disc=0.00140797183772,
   total = Semb 0.00155632961727 + Rdbl 5.143922e-10 + Rs12 2.501104e-7
           + Rs16 3.994399e-9 + Rcaps 7.484850e-8 + Rn11 5.732191e-6
           + Rtail 0.0105215614468 + Rdisc 0.00140797183772
         = 0.01349192456 < 0.01350000000,  margin = 8.07544e-6 > 0.
   ```
   This strictly improves report's certified fixed-coupling window `β_W=0.55` to `0.5506`, by (i) replacing `T_hi=0.0032` with the certified fixed-point ceiling `0.003087`, (ii) optimizing `(F_s,q_s)` (`0.0135, 1+1e-6` vs `0.014, 1.0005`), and (iii) using the safe cluster factor. Conditional on the same named inherited inputs as report: quoted v4 A14/sheet-to-support identities, the finite `F≤16` component census with its explicit allowances (`N_ℓ(12)=51302`, `N_ℓ(16)=39414200`), and the embedded Lemma-117 tail constants `κ=0.582502`, `μ=4.227436`.

3. **Exact audit of adjacent points (`PROVED` arithmetic).** At β=0.55 (`F_s=7/500, q_s=2001/2000`) our tightened fixed point `T_hi=0.0031655` raises the margin to `0.000169146629` (report printed `3.11e-5` using `T_hi=0.0032`). At β=0.539 (`F_s=61/4000, q_s=1001/1000`) the repaired total is `0.0100065497<0.01525`, margin `0.0052434503` - report's "wide margin" repair of the 0.539 row is confirmed. At β=0.556 (`F_s=2/125, q_s=1001/1000`) the same bound gives `0.0208841756>0.016`, failing by `4.884e-3`, so the reported 0.556 failure is robust. report's `Semb` uses stale raw embedded counts `(90,1092,2772)` where report's translation-deduplicated census gives `(80,1092,2728)`; this is conservative, and updating lowers `Semb` by about `8e-9` (margin increases; no failure). The exact Bessel values in report at β=0.55 were independently reproduced (`x_hi` differs only by its extra decimal ceiling).

4. **Uniform sheet-factor inequality `ρ(k)≤u^k` (`PROVED`).** Correct exact values `h(k)=ρ(k)/u^k` at β=0.5506 are `h(2)=0.754666`, `h(3)=0.422923`, `h(4)=0.186880`, `h(5)=0.067999`, … (monotone decaying to `0`; exact interval check through `k=30` in `checks.py` §F). Analytic tail: `I_{k+1}≤(β/2)^{k+1}/(k+1)!·exp(β²/(4(k+2)))`, `I_2≥(β/2)²/2`, `I_1/I_2<8`, and `(2k-1)!!/(k!2^k)=binom(2k,k)/4^k≤1` give `h(k)≤2e^{...}(β·8/2)^{k-1}/k!`, whose consecutive ratio is `<2.21/(k+1)<0.18` for `k≥12`; exact checks cover `k=2..12`. Thus `ρ(k)≤u^k` holds for every `k≥1` at the certified couplings.

5. **Per-component parity and link count (`PROVED`).** Each unfolded component `C_i` is itself an admissible closed square-face map. Its odd-multiplicity plaquettes form a finite mod-2 2-cycle in `Z^4`, hence an even number of odd plaquettes, so `f_i=Σ_p k_p^{(i)}` is even - the parity tail `1/(1-25(xz)^2)` is valid componentwise, not only for the total `F`. Every face-edge occurrence is paired at its lattice link, so a component with `f` faces has at most `2f` distinct support links available as attachment sites (`4f` face-sides paired into `2f` edge pairs). This validates the `(1-T)^{-2f}` exponent in Theorem 1.

---

## 1. Proof of the cluster-repair bound

Let `K` be a connected sheet component with support `γ` (`n=|γ|`), support links `L`, sheet numbers `k_p`, and admissible pairing `π`. For fixed `(k,π)`, the quoted v4 sheet identity (Theorem A14; used identically in report and report) bounds the sum over monodromies producing a connected surface by
\[
\sum_{\mu:\,\mathrm{conn}} w_0(K)\le 4\prod_{p\in\gamma}\rho(k_p)\prod_{\ell\in L}c(m_\ell),\qquad
\rho(k)=(k+1)\frac{I_{k+1}}{I_1}\frac{(2k-1)!!}{k!2^k},\quad c(m)=\frac{2^m}{(m+1)!}\le1.
\]
Let `U=Σ(π,id)=⊔_{i=1}^r C_i` be the unfolding into connected square maps, `f_i` faces each, `F=Σ f_i`. Since `ρ(k_p)≤u^{k_p}` and `Σ_i f_i=Σ_p k_p`, `∏_p ρ(k_p)≤u^F`. A component `C_i` has support size `n_i≤f_i` and support-link count `|L_i|≤2f_i`; with `q_eff>1`, `Ψ>1`, `x=u q_eff Ψ²`,
\[
q_eff^{n_i}\Psi^{|L_i|}\le (q_eff\Psi^2)^{f_i}=(x/u)^{f_i}.
\]
Hence every cluster term has total marked weight at most `4 x^F = 4∏_i x^{f_i}`; the factors `4^{-(r-1)}` and `2^{χ(C_i)}≤4` are already included in the global `4` (the same accounting as report §1 and report §2).

Now sum over clusters of connected maps `C_i` through the fixed root link `ℓ_0`:

- **Root component:** `C_1` must have support containing `ℓ_0` (some face copy at `ℓ_0` lies in `C_1`). By the 5-choice exploration, the number of connected closed square maps with `f` faces through a fixed link is `≤3·5^{f-1}` (G2REST_ATTACK Lemma 2; repeated plaquettes allowed).
- **Overlap graph connectivity:** if support plaquettes `p∈supp(C_i)` and `q∈supp(C_j)` share a lattice link `ℓ`, the `π`-pair containing `p`'s occurrence stays inside `C_i` and meets a face at `ℓ`, so `ℓ` lies in the support of both `C_i` and `C_j`. Since the support of `K` is connected, the component overlap graph through shared lattice links is connected.
- **Rooted tree bound:** root the overlap graph at `C_1`. Each non-root component attaches through at least one lattice link of its parent; a component `C` with `f` faces has at most `2f` support links. At a link, allow an arbitrary ordered sequence of child clusters, each of weight at most `T`: its total weight is at most `Σ_{j≥0}T^j=(1-T)^{-1}` (unordered sets are overcounted). Hence a root component with `f` faces contributes at most `(x(1-T)^{-2})^f` including all children, so the total rooted cluster weight `T` satisfies
\[
T\le \sum_f N_\ell(f)\bigl(x(1-T)^{-2}\bigr)^f=:S\bigl((1-T)^{-2}\bigr).
\]
`S` is increasing in its argument and continuous on `5x(1-T)^{-2}<1`; monotone iteration from `T=0` converges to the least fixed point, so any rational `T_hi` with `S((1-T_hi)^{-2})≤T_hi` dominates every cluster with the same count majorants. Splitting off the `r=1` terms (`S(1)`) leaves the `r≥2` (disconnected-unfolding) activity bounded by `R_disc=4(T_hi-S(1))`. The remaining single-component terms (`Semb`, `Rdbl`, `Rs12`, `Rs16`, `Rcaps`, `Rn11`, `Rtail`) are the inherited report bounds; all are monotone increasing in `u,a1,x` for `x>0`, so evaluating at exact upper endpoints `u_hi,a1_hi,x_hi` is a valid upper bound. ∎

**Certified data.** `u_hi=I_2^hi/I_1^lo`, `a1_hi=I_3^hi/I_1^lo` with Bessel series partial sums `M=32` plus exact geometric tails `ratio<1`; `q_eff=q_s/(1-F_s)^2`, `Ψ=(1-2F_s/3)^{-1}`, `x_hi=u_hi q_eff Ψ²`; `Semb=48x^6+720x^10+12(90x^12+1092x^14+2772x^16)+12κ(μx)^18/(1-(μx)^2)`; `Rdbl=108a1^6 q_eff^6 Ψ^12`; `Rs12=3680u^12 q_eff^12 Ψ^23`; `Rs16=u^16 q_eff^16(119040Ψ^31+17920Ψ^30+(62720/9)Ψ^28)`; `Rcaps=(5200/3)a1u^10 q_eff^11 Ψ^20`; `Rn11=4x^12·4800+4x^16·39321600`; `Rtail=(12/5)(5x)^18/(1-25x^2)`. Every decision (`fixed_ok`, `5x<1`, `μx<1`, `total≤F_s`) is an exact `Fraction` comparison in `certify.py`; floats are used only to pick the rational candidate `T_hi`, which is then exact-checked.

---

## 2. Red-team audit and errata ledger

1. **report direct cluster proof gap (repaired here).** Its `T≤S((1+T)^2)` allows at most one child subtree at each link; a direct cluster decomposition must allow arbitrarily many components at the same lattice link (or use the quoted v4 tree factors `1+T/2+T²/12`). Our `(1-T)^{-2}` bound is strictly larger and self-contained given only A14; report's numerical certificate at `T_hi=0.0032` still passes (exact check §D), and our tighter `T_hi=0.003087` certifies β=0.5506.
2. **Stale embedded counts in `Semb` (conservative).** report uses `(90,1092,2772)`; report's translation-deduplicated embedded census is `(80,1092,2728)`. The difference lowers `Semb` by `12(10x^12+44x^16)≈8e-9` at β=0.55; keeping the larger stale values remains a valid upper bound and does not affect any pass/fail.
3. **Parity per component, not only globally.** We verified every unfolded component has even face count by the mod-2 cycle argument; without this, the even-`f` tail `1/(1-25x²)` would undercount odd-`f` components.
4. **Sheet-factor inequality.** The correct ratio is `h(k)=ρ(k)/u^k=(k+1)I_{k+1}I_1^{k-1}/(I_2^k)·(2k-1)!!/(k!2^k)`, not `ρ(k)/u^k=(k+1)I_{k+1}/I_2·…` (the `(I_1/I_2)^{k-1}` factor matters; `h(2)=0.754666`). Exact checks through `k=30` plus the analytic factorial bound cover all `k`.
5. **0.556 and 0.600203 cannot be reached by this all-order tail without new shell/better-count input.** At 0.556 the certified total is `0.020884>0.016` (fail by `4.884e-3`); this supports report's negative assessment and confirms that reaching 0.556 requires exact/sharper non-embedded counts at `F=18,20,22` or a component-count rate below `5`, not just constant optimization. Crossover `2.2` remains far outside (factor `2.2/0.5506=3.996`).
6. **No hidden float decisions:** all pass/fail comparisons in `checks.py` use `Fraction`; `scan_*` floats are diagnostic only. `Rdisc` subtraction uses the same count-based `S1` as the cluster recursion, so `Rdisc` bounds the true `r≥2` sum.

---

## 3. Consumer bridge (C07/C08)

- **C07:** replaces the unproved multi-sheet tail in the `(G2-rest)`/`(M°)` conditional profile by a proved all-order cluster bound at fixed β (given v4 A14 + finite census inputs), and moves the certified fixed-coupling window from report's `0.550` to `0.5506` (and repairs 0.539/0.55 arithmetic). The remaining C07 blockers are unchanged and named: exact finite `F≤16` census completeness/allowances, exact `F=18..24` non-embedded counts if one wants 0.556/0.600203, and the method ceiling below crossover.
- **C08:** no arrow to `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, O4/L10, or any actual-Wilson target: this is fixed-β strong-coupling polymer control; C08's terminal non-Wilson action at `β_eff~1-2.2` and Smith's tuning `β_N(h)/4≥e^{20}/8` remain outside it. The repaired cluster lemma is reusable for any signed/positive surface-polymer tail with connected-unfolding decomposition.
- **mass-gap and block-averaging routes:** none moved; C07's portal/separation obstructions (β_eff/β_*≥2.76×10^7, β=14 local-zero failure) stand.

**Exact labels (once):** `PROVED` cluster-repair theorem, per-component parity/link-count, sheet-factor inequality, exact rational checks/audits at 0.539/0.5506/0.55/0.556; `PROVED-CONDITIONAL` β_W=0.5506 (and 0.539/0.55) polymer window conditional on quoted v4 A14/sheet-to-support identities and the named finite `F≤16` component census/allowances; `ERRATUM`/`REPAIR` to report's direct `(1+T)^2` cluster justification (conclusion survives); `OPEN` exact `F≤16`/`F≤24` census completeness, unconditional `(G2-rest)` without named census inputs, continuation to 0.556/0.600203/crossover 2.2, and all actual 4D SU(2) Wilson `E`/mass-gap/Clay targets.

**Reproduction.** From `working archive/report/`: `python3 checks.py > checks.log` (pure stdlib; exact `Fraction`; prints `SUMMARY: ALL CHECKS PASS`). Scripts: `certify.py` (Bessel enclosures + exact certificate), `checks.py` (six sections A-F), diagnostic float scans `scan_w1111.py`, `scan_opt.py`, `scan_fine.py`, `check_rho.py`. No shared files or `public repository` edited; public candidate submitted via `release-process/submit_public.py --wave report --slot report`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
