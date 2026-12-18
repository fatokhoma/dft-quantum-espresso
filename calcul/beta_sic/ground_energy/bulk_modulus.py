#!/usr/bin/env python3
#
#  bulk_modulus.py
#  
#  Copyright 2026 Fatokhoma A. CAMARA <fatokhoma@PABI>
#  
#  This program is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.
#  
#  This program is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#  
#  You should have received a copy of the GNU General Public License
#  along with this program; if not, write to the Free Software
#  Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston,
#  MA 02110-1301, USA.
#  
#  


import numpy as np
from scipy.optimize import curve_fit

# données
data = np.loadtxt("res_beta_sic.scf.dat")

a = data[:, 0]       # Angstrom
E = data[:, 1]       # Ry

# Volume de la cellule conventionnelle
V = a**3 /4             # Angstrom^3


def birch_murnaghan(V, E0, V0, B0, B0p):

    eta = (V0 / V)**(2/3) - 1

    return E0 + (9*V0*B0/16) * (
        B0p*eta**3 +
        eta**2*(6 - 4*(V0/V)**(2/3))
    )


# estimation initiale
E0_guess = E.min()
V0_guess = V[np.argmin(E)]
B0_guess = 0.006
B0p_guess = 4.0

p0 = [E0_guess, V0_guess, B0_guess, B0p_guess]

params, covariance = curve_fit(
    birch_murnaghan,
    V,
    E,
    p0=p0
)

E0, V0, B0, B0p = params

a0 = V0**(1/3)

# conversion Ry/A^3 -> GPa
B0_GPa = B0 * 14710.5

print("a0 =", a0, "Å")
print("V0 =", V0, "Å^3")
print("B0 =", B0_GPa, "GPa")
print("B0' =", B0p)
