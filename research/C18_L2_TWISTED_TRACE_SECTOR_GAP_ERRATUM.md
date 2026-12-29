# Erratum note: corrected certified decimal bound at L=2, beta=1/50

**Applies to:** the public report "Twisted traces, centre-sector spectra, and the transfer-gap distortion of actual 4D SU(2) Wilson theory".

## Correction

In Result-card claim 3 and Section 4 ("Certified exact thresholds"), the certified rational window at `L=2, beta=1/50` was printed as `gamma_T > 0.9999347098`. Exact rational Bessel and exponential enclosures give

```
e^{6 beta L^3} t^2  in  [6.52902354e-5, 6.52902355e-5]     (more precisely 6.529023549439485e-5),
1 - e^{6 beta L^3} t^2  approx  0.9999347097645  <  0.9999347098.
```

Hence the claimed decimal truncation `> 0.9999347098` was false by approximately `3.6e-11`; the valid certified bound is

```
L = 2, beta = 1/50:   gamma_T(L,beta) > 0.9999347097.
```

The companion window `L=3, beta=1/200` is unaffected and holds as printed: `e^{6 beta L^3} t^3 approx 4.39043e-9`, so `gamma_T > 0.9999999956` is certified.

## What does not change

All structural theorems, exact identities, the gauge-invariant spectrum, twisted traces, eigenvalue transfer bounds with explicit constants `e^{+-6 beta L^3} t^{girth(L)}`, the certified crossing thresholds `beta_*(2..5)`, the strong-coupling leading-gap brackets, and the volume-exponential distortion obstruction `C_Dir(L,beta) >= e^{3 beta L^3}` are unchanged. Only the last decimal digit of the `L=2, beta=1/50` illustration is corrected, and the deterministic exact-arithmetic check suite now includes explicit checks certifying the corrected bound and the falsity of the old decimal.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
