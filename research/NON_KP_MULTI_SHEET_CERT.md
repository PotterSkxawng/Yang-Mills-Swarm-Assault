# report - E3 Certification: exact n=11 multi-sheet repair, corrected 0.5398 certificate, and a sharp degree-6 obstruction for per-plaquette allocation

**Slot:** report · **Campaign C07 (non-KP polymer positivity beyond the local ceiling)** · **Role E3 Computation/Certification**
**Labels (strict):** `PROVED` = exact finite/rational arithmetic or proved algebra here; `PROVED-CONDITIONAL` = conditional on the same named v4 tree/sheet identities and finite-support input as report/37-096; `COUNTEREXAMPLE/ERRATUM`; `OPEN` for actual 4D SU(2) Wilson. No actual-Wilson mass-gap or continuum claim.

---

## 0. Verdict

1. **Certified erratum/adjudication (`PROVED` exact counting; `COUNTEREXAMPLE` to report T₁₁).** report replaced the n=11 missing-support contribution by `T₁₁ = 576 u¹² q_eff¹¹ Ψ²⁰ = 3.110×10⁻⁸` using report Lemma 1 *per sheet component*. This omits the multiplicity of admissible monodromy×link-pairing structures on each support. Independently from the component profile `(5,5,1)` and link degrees `(16×deg2, 4×deg3)`, each of the 150 through-link n=11 supports has **32** structures at F=12 and **131072** per doubled-5-block variant at F=16 (through-link totals `4800` and `39,321,600`, confirming report). Hence the valid universal bound is report's `4x¹²·4800+4x¹⁶·39,321,600`, e.g. `4.65×10⁻⁶` at β=0.539 and `4.67×10⁻⁶` at 0.5398; it **exceeds** report's 0.5398 margin `6.47×10⁻⁷`, so report's 0.5398 proof as printed is invalid.
2. **New sharper structure-summed n=11 bound repairs 0.5398 (`PROVED` arithmetic; overall `PROVED-CONDITIONAL` on v4 identities + amended (FC≤16)).** Applying the transferable multi-sheet weight lemma `Σ_{π,μ} w₀(K) ≤ 4∏_p ρ(k_p)∏_ℓ C_{m_ℓ}` (report §4; `ρ(k)=(k+1)(I_{k+1}/I₁)(2k−1)!!/(k!2^k)`, `C_m=binom(2m,m)/(m+1)`) sums pairings/monodromies exactly instead of multiplying by structure counts. For n=11: `∏ρρ` is `ρ(2)u¹⁰` (F=12) and `ρ(2)⁵u⁶` (F=16), with Catalan factors `2⁴` and `2¹²`; with markers `Q=q_eff¹¹Ψ²⁰`,
   `T₁₁^* = 150·64 ρ(2)u¹⁰ Q + 150·2·16384 ρ(2)⁵u⁶ Q`
   (`T₁₂^*=3.930×10⁻⁷`, `T₁₆^*=2.061×10⁻⁸` at β=0.5398 F_s=149/10000 q_s=1001/1000). Exact `Fraction` Bessel enclosures give:
   - β=539/1000, F_s=61/4000, q_s=1001/1000: `total_hi+T₁₁^* = 0.0148206456 + 4.1149e-7`, margin **`4.2894×10⁻⁴` PASS**;
   - β=2699/5000=0.5398, F_s=149/10000, q_s=1001/1000: margin **`2.3373×10⁻⁷` PASS** (repaired; report universal bound gives `−4.02×10⁻⁶` FAIL there);
   - β=27/50=0.540, F_s=7/500, q_s=2001/2000: margin **`1.2838×10⁻⁵` PASS** (beats report's `8.786×10⁻⁶`); β=0.5399 fails.
   This is a genuine corrected frontier: **β_W=0.5398** (and a wider 0.540 margin), still conditional and far below 0.600203/crossover 2.2.
3. **Exact obstruction to the report per-plaquette B(k) repair at degree-6 links (`PROVED` rational arithmetic; `OPEN` gap).** Adding the sharper Euler factor `2^{V−E}≤2^{2−F_K}≤2^{2−n}` (since `F_K=Σ cyc(μ_p)≥n`, `χ≤2`) halves each per-plaquette factor. At the β=0.539 certificate parameters (`x_lo=0.140278874473…`, `Ψ=1.010271…`), the uniform allocation `C_{m_ℓ}≤∏_{p∋ℓ}B(k_p)` closes **all link-degree≤4 multi-sheet/mixed patches**: rational `B(1)=119/100, B(2)=194/100` satisfy local constraints (`B1⁴=2.005≥C₂=2`, `B2⁴=14.165≥C₄=14`, mixed `(2,1,1)`, `(2,2,1,1)` checked) and per-face branches are `0.7033<1` (k=1) and `0.4990<1` (k=2). At a degree-6 link the tuple `(1,1,1,1,1,1)` forces `B(1)⁶≥C₃=5`, so even with sharp `B(1)=5^{1/6}` the k=1 branch at β=0.539 is `2.5·x_lo·C₃^{2/3}Ψ⁻² ≈ 1.0047>1` (rational `B1=131/100` exact value `1.011909>1`, plain no-marker `1.032803>1`), while the k=2 degree-6 branch is only `0.900469<1`. Thus the per-plaquette allocation repair fails **specifically** on single-sheet `k=1` degree-6 links by ~0.5-1.2%; fixing it needs a degree-aware support count or separate degree-6 treatment, not a sharper local Catalan/weight bound. This is a sharp local obstruction for that repair class, not a no-go for all entropy methods.
4. **Scope:** report's all-order multi-sheet tail and the 0.600203 first-strip endpoint remain `OPEN`; actual 4D SU(2) Wilson mass gap/continuum remains `OPEN` (Clay unsolved).

---

## 1. Exact n=11 structure counts and audit of report

For a closed n=11 support profile (`20` links: `16` degree-2, `4` degree-3; degree-2 components `(5,5,1)`), admissible sheet assignments with `F≤16` are `k=(1,1,2)` at F=12 and `k=(2,1,1),(1,2,1)` at F=16:
- **F=12** (`(1,1,2)` singleton doubled): `∏ k! = 2! =2`; four degree-3 links have labels `(2,1,1)` giving `2` matchings each (`2⁴=16`); degree-2 links give `1`; total structures/support `2·16=32`. With 150 support rootings through a fixed link: `4800`.
- **F=16** (one 5-block doubled): `∏ k! = (2!)⁵=32`; 8 degree-2 links in the doubled block have `(2,2)` matchings `2` each (`2⁸=256`); four degree-3 links have `(2,1,1)` matchings `2` each (`2⁴=16`); pairings `4096`; total structures per support per variant `32·4096=131072`; two variants ×150 supports gives `39,321,600`.

report `src/n11_contrib.py` implements exactly these counts and reports `4800, 39,321,600`, giving the universal Lemma-1 bound `4x^F` per component `=4x¹²·4800+4x¹⁶·39,321,600`. report `src/certify.py` instead hard-codes `R_n11=576 u¹² q_eff¹¹ Ψ²⁰` (`576` rootings×4, no structure count), undercounting the F=12 sector by `4800/576=8.33×` and ignoring the F=16 sector entirely; its `0.5398` proof with margin `6.47×10⁻⁷` fails once a valid n=11 count is inserted.

Our exact structure-summed bound `T₁₁^*` (`src/audit_n11.py`, `logs/n11_audit.log`, `tables/n11_audit.json`) avoids both errors: it sums all pairings/monodromies exactly through the transferable weight lemma and uses the actual `n=11, |L|=20` markers `Q=q_eff¹¹Ψ²⁰` (not `x^F`). All Bessel enclosures are positive-term rational series with geometric tails (`M=70`), and every pass/fail is exact `Fraction`. Results: as in §0.2. The `4` in `4∏ρ∏C` bounds `2^{V−E}≤4`; using the sharper `2^{2−n}` would shrink `T₁₁^*` further, so our numbers are conservative.

## 2. Per-plaquette allocation: what closes and where it stops

report §4 proposed `C_{m_ℓ}≤∏_{p∋ℓ}B(k_p)` with support exploration `≤6·5^{n−1}` and condition `5x·sup_k(ρ(k)/u)B(k)^4<1`. Two corrections from this audit:
1. `2^{V−E}≤2^{2−n}` gives an extra factor `1/2` per plaquette (halving branch factors), and for a link of degree `d` the marker `Ψ^{|L|}` saves `Ψ^{-(d−2)/2}` relative to `Ψ^{2n}`.
2. Solving the link inequalities `C_{m}≤∏B(k_i)` for `d≤4` (`m=½Σk_i`) gives rational `B(1)=119/100` (`B₁⁴>2=C₂`) and `B(2)=194/100` (`B₂⁴>14=C₄`); mixed tuples `(2,1,1)` (`C₂=2≤B₂B₁²=2.69`), `(2,2,1,1)` (`C₃=5≤B₂²B₁²=5.32`), `(2,2)`, `(1⁴)` all hold. Exact `Fraction` branches at β=539/1000, F_s=61/4000, q_s=1001/1000 are `0.7033` (k=1) and `0.4990` (k=2), both `<1`. Thus the degree≤4 sector is rigorously closed by this method with room.
3. At `d=6`, the all-ones tuple forces `B(1)⁶≥C₃=5`; the sharp minimum `B(1)=5^{1/6}` gives k=1 branch `≈1.0047>1` even after the exact `Ψ⁻²` marker saving. The exact rational certificate with `B1=131/100` gives `1.032803` (plain) and `1.011909` (marker-corrected); with `B2=226/100`, k=2 gives `0.900469<1`. So the sole obstruction is k=1 at degree-6 links, by 0.5-1.2%. (`src/audit_branch.py`, `logs/branch_audit.log`, `tables/branch_audit.json`.)

## 3. Files, reproduction, and limits

- `the working archive` → `logs/n11_audit.log`, `tables/n11_audit.json` (exact n=11 structure-summed bound and 0.539/0.5398/0.5399/0.540 certificate status; ~90 s).
- `the working archive` → `logs/branch_audit.log`, `tables/branch_audit.json` (exact per-plaquette branch audit at β=0.539; ~10 s).
- `the working archive`, `src/scan_n11.py` (diagnostic tail/allocation exploration; not load-bearing).

**Exact statement of remaining conditionality:** the 0.539/0.5398/0.540 certificates inherit report/37-096's `(FC≤16)` finite-support completeness (with the n=11 correction included) and quoted v4 tree/sheet identities, and use the universal/first-order hybrid profile; they do not prove the all-order multi-sheet count outside the sectors closed here or reach 0.600203. No actual Wilson theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
