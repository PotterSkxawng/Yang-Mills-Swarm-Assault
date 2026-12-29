# Exact character and transfer series for 2D SU(2) Wilson strips, the 2×2 square-block RG map, and the 2D SU(2) torus

**Public report.** For the 2D SU(2) Wilson lattice-gauge model we establish three exact results. First, the integrated weight of any simply connected planar block of `F` plaquettes with class-function face weight `w(g)=Σ_j a_j χ_{j/2}(g)` and fixed boundary holonomy `V` is `W_block(V)=Σ_j a_j^F/d_j^{F−1} χ_{j/2}(V)`, `d_j=j+1`. In particular the 2×2 square block (`F=4`) is exactly the 4-plaquette strip weight: the dual-graph cycle contributes no 6j or other recoupling factor. Second, the normalized `b=2` square-block RG map is `r_j ↦ r_j^4/d_j^3`, whose `m`-fold iterate is `r_j^{4^m}/d_j^{4^m−1}`; it produces a non-zero higher-spin Wilson mismatch at every iteration. For one block the spin-1 mismatch starts `−19/3456·x^8` and the spin-3/2 mismatch starts `−13/41472·x^12`; for the second iteration the spin-1 mismatch starts `−14316139/30814043149172736·x^32`. Third, exact rational series through degree 24 tabulate the strip multi-loop couplings for strip lengths 2 through 6 and the effective-action coefficients through spin 3 for length 2, while the exact 2D torus character/transfer series `Z_{n×m}(x)=Σ_k (I_{k+1}(2x)/x)^{nm}` is tabulated through degree 14, including the defect series `D_2(x)=x^4/4−x^6/6+815x^8/10368−…`. All results are exact rational identities verified by a pure-stdlib check script with corruption controls. Everything here concerns the 2D SU(2) Wilson model; actual 4D SU(2) Wilson existence, uniqueness, `(H2)`, `(O4c)`, and the mass gap remain open.

## 1. Single-plaquette weights and exact strip decimation

Let `w_x(g)=exp(x χ_{1/2}(g))=Σ_{k≥0} c_k(x) χ_{k/2}(g)` with `d_k=k+1` and
```
c_k(x) = d_k I_{d_k}(2x)/x = Σ_{m≥0} (k+1) x^{k+2m}/(m!(k+1+m)!),     b_k(x) = c_k(x)/d_k = I_{k+1}(2x)/x.
```
All coefficients of `c_k` and `b_k` are strictly positive rationals. For an `n`-plaquette strip, expanding every face and integrating the `n−1` shared links with SU(2) Schur orthogonality forces all face representation labels to be equal:
```
W_n(V;x) = Σ_{k≥0} b_k^{(n)}(x) χ_{k/2}(V),    b_k^{(n)}(x)=c_k(x)^n/d_k^{n−1}.
```
The normalized coefficients are `q_k^{(n)}=b_k^{(n)}/b_0^{(n)}=(c_k/c_0)^n/d_k^{n−1}=x^{nk}/((k!)^n d_k^{n−1})+O(x^{nk+2})`. Matching the spin-1/2 coefficient to the single-coupling Wilson ratio `c_1(y)/c_0(y)=y+O(y^3)` defines `y_n(x)=x^n/2^{n−1}+O(x^{n+2})`.

## 2. Strip multi-loop couplings and effective action

For `Δ_k^{(n)}=q_k^{(n)}−c_k(y_n)/c_0(y_n)`, exact rational composition/reversion through degree 24 gives:

| strip length `n` | spin-1 leading term | spin-3/2 leading term | spin-2 leading term |
|---:|---|---|---|
| 2 | `−1/24·x^4` | `−1/72·x^6` | `−13/5760·x^8` |
| 3 | `−5/288·x^6` | `−1/432·x^9` | `−221/1382400·x^12` |
| 4 | `−19/3456·x^8` | `−13/41472·x^12` | `−3367/331776000·x^16` |
| 5 | `−65/41472·x^10` | `−5/124416·x^15` | `−50609/79626240000·x^20` |
| 6 | `−211/497664·x^12` | `−121/23887872·x^18` | `−759343/19110297600000·x^24` |

