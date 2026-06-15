# Gameplay

## Setup Flow

At spawn, Zombies Director opens a setup panel. The Director systems wait until
`Start Run` is confirmed.

- `ADS`: move selection up.
- `FIRE`: move selection down.
- `USE`: change the selected option.
- `MELEE`: confirm `Start Run`.

Setup options:

- Seed preset.
- Challenge.
- Difficulty.
- Contracts enabled or disabled.
- Start Run.

## Challenges

The selected challenge uses the deterministic event RNG stream unless the setup
menu overrides it:

- Sharpshooter: complete the team headshot target before the deadline.
- Untouchable: survive three rounds without a team down.
- Reaper: reach the team kill target.
- Director's Choice: complete two contracts.

## Contracts

At the start of each round, players vote for a contract:

- USE: Head Hunter.
- FIRE: Speed Round.
- ADS: Flawless Round.

The majority vote wins. Ties are resolved through the deterministic contract
RNG stream. Completed contracts grant points and can offer upgrades.

Contract targets adapt when the contract starts:

- Head Hunter scales from active zombies, player count, and round number.
- Speed Round scales its time limit from active zombies, player count, and
  round number.
- Flawless Round remains a zero-down objective because its difficulty already
  scales naturally with the current team and zombie pressure.

## Difficulty

Difficulty currently sets the starting Director pressure:

- Chill: lower pressure start.
- Standard: default pressure start.
- Nightmare: higher pressure start.

The pressure monitor continues adapting after the run begins.
