#!/bin/bash
# powyzsza linijka (shebang) informuje system,
# ze skrypt ma by uruchamiany przy uzyciu interpretera Bash

# Petla nieskonczona umozliwiajaca wielokrotne wykonanie obliczen
while true
do

	# pobranie peirwszej liczby od uytkownika
	echo "Podaj a:"
	read a

	# pobranie rodzaju dzialania arytmetycznego
	echo "Podaj dzialanie (+ - * / %) : "
	read op

	# pobranie drugiej liczby od uzytkownia
	echo "Podaj b: "
	read b

	# Instrukcja case wybiera odpowiednie dzialanie
	# w zaleznosci od operatora podanego przez uzytkownika

	case "$op" in
	+)
	# dodawanie
	 echo "Wynik: $((a+b))" ;;
	-)
	# odejmowanie
	 echo "wynik: $((a-b))" ;;

	\*)
	# mnozenie
	 echo "Wynik: $((a*b))" ;;
	/)
	# Dzielenie - sprawdzenie, czy dzielnik nie jest zerem
		if [ "$b" -eq 0 ]; then
			echo "Blad: dzielenie przez zero"
		else
			echo "Wynik (cakowity): $((a/b))"
			echo "Reszta: $((a%b))"
		fi
		;;
	%)
	# operacja modulo - rowniez zabezpieczona przed zerem
		if [ "$b" -eq 0 ]; then
			echo "Blad modulo przez zero"
		else
			echo "Wynik $((a%b))"
		fi
		;;
	*)
	# obsluga nieznanego operatora
	 echo "Nieznane dzialanie" ;;
	esac

	# zapytanie uzytkownia, czy chce wykonac kolejne obliczenie
	echo "Czy chcesz wykonac kolejne obliczenie? (t/n)"
	read wybor
	if [ "$wybor" != "t" ]; then
		break
	fi
done

#koniec programu
