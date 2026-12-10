import numpy as np

def matrix_transpose(A: list) -> np.ndarray:
    """
    Returns the transposed matrix as a NumPy array.
    """
    result = np.zeros((len(A[0]), len(A)))
    for i in range(0, len(A)):
        for j in range(0, len(A[0])):
            result[j,i] = A[i][j]
    return result