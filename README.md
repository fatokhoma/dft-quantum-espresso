# DFT calculations with Quantum ESPRESSO

First-principles (DFT) study of the structural and electronic properties of five reference solids — **Si, 3C-SiC, diamond, GaAs and NaCl** — with an automated workflow that goes from the equation of state to the band structure at the computed equilibrium geometry.

![Band structure of silicon](calcul/silicon/Bands_gap/silicon_bands.png)

## Highlights

- **Automated workflow** (Bash + Python): energy–volume scan → Birch–Murnaghan fit → SCF at the fitted lattice parameter → band structure / DOS.
- **Validation against experiment** for 5 materials with different bonding types (covalent, polar covalent, ionic).
- **Physical interpretation** of the known trends and limitations of the PBE functional.

## Methods

| Parameter | Value |
|---|---|
| Code | Quantum ESPRESSO 7.4 (`pw.x`, `bands.x`, `dos.x`, `projwfc.x`) |
| Exchange–correlation | PBE (GGA) |
| Pseudopotentials | SSSP 0.7 (PBE), ultrasoft and PAW |
| Plane-wave cutoffs (`ecutwfc` / `ecutrho`, Ry) | Si 30/120 · SiC 38/152 · C 45/180 · NaCl 40/160 · GaAs: see input files |
| k-point mesh (SCF) | 6×6×6 Monkhorst–Pack |
| Structures | fcc lattice (`ibrav = 2`): diamond (Si, C), zinc blende (SiC, GaAs), rock salt (NaCl) |
| Equation of state | 3rd-order Birch–Murnaghan, fitted on 11 points (step 0.05–0.1 bohr around the minimum) |

Spin–orbit coupling is not included.

## Workflow

```
ground_energy/                         Bands_gap/  (and DOS/ for NaCl)
┌──────────────────────┐   a0    ┌───────────────────────────┐
│ SCF scan E(a)        │ ──────▶ │ SCF at a0                 │
│ Birch–Murnaghan fit  │         │ bands (high-symmetry path)│
│ → a0, B0, B0'        │         │ → band gap, plots         │
└──────────────────────┘         └───────────────────────────┘
```

The band-structure scripts read the fitted lattice parameter `a0` directly from `Birch_Murnaghan_Parameters.txt`, so every electronic-structure calculation is performed at the PBE equilibrium geometry.

## Results

### Structural properties

| Material | a₀ PBE (Å) | a₀ exp. (Å) | Δa | B₀ PBE (GPa) | B₀ exp. (GPa) | ΔB | B₀′ |
|---|---|---|---|---|---|---|---|
| Diamond | 3.572 | 3.567 | +0.1 % | 432 | 443 | −2 % | 3.68 |
| 3C-SiC | 4.381 | 4.360 | +0.5 % | 212 | 225 | −6 % | 3.93 |
| Si | 5.470 | 5.431 | +0.7 % | 88.7 | 98 | −10 % | 4.29 |
| NaCl | 5.703 | 5.640 | +1.1 % | 23.8 | 24–27 | −1 to −10 % | 4.48 |
| GaAs | 5.753 | 5.653 | +1.8 % | 61.0 | 75.6 | −19 % | 4.59 |

### Electronic properties

| Material | Gap PBE (eV) | Gap exp. (eV) | Type | VBM → CBM |
|---|---|---|---|---|
| Si | 0.61 | 1.17 | indirect | Γ → ~0.83 Γ–X |
| 3C-SiC | 1.38 | 2.36 | indirect | Γ → X |
| Diamond | 4.14 | 5.48 | indirect | Γ → ~0.73 Γ–X |
| GaAs | 0.14 | 1.52 | direct | Γ → Γ |
| NaCl | 4.98 | ~8.5 | direct | Γ → Γ |

The NaCl gap obtained from the band structure (4.977 eV) is consistent with the one obtained from the NSCF/DOS calculation (4.98 eV).

### Discussion

