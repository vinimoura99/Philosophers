NAME = philo

CC = gcc
CFLAGS = -Wall -Wextra -Werror -pthread -g
INCLUDES = -I .

OBJ_DIR = obj

SRC = src/main.c src/dinner.c src/monitoring.c \
      utils/parsing.c utils/utils.c utils/init.c \
      sync/safe_functions.c sync/synchro_utils.c sync/getters_setters.c sync/write.c

OBJS = $(patsubst %.c,$(OBJ_DIR)/%.o,$(SRC))

all: ascii $(NAME)

$(NAME): $(OBJS)
	@$(CC) $(CFLAGS) $(INCLUDES) $(OBJS) -o $(NAME)
	@echo ""
	@echo "✅ Compilation complete!"
	@echo ""

# Regra genérica para criar .o dentro de obj/
$(OBJ_DIR)/%.o: %.c philo.h
	@mkdir -p $(dir $@)
	@$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	@rm -rf $(OBJ_DIR)
	@echo "🧹 Object files cleaned."

fclean: clean
	@rm -f $(NAME)
	@echo "🔥 Executable removed."

re: fclean all

ascii:
	@echo ""
	@echo ":::::::::  :::    ::: ::::::::::: :::        ::::::::   ::::::::   ::::::::  :::::::::  :::    ::: :::::::::: :::::::::   ::::::::  "
	@echo ":+:    :+: :+:    :+:     :+:     :+:       :+:    :+: :+:    :+: :+:    :+: :+:    :+: :+:    :+: :+:        :+:    :+: :+:    :+: "
	@echo "+:+    +:+ +:+    +:+     +:+     +:+       +:+    +:+ +:+        +:+    +:+ +:+    +:+ +:+    +:+ +:+        +:+    +:+ +:+        "
	@echo "+#++:++#+  +#++:++#++     +#+     +#+       +#+    +:+ +#++:++#++ +#+    +:+ +#++:++#+  +#++:++#++ +#++:++#   +#++:++#:  +#++:++#++ "
	@echo "+#+        +#+    +#+     +#+     +#+       +#+    +#+        +#+ +#+    +#+ +#+        +#+    +#+ +#+        +#+    +#+        +#+ "
	@echo "+#        #+#    #+#     #+#     #+#       #+#    #+# #+#    #+# #+#    #+# #+#        #+#    #+# #+#        #+#    #+# #+#    #+# "
	@echo "###        ###    ### ########### ########## ########   ########   ########  ###        ###    ### ########## ###    ###  ########  "
	@echo ""
	@echo ""

.PHONY: all clean fclean re ascii