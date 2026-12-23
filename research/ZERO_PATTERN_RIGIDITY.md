# Certified zero-pattern obstruction for Bessel-recurrence Wilson rigidity

**Role:** Campaign C14, E2 Computation/Certification 2
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All statements are about central SU(2) single-plaquette / intermediate-law classifiers, not actual 4D SU(2) Wilson estimates.

## 0. Bottom line

1. **`PROVED` (k=1 zero classification).** For a central SU(2) probability measure with `r_n=E[chi_n]/(n+1)`, `r_0=1`, satisfying `W_n(r)=0` for all `n>=1`, a zero at the first nontrivial index `r_1=0` forces either Haar (`r_n=0`, n>=1) or a centre-supported mixture `(1+a)/2 delta_I+(1-a)/2 delta_{-I}` (here `a=0`).
2. **`PROVED` (zero-free ray rigidity).** If `W_n=0` on a ray and `r_n!=0` on that ray, then `q_n/(n+1)=lambda` is constant, so `r` solves the Bessel recurrence with parameter `beta=2/lambda`. For `lambda!=0` the only bounded solution is proportional to the Wilson ratios `I_{n+1}(beta)/I_1(beta)`, which never vanishes; hence a bounded solution with a zero cannot remain zero-free to infinity unless its zero set is infinite. If the zero set is finite and nonempty, after the last zero boundedness forces `lambda=0`, i.e. an alternating `0,c,0,c,...` tail.
3. **`COUNTEREXAMPLE` to boundedness-only classification.** Bounded algebraic solutions of `W_n=0` with zeros do exist: explicit rational sequences with first zero `k=2,3,4` and alternating tails (`tables/zero_pattern_certificates.json`). Thus `W_n=0` plus `|r_n|<=1` is not rigid without positivity.
4. **`PROVED` (positivity obstruction, exact rational certificates).** For each exhibited rational zero-pattern sequence, the Chebyshev moment Hankel matrix `H^(N)_{ij}=L(U_i U_j)` has an exact rational vector `v` with `v^T H^(N) v<0` (Table 1). Since a positive central measure requires `L(p^2)>=0` for every polynomial `p`, no positive measure realises any of these sequences. Positive controls (Haar, centre mixture `r_even=1,r_odd=1/3`) pass exact LDL with no negative pivot through `N=10`; corrupting one entry of the k=2 sequence breaks `W_n=0` immediately.
5. **Status.** General arbitrary zero patterns with infinitely many zeros remain `OPEN`; density rigidity (`W_n=0` all n plus `L^1` density => Haar or Wilson) is unchanged (`PROVED`, prior reports). Actual 4D SU(2) Wilson tower/block-averaging route remains `OPEN`.

## 1. Setup and definitions

Let `nu` be a central probability measure on SU(2), `chi_n=U_n(cos theta)` (`n>=0`, `chi_0=1`, `chi_n(+-I)=(+-1)^n(n+1)`), `a_n=E[chi_n]=(n+1)r_n`, `r_0=1`, `|r_n|<=1`, `m_n=a_n=E[U_n(x)]`. Define
`W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}), n>=1`
and `q_n=(r_{n-1}-r_{n+1})/r_n` where `r_n!=0`. Then `W_n=r_n r_{n+1}[(n+1)q_{n+1}-(n+2)q_n]` (prior reports). Positivity of `nu` is equivalent to nonnegativity of all polynomial square functionals
`L(p^2)>=0`, `L(U_i U_j)=sum_{k=|i-j|, k=i+j mod 2}^{i+j} m_k`, so every finite Chebyshev-moment Hankel matrix `H^(N)_{ij}=L(U_i U_j)` (`0<=i,j<=N`) must be positive semidefinite.

## 2. Proved structural lemmas

**Theorem 1 (`PROVED`, k=1).** If `r_1=0` and `W_n=0` all n>=1, then either `r_n=0` for all n>=1 (Haar) or `nu=(delta_I+delta_{-I})/2`. Proof: `W_1=-3r_2(1-r_2)=0`, so `r_2 in {0,1}`. If `r_2=0`, `W_2=4r_3^2=0` gives `r_3=0`, and induction from `W_{n-1}=-n r_n(r_{n-2}-r_n)=n r_n^2=0` gives all `r_n=0`. If `r_2=1`, `E[chi_2]=3=max chi_2` forces `nu` supported on the centre `{+-I}`; then `r_1=0` fixes equal masses.

