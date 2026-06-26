# units-converter

**English** | [简体中文](README_zh.md)

`units-converter` is a small MoonBit CLI powered by
[`FrozenLemonTee/LunarUnits`](https://github.com/FrozenLemonTee/LunarUnits).
Its executable command is intended to be `uc`.

This project only handles unit parsing, unit conversion and dimension
compatibility checks. Formula calculation belongs in a separate CLI.

## Usage

During development, run the command through `moon`:

```bash
moon run cmd/main -- "9.8 m/s^2" "ft/s^2"
moon run cmd/main -- "60 km/h" "m/s"
moon run cmd/main -- "1 kWh" "J"
moon run cmd/main -- "3 m" "s"
```

Subcommands:

```bash
moon run cmd/main -- parse "9.8 m/s^2"
moon run cmd/main -- parse-unit "kg*m/s^2"
moon run cmd/main -- inspect N
```

Output format:

```bash
moon run cmd/main -- --format si "9.8 m/s^2" "ft/s^2"
moon run cmd/main -- --format latex "9.8 m/s^2" "ft/s^2"
```

Help:

```bash
moon run cmd/main -- --help
moon run cmd/main -- parse --help
```

## Why LunarUnits

This CLI does not maintain its own unit table or conversion rules. It delegates
to LunarUnits for:

- parsing quantity and unit expressions;
- resolving symbols through the preset catalog;
- checking dimensional compatibility before conversion;
- formatting quantities and units.

That means invalid conversions such as `3 m` to `s` are rejected by the same
dimension model used by LunarUnits itself.

## Development

```bash
moon test
moon info
moon fmt
```
