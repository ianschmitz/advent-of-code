import gleam/float
import gleam/int
import gleam/io
import gleam/option.{type Option, None, Some}
import gleam/string
import gleam/time/duration
import gleam/time/timestamp
import simplifile

pub fn run(
  day: String,
  part1: fn(String) -> Option(Int),
  part2: fn(String) -> Option(Int),
) {
  let path = "input/" <> day <> ".txt"
  let assert Ok(input) = simplifile.read(path) as "Could not read puzzle input"
  let input = string.trim_end(input)

  run_and_print("Part 1", part1, input)
  io.println("")
  run_and_print("Part 2", part2, input)
}

fn run_and_print(
  label: String,
  func: fn(String) -> Option(Int),
  input: String,
) {
  let start = timestamp.system_time()
  let result = func(input)
  let end = timestamp.system_time()

  let elapsed = timestamp.difference(start, end)
  let ms = duration.to_seconds(elapsed) *. 1000.0

  case result {
    Some(num) -> {
      io.println(label <> " answer: " <> int.to_string(num))
      io.println(
        label
        <> " duration: "
        <> ms |> float.to_precision(2) |> float.to_string
        <> "ms",
      )
    }
    None -> Nil
  }
}
