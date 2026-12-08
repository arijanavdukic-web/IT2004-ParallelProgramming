# Week 10 – Directive-based GPU Programming & GPU Languages

## Introduction

In this lab, I tested four different programming models: OpenACC, OpenMP, OpenCL and CUDA. The goal was to compile and run the provided examples and see how they work on my machine.

Some examples did not work because of compiler compatibility and missing GPU support.

## 1. OpenACC

I started with the OpenACC examples. All eight programs compiled and ran successfully.

The average runtimes I got were:

| Program | Average runtime |
|---|---:|
| StreamTriad | 0.189185 s |
| StreamTriad_par1 | 0.083844 s |
| StreamTriad_par2 | 0.079239 s |
| StreamTriad_par3 | 0.134647 s |
| StreamTriad_par4 | 0.088332 s |
| StreamTriad_kern1 | 0.140588 s |
| StreamTriad_kern2 | 0.077206 s |
| StreamTriad_kern3 | 0.056744 s |

The fastest version was `StreamTriad_kern3`, with an average runtime of 0.056744 seconds.
![Screenshot:](screenshots-week10/openacc-test.png)
![Screenshot:](screenshots-week10/openacc-test2.png)

## 2. OpenMP

I tried to compile the OpenMP examples using the provided Makefile. Compilation failed because it uses the `-qthreaded` option, which is not supported by the GCC compiler installed on my Debian system.

I also tried the alternative Makefile. After changing the unsupported option, compilation failed again because GCC could not find the NVIDIA NVPTX offloading compiler (`mkoffload`).

This means that the provided OpenMP GPU offloading setup could not be compiled in my environment.

![Screenshot:](screenshots-week10/omp-test.png)

## 3. OpenCL

The OpenCL example compiled successfully. However, when I tried to run it, execution failed.

The program could not find a device of the requested type. The error message also showed that the provided EZCL helper library supports only AMD or NVIDIA devices.

My virtual machine does not have a supported AMD or NVIDIA GPU available to this program. Therefore, the example could not execute.
![Screenshot:](screenshots-week10/ocl-test1.png)
![Screenshot:](screenshots-week10/ocl-test2.png)

## 4. CUDA

I tried to compile the CUDA example using the provided Makefile.

Compilation failed because the `nvcc` command was not found. This means that the NVIDIA CUDA Toolkit is not installed in my Debian virtual machine.

CUDA requires the NVIDIA compiler and compatible NVIDIA GPU hardware and drivers to run GPU programs.

![Screenshot:](screenshots-week10/cuda-test.png)

## Portability

Different programming models have different hardware and software requirements.

OpenACC and OpenMP use compiler directives to make parallel programming easier. OpenCL is designed to work across different types of processors, but the program and its libraries still need to support the available device. CUDA is mainly designed for NVIDIA GPUs.

Code portability means that the same program can be used on different platforms. Performance portability is more difficult because the same code does not always achieve the same performance on different hardware.

This lab showed me that having the source code is not always enough. The correct compiler, libraries, drivers and hardware are also needed.

## Bonus-GPU architecture evolution
GPUs were originally designed mainly for graphics processing. Over time, they became much more powerful and started being used for general computing as well.
 ### Early GPUs:
- Mainly handled graphics operations such as drawing images and rendering 3D scenes.
### Programmable GPUs: 
- Developers gained more control over how GPUs processed graphics.
### General-purpose GPUs: 
- Technologies such as CUDA and OpenCL allowed GPUs to perform calculations outside graphics.
### Modern GPUs:
- Newer architectures have many processing cores, faster memory and specialized hardware for tasks such as AI, ray tracing and scientific computing.
Modern GPUs are no longer used only for graphics. They are also important for artificial intelligence, simulations, data processing and many other demanding tasks.
