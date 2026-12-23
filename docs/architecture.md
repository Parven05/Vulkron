# Architecture

[Back to README](../README.md)

Vulkron initializes Vulkan through helper bindings, runs a compute shader into a GPU image and attempts to present that image through the swapchain.

## Source files

| Component | Responsibility |
| --- | --- |
| [main.odin](../src/main.odin) | GLFW initialization, event loop and shutdown. |
| [renderer.odin](../src/renderer.odin) | Vulkan resources, compute pipeline, frame recording and cleanup. |
| [descriptors.odin](../src/descriptors.odin) | Descriptor pool, set allocation and layout helpers. |
| [images.odin](../src/images.odin) | Image barriers and image blit operations. |
| [initializers.odin](../src/initializers.odin) | Vulkan structure initialization helpers. |
| [pipeline.odin](../src/pipeline.odin) | SPIR-V shader module creation. |
| [core.odin](../src/core.odin) | Shared renderer types and Vulkan result handling. |
| [libs/](../libs/) | vk-bootstrap and Vulkan Memory Allocator bindings. |
| [shaders/](../shaders/) | Slang source files and compiled SPIR-V. |

## Initialization

`main()` creates an 800 × 600 non-resizable GLFW window. The renderer's `start()` then creates the Vulkan instance, selects a physical device, builds a logical device, acquires a graphics queue and creates a memory allocator.

It creates a swapchain using FIFO presentation and allocates a separate GPU-local floating-point draw image. Then it creates command buffers, synchronization objects, a storage-image descriptor set and the compute pipeline.

## Frame lifecycle

The renderer keeps two frame records. Each record stores a command pool, command buffer, two semaphores, and a fence. `get_current_frame()` selects one based on the frame counter.

The event loop polls GLFW and invokes `draw()` each iteration. When the window closes, cleanup waits for the device to become idle and destroys rendering resources before GLFW terminates.

For the GPU work recorded within a frame, see [compute rendering](compute-rendering.md).