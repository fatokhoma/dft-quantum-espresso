]633;E;echo "=== Version QE ===";2f1644c4-6281-49e2-8aa8-4020f95d9803]633;C=== Version QE ===
     Program PWSCF v.7.4 starts on 18Aug2026 at 11:25:13 

=== Paramètres numériques (ecutwfc, ecutrho, K_POINTS) ===
--- calcul/beta_sic/Bands_gap/beta_sic.scf.in
  ibrav=2,
  celldm(1)=8.5,
  ecutwfc=38,
  ecutrho=152,
K_POINTS automatic
6 6 6 1 1 1
--- calcul/c_diamond/Bands_gap/cdiamond.scf.in
  ibrav=2,
  celldm(1)=7,
  ecutwfc=45,
  ecutrho=180,
K_POINTS automatic
6 6 6 1 1 1
--- calcul/NaCl/Bands_gap/NaCl.scf.in
  ibrav=2,
  celldm(1)=11.0,
  ecutwfc=40,
  ecutrho=160,
K_POINTS automatic
6 6 6 1 1 1
--- calcul/silicon/Bands_gap/silicon.scf.in
  ibrav=2,
  celldm(1)=10.5,
  ecutwfc=30,
  ecutrho=120,
K_POINTS automatic
6 6 6 1 1 1
--- calcul/NaCl/DOS/NaCl.scf.in
  ibrav=2,
  celldm(1)=11.0,
  ecutwfc=40,
  ecutrho=160,
K_POINTS automatic
6 6 6 1 1 1

=== Paramètres de Birch-Murnaghan ===
--- calcul/GaAs/ground_energy/Birch_Murnaghan_Parameters.txt
--------------------------------
Résultats Birch-Murnaghan
--------------------------------
a0 = 5.753014 Å
a0 = 10.871620 bohr
V0 = 47.602114 Å^3
B0 = 411.902035 GPa
B0' = 4.585757
E0 = -296.1766810958 Ry
--- calcul/NaCl/ground_energy/Birch_Murnaghan_Parameters.txt
--------------------------------
Résultats Birch-Murnaghan
--------------------------------
a0 = 5.702725 Å
a0 = 10.776588 bohr
V0 = 46.364672 Å^3
B0 = 160.644171 GPa
B0' = 4.481570
E0 = -129.9787357161 Ry

