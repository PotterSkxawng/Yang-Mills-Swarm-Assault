# earlier report - Sharp refutation of the five-choice seam-map count and a quantitative no-go for scalar product factorization of seam links

## Integrator card

- **Exact claims / labels:**
  1. **Sharp refutation of the inherited five-choice closed-surface-map count (`COUNTEREXAMPLE` / `ERRATUM`, `PROVED` exact integers).** The bound `#{\text{connected closed square-face maps through a fixed link with }F\text{ faces}}\le 3\cdot5^{F-1}` is false. The cube family with sheet number `k` on all six faces has `N_k=12(k!)^{12}((k-1)!)^6` components at `F=6k`. Exact values: `N_2=49,152<3\cdot5^{11}=146,484,375` (ratio `3.355e-4`), `N_3=1,671,768,834,048<3\cdot5^{17}=2,288,818,359,375` (ratio `0.730407`), and `N_4=20,446,719,959,719,867,318,272>3\cdot5^{23}=35,762,786,865,234,375` (ratio `571,731.73`). The crossing is **first at `k=4`, `F=24`**; `N_k^{1/(6k)}\to\infty` makes any `C\cdot5^{F-1}` fail for all large `F`. Consequently the inherited conclusions that used this count (`B_deg2\le7.694e-6` via the `12/5` constant, single-sheet `T_N(x)`, and the uniform `k\ge2` `0.013172` bound) are not established by that route. Minor auxiliary erratum: the doubled/tripled cube values quoted in earlier report §2 do not refute `3\cdot5^{F-1}` (`49,152<3\cdot5^{11}`, and the tripled formula is `1,671,768,834,048<3\cdot5^{17}`; the printed `15,045,919,506,432` is `9\times` the formula).
  2. **Sharp scalar product-factorization threshold for seam/degree-3/4/6 links (`PROVED` exact obstruction).** Suppose an all-order seam-tail majorant bounds every link weight by a product of per-incidence scalar factors, `L(k_1,\ldots,k_r)\le\prod_{i=1}^r g_{k_i}` (no link-degree constant), as required to reduce the vector-valued seam gas to independent per-plaquette activities. The exact degree-6 all-twos link `L(2,2,2,2,2,2)=4832/63` forces `g_2^6\ge4832/63`, hence `g_2^4\ge18` (certified by `18^3=5832\le(4832/63)^2=5882.64`). Therefore the `k=2` per-plaquette activity is at least `\rho(2)\cdot18`. With exact Bessel enclosures at `\beta=55615/100000`, this is `\ge0.2560311` plain and `\ge0.2695157` after multiplication by the profile factor `q_{\rm eff}\Psi^2=400400000/380367009=1.0526675`. Any closed-support growth bound `c_n\le C g_0^n` used in this product route can converge only if `g_0<3.9058` (plain `0.55615`) or `g_0<3.7104` (the `0.55615` profile); at `\beta=0.539` plain the threshold is `g_0<4.1535`. The now-proved closed all-degree-2 support base `5` (sibling lane) fails by `5\times0.2695=1.3476>1`, and even a hypothetical valid base-`4` support count fails at the profile (`4\times0.2695=1.078>1`). Thus no product-factorization majorant can close the weighted seam/degree-3/4/6 tail at the `0.55615` profile; a successful degree-aware tail must retain the full vector link-matching weight `L(k_{\rm vec})` rather than factor it into scalar plaquette weights. This is an obstruction to the product route only, not to positivity or to a genuinely degree-aware linked summation.
  3. **Independent weaker closed-support cross-check (`PROVED`, superseded as a degree-2 constant).** A valid 4-regular spanning-tree bound for closed all-degree-2 supports gives `c_n\le15[z^n]T(z)^2=\frac{30}{n}\binom{3n}{n-2}5^{n-2}`, growth base `33.75`, and a certified degree-2 multi-sheet link activity `\le0.10828` at `\beta=0.539` and `\le0.18628` at the `0.55615` profile. This is strictly weaker than the sibling base-`5` injection and `B_{\rm deg2}\le1.538812\times10^{-5}`; it is recorded only as an independent convergence check and is not used for any certificate or ledger claim.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics and exact Bessel/rational arithmetic only. No actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, continuum or Clay theorem is claimed; all actual-Wilson targets remain `OPEN`.
