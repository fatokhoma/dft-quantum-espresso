import numpy as np
import matplotlib.pyplot as plt

filename = "GaAs.bands.dat"

# ============================================================
# 1. Lecture du fichier
# ============================================================

with open(filename, "r") as f:
    lines = f.readlines()

# ============================================================
# 2. Récupération de nbnd et nks
# ============================================================

first_line = lines[0]

nbnd = int(first_line.split("nbnd=")[1].split(",")[0])
nks = int(first_line.split("nks=")[1].split("/")[0])

print("Nombre de bandes :", nbnd)
print("Nombre de points k :", nks)

# ============================================================
# 3. Lecture des k-points et des énergies
# ============================================================

kpoints = []
energies = []

kpoints = []
energies = []

i = 1

while i < len(lines):

    line = lines[i].strip()

    if not line:
        i += 1
        continue

    # Coordonnées du point k
    parts = line.split()

    if len(parts) == 3:

        k = [float(x) for x in parts]
        kpoints.append(k)

        i += 1

        # Récupération des nbnd énergies
        band_energies = []

        while len(band_energies) < nbnd and i < len(lines):

            energy_line = lines[i].strip()

            if energy_line:

                values = [float(x) for x in energy_line.split()]
                band_energies.extend(values)

            i += 1

        energies.append(band_energies[:nbnd])

    else:
        i += 1

kpoints = np.array(kpoints)
energies = np.array(energies)

print("Shape k-points :", kpoints.shape)
print("Shape energies :", energies.shape)

# ============================================================
# 4. Identification des bandes occupées et non occupées
# ============================================================

# Pour beta_sic :
# 26 électrons de valence
# => 13 bandes occupées
# => 13 bandes non occupées

valence_band = 8       # 9ème bande, index Python = 8
conduction_band = 9    # 10ème bande, index Python = 9

# ============================================================
# 5. Recherche du VBM
# ============================================================

vbm_index = np.argmax(energies[:, valence_band])

vbm_energy = energies[vbm_index, valence_band]
vbm_k = kpoints[vbm_index]

# ============================================================
# 6. Recherche du CBM
# ============================================================

cbm_index = np.argmin(energies[:, conduction_band])

cbm_energy = energies[cbm_index, conduction_band]
cbm_k = kpoints[cbm_index]

# ============================================================
# 7. Calcul du band gap
# ============================================================

band_gap = cbm_energy - vbm_energy

print()
print("====================================")
print("     BAND GAP DU GaAs")
print("====================================")

print(f"VBM = {vbm_energy:.4f} eV")
print(f"k(VBM) = {vbm_k}")

print()

print(f"CBM = {cbm_energy:.4f} eV")
print(f"k(CBM) = {cbm_k}")

print()

print(f"Band gap = {band_gap:.4f} eV")

# ============================================================
# 8. Caractère direct ou indirect
# ============================================================

if vbm_index == cbm_index:
    print("Le gap est DIRECT")
else:
    print("Le gap est INDIRECT")

print("====================================")

# ============================================================
# 9. Recentrage des énergies par rapport au VBM
# ============================================================

energies_shifted = energies - vbm_energy

# ============================================================
# 10. Axe x
# ============================================================

x = np.arange(len(kpoints))

# ============================================================
# 11. Tracé de la structure de bandes
# ============================================================

plt.figure(figsize=(8, 6))

for band in range(nbnd):
    plt.plot(
        x,
        energies_shifted[:, band],
        linewidth=1.2
    )

# ============================================================
# 12. Points de haute symétrie
# ============================================================

high_symmetry = [0, 20, 50, 80, 110]

labels = [
    r"$L$",
    r"$\Gamma$",
    r"$X$",
    r"$W$",
    r"$\Gamma$"
]

plt.xticks(high_symmetry, labels)

for xpos in high_symmetry:
    plt.axvline(
        x=xpos,
        linestyle="--",
        linewidth=0.7
    )

# Niveau VBM = 0 eV
plt.axhline(
    y=0,
    linestyle="--",
    linewidth=0.8
)

# ============================================================
# 13. Affichage du CBM et du VBM
# ============================================================

plt.scatter(
    cbm_index,
    cbm_energy - vbm_energy,
    marker="o",
    s=50,
    zorder=5
)

plt.scatter(
    vbm_index,
    vbm_energy-vbm_energy,
    marker="o",
    s=50,
    zorder=5
)

# ============================================================
# 14. Labels
# ============================================================

plt.ylabel("Energy - VBM (eV)")
plt.xlabel("k-path")

plt.title(
    f"Electronic band structure of GaAs\n"
    f"DFT-PBE band gap = {band_gap:.3f} eV"
)

plt.xlim(0, len(kpoints) - 1)

plt.tight_layout()

# ============================================================
# 15. Sauvegarde
# ============================================================

plt.savefig(
    "GaAs_bands.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
