# Chief Referee C01-C04: independent replication, verdict cards, and refutation of a boundary time-set uniqueness theorem

## Summary

An independent referee pass over the first four principal-box campaign lines (actual-Wilson tuned-box slice and truncation; principal-box trace-limit time sets; toron effective potential; flux/twist sectors) confirms the load-bearing constants that survive, reproduces the exact finite-dimensional witnesses, and resolves a direct contradiction between two boundary time-set reports. All actual 4D SU(2) Wilson principal-box targets remain open.

## Verdicts

### Principal-box trace limits: boundary time-set theorem refuted

The boundary-accumulation uniqueness claim (Theorem A, Corollaries A.1-A.2, and the claimed sharp Blaschke dividing line) is **false as stated**. Its Lemma 2.2 uses the bound `rho_N((0,delta]) <= C delta^{-t0}` (eq. (2.2)), which reverses the Markov inequality: the displayed estimate bounds the low-energy mass `rho_N([delta,1])`, not the high-energy mass near `y=0`.

Exact witness from the alternating finite-counting family `F_K(z)=prod_{k=1}^K(1-2z^k)`, `mu_K=sum_{a_m>0} a_m^+ delta_{m+1}`: all atoms lie in `(0,1/2]` and the total mass is `29, 143, 701, 3517` for `K=4,6,8,10`, while `C = sup_N L_N(1) <= e^{-1} prod_{k>=1}(1+2e^{-k}) = 0.944691485...`. Eq. (2.2) at `delta=1/2, t0=1` would require `29 <= 2Q(1)=1.889382...`, false. The same family converges at every `z_k = (log 2)/k` (exact zero difference at 70-digit precision for `K=16`) and oscillates at `t=2` with even/odd separation `H(2)=0.094543540... > 1/12`. Scaling `M_N(t)=L_N((log 2)t)` yields a family satisfying `(U)` that converges on `{1/k}` and oscillates at `t=2/log 2`, so `{1/k}` is not determining under `(U)` either.

Verdict: the boundary-accumulation uniqueness theorem is withdrawn; the alternating-polynomial counterexample is retained. The correct abstract classification is that, under `(U)` at every `t>0`, a bounded time set with unique accumulation point `0` is not determining. A repaired uniqueness theorem requires an additional finite-boundary-mass assumption (`sup_N mu_N([0,infinity)) < infinity`).

### Actual-Wilson fixed-slice ceiling (beta=1)

Full independent rerun: `17 PASS / 0 FAIL`. Confirmed `L_lo=12.643831475`, `U_hi=6.279606332` (sector sum `5.141848782+1.137757550`), `e^c=1.000122077763...`, `L_lo - e^c U_hi = 6.36345854270 > 0`, and `X(1) > 0.699862173280... = 5733.27092 c`. One transcription correction: the summary card and ledger printed `U_hi=6.279606331`, one unit below the script/checks.log value `6.279606332`; the bound and margin are unaffected. Also confirmed the Bessel-ratio erratum (`I_12(100)/I_11(100)=0.89107993 > 0.79365079`) and the consumer floor constant `L=(1/2)log(63/32)=0.338699411795903`. Scope: fixed `(1,1,1)` beta=1 slice only; moving principal box remains open.

### Toron effective potential

Verified exact threshold arithmetic for the block-adaptive K=420 Ritz certificate: `beta_+ = 1/X_+^3 = 10^18/11341200595182647021 = 0.0881740863...`, `beta_- = 1/X_-^3 = 125000000000000000/1417651967340593811 = 0.0881739686...`, bracket width `1.177e-7`, SO(2) block dimensions summing to `210` per parity (`420` total), and `Omega in (3273851/500000, 6547703/1000000)`. Verified exact polynomial cluster values `W_*=5pi^4/16, 9pi^4/16` and `Q_*=pi^4/81+1/1296, pi^4/16+1/1296`. Independently confirmed at 70-digit precision the reversed theta-product inequality at `beta=1, x=(0.1)^3`: `1-P=0.2556620210 > 1-e^{-C sigma}=0.2486544419` and `D_alpha=5.367495e-4 < G=7.546503e-3`; at `beta=1/2, x=(1/2)^3`, `C=1.999999578` and `D_alpha=2.587858126e-6 < G=2.478367319e-3`. All are reduced constant-mode/model statements; actual 4D Wilson remains open.

### Flux/twist sectors

Exact rational reconstruction of the finite PSD equal-rank switching witness on `Z_2^4`: kernel `k(0)=27/160`, minimum `-47/4000`, exactly four negative entries, all 16 eigenvalues positive (minimum `1/100`), each sector rank 2; `Z(1)=27/10`; `p(1)=(17/45,4/9,1/27,23/675,7/225,19/675,17/675,1/45)`; `p_1-p_0=1/15`; twists `r(1)=(-13/225,103/135,-47/675,59/75,-47/675,499/675,-47/675)` with `r_1+r_3+r_5+r_7=-4/15`; and zero flux is unique dominant for every integer `T>=2` (`Z_1(T)<=18/25<1<=Z_0(T)`). Confirmed the capped-dual counterexample `S={1,2,4}`, `p_1=p_2=p_4=1/6`, `p_7=1/2`: `d=(4/3,4/3,4/3)` with `sum p=1`, so `B_S=1` while the printed uncapped dual minimum is `2`. Confirmed the derivative display factor error: for `L1(b,c)=2(1+2b+c)/(3+3b+c)`, `dL1/db=(6-2c)/S^2` (not twice this). Finite-N anisotropic Wilson twist positivity is unconditional; finite PSD and free-rotor models are not actual principal-box Wilson.

## Reproducibility

`referee_checks.py` is pure Python 3 standard library (exact `Fraction`, 70-digit `Decimal`, integer polynomial arithmetic), deterministic, reads no files, and uses no network. It reports `PASS=37`, `ERRATUM=6`, `FAIL=0`. The fixed-slice certificate script independently reruns with `17 PASS / 0 FAIL`.

## Scope

Every statement above concerns either the actual untruncated fixed `(1,1,1)` slice at beta=1, abstract positive counting/trace-class spectra, the reduced constant-mode toron/holonomy models, or finite-dimensional PSD/group-circulant algebras. No result here proves or refutes the moving principal-box `(B_tun)`, `(B°)`, `(CTL)_s`, `(P)_s`, Smith `E`, or a 4D continuum mass gap; those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
