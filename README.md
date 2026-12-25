# Hailstone add-ons

Add-ons for the [Hailstone](https://github.com/projecthailstone) client. Each add-on is a folder here and is
released under its own tag, `<name>-v<version>`.

## Clicky Finder

A small movable window that points you to the hidden illusion clicky in the zone you are in: a coloured dot, the
distance, and, once you are close, the item's name.

| Dot | Distance (3D units) |
|---|---|
| red | over 500 |
| yellow | 200 to 500 |
| green | 50 to 200 |
| bright green, pulsing | under 50 |

- The item's name shows from 200 units in. The thresholds are constants at the top of `clicky-finder/init.lua`.
- In a zone with no entry the window says so and the dot is grey.
- In some zones the server puts the item at a new place every time the zone starts. There is no spot to point to
  there: the window shows the item's name, a grey dot and "Moves each time the zone starts".
- There is no arrow: the script has no reliable bearing to a point.
- On a server that knows `#clicky_where` (BFEvolved), the window asks where the clicky lies now on zone-in, every 5
  minutes and on `/clicky refresh`: moving clickies get a dot too, and a picked-up one shows "Picked up: back within
  6 hours". Elsewhere it shows the built-in spot, and close by "Here, or already picked up" (Hailstone gives scripts
  no ground-item view).
- `/clicky` shows or hides the window; `/clicky refresh` asks the server again.

The locations are obfuscated, not secured: they are keyed by a hash of the zone name and encrypted so they are not
readable in the source, but anyone who reads the script can decode them.

### Install

In Hailstone, open **Add-ons** on the login screen and paste:

```
ragnarokv2/hailstone-addons@clicky-finder-v1.1.0
```

(`https://github.com/ragnarokv2/hailstone-addons` installs the newest release, whichever add-on that is.) Press Look,
then Install. It asks for `read` (your position and zone), `ui` (its window), `commands` (`/clicky`), `chat` (to send
`#clicky_where`) and `events` (to read the answer). Start it with
`/lua run clicky-finder`.

By hand: copy the `clicky-finder` folder into `scripts/lua/` (it needs only `init.lua`).

## Layout and releases

Hailstone reads one manifest per release, so one release is one add-on: `tools/release.sh <name> <version> "<text>"`
builds the manifest and package with the client's `tools/make_addon.py` (`HAILSTONE_SRC` points at a client
checkout) and publishes release `<name>-v<version>`.

See `CHANGELOG.md`. `lua clicky-finder/test.lua` runs the decoding checks (Lua 5.4; CI runs it).

## License

MIT, see `LICENSE`.
