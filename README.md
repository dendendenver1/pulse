# Pulse

A lightweight FiveM Lua client script that sends randomized spam/advertisement texts to players as background immersion using GTA's default notification system.

## Features

- **Randomized Messages**: Four categories of messages (spam/scams, business promotions, news/gossip, flavor texts)
- **Configurable Timing**: Messages appear every 10-20 minutes with randomized intervals
- **Toggle Command**: Players can enable/disable notifications with `/toggleads`
- **Default GTA UI**: Uses native GTA notification style (no custom phone UI)
- **Client-Side Only**: Lightweight script that runs entirely on the client
- **Non-Intrusive**: Designed to enhance immersion without being spammy

## Installation

1. Download the latest release
2. Extract the files to your FiveM server's resources folder
3. Add `ensure pulse` to your `server.cfg`
4. Restart your server

## Usage

### Player Commands
- `/toggleads` - Enable or disable advertisement notifications

### Configuration

Edit the `Config` table in `client.lua` to customize:

```lua
local Config = {
    enabled = true,           -- Default state when players join
    minInterval = 600000,     -- Minimum time between ads (10 minutes)
    maxInterval = 1200000,    -- Maximum time between ads (20 minutes)
}
```

### Message Categories

The script includes four categories of messages:

- **Spam/Scams**: Fake promotions and scam messages
- **Business**: Legitimate GTA business advertisements  
- **News/Gossip**: Local news and city updates
- **Flavor**: General tips and Los Santos facts

## Customization

You can easily add or modify messages by editing the `messages` table in `client.lua`. Each category supports unlimited messages.

## Requirements

- FiveM Server
- No additional dependencies required

## License

This project is open source and available under the MIT License.
