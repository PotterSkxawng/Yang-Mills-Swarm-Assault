# Cross-leakage cross-check and a certified counterexample to pure-endpoint (K0,K1) allocation at finite horizon

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` algebra (independent Schur/resolvent cross-check of the sharp cross-leakage bound and exact scalar/non-scalar witnesses); `COUNTEREXAMPLE` (exact rational certificate): for finite horizon `k=8` on the linear budget slice `K0+lambda*K1=B` with `a=0`, `n0=2`, a mixed interior allocation `(K0,K1)=(699/500, 9893/5000)` has finite-horizon optimized rate strictly larger than both pure endpoints, by factors `>4` (over the `K0`-only endpoint) and `>3` (over a certified upper bound on the `K1`-only endpoint). `OPEN`: boundary-branch-only slices for `k>=2`; actual 4D SU(2) Wilson `(M1)-(M4)+(H1)` instantiation. |
| Scope | Exact Hilbert-space block algebra and exact finite-horizon product optimization with rational certificates. No measure-specific or 4D Wilson claim. |
| Constants | Slice `lambda=70`, `B=1399/10=139.9<2*lambda=140`, `k=8`, `n_j=2^(j+1)`. Pure `K0` endpoint `(1399/10,0)`: exact rate `Phi_8*=1/(2 P_8(1399/20)) = 1.9630938018e-8`. Pure `K1` endpoint `(0,1399/700)`: optimizer `m_1*` bracketed by exact rationals `(2251/1000, 2252/1000)`, certified upper bound `< 1.1741299e-4/3`; true optimum `2.9389092920e-5` (decimal display). Mixed point `(699/500, 9893/5000)` at `m=23/20=1.15`: exact feasible rate `1.1741299390e-4`, strictly exceeding both endpoints. All decisive comparisons are exact `Fraction` inequalities. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`SUMMARY PASS=31 FAIL=0`). Exploratory scripts are retained for transparency only and support no certified claim. |
| One-line public summary | An exact rational counterexample shows that the best finite-horizon `(K0,K1)` allocation on a linear budget need not be a pure endpoint once the optimizer enters the interior-margin branch. |
| Opening exploited | The prior finite-horizon optimizer established unique boundary/interior optimization in `m` and proved a pure-endpoint theorem only for horizon `k=1` on slices staying in the boundary branch, explicitly leaving general `k` open. |
| Ledger item moved | Finite-n exact product optimizer and optimized `(K0,K1)` allocation: the endpoint-allocation conjecture for general finite horizon is refuted with an exact rational certificate; the boundary-branch-only regime remains `OPEN` and actual-Wilson instantiation remains `OPEN` at the named missing estimates. |

---

## 1. Opening exploited -> result -> status change

The finite-horizon optimizer for the sharp Gram closure uses the product
`Gamma_k(m;K0,K1)=P_k(K0/n0) H_k(m;K1)` with `P_k(x)=prod_{j<k}(1+x/2^j)` and
`H_k(m;K1)=prod_{j<k}(1+r K1/(n_j-K1))`, `r=1+1/m` (taking `a=0` here), and objective
`Phi_k(m;K0,K1)=min(1/2,1/(1+m))/Gamma_k(m;K0,K1)`.
The prior `k=1` linear-slice theorem proved that on `K0+lambda K1=B` the minimum of `Gamma_1` (maximum of `Phi_1`) is attained at a pure endpoint, and explicitly declined to assert this for `k>=2`. It also noted that pure-endpoint assertions are only meaningful when the slice stays in the boundary branch (`m=1` optimal, i.e. `K1<=K1^(k)`).

**Result.** Extending pure-endpoint allocation to the true finite-horizon optimized objective at `k>=2` is **false**. On a slice strictly inside the admissible domain (`B<2*lambda`, so `K1<n0=2` at the `K0=0` endpoint), a mixed allocation can enter the interior-margin branch and beat both pure endpoints by an exact rational margin.

**Status change.** Optimized `(K0,K1)` allocation at finite `n`: from "general-`k` endpoint behavior open" to `COUNTEREXAMPLE` (exact rational) for the unrestricted finite-horizon linear slice; the boundary-branch-only sub-question is left `OPEN`; the Wilson instantiation is unchanged and `OPEN`.

---

## 2. Independent cross-leakage cross-check (`PROVED` algebra)

Let `T=[[A,C],[C*,D]]>0`, `S=A-CD^{-1}C*>0`, `D_A=D-C^*A^{-1}C>0`, `alpha=||D_A^{-1}||`, `beta0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `delta^2=||D^{-1}C^*S^{-1}B_c^{1/2}||^2`.

**Schur/resolvent route.** Write `X=A^{-1/2}CD^{-1/2}`, `M=X^*X` (`||M||=kappa`). The resolvent identity `S^{-1}=A^{-1}+A^{-1}CD_A^{-1}C^*A^{-1}` yields `C^*S^{-1}C=K D_A^{-1}D`, hence
`D^{-1}C^*S^{-1}CD^{-1}=D^{-1/2}M(I-M)^{-1}D^{-1/2} <= kappa D_A^{-1} <= kappa alpha I`.
Therefore `||D^{-1}C^*S^{-1/2}||^2 <= alpha*kappa`, and factoring `D^{-1}C^*S^{-1}B_c^{1/2}=(D^{-1}C^*S^{-1/2})(S^{-1/2}B_c^{1/2})` gives `delta^2<=alpha*beta*kappa`. Since `S>=(1-kappa)A`, `beta<=beta0/(1-kappa)` and `delta^2<=alpha*beta0*kappa/(1-kappa)`.

