# Hi, I’m Kalaivanan

I study how businesses can use data to keep orders moving and avoid stock shortages. I’m based in London and have worked in B2B sales across medical devices and pharmaceuticals.

I hold an MSc in International Business (Merit) from Brunel University London and a degree in Mechanical Engineering. My experience includes reviewing stock reports from four distributors, coordinating deliveries and preparing monthly sales reports in Excel.

## Practice project

[When should a distributor reorder?](practice/replenishment.sql) · SQLite

This guided exercise uses fictional inventory data. Open the SQL file and run the entire query in SQLite. It compares stock on hand with expected demand during the delivery lead time plus a safety buffer.

- **Monitor** has 22 units against a reorder point of 29. At five units per day, its 4.4 days of cover fall short of the five-day lead time.
- **Scale** sits exactly at the threshold and is flagged for review.
- **Case** has zero daily demand. The query leaves days of cover blank and flags it for a manual check.

An order recommendation would also need incoming shipments, pack sizes and supplier terms. The exercise is a starting point for that decision.

## What I’m working on

- SQL for customer segmentation and sales analysis using SQLite, CTEs and window functions
- Excel reporting with PivotTables
- Turning an operational question into a short analysis a colleague can act on

[Polymath portfolio](https://polymath-os.kalaivanan9699.chatgpt.site) · [LinkedIn](https://www.linkedin.com/in/kalaivananrs/)

<details>
<summary>Earlier code snippet · Python timer</summary>

```python
import threading, time

class ResumableTimer:
    def __init__(self, timeout, callback):
        self.timeout = timeout
        self.callback = callback
        self.timer = threading.Timer(timeout, callback)
        self.startTime = time.time()

    def start(self):
        self.timer.start()

    def pause(self):
        self.timer.cancel()
        self.pauseTime = time.time()

    def resume(self):
        self.timer = threading.Timer(
            self.timeout - (self.pauseTime - self.startTime),
            self.callback)

        self.timer.start()
```
</details>