- **Constants:** `N_2=49152`, `N_3=1671768834048`, `N_4=20446719959719867318272`; `3\cdot5^{11}=146484375`, `3\cdot5^{17}=2288818359375`, `3\cdot5^{23}=35762786865234375`; ratio `N_4/(3\cdot5^{23})=571731.728760`; `L(2^6)=4832/63`; `g_2^4\ge18`; `\rho(2)\ge0.0142239526142133` at `0.55615`; per-plaquette `k=2` lower bound `0.256031147056` plain, `0.269515675270` profile; thresholds `3.9058`, `3.7104`, `4.1535`; independent tree base `33.75`, `R_{\rm deg2}` cross-check `0.108277860401` (`0.539`), `0.186271147594` (`0.55615` profile).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `checks.json`.
- **One-line public summary:** The five-choice closed-surface-map count behind the seam-tail bound first fails at 24 faces (`N_4>3\cdot5^{23}` by a factor `5.7\times10^5`), and the exact degree-6 all-twos link weight forbids closing the seam tail by any scalar per-incidence product factorization at the `0.55615` profile using the closed-support base-5 (or even base-4) growth bound.
- **Opening exploited:** inherited partial seam-tail attempt (closed-surface-map count `3\cdot5^{F-1}`, `B_deg2` factor-2 sharpening, single-sheet `T_N`, uniform `k\ge2` bound) left unaccepted after the unrestricted support-count counterexample; exact seam-link algebra and degree-2-normalized factorization obstruction; exact multi-sheet cube family; exact closed all-degree-2 support repair from sibling lanes (base `5`, `B_deg2\le1.538812\times10^{-5}`).
- **Ledger item moved:** weighted multi-sheet tail for actual Wilson beyond profile heuristics; seam/degree-3/4/6 links. The `5`-choice `3\cdot5^{F-1}` entropy-bound route is refuted sharply at `F=24`; the scalar product-factorization extension to seam links is quantitatively excluded at the `0.55615` profile (requires closed-support growth base `<3.7104` versus the proved base `5`, and even base `4` fails); the full vector-valued degree-aware seam/mixed-`k` tail remains `OPEN`.

---

## 1. Opening -> result -> ledger change

| Opening exploited | Result | Label | Ledger change |
|---|---|---|---|
| Closed-surface-map count `3\cdot5^{F-1}` used for the `F\ge18` entropy tail, `B_deg2\le7.694e-6`, `T_N(x)`, and the `k\ge2` uniform bound | Exact crossing: `N_2,N_3` below and `N_4` above `3\cdot5^{F-1}`; first failure at `F=24`, ratio `5.717\times10^5`; unbounded failure for all large `F` | `COUNTEREXAMPLE` / `ERRATUM` (`PROVED`) | The `3\cdot5^{F-1}` proof chain is closed; the affected bounds are not proved by it |
| Scalar per-plaquette extension of the degree-2 weighted bound to seam/degree-3/4/6 links (`L(k_{\rm vec})\le\prod g_{k_i}`) | Exact threshold: `L(2^6)=4832/63` forces `g_2^4\ge18`; per-plaquette `k=2` profile activity `\ge0.2695`; product route requires closed-support base `<3.7104`; proved base `5` and base `4` fail | `PROVED` obstruction | Scalar product-factorization seam route closed at `0.55615`; vector-valued degree-aware summation remains required |
| 4-regular spanning-tree encoding of closed all-degree-2 supports | Valid bound `c_n\le15[z^n]T^2` (base `33.75`) and certified convergence majorant `\le0.108/0.186`; superseded numerically by sibling base-`5` injection | `PROVED` independent check | Confirms convergence independently; no new degree-2 certificate claimed |

---

## 2. Exact refutation of the five-choice closed-surface-map count

For the unit-cube support through a fixed link with sheet number `k` on every face and any `k`-cycle monodromy on each face, the exact connected component count is
`N_k=12(k!)^{12}((k-1)!)^6`, supported on `F=6k` elementary faces. The table is:

