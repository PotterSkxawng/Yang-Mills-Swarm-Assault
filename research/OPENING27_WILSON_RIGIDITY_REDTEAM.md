# report - R1 Red-Team: Opening 27 (Intermediate-law classification and Wilson rigidity)

**Slot:** report (Opening 27 platoon, R1 Red-Team) · **Date:** 2026-12-23
**Read-only inputs:** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `external_research/HANDOFF.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `research/INTERMEDIATE_LAWS.md`, `research/INTERMEDIATE_KILL.md`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Headline red-team finding - `W_n=0` is NOT rigid among positive SU(2) class measures (`PROVED` theorem + explicit `COUNTEREXAMPLE`).** Every centre mixture
   \[
   \mu_p=p\,\delta_{I}+(1-p)\,\delta_{-I},\qquad 0\le p\le1,
   \]
   has normalised character ratios `r_n=p+(1-p)(-1)^n` (`r_{2k}=1`, `r_{2k+1}=2p-1`) and satisfies `W_n(r)=0` for **every** `n>=1` exactly, is positive, non-Wilson for `0<=p<1` (e.g. `p=1/2` has `r_1=0,r_2=1`), and obeys `|r_n|<=1`. Thus any unqualified statement “the Bessel recurrence `W_n=0` forces the Wilson curve” is false without an absolute-continuity/decay hypothesis.
2. **Correct rigidity theorem (`PROVED`).** If `r_n!=0` for all `n>=1`, `|r_n|<=1` (or any polynomial bound from a positive measure), `W_n(r)=0` for all `n>=1`, and `r_n→0` as `n→∞` (in particular any positive `L^1` density), then `r_n=I_{n+1}(β)/I_1(β)` for some real `β≠0` (Wilson, including signed coupling `β<0`; `β` is determined by `r_1`), or all `r_n=0` (`n>=1`, Haar; excluded by `r_n!=0`, but included as the `β=0` endpoint if zeros are allowed). With `r_n!=0` but no decay, the only further bounded solutions are the centre mixtures `r_{2k}=1,r_{2k+1}=2p-1` (non-Wilson for `p!=1`). Proof in §2.
3. **Boundedness alone is still insufficient (`PROVED` counterexample).** The sequence `r_{odd}=r`, `r_{even}=0` (`n>=2`, `r_0=1`) satisfies `W_n=0` for all `n>=1` and `|r_n|<=1`, but fails positive-definiteness: the character matrix `M_{mn}=E[χ_mχ_n]` has a negative `2x2` minor for large even index (`M_{1,2k}=(4k+2)r`). Positivity (not just `|r_n|<=1`) is essential.
4. **Finite truncation cannot isolate Wilson (`PROVED` explicit families).** For every `N>=1`, the truncated Wilson density `q_M=Σ_{n=0}^{M}(n+1)r_n(β)χ_n` with `M=N+2` is strictly positive for small `β`, satisfies `W_1=...=W_N=0`, but is non-Wilson with exact `W_{N+1}=(N+2)r_{N+1}r^{W}_{N+3}>0`. Independently, for every `|r|<1/20`, `q_r=1+2rχ_1+4rχ_3` is a strictly positive density with `r_1=r_3=r,r_2=0`, satisfying `W_1=W_2=0` and `W_3=4r^2!=0`. Adding a small `χ_L` tail leaves all `W_n` (`n<L-2`) unchanged: **no finite set of `W_n` conditions separates Wilson from non-Wilson tails; decay/absolute continuity plus the infinite recurrence does.**
5. **report rung-1 separation verified, with a factor-2 convention warning.** Under report's displayed normalisation `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)` (which is half of their general `W_n` formula evaluated at `n=1`), exact rational FPS reproduces
   `W_1(r^{(1)})=19β^8/1769472-7β^10/1769472+373β^12/424673280-155β^14/1019215872+...` (PASS). Numerically `W_1(r^{(1)})>0` at `β=0.05..100` (extended beyond report's `β<=20`; no sign change). `W_2(r^4)` first nonzero at `β^16` (`37/2348273369088>0`), `W_3` at `β^24`, `W_4` at `β^32`.
6. **Erratum R1 - `N_pos` table in report/150 is stale and the `~√β` reading is wrong.** Independent 90-digit `Decimal` checks (global `c∈[-1,1]` scans for the final thresholds) confirm the report correction: at `β=20`, `min q_36=-1.36e-11<0`, `min q_43=-2.26e-15<0`, and `min q_44=+4.02e-16>0` globally, so `N_pos(20)=44` (not 36); at `β=50`, `min q_56=-1.73e-11<0`, `min q_111=-1.54e-41<0`, and `min q_112=+1.58e-41>0` globally, so `N_pos(50)=112` (not 56). report's `N_pos(20,50)=(36,56)` and empirical `~√β` (asymptotic balance is linear `N_pos~t*β`, `t*=2.233423...`, report `PROOF SKETCH WITH GAPS` + `NUMERICAL`) are superseded; values at `β<=10` match. report/150 should not be cited for `β>=20` `N_pos`.
7. **Erratum R2 - report's 4D `β_eff` coefficients at `β^10,β^12` are stale.** They descend from report's 60-missing-area-10-support series. With the corrected `E_{c1}` of report (`A_4,A_8,A_10,A_12,A_14=1/8,1/8,21/32,77/512,89/64`), exact reversion gives
   `β_eff^{4D}=β^4/64-β^6/384+β^8/768+509β^10/552960-330419β^12/849346560+3030721β^14/11890851840+...`
   (stale `11/2211840`, `-6419/849346560`). The qualitative claim “2D and 4D `β_eff` agree through `β^6` and first differ at `β^8`” survives (`β^8: 1/3072` vs `1/768`, diff `-1/1024`); leading `χ_2,χ_3` mismatch ratios `8/27,1/27` stand.
8. **UV positivity boundary: exact odd-`N` result and even-`N` witnesses confirmed; `β_fail(32)` is criterion-dependent.** `D_N(π)=-m(2m+1)<0` for odd `N=2m-1` verified exactly for `N<=199`; even `N=2..200` all have a negative minimum (`D_2(c)=12c^2+4c-2`, exact min `-7/3` at `c=-1/6`; `min D_200=-198001.85` at `c=0.9995`, consistent with `θ≈6/N`). Fixed-`N` 0.05-resolution brackets `(1.00,1.05),(2.40,2.45),(1.85,1.90),(3.00,3.05),(4.60,4.65),(6.30,6.35),(9.80,9.85)` for `N=1,2,3,4,8,12,20` are consistent with the quoted `β_fail=(1.0445,2.4332,1.8790,3.0381,4.6284,6.3258,9.8048)`; for `N=32`, first sign crossing is `(15.05,15.10)` whereas first depth `<-1e-10` crossing is `(17.05,17.10)` (the quoted 17.0988). Both statements are true for different definitions of “failure”; a paper must state the depth tolerance.
9. **U(1)/cyclic separation confirmed, with a group-specific coefficient warning.** `VALID` for `R_1=r_0-r_2-(2/κ)r_1`: U(1) Wilson zero; U(1) Villain `-0.4898,-0.3484,-0.1467,-0.0323`; periodised cyclic `Z_3`/`Z_2` heat-kernel residuals reproduce report's table (`-0.356570/-1.848469`, `-0.611473/-1.523188`, `-0.728329/-0.964028`, `-0.397680/-0.399964`). **But the eliminated identity is group-specific:** U(1) Wilson satisfies `W_n^{U(1)}=n r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})=0` (verified to `1e-16`), not the SU(2) `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)` (which is `+0.0146..+0.1148` on U(1) Wilson). report line 21's “analogous recurrence” must mean the un-eliminated first-order recurrence, not the same `W_n` coefficients.
10. **Actual 4D SU(2) Wilson targets remain `OPEN`.** All finite/formal results above concern single-plaquette character sequences, the exact 2D character-RG toy, or exact 4D coarse marginal series. No actual 4D `(H2)_diag`, BL, or mass-gap statement is proved or refuted; external 3D/2D/twisted/large-N results (§6) do not close them.

---

## 1. Definitions and exact conventions

For a central (class-function) probability measure `μ` on SU(2), with characters `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, `d_n=n+1`, `χ_n(0)=d_n`, define
\[
r_n:=\frac{1}{n+1}\int\chi_n\,d\mu,\qquad r_0=1,\qquad |r_n|\le1 .
\]
A density `q(θ)=Σ_{n>=0}(n+1)r_nχ_n(θ)` has `∫q\,dg=1` and `∫qχ_n\,dg=(n+1)r_n`; the Wilson single-plaquette law has `r_n=I_{n+1}(β)/I_1(β)`, `β>0`, and `r_0=I_1/I_1=1`. The Bessel recurrence `I_n-I_{n+2}=(2(n+1)/β)I_{n+1}` gives
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n\quad(n\ge1).
\tag{1.1}
\]
Eliminating `2/β` between `n` and `n+1` gives report eq. (2.2):
\[
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})=0\quad(n\ge1).
\tag{1.2}
\]
**Convention warning (`PROVED`, bookkeeping):** report displays `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)=0`, which is `W_1^{gen}/2` under (1.2) (`1*r_1(...)` vs `2*r_1(...)`). Its stated rung-1 coefficients `19/1769472,...` match the **normalised displayed** `W_1`; using general (1.2) multiplies every `W_1` value by 2. Both are exact; do not mix them.

