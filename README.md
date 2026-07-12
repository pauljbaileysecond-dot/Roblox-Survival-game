# Roblox Survival Game

A Piggy-inspired asymmetric horror survival game with a custom dark-horror homescreen, map voting, keys/doors escape gameplay, shop/skins, owner panel, and admin panel.

## Requirements

- [Roblox Studio](https://create.roblox.com/)
- [Rojo](https://rojo.space/) 7.x
- [Rojo Studio plugin](https://rojo.space/docs/v7/getting-started/installation/)

## Setup

1. Clone this repository.
2. Open Roblox Studio and create a new **Baseplate** place (or open an existing place).
3. In a terminal, run:

```bash
rojo serve
```

4. In Studio, connect the Rojo plugin to `localhost:34872`.
5. Press **Play** to test.

## Configure Owner

Edit `src/Shared/Config/Owners.luau` and replace `YOUR_ROBLOX_USERNAME` with your Roblox username to access the owner panel and exclusive skins.

## Project Structure

```
src/
├── Server/          # ServerScriptService — game logic
├── Client/          # StarterPlayerScripts — client controllers
├── Shared/          # ReplicatedStorage — configs, remotes, utils
└── UI/              # ReplicatedStorage — UI module builders
```

## Game Flow

Lobby → Map Vote → Intermission → Round → Results → Lobby

## Maps

Maps are procedurally generated on server start into `Workspace.MapTemplates` and cloned at round time:

- **Alley District** — Red + Blue key doors, one escape
- **Subway Ruins** — Red + Blue + Green key doors, one escape

## Roles

- **Owner** — Hardcoded in `Owners.luau`; full game control panel + exclusive skins
- **Admin** — Promoted by owners in-game; separate moderation panel
- **Killer** — Chases survivors each round
- **Survivor** — Collect keys, open doors, escape

## Testing Solo

Set `GameConfig.MinPlayersToStart = 1` in `src/Shared/Config/GameConfig.luau` for solo testing. A bot killer AI activates when only one player is in a round.