These follow from the exact leading formulas, verified term-by-term against the series:
```
D_n := [x^{2n}]Δ_2^{(n)} = (2^{n−1}−3^{n−1})/(2^{2n−1}3^{n−1}) < 0,
[x^{3n}]Δ_3^{(n)} = 2^{-(3n−2)}(3^{-n}−1/3) < 0,
[x^{4n}]Δ_4^{(n)} = 1/(24^n 5^{n−1}) − 1/(24·2^{4(n−1)}) < 0.
```
For `n=2`, the exact matching coupling and spin-1 mismatch are
```
y_2(x) = x^2/2 − x^4/6 + 11x^6/144 − 7x^8/180 + 241x^10/11520 − 2809x^12/241920 + …
Δ_2^{(2)}(x) = −x^4/24 + x^6/24 − 161x^8/5760 + 23x^10/1440 − 15343x^12/1814400 + 62623x^14/14515200 + …
```
For the exact effective action `S_n=−log(W_n(V)/W_n(I))=Σ_{k≥1} a_k^{(n)}(x)χ_{k/2}(V)` (constant omitted), computed in the SU(2) character ring `χ_{j1}χ_{j2}=Σ_{j=|j1−j2|}^{j1+j2}χ_j`, the length-2 coefficients through spin 3 are:
```
a_1 = −x^2/2 + x^4/6 − 7x^6/72 + x^8/15 − 143x^10/2880 + 1573x^12/40320 + …
a_2 =  x^4/24 − x^6/24 + 3x^8/80 − 143x^10/4320 + 1573x^12/53760 + …
a_3 = −x^6/144 + x^8/90 − 143x^10/10800 + 143x^12/10080 − 8411x^14/580608 + 134827x^16/9331200 + …
a_4 =  x^8/720 − 13x^10/4320 + 143x^12/32256 − 3235x^14/580608 + 19261x^16/2985984 − 13957799x^18/1959552000 + …
a_5 = −13x^10/43200 + 11x^12/13440 − 647x^14/451584 + 19261x^16/9331200 + …
a_6 =  11x^12/161280 − 647x^14/2903040 + 134827x^16/298598400 + …
```
The leading spin-1 effective coupling is `a_2^{(n)}=−D_n x^{2n}+…>0` for every tested `n=2..6`.

## 3. Planar block theorem and the 2×2 square block

**Theorem.** Let a simply connected planar region `R` be tiled by `F` square faces, each with class-function weight `w(g)=Σ_j a_j χ_{j/2}(g)`, and fix the boundary link holonomies with ordered product `V`. Then
```
W_R(V) = Σ_j a_j^F / d_j^{F−1} χ_{j/2}(V),    d_j=j+1.
```
**Proof.** Expand every face in characters and integrate internal links with the two SU(2) identities
```
∫_G dg χ_{j1}(A g) χ_{j2}(g^{-1}B) = δ_{j1j2} χ_{j1}(AB)/d_{j1},
∫_G dg χ_j(A g B g^{-1}) = χ_j(A)χ_j(B)/d_j.
```
First integrate the `F−1` edges of a spanning tree of the dual graph. Each integration merges two face traces, forces equal face labels `j`, and contributes `1/d_j`; the result is a single merged disk with coefficient `a_j^F/d_j^{F−1}`. The remaining internal edges are chords of the disk. Integrating a chord via the second identity splits one character into two and contributes `1/d_j`; after all chords are integrated, the two arcs of every split produce one boundary factor carrying `V` and one carrying the identity, the identity factor contributing `χ_j(I)=d_j`. These factors cancel the chord denominators exactly, leaving `χ_j(V)`. Hence no 6j or recoupling factor appears. ∎

**Corollary.** For `F=4` and `a_j=c_j`, the 2×2 square block has `W_□(V)=Σ_j c_j(x)^4/d_j^3 χ_{j/2}(V)`, identical to the 4-plaquette strip `W_4`. The dual-graph cycle contributes no recoupling factor. This was checked independently by exact brute-force integration over the finite group `S_3` for 2×2 and 2×3 blocks: with the generic class weights `(1,1/2,1/3)`, the Fourier coefficients satisfy `A_j/(a_j^F/d_j^{F−1})=6^3=216` (2×2) and `6^5=7776` (2×3) for every irrep, while the naive cycle exponent `a_j^F/d_j^F` gives non-constant ratios and is rejected.

## 4. Square-block RG map and iterated nonclosure