Character fusion used in positivity tests: `χ_mχ_n=Σ_{k=0}^{min(m,n)}χ_{m+n-2k}`, hence
\[
M_{mn}:=E_\mu[\chi_m\chi_n]=\sum_{k=0}^{min(m,n)}(m+n-2k+1)\,r_{m+n-2k}
\tag{1.3}
\]
must be positive semidefinite for every finite set of characters.

---

## 2. Bessel-recurrence rigidity: exact audit and repair

### 2.1 General solution of the infinite recurrence (`PROVED`)

**Lemma 1 (first-order reduction).** Let `r_n!=0` for all `n>=1` and suppose `W_n(r)=0` for all `n>=1`. Put `q_n:=(r_{n-1}-r_{n+1})/r_n`. Then
`W_n=r_n r_{n+1}[(n+1)q_{n+1}-(n+2)q_n]`, so `W_n=0` implies `(n+1)q_{n+1}=(n+2)q_n` for all `n>=1`. Hence there is a constant `c` with
\[
q_n=(n+1)c,\qquad c=\frac{q_1}{2}=\frac{1-r_2}{2r_1},\qquad
r_{n-1}-r_{n+1}=(n+1)c\,r_n\quad(n\ge1).
\tag{2.1}
\]
*Proof:* elementary algebra; verified symbolically in `audit.py` §1 for Wilson `n=1..6` through `β^39` and for centre mixtures `n=1..9`.

