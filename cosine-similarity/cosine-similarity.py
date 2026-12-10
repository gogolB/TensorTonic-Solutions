import numpy as np

def cosine_similarity(a: list, b: list) -> float:
    """
    Returns the cosine similarity as a Python float.
    """

    av = np.sqrt(np.dot(a,a))
    bv = np.sqrt(np.dot(b,b))
    if av == 0 or bv == 0:
        return 0.0
    
    return np.dot(a, b) / (av * bv)