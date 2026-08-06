#include <cuda_runtime_api.h>
#include <stdio.h>

//* 2.1.2.1 Specifying Kernels */

/*The code for a kernel is specified using the __global__
  declaration specifier.

  This indicates to the compiler that this function will
  be compiled for the GPU in a way that allows it to be
  invoked from a kernel launch.

  A kernel launch is an operation which starts a kernel running,
  usually from the CPU. Kernels are functions with a void return
  type.*/



// Kernel definition (does nothing)
__global__ void vecAdd (float* A, float* B, float* C)
{
    int workIndex = threadIdx.x + blockDim.x * blockIdx.x


    C[workIndex] = A[workIndex] + B[workIndex];
}


int main()
{
  vecAdd<<<4, 256>>>(A, B, C);


  int cudaDeviceSynchronize();


}
