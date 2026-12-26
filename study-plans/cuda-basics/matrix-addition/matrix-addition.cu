#include <cuda_runtime.h>

__global__ void matrix_add_vec4(const float* __restrict__ A,
                                const float* __restrict__ B,
                                float* __restrict__ C,
                                int total_elements) {
    int vec_elements = total_elements / 4;
    int idx = threadIdx.x + blockIdx.x * blockDim.x;
    int stride = blockDim.x * gridDim.x;

    // Reinterpret pointers as float4 (16-byte aligned)
    const float4* A4 = reinterpret_cast<const float4*>(A);
    const float4* B4 = reinterpret_cast<const float4*>(B);
    float4* C4 = reinterpret_cast<float4*>(C);

    // 1. Main vectorized loop (4 floats per iteration)
    for (int i = idx; i < vec_elements; i += stride) {
        float4 a = A4[i];
        float4 b = B4[i];
        float4 c;
        c.x = a.x + b.x;
        c.y = a.y + b.y;
        c.z = a.z + b.z;
        c.w = a.w + b.w;
        C4[i] = c;
    }

    // 2. Scalar tail cleanup for remaining 1–3 elements
    int tail_start = vec_elements * 4;
    for (int i = tail_start + idx; i < total_elements; i += stride) {
        C[i] = A[i] + B[i];
    }
}

extern "C" void solve(const float* A, const float* B, float* C, int M, int N) {
    int total_elements = M * N;
    int threads = 256;
    // Launch enough blocks to cover the vectorized elements (capped for grid-stride efficiency)
    int blocks = ((total_elements / 4) + threads - 1) / threads;
    if (blocks == 0) blocks = 1;

    matrix_add_vec4<<<blocks, threads>>>(A, B, C, total_elements);
    cudaDeviceSynchronize();
}