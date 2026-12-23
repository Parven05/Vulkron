# Vulkron

[![AI-DECLARATION: assist](https://img.shields.io/badge/䷼%20AI--DECLARATION-assist-fef9c3?labelColor=fef9c3)](https://ai-declaration.md)
[![Maintenance: inactive](https://img.shields.io/badge/maintenance-inactive-orange)](#project-status)

A minimal Vulkan 1.3 compute renderer written in Odin. It explores GPU compute shaders, image resources and presentation through a small rendering pipeline.

![Mandelbrot fractal experiment](https://github.com/user-attachments/assets/3146f66f-57d8-4169-bc2f-d27121693e77)

![Raymarching experiment](https://github.com/user-attachments/assets/48b0950a-4f2d-4793-ad5b-138770d16510)

## Features

- Vulkan device and swapchain initialization
- Compute pipeline writing to a GPU storage image
- Descriptor allocation and frame synchronization
- Gradient, Mandelbrot fractal and raymarching shader experiments

## Getting started

Requires Odin, Vulkan 1.3 support, GLFW and a compiled Vulkan Memory Allocator library.

On a Linux development environment with the dependencies configured, run:

```bash
zsh -o shwordsplit build.sh src run
```

See the setup guide for building the allocator and compiling shaders.

Follow the [setup guide](docs/getting-started.md) for detailed instructions.

## Documentation

| Guide | Description |
| --- | --- |
| [Getting started](docs/getting-started.md) | Dependencies, build and shader compilation |
| [Architecture](docs/architecture.md) | Renderer components and initialization |
| [Compute rendering](docs/compute-rendering.md) | Descriptors, dispatch, synchronization and image presentation |
| [Limitations](docs/limitations.md) | Known issues with resource ownership and rendering correctness |

## Project status

Development and maintenance of this project have ended. The source code and documentation are available for learning and reference. You can also fork the project and improve it under its license.

## AI declaration

The project was developed without AI assistance. AI was used only for documentation. See the [AI declaration](AI-DECLARATION.md) for details.

## License

Licensed under the [GNU General Public License v3.0](LICENSE).
