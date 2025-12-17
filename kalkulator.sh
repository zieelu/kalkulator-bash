#!/bin/bash

while true
do

	echo "Podaj a:"
	read a
	echo "Podaj dzialanie (+ - * / %) : "
	read op
	echo "Podaj b: "
	read b

	case "$op" in
	+) echo "Wynik: $((a+b))" ;;
	-) echo "wynik: $((a-b))" ;;
	\*) echo "Wynik: $((a*b))" ;;
	/)
		if [ "$b" -eq 0 ]; then
			echo "Blad: dzielenie przez zero"
		else
			echo "Wynik (cakowity): $((a/b))"
			echo "Reszta: $((a%b))"
		fi
		;;
	%)
		if [ "$b" -eq 0 ]; then
			echo "Blad modulo przez zero"
		else
			echo "Wynik $((a%b))"
		fi
		;;
	*) echo "Nieznane dzialanie" ;;
	esac

	echo "Czy chcesz wykonac kolejne obliczenie? (t/n)"
	read wybor
	if [ "$wybor" != "t" ]; then
		break
	fi
done

