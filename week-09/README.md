# Week 09 - BabelStream Benchmarks

## Introduction

The goal of this assignment was to run BabelStream benchmarks using different programming models and compare their memory bandwidth performance.

For this assignment, I tested OpenMP and OpenCL using the Intel i7-4770 CPU inside my Debian VirtualBox machine.

I also looked at how GPUs are used in AI and gaming and investigated whether an NVIDIA RTX 5090 with 32 GB of VRAM can run an AI model from Ollama.

---

## I. OpenMP Implementation

First, I compiled and ran the OpenMP version of BabelStream.

The program uses OpenMP to execute parallel operations on the CPU.

**Compilation:**

```bash
g++ -O3 -fopenmp -DOMP omp/main.cpp omp/OMPStream.cpp -o babelstream-omp
```

I used a smaller array size because the default configuration caused my VirtualBox machine to crash due to limited memory.

**Execution:**

```bash
./babelstream-omp --arraysize 4194304
```

The benchmark was executed 100 times using double precision.

### Results

| Function | Bandwidth (MB/s) |
|---|---:|
| Copy | 14151.763 |
| Mul | 13848.303 |
| Add | 14804.114 |
| Triad | 14895.143 |
| Dot | 13615.781 |

The highest bandwidth was achieved by the Triad operation, with approximately 14.9 GB/s.

---

## II. OpenCL Implementation

Next, I prepared the OpenCL environment by installing the required OpenCL development packages and POCL.

POCL provides an OpenCL implementation that allows OpenCL programs to run on the CPU.

**Compilation:**

```bash
g++ -O3 -DOCL -Iocl ocl/main.cpp ocl/OCLStream.cpp -lOpenCL -o babelstream-ocl
```

**Execution:**

```bash
./babelstream-ocl --arraysize 4194304
```

The same array size and number of repetitions were used as in the OpenMP benchmark.

The OpenCL device detected was the Intel Core i7-4770 CPU.

### Results

| Function | Bandwidth (MB/s) |
|---|---:|
| Copy | 14425.022 |
| Mul | 14333.522 |
| Add | 15674.504 |
| Triad | 15816.690 |
| Dot | 2513.405 |

The highest bandwidth was achieved by the Triad operation, with approximately 15.8 GB/s.

---

## III. Comparison of OpenMP and OpenCL

Both implementations were tested on the same Intel i7-4770 CPU with an array size of 4,194,304 elements.

| Function | OpenMP (MB/s) | OpenCL (MB/s) |
|---|---:|---:|
| Copy | 14151.763 | 14425.022 |
| Mul | 13848.303 | 14333.522 |
| Add | 14804.114 | 15674.504 |
| Triad | 14895.143 | 15816.690 |
| Dot | 13615.781 | 2513.405 |

OpenCL achieved slightly higher bandwidth in Copy, Mul, Add and Triad. However, OpenMP performed much better in the Dot operation.

The results show that the programming model can affect performance even when both implementations use the same CPU.

One thing to mention is that the two implementations reported different BabelStream versions, OpenMP 5.0 and OpenCL 3.4.

### GPU availability

I also checked whether OpenCL could detect a GPU inside VirtualBox.

The OpenCL device list showed only the Intel i7-4770 CPU through POCL. No GPU devices were detected. The NVIDIA tools were also unavailable inside the virtual machine.

Because of this, I could not perform an actual GPU benchmark. Both completed benchmarks were CPU-based.

---

## IV. GPU Usage in AI and Gaming

GPUs are important in both the artificial intelligence and gaming industries because they can perform many calculations in parallel.

### AI Industry

In artificial intelligence, GPUs are mainly used for training and running AI models.

Some examples include:

- Training neural networks using large datasets.
- Running language models and generating responses.
- Processing images, audio and video.
- Performing large matrix calculations.

AI applications often require large amounts of VRAM because the GPU needs to store model weights and temporary data during calculations.

### Gaming Industry

In gaming, GPUs are mainly responsible for rendering graphics and maintaining good performance.

Some examples include:

- Rendering 3D environments and objects.
- Processing textures, shadows and lighting.
- Calculating reflections and other visual effects.
- Maintaining stable frame rates.

Gaming requires the GPU to render frames in real time, usually at 60 FPS or higher.

### Similarities and Differences

Both industries use parallel processing and depend on GPU performance, memory bandwidth and available VRAM.

The main difference is how the GPU is used.

Gaming focuses on rendering images as quickly as possible to provide a smooth experience. AI focuses on performing large mathematical calculations, especially matrix operations used by neural networks.

AI training can also require multiple GPUs working together, while gaming normally uses one main graphics card.

---

## V. Ollama Model and RTX 5090

For this part, I selected **Qwen2.5 3B**, an AI language model available through Ollama.

Model page: https://ollama.com/library/qwen2.5

The model has 3 billion parameters and its Ollama download size is approximately 1.9 GB. It supports text generation, coding, mathematics and multiple languages.

### NVIDIA RTX 5090

For the hardware example, I used the NVIDIA RTX 5090 with 32 GB of VRAM, as suggested in the assignment.

The RTX 5090 has:

- 32 GB GDDR7 memory.
- 21,760 CUDA cores.
- Fifth-generation Tensor Cores.
- NVIDIA Blackwell architecture.

### Can it run Qwen2.5 3B?

Yes. The RTX 5090 has more than enough VRAM to run Qwen2.5 3B.

The model download is approximately 1.9 GB, so it fits comfortably within the available 32 GB of VRAM, leaving additional memory for other operations and context data.

The RTX 5090 is also designed for demanding AI workloads and can run much larger models than this one.

---

## Conclusion

During this assignment, I successfully compiled and ran both OpenMP and OpenCL versions of BabelStream.

OpenCL achieved slightly better results in most operations, while OpenMP performed better in the Dot operation.

I could not test an actual GPU implementation because VirtualBox did not provide access to a GPU. The OpenCL benchmark therefore used the CPU through POCL.

I also learned about the differences between GPU usage in AI and gaming. Both industries depend on parallel processing, but they use GPU resources for different purposes. Finally, I investigated Qwen2.5 3B and concluded that an RTX 5090 with 32 GB of VRAM can run this model without problems.

## Sources

- [BabelStream repository](https://github.com/essentialsofparallelcomputing/Chapter9)
- [Ollama - Qwen2.5](https://ollama.com/library/qwen2.5)
- [NVIDIA - GeForce RTX 5090 specifications](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090.html)

