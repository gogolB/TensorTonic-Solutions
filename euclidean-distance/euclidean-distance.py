import numpy as np

def euclidean_distance(x: list, y: list) -> float:
    """
    Returns the Euclidean distance as a Python float.
    """
    xa = np.array(x)
    ya = np.array(y)
    
    return np.sqrt(np.sum(np.square(xa - ya)))