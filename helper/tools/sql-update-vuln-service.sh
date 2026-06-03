#!/bin/bash
# select id, vul_id from vuln_service.product_vuln_library where org_vul_id = 'CVE-2021-41617' and vul_id = 'MVM-2021-1606940988813746185';
# UPDATE vuln_service.product_vuln_library SET `vul_id` = 'MVM-2021-1597064409371516928' WHERE org_vul_id = 'CVE-2021-41617' and vul_id = 'MVM-2021-1606940988813746185';
# select id, vul_id from vuln_service.product_vuln_library where org_vul_id = 'CVE-2021-41617' and vul_id = 'MVM-2021-1606940988813746185';
IDS=('1e8ad9b3a2284637b83caff444ba57e5' '4653dbbc16444b07a6feeab0691420bc' '6f3fb3a354564394b3bfcd1d4713480d' '9d38e625cc264b7d934281075068ec18' 'b1191a1e8c5548aaa34b2662f313cfa0' 'd25d40efc8b347fc88cb56ed8ef714b4' 'de6f630007684a2e8cb00174d803ac86' 'fd737fd1cda74a0d9c60ace2395e1ca1' 'fec2824976fd473a87ccc2906f72690b')
IP=$1
shift
TOKEN=$*
for id in ${IDS[@]}
do
    echo "=====================================================更新产品漏洞库缓存 [ID=$id]====================================================="
    curl -X GET -H  "Accept:*/*" -H  "Authorization:${TOKEN}" -H  "Request-Origion:Knife4j" -H  "Content-Type:application/x-www-form-urlencoded" "http://${IP}:7000/vuln-service/productVulnLibrary/retrieve/library/testProductVulnLibraryCacheId?id=${id}"
    echo
    echo "=====================================================查看已更新产品漏洞库缓存结果 [ID=$id]====================================================="
    curl -X GET -H  "Accept:*/*" -H  "Authorization:${TOKEN}" -H  "Request-Origion:Knife4j" -H  "Content-Type:application/x-www-form-urlencoded" "http://${IP}:7000/vuln-service/productVulnLibrary/retrieve/library/cache?keywords=${id}"
    echo
    echo "#####################################################################################################################################"
done
