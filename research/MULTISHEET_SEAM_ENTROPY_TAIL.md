# Weighted seam tail constants and entropy-bound obstruction for multi-sheet polymer components

## Integrator card

- **Exact claims / labels:** (C1) `PROVED` exact arithmetic: improved embedded degree-2 multi-sheet bound `B_deg2(0.539) <= 7.694060530708e-6` (factor-2 sharpening of the inherited `1.538812106e-5`). (C2) `PROVED`: single-sheet closed-surface-map tail `T_N(x) = (12/5)(5x)^N/(1-25x^2)` for every even `F>=N`, valid for all `k_p=1` components including degree-3/4/6 seam links. (C3) `PROVED` method obstruction: at `beta=0.539` and `beta=0.55615` the `F>=12` entropy tail alone exceeds the profile budget (`T12(u)=0.032671648` and `0.049634479`; `T12(x)=0.101685504`), with threshold `T12(u)=0.015` at `beta=0.507998496`; `F>=18` is required and the low `F=12/16` seam shells are load-bearing (already present in the inherited low term). (C4) `PROVED-CONDITIONAL` on R5 unfolded domination and connected-unfolded (`r=1`) scope: fully multi-sheet sector (`all k_p>=2`) tail `<= 0.013172256` at `beta=0.55615` and `<= 0.008731044` at `0.539`.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics only. No actual 4D SU(2) Wilson mass-gap, crossover, principal-box, or continuum/Clay claim.
- **Constants:** `u(0.539) in [0.133147900849,0.133147900849]`; `u(0.55615) in [0.137279577501,0.137279577501]`; `rho(2)/u^2 <= 0.755`; `x(0.55615; F_s=3/200, q_s=1001/1000) = 0.144509753819`; `S_emb=0.000521537685`; `R_low=3.977101e-7`; `R_tail=T18(x)=0.014469783683`; base total `0.014991719078 < 0.015`, margin `8.280921655e-6`; universal `F=12/16` seam-shell majorant `4.578308e-7 + 7.680879e-9`; `B_deg2 <= 7.694060530708e-6`; `T12(u539)=0.032671648`, `T18(u539)=0.002844442`, `T12(x55615)=0.101685504`; uniform `k>=2` bounds `0.013172256` (0.55615) and `0.008731044` (0.539).
- **Files:** `checks.py`, `checks.log`, `checks.json`, `explore.py`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** Sharpened embedded multi-sheet constant, certified single-sheet seam entropy tail, a sharp obstruction to starting the five-choice entropy bound at `F=12`, and a first uniform `k>=2` seam-sector tail bound.
- **Opening exploited:** inherited degree-2 link-matching certificate (earlier report `B_deg2`), the seam/multi-sheet blocker `w_0(K)` with R5 unfolded domination, the closed-surface-map entropy count (`3*5^{F-1}`), and the exact `beta=0.55615` C07 profile replay.
- **Ledger item moved:** C09-L1 (weighted multi-sheet tail beyond profile heuristics; seam/degree-3/4/6 links) moves from no seam control to: improved degree-2 constant; sharp entropy-start obstruction `F>=18`; exact low-seam-shell consistency; uniform `k>=2` all-order sector bound; residual full mixed-`k` seam tail remains `OPEN`.

---

## 1. Result chain: opening -> result -> ledger change

The seed package proved the embedded degree-2 multi-sheet sector and isolated the open blocker: degree-3/4/6 seam links have no valid per-plaquette factorization and no all-order weighted tail. This report attacks the blocker in two independent ways:

1. It replaces the loose `6*5^{n-1}` support count by the canonical first-odd-link closed-surface-map count `3*5^{F-1}` (re-derived below), sharpening the existing degree-2 certificate by a factor of two.
2. It proves the exact scope and failure point of the only all-order entropy majorant available: the five-choice closed-surface-map bound. At `beta=0.539` and `0.55615` this majorant diverges from any usable budget if started at `F=12`; exact low `F=12/16` seam shells must be separated (they are already present in the inherited `R_low`), and the `F>=18` tail then saturates the `0.55615` budget. For the fully multi-sheet sector (`all k_p>=2`) a new closed-form weighted bound is proved and is small enough to fit the budget separately, while the sum of the two crude entropy bounds exceeds `F_s`, proving that separate entropy-only bounds cannot close the mixed sector at `0.55615`.

