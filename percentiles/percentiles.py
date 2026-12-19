import numpy as np

def percentiles(x: list, q: list) -> np.ndarray:
    """
    Returns a NumPy array of percentiles.
    """
    xs = sorted(x)
    return np.percentile(xs, q) 