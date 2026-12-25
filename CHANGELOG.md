# Changelog

## clicky-finder 1.1.0

- Asks the server where the clicky lies now (`#clicky_where`, said only to the server) on zone-in, every 5 minutes
  and on `/clicky refresh`. Clickies that move each time the zone starts now get a dot and a distance, and one that
  has been picked up says so ("Picked up: back within 6 hours"). A server without the command never answers, and the
  window shows the built-in spot as before.
- Asks for two more permissions: `chat` (to send `#clicky_where`) and `events` (to read the answer).

## clicky-finder 1.0.1

- The locations are now the places the server puts the items, on ground a player on foot can reach (before: the
  server's raw spawn points, some under the floor or out of reach). The height is the floor's, so the distance is
  honest.
- A clicky that the server puts at a new place every time the zone starts has no fixed spot: the window shows its name
  and says so, with a grey dot and no distance.

## clicky-finder 1.0.0

- First release.
