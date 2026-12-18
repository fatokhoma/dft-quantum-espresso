#!/bin/bash
rm -f *.dat *.in *.out *.gnu *.rap *.png

# Extraction directe de a_min
a_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print a}' ../ground_energy/res_beta_sic.scf.dat)
E0_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print m}' ../ground_energy/res_beta_sic.scf.dat)

cp ../ground_energy/beta_sic.scf_${a_min}.in ./beta_sic.scf.in
cp ../ground_energy/beta_sic.scf_${a_min}.out ./beta_sic.scf.out

echo "Fichiers correspondants à a = $a_min ua et E0 = $E0_min Ry copiés avec succès !"

####################################################Bands_calculation#####################

cat > beta_sic.bands.in << EOF
&CONTROL
  calculation='bands',
  prefix='beta_sic',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a_min,
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=38,
  ecutrho=152,
  nbnd = 8,
/

&ELECTRONS
 conv_thr = 1.d-8
/

ATOMIC_SPECIES
Si 28.086 Si.pbe-n-rrkjus_psl.1.0.0.UPF
C 12.01 C_pbe_v1.2.uspp.F.UPF

ATOMIC_POSITIONS crystal
Si 0.000000 0.000000 0.000000
C 0.250000 0.250000 0.250000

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

mpirun -n 4 pw.x -in beta_sic.bands.in > beta_sic.bands.out


cat > beta_sic.bands.pp.in << EOF
&BANDS
  prefix='beta_sic',
  outdir='../../../out/',
  filband='beta_sic.bands.dat'
/

EOF
mpirun -n 1 bands.x -in beta_sic.bands.pp.in > beta_sic.bands.pp.out

##########################
python3 plot_bands.py
