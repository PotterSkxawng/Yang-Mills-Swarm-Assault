# Dilation defect: envelope-diagonal incompatibility, diagonal `K(w)` erratum, and exact finite-horizon testbeds

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (abstract dyadic-ray operator algebra): the envelope constant `H(ε)/q^4` is the **cross-weight** inverse norm `K(q^{4j}, q^{4j}ε_j)` (equivalently `‖T_q^{-1}:X_{q^{4j}ε_j}→X_{q^{4j}}‖`); finite-horizon version `H_J(ε)/q^4` is exact.
  2. `PROVED` (abstract dyadic-ray operator algebra) + `COUNTEREXAMPLE`/`ERRATUM`: for every positive sequence `ε`, the diagonal weight `w_j=q^{4j}/ε_j` satisfies
     `H(ε)<∞ ⇒ K(w)=∞` and `K(w)<∞ ⇒ H(ε)=∞`.
     Hence the two finiteness sets are disjoint and the seed envelope report's final-paragraph identification `K(w)=H(ε)/q^4` with `w_j=q^{4j}/ε_j` is false for every positive sequence. Pure power envelopes numerically hide the error (two different weights give the same power constant); log and factorial envelopes expose it.
  3. `PROVED`/certified exact computation: 309/309 exact `Fraction` checks of finite-horizon matrices `T_J`, diagonal/cross weighted row-sum norms, power/log constants, harmonic/ζ brackets, the positive non-uniformity tower and tower-collapse factor, and a finite-group flat-layer sanity check.
  4. Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log defect bounds `b>1`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, mass gap: **`OPEN`**. No actual-Wilson claim is made.
- **Scope:** exact one-ray operator algebra for `(T_q f)_j=q^4 f_j−f_{j+1}` on weighted sup spaces, finite Dirichlet horizons, abstract positive-partition towers, and a constrained finite-group flat-layer toy. Not local 4D Wilson measures; no toy-to-Wilson transfer claimed.
- **Constants:** `q^4=16` (and `81` for `q=3`); `1/(q^4−q^p)` = `1/15,1/14,1/12,1/8` (q=2) and `1/80,1/78,1/72,1/54` (q=3); forward `16+2^p`; `ζ(b)/q^4`; `(J+1)/q^4`; tower `H=1`, residual ratio `1/16`; collapse `1/(1−3^{-4})=81/80`; `2/137`, `17/15`, `1/16781312`, `4093/274945015808`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (all in this slot directory; stdlib only, deterministic, reads no files).
- **One-line public summary:** The dilation-defect envelope bound is a cross-weight inverse theorem, not the diagonal `K(w)` criterion with `w_j=q^{4j}/ε_j`; the two finite-sum criteria are provably disjoint, with exact finite-horizon and tower certificates.
- **Opening exploited:** seed envelope-inversion theorem `H(ε)/q^4` and its claimed diagonal `K(w)` identification, combined with the weighted-ray `K(w)`, cross-weight `K(w,w')`, and four-way classification seeds.
- **Ledger item moved:** `C15-L3` (defect envelope / weighted-ray classification / inverse-weight `K(w)` / tower dichotomy): operator/testbed core `PROVED`; seed diagonal-`K(w)` identification `COUNTEREXAMPLE`/`ERRATUM`; actual-Wilson instantiation remains `OPEN`.

---

## 0. Verdict at a glance

1. **Envelope = cross-weight inverse norm (`PROVED`).** On a dyadic ray `S_j=q^jS_0`, for positive `ε=(ε_j)` put
   `H(ε):=sup_{j≥0}Σ_{m≥0}ε_{j+m}` and `w_res,j=q^{4j}`, `w_def,j=q^{4j}ε_j`. Then
   \[
   K(w_{\rm res},w_{\rm def})
   =\sup_{j\ge0}\frac1{w_{{\rm res},j}}\sum_{m\ge0}q^{-4(m+1)}w_{{\rm def},j+m}
   =\frac{H(\varepsilon)}{q^4}.
   \tag{0.1}
   \]
   Thus `T_q^{-1}:X_{w_def}→X_{w_res}` is bounded iff `H(ε)<∞`, with exact norm `H(ε)/q^4`. On a finite horizon `J`, `H_J(ε):=max_{0≤j≤J}Σ_{m=0}^{J-j}ε_{j+m}` and the exact norm of `T_J^{-1}` from `X_{w_def}` to `X_{w_res}` is `H_J(ε)/q^4`.
