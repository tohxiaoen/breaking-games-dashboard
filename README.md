# Breaking Games: Marketing & Cart Abandonment Analytics
**Data-Privacy notice:** The database schema and sample datasets used in this externship project contain synthetic, non-sensitive data created specifically for architectural demonstration and public portfolio sharing.

SQL analytics project from the Breaking Games data externship (Extern). It turns six disconnected CSV exports into a relational SQLite database, then answers one question: **where should the business spend, and where should it pull back?**

🔗 **[Live dashboard](https://tohxiaoen.github.io/breaking-games-dashboard/)**

## Stack
SQLite · DB Browser for SQLite · SQL (CTEs, JOINs, CASE, window functions) · HTML/CSS/JS dashboard

## Approach
1. **Load and explore:** imported 6 raw CSVs and profiled nulls, duplicates and date ranges
2. **Model:** linked tables with keys, including a referrer dimension (`dim_referrer`)
3. **Product performance:** ranked the catalog by revenue and built summary tables
4. **Channels:** grouped 400+ raw referrers into channels; compared checkout rate and Meta spend
5. **Cart abandonment:** matched date ranges, removed suspected bot carts, recalculated the rate
6. **Dashboard:** KPIs, findings and recommendations for non-technical stakeholders

## Key findings
Data: Jan 1 to Jul 29, 2025 (orders: July 2025 only).

| Area | Finding | Read with care |
|---|---|---|
| Abandonment | 91.2% naive, **50.8% adjusted** | The naive figure compared 9 years of carts with 1 month of orders; 28 bot carts (2.6%) were also removed |
| Meta | **~$329 per checkout session** | Blends campaigns with different goals; not cost per purchase or ROI |
| Channels | Organic search checkout rate is **~3.8x Meta's** | Checkouts per pageview, not purchases; visitor intent differs |
| Products | Top product is **21.8% of revenue**; the Eldervale family is 65% | Concentration risk |

## Recommendations
- Verify tracking on the weakest Meta campaigns, then test moving part of their budget
- A/B test cart-recovery emails and earlier shipping costs
- Agree bot-filtering rules before reporting conversion metrics

## Repo layout
| Path | Contents |
|---|---|
| `index.html` | Dashboard (figures are typed in, not generated from the database) |
| `sql/` | Product, spend, cart and bot-rule queries |
| `tests/test_sql.py` | Checks that the queries run on an empty stub schema, plus the bot-rule boundary |

Run the check with `python3 tests/test_sql.py`.

## Limitations
- No session ID links referrals, checkouts and orders, so there is no end-to-end attribution
- Bot rules are heuristic; 194 bulk carts are on a watch list and were not removed
- The queries behind the channel taxonomy and the 50.8% rate are not yet in this repo
- The dataset belongs to the externship and is not included, so results cannot be reproduced from this repo alone

## Author
Toh Xiao En · aspiring Data Analyst
