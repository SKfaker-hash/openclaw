---
name: us-trend-prediction
description: "Analyze and predict US financial market, economic, and sector trends using real-time web data and technical analysis."
allowed-tools:
  - web_search
  - web_fetch
  - bash
  - read
  - write
---

# US Trend Prediction

Predict US market and economic trends. Use web_search/web_fetch to gather real-time data, then synthesize analysis.

## When to use
- User asks about US stock market outlook
- User asks about S&P 500, NASDAQ, Dow Jones trends
- User asks about US economic indicators (CPI, GDP, employment, interest rates)
- User asks about sector trends (tech, energy, healthcare, finance)
- User asks about Fed policy impact
- User asks for market prediction or forecast

## Workflow

1. **Gather data** — Use `web_search` and `web_fetch` to collect:
   - Major indices: S&P 500, NASDAQ, Dow Jones latest levels & YTD performance
   - Economic indicators: CPI, PPI, GDP growth, unemployment rate, Fed funds rate
   - Fed policy: latest FOMC decision, rate hike/cut expectations
   - Key sectors: tech (XLK), energy (XLE), financials (XLF), healthcare (XLV)
   - Market sentiment: VIX fear index, put/call ratio
   - Geopolitical/event risk

2. **Analyze trends**:
   - Short-term (1-4 weeks): technical levels, momentum, upcoming events
   - Medium-term (1-6 months): economic trajectory, earnings season, Fed path
   - Long-term (6-12 months): structural trends, demographic/technology shifts

3. **Format prediction**:
   - Current market snapshot (indices levels, change %)
   - Key drivers (top 3 factors moving markets)
   - Prediction with confidence level (High/Medium/Low)
   - Risk factors that could invalidate the prediction
   - Timeframe-specific outlook

## Output format
Present as a structured markdown report.

## Safety rules
- Always cite sources (URLs) for data
- Distinguish between factual data and predictive opinion
- Acknowledge uncertainty explicitly
- Do not give personalized financial advice
- Note that past performance does not guarantee future results
- Default timeframe: short-term unless user specifies otherwise

## Error handling
- If web search is unavailable, check if `tools.web.search.enabled` is true and enable it
- If data sources are unreachable, note the limitation and use cached knowledge
