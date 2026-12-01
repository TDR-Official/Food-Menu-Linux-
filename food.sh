#!/bin/bash


#David Lutz
#12/1/26
#Short linux script based on a linux assignment I did in class yesterday
#Ensure that the script has proper permissions (+x) before running
total=0
choice=0

while [ "$choice" != "5" ]
do
    clear

    echo -e "\e[36m===================================="
    echo "         LINUX FOOD EXPRESS"
    echo -e "====================================\e[0m"
    echo ""
    echo "  [1] Burger ............... \$8"
    echo "  [2] Pizza ................ \$10"
    echo "  [3] Fries ................ \$4"
    echo "  [4] Soda ................. \$2"
    echo "  [5] Checkout"
    echo ""
    echo "------------------------------------"
    echo -e "  Current total: \e[32m\$$total\e[0m"
    echo "------------------------------------"
    echo ""

    read -p "  Select an option: " choice
    echo ""

    if [ "$choice" = "1" ]
    then
        total=$((total + 8))
        echo "  Burger added!"

    elif [ "$choice" = "2" ]
    then
        total=$((total + 10))
        echo "  Pizza added!"

    elif [ "$choice" = "3" ]
    then
        total=$((total + 4))
        echo "  Fries added!"

    elif [ "$choice" = "4" ]
    then
        total=$((total + 2))
        echo "  Soda added!"

    elif [ "$choice" = "5" ]
    then
        clear
        echo "===================================="
        echo "           ORDER COMPLETE"
        echo "===================================="
        echo ""
        echo -e "  Total: \e[32m\$$total\e[0m"
        echo "  Thank you for your order!"
        echo ""
        echo "===================================="

    else
        echo -e "\e[31m  Invalid selection.\e[0m"
    fi

    if [ "$choice" != "5" ]
    then
        read -p "  Press Enter to continue..."
    fi
done
