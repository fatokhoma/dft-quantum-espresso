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


#!/usr/bin/env python3

import sys
import numpy as np
from scipy.optimize import curve_fit

# ============================================================
# Constantes
# ============================================================

BOHR_TO_ANGSTROM = 0.529177210903
RY_A3_TO_GPA = 2179.8723  # 1 Ry/A^3 = 13.605693 eV/A^3 x 160.21766 GPa

INPUT_FILE = "res_beta_sic.scf.dat"
OUTPUT_FILE = "Birch_Murnaghan_Parameters.txt"


# ============================================================
# Lecture des données
# ============================================================

try:
    data = np.loadtxt(INPUT_FILE)
except Exception as e:
    print(f"Erreur lors de la lecture de {INPUT_FILE} : {e}")
    sys.exit(1)

data = np.atleast_2d(data)

if data.shape[1] < 2:
    print("Erreur : le fichier doit contenir au moins deux colonnes.")
    sys.exit(1)

# celldm(1) en bohr
a_bohr = data[:, 0]

# Energie en Ry
E = data[:, 1]

# Conversion bohr -> Angstrom
a = a_bohr * BOHR_TO_ANGSTROM


# ============================================================
# Volume de la cellule primitive
# ============================================================

# Pour une structure fcc / zinc-blende :
# V = a^3 / 4

V = a**3 / 4.0


# ============================================================
# Vérification des données
# ============================================================

if len(V) < 4:
    print("Erreur : au moins 4 points sont nécessaires pour")
    print("ajuster l'équation de Birch-Murnaghan.")
    sys.exit(1)

if not np.all(np.isfinite(V)) or not np.all(np.isfinite(E)):
    print("Erreur : les données contiennent des valeurs invalides.")
    sys.exit(1)


# ============================================================
# Equation de Birch-Murnaghan 3ème ordre
# ============================================================

def birch_murnaghan(V, E0, V0, B0, B0p):

    eta = (V0 / V)**(2.0 / 3.0) - 1.0

    return E0 + (9.0 * V0 * B0 / 16.0) * (
        B0p * eta**3
        + eta**2 * (
            6.0
            - 4.0 * (V0 / V)**(2.0 / 3.0)
        )
    )


# ============================================================
# Estimations initiales
# ============================================================

minimum_index = np.argmin(E)

E0_guess = E[minimum_index]
V0_guess = V[minimum_index]

# B0 en Ry/Angstrom^3
B0_guess = 0.006

B0p_guess = 4.0

p0 = [
    E0_guess,
    V0_guess,
    B0_guess,
    B0p_guess
]


# ============================================================
# Ajustement Birch-Murnaghan
# ============================================================

try:

    params, covariance = curve_fit(
        birch_murnaghan,
        V,
        E,
        p0=p0,
        maxfev=10000
    )

except RuntimeError as e:

    print("Erreur : l'ajustement Birch-Murnaghan n'a pas convergé.")
    print(e)

    sys.exit(1)


E0, V0, B0, B0p = params


# ============================================================
# Paramètre de maille optimal
# ============================================================

# V0 = a0^3 / 4

if V0 <= 0:

    print("Erreur : le volume optimal V0 est négatif ou nul.")
    sys.exit(1)

a0 = (4.0 * V0)**(1.0 / 3.0)

# Angstrom -> bohr

a0_bohr = a0 / BOHR_TO_ANGSTROM


# ============================================================
# Module de compressibilité
# ============================================================

B0_GPa = B0 * RY_A3_TO_GPA


# ============================================================
# Affichage
# ============================================================

print()
print("--------------------------------")
print("Résultats Birch-Murnaghan")
print("--------------------------------")

print(f"a0  = {a0:.6f} Å")
print(f"a0  = {a0_bohr:.6f} bohr")
print(f"V0  = {V0:.6f} Å^3")
print(f"B0  = {B0_GPa:.6f} GPa")
print(f"B0' = {B0p:.6f}")
print(f"E0  = {E0:.10f} Ry")

print("--------------------------------")


# ============================================================
# Sauvegarde
# ============================================================

try:

    with open(OUTPUT_FILE, "w") as f:

        f.write("--------------------------------\n")
        f.write("Résultats Birch-Murnaghan\n")
        f.write("--------------------------------\n")

        f.write(f"a0 = {a0:.6f} Å\n")
        f.write(f"a0 = {a0_bohr:.6f} bohr\n")
        f.write(f"V0 = {V0:.6f} Å^3\n")
        f.write(f"B0 = {B0_GPa:.6f} GPa\n")
        f.write(f"B0' = {B0p:.6f}\n")
        f.write(f"E0 = {E0:.10f} Ry\n")

except Exception as e:

    print(f"Erreur lors de la sauvegarde : {e}")
    sys.exit(1)


# ============================================================
# Fin normale du programme
# ============================================================

print()
print(f"Résultats sauvegardés dans : {OUTPUT_FILE}")
print("Calcul Birch-Murnaghan terminé.")
print()

sys.exit(0)
