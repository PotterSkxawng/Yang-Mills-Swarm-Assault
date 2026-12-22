#!/usr/bin/env python3
"""earlier report independent checks: exact Fractions mirror the Lean certificates.

Pure Python 3 stdlib. Reads only local W36Counterexamples.lean / compile log.
Ends with 'ALL earlier report CHECKS PASSED'.
"""
from fractions import Fraction as F
import os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
LEAN = os.path.join(HERE, 'W36Counterexamples.lean')
LOG = os.path.join(HERE, 'lean_compile.log')

def check(cond, msg):
    if not cond:
        raise AssertionError(msg)
    print('PASS', msg)

def q(s): return F(s)

# ---------------------------------------------------------------------------
print('== 0. Lean hygiene / axiom audit ==')
src = open(LEAN, encoding='utf-8').read()
# strip /- ... -/ block comments and -- line comments
no_block = re.sub(r'/-.*?-/', '', src, flags=re.S)
code = '\n'.join(line.split('--', 1)[0] for line in no_block.split('\n'))
for banned in ['sorry', 'admit', 'axiom ', 'native_decide', 'implemented_by', 'extern ']:
    check(banned not in code, f'no code token {banned!r}')
thms = re.findall(r'^theorem\s+(\w+)', code, flags=re.M)
check(len(thms) == 22, f'22 Lean theorems found ({len(thms)})')
check(len(re.findall(r'^#print axioms', code, flags=re.M)) == 22,
      '22 #print axioms commands')
check(code.count('by decide') == 22, 'all theorems proved by kernel decide')
lh = open(LOG, encoding='utf-8').read()
ok_lines = re.findall(r"^'[\w.]+' does not depend on any axioms$", lh, flags=re.M)
check(len(ok_lines) == 22, f'compile log: all 22 theorems axiom-free ({len(ok_lines)})')
check('depends on axioms' not in lh and 'error' not in lh,
      'compile log has no error and no axioms')
check('Shoal' in src and '319ecd5274241200b27bb5b143a59133fd670ea6' in src
      and 'Alp' in src, 'attribution header present')

# ---------------------------------------------------------------------------
print('\n== 1. Endpoint-interpolation 2x2 family ==')
for x, a0, c0 in [(F(1, 4), F(4, 3), F(2, 3)), (F(9, 16), F(16, 7), F(12, 7))]:
    check(a0 == 1 / (1 - x), f'x={x}: a0 = 1/(1-x)')
    check(a0 - c0 * c0 / a0 == 1, f'x={x}: endpoint constants = 1')
    CB = 1 + x / (2 - 1)
    check(CB == 1 + x, f'x={x}: C_B(2) = 1+x = {CB}')
    det = (a0 - F(1, 2)) * (a0 - 1 / CB) - c0 * c0
    check(det == 0, f'x={x}: Gram determinant zero at C_A=2, C_B={CB}')

# ---------------------------------------------------------------------------
print('\n== 2. Sharp normalized 2x2 operator counterexample ==')
A, C, D, b = F(3, 10), F(1, 5), F(4, 5), F(1, 4)
T = [[A, C], [C, D]]; IT = [[1 - A, -C], [-C, 1 - D]]
det = lambda m: m[0][0] * m[1][1] - m[0][1] * m[1][0]
check(det(T) == F(1, 5) and T[0][0] + T[1][1] == F(11, 10), 'T > 0')
check(det(IT) == F(1, 10) and IT[0][0] + IT[1][1] == F(9, 10), 'I - T > 0')
alpha = 1 / (D - C * C / A)
S0 = A - C * C / D
beta = b / S0
delta2 = b * C * C / (A * D - C * C) ** 2
check((alpha, beta, delta2) == (F(3, 2), F(1), F(1, 4)), 'alpha=3/2, beta=1, delta^2=1/4')
Sa2 = A - C * C / (D - F(1, 2))
CBmin = b / Sa2
check(CBmin == F(3, 2), 'C_B^min(C_A=2)=3/2')
check(beta + delta2 / (2 - alpha) == F(3, 2), 'scalar Gram equality 3/2')
check(F(3, 2) ** 10 > 50 and F(3, 2) ** 10 == F(59049, 1024), '(3/2)^10 > 50')

