import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/string

pub fn part1(input: String) -> Option(Int) {
  get_top_n_product(input, 3, False)
}

pub fn part2(input: String) -> Option(Int) {
  get_top_n_product(input, 3, True)
}

fn increment(x: Option(Int)) {
  case x {
    Some(i) -> i + 1
    None -> 1
  }
}

fn get_top_n_product(input: String, n: Int, reverse: Bool) {
  let nums = input |> string.trim_end |> string.split("\n")

  Some(
    list.fold(nums, dict.new(), fn(acc, num) {
      dict.upsert(acc, num, increment)
    })
    |> dict.to_list
    |> list.sort(fn(a, b) {
      case reverse {
        False -> int.compare(b.1, a.1)
        True -> int.compare(a.1, b.1)
      }
    })
    |> list.take(n)
    |> list.map(fn(tuple) { tuple.0 |> int.parse |> result.unwrap(0) })
    |> list.fold(1, fn(acc, count) { int.multiply(acc, count) }),
  )
}