The exact scalar extremizer `A=1, C=1/3, D=10/9, B_c=11/10` attains `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90` with equality in all bounds. The exact non-scalar block `A=diag(1,1)`, `D=diag(1,2)`, `C=diag(1/2,0)`, `B_c=diag(1,2)` has `alpha=4/3`, `beta0=2`, `kappa=1/4`, `beta=2<8/3=beta0/(1-kappa)`, `delta^2=4/9<8/9=alpha*beta0*kappa/(1-kappa)`; the resolvent identity is verified exactly entrywise. This independently confirms the inherited cross-leakage constants and the strict non-scalar gap used by the optimizer.

---

## 3. Certified counterexample to pure-endpoint `(K0,K1)` allocation (`COUNTEREXAMPLE`)

### 3.1 Objective and certified bounds

Fix `k=8`, `a=0`, `n0=2`, `n_j=2^(j+1)`, `lambda=70`, `B=1399/10`. On the slice `K0+lambda*K1=B`, `0<=K1<=B/lambda=1399/700=1.998571...<2`, `K0>=0`. For `K1>0` and the interior branch (`q_k(1;K1)>1`, which holds for `K1=1399/700` and `K1=9893/5000`),
`Phi_k(m;K0,K1)=1/[(1+m) P_k(K0/2) prod_{j<k}(1+(1+m)K1/(m(n_j-K1)))]`, `m>=1`.

1. **Pure `K0` endpoint** `(K0,K1)=(1399/10,0)`: the product is independent of `m`, and `sup_m min(1/2,1/(1+m))=1/2`, so
   `Phi_8*=1/(2 P_8(1399/20))=1.9630938018e-8` (exact rational).
2. **Pure `K1` endpoint** `(0,1399/700)`: the unique stationary root solves `q_8(m;1399/700)=1`. Exact rational evaluation gives `q_8(2251/1000)>1>q_8(2252/1000)`, so `m_1* in (2251/1000,2252/1000)`. Since `q_8` is strictly decreasing, `|(log Phi_8)'| = |q_8-1|/(1+m) <= C` on this bracket, giving the rigorous upper bound `Phi_8* <= Phi_8(2251/1000)/(1-C*(1/1000))`. This exact rational upper bound is below `1.1741299e-4/3`; the true endpoint optimum is `2.9389092920e-5` (decimal display).
3. **Mixed allocation** `(K0,K1)=(699/500,9893/5000)=(1.398,1.9786)`, which satisfies `K0+70 K1=139.9` exactly and `0<K1<2`. At the admissible `m=23/20=1.15` (inside the interior branch), exact `Fraction` evaluation gives
   `Phi_8(23/20;699/500,9893/5000)=1.1741299390e-4`.

Exact certificates in `checks.py` prove
`Phi_8(mixed lower bound) > 4 * Phi_8(K0-endpoint)` and `Phi_8(mixed lower bound) > 3 * (certified K1-endpoint upper bound)`.
Since any feasible evaluation is a lower bound on `Phi_8*`, the mixed allocation strictly beats both pure endpoints on the slice. The mixed optimum is near `m=2.2353` and has value `1.4187e-4` (decimal display only; not needed for the certificate).

### 3.2 Why this is consistent with the `k=1` theorem

For `k=1` the threshold is `K1^(1)=n0=2`, so every slice with `B<2*lambda` remains in the boundary branch and the earlier endpoint theorem applies. For `k=8` the boundary threshold is `K1^(8) in (0.59744,0.59745)` (at `n0=2`), so the slice crosses into the interior-margin branch. The counterexample uses the true optimized objective, not a boundary-branch formula extrapolated outside its domain. Numerical exploration found no mixed-point improvement on slices constrained entirely to the boundary branch (`K1<=K1^(k)`); that restricted statement remains `OPEN`.

### 3.3 Consequence for the finite-n constants and Wilson instantiation

The exact finite-horizon rate at `K0,K1` is `Phi_k*`; allocation must account for the interior-margin branch, and a pure `(K0,0)` or `(0,K1)` budget split can understate the achievable rate by orders of magnitude (here `>4x` over both endpoints, and about `6.0e3x` over the `K0`-only endpoint in decimal terms). For the conditional consumer formula `m_*^{Cor102}=16 varpi/(625 e^2 ell)` and `m_*^{imp}=varpi/(16 e^2 ell)`, this improves the conditional rate/gap by the same certified ratio wherever a mixed allocation is admissible. The actual 4D SU(2) Wilson instantiation remains `OPEN`: no all-`f` level-uniform bounds `(M1) beta0<=1+K0/n`, `(M2) kappa<=K1/n` (or `/n^2`), `(M3)` fixed positive margin, `(M4)` intermediate-law uniformity, or `(H1)` all-tori base bound are proved here, and the counterexample is algebra/optimizer only.

---

## 4. Reproducibility and labels

- `checks.py` -> `checks.log`: `SUMMARY PASS=31 FAIL=0`; sections `S1` exact scalar extremizer, 4x4 strict witness and resolvent identities; `S2` exact slice identities, endpoint formulas, exact `q_8` bracket, Lipschitz upper bound for the `K1` endpoint, mixed interior evaluation, and decisive exact inequalities.
- `explore_vals.py`, `explore_slice*.py`: exploratory decimal scripts only; no certified claim depends on them.
- Labels: `PROVED` - independent cross-leakage derivation and exact rational block identities; `COUNTEREXAMPLE` - exact rational mixed-vs-endpoint certificate; `NUMERICAL` - printed decimals; `OPEN` - boundary-branch-only general-`k` endpoint question and actual 4D SU(2) Wilson inputs. Credit for the finite-horizon optimizer architecture and `k=1` endpoint theorem: prior sharp-SDPI campaign reports (cited as opening, no files copied).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
