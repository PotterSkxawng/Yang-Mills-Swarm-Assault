# report - R7 toron addendum: holonomy-chart erratum, higher Ritz, certified constant-mode threshold β≥0.171

**Slot:** report (Exploitation reserve, R7 toron/threshold) · **Wave:** report · **Date:** 2026-12-23
**Scope:** Reduced constant-mode / toron model of report, report, report only. **No actual 4D SU(2) Wilson theorem is proved or refuted here**: `(B°)`, `(B_tun)`, `E`, FVC, `(H1)`, `(H2)`, `P` remain `OPEN`.
**Labels:** `PROVED` (exact algebra or exact rational certificate in the stated model), `NUMERICAL`, `ERRATUM`, `OPEN`.

## 0. Summary

1. **ERRATUM (`PROVED`, bookkeeping):** the report radial extension formula \(\widetilde V_{nz}(V)=V_{nz}(\operatorname{clip}(|v_i|)/(2\pi))\) does not agree with \(V_{nz}\) on the physical commuting holonomy chart. `TORON_POTENTIAL` defines \(d=\alpha/\pi\) (period 1), so the fundamental cell is \(d\in[0,1/2]^3\), i.e. \(\alpha\in[0,\pi/2]^3\); in the constant-mode variables \(v_j=(0,0,\alpha_j)\), \(|v_j|=|\alpha_j|\le\pi/2\). The corrected minimal extension is
   \[
   \widetilde V_{nz}^{\rm corr}(V)=V_{nz}\Bigl(\tfrac{\operatorname{clip}(|v_1|,0,\pi/2)}{\pi},\tfrac{\operatorname{clip}(|v_2|,0,\pi/2)}{\pi},\tfrac{\operatorname{clip}(|v_3|,0,\pi/2)}{\pi}\Bigr).
   \]
   It is SO(3)-invariant, bounded, agrees on the physical commuting chart, has oscillation \(3.374903942=\sqrt3\pi-\Omega_{1\ell}\), and is minimal among extensions agreeing there. The main added-potential conclusion is unchanged (the corrected extension still attains the lower bound). report's \(\delta_i=\min(|v_i|,\pi-|v_i|), d_i=\delta_i/\pi\) extension is consistent on the physical cell.
2. **Higher Ritz (`NUMERICAL`, exact-moment matrices):** bases d=7 (K=47) and d=8 (K=64 = 41 even + 23 pseudoscalar odd) raise the β=1 allowance \(\log(B/\delta)\) from 4.3815 (K=34) to 4.3981 and 4.4189; \(B/\delta=81.2989\) and \(83.0059\). The numerical constant-mode threshold drops from ≈0.1714 to ≈0.1701 (d=8; \(B/\delta=0.99922\) at β=0.17, 1.09515 at β=0.175).
3. **Exact rational certificate (`PROVED` in the local-chart constant-mode model):** at β=171/1000, a=79/250, d=8 (K=64), exact rational inertia bracketing gives \(B_{64}/\delta>1.010535\) (certified sum of the first four excited states \(>1.23363854\times10^{-4}\)), hence \(H_{cl}(\beta)\) fails `(B°)` for every \(\beta\ge171/1000\). This sharpens the certified local-chart range from report's β≥0.21 to β≥0.171 (with the same compact-domain caveat at small β).
4. **Independent checks:** Ewald \(U_{1\ell}\), \(V_{nz}\) chart oscillation 3.374903942, grid/random range, exact scaling \(\lambda_j(\beta;a)=\beta^{-1/3}\lambda_j(1;a\beta^{-2/3})\), and K=15 K=34 reproduction all pass (`checks.log`, 20/20 PASS).

## 1. Holonomy coordinate check

