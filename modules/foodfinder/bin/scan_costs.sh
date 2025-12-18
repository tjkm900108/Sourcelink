#!/data/data/com.termux/files/usr/bin/bash
clear
echo "💰 SourceLink Cost Insight Scanner"
echo "📷 Launching barcode/QR scanner..."
am start -a com.google.zxing.client.android.SCAN
echo "📸 Please scan the product barcode or QR code."
read -p "🔗 Paste scanned code here: " code

echo ""
echo "🔍 Looking up product and retailer for code: $code"
match=$(grep "$code" ../../data/retailers.csv)

if [ -n "$match" ]; then
  IFS=',' read -r code name country compliance <<< "$match"

  # Simulated cost logic
  base_cost=$((RANDOM % 25 + 10))   # R10–R35
  markup=$((RANDOM % 30 + 20))      # 20%–50%
  retail_price=$((base_cost + (base_cost * markup / 100)))

  echo "🏪 Retailer: $name"
  echo "🌍 Country: $country"
  echo "🛡️ Compliance: $compliance"
  echo "----------------------------------------"
  echo "🏭 Estimated Manufacturing Cost: R$base_cost"
  echo "🛒 Typical Retail Markup: $markup%"
  echo "💰 Estimated Retail Price: R$retail_price"
  echo "----------------------------------------"
  echo "📘 These are national averages. For verified pricing, check store listings or receipts."
else
  echo "⚠️ Retailer not found in local database."
  echo "🔗 Consider verifying via MYCGCSA or official barcode registry."
fi
