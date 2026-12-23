import numpy as np
from matplotlib import pyplot as plt
import sys

if len(sys.argv) > 1:
    path = sys.argv[1]

data = np.loadtxt(path)

x = data[:,0]
y = data[:,1]

plt.plot(x,y)
plt.show()