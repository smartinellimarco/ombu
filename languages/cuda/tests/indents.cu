__global__ void add(const float *a, float *b, int n) {
  int i = threadIdx.x;
  if (i < n) {
    b[i] += a[i];
  }
  for (int j = 0; j < n; j++) {
    run<<<1, 2>>>(
      a,
      b
    );
  }
}