**Lemma 2 (`c!=0`).** Put `β=2/c` (real, nonzero). For `β>0`, the general solution of (2.1) on `n>=0` is
\[
r_n=A\,I_{n+1}(β)+B\,(-1)^n K_{n+1}(β).
\tag{2.2}
\]
For `β<0`, `I_{n+1}(β)=(-1)^{n+1}I_{n+1}(|β|)` solves (2.1), and the second solution is `B K_{n+1}(|β|)`. In both cases the second solution grows super-exponentially in `n` (`K_{n+1}(x)~0.5 Γ(n+1)(x/2)^{-(n+1)}` for fixed `x>0`), violating `|r_n|<=1` unless `B=0`. With `r_0=1`,
\[
B=0\implies r_n=\frac{I_{n+1}(β)}{I_1(β)}\quad(\text{all }n\ge0,\ \beta\in\mathbb R\setminus\{0\}).
\tag{2.3}
\]
For `β>0` this is the standard Wilson single-plaquette law with density `e^{β\cosθ}/c_0(β)`; for `β<0` it is the positive signed-coupling Wilson density `e^{-|β|\cosθ}/c_0(|β|)` (with `r_1<0`, alternating signs, still decaying as `n→∞`). `β=0` is the Haar limit `r_n=0` (`n>=1`).

**Lemma 3 (`c=0`).** If `q_n=0` for all `n>=1`, then `r_{n-1}=r_{n+1}` for all `n>=1`; with `r_0=1`,
\[
r_{2k}=1,\qquad r_{2k+1}=r_1\quad(k\ge0).
\tag{2.4}
\]
Positivity `|r_n|<=1` gives `|r_1|<=1`, and every `r_1∈[-1,1]` is realised by the positive centre mixture `μ_p=pδ_I+(1-p)δ_{-I}`, `p=(1+r_1)/2`, because `χ_n(±I)=(±1)^n(n+1)`. These are **non-Wilson for every `p∈[0,1)`** (they are singular at the centre; `r_{2k}=1` does not decay). Endpoints `p=1` (`δ_I`) and `p=0` (`δ_{-I}`) are the `β→±∞` limits of (2.3); `p∈(0,1)` are genuinely outside the Wilson curve. `p=1/2` has `r_1=0,r_2=1`.

