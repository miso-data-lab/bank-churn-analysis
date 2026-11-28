# Why Do Bank Customers Leave? A Churn Analysis

**Author:** Miso
**Tools:** SQL (DuckDB) in Jupyter Notebook · AI-assisted, human-reviewed

## 1. The business question

A retail bank lost more customers last year than expected. The head of retail has a budget for retention next quarter and asks:

> **Which customers are most likely to leave, and where should we spend the retention budget?**

I started with three hypotheses:

1. Customers with **only one simple product** have a weak relationship with the bank. Many opened the account for a short-term reason (a high-interest savings promotion or a cash-back offer) and leave when it ends.
2. **Inactive customers** are more likely to leave. Disappointed clients often stop using the account first, then close it.
3. Customers who had an **unresolved complaint or fraud issue** lose trust. *(This dataset has no complaint data, so I could not test this one. See Limitations.)*

## 2. Data

- Public dataset: "Churn_Modelling" (Kaggle), 10,000 customers of a European retail bank
- Key fields: age, number of products, active member flag, balance, country, `Exited` (1 = customer left)
- Metric: **churn rate = customers who left in a group ÷ all customers in that group**

## 3. Key findings

Overall churn rate: **20.4%**

| Finding | Churn rate |
| --- | --- |
| Customers aged **50–59** | **56.0%** (vs 10.9% for ages 30–39) |
| **Inactive** customers | **26.9%** (vs 14.3% for active customers, about 1.9x) |
| Customers with **1 product** | **27.7%** (vs 7.6% with 2 products) |
| Customers with **3–4 products** | **82.7% / 100%** (only 326 customers, 3% of the base) |

**What I think is behind the numbers:**

- **Pre-retirement consolidation.** Churn peaks at 50–59 and drops again after 60. People in their 50s are planning for retirement: they compare rates, look for advice, and move everything to one institution. After retirement those decisions are already made.
- **Two products is the "healthy" relationship.** One product is too weak to keep a client. But more is not always better: customers with 3–4 products were older (43–46 vs 38–40 on average) and less active, and almost all of them left. Extra products that don't match a client's real needs may lead to frustration when fees add up or problems are not solved.

## 4. Recommendations

| Who | What | Why |
| --- | --- | --- |
| Clients aged ~50 with larger balances | Proactive retirement-planning meeting with an advisor (RRIF, annuities, account consolidation) | Be the bank they consolidate **into**, before they shop around |
| Inactive clients | A full product review conversation plus a loyal-customer offer | They are often not unhappy, just unmanaged for too long |
| Single-product clients | Recommend **one** product that fits a real need (target: 2 products, not more) | 2 products has the lowest churn (7.6%) |
| Clients with 3–4 products | Interview them first, and review how these products were sold | Very high churn, but a small group: understand before acting |

**Estimated impact (upper bound):** if inactive customers churned at the same rate as active ones, the bank would keep about **610 more customers** (4,849 × (26.9% − 14.3%)).

## 5. Limitations

- **Correlation, not causation.** The data shows inactivity and churn appear together. It does not prove that re-activating a customer will keep them. Recommendations should be tested on a small group first.
- **Churn rate looks high.** 20.4% seems high for a retail bank. The dataset does not say what time period it covers or exactly how "churn" is defined, so I focus on **differences between groups**, not the absolute level.
- **Small groups.** The 3–4 product groups have only 326 customers, so those results need more data.
- **Missing data.** No complaint, fraud, fee, or channel data. If available, I would test hypothesis 3 next.

## 6. How I worked with AI

I used AI to draft SQL queries, then checked every result myself. One example: an AI-style query divided each group's churners by **all** churners in the bank instead of by the group size. It made customers with 3–4 products look like the safest group (2.9%), when in fact **100%** of them left. Catching errors like this is a key part of my process.

## Files

- `README.md`: this summary
- `analysis.sql`: all SQL queries used
- `bank_churn.ipynb`: Jupyter notebook with queries and results
