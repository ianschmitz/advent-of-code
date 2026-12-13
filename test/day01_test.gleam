import day01
import gleam/option.{Some}

pub fn part1_test() {
  assert day01.part1(input) == Some(186_276)
}

pub fn part2_test() {
  assert day01.part2(input) == Some(193_050)
}

const input =
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"
