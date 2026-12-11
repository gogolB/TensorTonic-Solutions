import numpy as np

def matrix_trace(A: list) -> float:
    """
    Returns the trace as a float.
    """
    n = len(A)
    sum = 0
    for i in range(n):
        sum += A[i][i]
    return sum