`TORON_POTENTIAL` §0/§2: \(d:=\alpha/\pi\), period \(1\), \(d\sim-d\); \(\alpha\in[0,\pi]^3\) modulo Weyl/centre shifts; \(U_{1\ell}(d)=2\pi[Z_d(-1/2)-Z_0(-1/2)]\), \(U_{1\ell}\simeq2|\alpha|=2\pi|d|\) near the centre, maximum \(2.066494151\) at \(d=(1/2,1/2,1/2)\) (\(\alpha=(\pi/2)^3\)). report's function `Vnz(d)` and table are correct in \(d\)-coordinates; its prose \(d=\alpha/(2\pi)\), \(|\alpha_i|\le\pi\) and extension argument \(|v_i|/(2\pi)\) are off by a factor 2. At the physical corner \(|v|=\pi/2\) the printed formula gives \(d=(1/4)^3\) and \(-1.021161454\), whereas the correct corner value is \(-3.374903942\). Corrected extension in §0(1); the lower bound \(|\operatorname{osc}\tilde V|\ge3.374903942\) for any extension agreeing on the physical chart, and attainment by the corrected extension, are immediate.

## 2. Ritz and exact certificate

Model: \(\widehat H_{cl}(\beta)=-(4\beta)^{-1}\Delta_V+\beta E_2(VV^T)\); trial \(P(E_1,E_2,E_3)e^{-aE_1}\) (even) and \(\det V\,P(E_1,E_2,E_3)e^{-aE_1}\) (odd). Exact scaling \(H_{cl}(\beta)\cong\beta^{-1/3}H_{cl}(1)\) under \(V=\beta^{-1/3}U\).

| basis | K | a (β=1) | B/δ at β=1 | log allowance | B/δ at β=0.21 | log |
|---|---:|---:|---:|---:|---:|---:|
| d=6 even+odd (report) | 34 | 1 | 79.958 (cert. >79.633) | 4.3815 | 1.858 (cert. >1.8509) | 0.620 |
| d=7 even+odd (this note) | 47 | 1 | 81.2989 | 4.3981 | 1.8861 | 0.6345 |
| d=8 even+odd (this note) | 64 | 1 | 82.9819 / 83.0059 (a=0.95) | 4.4189 | 1.9152 | 0.6498 |

At β=0.171: d=8 optimum \(B/\delta=1.01799\) (a_eff=1.025). Exact rational certificate: `exact_cert418.py 8 6 79 250 171 1000 4 200` builds the exact Fraction matrices (K=64, a=79/250, β=171/1000) and brackets λ₁..λ₄ by exact inertias of \(H-tS\): **λ₁∈[9.13469864, 9.13782364], λ₂∈[11.43927920, 11.44240420], λ₃∈[12.56494260, 12.56806760], λ₄∈[13.32339363, 13.32651863]**; certified lower bound \(\sum_{j=1}^4e^{-\lambda_j}>1.23363854\times10^{-4}\), i.e. \(B_{64}/\delta>1.010535\) (\(\log>0.01048\)). By scaling, for every β≥171/1000 choose \(a(\beta)=a^*(\beta/\beta^*)^{2/3}\); then \(\lambda_j(\beta;a(\beta))=(\beta^*/\beta)^{1/3}\lambda_j(\beta^*;a^*)\le\lambda_j(\beta^*;a^*)\), so \(B_{64}(\beta;a(\beta))>δ\). Thus the local-chart constant-mode model fails `(B°)` for all β≥0.171. (Compact-domain cutoff for β∈[0.171,0.25) remains `PROOF SKETCH WITH GAPS`.)

## 3. Reproduction

`python3 checks.py > checks.log` (20 PASS / 0 FAIL, 7.4 s, pure stdlib, reads no files); `python3 scan_high.py 7 5` / `8 6` → `scan_high_d7.log`, `scan_high_d8.log`; `python3 exact_cert418.py 8 6 79 250 171 1000 4 200` → `exact_cert_d8_b171.log`. `ritz_lib.py` is a local copy of the report exact-moment engine (credit report).

## 4. Credit / scope

Reduced model and conventions: report (`TORON_QUANTUM`), report (`TORON_POTENTIAL`), report/321, report, report, report/011/012. External survey report noted no external 4D Wilson mass-gap proof; nothing external is used as an input. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, FVC, `(H1)`, `(H2)`, `P` remain `OPEN`; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
