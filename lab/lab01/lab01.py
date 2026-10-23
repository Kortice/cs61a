"""Lab 1: Functions & Control."""


def pick_digit(n, k):
    """Return the k-th digit from the right of n.

    >>> pick_digit(3579, 2)
    5
    >>> pick_digit(3579, 0)
    9
    >>> pick_digit(3579, 10)
    0
    """

    # 默认最后一位
    res = n % 10
    # 向前取位
    while k != 0:
        n //= 10
        res = n % 10
        k -= 1
    # n的位数<k
    if k > 0:
        return 0

    return res


def middle(a, b, c):
    """Return the number among a, b, and c that is not the smallest or largest.
    Assume a, b, and c are all different numbers.

    >>> middle(3, 5, 4)
    4
    >>> middle(30, 5, 4)
    5
    >>> middle(3, 5, 40)
    5
    >>> middle(30, 5, 40)
    30
    """
    return a + b + c - max(a, b, c) - min(a, b, c)


def falling(n, k):
    """Compute the falling factorial of n to depth k.

    >>> falling(6, 3)  # 6 * 5 * 4
    120
    >>> falling(4, 3)  # 4 * 3 * 2
    24
    >>> falling(4, 1)  # 4
    4
    >>> falling(4, 0)
    1
    """
    "*** YOUR CODE HERE ***"
    if k == 0:
        return 1
    else:
        res = 1
        while k != 0:
            res *= n
            n, k = n - 1, k - 1

        return res


def divisible_by_k(n, k):
    """Print all positive integers up to n that are divisible by k from smallest
    to largest, then return how many numbers were printed.

    >>> a = divisible_by_k(10, 2)  # 2, 4, 6, 8, and 10 are divisible by 2
    2
    4
    6
    8
    10
    >>> a
    5
    >>> b = divisible_by_k(3, 1)  # 1, 2, and 3 are divisible by 1
    1
    2
    3
    >>> b
    3
    >>> c = divisible_by_k(6, 7)  # There are no integers up to 6 that are divisible by 7
    >>> c
    0
    """
    "*** YOUR CODE HERE ***"
    i = 1
    count = 0
    while i <= n:
        if i % k == 0:
            print(i)
            count += 1
        i += 1

    return count


def double_eights(n):
    """Return true if n has two eights in a row.
    >>> double_eights(8)
    False
    >>> double_eights(88)
    True
    >>> double_eights(2882)
    True
    >>> double_eights(880088)
    True
    >>> double_eights(12345)
    False
    >>> double_eights(80808080)
    False
    >>> double_eights(1077)
    False
    """
    "*** YOUR CODE HERE ***"
    count = 0
    while n > 0:
        digit = n % 10
        n //= 10
        if digit == 8:
            count += 1
            if count == 2:
                return True
        else:
            if count > 0:
                count -= 1
    return False


def sum_digits(y):
    """Sum all the digits of y.

    >>> sum_digits(10) # 1 + 0 = 1
    1
    >>> sum_digits(4224) # 4 + 2 + 2 + 4 = 12
    12
    >>> sum_digits(1234567890)
    45
    >>> a = sum_digits(123) # make sure that you are using return rather than print
    >>> a
    6
    """
    "*** YOUR CODE HERE ***"
    sum = 0
    while y > 0:
        sum = sum + y % 10
        y //= 10
    return sum
