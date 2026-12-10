import numpy as np

def cosine_similarity(a: list, b: list) -> float:
    """
    Returns the cosine similarity as a Python float.
    """

    av = np.sqrt(dot(a,a))
    bv = np.sqrt(dot(b,b))
    if av == 0 or bv == 0:
        return 0.0
    
    return dot(a, b) / (av * bv)
    

def dot(a: list, b: list) -> float:
    sum = 0
    for i in range(0, len(a)):
        sum += a[i] * b[i]
    return sum