# ---------------------------------------------------------------------------
print('\n== 3. RP Gaussian constant-sector H2 obstruction ==')
rho = F(1, 16)
gf = rho * rho / (3 - 2 * rho); gc = rho * rho / (2 - rho)
check((gf, gc) == (F(1, 736), F(1, 496)), 'gamma_f=1/736, gamma_c=1/496')
Ar, Dr = (rho + gf) / 2, (5 * rho + gf) / 6
C2r = (rho - gf) ** 2 / 12; Er = (rho + gc) / 2
check((Ar, Dr, C2r, Er) == (F(47, 1472), F(77, 1472), F(675, 1472 ** 2), F(1, 31)),
      'A=47/1472, D=77/1472, C^2=675/1472^2, E=1/31')
CAmin = 1 / (Dr - C2r / Ar); CBinf = Er / (Ar - C2r / Dr)
check(CAmin == F(47, 2), 'C_A^min = 47/2')
check(CBinf == F(77, 62) and CBinf - 1 == F(15, 62), 'C_B^min(inf) = 77/62 = 1+15/62')
check(Dr - 1 / CAmin == C2r / Ar, 'threshold identity D - 2/47 = C^2/A')
for CA in (25, 50, 100, 1000):
    ek = (Ar - 1 / CBinf * Er) * (Dr - 1 / CA) - C2r
    # equivalent determinant (A - E/CB)*(D - 1/CA) - C2 < 0
    check(ek < 0, f'C_A={CA}: strict failure determinant at C_B=77/62 ({ek})')
front25 = Er / (Ar - C2r / (Dr - 1 / 25))
check(front25 > CBinf, f'frontier C_A=25 = {front25} > 77/62')
check(CBinf ** 10 > 8, '(77/62)^10 > 8')

# ---------------------------------------------------------------------------
print('\n== 4. 4x4 strict-gap certificate: full exact Fraction derivation ==')
T4 = [
 [F(23,40), F(3,20), F(1,10), F(-3,40)],
 [F(3,20), F(27,40), F(-1,8), F(3,40)],
 [F(1,10), F(-1,8), F(29,40), F(-1,10)],
 [F(-3,40), F(3,40), F(-1,10), F(7,10)],
]
def inv(M):
    n = len(M); A = [[M[i][j] for j in range(n)] + [F(int(i == j)) for j in range(n)] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0)
        A[c], A[p] = A[p], A[c]
        ip = F(1) / A[c][c]
        A[c] = [x * ip for x in A[c]]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c]
                A[r] = [A[r][j] - f * A[c][j] for j in range(2 * n)]
    return [row[n:] for row in A]
