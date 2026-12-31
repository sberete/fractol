# fract-ol

A fractal explorer in C, drawn pixel by pixel with MiniLibX: the Mandelbrot set, four Julia sets, and a Burning Ship variant in the bonus binary. Scroll to zoom, press a key to change colours.

![The Mandelbrot set, default colours](assets/mandelbrot.png)

## What it draws

| Command | What you get |
| --- | --- |
| `./fractol mandelbrot` | The Mandelbrot set: `z` starts at 0, `c` is the pixel |
| `./fractol julia 1` | Julia set for `c = 0.285 + 0.01i` |
| `./fractol julia 2` | Julia set for `c = -0.7 + 0.27015i` |
| `./fractol julia 3` | Julia set for `c = -0.8 + 0.156i` |
| `./fractol julia 4` | Julia set for `c = 0.37 - 0.2i` |
| `./fractol_bonus burningship` | Burning Ship: same loop, with the absolute value of both parts taken before each square |

Anything else prints the list of valid arguments and exits.

## Controls

| Action | `fractol` | `fractol_bonus` |
| --- | --- | --- |
| Zoom in / out | Scroll up / down, `zoom x 0.90` and `x 1.10` | Same, but zoomed at the cursor |
| Move the view | Not available | Arrow keys |
| Change colours | `C`, three schemes in a loop | `C`, three other schemes |
| Quit | `Esc` or the window's close button | Same |

## Gallery

| Julia, `c = 0.285 + 0.01i` | Julia, `c = -0.8 + 0.156i` |
| --- | --- |
| ![Julia set 1](assets/julia-1.png) | ![Julia set 3](assets/julia-3.png) |

| Burning Ship (bonus) | Mandelbrot, white colour scheme |
| --- | --- |
| ![Burning Ship](assets/burning-ship.png) | ![Mandelbrot in the white scheme](assets/color-scheme-white.png) |

Zooming in, one scroll step at a time:

![Zooming into a Julia set](assets/zoom.gif)

## Build

### Linux

Needs a C compiler, `make`, and the X11 development headers:

```bash
sudo apt install libx11-dev libxext-dev
```

MiniLibX for Linux is cloned by the Makefile on the first build, so that first `make` needs network access.

### macOS

macOS has no X11, and 42's macOS MiniLibX is handed out on the intra rather than published on GitHub, so the Makefile does not fetch it. Download the macOS archive from the project page (`minilibx_macos_opengl.tar`), then:

```bash
mkdir minilibx-macos
tar xf ~/Downloads/minilibx_macos_opengl.tar -C minilibx-macos --strip-components=1
make
```

`make` detects macOS, builds that library into `minilibx-macos/libmlx.a` and links it with `-framework OpenGL -framework AppKit`. The compiler ships with the Xcode Command Line Tools (`xcode-select --install`).

The sources are portable: the key codes and the destroy event are defined for both systems in the two headers, and `mlx_destroy_display`, which only the Linux MiniLibX has, is compiled out on macOS.

### Both

```bash
make          # builds ./fractol
make bonus    # builds ./fractol_bonus
make clean    # removes object files
make fclean   # removes objects, binaries and the Linux MiniLibX clone
make re       # full rebuild
```

## How it works

Every pixel is a point of the complex plane: the 800x800 window maps to a square 4 units wide, centred on the origin, scaled by the current zoom. For each point the program iterates `z = z² + c` and counts how many steps it takes before `|z|` grows past 2, the escape radius.

- **Mandelbrot**: `c` is the point itself and `z` starts at 0.
- **Julia**: `c` is fixed by the preset and `z` starts at the point.
- **Burning Ship**: before each square, the absolute values of the real and imaginary parts are taken, which folds the plane and gives the ship's hull shape.

A point that never escapes in the 42 allowed iterations is considered inside the set and drawn black. The others get a colour from the iteration count: the ratio `i / max_iter` feeds one of three ramps, so the bands around the set show how fast each region escapes.

Complex arithmetic is four small functions in `src/utils.c` (`add`, `square`, `modulus`), and the renderer writes straight into the MiniLibX image buffer, one `unsigned int` per pixel, then pushes the whole image to the window.

## Project structure

```
fractol
├── includes
│   ├── fractol.h              window size, colours, structures
│   └── fractol_bonus.h        same for the bonus binary
├── src                        mandatory version
│   ├── main.c                 argument check, then the MLX loop
│   ├── init.c                 window, image, hooks, default zoom and iterations
│   ├── draw_fractal.c         the escape-time loop, colours, pixel writing
│   ├── event.c                keys, scroll, close
│   ├── utils.c                complex arithmetic and the Julia presets
│   └── error.c                the list of valid arguments
├── src_bonus                  bonus version: Burning Ship, arrow panning,
│                              zoom at the cursor, three other colour schemes
└── lib                        libft and ft_printf
```

## Known limitations

- The iteration count is fixed at 42: deep zooms lose detail instead of gaining it.
- In `fractol` (not the bonus), zooming is centred on the middle of the window and the mouse position is ignored.
- On macOS, keys react when released: the OpenGL MiniLibX routes `mlx_key_hook` to the key-up event.

## Credits

Salim Berete ([@sberete](https://github.com/sberete)), alone on this project: all six commits in the history are his.

## Resources

- [Mandelbrot set](https://en.wikipedia.org/wiki/Mandelbrot_set)
- [Julia set](https://en.wikipedia.org/wiki/Julia_set)
- [Plotting algorithms for the Mandelbrot set](https://en.wikipedia.org/wiki/Plotting_algorithms_for_the_Mandelbrot_set)
- [MiniLibX for Linux](https://github.com/42Paris/minilibx-linux)
