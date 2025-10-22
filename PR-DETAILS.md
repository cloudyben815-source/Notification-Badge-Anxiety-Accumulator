## Overview

This PR introduces two smart contracts that track and quantify the psychological burden of digital notification overload on the Stacks blockchain.

## Changes

### New Contracts

#### 1. `mark-all-as-read-guilt-meter.clar` (232 lines)
A comprehensive guilt tracking system that measures the moral weight of bulk email deletion.

**Features:**
- Guilt score calculation based on unread email count with tiered multipliers
- Four guilt levels: minimal, moderate, severe, catastrophic
- Per-user statistics tracking (total events, cumulative guilt, highest guilt)
- Global metrics aggregation
- Batch event recording support
- Owner-controlled contract activation toggle

**Key Functions:**
- `record-guilt-event` - Records a single guilt event with calculated scores
- `batch-record-guilt-events` - Process multiple guilt events in one transaction
- `get-user-stats` - Retrieve comprehensive user guilt statistics
- `calculate-guilt-preview` - Preview guilt score before committing
- `get-global-stats` - View system-wide guilt metrics

**Data Structures:**
- Event tracking with timestamps and guilt levels
- User statistics with cumulative and peak metrics
- Event counters for sequential ID generation
- Configurable guilt thresholds and multipliers

#### 2. `red-dot-stress-multiplier.clar` (333 lines)
An application-aware notification stress quantification system.

**Features:**
- Per-app notification tracking across multiple platforms
- Dynamic stress scoring with configurable multipliers
- Four stress categories: low, medium, high, critical
- Application registry with aggregate statistics
- User-app relationship tracking
- Batch notification logging
- Owner-controlled pause mechanism and stress multiplier adjustment

**Key Functions:**
- `log-notification-stress` - Record notification stress for a specific app
- `batch-log-notifications` - Log multiple app notifications simultaneously
- `get-app-stats` - View application-specific metrics
- `get-user-app-stats` - Check user's stress per application
- `set-stress-multiplier` - Adjust global stress calculation factor (owner only)
- `calculate-stress-preview` - Preview stress calculation before submission

**Data Structures:**
- Notification events linked to apps and users
- Application registry with usage statistics
- Per-user-per-app tracking
- Global metrics aggregation
- Configurable stress thresholds and calculation parameters

## Technical Details

### Implementation Highlights

**Smart Contract Architecture:**
- Pure Clarity implementation without cross-contract dependencies
- No trait usage, keeping contracts self-contained
- Proper error handling with descriptive error codes
- Read-only functions for safe data queries
- Owner-restricted administrative functions

**Data Management:**
- Efficient map-based storage for scalability
- Default values prevent missing data errors
- Incremental counters for unique event IDs
- Aggregate statistics for quick queries

**Calculation Logic:**
- Tiered multiplier systems for realistic scaling
- Maximum caps prevent overflow
- Preview functions for transparency
- Configurable thresholds for flexibility

### Testing

Both contracts have been validated with:
```bash
clarinet check
✔ 2 contracts checked
```

### Configuration

Updated `Clarinet.toml` with both contract definitions, enabling:
- Local development testing
- Deployment configuration
- Contract dependency management

## Use Cases

**Personal Tracking:**
- Monitor your own notification management patterns
- Identify high-stress applications
- Track guilt patterns over time

**Research:**
- Study psychological impact of digital notifications
- Analyze user behavior patterns
- Generate datasets for wellness studies

**Gamification:**
- Create challenges to reduce notification anxiety
- Compare anonymized stress metrics
- Build wellness applications

**Corporate Wellness:**
- Monitor team digital stress indicators
- Identify problematic notification sources
- Support employee wellbeing initiatives

## Security Considerations

- Owner-only administrative functions protected by principal checks
- Input validation on all public functions
- No external dependencies minimize attack surface
- Pause mechanisms for emergency situations

## Future Enhancements

- Integration with external notification APIs
- Enhanced analytics and visualization support
- Notification prediction models
- Social comparison features (anonymized)
- Mobile companion application

## Testing Instructions

```bash
# Install dependencies
npm install

# Run syntax check
clarinet check

# Run tests (when implemented)
npm test

# Deploy to devnet
clarinet deploy --devnet
```

## Documentation

Comprehensive README.md included with:
- System overview and features
- Installation instructions
- Usage examples
- API documentation
- Contributing guidelines

## Deployment Readiness

- ✅ Syntax validation passed
- ✅ No compilation errors
- ✅ Error handling implemented
- ✅ Read-only query functions
- ✅ Administrative controls
- ✅ Documentation complete

## Metrics

- **Total Lines Added:** 565+ lines of Clarity code
- **Contracts:** 2
- **Public Functions:** 11
- **Read-Only Functions:** 14
- **Data Maps:** 12
- **Error Codes:** 11

---

This implementation provides a solid foundation for tracking notification anxiety on-chain, with room for future enhancements and integrations.
