# Lettris

A falling-block word puzzle game built with Flutter and Riverpod. Drop letter tetrominoes, spell English words horizontally or vertically, and chain gravity cascades for escalating multipliers.

**Play online:** [https://kbtale.github.io/lettris/](https://kbtale.github.io/lettris/)

<p align="center">
  <img src="docs/screenshot.png" alt="Lettris gameplay screenshot" width="360" />
</p>

## Gameplay

- **Spell words to clear tiles:** Every tetromino carries weighted Scrabble-style letters. Line up 3 or more letters horizontally or vertically to form any word in the bundled public-domain ENABLE1 dictionary (~125k words, 3 to 10 letters).
- **Words inside runs:** You do not need to fill an entire row. Lettris detects the longest non-overlapping valid words embedded inside any contiguous row or column run (for example, `WORD` inside `QWORDZ`).
- **Gravity cascades:** Cleared tiles disappear and remaining letters drop under gravity. Any new words formed after tiles settle clear automatically with escalating cascade multipliers (`x2`, `x3`, ...).
- **Wildcard tiles (`*`):** Rare gold wildcard tiles match any letter during word formation.
- **Complete lines:** Filling all 10 columns of a row clears the line and awards a line-clear bonus.
- **Standard falling-block feel:** 7-bag piece distribution, SRS wall kicks, hold piece, 5-piece next queue, ghost piece preview, and dynamic gravity speedup as you level up.
- **Custom word sets & bilingual UI:** Create custom dictionaries in Word Sets and switch the interface between English (`EN`) and Spanish (`ES`).

## Controls

All keyboard bindings can be customized in **Settings**.

| Action | Default Keys | Mobile / Touch |
|---|---|---|
| Move left / right | `Left` / `Right` or `A` / `D` | Swipe left / right or on-screen buttons |
| Rotate clockwise | `Up`, `X`, or `W` | Tap board or rotate button |
| Rotate counter-clockwise | `Z` | Rotate-left button |
| Soft drop | `Down` or `S` | Drag down or down button |
| Hard drop | `Space` | Fast swipe down or drop button |
| Hold piece | `C` or `Shift` | Swipe up, tap Hold, or hold button |
| Pause / Resume | `P` or `Esc` | Pause button |
| Restart | `R` | Restart button |
| Mute / Unmute | `M` | Sound button |

## Scoring

- **Word length base points:** 3 letters = `100`, 4 = `200`, 5 = `400`, 6 = `800`, 7 = `1600`, 8+ = `2000 + 400 * (length - 8)`.
- **Letter values:** Common (`A, E, I, O, U, N, R, T, L, S`) = `10`, Medium (`D, G, B, C, M, P`) = `20`, Hard (`F, H, V, W, Y`) = `30`, Rare (`K, J, X, Q, Z`) = `50`.
- **Bonuses:** Vertical words earn `1.5x`. Perfect-line words (spanning all 10 columns) earn `3x + 1000`.
- **Multipliers:** Multiple words cleared in a single step multiply by combo count (`2x`, `3x`, `5x` for 4+), and each gravity cascade multiplies by the cascade step (`x2`, `x3`, ...).
- **Complete lines:** 1 line = `100`, 2 = `300`, 3 = `500`, 4 = `800`.

## Local Development

Requires Flutter (stable channel) and Dart SDK `^3.9.0`.

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

To regenerate codegen files (`.freezed.dart` / `.g.dart`), the bundled ENABLE1 dictionary, or the synthesized SFX WAVs:

```bash
dart run build_runner build --delete-conflicting-outputs
dart run tool/build_enable1.dart
dart run tool/build_sfx.dart
```

To build the web release locally:

```bash
flutter build web --release
```

## License

MIT. See [LICENSE](LICENSE).
