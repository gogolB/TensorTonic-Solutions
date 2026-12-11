import numpy as np

def matrix_vector_multiply(A: list, x: list) -> np.ndarray:
    """
    Returns the matrix-vector product as a float64 array.
    """
    y = np.zeros(len(A))
    for i in range(0, len(A)):
        for j in range(0, len(x)):
            y[i] += A[i][j] * x[j]
    return y