import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub fn part1(input: String) -> Option(Int) {
  input
  |> string.to_graphemes
  |> move(0)
  |> Some
}

pub fn part2(input: String) -> Option(Int) {
  string.to_graphemes(input)
  |> list.fold(dict.new(), fn(acc, num) { dict.upsert(acc, num, increment) })
  |> dict.to_list
  |> list.sort(fn(a, b) {
    let a_pos = case a.0 {
      // we want "r" to come first as it produces the largest initial jumps
      // then we sort backwards "roygbv"
      "r" -> 6
      _ -> parse_instruction(a.0)
    }
    let b_pos = case b.0 {
      "r" -> 6
      _ -> parse_instruction(b.0)
    }

    int.compare(b_pos, a_pos)
  })
  |> list.map(fn(tuple) { string.repeat(tuple.0, tuple.1) })
  |> string.join("")
  |> string.to_graphemes
  |> move(0)
  |> Some
}

fn move(instructions: List(String), pos: Int) {
  case instructions {
    [instruction, ..rest] -> {
      let pos_idx = pos % 6
      let instruction_idx = parse_instruction(instruction)

      let new_pos = case instruction_idx {
        // New char to go to is on or behind in 'roygbv', so we must jump to next iteration of 'roygbv'
        x if x <= pos_idx -> pos + 6 + instruction_idx - pos_idx
        // New char to go to is in current iteration of 'roygbv'
        _ -> pos + instruction_idx - pos_idx
      }

      // echo #(instruction, pos_idx, instruction_idx, new_pos)

      move(rest, new_pos)
    }
    [] -> pos
  }
}

fn parse_instruction(instruction: String) {
  case instruction {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    other -> panic as { "Unexpected instruction: " <> other }
  }
}

fn increment(x: Option(Int)) {
  case x {
    Some(i) -> i + 1
    None -> 1
  }
}
