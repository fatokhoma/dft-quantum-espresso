#!/bin/bash
rm -f *.dat *.in *.out *.gnu *.rap *.png

# Extraction directe de a_min
#a_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print a}' ../ground_energy/res_NaCl.scf.dat)
#E0_min=$(awk 'NR==1{m=$2;a=$1} $2<m{m=$2;a=$1} END{print m}' ../ground_energy/res_NaCl.scf.dat)

a_opt=$(awk '$1=="a0" && $4=="bohr" {print $3}' ../ground_energy/Birch_Murnaghan_Parameters.txt)

cp "../ground_energy/NaCl.scf_${a_opt}.in" "./NaCl.scf.in"
cp "../ground_energy/NaCl.scf_${a_opt}.out" "./NaCl.scf.out"

echo "Fichiers correspondants à a = ${a_opt} bohr copiés avec succès !"
ecut_wfc=40
ecut_rho=$((4 * ecut_wfc))

####################################################DOS_&_PDOS_calculation#####################

cat > NaCl.nscf.in << EOF
&CONTROL
  calculation='nscf',
  prefix='NaCl',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/',
/

&SYSTEM
  ibrav=2,
  celldm(1)=${a_opt},
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=${ecut_wfc},
  ecutrho=${ecut_rho},
  nbnd=16,
/

&ELECTRONS
  conv_thr=1.d-8,
/

ATOMIC_SPECIES
Na 22.9898 Na_pbe_v1.uspp.F.UPF
Cl 35.453 Cl.pbe-n-rrkjus_psl.1.0.0.UPF

ATOMIC_POSITIONS crystal
Na 0.0 0.0 0.0
Cl 0.5 0.5 0.5

K_POINTS automatic
12 12 12 0 0 0
EOF

mpirun -np 4 pw.x -in NaCl.nscf.in > NaCl.nscf.out
grep -n "JOB DONE" NaCl.nscf.out

cat > NaCl.dos.in << EOF
&DOS
  prefix='NaCl',
  outdir='../../../out/',
  fildos='NaCl.dos.dat',
  Emin=-10.0,
  Emax=20.0,
  DeltaE=0.01,
/
EOF


mpirun -np 4 dos.x -in NaCl.dos.in > NaCl.dos.out
tail -20 NaCl.dos.out
cat > NaCl.pdos.in << EOF
&PROJWFC
  prefix='NaCl',
  outdir='../../../out/',
  filpdos='NaCl.pdos',
  Emin=-10.0,
  Emax=20.0,
  DeltaE=0.01,
/
EOF

mpirun -np 4 projwfc.x -in NaCl.pdos.in > NaCl.pdos.out
tail -20 NaCl.pdos.out

##########################################################################################
sed -i 's/^filename = .*/filename = "NaCl.dos.dat"/' plot_Dos.py
python3 plot_Dos.py



# combien d'electron contient ce pseudo_potentiel
#grep -i "z_valence" ../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/Ga.pbe-dn-kjpaw_psl.1.0.0.UPF


