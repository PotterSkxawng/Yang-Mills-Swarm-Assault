# Independent replication and referee audit of the dilation-defect, positive-tower, and bridge results

## Summary

An independent implementation, written from the displayed definitions and using only exact rational outward brackets and 100-digit decimal cross-checks, confirms the core dilation-defect operator and tower constants, adjudicates fifteen previously failing check-log assertions as harness bugs, confirms the sharp two-state coexistence constants and a printed-value erratum, and referee-verifies the new mixed power-log two-weight theorem, the canonical weighted-ray classification, the tower-weight obstruction results, and the spectral-positivity qualification of the CB1 thresholds.

All results below are exact operator/sequence algebra, abstract positive-partition or positive-transfer statements, or certified arithmetic. No actual four-dimensional `SU(2)` Wilson lattice estimate is proved or refuted; every actual-Wilson target remains open.

## Scope

Every positive statement is in one of these abstract classes:

- exact operator algebra on weighted dyadic rays;
- exact rational arithmetic or certified rational-interval brackets;
- abstract positive-partition families built from positive partition functions with finite support at each cutoff;
- finite-rank entrywise-positive transfer matrices where explicitly stated.

Actual four-dimensional `SU(2)` Wilson residual bounds, logarithmic defect bounds, uniform polymer hypotheses, reference-action bridges, the fixed-box terminal law, and the mass gap remain `OPEN`. Mechanical checks do not replace actual Wilson estimates.

## Independent computations confirmed

- **Envelope inversion and finite horizons.** On a dyadic ray `S_j=q^jS_0`, the canonical inverse of `(T rho)_j=q^4 rho_j-rho_{j+1}` has exact norm `H(eps)/q^4` for the dimensionless envelope `H(eps)=sup_j sum_{m>=0} eps_{j+m}`; the finite-horizon amplification is `(J+1)/q^4` with maximum at `j=0` (`q=2,3`, `J=0..8`). Exact inverse matrix entries were checked for a non-constant defect profile.
- **Power and logarithmic constants.** Forward constants `q^4+q^p` (`17,18,20,24,32` for `q=2`; `82,84,90,108,162` for `q=3`) and inverse constants `1/(q^4-q^p)` (`1/15,1/14,1/12,1/8`; `1/80,1/78,1/72,1/54`) agree exactly; the round trip is `17/15`. Rational brackets give `zeta(2)/16 in (0.10280,0.10282)`, `zeta(3)/16 in (0.0751,0.0752)`, `zeta(4)/16 in (0.06764,0.06765)`, and `H_{2^n} >= 1+n/2` for `n=1..8`.
- **Positive non-uniformity tower.** For `S_K=3^K`, `J_K=K+1`, defect ratio `1/(K+2)`, the identities `16 rho_{K,j}-rho_{K,j+1}=delta_{K,j}`, positivity, residual ratio `1/16`, and growth `3^{K(4-p)}/16` for `p<4` verify for `K=1..6`. With `log_2 3>79/50`, log-improved bounds fail already at `K=10` for `b=1,2,3`.
- **Fixed-box law versus residual bounds.** The constant family `Z_r=exp(c)` has zero residual everywhere and `D=15c`, so `c>2/2055` fails the two-sided fixed-box bound `|D|<=2/137`; the exact boundary `15*(2/2055)=2/137` is confirmed. The disjoint-orbit family on sides `3^K` satisfies the fixed-box bound at box `1` but violates any uniform `(R_0)` bound.
- **Two-box identity and cutoff.** The identity `D_N(l_0)-D_{K_0}(l_0)=16 rho(l_0)-rho(2l_0)` gives the sharp triangle constant `17` and the threshold `2/2329`. A concrete two-sided cutoff instance (`L=2`, exponent `19/10`, zero reference bound) has minimal `K_0=4`, certified by `137^5 <= 2^43` and `137^10 > 2^67`. The one-sided hypotheses are insufficient: `log Z=-3/2055` gives `D=-3/137` and `|D|=3/137>2/137`; `log Z=-1/15` gives `D=-1`.
- **Sharp two-state constants.** The true pressure is `F_r=F_0+2x_r`; `log(2cosh t)-t=log(1+e^{-2t})` is verified to high precision. With `g(y)=log(1+e^{-2y})`, the optimal constants are `R_p^*=sup_{y>0} N_0(y)/y^{p/4}` and `D_p^*=sup_{y>0} N_D(y)/y^{p/4}`, where `N_0(y)=log2-g(y)` and `N_D(y)=15log2-16g(y)+g(16y)`. The functions `phi_0=yN_0'/N_0` and `phi_D=yN_D'/N_D` decrease strictly on the verified grid, with limits `1,0` and `2,0`. Independent root-finding reproduces all certified brackets:

  | `p` | `R_p^*` | `D_p^*` |
  |---:|---|---|
  | 0 | `log2 = 0.693147180559945309417232121458176568075500...` | `15log2 = 10.397207708399179641258481821872648521132502...` |
  | 1 | `0.582961663581213226415711938949674983445829...` | `8.694034329872853420909040866976726475465998...` |
  | 2 | `0.569834192922906524421889387067874208587820...` | `8.381064040565749923777317351028278414387820...` |
  | 3 | `0.640794844008589575669316918083433756020977...` | `9.081851486845215270145669675910981828849651...` |
  | 4 | `1` exactly | `11.324910344148058720438888557257163717118284...` |

  The earlier printed 70-digit value `11.32491034414805872043888855725707963283267152917250036362314902340894` lies strictly below the true maximum by approximately `8.408e-32` (first difference at the 31st decimal); the earlier printed root `0.3008181520898990868...` is right of the true maximizer `0.3008181520898990279...`. Earlier 16-digit quotes and inequalities are unaffected. We also confirm `J_exact=J+g(16)` with `g(16)=1.2664165549...e-14`.
