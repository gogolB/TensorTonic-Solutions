import numpy as np

def outer_product(u: list, v: list) -> np.ndarray:
    """
    Returns the float64 outer-product matrix.
    """
    M = np.zeros((len(u), len(v)))
    for i in range(len(u)):
        for j in range(len(v)):
            M[i][j] = u[i] * v[j]
    return M