- **Lattice parameters are systematically overestimated and bulk moduli underestimated.** This is the well-known behaviour of PBE, which tends to underbind: slightly too long bonds are also slightly too soft. The error grows from strongly covalent light-element systems (diamond, +0.1 %) to heavier and more ionic/polar compounds (GaAs, +1.8 %).
- **Band gaps are strongly underestimated** (by 25 to 90 %), a fundamental limitation of semi-local functionals (missing derivative discontinuity, self-interaction error). The character of the gaps (direct/indirect) and the positions of the band extrema are nevertheless correctly reproduced.
- **GaAs is the most critical case**: the gap is very sensitive to the lattice parameter, and the PBE lattice expansion further reduces an already underestimated gap. Hybrid functionals (HSE06), DFT+U or GW corrections would be required for quantitative gaps.

### Band structures

| Si | 3C-SiC | Diamond |
|---|---|---|
| ![Si](calcul/silicon/Bands_gap/silicon_bands.png) | ![SiC](calcul/beta_sic/Bands_gap/beta_sic_bands.png) | ![C](calcul/c_diamond/Bands_gap/cdiamond_bands.png) |

| GaAs | NaCl | NaCl — DOS / PDOS |
|---|---|---|
| ![GaAs](calcul/GaAs/Bands_gap/GaAs_bands.png) | ![NaCl](calcul/NaCl/Bands_gap/NaCl_bands.png) | ![NaCl DOS](calcul/NaCl/DOS/NaCl_DOS_PDOS.png) |

## Repository structure

```
calcul/
├── <material>/
│   ├── ground_energy/   SCF scan E(a), res_*.scf.dat, bulk_modulus.py, Birch_Murnaghan_Parameters.txt
│   ├── Bands_gap/       SCF at a0, bands, plot_bands.py, band-structure figure
│   └── DOS/             (NaCl) NSCF, total DOS and projected DOS
pseudo/                  SSSP 0.7 pseudopotentials used in this work
```

Large Quantum ESPRESSO outputs (wavefunctions, charge densities in `out/`) are not tracked; they can be regenerated with the scripts.

## How to reproduce

Requirements: Quantum ESPRESSO 7.4, MPI, Python 3 with `numpy`, `scipy` and `matplotlib`.

```bash
# 1. Equation of state and Birch–Murnaghan fit
cd calcul/NaCl/ground_energy
bash run_NaCl.sh

# 2. Band structure at the fitted lattice parameter
cd ../Bands_gap
bash run_NaCl_bands.sh

# 3. DOS and projected DOS (NaCl)
cd ../DOS
bash run_NaCl_Dos_Pdos.sh
```

Each script must be run from its own directory (pseudopotential paths are relative).

## Possible extensions

- Convergence tests (cutoff energy, k-point mesh) documented for each material.
- Band gaps at the experimental lattice parameter, to separate geometric and functional errors.
- Hybrid functional (HSE06) or GW corrections for quantitative band gaps.
- Spin–orbit coupling for GaAs.

## References

- P. Giannozzi *et al.*, *J. Phys.: Condens. Matter* **21**, 395502 (2009); **29**, 465901 (2017) — Quantum ESPRESSO.
- J. P. Perdew, K. Burke, M. Ernzerhof, *Phys. Rev. Lett.* **77**, 3865 (1996) — PBE functional.
- G. Prandini *et al.*, *npj Comput. Mater.* **4**, 72 (2018) — SSSP pseudopotential library.
- F. Birch, *Phys. Rev.* **71**, 809 (1947) — Birch–Murnaghan equation of state.
- Experimental values: standard reference data (e.g. O. Madelung, *Semiconductors: Data Handbook*, Springer).

## Author

**Fatokhoma** — PhD in materials physics (ICMN, CNRS / Université d'Orléans), atomistic simulation of adsorption in porous carbons (Monte Carlo, molecular dynamics, DFT).

[Google Scholar](https://scholar.google.com/citations?hl=fr&user=spTY4TYAAAAJ) · [GitHub](https://github.com/fatokhoma)

## License

Scripts and input files are released under the MIT License. Pseudopotentials are redistributed under the terms of their original libraries (SSSP).