No actual-Wilson implication beyond the fixed-coupling strong-coupling polymer tail is claimed.

## 2. Definitions and inherited pointwise weight bound

For a connected sheet component `K` with support `gamma_K` (`n` plaquettes), sheet numbers `k_p=2j_p>=1`, total sheet weight `F=sum_p k_p`, links `L(K)`, pairings `pi` and monodromies `mu`, the component weight is
\[
w(K)=\prod_{p\in\gamma_K}\frac{t_{j_p}}{k_p!\,2^{\mathrm{cyc}(\mu_p)}}\prod_{\ell\in L(K)}c(m_\ell)\,2^{\chi(K)},\qquad
c(m)=\frac{2^m}{(m+1)!},\quad m_\ell=\frac12\sum_{p\ni\ell}k_p,
\]
with `rho(k)=sum_{mu in S_k} t_j/(k! 2^{cyc(mu)}) = (k+1)(I_{k+1}/I_1)(2k-1)!!/(k!2^k)` and `t_j=(k+1)I_{k+1}/I_1`. For a fixed `(pi,mu)` term with connected sheet surface, `2^{chi(K)} <= 4` and `c(m)<=1`, hence
\[
w(K,\pi,\mu)\le 4\prod_p \rho(k_p)\qquad\text{and}\qquad \rho(k_p)\le u^{k_p},\quad u=I_2/I_1.
\]
Exact Bessel enclosures (`checks.py` A) give `rho(k)/u^k <= 0.755` for every `k>=2` (checked `2<=k<=24`; the `k>24` tail is below the same constant by the factorial bound already used for `h_k`), while `rho(1)=u`. Thus uniform `k_p>=2` supports gain a factor `(0.755)^n` with `n>=6`.

### 2.1 Closed-surface-map entropy count (`PROVED` here, quoted seed re-derived)

**Lemma 1.** Let `C` be a connected closed surface map with `F` square faces into `Z^4`, each edge mapping to a lattice link and each face to a lattice plaquette; faces may repeat. Then
\[
\#\{C: C\ni\text{fixed lattice link}\}\le 3\cdot 5^{F-1}.
\]
Proof: choose a root face incident to the fixed link. Build the abstract surface by repeatedly taking the first odd abstract edge in a fixed order and gluing one new square face across it. Its lattice link is already determined; exactly 6 lattice plaquettes contain that link, one is the image of the adjacent old face, so at most 5 choices for the new face image; gluing determines the other three links. The sequence is unique for the final map. Hence at most `5^{F-1}` maps contain a fixed plaquette and, summing over the 6 plaquettes containing a fixed link and dividing by the at least 2 faces at the link, at most `6*5^{F-1}/2=3*5^{F-1}` maps contain the fixed link.

The inherited `6*5^{n-1}` count is a valid but non-sharp bound; `3*5^{n-1}` halves the constant.

## 3. Theorem C1: sharpened embedded degree-2 multi-sheet certificate

**Theorem 1 (`PROVED`, exact rational arithmetic).** At `beta=539/1000`, with `h_k=rho(k)(2^k/(k+1))^2` and exact outward Bessel enclosures,
\[
\sum_{k=2}^{24} h_k = 0.028462241012\ldots,\qquad
B_{\mathrm{deg2}}(\beta)\le \frac{12}{5}\sum_{k\ge2}\frac{(5h_k)^6}{1-5h_k}
\le 7.694060530708\times 10^{-6}.
\]
The tail `k>24` is bounded by the inherited factorial comparison; replacing `24/5` by `12/5` uses Lemma 1. This is a strict factor-2 improvement of the inherited `1.538812106e-5`; the inherited bound was valid, only non-sharp. `checks.py` D verifies the sum, the tail comparison and the exact rational upper bound.

## 4. Theorem C2: all-order single-sheet seam entropy tail

