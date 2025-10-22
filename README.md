# Notification Badge Anxiety Accumulator

A blockchain-based system for tracking and quantifying the psychological weight of digital notification overload.

## Overview

The Notification Badge Anxiety Accumulator is a smart contract system built on the Stacks blockchain that measures and tracks the stress induced by unread notifications, emails, and red dot indicators across digital platforms. This project provides a transparent, immutable record of notification anxiety metrics.

## Features

### Mark All As Read Guilt Meter
- Tracks moral implications of using the "select all" option
- Records guilt scores associated with bulk email management
- Provides transparency around inbox zero strategies
- Maintains historical guilt patterns

### Red Dot Stress Multiplier
- Quantifies anxiety per notification bubble across applications
- Calculates cumulative stress scores
- Tracks notification counts and their psychological impact
- Generates stress reports based on notification density

## Smart Contracts

### 1. mark-all-as-read-guilt-meter
Measures and records the moral implications of nuclear 'select all' option for email management.

**Key Functions:**
- Record guilt events when marking all as read
- Calculate guilt scores based on unread count
- Track user guilt patterns over time
- Query historical guilt metrics

### 2. red-dot-stress-multiplier
Quantifies anxiety per notification bubble across all applications.

**Key Functions:**
- Log notification events with stress levels
- Calculate cumulative stress multipliers
- Track per-app notification anxiety
- Generate comprehensive stress reports

## Technology Stack

- **Blockchain:** Stacks
- **Smart Contract Language:** Clarity
- **Development Framework:** Clarinet
- **Testing:** Vitest

## Project Structure

```
Notification-Badge-Anxiety-Accumulator/
├── contracts/
│   ├── mark-all-as-read-guilt-meter.clar
│   └── red-dot-stress-multiplier.clar
├── tests/
│   ├── mark-all-as-read-guilt-meter.test.ts
│   └── red-dot-stress-multiplier.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
└── README.md
```

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Node.js and npm (for testing)
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/cloudyben815-source/Notification-Badge-Anxiety-Accumulator.git

# Navigate to project directory
cd Notification-Badge-Anxiety-Accumulator

# Install dependencies
npm install
```

### Development

```bash
# Check contract syntax
clarinet check

# Run tests
npm test

# Start Clarinet console
clarinet console
```

## Usage Examples

### Recording Guilt Events

```clarity
;; Record a guilt event for marking 100 emails as read
(contract-call? .mark-all-as-read-guilt-meter record-guilt-event u100)
```

### Tracking Notification Stress

```clarity
;; Log notification stress for 25 unread notifications
(contract-call? .red-dot-stress-multiplier log-notification-stress "email-app" u25)
```

## Use Cases

1. **Personal Productivity Analytics:** Track your own notification management patterns
2. **Research:** Study the psychological impact of digital notifications
3. **Gamification:** Create challenges around reducing notification anxiety
4. **Corporate Wellness:** Monitor employee digital stress indicators

## Data Privacy

All recorded metrics are anonymized and stored on the blockchain. Users maintain full control over their data and can choose what to share publicly.

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to your branch
5. Create a Pull Request

## Testing

Run the test suite to verify contract functionality:

```bash
npm test
```

## Deployment

The contracts can be deployed to:
- **Devnet:** For local testing
- **Testnet:** For staging and integration testing
- **Mainnet:** For production deployment

Deployment configurations are located in the `settings/` directory.

## Metrics Tracked

### Guilt Meter Metrics
- Total unread emails cleared
- Guilt score (calculated based on volume)
- Timestamp of guilt events
- Historical guilt patterns

### Stress Multiplier Metrics
- Notification count per application
- Stress level calculations
- Cumulative anxiety scores
- Time-based stress patterns

## Roadmap

- [ ] Add multi-platform notification aggregation
- [ ] Implement stress trend visualization
- [ ] Create notification prediction models
- [ ] Add social comparison features (anonymized)
- [ ] Develop mobile companion app

## License

MIT License - see LICENSE file for details

## Acknowledgments

- Built with [Clarinet](https://github.com/hirosystems/clarinet)
- Powered by [Stacks Blockchain](https://www.stacks.co/)
- Inspired by digital wellness research

## Contact

For questions, issues, or suggestions, please open an issue on GitHub.

## Disclaimer

This project is for educational and research purposes. Notification anxiety metrics should be interpreted within appropriate psychological contexts.
