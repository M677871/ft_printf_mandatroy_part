NAME    = libftprintf.a

CC      = cc
CFLAGS  = -Wall -Wextra -Werror
AR      = ar
ARFLAGS = rcs
RM      = rm -f

SRCS =  ft_printf.c ft_putchar.c ft_putnbr_base.c ft_putnbr.c \
		ft_putptr.c ft_putstr.c ft_putunbr.c ft_strlen.c

BONUS = $(SRCS:.c=.o)

OBJS        = $(SRCS:.c=.o)
OBJS_BONUS  = $(BONUS:.c=.o)

INCS    = ft_printf.h

all: $(NAME)

$(NAME): $(OBJS)
	$(AR) $(ARFLAGS) $(NAME) $(OBJS)

bonus: $(OBJS) $(OBJS_BONUS)
	$(AR) $(ARFLAGS) $(NAME) $(OBJS) $(OBJS_BONUS)

%.o: %.c $(INCS)
	$(CC) $(CFLAGS) -I . -c $< -o $@

clean:
	$(RM) $(OBJS) $(OBJS_BONUS)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re bonus