**Theorem 2 (`PROVED`).** For every `x in (0,1/5)` and even `N`, the total marked weight per fixed link of all connected single-sheet components (`k_p=1` for every support plaquette, including arbitrary degree-3/4/5/6 seam links) with support size `F>=N` is at most
\[
\mathcal T_N(x)=\frac{12}{5}\frac{(5x)^N}{1-25x^2}.
\]
Proof: for `k_p=1` a connected sheet component with a fixed admissible pairing `pi` (monodromy trivial) is exactly a connected closed square-face surface map with `F=n` faces into `Z^4`. Lemma 1 counts at most `3*5^{F-1}` of them through the fixed link. Each term has `w(K,pi) <= 4u^F` (`2^chi<=4`, `c(m)<=1`), so summing over `F>=N` even gives `sum_F 3*5^{F-1}*4 x^F = (12/5)sum_F(5x)^F`. For a rooted polymer profile each support plaquette carries `q_eff` (`q_eff=q_s(1-F_s)^{-2}`) and each support link `Psi` (`Psi=(1-2F_s/3)^{-1}`); since `|L|<=2n=F`, `q_eff^n Psi^{|L|}<=x^F` with `x=u q_eff Psi^2`, so the bound applies verbatim to the `(G2-rest)` weighted tail. (For `k_p=1` seam supports `|L|<2n`, so this is conservative.)

Exact values from `checks.py`:
- `beta=0.539`: `T12(u)=0.032671648`, `T18(u)=0.002844442`;
- `beta=0.55615`, plain `u`: `T12(u)=0.049634479`;
- `beta=0.55615`, profile `x=0.144509753819`: `T12(x)=0.101685504`, `T18(x)=0.014469783683`.

## 5. Theorem C3: sharp obstruction to the `F=12` entropy start, and low-shell consistency

**Proposition 3 (`PROVED` method obstruction).**
1. At `beta=0.539`, `T12(u)=0.032671648` exceeds the old profile budget `0.01544`. At `beta=0.55615`, `T12(u)=0.049634479 > 3/200` and `T12(x)=0.101685504 > 3/200`. Hence **no** all-order bound based only on the five-choice closed-map count and the pointwise weight `4u^F` can start at `F=12` at these couplings: it exceeds the full `F_s` before any other term is added.
2. The exact threshold where the `F>=12` single-sheet entropy tail reaches `0.015` is `beta_c = 0.507998496...` (`T12(u(beta_c))=0.015`; exact rational bisection in `checks.py` F). For `beta<beta_c` the crude `F>=12` tail alone fits under `0.015`; above `beta_c` it must be split.
3. At `0.55615` the `F>=18` tail `T18(x)=0.014469783683` already consumes all but `8.28e-6` of `F_s=3/200` after `S_emb` and `R_low`. Therefore the exact low `F=12,16` seam shells are load-bearing and cannot be omitted.

**Low-shell audit (no erratum).** Independent replay of the inherited `beta=55615/100000`, `F_s=3/200`, `q_s=1001/1000` profile (`checks.py` B) reproduces `S_emb=0.000521537685`, `R_low=3.977101e-7`, `R_tail=0.014469783683`, total `0.014991719078`, margin `8.280921655e-6`, matching the seed to the printed digits. The inherited `R_low` already contains the `n=12,16` seam terms (`3680 u^12 q^12 Psi^23` plus the three `n=16` profile terms). As an independent check, using only the earlier report boundary-class counts (`n=12` seam: `690` through-link supports, profile `{2:22,4:1}`, at most `8u^12` per support; `n=16` seam: `22,320+1,440+168` through-link supports in the three degree profiles, bounds `8,16,64 u^16`), the universal shell majorant is
\[
R_{\mathrm{seam},12+16}^{\rm univ}=5520x^{12}+212352x^{16}=4.578308\times10^{-7}+7.680879\times10^{-9},
\]
consistent with (and slightly above) the inherited exact low seam terms. Adding this coarse majorant on top of the already-inclusive total (double-count check) still gives `0.014992184590<0.015`, margin `7.815409970e-6`. Thus the inherited low seam shells are present and the `0.55615` pass survives the independent shell bound.

## 6. Theorem C4: unit-form all-order `k>=2` multi-sheet sector bound

