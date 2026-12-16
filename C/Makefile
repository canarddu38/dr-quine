C_FILES			= Colleen.c Grace.c Sully.c
O_FILES			= $(C_FILES:%.c=%)

all: $(O_FILES)

%: %.c
	$(CC) $^ -o $@

clean:
	rm -rf $(O_FILES)

fclean: clean

re: fclean all

.PHONY: all clean fclean re
