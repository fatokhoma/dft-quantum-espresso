#!/usr/bin/env python3
#
#  plot_Pdos.py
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
# Paramètres
# ============================================================

VBM = 0.3250  # eV, obtenu avec ton calcul de bandes

# ============================================================
# Fonction de lecture des fichiers PDOS
# ============================================================

def read_pdos(filename):
    data = np.loadtxt(filename, comments="#")
    energy = data[:, 0]
    pdos = data[:, 2]
    return energy, pdos


# ============================================================
# DOS total
# ============================================================

energy, dos_total = read_pdos("NaCl.pdos.pdos_tot")


# ============================================================
# Na
# ============================================================

energy, Na_s1 = read_pdos(
    "NaCl.pdos.pdos_atm#1(Na)_wfc#1(s)"
)

energy, Na_p = read_pdos(
    "NaCl.pdos.pdos_atm#1(Na)_wfc#2(p)"
)

energy, Na_s2 = read_pdos(
    "NaCl.pdos.pdos_atm#1(Na)_wfc#3(s)"
)

# Deux contributions s du Na
Na_s = Na_s1 + Na_s2


# ============================================================
# Cl
# ============================================================

energy, Cl_s = read_pdos(
    "NaCl.pdos.pdos_atm#2(Cl)_wfc#1(s)"
)

energy, Cl_p = read_pdos(
    "NaCl.pdos.pdos_atm#2(Cl)_wfc#2(p)"
)


# ============================================================
# Recentrage par rapport au VBM
# ============================================================

energy_shifted = energy - VBM


# ============================================================
# Tracé
# ============================================================

plt.figure(figsize=(9, 7))

# DOS total
plt.plot(
    energy_shifted,
    dos_total,
    linewidth=1.8,
    label="Total DOS"
)

# Na
plt.plot(
    energy_shifted,
    Na_s,
    linewidth=1.2,
    label="Na-s"
)

plt.plot(
    energy_shifted,
    Na_p,
    linewidth=1.2,
    label="Na-p"
)

# Cl
plt.plot(
    energy_shifted,
    Cl_s,
    linewidth=1.2,
    label="Cl-s"
)

plt.plot(
    energy_shifted,
    Cl_p,
    linewidth=1.2,
    label="Cl-p"
)


# ============================================================
# Niveau VBM
# ============================================================

plt.axvline(
    x=0,
    linestyle="--",
    linewidth=1
)


# ============================================================
# Ligne horizontale DOS = 0
# ============================================================

plt.axhline(
    y=0,
    linewidth=0.8
)


# ============================================================
# Limites
# ============================================================

plt.xlim(-10, 10)

plt.xlabel("Energy - VBM (eV)")
plt.ylabel("DOS / PDOS (states/eV)")

plt.title("DOS and PDOS of NaCl")

plt.legend()
plt.grid()
plt.tight_layout()

# ============================================================
# Sauvegarde
# ============================================================

plt.savefig(
    "NaCl_DOS_PDOS.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