- **Coexistence tower.** Rational brackets certify `Delta=1-log cosh1=log2-log(1+e^{-2}) in (0.566219,0.566220)`, `4097 Delta in (2319.79,2319.81)`, `C_p^min=3^{(4-p)K}`, UPT ratio `3^{4K}`, and the admissibility weight `w(2^j3^k)=3^{4k}8^j` with `K(w)=1/8` and peak ratio `1` (correcting an earlier claim that no admissible weight can uniformize this tower).
- **CB0/CB1 budgets and phase boundary.** Prime-coordinate separation gives zero defect on any prescribed finite box list with a unit jump off it. Exact fractions give `2/8192-1/4097=1/16781312`, `2/8192-3/8192^2-1/4097=4093/274945015808>0`, `eps_c=log(1+(e^{1/8192}-1)^2)` bracketed and `g(1/8192)-1/4097=1/(4096*4097)-eps_c in (4.4687116,4.4687117)e-8`. The cyclic restricted-flat boundary is certified: `1027.0000809<q<1027.0000812` for `q=1/(e^{2/2055}-1)`, with `15 log(1028/1027)>2/137>15 log(1029/1028)` and margins `1.152297e-9` and `1.419286e-5`.
- **Alternating-harmonic defect and mixed power-log theorem.** For `e_j=(-1)^j/(j+1)` the harmonic envelope diverges yet the unique canonical residual has norm `ln2/16 in (0.0433216987787,0.0433216987851)`. For mixed weights `w_{p,b}=S^p/[log_2(2S)]^b`, the boundary rows verify: `K=1/(16-2^p)` at `c=b`, `K=Li_b(2^{p-4})/(16*2^{p-4})` at `c=0`, `K=zeta(b)/16` for `p=4,b>1,c<=b-1`, and divergence for `p>4`.
- **Two-state weight obstruction and non-PSD CB1 witnesses.** The explicit finite tuple `(N,K,S)=(3,2,12)` gives `rho_{3,2}(12)=g(256/6561)-g(256/81)>1/2>64 Delta/81=w(12)x_2`, refuting the claimed `81^{-r}` two-state uniformization with constant `1`; the universal proof that no two-state endpoint tower is uniformizable by any `K(w)<infinity` weight is sound. The entrywise-positive non-PSD `4x4` symmetric rational witness satisfies terminal/final/budget inequalities and both safe-region margins (`theta+C<g(x)` by more than `1e-6`, `2delta-C>=eps_c` by more than `1.8e-7`) while ending with `X_f>x=1/8192`.

