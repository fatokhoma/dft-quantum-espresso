#!/bin/bash
rm -f *.dat *.in *.out *.gnu *.rap *.png

# Extraction directe de a_min
a_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print a}' ../ground_energy/res_silicon.scf.dat)
E0_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print m}' ../ground_energy/res_silicon.scf.dat)

cp ../ground_energy/silicon.scf_${a_min}.in ./silicon.scf.in
cp ../ground_energy/silicon.scf_${a_min}.out ./silicon.scf.out

echo "Fichiers correspondants à a = $a_min ua et E0 = $E0_min Ry copiés avec succès !"

####################################################Bands_calculation#####################

cat > silicon.bands.in << EOF
&CONTROL
  calculation='bands',
  prefix='silicon',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a_min,
  nat=2,
  ntyp=1,
  occupations='fixed',
  ecutwfc=30,
  ecutrho=120,
  nbnd = 8,
/

&ELECTRONS
 conv_thr = 1.d-8
/

ATOMIC_SPECIES
Si 28.086 Si.pbe-n-rrkjus_psl.1.0.0.UPF

ATOMIC_POSITIONS crystal
Si 0.000000 0.000000 0.000000
Si 0.250000 0.250000 0.250000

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

mpirun -n 4 pw.x -in silicon.bands.in > silicon.bands.out


cat > silicon.bands.pp.in << EOF
&BANDS
  prefix='silicon',
  outdir='../../../out/',
  filband='silicon.bands.dat'
/

EOF
mpirun -n 1 bands.x -in silicon.bands.pp.in > silicon.bands.pp.out
python3 plot_bands.py
