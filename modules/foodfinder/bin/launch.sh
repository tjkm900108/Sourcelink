#!/data/data/com.termux/files/usr/bin/bash
clear
cat ../../../../banners/foodfinder.txt
echo ""
echo "1) 🔍 Search by location"
echo "2) 📷 Scan barcode/QR"
read -p "Choose option: " opt

if [ "$opt" = "1" ]; then
  read -p "📍 Enter town or keyword: " query
  echo ""
  echo "🔎 Searching for healthy food outlets near '$query'..."
  echo ""
  grep -i "$query" ../../data/stores.csv | while IFS=',' read -r name loc comp contact; do
    echo "🏪 $name"
    echo "📍 Location: $loc"
    echo "🛡️ Compliance: $comp"
    echo "📞 Contact: $contact"
    echo "-----------------------------"
  done
elif [ "$opt" = "2" ]; then
  echo "📷 Launching scanner..."
  am start -a com.google.zxing.client.android.SCAN
  echo "After scanning, paste the result below."
  read -p "🔗 Scanned code: " code
  echo ""
  echo "🔍 Tracing '$code'..."
  if echo "$code" | grep -qi "gov.za\|aps\|nrcs"; then
    echo "✅ Trusted source (APS/NRCS linked)"
  else
    echo "⚠️ Unknown or unverified source"
  fi
else
  echo "❌ Invalid option"
fi
