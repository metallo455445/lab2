import numpy as np
from matplotlib import pyplot as plt
from scipy.optimize import curve_fit

## formato data.txt
## <V_dig> <errore_dig> <V_v> <errore_v>
## y = v_v
## x= v_digit

data_location = 'data.txt'
data = np.loadtxt(r'C:\Users\Utente\Downloads\data.txt')

V_digit = data[:, 0]
errore_digit = data[:, 1]
V_v   = data[:, 2]
errore_v  = data[:, 3]


def modello1(V_digit, a, b):
    return a + b * V_digit

def modello2(V_digit, a, b, c):
    return a + b * V_digit + c * (V_digit)**2

bho = 0
bho1 = 0

# Modello 1
popt1, pcov1 = curve_fit(modello1, V_digit, V_v, sigma=errore_v, absolute_sigma=False)

#errore efficace oppure no? 
if  np.all(popt1[1]*errore_digit < errore_v):
 bho = 1
 print("non serve usare l'errore efficace" )
else:
    for i in range(5):
        # La derivata del Modello 1 rispetto a V_v è la pendenza b (popt1[1])
        err_eff1 = np.sqrt((errore_v)**2 + (popt1[1] * errore_digit)**2)
        popt1, pcov1 = curve_fit(modello1, V_digit, V_v, sigma=err_eff1, absolute_sigma=False)


# Modello 2
popt2, pcov2 = curve_fit(modello2, V_digit, V_v, sigma=errore_v, absolute_sigma=False)

if  np.all((popt2[1] + 2*popt2[2]*V_digit )*errore_digit < errore_v):
 bho1 = 1
 print("non serve usare l'errore efficace" )
else:
    for i in range(5):
        # quando calcolo la sigma efficace l'errore sulla x deve essere pesato con la derivata della funzione rispetto alla varaibile x
        derivata2 = popt2[1] + 2 * popt2[2] * V_digit  #in questo caso faccio la derivata è b + 2*c*V_digit
        err_eff2 = np.sqrt((errore_v)**2 + (derivata2 * errore_digit)**2)
        popt2, pcov2 = curve_fit(modello2, V_digit, V_v, sigma=err_eff2, absolute_sigma=False)


## MODELLO 1 ##
if bho == 1:
    residui1 = (V_v - modello1(V_digit, *popt1)) / errore_v    
else:
    residui1 = (V_v - modello1(V_digit, *popt1)) / err_eff1

K1 = np.sum(residui1**2) / (len(V_v) - len(popt1))

fig1, (ax1, ax2) = plt.subplots(2, 1, sharex=True, height_ratios=[3, 1])
fig1.suptitle(r"Modello 1: $V_v = a + bV_{dig}$")

# Su
ax1.set_xlim(np.min(V_digit) * 0.8, np.max(V_digit) * 1.05)
ax1.grid(True, which="both", linestyle='--', alpha=0.2)

ax1.errorbar(V_digit, V_v, yerr=errore_v, xerr=errore_digit, fmt='.')

V_digit_sort = np.sort(V_digit)
ax1.plot(V_digit_sort, modello1(V_digit_sort, *popt1), color='red') #disegna la curva prendendo i valori della x e poi i valori che assume la funzione con i parametri di best fit trovati
ax1.set_ylabel(r'$V_v$ [V]')

# Giù
ax2.grid(True, which="both", linestyle='--', alpha=0.2)
ax2.axhline(0, color='black', linestyle='dashed')
ax2.errorbar(V_digit, residui1, yerr=1, fmt='.')
ax2.set_xlabel(r'$V_{digit}$ [V]')
ax2.set_ylabel(r'Residui norm.')
ax2.set_ylim(-3,3)

print(f"--- Modello 1 ---")
print(f"chi2/dof = {K1}")
print(f"Parametri Ottimizzati: {popt1}")
print(f"Matrice di cov:\n{pcov1}\n")


## MODELLO 2 ##
if bho1 == 1:
    residui2 = (V_v - modello2(V_digit, *popt2)) / errore_v  
else:
    residui2 = (V_v - modello2(V_digit, *popt2)) / err_eff2 
    
K2 = np.sum(residui2**2) / (len(V_v) - len(popt2))

fig2, (ax3, ax4) = plt.subplots(2, 1, sharex=True, height_ratios=[3, 1])
fig2.suptitle(r"Modello 2: $V_v = a + bV_{dig} + c(V_{dig})^2$")

# Su
ax3.grid(True, which="both", linestyle='--', alpha=0.2)
ax3.errorbar(V_digit, V_v, yerr=errore_v, xerr=errore_digit, fmt='.')
ax3.plot(V_digit_sort, modello2(V_digit_sort, *popt2), color='orange')
ax3.set_ylabel(r'$V_v$ [V]')

# Giù
ax4.grid(True, which="both", linestyle='--', alpha=0.2)
ax4.axhline(0, color='black', linestyle='dashed')
ax4.errorbar(V_digit, residui2, yerr=1, fmt='.')
ax4.set_xlabel(r'$V_{digit}$ [V]')
ax4.set_ylabel(r'Residui norm.')
ax4.set_ylim(-3,3)

print(f"--- Modello 2 ---")
print(f"chi2/dof = {K2}")
print(f"Parametri Ottimizzati: {popt2}")
print(f"Matrice di cov:\n{pcov2}\n")

plt.show()


