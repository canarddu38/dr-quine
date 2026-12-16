C_FILES			= Colleen.c
O_FILES			= $(C_FILES:%.c=%.o)

all: $(O_FILES)

%.o: %.c
	$(CC) %^ -o $($@:%.o=%)

clean:
	rm -rf $(O_FILES)

fclean: clean

re: fclean all

.PHONY: all clean fclean re