**Theorem (Wilson rigidity, repaired; `PROVED`).** Let `μ` be a probability measure on SU(2) with ratios `r_n`. Assume `W_n(r)=0` for all `n>=1` and `r_n!=0` for all `n>=1`.
- Without a decay hypothesis, either (2.3) holds (Wilson curve, real `β!=0`) or (2.4) holds (centre mixture, `|r_1|<=1`).
- If additionally `r_n→0` as `n→∞` (true for every absolutely continuous / `L^1` density by Riemann-Lebesgue), only (2.3) with `β!=0` survives; adding the Haar solution `r_n=0` (`n>=1`) as the `β→0` endpoint gives exactly the Wilson curve `β∈R` (including Haar at `β=0`).
- The zero-pattern case (`r_1!=0` with some later `r_k=0`) is **partially classified (`OPEN` for full positive-measure classification)**: if `r_1=0`, then `|r_n|<=1` plus `W_n=0` forces either all `r_n=0` (Haar) or `r_{2k}=1,r_{2k+1}=0` (`p=1/2` centre mixture); non-positive bounded solutions with zeros exist (below), so positivity must be used.

*Proof of zero-case claim:* `r_1=0` gives `W_1=-(3/2)r_2(1-r_2)=0`; if `r_2=0`, then `W_2=3r_3^2=0`, `W_3=4r_4^2=0`, inductively all zero; if `r_2=1`, `W_2=2(1-r_4)+3r_3^2=0` with `|r_4|<=1` gives `r_4=1,r_3=0`, etc. ∎

### 2.2 Why boundedness alone fails (`PROVED` counterexample)

For any `r∈R`, `r_0=1`, `r_{odd}=r`, `r_{even}=0` (`n>=2`) satisfies `W_n=0` for every `n>=1` (check: odd `n`: `r(r-r)=0`; even `n`: `r·0 - r(r-r)` structurally zero) and `|r_n|<=1` for `|r|<=1`. But `M_{11}=1`, `M_{2k,2k}=1`, and by (1.3) `M_{1,2k}=(4k+2)r`, so the `2x2` minor of chars `χ_1,χ_{2k}` is `1-((4k+2)r)^2<0` for `k` large (`audit.py`: `r=0.1` fails at `χ_6`, det `-24/25`; `r=1/3` fails at `χ_2`, det `-3`). Hence no positive measure has these ratios. This is why §2.1 needs positivity, not merely `|r_n|<=1`.

### 2.3 Independent numeric checks (`NUMERICAL`)

- `audit.py` §1: exact `Fraction` FPS `W_n(Wilson)=0` for `n=1..6` through `β^39` (`M=41`); `r_1,r_2,r_3` series agree with standard Bessel ratios.
- `audit.py` §1: centre mixtures satisfy `W_n=0` (`n=1..9`) for `p=0,1/4,1/2,1`, all with `|r_n|<=1`; `p=1/2` is explicitly non-Wilson.
- `audit_uv.py` §D: normalised `W_1(r^{(1)})` positive at `β=0.05,0.5,1,2,5,10,20,30,50,75,100` (values e.g. `3.09e-2` at `β=10`, `1.22e-2` at `β=20`, `2.40e-4` at `β=100`, approaching `0` as `β→∞`); no sign change. `W_1/r_1^{(1)2}→19/27` as `β→0` (exact leading coefficient).
- Exact rung-1 series (`audit.py`): `W_1(r^{(1)})=19/884736 β^8-7/884736 β^10+373/212336640 β^12-155/509607936 β^14+...` in general (1.2) normalisation, i.e. exactly report's displayed coefficients after dividing by 2. `W_2(r^4)` first nonzero `β^16: 37/2348273369088>0`; `W_3` first `β^24: 61/57711166318706688000>0`; `W_4` first `β^32: 91/7977991631898012549120000000>0`. These higher-order first-nonzeros were not in report (new exact checks); signs are positive at leading order, consistent with numerical positivity near `β=0`.

---

## 3. Finite-truncation non-Wilson solutions and non-Wilson tail separation (`PROVED`)

### 3.1 Explicit low-order positive density with `W_1=W_2=0`, `W_3!=0`

For `q_r(θ)=1+2rχ_1+4rχ_3` (`r_1=r, r_2=0, r_3=r`, all other `r_n=0`):
\[
W_1=r(r-r)-\tfrac32\cdot0\cdot(1-0)=0,\qquad
W_2=2r_2(r_2-r_4)-3r_3(r_1-r_3)=0-3r(r-r)=0,\qquad
W_3=4r_3(r_3-r_5)-5r_4(r_2-r_4)=4r^2\ne0.
\]
Positivity: `2χ_1+4χ_3=32c^3-12c` with `c=\cosθ`; max absolute on `[-1,1]` is `20` (at `c=±1`), so `q_r>0` for every `|r|<1/20`. Thus even a strictly positive density satisfying the first two nontrivial Wilson recurrence constraints need not be Wilson.

### 3.2 Truncated Wilson densities satisfy `W_1=...=W_N=0` but are non-Wilson

