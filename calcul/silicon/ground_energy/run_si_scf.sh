#!/bin/bash


# 1. Nettoyage initial 
rm -f *.dat *.in *.out

# (Optionnel) Initialisation / vidage explicite du fichier de résultats
> res_silicon.scf.dat

for a in 10.10 10.15 10.20 10.25 10.30 10.35 10.40 10.45 10.50 10.55 10.60 ; do
    echo "Calcul pour celldm(1) = $a"

    cat > silicon.scf_${a}.in << EOF
&CONTROL
  calculation='scf',
  prefix='silicon',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a,
  nat=2,
  ntyp=1,
  occupations='fixed',
  ecutwfc=30,
  ecutrho=120,
/

&ELECTRONS
  conv_thr = 1.d-8
/

ATOMIC_SPECIES
Si 28.086 Si.pbe-n-rrkjus_psl.1.0.0.UPF

ATOMIC_POSITIONS crystal
Si 0.000000 0.000000 0.000000
Si 0.250000 0.250000 0.250000

K_POINTS automatic
6 6 6 1 1 1
EOF

    # Exécution de Quantum ESPRESSO
    mpirun -np 1 pw.x -in silicon.scf_${a}.in > silicon.scf_${a}.out

    # Extraction de l'énergie totale (Ry) et écriture dans le fichier
    echo $a `grep ! silicon.scf_${a}.out | awk '{print $5}'` >> res_silicon.scf.dat

done

# Extraction du minimum et copie pour le calcul de structure de bandes

#read a_min E0_min < <(awk '
#NR==1 {min=$2; a=$1} 
#$2<min {min=$2; a=$1} 
#END {print a, min}
#' res_silicon.scf.dat)

#echo "Énergie minimale (E0) : $E0_min Ry (a = $a_min a.u.)"

#echo "Copie de la structure optimisée (a = $a_min) vers $DIR_BANDS..."
#cp silicon.scf_${a_min}.in "$DIR_BANDS/"
#cp silicon.scf_${a_min}.out "$DIR_BANDS/"

#echo "Terminé !" res_silicon.scf.dat

# Calcul du Bulk Modulus
python3 bulk_modulus.py