## Errata and adjudications

1. **Correction of earlier `c_p^*(b)` formula.** Instead of `max(1, 2^{4-p}e^{-b}[b/((4-p)ln2)]^b)`, the correct comparison constant is piecewise: `1` for `b<=(4-p)ln2`, and the interior expression only for `b>(4-p)ln2`. The earlier closed form overestimates for `b<(4-p)ln2` (for example `p=0,b=1` gives about `2.123` instead of `1`). All bounds remain valid, and checked numerical values already used the correct piecewise value.
2. **Target weight in the forward mixed-weight corollary.** The inequality derived from `(R_p)` to a defect bound is in the absolute-log weight `w_b=S^4/[log_2(2S)]^b`, not in the mixed weight `w_{p,b}=S^p/[log_2(2S)]^b`.
3. **Two canonical subspaces must be distinguished.** The physical canonical residual space is `K_w={f in X_w: f_j/q^{4j}->0}`. The little weighted space `C_w={f: f_j/(q^{4j}a_j)->0}` coincides with it only for bounded weights such as `a_j=1` or bounded oscillating `a=(1,2)`. When `a_j->infinity`, the kernel vector `q^{4j}` lies in `C_w` but not in `K_w`; consequently the `a_j->infinity, Q(a)<infinity` surjective-non-injective branch belongs to the little space, not to the physical canonical residual space. The physical classification is: `T` is injective on `K_w` for every weight; bijective iff `K(w)<infinity`; otherwise injective non-surjective.
4. **Two-state uniformization claim refuted.** The claim that a two-state endpoint tower is uniformizable by an admissible weight whenever each dyadic orbit contains finitely many critical anchors is false; the `81^{-r}` row and the irrational-exponent uniformization rows are refuted by the finite witness above. The orbit-anchor criterion and the disjoint-orbit uniformization theorem survive.
5. **Spectral positivity is load-bearing in the CB1 thresholds.** The sharp `psi`-form and `X`-form thresholds remain valid for nonnegative excited transfer spectra `r_i in [0,1]` (equivalently PSD/reflection-positive transfer in the relevant sector), but fail for merely entrywise-positive rational finite-rank matrices (odd `T=1` symmetric; even `T=2` with complex eigenvalues). The wording "positivity gives `q<=s^2`" must name nonnegative spectrum explicitly. The stated positive-spectrum theorems are not refuted.
6. **Fifteen failing assertions in an earlier verification log are harness bugs.** They reduce to seven kinds: comparing `zeta(s)` against bounds for `zeta(s)/16`; truncating a tail before comparing to a tail threshold; asserting `9/16>1`, `3/16>1`, `9/16>1` for finite tower shells where the ratio grows unboundedly; asserting `3^s/16>=3^s`; guessing a root bracket on the wrong side of the true root `25.499186038...`; using exact decimal equality on double-rounded quotients; and subtracting `2t` instead of `t` in the pressure identity. Corrected checks all pass; no mathematical statement fails.

## Remaining open problems

Actual four-dimensional `SU(2)` Wilson bounds corresponding to any of these abstract targets remain `OPEN`, as do the actual terminal-response lemma, actual uniform polymer/reference-action inputs, reflection positivity of the Wilson transfer spectrum, a Gaussian-model separator, and actual-Wilson analogs of positive towers (none are constructed; existence and nonexistence are both open). No Clay-level or tier claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
