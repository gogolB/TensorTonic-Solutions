#include <cuda_runtime.h>
#include <float.h>

// Pass 1: Parallel block-level max reduction + atomic global max
__global__ void reduce_max_kernel(const float* input, float* d_max, int N) {
    __shared__ float sdata[256];
    int tid = threadIdx.x;
    int idx = blockIdx.x * blockDim.x + tid;
    int stride = gridDim.x * blockDim.x;

    float local_max = -FLT_MAX;
    for (int i = idx; i < N; i += stride) {
        local_max = fmaxf(local_max, input[i]);
    }
    sdata[tid] = local_max;
    __syncthreads();

    for (int s = blockDim.x / 2; s > 0; s >>= 1) {
        if (tid < s) {
            sdata[tid] = fmaxf(sdata[tid], sdata[tid + s]);
        }
        __syncthreads();
    }

    if (tid == 0) {
        int* addr_as_i = (int*)d_max;
        int old = *addr_as_i, assumed;
        float block_max = sdata[0];
        while (block_max > __int_as_float(old)) {
            assumed = old;
            old = atomicCAS(addr_as_i, assumed, __float_as_int(block_max));
        }
    }
}

// Pass 2: Compute exp(x_i - max), store intermediate in output, and accumulate global sum
__global__ void exp_and_sum_kernel(const float* input, float* output, const float* d_max, float* d_sum, int N) {
    __shared__ float sdata[256];
    int tid = threadIdx.x;
    int idx = blockIdx.x * blockDim.x + tid;
    int stride = gridDim.x * blockDim.x;

    float max_val = *d_max;
    float local_sum = 0.0f;
    for (int i = idx; i < N; i += stride) {
        float e = expf(input[i] - max_val);
        output[i] = e; // Cache exp(x_i - max) in output to avoid recomputing expf in Pass 3
        local_sum += e;
    }
    sdata[tid] = local_sum;
    __syncthreads();

    for (int s = blockDim.x / 2; s > 0; s >>= 1) {
        if (tid < s) {
            sdata[tid] += sdata[tid + s];
        }
        __syncthreads();
    }

    if (tid == 0) {
        atomicAdd(d_sum, sdata[0]);
    }
}

// Pass 3: Normalize cached exponentials by 1 / sum
__global__ void normalize_kernel(float* output, const float* d_sum, int N) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = gridDim.x * blockDim.x;
    float inv_sum = 1.0f / (*d_sum);

    for (int i = idx; i < N; i += stride) {
        output[i] *= inv_sum;
    }
}

extern "C" void solve(const float* input, float* output, int N) {
    if (N <= 0) return;

    float* d_max;
    float* d_sum;
    cudaMalloc(&d_max, sizeof(float));
    cudaMalloc(&d_sum, sizeof(float));

    float init_max = -FLT_MAX;
    float init_sum = 0.0f;
    cudaMemcpy(d_max, &init_max, sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_sum, &init_sum, sizeof(float), cudaMemcpyHostToDevice);

    int threads = 256;
    int blocks = (N + threads - 1) / threads;
    if (blocks > 1024) blocks = 1024;

    // Hardware stream order guarantees completion between passes with zero deadlock risk
    reduce_max_kernel<<<blocks, threads>>>(input, d_max, N);
    exp_and_sum_kernel<<<blocks, threads>>>(input, output, d_max, d_sum, N);
    normalize_kernel<<<blocks, threads>>>(output, d_sum, N);

    cudaDeviceSynchronize();
    cudaFree(d_max);
    cudaFree(d_sum);
}
