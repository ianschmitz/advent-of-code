import argv
import day01
import gleam/io
import runner

pub fn main() {
  case argv.load().arguments {
    ["day01"] -> runner.run("day01", day01.part1, day01.part2)
    _ -> io.println("Usage: gleam run -- day01")
  }
}
