## Command to update dependencies

Use `flutter packages get` to fetch new packages.

## Command to publish the package

Use `dart pub publish` to publish new packages. Before that, make sure you have push the code to the main branch.

## How to generate the generated classes

```shell
dart run build_runner build
```

## Example usage

The font is registered by the package and can be used with the `Aniron`, `BebasNeue`, `ChronoType`, `CinzelDecorative`, `Creepster`, `GabrWFF`, `HarryP`, `InstrumentSerif`, `MountainsOfChristmas`, `NotoSans`, `Oswald`, `PatrickHand`, `RacingSansOne`, `Ringbearer`, `Roboto`, `RobotoCondensed`, `RobotoMono`, `SourceSans3` and `TimesTelex` family:

```dart
Text(
  'Hello, World!',
  style: const TextStyle(
    fontFamily: 'Oswald',
    package: 'feech_font_en',
  ),
)
```

```dart
Text(
  'Hello, World!',
  style: const TextStyle(
    fontFamily: 'packages/feech_font_en/Oswald',
  ),
)
```

## Additional information

Contact me via shanyuliang@gmail.com