Let `q_M(θ;β)=Σ_{n=0}^{M}(n+1)r_n(β)χ_n(θ)`, with `r_n(β)=I_{n+1}(β)/I_1(β)`, and set `M=N+2` (`N>=1`). For fixed `M`, `q_M→1` uniformly as `β→0` (finite sum of `O(β^n)` coefficients), so `q_M>0` for `β<β_pos(M)`. Since its Fourier ratios through `n=M` are the Wilson ratios, `W_n(q_M)=0` for `n=1..N` exactly. At `n=N+1`, using the Wilson identity (1.2) for `r^{W}`,
\[
W_{N+1}(q_M)=(N+2)\,r_{N+1}\,r^{W}_{N+3}>0,
\tag{3.1}
\]
because the only modified entry is `r_{N+3}=0` instead of `r^{W}_{N+3}`. Exact FPS check (`audit.py` §1):
- `N=1`: `W_1=0`, `W_2=β^6/15360+...`;
- `N=2`: `W_1=W_2=0`, `W_3=β^8/1105920+...`;
- `N=3`: `W_1=W_2=W_3=0`, `W_4=β^{10}/123863040+...`;
- `N=4`: `W_5=β^{12}/19818086400+...`; `N=5`: `W_6=β^{14}/4280706662400+...`.
Also direct `audit.py` verifies `W_{N+1}` equals `(N+2) r_{N+1} r^W_{N+3}` as FPS for `N=1..5`. This gives a positive non-Wilson solution for every finite truncation order `N`.

Moreover, given any positive density `q` (e.g. Wilson at small `β`) and any `L>N+2`, `q_ε=q+ε(1? )` - more precisely `q_ε=q+ε(L+1)χ_L` (adding a small Fourier coefficient `r_L=ε`) remains positive for `|ε|` small and leaves `r_0,...,r_{N+2}` hence `W_1,...,W_N` unchanged, while changing the tail. So **finite-order recurrence tests cannot separate Wilson from non-Wilson tails; tail decay/absolute continuity plus the infinite recurrence is the needed separator.**

---

## 4. UV positivity boundary and boundary classification audit

### 4.1 Exact odd-`N` limit and even-`N` witnesses

For fixed `N`, `r_k(β)→1` as `β→∞` (`I_{k+1}/I_1→1`), so `q_N(θ;β)→D_N(θ):=Σ_{k=0}^N(k+1)χ_k(θ)` pointwise. At `θ=π`, `χ_k(π)=(-1)^k(k+1)`, so
\[
D_N(π)=\sum_{k=0}^{N}(-1)^k(k+1)^2=-m(2m+1)<0\quad(N=2m-1\ \text{odd}).
\]
Verified exactly for `N=1..199` (`audit_uv.py` §B). For even `N=2..200`, numerical scan over `c=cosθ∈[-1,1]` finds a negative minimum for every `N`; e.g. `D_2(c)=12c^2+4c-2` has exact minimum `-7/3` at `c=-1/6`, and `min D_200=-198001.85` at `c=0.9995` (near `θ≈6/N`, consistent with the Riemann-sum asymptotic). Hence for every fixed `N>=1`, `q_N` is negative for some `θ` at sufficiently large `β` (eventually for all large `β`, since limit negative); no fixed character cutoff is positive uniformly in `β`. This part of report Theorem 4.1 is sound (`PROVED` odd; `NUMERICAL` even `N<=200`).

### 4.2 `N_pos` correction (erratum R1; `NUMERICAL` 90-digit)

High-precision `Decimal` (90 digits) computations (`audit_uv.py` §A; Bessel series positive, no cancellation):
- `β=20`: `min_c q_36=-1.36e-11` (negative, at `c=-0.993`), `min_c q_43=-2.26e-15` (at `c=-1`), `min_c q_44=+4.02e-16` globally (at `c=-0.995537`). Hence `q_36` is already negative - `36` cannot be `N_pos` - and report's `N_pos(20)=44` is confirmed (q_43 is the last negative).
- `β=50`: `min_c q_56=-1.73e-11` at `c=-0.996976`; `min_c q_111=-1.54e-41` at `c=-1`; `min_c q_112=+1.58e-41` globally at `c=-0.999283`. So `q_56` is negative - `56` cannot be `N_pos` - and `N_pos(50)=112` is confirmed (q_111 is the last negative).
- Spot checks recover `N_pos(2)=2` (`q_2=+0.1312`, `q_1=-0.7325`), `N_pos(3)=4` (`q_4=+3.72e-3`, `q_3=-0.4050`), `N_pos(5)=10` (`q_10=+7.30e-4`, `q_9=-3.29e-3`), consistent with report's table `(1,2,4,10,16,22,44,112,224)` at `β=(1,2,3,5,8,10,20,50,100)`. Global scans for the final thresholds are in `logs/scan_N.log` and `logs/full_positivity.log`.

