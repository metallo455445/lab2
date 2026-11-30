import numpy as np
from matplotlib import pyplot as plt

#modello 1 (lineare)
mod_1 = np.array([])

cov_1 = np.array([],[])

#modello 2 (quadratico)
mod_2 = np.array([])

cov_2 = np.array([],[])

#modello 3 (calibrazione alt)
V_max       = v
err_vmax    = e
Xi          = V_max/4095
err_xi      = err_vmax / 4095

mod_3 = np.array([Xi, 0])

cov_3 = np.array([err_xi**2, .0],
                 [.0, .0])

x = np.logspace(0, 3, 100)

#funzione di gesu per la propagazione
def funzione_e_cov(x, p, cov):
    y = np.polyval(p, x)
    J = np.vander(x, len(p))
    var_y = np.sum((J @ cov) * J, axis=1)

    return y, np.sqrt(var_y)

y_1, sigma_1 = funzione_e_cov(x, mod_1, cov_1)
y_2, sigma_2 = funzione_e_cov(x, mod_2, cov_2)
y_3, sigma_3 = funzione_e_cov(x, mod_3, cov_3)

#rappresentazione grafica
plt.plot(x, y_1, label='Modello 1', color='pink')
plt.fill_between(x, y_1 - sigma_1, y_1 + sigma_1, alpha=0.15, label='Banda Correlata Modello1', color='pink')
plt.plot(x, y_2, label='Modello 2', color='blue')
plt.fill_between(x, y_2 - sigma_2, y_2 + sigma_2, alpha=0.15, label='Banda Correlata Modello2', color='blue')
plt.plot(x, y_3, label='Modello 3', color='red')
plt.fill_between(x, y_3 - sigma_3, y_3 + sigma_3, alpha=0.15, label='Banda Correlata Modello3', color='red')
plt.legend()
plt.grid(True, alpha=0.3)

plt.show()
