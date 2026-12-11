import numpy as np

def expected_value_discrete(x: list, p: list) -> float:
    """
    Returns the expected value as a Python float.
    """
    n = len(x)
    exp = 0
    for i in range(0, n):
        exp += x[i] * p[i]
    return exp