Consequently report §4.2 `N_pos(20,50)=(36,56)` and its reading `N_pos~√β` are stale/incorrect; report §1.5's `N_pos=36` at `β=20` is also stale. Corrected statement: `N_pos→t*β` with `t*=2.2334230637...` (report labels the analytic balance `PROOF SKETCH WITH GAPS`, numerically verified; our exact `Decimal` checks only confirm finite `β` values, not the asymptotic theorem). Note `q_36(20)` is negative at depth `-1.36e-11` (deeper than the `-1e-10` tolerance cutoff that caused the original stale table only slightly; it is inside the tolerance window at 1.36e-11), while the `-2.26e-15` value quoted in report's text for `q_36` is actually the value of `q_43` (report's own table gives `min q_{N_pos-1}=-2.26e-15`; our `q_43=-2.26e-15` matches the table). Both `q_36` and `q_43` are strictly negative, so the stale `36` is decisively excluded. Our `q_56=-1.73e-11` agrees in order with report's text `-1.66e-11`; `q_112=+1.58e-41` agrees with its `+1.59e-41`.

### 4.3 Fixed-`N` thresholds `β_fail(N)` and the `N=32` criterion issue

Float scans (`audit_uv.py` §C, `NUMERICAL`, bracket resolution 0.05) find first sign-crossing brackets:
`N=1:(1.00,1.05)`, `N=2:(2.40,2.45)`, `N=3:(1.85,1.90)`, `N=4:(3.00,3.05)`, `N=8:(4.60,4.65)`, `N=12:(6.30,6.35)`, `N=20:(9.80,9.85)`, all consistent with earlier working reports values `1.0445,2.4332,1.8790,3.0381,4.6284,6.3258,9.8048`. For `N=32`:
- first sign crossing bracket `(15.05,15.10)` (consistent with report's near-15.1 note);
- first crossing below depth `-1e-10` bracket `(17.05,17.10)` (consistent with earlier working reports's `17.09884`).
The minimum is a shallow near-tangent dip; “`β_fail(32)`” is convention-dependent. Any public table must state the tolerance/depth criterion (and ideally certify with interval/Decimal arithmetic at the root). This does not affect the structural theorem (every fixed `N` eventually fails).

---

## 5. Non-Wilson tail separation in the exact 4D coarse marginal (exact series audit)

`audit.py` §2 uses exact `Fraction` series to high order (`M=25`), with Bessel ratios from the positive series `I_ν`; `t=2r_1=I_2/I_1*2=β/2+...`, and `β_eff=t^{-1}(E)` is obtained by formal reversion (verified `t(t^{-1}(y))=y` through `y^24`).

- **2D character-RG matching** `r_1(β_eff)=r_1(β)^4`, i.e. `t(β_eff)=t^4/8`:
  \[
  \beta_{\rm eff}^{2D}=\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{\beta^8}{3072}
  -\frac{79\beta^{10}}{2211840}+\frac{3211\beta^{12}}{849346560}
  -\frac{5081\beta^{14}}{11890851840}+\frac{157739\beta^{16}}{2853804441600}+\cdots
  \]
  matches report's quoted coefficients exactly through `β^12` (new through `β^16`).
- **4D exact coarse single-plaquette activity** from earlier working reports `E_{c1}=t^4/8+t^8/8+(21/32)t^10+(77/512)t^12+(89/64)t^14`:
  \[
  E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
  +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
  +\frac{1515833\beta^{14}}{11890851840}+O(\beta^{16}),
  \]
  reproduced exactly from the quoted `t` amplitudes (`PROVED` series algebra conditional on those quoted amplitudes; independent supports enumeration not repeated here).
- Matching `t(β_eff)=E_{c1}` gives corrected
  \[
  \beta_{\rm eff}^{4D}=\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{\beta^8}{768}
  +\frac{509\beta^{10}}{552960}-\frac{330419\beta^{12}}{849346560}
  +\frac{3030721\beta^{14}}{11890851840}+\cdots
  \]
  The `β^10,β^12` entries correct report's stale `11/2211840`, `-6419/849346560` (which came from report before the 60 missing area-10 supports were restored). `β^4,β^6,β^8` are unchanged.
- First difference `β_eff^{2D}-β_eff^{4D}` is `-β^8/1024` (`1/3072` vs `1/768`), confirming report's qualitative “agree through `β^6`, differ at `β^8`” statement. Higher differences: `β^10:-47/49152`, `β^12:3707/9437184`, `β^14:-72281/283115520`.
- Leading Wilson-matching mismatches: `E[χ_2]^{exact}/E[χ_2]^{Wilson}=8/27` at `β^8` and `E[χ_3]^{exact}/E[χ_3]^{Wilson}=1/27` at `β^12` (report; unaffected by the area-10 correction). report's `χ_2` mismatch `19β^8/884736` is `3` times the 2D `Δ_2` coefficient `19/2654208`; consistent with our 2D `β_eff` and rung-1 `W_1` coefficients (`19/884736` general normalisation).
- **Consequence for tail separation:** the one-step 4D coarse law is not a Wilson single-plaquette law at `β^8` in `χ_2` (and `β^12` in `χ_3`), regardless of how `β_eff` is matched to `χ_1`; this mismatch is the non-Wilson tail. A finite Wilson reference cannot absorb it; a non-Wilson coarse class/reference must carry it explicitly. Actual 4D `(H2)_diag` for the resulting tower remains `OPEN`.

---

## 6. External comparisons (quoted hypotheses only; credit report survey)

report (`the working archive`, snapshot 2026-12-23 04:20Z) verified the following metadata/statements; all mathematical results below are author-reported/unrefereed (`CLAIMED` in report) and none supplies a 4D SU(2) Wilson rigidity or intermediate-law theorem:

- **A. Francescato, 3D SU(2) Wilson, all couplings**, Hexagon `2612.00919v3` (Dec 9 2026) + `2612.03348v2` (Dec 17 2026), CC-BY-4.0, AI-generated/unrefereed: claimed 3D SU(2) computer-certificate-assisted transfer gap uniform in volume, unique periodic limit in dyadic windows, area law for `0<β<=1.80`, explicitly conditional on arithmetic/implementation certificate hypotheses; uses directional purity bootstrap. **3D, not 4D**; does not address 4D `W_n` rigidity, positivity boundary classification, or 4D weak-coupling H2. Cited as external method/calibration only.
- **T. Misumi**, arXiv:2612.00849 (Dec 1 2026): SU(2) Wilson on `R^2×T^2` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0→0`; constructs vacuum, clustering, area-law upper bound, gap→`ω_0`, glueball bound state. **Not `R^4`**; does not supply 4D intermediate-law positivity/rigidity.
- **H. Shen**, arXiv:2611.39042 (Nov 28 2026): anisotropic lattice Yang-Mills, semi-strong couplings (3D+ with arbitrary `β_12`, small `β_13,β_23`), uniqueness; not crossover/weak-coupling 4D; no single-plaquette `W_n` classification.
- **R. Nissim**, arXiv:2510.22788 (Oct 26 2025): `U(N)` lattice gauge in 't Hooft regime, mass gap, unique infinite-volume limit, large-`N` via `U(1)×SU(N)` random environment. **Not 4D SU(2)** single-plaquette Wilson rigidity; does not provide finite-`N` 4D weak-coupling H2.
- **J. Piazza & H. Shen**, arXiv:2610.35286 (Oct 26 2026): volume-uniform log-Sobolev inequality for 2D `SU(N)` Wilson at all `β` via two-scale disintegration. **2D**, not 4D; positive frontier/method analogy only, does not establish 4D intermediate-law H2 or character-recurrence rigidity.
- report conclusion stands: **no external 4D weak-coupling estimate closes `E`, `(H1)`, `(H2)`, or `P`; all remain `OPEN`.** All external claims should be cited with their exact locators/licenses as in report; `rStation`, `arhancanli`, Hexagon/rStation AI preprints, etc. are `CLAIMED`/unrefereed and not inputs here.

---

## 7. Red-team status / erratum ledger

| # | Claim / source | Red-team verdict | Label |
|---|---|---|---|
| E0 | “`W_n=0` for all n forces the Wilson curve” (implicit reading of Opening 27 / report §2) | **False for positive class measures:** centre mixtures `pδ_I+(1-p)δ_{-I}` satisfy all `W_n=0`, positive, non-Wilson for `p<1`. Repaired theorem needs `r_n→0`/absolute continuity (plus nonzero or Haar handling). | `COUNTEREXAMPLE` + `PROVED` theorem (§2.1) |
| E1 | report §4.2/report: `N_pos(20,50)=(36,56)`, `N_pos~√β` | Stale/wrong; high-precision `Decimal`: `N_pos(20)=44`, `N_pos(50)=112`; linear `t*β` asymptotics (report). Values at `β<=10` valid. | `NUMERICAL` erratum (§4.2) |
| E2 | report §2.2: 4D `β_eff` `β^10=11/2211840`, `β^12=-6419/849346560` | Stale (report missing area-10 supports). Corrected `509/552960`, `-330419/849346560`; first difference at `β^8` survives. | `PROVED` exact series on quoted amplitudes (§5) |
| E3 | report eq (2.2) vs displayed `W_1` | Normalisation factor 2 between general `W_n` (`n=1`) and displayed `W_1`; quoted rung-1 coefficients match displayed normalised `W_1`. | `PROVED` bookkeeping (§1) |
| E4 | report §2.1/2.3 “U(1) Wilson satisfies analogous recurrence” | `R_1` yes; eliminated identity has group-specific coefficients: U(1) uses `(n,n+1)`, SU(2) `(n+1,n+2)`. SU(2) `W_1` is nonzero on U(1) Wilson. | `PROVED` (§3/§4; `audit_uv.py` §D) |
| E5 | earlier working reports `β_fail(32)=17.09884` vs report note `~15.1` | Both true under different thresholds: sign crossing `(15.05,15.10)` vs depth `<-1e-10` `(17.05,17.10)`. Must state criterion; other `N` brackets agree. | `NUMERICAL` (§4.3) |
| E6 | Finite `W_n=0` tests as Wilson discriminator | Positive non-Wilson densities satisfy `W_1=W_2=0`; truncated Wilson `q_M` satisfies `W_1..W_N=0` with `W_{N+1}=(N+2)r_{N+1}r^W_{N+3}>0`; tails can be perturbed freely. Infinite recurrence + decay/absolute continuity needed. | `PROVED` (§3) |
| E7 | report rung-1 `W_1` coefficients, `W_1>0` for `β<=20` | Verified exactly to `β^14` and numerically extended to `β=100`; `W_2..W_4` first nonzeros `β^16,β^24,β^32` positive. | `PROVED` exact FPS + `NUMERICAL` (§2.3) |
| E8 | Odd/even `D_N` negativity; fixed-`N` positivity fails | Odd exact `D_N(π)=-m(2m+1)`; even negative min found for `2<=N<=200`; structural conclusion stands. | `PROVED` odd + `NUMERICAL` even (§4.1) |
| E9 | Actual 4D SU(2) intermediate-law `(H2)`, BL, gap | No proof/refutation here; all remain **OPEN**; external results do not close. | `OPEN` |

---

## 8. Files, reproduction, limitations

All files in `[redacted]/yang-mills/the working archive`:

| File | Content |
|---|---|
| `audit.py` | Pure stdlib exact `Fraction` FPS checks: Bessel ratios to `β^39`, Wilson `W_n=0` `n<=6`, rung-1 `W_1` coefficients and `W_2..W_4` first nonzeros, centre-mixture and exotic bounded counterexamples, PSD failure, finite-truncation family `q_r` and truncated Wilson `q_{N+2}`, exact reversion `β_eff^{2D}`, corrected `β_eff^{4D}`, `E_{c1}` series. |
| `audit_uv.py` | Pure stdlib float/Decimal checks: high-precision `N_pos(20,50)` and small-`β` spot checks, Dirichlet `D_N` odd/even, fixed-`N` `β_fail` brackets incl. `N=32` sign vs depth thresholds, U(1)/cyclic residuals, group-specific eliminated identities, rung-1 `W_1` to `β=100`. |
| `scan_N.py` | 90-digit `Decimal` all-`N` near-endpoint scan at `β=20,50`; logs `logs/scan_N.log`. |
| `check_full.py` | 90-digit global `c∈[-1,1]` positivity confirmation for `q_43,q_44` at `β=20` and `q_111,q_112` at `β=50`; log `logs/full_positivity.log`. |
| `logs/audit.log`, `logs/audit.stdout` | Deterministic exact-script output (`audit.py`). |
| `logs/audit_numeric.log`, `logs/audit_uv.stdout` | Deterministic numeric-script output (`audit_uv.py`). |
| `REPORT.md` | This report. |

**Reproduce from `[redacted]/yang-mills/the working archive`:**
```sh
python3 audit.py        # ~1 s; writes logs/audit.log
python3 audit_uv.py     # ~10-30 s; writes logs/audit_numeric.log
python3 scan_N.py       # ~1-2 min; writes logs/scan_N.log
python3 check_full.py   # ~1-2 min; writes logs/full_positivity.log
```

**Public submission status:** submitted through `the release process/submit_public.py --wave report --slot report` to the private integrator inbox (see delivery note at end of session); `the public repository` untouched; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
