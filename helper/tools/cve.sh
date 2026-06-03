urls=(https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-1999-0524 https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2002-20001 https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2003-1567)
for url in "${urls[@]}"; do
    (http_code=$(curl -s -o /dev/null -w "%{http_code}" "$url")
    if [ "$http_code" -eq 200 ]; then
        echo "200 OK $url"
    else
        echo "$http_code ERROR $url"
    fi
    )&
done

wait