#!/bin/bash


# 1. Nettoyage initial 
rm -f *.dat *.in *.out

# (Optionnel) Initialisation / vidage explicite du fichier de résultats
> res_cdiamond.scf.dat

for a in 6.50 6.55 6.60 6.65 6.70 6.75 6.80 6.85 6.90 6.95 7.00 ; do
    echo "Calcul pour celldm(1) = $a"

    cat > cdiamond.scf_${a}.in << EOF
&CONTROL
  calculation='scf',
  prefix='cdiamond',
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
  ecutwfc=45,
  ecutrho=180,
/

&ELECTRONS
  conv_thr = 1.d-8
/

ATOMIC_SPECIES
C 12.01 C_pbe_v1.2.uspp.F.UPF

ATOMIC_POSITIONS crystal
C 0.000000 0.000000 0.000000
C 0.250000 0.250000 0.250000

K_POINTS automatic
6 6 6 1 1 1
EOF

    # Exécution de Quantum ESPRESSO
    mpirun -np 1 pw.x -in cdiamond.scf_${a}.in > cdiamond.scf_${a}.out

    # Extraction de l'énergie totale (Ry) et écriture dans le fichier
    echo $a `grep ! cdiamond.scf_${a}.out | awk '{print $5}'` >> res_cdiamond.scf.dat

done

# Extraction du minimum et copie pour le calcul de structure de bandes

#read a_min E0_min < <(awk '
#NR==1 {min=$2; a=$1} 
#$2<min {min=$2; a=$1} 
#END {print a, min}

#echo "Énergie minimale (E0) : $E0_min Ry (a = $a_min a.u.)"

#echo "Copie de la structure optimisée (a = $a_min) vers $DIR_BANDS..."
#cp silicon.scf_${a_min}.in "$DIR_BANDS/"
#cp silicon.scf_${a_min}.out "$DIR_BANDS/"


# Calcul du Bulk Modulus
python3 bulk_modulus.py