| `k` | `F=6k` | `N_k` | `3\cdot5^{F-1}` | `N_k/(3\cdot5^{F-1})` | verdict |
|---:|---:|---:|---:|---:|---|
| 2 | 12 | `49,152` | `146,484,375` | `0.0003355` | below |
| 3 | 18 | `1,671,768,834,048` | `2,288,818,359,375` | `0.730407` | below |
| 4 | 24 | `20,446,719,959,719,867,318,272` | `35,762,786,865,234,375` | `571,731.73` | **VIOLATED** |

Since `N_k^{1/(6k)}\to\infty`, no bound `C\cdot5^{F-1}` can hold at all orders. The `3\cdot5^{F-1}` gluing proof fails because a face added across a free abstract edge has (i) more than one admissible abstract edge/orientation alignment when faces repeat, (ii) the old face image itself may be reused for multi-sheet faces, and (iii) remaining boundary edges at links with more than two incident face occurrences must still be paired; the count only accounts for lattice plaquette choices of an ordered face tree. These omissions first become visible at `k=4` (`F=24`) in the cube family.

**Auxiliary source erratum.** earlier report §2 lists the doubled and tripled cube counts as counterexamples to `3\cdot5^{F-1}`, printing `12\cdot2^{12}=49,152` and `12\cdot(6\cdot3\cdot2^5)\cdot6^{12}=15,045,919,506,432`. Both comparisons are incorrect as stated: `49,152<3\cdot5^{11}=146,484,375`; `12\cdot6^{12}\cdot2^6=1,671,768,834,048<3\cdot5^{17}=2,288,818,359,375`, while the printed tripled value equals `9\times` that formula. Only `k=4` refutes `3\cdot5^{F-1}`.

Consequences for C09-L1: the closed-surface-map count and its three inherited corollaries (`B_deg2\le7.694060530708\times10^{-6}`, `T_N(x)=\frac{12}{5}(5x)^N/(1-25x^2)`, and the uniform `k\ge2` bound `0.013172256`/`0.008731044`) are not validly proved by this route. The sibling base-`5` closed-all-degree-2 injection restores only the embedded degree-2 `B_{\rm deg2}\le1.538812106\times10^{-5}` bound; it does not prove `T_N` or the seam tail.

---

## 3. Quantitative no-go for scalar product factorization of seam links

**Theorem (product-factorization threshold; `PROVED`).** Let `L(k_1,\ldots,k_r)=\frac{2^m}{(m+1)!}\operatorname{nadm}(k_1,\ldots,k_r)` be the exact link-matching weight (`2m=\sum_i k_i`, `r\le6`). Suppose a candidate all-order weighted seam-tail proof bounds every link by a link-independent product of per-incidence factors,
`L(k_1,\ldots,k_r)\le\prod_{i=1}^r g_{k_i}`,
so that a support of `n` plaquettes with common sheet number `k` (or more generally per-plaquette sheet numbers) inherits per-plaquette activity `\rho(k)g_k^4` before the profile factor `q_{\rm eff}\Psi^2`.

1. At the degree-6 all-twos link, `L(2,2,2,2,2,2)=4832/63` (exact inclusion-exclusion and matching enumeration). Hence `g_2^6\ge4832/63`, and because `18^3=5832\le(4832/63)^2=5882.64`, necessarily `g_2^4\ge18`.
2. With exact Bessel enclosures at `\beta=55615/100000`, `\rho(2)\ge0.0142239526142133`. Therefore
   `\rho(2)g_2^4\ge18\rho(2)\ge0.256031147056` plain, and
   `q_{\rm eff}\Psi^2\,\rho(2)g_2^4\ge0.269515675270` at the profile `F_s=3/200,q_s=1001/1000`, where `q_{\rm eff}\Psi^2=400400000/380367009=1.052667530375`.
3. If the closed-support count used to sum supports satisfies `c_n\le C g_0^n`, the resulting geometric majorant can converge only if `g_0<1/(q_{\rm eff}\Psi^2\rho(2)g_2^4)`, i.e.
   `g_0<3.7104` at the `0.55615` profile, `g_0<3.9058` plain at `0.55615`, and `g_0<4.1535` plain at `0.539`.

