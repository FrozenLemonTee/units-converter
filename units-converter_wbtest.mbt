///|
test "convert acceleration to imperial unit" {
  assert_eq(run_convert("9.8 m/s^2", "ft/s^2"), Ok("32.15223097112861 ft/s^2"))
}

///|
test "convert keeps compatible energy units" {
  assert_eq(run_convert("1 kWh", "J"), Ok("3600000 kg*m^2/s^2"))
}

///|
test "convert speed to meters per second" {
  assert_eq(run_convert("60 km/h", "m/s"), Ok("16.666666666666668 m/s"))
}

///|
test "convert angle-aware torque unit" {
  assert_eq(run_convert("10 J/rad", "N*m/rad"), Ok("10 kg*m^2/(s^2*rad)"))
}

///|
test "convert rejects incompatible dimensions" {
  assert_eq(
    run_convert("3 m", "s"),
    Err("incompatible dimensions: cannot convert `3 m` to `s`"),
  )
}

///|
test "convert reports unknown unit symbol" {
  assert_eq(
    run_convert("3 foo/s", "m/s"),
    Err("invalid quantity expression `3 foo/s`: unknown unit symbol \"foo\""),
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
test "inspect unit symbol" {
  match run_inspect("N") {
    Ok(output) => {
      assert_true(output.contains("symbol: N"))
      assert_true(output.contains("unit: kg*m/s^2"))
      assert_true(output.contains("dimension:"))
    }
    Err(_) => assert_true(false)
  }
}

///|
test "si output format" {
  assert_eq(
    run_convert("9.8 m/s^2", "ft/s^2", format="si"),
    Ok("32.15223097112861 ft/s²"),
  )
}
