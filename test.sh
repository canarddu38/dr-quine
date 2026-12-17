#!/usr/bin/env bash

make -C C
make -C ASM

# Colleen
printf "\e[0;32mTest 1: Colleen\e[0m\n"
./C/Colleen > test.txt; diff test.txt ./C/Colleen.c && printf "C:   \e[0;32mSuccess\e[0m\n"
./ASM/Colleen > test.txt; diff test.txt ./ASM/Colleen.s && printf "ASM: \e[0;32mSuccess\e[0m\n"

# Grace
printf "\n\e[0;32mTest 2: Grace\e[0m\n"
./C/Grace; diff Grace_kid.c ./C/Grace.c && printf "C:   \e[0;32mSuccess\e[0m\n"
./ASM/Grace; diff Grace_kid.s ./ASM/Grace.s && printf "ASM: \e[0;32mSuccess\e[0m\n"

# Sully
printf "\n\e[0;32mTest 3: Sully\e[0m\n"
./C/Sully; diff ./C/Sully.c Sully_0.c;  diff ./C/Sully.c Sully_1.c; diff ./C/Sully.c Sully_2.c;  diff ./C/Sully.c Sully_3.c || printf "C:   \e[0;32mSuccess\e[0m\n"
./ASM/Sully; diff ./ASM/Sully.s Sully_0.s;  diff ./ASM/Sully.s Sully_1.s; diff ./ASM/Sully.s Sully_2.s;  diff ./ASM/Sully.s Sully_3.s || printf "ASM: \e[0;32mSuccess\e[0m\n"