For a general class weight the `b=2` square-block map is `a_j↦a_j^4/d_j^3`; normalized coefficients `r_j=a_j/a_0` transform by
```
r_j ↦ r_j^4/d_j^3,      r_j^{(m)} = r_j^{4^m}/d_j^{4^m−1}   (m-fold iterate).
```
Starting from `r_j=c_j/c_0=x^j/j!+O(x^{j+2})`, one has `r_j^{(m)}~x^{j·4^m}/[(j!)^{4^m}d_j^{4^m−1}]`. Matching the spin-1/2 ratio gives `y_m~x^{4^m}/2^{4^m−1}`, while the spin-1 ratio and its single-coupling Wilson prediction begin at order `x^{2·4^m}`:
```
r_2^{(m)} ~ x^{2·4^m}/(2^{4^m}3^{4^m−1}),      y_m^2/2 ~ x^{2·4^m}/2^{2·4^m−1}.
```
Subtracting gives the exact leading spin-1 mismatch
```
Δ_2^{(m)} = C_m x^{2·4^m} + …,    C_m = (2^{4^m−1}−3^{4^m−1})/(2^{2·4^m−1}3^{4^m−1}) < 0  (m≥1).
```
Thus square-block decimation is not single-coupling Wilson for any `m≥1`. Certified values: for `m=1`, `C_1=−19/3456` and the spin-3/2 leading mismatch is `−13/41472·x^12`, and the full spin-1 mismatch series equals the 4-strip series through all computed terms; for `m=2`, `Δ_2^{(2)}=−14316139/30814043149172736·x^32+…`, agreeing with `(2^15−3^15)/(2^31 3^15)`.

## 5. Exact 2D SU(2) torus transfer and character series

With `b_k(x)=I_{k+1}(2x)/x`, the exact 2D SU(2) Wilson torus partition function on an `n×m` periodic torus is
```
Z_{n×m}(x) = Σ_{k≥0} b_k(x)^{nm} = (2/β)^{nm} Σ_{d≥1} I_d(β)^{nm},    β=2x,
```
equivalently the row transfer matrix on a spatial ring of length `n` has eigenvalues `b_k(x)^n` and `Z=Tr T^m`. Exact rational series through degree 14:
```
Z_{1×1}(x) = 1 + x/2 + 2x^2/3 + 5x^3/24 + 2x^4/15 + 11x^5/360 + 4x^6/315 + 31x^7/13440 + 2x^8/2835 + …
Z_{2×2}(x) = 1 + 2x^2 + 91x^4/48 + 10x^6/9 + 5833x^8/12960 + 2177x^10/16200 + 1793191x^12/58060800 + 5157527x^14/914457600 + …
Z_{2×3}(x) = 1 + 3x^2 + 17x^4/4 + 731x^6/192 + 583x^8/240 + 67829x^10/57600 + 14756929x^12/32659200 + 172173191x^14/1219276800 + …
Z_{3×3}(x) = 1 + 9x^2/2 + 39x^4/4 + 217x^6/16 + 4361x^8/320 + x^9/512 + 101321x^10/9600 + 3x^11/512 + 294081x^12/44800 + …
```
For `S_n=Σ_k (b_k/b_0)^{n^2}` and `D_n=4log S_n−log S_{2n}`:
```
S_2(x)     = 1 + x^4/16 − x^6/24 + 7x^8/324 − 257x^10/25920 + 4187x^12/995328 − 88133x^14/52254720 + …
log S_2(x) = x^4/16 − x^6/24 + 815x^8/41472 − 379x^10/51840 + 515x^12/248832 − 269x^14/816480 + …
D_2(x)     = x^4/4 − x^6/6 + 815x^8/10368 − 379x^10/12960 + 515x^12/62208 − 269x^14/204120 + …
```
with `log S_4(x)=O(x^16)`. The degree-14 partial sum at `x=1/2` (`β=1`) is `355867859/26754416640=0.013301275217…`, within `3.42×10^-9` of the numerical value `D_2(1)=0.0133012718`.

## 6. Verification and scope

All series and identities above are checked with exact rational arithmetic by a pure-stdlib script (`86 PASS / 0 FAIL`, including corruption controls that reject a mutated single-plaquette coefficient, a sign flip, a wrong strip denominator, the naive square-block cycle exponent, and a zero-irrep class weight). No 4D SU(2) Wilson consequence is claimed: the results are exact statements about the 2D SU(2) Wilson model and a finite-group topology check.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