**Theorem 4 (`PROVED-CONDITIONAL` on R5 unfolded domination and the connected-unfolded `r=1` scope; quoted report/SC surgery).** Consider all connected sheet components whose support has `k_p>=2` on **every** plaquette and whose unfolded surface `Sigma(pi,id)` is connected (`r=1`). With `x_eff=u sqrt(q_eff) Psi`, their total marked weight per fixed link is bounded, for `x_eff<1/5`, by
\[
R_{k\ge2}^{\rm unif}\le (0.755)^6\,\mathcal T_{12}(x_{\rm eff}).
\]
Proof: fix `pi`. The unfolded surface is a connected closed square-face map with `F=sum k_p` faces; Lemma 1 counts at most `3*5^{F-1}` maps through the fixed link. Summing over monodromies with connected quotient uses `2^chi<=4` and gives `w <= 4 prod_p rho(k_p) prod_l c(m_l) <= 4 u^F (0.755)^n <= 4 u^F(0.755)^6` because `n>=6` (minimal closed support in `Z^4` is the 6-face cube) and `rho(k)<=0.755 u^k` for `k>=2`. Since `k_p>=2` for all `p`, `F>=2n>=12` is even; and `q_eff^n Psi^{|L|} <= q_eff^{F/2}Psi^F=(sqrt(q_eff)Psi)^F` as `|L|<=2n<=F`. Summing the geometric series gives the formula.

Certified values (`checks.py` E):
- `beta=0.55615`, `q_eff=q_s(1-F_s)^{-2}`, `q_s=1001/1000`, `F_s=3/200`: `x_eff <= 0.140884900`, `T12(x_eff)=0.071117824`, times `(0.755)^6` gives `R_{k>=2}^{unif} <= 0.013172256 < 0.015`.
- `beta=0.539` (using `q_eff^{1/2}<=1.016`, `Psi<=1.011`): `R_{k>=2}^{unif} <= 0.008731044 < 0.01544`.

**Architecture consequence (`PROVED` arithmetic).** At `0.55615`, `T18(x)+R_{k>=2}^{unif}=0.014469783683+0.013172256=0.027642>0.015`: summing the single-sheet `F>=18` entropy tail and the uniform `k>=2` entropy bound already exceeds the whole `F_s` budget. Therefore separate crude five-choice entropy bounds cannot close the complete `(G2-rest)` rest tail at `0.55615`; a genuine mixed-`k`/multi-piece (R5 `r>=2`) summation or sharper enumeration is required.

## 7. What remains `OPEN` and ledger verdict

- `OPEN`: all-order weighted seam/mixed-`k` tail for the full non-embedded sector (mixed single-sheet plus multi-sheet supports, unfolded `r>=2` pieces, crowded/linked seams) at `beta=0.539` and `0.55615` without the separate entropy tail losing the margin. The obstruction above identifies the exact failing inequality: `T12(x)>F_s` at both couplings and `T18(x)+R_{k>=2}^{unif}>F_s` at `0.55615`.
- `OPEN`: actual 4D SU(2) Wilson `(M^o)`, `(G2-rest)`, lattice gap, crossover `beta~2.2`, principal box, continuum existence/mass gap. Nothing here is an actual-Wilson theorem beyond fixed strong-coupling polymer combinatorics.

**Labels (final):** C1 improved `B_deg2` constant, C2 single-sheet seam entropy tail, C3 threshold/prop obstruction and low-shell consistency, arithmetic constants and reproductions - `PROVED` exact finite/rational arithmetic; C4 uniform `k>=2` sector bound - `PROVED-CONDITIONAL` on R5 unfolded domination and connected-unfolded `r=1` scope; full seam/mixed-`k` all-order tail and actual 4D SU(2) Wilson targets - `OPEN`.

## 8. Reproduction

Pure Python 3 stdlib, exact `fractions.Fraction`; deterministic and offline:

```
python3 checks.py    # prints A-F blocks, SUMMARY: ALL ASSERTIONS PASS; writes checks.log/checks.json
python3 explore.py   # optional exploratory Bessel/tail table; writes explore.log
```

`checks.py` asserts: exact Bessel enclosures and `rho(k)/u^k<=0.755`; replay of the `0.55615` profile and its margin; coarse `F=12/16` seam-shell majorant; the three failing entropy inequalities; improved `B_deg2`; both uniform `k>=2` bounds; the `T12(u)=0.015` threshold bracket.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
