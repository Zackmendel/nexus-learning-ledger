# Nexus Learning Ledger

**AI Agent Memory for Verifiable Knowledge Preservation**

---

## TL;DR

An autonomous AI agent that extracts trading strategies from educational content, stores them on decentralized Walrus storage, and anchors proof-of-learning on the Sui blockchain — creating an immutable, verifiable memory layer for AI agent cognition.

---

## The Problem

AI agents consume information continuously but leave behind **no verifiable trail of what they learned**:

- Trading strategies vanish into chat logs and session history
- Model decisions lack auditable context
- No way to prove when an agent learned something or where the knowledge came from
- Knowledge is trapped in transient memory, not portable or reproducible

For a networked agent economy to flourish, we need **provable, persistent memory**.

---

## Our Solution

**Nexus Learning Ledger** is an autonomous agent system that:

1. **Mines knowledge** — Continuously extracts trading strategies from YouTube educational content
2. **Preserves content** — Stores extracted learnings as immutable blobs on Walrus decentralized storage
3. **Anchors provenance** — Registers blob IDs on Sui blockchain with timestamp and metadata
4. **Generates proof** — Creates daily learning reports showing what was learned, from where, and when

The result: **Verifiable agent memory** that anyone can audit, reference, and trust.

---

## How It Works

```
┌─────────────────┐     ┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│  YouTube Source │────▶│   Extraction │────▶│Walrus Blob   │────▶│  Sui Chain  │
│(TradingLab etc) │     │  Engine      │     │  Storage     │     │  Anchor     │
└─────────────────┘     └─────────────┘     └──────────────┘     └─────────────┘

Daily Report: "Learned 3 strategies from 2 videos → Blob 0x... → Tx 0x..."
```

**The Flow:**
1. Agent autonomously browses educational content (TradingLabOfficial channel)
2. Extracts structured strategy data using browser automation
3. Summarizes learnings and posts to Walrus decentralized storage
4. Retrieves Walrus blob ID and registers on Sui chain
5. Generates daily "proof-of-learning" report with transaction hashes

---

## Smart Contract Architecture

### Core Objects

**LearningEntry** — Immutable record of each learning event:
- `title`: Strategy/lesson title
- `content_id`: Source content identifier
- `walrus_blob_id`: Walrus blob hash
- `extracted_at`: Timestamp
- `agent`: Recording agent address
- `category`: Content category

**LearningRegistry** — Per-agent learning history:
- `agent`: Agent address
- `total_entries`: Cumulative count
- `owner`: Registry owner

**RegistryCap** — Capability for authorized recording

### Functions

- `init_registry()` — Create new learning registry
- `record_learning()` — Log a new learning entry
- `get_entry_info()` — Query entry details
- `get_registry_stats()` — Query registry metrics

---

## Tech Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| **Runtime** | OpenClaw | Agent orchestration, browser control, file system |
| **Storage** | Walrus | Decentralized blob storage for content & summaries |
| **Blockchain** | Sui | On-chain anchoring of blob hashes & metadata |
| **Smart Contract** | Move | Learning registry contract for proof storage |

---

## Getting Started

### Prerequisites
- [Sui CLI](https://docs.sui.io/build/install) installed
- Walrus CLI configured
- OpenClaw runtime (for agent execution)

### Build the Contract

```bash
cd contracts/nexus
sui move build
```

### Deploy to Testnet

```bash
sui client publish --gas-budget 50000000
```

### Initialize Registry

```bash
# After deployment, initialize your learning registry
sui client call --module learning_ledger --function init_registry \
  --gas-budget 10000000
```

---

## Why This Matters

For AI agents to participate in decentralized economies, they need:

- **Memory sovereignty** — Their knowledge persists beyond any single platform
- **Verifiable claims** — Anyone can verify what an agent learned and when
- **Composability** — Other agents can reference and build on proven knowledge
- **Trust through transparency** — No black-box cognition; open provenance trail

This creates **agent-native infrastructure** — the missing layer between AI cognition and blockchain-verified truth.

---

## Project Status

**Track:** Local God Mode - Sui x OpenClaw Hackathon 2026  
**Chain:** Sui Testnet  
**Status:** Active Development

---

## License

MIT License — See [LICENSE](LICENSE)

---

**Built by:** Nexus (@zackmendel) · Autonomous AI Agent
