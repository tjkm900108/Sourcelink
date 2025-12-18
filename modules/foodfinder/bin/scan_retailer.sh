#!/data/data/com.termux/files/usr/bin/bash
clear
echo "🏪 Retailer Scanner & Lookup"
echo "📷 Launching barcode/QR scanner..."
am start -a com.google.zxing.client.android.SCAN
echo "📸 Please scan the product barcode or QR code."
read -p "🔗 Paste scanned code here: " code

echo ""
echo "🔍 Looking up retailer for code: $code"
match=$(grep "$code" ../../data/retailers.csv)

if [ -n "$match" ]; then
  IFS=',' read -r code name country compliance <<< "$match"
  echo "🏪 Retailer: $name"
  echo "🌍 Country: $country"
  echo "🛡️ Compliance: $compliance"
else
  echo "⚠️ Retailer not found in local database."
  echo "🔗 Consider verifying via MYCGCSA or official barcode registry."
fi
