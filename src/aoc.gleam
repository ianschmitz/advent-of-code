import argv
import day01
import day02
import gleam/io
import runner

pub fn main() {
  case argv.load().arguments {
    ["day01"] -> runner.run("day01", day01.part1, day01.part2)
    ["day02"] -> runner.run("day02", day02.part1, day02.part2)
    _ -> io.println("Usage: gleam run -- day01")
  }
}
