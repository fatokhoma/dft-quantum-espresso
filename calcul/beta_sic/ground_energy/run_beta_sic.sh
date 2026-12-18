#!/bin/bash


# 1. Nettoyage initial 
rm -f *.dat *.in *.out

# (Optionnel) Initialisation / vidage explicite du fichier de résultats
> res_beta_sic.scf.dat

for a in 8.00 8.05 8.10 8.15 8.20 8.25 8.30 8.35 8.40 8.45 8.50 ; do
    echo "Calcul pour celldm(1) = $a"

    cat > beta_sic.scf_${a}.in << EOF
&CONTROL
  calculation='scf',
  prefix='beta_sic',
  outdir='../../../out/',
  pseudo_dir='../../../pseudo/',
  tprnfor=.true.,
  verbosity='high',
/

&SYSTEM
  ibrav=2,
  celldm(1)=$a,
  nat=2,
  ntyp=2,
  occupations='fixed',
  ecutwfc=38,
  ecutrho=152,
/

&ELECTRONS
  conv_thr = 1.d-8
/

ATOMIC_SPECIES
Si 28.086 Si.pbe-n-rrkjus_psl.1.0.0.UPF
C  12.01 C_pbe_v1.2.uspp.F.UPF

ATOMIC_POSITIONS crystal
Si 0.000000 0.000000 0.000000
C 0.250000 0.250000 0.250000

K_POINTS automatic
6 6 6 1 1 1
EOF

    # Exécution de Quantum ESPRESSO
    mpirun -np 1 pw.x -in beta_sic.scf_${a}.in > beta_sic.scf_${a}.out

    # Extraction de l'énergie totale (Ry) et écriture dans le fichier
    echo $a `grep ! beta_sic.scf_${a}.out | awk '{print $5}'` >> res_beta_sic.scf.dat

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
