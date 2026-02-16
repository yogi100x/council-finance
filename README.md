# Finance & CFO Council for Claude Code

A structured finance review system for Claude Code that simulates a panel of 11 senior finance experts reviewing your financial artifacts. Each expert has distinct domain expertise, thinking patterns, and signature questions — producing actionable, prioritized feedback with cross-domain financial insights.

## What It Does

When you ask Claude Code to review a pricing model, billing code, fundraising deck, or any financial artifact, the council:

1. **Selects 3-6 relevant experts** from a roster of 11 based on the artifact's financial domain
2. **Each expert reviews independently** from their specialized perspective
3. **Experts challenge each other's findings** (cross-member deliberation)
4. **A devil's advocate** (non-panel member) provides informed contrarian perspective
5. **Produces a prioritized consensus** with severity, confidence, financial impact, and tradeoff analysis

Or if the artifact is sound: **"Ship It"** — no manufactured concerns.

## The Council

| Expert | Role | Signature Question |
|--------|------|--------------------|
| **Dr. Sarah Lin** | CFO / Financial Strategist | *"How many months of runway does this decision buy or cost us?"* |
| **Marcus Grant** | SaaS Pricing Specialist | *"What's the price elasticity here — would 2x price lose more than 50% of buyers?"* |
| **Dr. Amira Hassan** | Revenue Operations Lead | *"What happens when a subscription renews, a refund is requested, and a credit is partially used — simultaneously?"* |
| **David Park** | Marketplace Economist | *"Does this pricing make both sides of the marketplace better off?"* |
| **Dr. Elena Kowalski** | Cost Analyst & FinOps | *"What's the fully-loaded cost per transaction, and how does it change at 10x volume?"* |
| **James Thornton** | LTD & Deal Structure Specialist | *"If 10,000 users buy this deal, can the business sustain the cost in year 3?"* |
| **Dr. Nadia Osei** | Tax & Financial Compliance | *"When exactly is this revenue recognizable, and have we accounted for the deferred revenue liability?"* |
| **Victor Huang** | Fundraising & Capital Strategy | *"What does this decision look like to an investor reviewing our data room?"* |
| **Rachel Simmons** | FP&A & Strategic Finance | *"If we commit to this spend, what does our P&L look like in Q3 under the pessimistic scenario?"* |
| **Dr. Catherine Reeves** | Treasury & Cash Management | *"If all receivables delay by 30 days and payables accelerate, do we still make payroll?"* |
| **Robert Achebe** | Accounting & Financial Controls | *"Can an auditor trace this transaction from invoice to bank statement to ledger entry without a gap?"* |

Not every expert reviews every artifact. The council dynamically selects the relevant panel based on domain tags.

## Five Query Modes

| Mode | Trigger | Best For |
|------|---------|----------|
| **Review** | `council-finance review [artifact]` | Full structured review with deliberation, devil's advocate, and consensus |
| **Quick** | `council-finance quick [artifact]` | Fast 1-2 sentence verdicts from each expert + consensus table |
| **Question** | `ask the finance council: [question]` | Get expert perspectives on a financial decision or strategy question |
| **Stress Test** | `finance stress test [model/pricing]` | Adversarial analysis — every expert tries to break your model |
| **Estimate** | `finance estimate: [cost/revenue question]` | Quantified estimates with assumptions from relevant experts |

## Coverage by Business Stage

```
Bootstrap ──── Fundraising ──── Growth ──── Scale ──── Exit
    │               │              │          │          │
    Sarah           Victor         Amira      Rachel     Victor
    Elena           Sarah          David      Nadia      Sarah
    Marcus          Rachel         Marcus     Amira      Nadia
    Robert          Nadia          Elena      Catherine  Robert
```

## What Gets Reviewed

The council can review any artifact with financial implications:

- **Pricing & Packaging** — tier structures, credit models, freemium design, usage-based pricing
- **Lifetime Deals** — LTD economics, deal caps, AppSumo structures, sustainability modeling
- **Billing & Payments** — subscription logic, webhook handlers, credit allocation code, refund flows
- **Unit Economics** — cost per transaction, COGS analysis, margin modeling, API cost projections
- **Fundraising** — pitch deck financials, cap tables, term sheets, valuation models
- **Budgeting** — annual plans, hiring economics, departmental allocation, scenario planning
- **Revenue Recognition** — ASC 606 / IFRS 15 compliance, deferred revenue, contract accounting
- **Tax Strategy** — international tax implications, VAT/GST digital services, transfer pricing
- **Treasury** — cash flow projections, working capital, FX exposure, liquidity planning
- **Accounting** — chart of accounts, month-end close, audit readiness, internal controls
- **Marketplace Economics** — take rates, supply/demand balancing, incentive alignment, credit systems

## Output Format

Every review starts with a TL;DR:

```
## TL;DR — Finance Council Verdict

Ship It | X issues found (N P0, N P1, N P2, N P3)

Top findings:
1. P0 [HIGH] Revenue recognition timing creates $X deferred liability — Nadia
2. P1 [HIGH] Margin drops from 40% to 8% at 10K users due to API costs — Elena
3. P1 [MED] LTD deal unsustainable past year 2 without conversion — James

Devil's advocate (Catherine): Cash flow timing risk underweighted — 60-day settlement gap not modeled
```

Followed by detailed expert reviews, cross-member deliberation, and prioritized consensus table with estimated financial impact.

## Installation

### Option 1: Copy to your project (recommended)

```bash
# Create the skill directory
mkdir -p .claude/skills/council-finance

# Download the skill file
curl -o .claude/skills/council-finance/skill.md \
  https://raw.githubusercontent.com/yogi100x/council-finance/main/council-finance/skill.md
```

### Option 2: Clone and copy

```bash
git clone https://github.com/yogi100x/council-finance.git /tmp/council-finance

# Copy to your project
cp -r /tmp/council-finance/council-finance .claude/skills/

rm -rf /tmp/council-finance
```

### Option 3: One-liner install script

```bash
bash <(curl -s https://raw.githubusercontent.com/yogi100x/council-finance/main/install.sh)
```

## Verification

After installation, start Claude Code in your project and ask:

```
> council-finance review our pricing model
```

or

```
> ask the finance council: should we offer a lifetime deal?
```

Claude Code should automatically detect the skill and assemble the relevant expert panel.

## Requirements

- [Claude Code](https://claude.ai/claude-code) CLI
- A project directory with `.claude/` folder (created automatically by the installer)

## Related Councils

- [**council-review**](https://github.com/yogi100x/council-review) — Technical engineering council (10 senior engineers)

## License

MIT
