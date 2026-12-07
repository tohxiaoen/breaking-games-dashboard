# Breaking Games: Marketing & Cart Abandonment Analytics

SQL analytics project from the Breaking Games data externship (Extern). It turns six disconnected CSV exports into a relational SQLite database, then answers one question: **where should the business spend, and where should it pull back?**

🔗 **[Live dashboard](https://tohxiaoen.github.io/breaking-games-dashboard/)**

## Stack
SQLite · DB Browser for SQLite · SQL (CTEs, JOINs, CASE, window functions) · HTML/CSS/JS dashboard

## Approach
1. **Load & explore:** imported 6 raw CSVs and profiled nulls, duplicates and date ranges
2. **Model:** designed linked tables with keys to trace a customer from first ad click to purchase
3. **Product performance:** ranked the catalog by revenue and built summary tables
4. **Channel attribution:** grouped 400+ messy referrers into clean channels and calculated ROI per channel and Meta campaign
5. **Cart abandonment:** flagged bot traffic and recalculated the true abandonment rate
6. **Dashboard:** KPIs, findings and recommendations for non-technical stakeholders

## Key findings
| Area | Finding |
|---|---|
| Abandonment | The raw rate was ~91%. After removing bot carts, the **real rate is 50.8%** |
| Marketing | Meta cost **~$329 per checkout session**, the worst of any channel |
| Channels | Organic search converts at **~3.8x Meta's rate** with $0 ad spend |
| Products | The top product drives **21.8% of revenue** (concentration risk) |

## Recommendations
- Reallocate underperforming Meta spend
- Add cart-recovery emails and show shipping costs earlier at checkout
- Agree on bot-filtering rules before reporting any conversion metric

## Data caveats
- Cart and order data cover different date ranges, so some product "0 order" gaps aren't real
- Bot rules are heuristic, and the borderline bulk carts were kept on a watch list rather than removed
- The dataset belongs to the externship and isn't included in this repo

## Author
Toh Xiao En · aspiring Data Analyst