2. **Envelope and diagonal `K(w)` are disjoint (`PROVED`; `COUNTEREXAMPLE` to the seed identification).** Let `w^{[\varepsilon]}_j:=q^{4j}/ε_j` (`a_j=1/ε_j`). Then
   \[
   K(w^{[\varepsilon]})=q^{-4}\sup_{j\ge0}\varepsilon_j\sum_{m\ge0}\frac1{\varepsilon_{j+m}}.
   \tag{0.2}
   \]
   For every positive `ε`:
   - `H(ε)<∞` ⇒ `Σ_m ε_m<∞` ⇒ `ε_m→0` ⇒ `Σ_m 1/ε_m=∞` ⇒ `K(w^{[\varepsilon]})=∞`;
   - `K(w^{[\varepsilon]})<∞` ⇒ `K_0=(q^{-4}ε_0)Σ_m ε_m^{-1}<∞` ⇒ `ε_m^{-1}→0` ⇒ `ε_m→∞` ⇒ `H(ε)=∞`.
   Hence `{H(ε)<∞}` and `{K(w^{[\varepsilon]})<∞}` are **disjoint**. The seed sentence “writing `w_j=q^{4j}/ε_j` … the same sum gives `K(w)`” cannot hold for any positive `ε`.
3. **Power coincidence versus log/factorial refutation (`PROVED`; exact checks).** For power envelopes `ε_j=q^{-(4-p)j}` (`p<4`), `H(ε)/q^4=1/(q^4−q^p)` equals the cross-weight norm `K(q^{4j},q^{4j}ε)=K(q^{4j},q^{pj})`, and **also** equals the diagonal norm of the decaying power weight `q^{pj}`. But the erratum weight `q^{4j}/ε_j=q^{(8-p)j}` has `a_j=q^{(4-p)j}` growing and diagonal `K_J=(1/q^4)Σ_{m=0}^J q^{(4-p)m}→∞`. For log envelopes `ε_j=(j+1)^{-b}`, `b>1`, `H(ε)/q^4=ζ(b)/q^4` is finite while the erratum diagonal `K_J` at `j=0` is `q^{-4}Σ_{m=0}^J(m+1)^b→∞` (e.g. q=2, b=2, J=8 gives `285/16=17.8125 > ζ(2)/16<0.103`). For `ε_j=1/(j+1)!`, `H(ε)<2` while erratum `K_J>1` and diverges; for `ε_j=(j+1)!`, `H(ε)=∞` while diagonal `K(w^{[ε]})≤(e−1)/16<1/8` is finite. All are exact finite-`J` rational certificates.
4. **Finite-horizon testbed (`PROVED` exact computation).** `T_J` is upper bidiagonal with exact inverse `(T_J^{-1})_{j,l}=q^{-4(l-j+1)}` for `l≥j`, verified by exact matrix multiplication for `q=2, J=0..10` and `q=3, J=0..6`. Exact weighted norms, the resonant finite-window amplification `(J+1)/q^4`, the positive non-uniformity tower identities (`16ρ_j−ρ_{j+1}=δ_j`, `H(ε^{(K)})=1`, residual ratio `1/16` for `K=1..6`), and the sharp collapse factor `81/80` all pass exact `Fraction` checks.
5. **Scope audit.** No seed result or testbed below is an actual 4D SU(2) Wilson proof. The finite-group flat-layer check (`C_n`, counts `n^{L^4−1}M`, defect `15 log(M/n)` independent of `L`) is a constrained finite-group toy only; it is not a Wilson Gibbs measure. All actual-Wilson targets remain `OPEN`.

---

## 1. Definitions and the corrected envelope identity

Fix an integer `q≥2` (the block-doubling case is `q=2`). On the ray `S_j=q^jS_0` (`j≥0`) write `f_j=f(S_j)` and `(T_qf)_j=q^4f_j−f_{j+1}`. For a positive weight `w_j=q^{4j}a_j`, set
```
X_w = { f : ‖f‖_w := sup_j |f_j|/w_j < ∞ },
K(w) = sup_{j≥0} w_j^{-1} Σ_{m≥0} q^{-4(m+1)} w_{j+m}
     = q^{-4} sup_{j≥0} a_j^{-1} Σ_{m≥0} a_{j+m},
K(w_res,w_def) = sup_j w_{res,j}^{-1} Σ_{m≥0} q^{-4(m+1)} w_{def,j+m}.
```
These are the inherited diagonal and cross-weight inverse constants. The envelope constant of the seed envelope theorem is
`H(ε)=sup_{j≥0}Σ_{m≥0}ε_{j+m}` for a positive defect-envelope sequence `ε`.

