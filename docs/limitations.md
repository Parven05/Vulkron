# Limitations

[Back to README](../README.md)

Vulkron is an experimental renderer for learning Vulkan compute and synchronization. The current implementation has known resource and frame-lifecycle issues.

## Code structure and practices

- [renderer.odin](../src/renderer.odin) keeps most Vulkan handles and rendering state in global variables. Initialization, frame recording and cleanup are tightly coupled.
- Initialization procedures typically log failures and return locally, while the caller may continue initializing dependent resources.
- Cleanup passes a null allocation to VMA when destroying the draw image, and the allocator itself is not destroyed. Keeping each resource paired with its owner and releasing it in dependency order would make cleanup safer.

## Rendering correctness

- Image layout transitions and semaphore stage masks do not consistently match the storage-image compute write, transfer and presentation operations.
- The raymarch shader lacks an image bounds guard for dispatch groups that extend beyond the image dimensions.
- The window is fixed-size, and the renderer does not recreate the swapchain when presentation reports it as out of date.

See [compute rendering](compute-rendering.md) for the intended compute-to-presentation sequence and [architecture](architecture.md) for resource initialization.