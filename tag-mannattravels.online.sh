set -e
test $(grep -c '</head>' index.html) -eq 1
if grep -q 'googletagmanager' index.html; then echo 'tag already present'; exit 1; fi
cat > /tmp/tag.html <<'TAG'
<!-- Google tag - locked to mannattravels.online -->
<script>
(function () {
  var h = location.hostname;
  if (h !== 'mannattravels.online' && h !== 'www.mannattravels.online') return;
  var s = document.createElement('script'); s.async = true;
  s.src = 'https://www.googletagmanager.com/gtm.js?id=GTM-MMP9LK86';
  document.head.appendChild(s);
  window.dataLayer = window.dataLayer || [];
  window.gtag = function () { dataLayer.push(arguments); };
  gtag('js', new Date());
  document.addEventListener('click', function (e) {
    var a = e.target && e.target.closest ? e.target.closest('a[href^="https://wazap.lt/w/qp9pev"]') : null;
    if (!a) return;
    gtag('event', 'conversion', {'send_to': 'AW-18598313873/oVCfCPCJucwdEJH_rqRF', 'value': 1.0, 'currency': 'INR', 'transport_type': 'beacon'});
  });
})();
</script>
TAG
awk 'FNR==NR{t=t $0 "\n"; next} /<\/head>/{printf "%s", t} {print}' /tmp/tag.html index.html > /tmp/out.html
mv /tmp/out.html index.html
grep -q "AW-18598313873/oVCfCPCJucwdEJH_rqRF" index.html
grep -q "GTM-MMP9LK86" index.html
rm -f tag.sh
echo TAG-OK
