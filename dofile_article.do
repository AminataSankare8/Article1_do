clear all

cd"/Users/ruthdogou/Documents/cours magistère/article économétrie/Donnees"

*import spss using CY07_MSU_STU_COG.sav

import excel using PISA.xls, clear firstrow sheet("Report1") cellra(A1:H82)

*global year B C D E F G H

destring litt2018, replace force
destring litt2015, replace force
destring litt2012, replace force
destring litt2009, replace force
destring litt2006, replace force
destring litt2003, replace force
destring litt2000, replace force

egen id=group(country)
reshape long litt, i(id) j(year) 

*drop litt2000

**création de code pays

replace country="Macao" if country=="Macao (China)" 
replace country= "Azerbaijan" if country=="Baku (Azerbaijan)" 
replace country="Macedonia, FYR" if country=="North Macedonia"
replace country="Kosovo" if country=="Kosovo"


*la commande kountry permet la conversion des noms des pays en codes

kountry country , from (other) stuck  		// 1ere étape: on convertit le nom brut des pays dans un format que stata comprend. Cela va nous créer une variable "_ISO3N_"	
 							
rename _ISO3N_ code_pays // On renomme  la variable _ISO3N_ en code_pays

kountry code_pays , from(iso3n) to(iso3c)  // 2eme étape: On convertit la variable que stata comprend de son format de base à un format standard international qui est "iso3c". Cela va nous créer une nouvelle variable "_ISO3C_"

drop code_pays // on supprime l'ancienne variable

rename _ISO3C_ code // On renomme notre variable _ISO3C_ en code 
distinct code // Si vous ne l'avez pas, installer la commande avec : ssc install distinct. Elle permet de compter les valeurs uniques d'une variable.

order country code 
rename code isocode // On renomme notre variable code en isocode 

tab country if isocode=="" // On regarde s'il y a des pays qui n'ont pas d'isocode

replace isocode="KSV" if country=="Kosovo" // On ajoute l'isocode du Kosovo

tab country if isocode=="" // On verifie une dernière fois que tous les pays ont un isocode.

order country isocode year

*duplicates list id

*foreach i=2000/2018{
*destring `i' , replace force                    
*}

*egen id=group(country)

*br

preserve

import excel using PISA.xls, clear first sheet("Report3") cellra(A1:H82)

*foreach i=2000/2018{
*destring math`i' , replace force                    
*}


destring math2018, replace force
destring math2015, replace force
destring math2012, replace force
destring math2009, replace force
destring math2006, replace force
destring math2003, replace force
destring math2000, replace force

egen id = group(country)
reshape long math, i(id) j(year) 

**création de code pays

replace country="Macao" if country=="Macao (China)" 
replace country= "Azerbaijan" if country=="Baku (Azerbaijan)" 
replace country="Macedonia, FYR" if country=="North Macedonia"
replace country="Kosovo" if country=="Kosovo"


*la commande kountry permet la conversion des noms des pays en codes

kountry country , from (other) stuck  		// 1ere étape: on convertit le nom brut des pays dans un format que stata comprend. Cela va nous créer une variable "_ISO3N_"	
 							
rename _ISO3N_ code_pays // On renomme  la variable _ISO3N_ en code_pays

kountry code_pays , from(iso3n) to(iso3c)  // 2eme étape: On convertit la variable que stata comprend de son format de base à un format standard international qui est "iso3c". Cela va nous créer une nouvelle variable "_ISO3C_"

drop code_pays // on supprime l'ancienne variable

rename _ISO3C_ code // On renomme notre variable _ISO3C_ en code 
distinct code // Si vous ne l'avez pas, installer la commande avec : ssc install distinct. Elle permet de compter les valeurs uniques d'une variable.

order country code 
rename code isocode // On renomme notre variable code en isocode 

tab country if isocode=="" // On regarde s'il y a des pays qui n'ont pas d'isocode

replace isocode="KSV" if country=="Kosovo" // On ajoute l'isocode du Kosovo

tab country if isocode=="" // On verifie une dernière fois que tous les pays ont un isocode.

order country isocode year


*drop math2000

tempfile base
save `base'



restore



merge m:m id isocode using `base'
drop _merge

*reshape long math, i(id) j(year) 

**Fusionner la troisième feuille 

preserve
import excel using PISA.xls, clear first sheet("Report5") cellra(A1:H82)

*foreach i=2000/2018{
*destring math`i' , replace force                    
*}


destring sces2018, replace force
destring sces2015, replace force
destring sces2012, replace force
destring sces2009, replace force
destring sces2006, replace force
destring sces2003, replace force
destring sces2000, replace force

egen id = group(country)
reshape long sces, i(id) j(year) 

**création de code pays

replace country="Macao" if country=="Macao (China)" 
replace country= "Azerbaijan" if country=="Baku (Azerbaijan)" 
replace country="Macedonia, FYR" if country=="North Macedonia"
replace country="Kosovo" if country=="Kosovo"


*la commande kountry permet la conversion des noms des pays en codes

kountry country , from (other) stuck  		// 1ere étape: on convertit le nom brut des pays dans un format que stata comprend. Cela va nous créer une variable "_ISO3N_"	
 							
rename _ISO3N_ code_pays // On renomme  la variable _ISO3N_ en code_pays

kountry code_pays , from(iso3n) to(iso3c)  // 2eme étape: On convertit la variable que stata comprend de son format de base à un format standard international qui est "iso3c". Cela va nous créer une nouvelle variable "_ISO3C_"

drop code_pays // on supprime l'ancienne variable

rename _ISO3C_ code // On renomme notre variable _ISO3C_ en code 
distinct code // Si vous ne l'avez pas, installer la commande avec : ssc install distinct. Elle permet de compter les valeurs uniques d'une variable.

order country code 
rename code isocode // On renomme notre variable code en isocode 

tab country if isocode=="" // On regarde s'il y a des pays qui n'ont pas d'isocode

replace isocode="KSV" if country=="Kosovo" // On ajoute l'isocode du Kosovo

tab country if isocode=="" // On verifie une dernière fois que tous les pays ont un isocode.

order country isocode year


*drop math2000

tempfile base
save `base'



restore



merge m:m id isocode using `base'
drop _merge




