#!/bin/bash

#ingresa tu api key aqui
apik=""

case $1 in
 -help)
   echo "https://search.criminalip.io/ \n sh criminalip.sh [flag] \n\n Este es un script con casi todas las funciones de la API, te invito a chequear la documentacion. \n\n -account:  datos de la cuenta \n -report: reporte de la ip \n -rsummary: sumario de la ip \n -summary: otro sumario de la ip \n -search: busca un asset ssh,ftp,smtp \n -vpn: info sobre las vpns \n -hosting: info sobre el hosting \n -malicious: detalles maliciosos \n -privacy: info sobre la privacidad \n -dns: info sobre los domain name servers \n -suspicious: info sospechosa \n -banner: info sobre el banner \n -banners: info sobre los banners \n -domain: info sobre el dominio \n -personal: info personal \n -id: info sobre el id \n -status: estado \n -domainscan: scanea el dominio \n -private: info privada \n -lilreport: reporte resumido \n -lilscan: scan resumido \n -quickhash: muestra un has rapido \n -quickmalicious: muestra un resumen malicioso \n -quickreport: reporte resumido \n -exploit: info sobre la cve-xxx-xxxx \n -ipdata: data de la ip \n -ipsum: sumario de la ip \n"
   ;;
 -account)
   curl --location --request POST "https://api.criminalip.io/v1/user/me" -H "x-api-key: $apik" -d "" | jq -C
 ;;
 -report)
   read -p "ip >" ip
   curl --location --request GET "https://api.criminalip.io/v1/asset/ip/report?ip=$ip&full=true" --header "x-api-key: $apik" | jq -C
 ;;
 -rsummary)
   read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/asset/ip/report/summary?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -summary)
   read -p "ip >" ip
   curl --location --request GET "https://api.criminalip.io/v1/asset/ip/summary?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -search)
   read -p "asset >" asset
   curl --location --request GET "https://api.criminalip.io/v1/asset/search?query=$asset&offset=0" --header "x-api-key: $apik" | jq -C
 ;;
 -vpn)
   read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/ip/vpn?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -hosting)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/ip/hosting?ip=$ip&full=true" --header "x-api-key: $apik" | jq -C
 ;;
 -malicious)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v2/feature/ip/malicious-info?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -privacy)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/feature/ip/privacy-threat?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -dns)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/feature/ip/is_safe_dns_server?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -suspicious)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v2/feature/ip/suspicious-info?ip=$ip" --header "x-api-key: $apik" | jq -C
 ;;
 -banner)
  read -p "asset >" asset
  curl --location --request GET "https://api.criminalip.io/v1/banner/search?query=$asset&offset=0" --header "x-api-key: $apik" | jq -C
 ;;
 -banners)
  read -p "asset >" asset
  curl --location --request GET "https://api.criminalip.io/v1/banner/stats?query=$asset" --header "x-api-key: $apik" | jq -C
 ;;
 -domain)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/reports?query=$domain&offset=0" --header "x-api-key: $apik" | jq -C
 ;;
 -personal)
  curl --location --request GET "https://api.criminalip.io/v1/domain/reports/personal?offset=0&show_public=true&show_private=true&scan_type=full" --header "x-api-key: $apik" | jq -C
 ;; 
 -id)
  read -p "7digits id>" id
  curl --location --request GET "https://api.criminalip.io/v2/domain/report/$id" --header "x-api-key: $apik" | jq -C
 ;; 
 -status)
  read -p "5digits id>" id
  curl --location --request GET "https://api.criminalip.io/v1/domain/status/$id" --header "x-api-key: $apik" | jq -C
 ;;
 -domainscan)
  read -p "domain >" domain
  curl --location --request POST "https://api.criminalip.io/v1/domain/scan" --header "x-api-key: $apik" --form 'query=$domain' | jq -C
 ;;
 -private)
  read -p "domain >" domain
  curl --location --request POST "https://api.criminalip.io/v1/domain/scan/private" --header "x-api-key: $apik" --form 'query="$domain"' | jq -C
 ;;
 -lilreport)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/lite/reports?query=$domain&offset=0" --header "x-api-key: $apik" | jq -C
 ;;
 -lilscan)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/lite/scan?query=$domain" --header "x-api-key: $apik" | jq -C
 ;;
 -quickhash)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/quick/hash/view?domain=$domain" --header "x-api-key: $apik" | jq -C
  ;;
 -quickmalicious)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/quick/malicious/view?domain=$domain" --header "x-api-key: $apik" | jq -C
  ;;
 -quicktrusted)
  read -p "domain >" domain
  curl --location --request GET "https://api.criminalip.io/v1/domain/quick/trusted/view?domain=$domain" --header "x-api-key: $apik" | jq -C
  ;;
 -exploit)
  read -p "exploit >" exploit
  curl --location --request GET "https://api.criminalip.io/v1/exploit/search?query=cve_id:$exploit&offset=10" --header "x-api-key: $apik" | jq -C
  ;;
 -ipdata)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/ip/data?ip=$ip&full=true" --header "x-api-key: $apik" | jq -C
  ;;
 -ipsum)
  read -p "ip >" ip
  curl --location --request GET "https://api.criminalip.io/v1/ip/summary?ip=$ip" --header "x-api-key: $apik" | jq -C
  ;;
 *)
   echo "opcion incorrecta"
 ;;
esac
