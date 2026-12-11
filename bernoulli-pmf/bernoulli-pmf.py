import numpy as np

def bernoulli_pmf_and_moments(x: list, p: float) -> dict:
    """
    Returns a dictionary with pmf, mean, and variance.
    """
    pmf = [p if x_i == 1 else 1-p for x_i in x]
    pmf = np.array(pmf)
    
    return {
        "pmf": pmf,
        "mean": p,
        "variance": p * (1-p)
    }