**Proposition 1 (`PROVED`, cross-weight envelope theorem).** With `w_res,j=q^{4j}` and `w_def,j=q^{4j}ε_j`,
```
K(w_res,w_def) = q^{-4} sup_j Σ_{m≥0} ε_{j+m} = H(ε)/q^4.             (1.1)
```
In particular `T_q^{-1}:X_{w_def}→X_{w_res}` is bounded iff `H(ε)<∞`, with exact operator norm `H(ε)/q^4`; the norm is attained by `g=w_def`. On the Dirichlet horizon `J`,
```
K_J(w_res,w_def) = q^{-4} max_{0≤j≤J} Σ_{m=0}^{J-j} ε_{j+m} = H_J(ε)/q^4.   (1.2)
```
*Proof.* Substitute `w_res,j=q^{4j}` and `w_def,j=q^{4j}ε_j`:
`w_res,j^{-1}q^{-4(m+1)}w_def,j+m = q^{-4j}q^{-4(m+1)}q^{4(j+m)}ε_{j+m} = q^{-4}ε_{j+m}`.
Sum and take the supremum. For the finite horizon use the exact inverse entries `(T_J^{-1})_{j,j+m}=q^{-4(m+1)}` (`0≤m≤J−j`), whose row sum is the displayed finite sum, with equality attained at `g=w_def`. ∎

Thus the envelope theorem is the special case of the two-weight theorem with residual exponent `p=4` (`w_res=S^4`) and defect weight `w_def=S^4ε`; it is not the diagonal theorem on `X_w` with `w=S^4/ε`. On power data the two different weights happen to yield the same constant; this is a numerical coincidence, not an identity of operators (Proposition 2).

---

## 2. Envelope-diagonal incompatibility theorem and erratum

The seed envelope report concludes §2 with: “writing `w_j=q^{4j}/ε_j` (and `a_j=w_j/q^{4j}`) the same sum gives `K(w)=q^{-4}sup_j a_j^{-1}Σ_{m≥0}a_{j+m}`, `T_q` bijective on `X(w)` iff `K(w)<∞`.” With `a_j=1/ε_j`, that formula is `q^{-4}sup_j ε_jΣ_m 1/ε_{j+m}`, not `H(ε)/q^4`.

**Theorem 2 (`PROVED`, envelope-diagonal incompatibility; `COUNTEREXAMPLE`/`ERRATUM` to the seed sentence).** Let `ε_j∈(0,∞)` for all `j≥0`, `H(ε)=sup_j Σ_{m≥0}ε_{j+m}`, and `w^{[ε]}_j:=q^{4j}/ε_j`. Then:
1. `H(ε)<∞ ⇒ K(w^{[ε]})=∞`;
2. `K(w^{[ε]})<∞ ⇒ H(ε)=∞`;
3. consequently the finite sets `{ε>0 : H(ε)<∞}` and `{ε>0 : K(w^{[ε]})<∞}` are disjoint; in particular no positive `ε` satisfies `K(w^{[ε]})=H(ε)/q^4<∞`.

*Proof.* For (1), `H(ε)<∞` gives `Σ_{m≥0}ε_m≤H(ε)<∞`, so `ε_m→0` and `1/ε_m→∞`. The `j=0` row of `K(w^{[ε]})` is `K_0=q^{-4}ε_0Σ_{m≥0}1/ε_m=∞`; hence the supremum `K(w^{[ε]})` is `∞`. For (2), if `K(w^{[ε]})<∞` then its `j=0` row is finite:
`K_0=q^{-4}ε_0Σ_{m≥0}1/ε_m<∞`, so `Σ_m 1/ε_m<∞`, hence `1/ε_m→0` and `ε_m→∞`. Then `Σ_{m≥0}ε_m=∞` (indeed `ε_m` is eventually `≥1`), so `H(ε)=∞`. ∎

**Remark 2.1 (why power weights hid the error).** For `ε_j=q^{-(4-p)j}` (`0≤p<4`), two distinct weights have the same diagonal constant:
- decaying power `w_j=q^{pj}=q^{4j}ε_j` gives `K_J(w)=(1/q^4)Σ_{m=0}^J q^{(p-4)m}→1/(q^4−q^p)`;
- the cross norm `K_J(q^{4j},q^{pj})=H_J(ε)/q^4` has the same row sums, so both equal `1/(q^4−q^p)` at the limit.
But the weight written in the seed sentence is `w_j=q^{4j}/ε_j=q^{8j}·q^{−pj}=q^{(8-p)j}`, i.e. `a_j=q^{(4-p)j}` **growing**, whose diagonal `K_J` is `(1/q^4)Σ_{m=0}^J q^{(4-p)m}`, already `>1/(q^4−q^p)` at `J=1` and tending to `∞`. For power weights the two formulas agree only after pairing `ε` with the decaying side, never with `q^{4j}/ε_j`.

