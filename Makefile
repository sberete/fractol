CC = cc
CFLAGS = -Werror -Wextra -Wall -MMD -g3 -fPIC
SRC_DIR = src
SRC_DIR_BONUS = src_bonus
OBJ_DIR = objs
OBJ_DIR_BONUS = objs_bonus
LIBPRINTF = lib/ft_printf/lib/libprintf.a
LIBFT = lib/libft/lib/libft.a

UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
MLX = minilibx-macos
MLXFLAGS = -L$(MLX) -lmlx -framework OpenGL -framework AppKit
else
MLX = minilibx-linux
MLXFLAGS = -L$(MLX) -lmlx -lXext -lX11 -lm
endif

INCLUDES = -Iincludes -I./lib/ft_printf/includes -I./lib/libft/includes -I./$(MLX)

SRCS = $(shell find $(SRC_DIR) -name '*.c')
SRCS_BONUS = $(shell find $(SRC_DIR_BONUS) -name '*_bonus.c')
OBJS = $(addprefix $(OBJ_DIR)/,$(addsuffix .o,$(notdir $(basename $(SRCS)))))
OBJS_BONUS = $(addprefix $(OBJ_DIR_BONUS)/,$(addsuffix .o,$(notdir $(basename $(SRCS_BONUS)))))

DEPENDS = $(OBJS:.o=.d)

NAME = fractol
NAME_BONUS = fractol_bonus
-include $(DEPEND)

.PHONY: all
all: $(MLX) $(NAME)

.PHONY: bonus
bonus: $(MLX) $(NAME_BONUS)

$(NAME): $(OBJS) $(LIBPRINTF) $(LIBFT)
			$(MAKE) -C $(MLX)
			$(CC) $^ -o $@ $(MLXFLAGS)

$(NAME_BONUS): $(OBJS_BONUS) $(LIBPRINTF) $(LIBFT)
			$(MAKE) -C $(MLX)
			$(CC) $^ -o $@ $(MLXFLAGS)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DIR)
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

$(OBJ_DIR_BONUS)/%.o: $(SRC_DIR_BONUS)/%.c | $(OBJ_DIR_BONUS)
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

$(OBJ_DIR_BONUS):
	mkdir -p $(OBJ_DIR_BONUS)

$(LIBPRINTF):
	$(MAKE) -C lib/ft_printf

$(LIBFT):
	$(MAKE) -C lib/libft

ifeq ($(UNAME_S),Darwin)
$(MLX):
	@echo "MiniLibX for macOS is missing."
	@echo "Download minilibx_opengl.tgz from the project page on the intra, unpack it"
	@echo "here and rename the folder $(MLX) (see the Build section of the README)."
	@exit 1
else
$(MLX):
	git clone https://github.com/42Paris/minilibx-linux.git $@
endif

.PHONY: clean
clean:
	rm -rf $(OBJ_DIR)
	rm -rf $(OBJ_DIR_BONUS)
	$(MAKE) -C lib/ft_printf clean
	$(MAKE) -C lib/libft clean
ifneq ($(UNAME_S),Darwin)
	rm -rf $(MLX)
endif

.PHONY: fclean
fclean: clean
	rm -rf $(NAME)
	rm -rf $(NAME_BONUS)
ifneq ($(UNAME_S),Darwin)
	rm -rf $(MLX)
endif
	$(MAKE) -C lib/ft_printf fclean
	$(MAKE) -C lib/libft fclean

.PHONY:
re: fclean all
