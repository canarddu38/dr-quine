C_FILES			= Colleen.c
O_FILES			= $(C_FILES:%.c=%)

all: $(O_FILES)

%.o: %.c
	$(CC) %^ -o $@

clean:
	rm -rf $(O_FILES)

.PHONY: all clean fclean re
