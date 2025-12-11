#!/data/data/com.termux/files/usr/bin/bash
clear
echo "🌐 MELLOGRAM presents: SourceLink Suite"
echo "Choose a module:"
echo "1) 🍎 Healthy Food Finder"
echo "2) 🚨 VacancyCheck SA"
read -p "Enter choice: " choice
case $choice in
  1) bash modules/foodfinder/bin/launch.sh ;;
  2) bash modules/vacancycheck/bin/launch.sh ;;
  *) echo "Invalid option." ;;
esac
