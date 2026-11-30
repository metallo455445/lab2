import numpy as np
from matplotlib import pyplot as plt
from scipy.optimize import curve_fit

## formato data.txt
## <V_dig> <errore_dig> <V_v> <errore_v>

data_location = 'data.txt'
data = np.loadtxt(data_location)

V_digit         = data[:, 0]
errore_digit    = data[:, 1]
V_v             = data[:, 2]
errore_v        = data[:, 3]


def modello1(V_v, a, b):
    return a + b * V_v

def modello2(V_v, a, b, c):
    return a + b * V_v + c * (V_v)**2


# Modello 1
popt1, pcov1 = curve_fit(modello1, V_v, V_digit, sigma=errore_digit, absolute_sigma=False)

'''
for i in range(5):
    # La derivata del Modello 1 rispetto a V_v è la pendenza b (popt1[1])
    err_eff1 = np.sqrt((errore_digit)**2 + (popt1[1] * errore_v)**2)
    popt1, pcov1 = curve_fit(modello1, V_v, V_digit, sigma=err_eff1, absolute_sigma=False)
'''

# Modello 2
popt2, pcov2 = curve_fit(modello2, V_v, V_digit, sigma=errore_v, absolute_sigma=False)

'''
for i in range(5):
    # La derivata del Modello 2 rispetto a V_v è b + 2*c*V_v
    derivata2 = popt2[1] + 2 * popt2[2] * V_v
    err_eff2 = np.sqrt((errore_digit)**2 + (derivata2 * errore_v)**2)
    popt2, pcov2 = curve_fit(modello2, V_v, V_digit, sigma=err_eff2, absolute_sigma=False)
'''

## MODELLO 1 ##
residui1 = (V_digit - modello1(V_v, *popt1)) / err_eff1 #qui da capire se useremo l'errore efficace
K1 = np.sum(residui1**2) / (len(V_digit) - len(popt1))

fig1, (ax1, ax2) = plt.subplots(2, 1, sharex=True, height_ratios=[3, 1])
fig1.suptitle(r"Modello 1: $V_{dig} = a + b*V_v$")

# Su
ax1.set_xlim(np.min(V_v) * 0.8, np.max(V_v) * 1.2)
ax1.grid(True, which="both", linestyle='--', alpha=0.2)

ax1.errorbar(V_v, V_digit, yerr=errore_digit, xerr=errore_v, fmt='.')

V_v_sort = np.sort(V_v)
ax1.plot(V_v_sort, modello1(V_v_sort, *popt1), color='red')
ax1.set_ylabel(r'$V_{dig}$ [V]')

# Giù
ax2.grid(True, which="both", linestyle='--', alpha=0.2)
ax2.axhline(0, color='black', linestyle='dashed')
ax2.errorbar(V_v, residui1, yerr=1, fmt='.')
ax2.set_xlabel(r'$V_v$ [V]')
ax2.set_ylabel(r'Residui norm.')

print(f"--- Modello 1 ---")
print(f"chi2/dof = {K1}")
print(f"Parametri Ottimizzati: {popt1}")
print(f"Matrice di cov:\n{pcov1}\n")


## MODELLO 2 ##
residui2 = (V_digit - modello2(V_v, *popt2)) / err_eff2 #qui da capire se useremo l'errore efficace
K2 = np.sum(residui2**2) / (len(V_digit) - len(popt2))

fig2, (ax3, ax4) = plt.subplots(2, 1, sharex=True, height_ratios=[3, 1])
fig2.suptitle(r"Modello 2: $V_{dig} = a + b*V_v + c*(V_v)^2$")

# Su
ax3.grid(True, which="both", linestyle='--', alpha=0.2)
ax3.errorbar(V_v, V_digit, yerr=errore_digit, xerr=errore_v, fmt='.')
ax3.plot(V_v_sort, modello2(V_v_sort, *popt2), color='orange')
ax3.set_ylabel(r'$V_{dig}$ [V]')

# Giù
ax4.grid(True, which="both", linestyle='--', alpha=0.2)
ax4.axhline(0, color='black', linestyle='dashed')
ax4.errorbar(V_v, residui2, yerr=1, fmt='.')
ax4.set_xlabel(r'$V_v$ [V]')
ax4.set_ylabel(r'Residui norm.')

print(f"--- Modello 2 ---")
print(f"chi2/dof = {K2}")
print(f"Parametri Ottimizzati: {popt2}")
print(f"Matrice di cov:\n{pcov2}\n")

plt.show()


