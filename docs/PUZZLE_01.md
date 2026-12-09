# Puzzle 01 — The First Link

## Objective
Reach the Exit by finding the Archive key and changing the route of Door A.

## Rooms
- **A — Vestibule:** contains the Link Engine. Door A can lead to the Archive or Exit.
- **B — Archive:** contains the key. Door B always returns to the Vestibule.
- **C — Exit:** requires the Archive key.

## Intended solution
1. Start in the Vestibule. Door A initially leads to the Archive.
2. Use Door A to enter the Archive.
3. Inspect the Archive and collect the key.
4. Use Door B to return to the Vestibule.
5. Activate the Link Engine to redirect Door A to the Exit.
6. Use Door A and reach the Exit.

## Reset
The restart button restores the initial room, route, and key state.

## Prototype scope
This is a first logic-and-interface prototype. The isometric room illustration is a placeholder; character movement, animation, final environment art, audio, save data, and Android device testing are not implemented yet.
