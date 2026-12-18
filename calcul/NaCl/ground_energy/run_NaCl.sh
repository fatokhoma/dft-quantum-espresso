#!/bin/bash


# 1. Nettoyage initial 
rm -f *.dat *.in *.out

# (Optionnel) Initialisation / vidage explicite du fichier de résultats
> res_NaCl.scf.dat


ecut_wfc=40
ecut_rho=$((4 * ecut_wfc))
for a in 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 11.0 ; do
    echo "Calcul pour celldm(1) = $a"

    cat > NaCl.scf_${a}.in << EOF
&CONTROL
  calculation='scf',
  prefix='NaCl',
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
  ecutwfc=${ecut_wfc},
  ecutrho=${ecut_rho},
/

&ELECTRONS
 conv_thr = 1.d-8
 diagonalization = 'cg'
/

ATOMIC_SPECIES
Na 22.9897 Na_pbe_v1.uspp.F.UPF
Cl 35.4527 Cl.pbe-n-rrkjus_psl.1.0.0.UPF

ATOMIC_POSITIONS crystal
Na 0.000000 0.000000 0.000000
Cl 0.500000 0.500000 0.500000

K_POINTS automatic
6 6 6 1 1 1
EOF

    # Exécution de Quantum ESPRESSO
    mpirun -np 1 pw.x -in NaCl.scf_${a}.in > NaCl.scf_${a}.out

    # Extraction de l'énergie totale (Ry) et écriture dans le fichier
    echo $a `grep ! NaCl.scf_${a}.out | awk '{print $5}'` >> res_NaCl.scf.dat

done

# Remplace la ligne np.loadtxt dans bulk_modulus.py et exécute le script
sed -i 's|^INPUT_FILE = .*|INPUT_FILE = "res_NaCl.scf.dat"|' bulk_modulus.py
python3 bulk_modulus.py


a_opt=$(awk '/a0 = .* bohr/ {print $3}' Birch_Murnaghan_Parameters.txt)
E0_opt=$(awk '/E0 = .* Ry/ {print $3}' Birch_Murnaghan_Parameters.txt)
echo "Le celldim() optimal est $a_opt"
echo "L'énergie optimal est $E0_opt"


######################################################################################################################
cat > NaCl.scf_${a_opt}.in << EOF
&CONTROL
  calculation='scf',
  prefix='NaCl',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/',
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
/

&ELECTRONS
 conv_thr = 1.d-8
 diagonalization = 'cg'
/

ATOMIC_SPECIES
Na 22.9897 Na_pbe_v1.uspp.F.UPF
Cl 35.4527 Cl.pbe-n-rrkjus_psl.1.0.0.UPF

ATOMIC_POSITIONS crystal
Na 0.000000 0.000000 0.000000
Cl 0.500000 0.500000 0.500000

K_POINTS automatic
6 6 6 1 1 1
EOF

mpirun -np 4 pw.x -in NaCl.scf_${a_opt}.in > NaCl.scf_${a_opt}.out

echo -n "La valence de Na est : "
grep -i "valence" ../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/Na_pbe_v1.uspp.F.UPF

echo -n "La valence de Cl est : "
grep -i "z_valence" ../../../pseudo/SSSP_0.7_pseudos/SSSP_accuracy_pseudos/Cl.pbe-n-rrkjus_psl.1.0.0.UPF

#grep -n "ecutwfc\|ecutrho" NaCl.scf_${a_opt}.in
#cat NaCl.scf_10.0.out
#grep -i -E "error|fatal|cannot|wrong|abort|pseudo|outdir|input" NaCl.bands.out
#grep -n -A10 -B10 "Error in routine c_bands" NaCl.bands.out
#grep -n "convergence has been achieved" NaCl.scf_10.871620.out


