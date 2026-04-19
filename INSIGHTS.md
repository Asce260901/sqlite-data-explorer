# INSIGHTS.md — SQLite Analytics Challenge

## Task 1: Top 5 Customers by Total Spend

- Jacob Foster and Ethan Gomez are clearly in a league of their own, spending $8,722 and $8,206 respectively. The next closest customer, Sophia Ahmed, is about $2,700 behind — so these two stand out as the accounts most worth keeping happy.
- The bottom three of the top five (Sophia, Lucas, and Emma) are all clustered within about $1,100 of each other, which makes the ranking there feel a lot less definitive.
- We kept all orders in the calculation regardless of status. If cancelled orders were excluded, some of these rankings could shift — but until the business decides whether a cancellation means "the customer tried to spend," it makes more sense to include everything.

---

## Task 2: Revenue by Product Category

- Electronics is carrying the whole operation — $25,364 out of roughly $38,800 in total revenue, which is about two-thirds of the business. Furniture is a distant second at $12,712. Grocery and Stationery barely register.
- When you look at only Delivered orders, the ranking stays exactly the same, which is reassuring. The category mix isn't being distorted by a pile of unfinished or cancelled orders.
- That said, Electronics has a lower delivery rate than Furniture (about 54% vs 69% of its revenue actually delivered). That gap is worth looking into — it could mean more returns, more cancellations, or just slower fulfillment on higher-ticket items.
- Grocery and Stationery together account for under 2% of revenue. Whether those categories exist for strategic reasons or are just leftovers from an earlier product lineup, they probably deserve a conversation.

---

## Task 3: Employees Earning Above Their Department Average

- Exactly one person per department beats their department's average salary, which suggests pay within each team is pretty tightly grouped around a central number — not a lot of outliers.
- Alice Nguyen in Sales stands out the most in terms of the gap. She earns $72,000 against a department average of $61,000 — that's an 18% premium, which is the kind of gap that usually means either she's in a senior role, or there's a compensation equity question worth reviewing.
- Maya Bennett in IT has the highest salary on the list at $112,000, which tracks for a technical specialist role. Her premium over the IT average is smaller in percentage terms, but IT also has the highest baseline.
- Operations has the smallest gap — just $500 above average. That's a pretty compressed range and might make it harder to attract or retain strong performers there.

---

## Task 4: Cities with the Most Gold Customers

- Tampa has all four Gold loyalty customers, and every Tampa customer is Gold. No other city has a single Gold member — it's not even close.
- The rest of the cities have one customer each, split evenly between Silver (Brandon, Sarasota, St. Petersburg) and Bronze (Clearwater, Lakeland, Orlando).
- It's hard to know if Tampa is just a stronger market or if Gold status hasn't rolled out properly to other cities yet. Either way, it's the kind of thing that would be worth asking about before drawing any big conclusions.
- Worth noting: the dataset only has 10 customers across 7 cities, so these patterns are more of a starting point for questions than firm conclusions. More data would make the picture a lot clearer.