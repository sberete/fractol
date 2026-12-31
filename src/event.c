/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   event.c                                            :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: sxriimu <sxriimu@student.42.fr>            +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/02/09 15:12:46 by sberete           #+#    #+#             */
/*   Updated: 2025/03/07 19:12:59 by sxriimu          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "fractol.h"

static int	close_mlx(t_data *fractol)
{
	mlx_destroy_window(fractol->mlx, fractol->win);
	mlx_destroy_image(fractol->mlx, fractol->img.img_ptr);
# ifndef __APPLE__
	mlx_destroy_display(fractol->mlx);
	free(fractol->mlx);
# endif
	exit(0);
}

int	key_func(int keycode, void *param)
{
	t_data	*ap;

	ap = (t_data *)param;
	if (keycode == KEY_ESC)
		close_mlx(ap);
	else if (keycode == KEY_C)
	{
		ap->color_scheme = (ap->color_scheme + 1) % 3;
		render(ap);
	}
	return (0);
}

int	mouse_func(int button, int x, int y, void *param)
{
	t_data	*fractol;

	fractol = (t_data *)param;
	(void)x;
	(void)y;
	if (button == 4)
		fractol->zoom *= 0.90;
	else if (button == 5)
		fractol->zoom *= 1.10;
	render(fractol);
	return (0);
}

int	hook_func(t_data *ap)
{
	close_mlx(ap);
	return (0);
}
