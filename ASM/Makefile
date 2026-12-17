S_FILES		= Colleen.s Grace.s Sully.s
O_FILES		= $(S_FILES:%.s=%)

all: $(O_FILES)

%: %.s
	nasm -f elf64 $^ -o $@.o
	$(CC) $@.o -o $@

clean:
	rm -rf $(O_FILES:%=%.o)

fclean: clean
	rm -rf $(O_FILES)

re: fclean all

.PHONY: all clean fclean re
