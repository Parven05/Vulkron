# Compute rendering

[Back to README](../README.md)

A compute shader is a program executed by the GPU. Instead of submitting geometry, Vulkron runs a compute invocation for each image pixel and writes its color into a storage image.

## Shader resources

The draw image has the `R16G16B16A16_SFLOAT` format. A descriptor set layout exposes one storage image at binding zero to the compute stage. The renderer allocates the descriptor set, connects it to the image view and includes the layout in its pipeline.

The Slang shaders declare `RWTexture2D<float4> image` and use 16 × 16 thread groups. The host rounds the image width and height up when calculating the dispatch dimensions.

For example, an 800 × 600 image needs 50 × 38 groups. Bounds checking is important because the final group extends past the image height.

| Shader | Output |
| --- | --- |
| [gradient.comp.slang](../shaders/source/gradient.comp.slang) | Red-green color gradient with a thread-group grid. |
| [fractal.comp.slang](../shaders/source/fractal.comp.slang) | Mandelbrot fractal colored by escape iterations. |
| [raymarch.comp.slang](../shaders/source/raymarch.comp.slang) | Raymarched repeating spheres shaded by depth. |

`init_compute_pipeline()` in [renderer.odin](../src/renderer.odin) embeds `gradient.comp.spv` by default. To try another shader, change the file in the `#load` directive and rebuild. The raymarch shader currently lacks the bounds guard used in the other two shaders.

## Synchronization and presentation

Each frame waits for its fence, acquires a swapchain image and records a command buffer. The command buffer binds the compute pipeline and descriptors, dispatches the shader and calls the image blit helper. Queue submission signals a semaphore that the presentation operation waits for.

For a correct Vulkan compute-to-present flow, the storage image must be in GENERAL during compute writes, then transition to TRANSFER_SRC_OPTIMAL before the blit. The swapchain image must be in TRANSFER_DST_OPTIMAL for the blit and PRESENT_SRC_KHR for presentation. Barriers and semaphore stages also need to cover the compute and transfer operations.

The current experimental renderer's transitions in `draw()` do not yet match those layouts consistently. Use the validation output when revisiting this portion of the pipeline.