#!/bin/bash


# 1. Nettoyage initial 
rm -f *.dat *.in *.out

# (Optionnel) Initialisation / vidage explicite du fichier de résultats
> res_GaAs.scf.dat

for a in 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 11.0 ; do
    echo "Calcul pour celldm(1) = $a"

    cat > GaAs.scf_${a}.in << EOF
&CONTROL
  calculation='scf',
  prefix='GaAs',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a,
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=53,
  ecutrho=212,
/

&ELECTRONS
  conv_thr = 1.d-8
/

ATOMIC_SPECIES
Ga 69.723 Ga.pbe-dn-kjpaw_psl.1.0.0.UPF
As 74.921595 As.pbe-n-rrkjus_psl.0.2.UPF

ATOMIC_POSITIONS crystal
Ga 0.000000 0.000000 0.000000
As 0.250000 0.250000 0.250000

K_POINTS automatic
6 6 6 1 1 1
EOF

    # Exécution de Quantum ESPRESSO
    mpirun -np 1 pw.x -in GaAs.scf_${a}.in > GaAs.scf_${a}.out

    # Extraction de l'énergie totale (Ry) et écriture dans le fichier
    echo $a `grep ! GaAs.scf_${a}.out | awk '{print $5}'` >> res_GaAs.scf.dat

done

# Remplace la ligne np.loadtxt dans bulk_modulus.py et exécute le script
sed -i 's/np.loadtxt(".*")/np.loadtxt("res_GaAs.scf.dat")/' bulk_modulus.py
python3 bulk_modulus.py


a_opt=$(awk '/a0 = .* bohr/ {print $3}' Birch_Murnaghan_Parameters.txt)
#E0_opt=$(awk '/E0 = .* Ry/ {print $3}' Birch_Murnaghan_Parameters.txt)
echo "Le celldim() optimal est $a_opt"
#echo "L'énergie optimal est $E0_opt"
##a_opt=10.682

ecut_wfc=52
ecut_rho=$((4 * ecut_wfc))
######################################################################################################################
cat > GaAs.scf_${a_opt}.in << EOF
&CONTROL
  calculation='scf',
  prefix='GaAs',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/SSSP_0.7_pseudos/SSSP_efficiency_pseudos/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=${a_opt},
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=${ecut_wfc},
  ecutrho=${ecut_rho},
/

&ELECTRONS
    conv_thr = 1.d-8,
    diagonalization = 'cg',
/

ATOMIC_SPECIES
Ga 69.723 Ga.pbe-dn-rrkjus_psl.0.2.UPF
As 74.921595 As.pbe-n-rrkjus_psl.0.2.UPF

ATOMIC_POSITIONS crystal
Ga 0.000000 0.000000 0.000000
As 0.250000 0.250000 0.250000

K_POINTS automatic
6 6 6 1 1 1
EOF

mpirun -np 4 pw.x -in GaAs.scf_${a_opt}.in > GaAs.scf_${a_opt}.out

grep -n "ecutwfc\|ecutrho" GaAs.scf_${a_opt}.in
#cat GaAs.scf_10.0.out
#grep -i -E "error|fatal|cannot|wrong|abort|pseudo|outdir|input" GaAs.bands.out
#grep -n -A10 -B10 "Error in routine c_bands" GaAs.bands.out
#grep -n "convergence has been achieved" GaAs.scf_10.871620.out


