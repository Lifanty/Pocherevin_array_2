all: program.exe
	.\program.exe

program.exe: main_program.o func_replace_min.o
	gcc main_program.o func_replace_min.o -o program.exe

main_program.o: main_program.c func_replace_min.h
	gcc -c main_program.c

func_replace_min.o: func_replace_min.c func_replace_min.h
	gcc -c func_replace_min.c
