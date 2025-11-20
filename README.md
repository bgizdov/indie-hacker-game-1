# 🚀 Indie Hacker Simulator

A TIC-80 game where you build a startup and try to reach $10,000 MRR before running out of cash!

![Game Screenshot](screenshot.png)

## 🎮 How to Play

### Installation
1. Download and install [TIC-80](https://tic80.com)
2. Open TIC-80
3. Type `new lua` in the console
4. Press `ESC` to open the code editor
5. Copy the contents of `game.lua` and paste it into the editor
6. Press `CTRL+R` (or `CMD+R` on Mac) to run the game

### Game Objective
- **Win**: Reach **$10,000 MRR** (Monthly Recurring Revenue)
- **Lose**: Run out of **Cash** (goes below $0)

## 📊 Resources

- **Cash**: Starting capital ($1,000). Decreases by $50/day for living expenses
- **MRR**: Monthly Recurring Revenue. Your goal is $10,000
- **Energy**: 100 max. Refills each day. Required for all actions
- **Product**: 0-100%. Quality of your product. Higher = better launch
- **Hype**: Marketing multiplier. Affects launch success

## 🎯 Actions

### Code (30 Energy)
Build your product. Increases Product by 5-10%.

### X/Twitter (10 Energy)
Post hot takes and threads:
- 10% chance: **Viral!** +50 Hype
- 10% chance: **Cancelled!** -20 Hype
- 80% chance: Normal post +5 Hype

### LinkedIn (20 Energy)
Write thought leadership content. Steady +10 Hype.

### Reddit (15 Energy)
Post to r/startups:
- 40% chance: **Front page!** +25 Hype
- 60% chance: **Downvoted** -5 Hype

### Launch (Product Hunt) (50 Energy)
Launch your product! Requires:
- Product ≥ 50%
- Can only launch once

Success formula: `(Product × 0.5) + (Hype × 0.5) + Random(0-50)`

### Sleep
- Advance to next day
- Restore Energy to 100
- Pay $50 rent
- 5% MRR churn (if you have revenue)
- Collect daily revenue from MRR

## 🎲 Strategy Tips

1. **Build first**: Get your Product to at least 50% before launching
2. **Generate hype**: Use social platforms to build hype before launch
3. **Manage energy**: Plan your daily actions carefully
4. **Watch your cash**: You have ~20 days before bankruptcy if you don't generate revenue
5. **Launch timing**: Balance product quality and hype for maximum MRR

## 🛠️ Technical Details

- **Engine**: TIC-80
- **Language**: Lua
- **Resolution**: 240×136 pixels
- **Controls**: Mouse-based UI

## 📝 License

Feel free to modify and share!

---

Built with ☕ and late nights. Good luck, indie hacker! 🚀
