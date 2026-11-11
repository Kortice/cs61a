//// Homework 7: Gleam.

import gleam/int
import gleam/list

/// `base` raised to the power `exp`, where `exp` is a nonnegative integer.
pub fn pow(base: Int, exp: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  case exp {
    0 -> 1
    1 -> base
    _ -> {
      let half = pow(base, exp / 2)
      case exp % 2 {
        0 -> half * half
        _ -> half * half * base
      }
    }
  }
}

/// The smallest factor of `n` greater than 1, where `n` is greater than 1.
pub fn smallest_factor(n: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  helper_sf(n, 2)
}

fn helper_sf(n: Int, factor: Int) -> Int {
  case n % factor {
    0 -> factor
    _ -> helper_sf(n, factor + 1)
  }
}

/// The integer `k` from `start` up to (but not including) `end` for
/// which `key(k)` is smallest. If several integers tie for the smallest key
/// value, return the smallest of them. Assume `start` is less than `end`.
pub fn min(start: Int, end: Int, key: fn(Int) -> Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  helper_min(start, end, key, key(start), start)
}

fn helper_min(
  start: Int,
  end: Int,
  key: fn(Int) -> Int,
  min_val: Int,
  min_key: Int,
) -> Int {
  case start < end {
    False -> min_key
    True -> {
      let new_val = key(start)
      case new_val < min_val {
        False -> helper_min(start + 1, end, key, min_val, min_key)
        True -> helper_min(start + 1, end, key, new_val, start)
      }
    }
  }
}

/// The positive integer whose square is closest to `n`, where `n` is positive.
pub fn sqrt(n: Int) -> Int {
  // YOUR CODE HERE (replace the code below)
  min(1, n, fn(x) { int.absolute_value(n - x * x) })
}

/// Whether `s` is made up of adjacent pairs of equal elements.
/// An empty list is, but a list with an odd length is not.
pub fn pairs(s: List(a)) -> Bool {
  // YOUR CODE HERE (replace the code below)
  case s {
    [] -> True
    [_] -> False
    [a, b, ..tail] -> {
      case a == b {
        True -> pairs(tail)
        False -> False
      }
    }
  }
}

/// The longest sublist of `s` whose elements are strictly increasing.
/// Assume that this longest sublist is unique.
pub fn longest_increasing(s: List(Int)) -> List(Int) {
  // YOUR CODE HERE (replace the code below)
  case s {
    [] -> []
    [first, ..rest] -> {
      let greater = list.filter(rest, fn(x) { x > first })
      let with_first = [first, ..longest_increasing(greater)]
      let without_first = longest_increasing(rest)

      case list.length(with_first) >= list.length(without_first) {
        True -> with_first
        False -> without_first
      }
    }
  }
}

pub fn main() {
  echo "Try calling your functions here, then run this code with gleam run"
}
