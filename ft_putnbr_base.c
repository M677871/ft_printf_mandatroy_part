/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_putnbr_base.c                                   :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: miissa <miissa@student.42.fr>              +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/18 13:53:07 by miissa            #+#    #+#             */
/*   Updated: 2025/11/22 09:17:49 by miissa           ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int	ft_putnbr_base(unsigned long n, char *base)
{
	unsigned long	base_len;
	int				count;

	if (!base)
		return (0);
	base_len = ft_strlen(base);
	if (base_len < 2)
		return (0);
	count = 0;
	if (n >= base_len)
	{
		count += ft_putnbr_base(n / base_len, base);
		count += ft_putnbr_base(n % base_len, base);
	}
	else
		count += ft_putchar(base[n]);
	return (count);
}
