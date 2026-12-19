def perms_and_combs(n: int, r: int) -> list:
    """
    Returns permutations, combinations, and n factorial as integers.
    """
    n_fac = 1
    for i in range(1,  n+1):
        n_fac = n_fac * i
    nr_fac = 1
    for i in range(1, n-r+1):
        nr_fac = nr_fac * i
    r_fac = 1
    for i in range(1, r+1):
        r_fac = r_fac * i

    return [(n_fac // nr_fac), (n_fac // (r_fac * nr_fac)), n_fac]