=== Niveaux HOMO / LUMO ===
calcul/beta_sic/Bands_gap/beta_sic.scf.out:     highest occupied level (ev):     8.2239
calcul/beta_sic/ground_energy/beta_sic.scf_10.5.out:     highest occupied level (ev):     2.3776
calcul/beta_sic/ground_energy/beta_sic.scf_10.out:     highest occupied level (ev):     3.4709
calcul/beta_sic/ground_energy/beta_sic.scf_11.5.out:     highest occupied level (ev):     0.6950
calcul/beta_sic/ground_energy/beta_sic.scf_11.out:     highest occupied level (ev):     1.4629
calcul/beta_sic/ground_energy/beta_sic.scf_6.5.out:     highest occupied level (ev):    21.0296
calcul/beta_sic/ground_energy/beta_sic.scf_6.out:     highest occupied level (ev):    26.5330
calcul/beta_sic/ground_energy/beta_sic.scf_7.5.out:     highest occupied level (ev):    13.2690
calcul/beta_sic/ground_energy/beta_sic.scf_7.out:     highest occupied level (ev):    16.6862
calcul/beta_sic/ground_energy/beta_sic.scf_8.5.out:     highest occupied level (ev):     8.2239
calcul/beta_sic/ground_energy/beta_sic.scf_8.out:     highest occupied level (ev):    10.4972
calcul/beta_sic/ground_energy/beta_sic.scf_9.5.out:     highest occupied level (ev):     4.7779
calcul/beta_sic/ground_energy/beta_sic.scf_9.out:     highest occupied level (ev):     6.3429
calcul/c_diamond/Bands_gap/cdiamond.scf.out:     highest occupied level (ev):    11.1052
calcul/c_diamond/ground_energy/cdiamond.scf_10.5.out:     highest occupied level (ev):    -0.8733
calcul/c_diamond/ground_energy/cdiamond.scf_10.out:     highest occupied level (ev):    -0.0677
calcul/c_diamond/ground_energy/cdiamond.scf_11.5.out:     highest occupied level (ev):    -2.0813
calcul/c_diamond/ground_energy/cdiamond.scf_11.out:     highest occupied level (ev):    -1.5327
calcul/c_diamond/ground_energy/cdiamond.scf_6.5.out:     highest occupied level (ev):    15.0314
calcul/c_diamond/ground_energy/cdiamond.scf_6.out:     highest occupied level (ev):    20.1056
calcul/c_diamond/ground_energy/cdiamond.scf_7.5.out:     highest occupied level (ev):     8.0312
calcul/c_diamond/ground_energy/cdiamond.scf_7.out:     highest occupied level (ev):    11.1052
calcul/c_diamond/ground_energy/cdiamond.scf_8.5.out:     highest occupied level (ev):     3.6772
calcul/c_diamond/ground_energy/cdiamond.scf_8.out:     highest occupied level (ev):     5.6034
calcul/c_diamond/ground_energy/cdiamond.scf_9.5.out:     highest occupied level (ev):     0.9206
calcul/c_diamond/ground_energy/cdiamond.scf_9.out:     highest occupied level (ev):     2.1455
calcul/GaAs/ground_energy/GaAs.scf_10.0.out:     highest occupied level (ev):     9.2519
calcul/GaAs/ground_energy/GaAs.scf_10.1.out:     highest occupied level (ev):     8.8166
calcul/GaAs/ground_energy/GaAs.scf_10.2.out:     highest occupied level (ev):     8.3994
calcul/GaAs/ground_energy/GaAs.scf_10.3.out:     highest occupied level (ev):     7.9990
calcul/GaAs/ground_energy/GaAs.scf_10.4.out:     highest occupied level (ev):     7.6149
calcul/GaAs/ground_energy/GaAs.scf_10.5.out:     highest occupied level (ev):     7.2459
calcul/GaAs/ground_energy/GaAs.scf_10.682.out:     highest occupied level (ev):     6.6650
calcul/GaAs/ground_energy/GaAs.scf_10.6.out:     highest occupied level (ev):     6.8916
calcul/GaAs/ground_energy/GaAs.scf_10.7.out:     highest occupied level (ev):     6.5511
calcul/GaAs/ground_energy/GaAs.scf_10.8.out:     highest occupied level (ev):     6.2239
calcul/GaAs/ground_energy/GaAs.scf_10.9.out:     highest occupied level (ev):     5.9091
calcul/GaAs/ground_energy/GaAs.scf_11.0.out:     highest occupied level (ev):     5.6063
calcul/NaCl/Bands_gap/NaCl.scf.out:     highest occupied level (ev):     0.3104
calcul/NaCl/DOS/NaCl.nscf.out:     highest occupied, lowest unoccupied level (ev):     0.3254    5.0861
calcul/NaCl/DOS/NaCl.scf.out:     highest occupied level (ev):     0.3104
calcul/NaCl/ground_energy/NaCl.scf_10.0.out:     highest occupied level (ev):     2.5934
calcul/NaCl/ground_energy/NaCl.scf_10.1.out:     highest occupied level (ev):     2.3133
calcul/NaCl/ground_energy/NaCl.scf_10.2.out:     highest occupied level (ev):     2.0458
calcul/NaCl/ground_energy/NaCl.scf_10.3.out:     highest occupied level (ev):     1.7915
calcul/NaCl/ground_energy/NaCl.scf_10.4.out:     highest occupied level (ev):     1.5488
calcul/NaCl/ground_energy/NaCl.scf_10.5.out:     highest occupied level (ev):     1.3173
calcul/NaCl/ground_energy/NaCl.scf_10.6.out:     highest occupied level (ev):     1.0964
calcul/NaCl/ground_energy/NaCl.scf_10.776588.out:     highest occupied level (ev):     0.3104
calcul/NaCl/ground_energy/NaCl.scf_10.7.out:     highest occupied level (ev):     0.8858
calcul/NaCl/ground_energy/NaCl.scf_10.8.out:     highest occupied level (ev):     0.6851
calcul/NaCl/ground_energy/NaCl.scf_10.9.out:     highest occupied level (ev):     0.4933
calcul/NaCl/ground_energy/NaCl.scf_11.0.out:     highest occupied level (ev):     0.3103
calcul/silicon/Bands_gap/silicon.scf.out:     highest occupied level (ev):     5.3738
calcul/silicon/ground_energy/silicon.scf_10.5.out:     highest occupied level (ev):     5.3738
calcul/silicon/ground_energy/silicon.scf_10.8.out:     highest occupied level (ev):     4.5871
calcul/silicon/ground_energy/silicon.scf_10.out:     highest occupied level (ev):     6.8892
calcul/silicon/ground_energy/silicon.scf_11.out:     highest occupied level (ev):     4.1073
calcul/silicon/ground_energy/silicon.scf_8.5.out:     highest occupied level (ev):    13.6287
calcul/silicon/ground_energy/silicon.scf_9.2.out:     highest occupied level (ev):     9.9893
calcul/silicon/ground_energy/silicon.scf_9.5.out:     highest occupied level (ev):     8.7139
