# fractol

A 42 school project that renders fractals (Mandelbrot and Julia sets) in a graphical window, using the MiniLibX library. It supports zooming and switching color schemes interactively.

## Fractals

```bash
./fractol mandelbrot
./fractol julia <real> <imaginary>
```

## Controls

| Action | Control |
|---|---|
| Zoom in / out | Mouse scroll |
| Change color scheme | `C` key |
| Quit | `Esc` key |

## Build

```bash
make        # builds fractol (also clones MiniLibX automatically)
make bonus  # builds fractol_bonus
make clean  # removes object files
make fclean # also removes the executables and MiniLibX
make re     # rebuilds everything
```

## Constraints

- Follows the 42 Norm
- Compiles without errors or warnings (`-Wall -Wextra -Werror`)
- Relies on `libft`, `ft_printf` and MiniLibX as graphics/internal libraries