**Immediate consequences.** (a) The inherited five-choice support base `5` is impossible for any product-factorization seam tail: `5\times0.2695=1.3476>1`. This obstruction is independent of whether `3\cdot5^{n-1}` were true. (b) Even a hypothetical valid base-`4` closed-support bound fails at the profile: `4\times0.2695=1.078>1`. (c) Since the sibling lane proves the closed all-degree-2 base `5` bound `6\cdot5^{n-1}`, product factorization is rigorously dead for closing the seam tail at the `0.55615` profile. A positive degree-aware tail must keep the full vector `k_{\rm vec}` link matching (or allow link-degree-dependent constants whose cost is included in the support sum); scalar per-plaquette weights cannot suffice.

**Scope note.** The theorem addresses link-independent per-incidence product bounds (equivalently, the natural scalar extension of the degree-2 `h_k` per-plaquette calculation). It does not rule out a degree-aware summation that keeps `L(k_{\rm vec})` at each link, nor signed/nonlocal resummations, nor positivity of Wilson. It sharpens the earlier normalized-factorization obstruction `R(t)\ge\sqrt3\,2^{t-1}\to\infty` from "no constant normalized factor" to an explicit exclusion of the product route at the profile with the proved support base.

---

## 4. Independent closed all-degree-2 cross-check (superseded numerically)

For a connected all-degree-2 plaquette support `S` in `Z^4`, each plaquette has four links and each link is shared by exactly two plaquettes, so the face-adjacency graph is simple 4-regular. Root `S` at one of the two plaquettes containing the fixed link (`6` candidates, each support counted twice). In any spanning tree, the root has at most three optional child slots besides the forced partner across the fixed link (`5` choices), and every non-root vertex has at most three child slots, each with `5` choices across a link. With `T=z(1+5T)^3`, the rooted tree generating function is `z\cdot(5T)\cdot(1+5T)^3=5T^2`; summing over the six roots and dividing by two gives
`c_n\le15[z^n]T(z)^2=\frac{30}{n}\binom{3n}{n-2}5^{n-2}`,
growth base `135/4=33.75`. Using exact Bessel enclosures for `k=2,\ldots,24` and an analytic `k\ge25` tail (`h_k\le(2\beta)^k e^{\beta^2/4}/((k+1)(k+1)!)`), the all-degree-2 multi-sheet activity is rigorously bounded by `\le0.108277860401` at `\beta=0.539` and `\le0.186271147594` at the `0.55615` profile, and `33.75h_k<1`, `33.75 h_k q_{\rm eff}\Psi^2<1` for all `k\ge2`. This is an independent convergence proof, but it is far weaker than the sibling base-`5` bound and `B_{\rm deg2}\le1.538812106\times10^{-5}`; it is not used in any certificate. (The certified majorant values are finite but more than an order of magnitude above the `0.015` profile budget, so they do not touch the `0.55615` witness.)

---

## 5. Reproduction and labels

Pure Python 3 standard library, deterministic and offline:
```
python3 checks.py
```
prints PASS/FAIL blocks and writes `checks.log` and `checks.json`; current result `PASS=32 FAIL=0` (~14 s, exact `Fraction`/`int`).

**Labels (stated once):** `PROVED` - exact integer crossing `N_2,N_3<3\cdot5^{F-1}<N_4`; exact link value `L(2^6)=4832/63`; exact rational threshold `g_2^4\ge18`, Bessel lower bounds, and product-factorization thresholds `3.7104/3.9058/4.1535`; independent spanning-tree count `c_n\le15[z^n]T^2` and certified convergence majorants `0.108/0.186`. `COUNTEREXAMPLE`/`ERRATUM` - `3\cdot5^{F-1}` closed-surface-map bound at `F=24`; earlier report doubled/tripled `3\cdot5^{F-1}` comparison; the `12/5` `B_deg2` sharpening, `T_N`, and uniform `k\ge2` conclusions are not proved by the five-choice route. `OPEN` - positive degree-aware weighted all-order seam/mixed-`k` multi-sheet tail, finite shell completeness, crossover `2.2`, and all actual 4D SU(2) Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
