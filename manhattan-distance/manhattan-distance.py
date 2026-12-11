import numpy as np

def manhattan_distance(x: list, y: list) -> float:
    """
    Returns the Manhattan distance as a Python float.
    """
    xa = np.array(x)
    ya = np.array(y)
    return np.sum(np.abs(xa - ya))