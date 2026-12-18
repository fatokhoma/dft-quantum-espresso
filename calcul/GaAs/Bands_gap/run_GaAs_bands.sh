#!/bin/bash
rm -f *.dat *.in *.out *.gnu *.rap *.png

# Extraction directe de a_min
#a_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print a}' ../ground_energy/res_GaAs.scf.dat)
#E0_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print m}' ../ground_energy/res_GaAs.scf.dat)

a_opt=$(awk '$1=="a0" && $4=="bohr" {print $3}' ../ground_energy/Birch_Murnaghan_Parameters.txt)

cp "../ground_energy/GaAs.scf_${a_opt}.in" "./GaAs.scf.in"
cp "../ground_energy/GaAs.scf_${a_opt}.out" "./GaAs.scf.out"

echo "Fichiers correspondants à a = ${a_opt} bohr copiés avec succès !"
ecut_wfc=52
ecut_rho=$((4 * ecut_wfc))

####################################################Bands_calculation#####################

cat > GaAs.bands.in << EOF
&CONTROL
  calculation='bands',
  prefix='GaAs',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/SSSP_0.7_pseudos/SSSP_efficiency_pseudos/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a_opt,
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=${ecut_wfc},
  ecutrho=${ecut_rho},
  nbnd = 18,
/

&ELECTRONS
 conv_thr = 1.d-8
 diagonalization = 'cg'
/

ATOMIC_SPECIES
Ga 69.723 Ga.pbe-dn-rrkjus_psl.0.2.UPF
As 74.921595 As.pbe-n-rrkjus_psl.0.2.UPF

ATOMIC_POSITIONS crystal
Ga 0.000000 0.000000 0.000000
As 0.250000 0.250000 0.250000

K_POINTS tpiba_b
# tpiba_b = k - points in units of 2pi /a , in format for band calculation
# number of k - points ( use high - symmetry points only )
 5
# kx , ky , kz , n . of points between this and next one
  0.5 0.5 0.5 20
  0.0 0.0 0.0 30
  0.0 0.0 1.0 30
  0.0 1.0 1.0 30
  0.0 0.0 0.0  0
EOF

mpirun -n 4 pw.x -in GaAs.bands.in > GaAs.bands.out


cat > GaAs.bands.pp.in << EOF
&BANDS
  prefix='GaAs',
  outdir='../../../out/',
  filband='GaAs.bands.dat'
/

EOF
mpirun -n 4 bands.x -in GaAs.bands.pp.in > GaAs.bands.pp.out

##########################
sed -i 's/^filename = .*/filename = "GaAs.bands.dat"/' plot_bands.py
python3 plot_bands.py



# combien d'electron contient ce pseudo_potentiel
#grep -i "z_valence" ../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/Ga.pbe-dn-kjpaw_psl.1.0.0.UPF


