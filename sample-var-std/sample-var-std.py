import numpy as np

def sample_var_std(x: list) -> dict:
    """
    Returns a dictionary with variance and standard_deviation.
    """
    n = len(x)
    x_avg = sum(x) / n

    var = 0
    for i in range(0, n):
        var += (x[i] - x_avg) ** 2
    var = (1 / (n - 1)) * var

    std_dev = np.sqrt(var)

    return {
        "variance": var,
        "standard_deviation": std_dev
    }