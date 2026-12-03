import pylab
import numpy
from scipy.optimize import curve_fit


Directory='/home/studentelab2/Documents/exp7/' # <<<<<< now looking at a file in the datifit directory
NomeFile = 'data_NONCAMBIANDOSCALA.txt'   # <<<<<< now looking at a file called data00.txt
Filename=(Directory+NomeFile)
# data load
x,Dx,y,Dy=pylab.loadtxt(Filename,unpack=True)  # <<<<< the file is assumed to have 4 columns

fig, (ax1, ax2) = pylab.subplots(2, 1, sharex=True, gridspec_kw={'height_ratios': [3,1]}, figsize=(8,6), )

# scatter plot with error bars
ax1.errorbar(x,y,Dy,Dx,linestyle = '', color = 'black', marker = '.')

# bellurie
pylab.rc('font',size=16)
ax1.set_xlabel('f [Hz]',fontsize=18)
ax1.set_ylabel('G',fontsize=18)
ax1.minorticks_on()

# AT THE FIRST STEP (data plot only) YOU MUST COMMENT FROM HERE TO THE LAST LINE (pylab.show())

# make the array with initial values (to be carefully adjusted!)
ft = 3500
a = 1
init=(ft, a)

# set the error (to be modified if effective errors have to be accounted for)
sigma=Dy
w=1/sigma**2

# define the model function (a straight line in this example)
# note how parameters are entered
# note the syntax
def model(f, fT, a):
    return a / (numpy.sqrt(1+(fT/f)**2))

# AT THE SECOND STEP (plot of the model with initial parameters):
# YOU MUST COMMENT FROM HERE TO THE THIRD TO LAST LINE
# (AND PUT IN THAT LINE *init IN THE PLACE OF *pars)
# call the routine

pars,covm=curve_fit(model,x,y,p0=init, sigma=Dy,absolute_sigma=True) # <<<< NOTE THE absolute_sigma option

sigma_pars = numpy.sqrt(numpy.diag(covm))

# calculate the kappasquare for the best-fit funtion
# note the syntax for the pars array
#kappa2 = ((w*(y-guadagno(x,*pars))**2)).sum()

# determine the ndof
#ndof=len(x)-len(init)
#kappa2_rid = kappa2 / ndof

#calcolo R
#R = 1 / pars[0]
#sigma_R = R**2 * sigma_pars[0]

# print results on the console
print(f"pars = {pars}")
print(f"ft = {pars[0]} +/- {sigma_pars[0]}")
print(f"a = {pars[1]} +/- {sigma_pars[1]}")
print(f"covm = {covm}")
#print (f"chi2 = {kappa2},ndof = {ndof}")
#print (f"chi2_rid = {kappa2_rid}")
#print(f"R = {R} +/- {sigma_R}")

# AT THE SECOND STEP, COMMENT UP TO HERE

# prepare a dummy xx array (with 500 linearly spaced points)

xx=numpy.logspace(2.6, 6.3, 1000)

# plot the fitting curve with either the initial or the optimised parameters
# AT THE SECOND STEP, YOU MUST REPLACE *pars WITH *init

ax1.plot(xx,model(xx,*pars), color='#ace1af')
ax1.loglog()
ax2.semilogx()

#residui
ndof=len(x)-len(init)

residui = y-model(x, *pars)
residui = residui / ndof

chi2 = numpy.sum(residui**2)
#chi2 = chi2/ndof
print(f"df {ndof}")
print(f"chi2: {chi2}")

ax2.axhline(0, linestyle='--')
ax2.errorbar(x, residui, yerr=None, xerr=None)

pylab.show()