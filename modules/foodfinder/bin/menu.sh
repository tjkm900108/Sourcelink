#!/data/data/com.termux/files/usr/bin/bash
clear
cat ../../../../banners/foodfinder.txt
echo ""
echo "🍎 SourceLink: Healthy Food Finder"
echo "----------------------------------------"
echo "1) 🔍 Search by location"
echo "2) 📷 Scan barcode/QR to trace source"
echo "3) 🧾 Scan & verify product label (MYCGCSA)"
echo "4) 🏪 Identify retailer (SA + Global)"
echo "5) 💰 View cost insights + currency conversion"
echo "0) 🔙 Back to main menu"
echo "----------------------------------------"
read -p "Choose an option: " opt

case $opt in
  1)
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
    ;;
  2)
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
    ;;
  3)
    bash modules/foodfinder/bin/check_label.sh
    ;;
  4)
    bash modules/foodfinder/bin/scan_retailer.sh
    ;;
  5)
    bash modules/foodfinder/bin/scan_costs.sh
    ;;
  0)
    bash ~/MELLOGRAM/sourcelink/sourcelink.sh
    ;;
  *)
    echo "❌ Invalid option"
    ;;
esac