def mm(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def sub(A, B): return [[A[i][j] - B[i][j] for j in range(len(A))] for i in range(len(A))]
def scale(A, s): return [[x * s for x in row] for row in A]
def det(M):
    n = len(M)
    if n == 1: return M[0][0]
    return sum(((-1) ** j) * M[0][j] * det([[M[i][k] for k in range(n) if k != j] for i in range(1, n)]) for j in range(n))
def pd_sylvester(M):
    return all(det([[M[i][j] for j in range(k)] for i in range(k)]) > 0 for k in range(1, len(M) + 1))
I4 = [[F(int(i == j)) for j in range(4)] for i in range(4)]
check(T4[0][0] == F(23,40) and T4[3][3] == F(7,10), 'T4 loaded')
check(pd_sylvester(T4), 'T4 > 0 (all 4 Sylvester minors)')
check(pd_sylvester(sub(I4, T4)), 'I - T4 > 0 (all 4 Sylvester minors)')
T4_40 = [[int(x * 40) for x in row] for row in T4]
check(T4_40 == [[23,6,4,-3],[6,27,-5,3],[4,-5,29,-4],[-3,3,-4,28]], '40*T matches Lean T entries')
I40mT = [[int((F(int(i==j)) - T4[i][j]) * 40) for j in range(4)] for i in range(4)]
check(I40mT == [[17,-6,-4,3],[-6,13,5,-3],[-4,5,11,4],[3,-3,4,12]], '40*(I-T) matches Lean entries')
A2 = [r[:2] for r in T4[:2]]; C2 = [r[2:] for r in T4[:2]]; D2 = [r[2:] for r in T4[2:]]
Bc = [[F(3,5), F(0)], [F(0), F(7,10)]]
def schur(a):
    Da = sub(D2, scale([[F(1), F(0)], [F(0), F(1)]], a))
    C2t = [[C2[j][i] for j in range(2)] for i in range(2)]
    return sub(A2, mm(mm(C2, inv(Da)), C2t))
S0 = schur(F(0)); Sa = schur(F(1, 2))
check(pd_sylvester(S0), 'S0 > 0')
M0 = sub(Sa, scale(Bc, F(1, 2)))
check(M0[0][0] > 0 and det(M0) > 0, 'S_a - B_c/2 > 0 at a=1/2 (so C_B^min <= 2)')
check(M0 == [[F(503,2240), F(67,320)], [F(67,320), F(81,320)]], 'exact PSD matrix matches Lean')
Ti = inv(T4)
check(all(all(sum(T4[i][k] * Ti[k][j] for k in range(4)) == F(int(i == j)) for j in range(4)) for i in range(4)), 'T4 * inverse = I')
Vscaled = [[int(Ti[i][j] * 421219) for j in range(4)] for i in range(4)]
check(abs(Vscaled[0][0]) == 826040 and Vscaled[3][3] == 628720, 'inverse entries match Lean')
Pff = [row[2:] for row in Ti]
alpha_U = max(sum(abs(x) for x in row) for row in Pff)
check(alpha_U == F(693240, 421219) and alpha_U < 2, f'alpha_U = {alpha_U} < 2')
w = [F(1), F(-1)]
vq = lambda M: sum(w[i] * M[i][j] * w[j] for i in range(2) for j in range(2))
Di = inv(D2); S0i = inv(S0); Bci = inv(Bc)
Mdelta = mm(mm(mm(S0i, mm(C2, mm(Di, Di))), [[C2[j][i] for j in range(2)] for i in range(2)]), S0i)
delta_L = vq(Mdelta) / vq(Bci)
beta_L = vq(Bc) / vq(S0)
check(beta_L == F(5174, 3421), f'beta_L = {beta_L}')
check(delta_L == F(453682205760, 2306530797493), f'delta_L = {delta_L}')
gram_L = beta_L + delta_L / (2 - alpha_U)
check(gram_L == F(412794956616986, 199636223159659) and gram_L > 2,
      f'gram_L = {gram_L} > 2')
print('  (alpha_U, beta_L, delta_L, gram_L) =',
      tuple(str(z) for z in (alpha_U, beta_L, delta_L, gram_L)))

# ---------------------------------------------------------------------------
print('\n== 5. BL / X_avg Gaussian limits ==')
qq = F(1, 16)
check(qq * qq * (1 - qq) / (2 * (3 - 2 * qq) * (2 - qq)) == F(15, 45632), 'BL RP limit 15/45632')
check(qq * (1 - qq) / (2 * (3 - 2 * qq)) == F(15, 1472), 'Xavg RP limit 15/1472')
check(qq * qq * (1 - qq) / (1 + qq * (1 - qq)) == F(15, 4336), 'BL prod limit 15/4336')
check(qq * (1 - qq) / (1 + qq * (1 - qq)) == F(15, 271), 'Xavg prod limit 15/271')

# ---------------------------------------------------------------------------
print('\n== 6. earlier report formal-series closure mismatches ==')
check(F(1, 432) / F(1, 128) == F(8, 27), 'exact/Wilson ratio 8/27')
check(F(1, 128) - F(1, 432) == F(19, 3456), 'single-Wilson mismatch 19/3456')
check(F(-5, 13824) / F(1, 82944) == F(-30, 1), 'two-coupling ratio -30')
check(F(-5, 13824) - F(1, 82944) == F(-31, 82944), 'two-coupling mismatch -31/82944')

# ---------------------------------------------------------------------------
print('\n== 7. PSTS separation rational bounds (earlier report Thm 1) ==')
for y in (F(8, 25), F(1, 1000)):
    check(y ** 8 < F(1, 8192), f'y={y}: y^8 < 1/8192')
    check(2 * y ** 8 < F(1, 4097), f'y={y}: 2y^8 < 1/4097')
    lb = 16 * (y - y * y / 2) - y ** 16
    check(lb > F(2, 137), f'y={y}: lower bound {float(lb):.9f} > 2/137')
    if y == F(1, 1000):
        check(y ** 16 < F(1, 10 ** 24), f'y={y}: y^16 < 10^-24')

print('\nALL earlier report CHECKS PASSED')
