set -e
S=mannattravels-site.onrender.com
O=mannattravels.site
W=https://wazap.lt/w/qp9pev
for f in index.html policies.html styles.css logo.svg whatsapp.svg sitemap.xml; do curl -fsSL "https://$S/$f" -o "$f"; done
D=${VERCEL_PROJECT_PRODUCTION_URL}
awk '/<!-- Google tag/{k=1} /<\/head>/{k=0} !k' index.html > t && mv t index.html
for f in index.html policies.html sitemap.xml; do sed -i -e "s#https://tapwachat.com/r/mannat?s=$O#$W#g" -e "s#https://tapwachat.com/r/mannat#$W#g" -e "s#$O#$D#g" "$f"; done
! grep -q "googletag\|GTM-\|AW-[0-9]\|tapwachat\|promediawa\|$O" index.html policies.html
test $(grep -c "$W" index.html) -ge 5
grep -q "https://$D/" index.html
printf 'User-agent: *\nAllow: /\nSitemap: https://%s/sitemap.xml\n' "$D" > robots.txt
if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
rm -f build.sh tag-*.sh
echo BUILD-OK $D