**Remark 2.2 (log and factorial witnesses).**
- `ε_j=(j+1)^{-b}`, `b>1`: `H(ε)=ζ(b)<∞`, `H/q^4=ζ(b)/q^4`; the erratum weight has `a_j=(j+1)^b`, and at `j=0`, `K_J=q^{-4}Σ_{m=0}^J(m+1)^b→∞` (exact rational check `q=2,b=2,J=8: 285/16=17.8125` versus `ζ(2)/16<0.103`).
- `ε_j=1/(j+1)!`: `H(ε)<2`, while erratum `K_J(0)=q^{-4}Σ_{m=0}^J(m+1)!>1` for `J≥5` and diverges.
- `ε_j=(j+1)!`: `H(ε)=∞` (terms grow), while the diagonal weight `w^{[ε]}_j=q^{4j}/(j+1)!` has `a_j=1/(j+1)!` decaying and `K(w^{[ε]})≤(q^{-4})Σ_{m≥0}1/(m+1)!<(e−1)/16<1/8` for `q=2`; finite `J=8` exact checks confirm `K_J<1/8`. This realizes the opposite disjointness direction.

**What survives.** The seed envelope theorem `|ρ_j|≤(C/q^4)H(ε)S_j^4`, its finite-horizon amplification `(J+1)/q^4`, the log threshold `b>1` with exact `ζ(b)/q^4`, the tower dichotomy, and the separate four-way classification of diagonal `T_q` on `X_w` (`K(w)<∞` iff bijective) are all correct and are *different* statements. The erratum changes only the claimed identification of `H(ε)` with diagonal `K(w)` for `w_j=q^{4j}/ε_j`. Consumers must use cross-weight (1.1) or the correct decaying weight when a diagonal theorem is intended.

---

## 3. Exact finite-horizon testbed (`checks.py`, 309 PASS / 0 FAIL)

Run from the slot directory:
```
python3 checks.py > checks.log
tail -1 checks.log      # SUMMARY: PASS=309 FAIL=0
```
All arithmetic is exact `Fraction`/integer; no floats, no file reads, no randomness.

### S0 - finite horizon matrices
For `T_J` of size `(J+1)×(J+1)` (diagonal `q^4`, superdiagonal `−1`, Dirichlet `f_{J+1}=0`), exact inverse `(T_J^{-1})_{j,l}=q^{-4(l-j+1)}` (`l≥j`). Exact `T_J·T_J^{-1}=T_J^{-1}·T_J=I` checked for `q=2, J=0..10` and `q=3, J=0..6`. A generic weighted row-sum identity confirms the matrix norm equals `q^{-4}max_i a_res_i^{-1}Σ_{m=0}^{J-i}a_def_{i+m}`.

### S1-S2 - envelope versus diagonal witnesses
- `K_J(q^{4j},q^{4j}ε)=H_J(ε)/q^4` exact for generic positive `ε` (`q=2,3`, `J=0,1,4,8`), and for power/log/factorial families.
- Power coincidence `K_J(q^{pj})=K_J(q^{4j},q^{4j}ε)` exact (explains why power tests alone did not reveal the erratum); erratum diagonal `K_J(q^{4j}/ε_j)` exceeds `1/(q^4−q^p)` at `J=1` for all `p=0..3, q=2,3` and grows.
- Log witnesses `q=2,3, J=8, b=2,3,4`: erratum diagonal exceeds the rational upper bound on `ζ(b)/q^4`.
- Factorial witnesses both directions: decaying factorial gives `H_J<2` and erratum diagonal `>1`; growing factorial gives `H_J>100` and diagonal `K_J<1/8`.

### S3 - constants, amplification, ζ/harmonic
- Exact constants `H(ε)/q^4=1/(q^4−q^p)` and forward `16+2^p` analogue; tables `1/15,1/14,1/12,1/8` (q=2) and `1/80,1/78,1/72,1/54` (q=3).
- Exact finite-horizon resonance `K_J(w=q^{4j})=(J+1)/q^4` for every `J` checked (q=2 up to 10, q=3 up to 6), attained at `j=0`; this certifies the `(J+1)/q^4` amplification and the one-log loss mechanism on finite boxes.
- Exact rational ζ brackets `S_30≤ζ(b)≤S_30+1/((b−1)30^{b−1})` for `b=2,3,4`; `ζ(2)` bracket contains `1.6449`; exact harmonic `H_{2^n}≥1+n/2` for `n=0..8` and `H_256>6` (`b=1` divergence witness).

