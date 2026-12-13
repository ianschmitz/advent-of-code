import day02
import gleam/option.{Some}

pub fn part1_test() {
  assert day02.part1("obbvb") == Some(16)
  assert day02.part1("roygbv") == Some(11)
  assert day02.part1("vbgyor") == Some(30)
  assert day02.part1("vvvvvv") == Some(35)
}

pub fn part2_test() {
  assert day02.part2("rybryb") == Some(32)
  assert day02.part2("vrvbvg") == Some(33)
  assert day02.part2("groovyyoyo") == Some(55)
  assert day02.part2("roygbvroygbvroygbv") == Some(103)
}
