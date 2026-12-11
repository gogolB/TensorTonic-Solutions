from collections import Counter
import numpy as np

def mean_median_mode(x: list) -> dict:
    """
    Returns a dictionary with mean, median, and mode.
    """
    n = len(x)
    
    # Mean: sum divided by count
    mean = sum(x) / n
    
    # Median: middle value of sorted list
    sorted_data = sorted(x)
    mid = n // 2
    if n % 2 == 0:
        median = (sorted_data[mid - 1] + sorted_data[mid]) / 2
    else:
        median = sorted_data[mid]
        
    # Mode: most frequent element(s) using Counter
    counts = Counter(x)
    max_freq = max(counts.values())
    mode = min(val for val, count in counts.items() if count == max_freq)

    return {
        "mean": mean,
        "median": median,
        "mode": mode
    }

        