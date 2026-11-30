import numpy as np
from scipy.integrate import solve_ivp
import matplotlib.pyplot as plt

def sistema_moto(t, Z, k, m, g):
    # Z contiene le 4 variabili di stato al tempo t
    r, theta, u, omega = Z
    
    # Derivate del primo ordine (il sistema che abbiamo ricavato)
    dr_dt = u
    dtheta_dt = omega
    du_dt = (omega**2 - k/m) * r + ((theta**2)/2 - 1) * g
    domega_dt = +2 * (u / r) * omega + g * theta / r
    
    return [dr_dt, dtheta_dt, du_dt, domega_dt]

# Esempio di utilizzo:
parametri = (2, 5, 10)
Z0 = [2, np.pi/4, 0, 0] # Condizioni iniziali
soluzione = solve_ivp(sistema_moto, [0, 20], Z0, args=parametri)