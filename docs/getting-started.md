# Getting started

[Back to README](../README.md)

## Requirements

The provided scripts are designed for a Unix-style environment. Linux is a good starting point.

- Odin compiler and its GLFW and Vulkan vendor packages.
- A GPU and driver supporting Vulkan 1.3, including synchronization2, dynamic rendering, buffer device addresses and descriptor indexing.
- GLFW, Vulkan loader and C++ toolchain.
- Premake5 and Git to build the bundled Vulkan Memory Allocator (VMA) binding.
- Slang compiler (`slangc`) for editing shaders.
- Zsh and Bash for the supplied scripts.

## Build and run

1. Clone the repository and enter its root.
2. Follow [the bundled VMA build instructions](../libs/vma/README.md) to generate the platform-specific library for Vulkan 1.3. Its Odin binding expects the resulting library in `libs/vma/`.
3. Build and launch the renderer.

```bash
zsh -o shwordsplit build.sh src run
```

The shell option allows the script to split its stored compiler flags into separate arguments. The script builds the Odin package into `build/src`. Add the `release` argument for an optimized build.

## Compile shaders

Compiled SPIR-V files are included in the repository. After editing shader source, recompile it from the shader source folder.

```bash
cd shaders/source
bash compile.sh
cd ../..
zsh -o shwordsplit build.sh src run
```

The script finds `slangc` in PATH or the Vulkan SDK. It generates files under `shaders/compiled/`. The renderer embeds the selected SPIR-V at build time, so rebuild after changing shaders.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| Missing VMA library | Build the correct library for your operating system and CPU architecture. |
| Device selection fails | Check driver support for Vulkan 1.3 and the required features. |
| Shader compilation fails | Verify the Slang executable and run the script from the source folder. |
| Graphics validation errors | Read the debug log and inspect the image transitions and synchronization in the [rendering guide](compute-rendering.md). |