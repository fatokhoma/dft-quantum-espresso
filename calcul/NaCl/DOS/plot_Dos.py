#!/usr/bin/env python3
#
#  Plot_Dos.py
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
import matplotlib.pyplot as plt

# ============================================================
# Fichier DOS
# ============================================================

filename = "NaCl.dos.dat"

# ============================================================
# Lecture du fichier
# ============================================================

data = np.loadtxt(filename)

energy = data[:, 0]
dos = data[:, 1]

# ============================================================
# Affichage des informations
# ============================================================

print("Nombre de points :", len(energy))
print("Énergie minimale :", energy.min(), "eV")
print("Énergie maximale :", energy.max(), "eV")

# ============================================================
# Tracé du DOS
# ============================================================

plt.figure(figsize=(8, 6))

plt.plot(
    energy,
    dos,
    linewidth=1.5
)

# Ligne E = 0
plt.axvline(
    x=0,
    linestyle="--",
    linewidth=0.8
)

# ============================================================
# Labels
# ============================================================

plt.xlabel("Energy (eV)")
plt.ylabel("DOS (states/eV)")

plt.title("Density of States of NaCl")

plt.xlim(energy.min(), energy.max())
plt.grid()

plt.tight_layout()

# ============================================================
# Sauvegarde
# ============================================================

plt.savefig(
    "NaCl_DOS.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
