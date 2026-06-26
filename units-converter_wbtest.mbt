///|
test "convert acceleration to imperial unit" {
  assert_eq(run_convert("9.8 m/s^2", "ft/s^2"), Ok("32.15223097112861 ft/s^2"))
}

///|
test "convert keeps compatible energy units" {
  assert_eq(run_convert("1 kWh", "J"), Ok("3600000 kg*m^2/s^2"))
}

///|
test "convert rejects incompatible dimensions" {
  assert_eq(
    run_convert("3 m", "s"),
    Err("incompatible dimensions: cannot convert `3 m` to `s`"),
  )
}

///|
test "convert reports invalid unit syntax" {
  assert_eq(
    run_convert("3 m", "m//s"),
    Err("invalid target unit `m//s`: unexpected '/' at position 2"),
  )
}

///|
test "parse quantity expression" {
  assert_eq(run_parse("9.8 m/s^2"), Ok("9.8 m/s^2"))
}

///|
test "parse unit expression" {
  assert_eq(run_parse_unit("kg*m/s^2"), Ok("kg*m/s^2"))
}

///|
test "si output format" {
  assert_eq(
    run_convert("9.8 m/s^2", "ft/s^2", format="si"),
    Ok("32.15223097112861 ft/s²"),
  )
}
