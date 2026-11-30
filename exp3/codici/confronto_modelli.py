import numpy as np
from matplotlib import pyplot as plt

#modello 1 (lineare)
mod_1 = np.array([0.00078905, 0.0086733])

cov_1 = np.array([[ 1.09300395e-06, -4.86888874e-10],
 [-4.86888874e-10,  3.59926504e-13]])

#modello 2 (quadratico)
mod_2 = np.array([-1.11955303e-09, 7.92554852e-04, 7.33666190e-03])

cov_2 = np.array([[ 2.09834769e-06, -3.23595407e-09,  8.86548817e-13],
 [-3.23595407e-09,  7.59707468e-12, -2.31905264e-15],
 [ 8.86548817e-13, -2.31905264e-15,  7.41125897e-19]])

#modello 3 (calibrazione alt)
mod_3 = np.array([7.9e-4, 0])

cov_3 = np.array([[5.36e-11, 0],[0,0]])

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
plt.plot(x, y_1, label='Modello 1', color='green')
plt.fill_between(x, y_1 - sigma_1, y_1 + sigma_1, alpha=0.15, label='Banda Correlata Modello1', color='green')
plt.plot(x, y_2, label='Modello 2', color='blue')
plt.fill_between(x, y_2 - sigma_2, y_2 + sigma_2, alpha=0.15, label='Banda Correlata Modello2', color='blue')
plt.plot(x, y_3, label='Modello 3', color='red')
plt.fill_between(x, y_3 - sigma_3, y_3 + sigma_3, alpha=0.15, label='Banda Correlata Modello3', color='red')
plt.legend(loc='upper left')
plt.loglog()
plt.grid(True, alpha=0.3)

plt.show()