### S4 - positive tower and tower-collapse certificates
For `K=1..6`, the positive non-uniformity tower (`J_K=K+1`, `S_K=3^K`, `ε^{(K)}=1/(J_K+1)`, `δ_j=ε^{(K)}S_{K,j}^4`, `ρ_j=S_{K,j}^4(J_K−j+1)/(16(J_K+1))`) passes exact checks:
- `16ρ_j−ρ_{j+1}=δ_j` for every `0≤j≤J_K` with `ρ_{J_K+1}=0`;
- defect ratio `δ_j/S_{K,j}^4=1/(K+2)` everywhere, tending to `0` in `K`;
- envelope norm `H(ε^{(K)})=1` for every `K`; residual ratio `max_jρ_j/S_{K,j}^4=1/16`, attained at `j=0`;
- violation ratios grow along `K` for `p=0..3` (`3^{K(4−p)}/16`) and for log lower bounds `(1+K)^b/16`, `b=1,2,3`.
Tower-collapse factor for `L=3,γ=4`: exact geometric partial sums satisfy `1≤A≤81/80` for `K=1..4`, `N=K+1..K+7`, and approach the sharp `81/80` within `10^{-6}`.

### S5 - finite-group flat-layer toy (scope marker)
For `C_n` (`n=2,3,5`, `L=2,3`), canonical flat-layer counts `n^{L^4−1}M` obey `16(L^4−1)−((2L)^4−1)=−15`, so the dilation defect is `15 log(M/n)` independent of `L`; `M=n` gives exact zero defect. This is a constrained finite-group partition-function toy; it verifies counting algebra only and is **not** a 4D Wilson measure or a Wilson instantiation.

### S6 - inherited arithmetic
Exact identities rechecked: `1/4096−1/4097=1/16781312`; `1/4096−3/8192^2−1/4097=4093/274945015808`; `2/2055=2/(15·137)`; products `17/15, 9/7, 5/3, 3`; q=3 inverse table; `2/137<1/50`.

---

## 4. Scope and toy-to-Wilson audit

| Item | True scope | Toy-to-Wilson status |
|---|---|---|
| Envelope-to-cross-weight identity (Prop. 1) | arbitrary positive weights on one dyadic ray | pure operator algebra; applies to any consumer with `D=Tρ`; no Wilson input |
| Envelope-diagonal incompatibility (Thm 2) | arbitrary positive `ε` on `ℕ` | pure ray/sequence algebra; no Wilson input |
| Finite-horizon `T_J` matrices | Dirichlet truncations on `j=0..J` | finite-box shadow of ray operator; no 4D lattice or Wilson measure |
| Positive non-uniformity tower | abstract positive-partition family on disjoint rays `2^j3^K`, `F=0` | **toy/abstract**; refutes pointwise-vanishing arguments in the abstract class, not actual Wilson |
| Coexistence/power/log constants | conditional/abstract positive class | constants transfer to any consumer satisfying hypotheses; `(R_p),(UPT),E` actual Wilson remain `OPEN` |
| Finite-group `C_n` flat-layer check | constrained finite-group pure-link/flat toy | **toy**; not local 4D Wilson, no Wilson curve or thermodynamic limit claimed |

No seed report here claims an actual Wilson theorem; the only mathematical overclaim found is the internal diagonal-`K(w)` identification refuted above. Consumers must not cite Prop. 2's positive tower as a Wilson counterexample or cite the finite-horizon checks as a Wilson estimate.

---

## 5. Ledger status change and minimal next inputs

- **Before:** `C15-L3` (defect envelope / weighted-ray classification / inverse-weight `K(w)` / tower dichotomy) `OPEN` at launch; seed envelope theorem and K identification inherited without a finite-horizon/cross-check audit.
- **After:** operator/testbed core `PROVED` (cross-weight envelope identity; finite-horizon exact norms; power/log/factorial and tower certificates); seed diagonal-`K(w)` identification `COUNTEREXAMPLE`/`ERRATUM` (Theorem 2, finite-`J` witnesses); diagonal four-way classification and tower dichotomy seeds remain valid and are distinguished from the envelope theorem. **Actual-Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and mass gap remain `OPEN`.** Consumer action: replace any diagonal `K(S^4/ε)<∞` reading of the envelope theorem by cross-weight `K(S^4,S^4ε)<∞`; for diagonal applications use `w=S^4ε` (decaying side) or the four-way classification of `w`.
- **Missing actual-Wilson input:** none supplied; an actual Wilson defect estimate with `H(ε)<∞` (equivalently cross-weight `K(S^4,S^4ε)<∞`) or diagonal `K(w)<∞` remains the open analytic target.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