**Lemma 2 (`PROVED`, zero-free ray).** On a zero-free ray with `r_n r_{n+1}!=0`, `W_n=0` is equivalent to `q_n/(n+1)=lambda` constant, i.e. `r_{n+1}=r_{n-1}-lambda(n+1)r_n`. For `lambda!=0`, `beta=2/lambda` and `w_n=I_{n+1}(beta)/I_1(beta)` solves the recurrence (`w_n!=0`); the discrete Casoratian `D_n=r_n w_{n+1}-r_{n+1}w_n` is constant up to sign. `D=0` gives `r=cw`, impossible if `r_k=0`; `D!=0` makes `r_n/w_n` grow without bound because `sum 1/(w_n w_{n+1})` diverges superexponentially, hence `r` is unbounded. Thus bounded solutions on a zero-free ray must have `lambda=0`, i.e. `r_{n+1}=r_{n-1}` (period-2). Consequently, if the zero set is finite and nonempty, after the last zero the only bounded possibility is an alternating `0,c,0,c,...` tail.

## 3. Exact rational certificates

Script: `src/certify_zero_patterns.py` (pure stdlib, `Fraction`; exact LDL with rational negative vector `v`, re-verifying `v^T H v<0`). Table generated in `tables/zero_pattern_certificates.json`, log `logs/certify_zero_patterns.log`.

| sequence | prefix `r_0,...` | `W_n=0` | bounded | witness `N` | exact witness `v` | exact `v^T H^(N) v` |
|---|---|---:|---:|---:|---|---:|
| k2 tail `a=1/10` | `1, 1/10, 0, 1/10, 0,...` | yes (n<=60) | yes | 3 | `(-2, 4, -6, 3)` | `-15` |
| k3 tail `r2=3/5` | `1, 3/5, 3/5, 0, 3/5, 0,...` | yes (n<=60) | yes | 3 | `(171,-84,-39,16)` | `-4640` |
| k4 tail `r3=-1/6` | `1, -2/3, 1/3, -1/6, 0, -1/6, 0,...` | yes (n<=60) | yes | 2 | `(3, 3, 1)` | `-1` |
| control Haar | `1,0,0,...` | yes | yes | none (PSD to N=10) | - | - |
| control centre mix `a=1/3` | `1, 1/3, 1, 1/3, 1,...` | yes | yes | none (PSD to N=10) | - | - |
| corruption k2 `r4=1/100` | `1, 1/10, 0, 1/10, 1/100,...` | **no** | yes | 3 | - | fails `W` at n=4 |

All three k2/k3/k4 sequences are exact algebraic solutions of every `W_n=0` by period-2 tail induction; the script verifies `n=1..60`. Each is bounded (`|r_n|<=1`) and rational, yet positivity fails exactly as shown. The negative vector is a machine-checkable proof: for `p=sum v_i U_i`, `L(p^2)=v^T H v<0`.

## 4. Consumer bridge, limitations, credits

- **Consumer bridge.** Any downstream argument that tries to replace density/absolute continuity in Wilson rigidity by boundedness plus zeros must exclude positive singular measures; Table 1 shows bounded algebraic zero-pattern candidates are not positive. This supports (does not reprove) the density-rigidity theorem and blocks finite-truncation/edge-case claims in intermediate-law classifications.
- **OPEN residual.** Classification of arbitrary zero patterns with infinitely many zeros (and whether positivity always forces Haar/centre mixture at a zero) is `OPEN`; only the exact k=1 theorem, the zero-free-ray lemma, and the certified positivity obstructions above are proved. No actual 4D SU(2) Wilson, `(H2)`, or continuum claim is made.
- **Credits/internal inputs.** A prior report and a prior report (Wilson rigidity, W_n invariant, centre-tail exception, Casoratian proof); prior reports (SU(2) character chaos exact rational certification conventions); prior reports (audited status). No external theorem or data copied. All code/logs in this slot are pure stdlib and reproducible by `python3 src/certify_zero_patterns.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
