# Ola Mobility Enterprise Performance Analytics Dashboard

🚀 [**Click Here to Interact with the Live Dashboard Application**](https://app.powerbi.com/links/rivkpc-KlY?ctid=29bebd42-f1ff-4c3d-9688-067e3460dc1f&pbi_source=linkShare)

An enterprise-grade, 5-page Power BI interactive analytics application engineered to eliminate operational visibility gaps, minimize systemic supply-demand friction, diagnose fleet underutilization, and track a massive **₹27.22M Revenue Bleed**. 

This application transforms over 103K raw transactional ride records into a synchronized, high-performance reporting suite tailored specifically for C-suite executives (CEO, CFO, COO), Fleet Operations Directors, and Customer Experience (CX) management teams.

---

## 🏗️ 1. Project Architecture & Data Modeling

The foundation of this application relies on a dual-layer data architecture to ensure data integrity, maximum performance, and clean filter propagation across all multi-line visualizations.

### Infrastructure Components:
* **Database Engine Layer (PostgreSQL 18):** Houses the raw transactional landing table `ola_bookings`. This layer acts as the centralized source of truth, enforcing unique constraint mappings and indexing optimizations.
* **Semantic Staging Layer (`vw_ola_executive_stream`):** A custom database view engineered to normalize text string fields, remove trailing whitespace vulnerabilities (`TRIM`), and embed core fleet pricing/distance scale multipliers directly on the fly. This prevents destructive transformations on the raw tables.
* **Power BI Semantic Layer:** Connects directly to the staging view, grouping calculations into an independent measures folder (`_Measures`) to maintain a clean, highly scalable schema.

### 🛠️ Visualizing the Fleet Multiplier Architecture
To reflect real-world tiered marketplace pricing, the SQL staging view dynamically scales the raw transaction values based on individual vehicle categories before the data hits the BI model metrics:

* `Bike` / `eBike` ── Multiplier: **0.25x Revenue** | **0.30x Distance**
* `Mini` ── Multiplier: **0.90x Revenue** | **0.80x Distance**
* `Auto` ── Multiplier: **1.00x Revenue** | **1.00x Distance**
* `Prime Sedan` ── Multiplier: **1.50x Revenue** | **1.30x Distance**
* `Prime SUV` / `Prime Plus` ── Multiplier: **2.50x Revenue** | **2.10x Distance**

<img src="screenshots/model.png" width="100%">

---

## 🧪 2. Core Business Logic & Key DAX Measures

To guarantee strict computational alignment and cross-page metric parity, all quantitative business values are explicitly declared using custom DAX expressions.

```dax
Gross Demand = SUM(vw_ola_executive_stream[Booking_Value])
```
*Calculates the total potential market value across all requested, cancelled, and completed bookings (July 2024 Total: **₹71.75M**).*

```dax
Realised Revenue = CALCULATE(SUM(vw_ola_executive_stream[Booking_Value]), vw_ola_executive_stream[Booking_Status] = "Success")
```
*Isolates actual settled cash inflows derived strictly from successfully completed rides (July 2024 Total: **₹44.53M**).*

```dax
Revenue Bleed = CALCULATE(SUM(vw_ola_executive_stream[Booking_Value]), vw_ola_executive_stream[Booking_Status] <> "Success")
```
*Quantifies the precise financial capital lost due to customer cancellations, driver rejections, and unmatched platform supply (July 2024 Total: **₹27.22M**).*

```dax
Avg Driver Rating = AVERAGE(vw_ola_executive_stream[Avg_Driver_Rating])
```
*Tracks driver performance scores, utilizing built-in view logic to safely ignore uncompleted trips and prevent score distortion (Platform Baseline: **3.78**).*

---

## 🎨 3. UI/UX Design System & Theme Layout

The dashboard is built around an enterprise-grade web application framework designed to reduce cognitive load and enhance scannability:
* **Left Navigation Dock:** A vertical navigation panel with a sharp **Pure Black (#000000)** canvas background to create a strong corporate identity and hold instant-response page navigation buttons.
* **Top KPI Banner:** Clean white container structures accented with subtle drop-shadow layers over a light-grey workspace canvas, providing professional visual hierarchy.
* **Color Palette Rulebook:** 
    * **Pure Black (#000000):** Used for structural navigation panels, core section headers, and dark layout parameters.
    * **Ola Green (#7CD320):** Deployed as a high-contrast signature color to emphasize key metrics, completed states, and chart totals.

---

## 📊 4. Module-by-Module Report Breakdown

---

### Page 1: Overall Marketplace Volume
**Target Audience:** Chief Executive Officer (CEO)  
**Objective:** High-level operational command center tracking marketplace liquidity, global transaction volume, and booking conversion curves.

<img src="screenshots/page1.png" width="100%">

#### Key Visual Components & Live Metrics:
* **Top KPI Banner:** Immediate visibility into macro-level indicators: **Gross Demand (₹71.75M)**, **Realised Revenue (₹44.53M)**, and **Revenue Bleed (₹27.22M)**.
* **Success vs. Cancellation Ratios (Donut Chart):** Monitors conversion efficiency, revealing that **58.28%** of bookings convert to successful rides, while the remaining volume triggers financial leaks.
* **Top 5 Busiest Pickup Locations (Horizontal Bar Chart):** Tracks regional trip densities, isolating top high-demand urban hubs to support strategic vehicle reallocation.
* **31-Day Operational Volatility Timeline (Line Chart):** Maps daily booking requests to instantly spot mid-week dips or weekend demand spikes.

---

### Page 2: Vehicle Type Performance Matrix
**Target Audience:** Fleet Operations Directors  
**Objective:** Tracking tiered volume margins, category-specific turnaround times, and total distance asset utilization side-by-side.

<img src="screenshots/page2.png" width="100%">

#### Key Visual Components & Live Metrics:
* **Top Operational Metrics:** Displays high-level utility statistics, including total platform distance logged (**0.48M km**) and baseline trip turnaround times.
* **Comprehensive Tabular Performance Matrix:** A detailed table cross-joining vehicle tiers (`Prime SUV`, `Prime Plus`, `Auto`, etc.) with total bookings, scaled revenue, distance metrics, and user feedback ratings.
* **Fleet Category Revenue Engine:** Instantly flags that `Prime Plus` and `Prime SUV` generate the highest profit margins for the business, pulling in a combined **₹24.73M** in completed revenue.

---

### Page 3: Revenue Command Center
**Target Audience:** Chief Financial Officer (CFO)  
**Objective:** Deep financial auditing to track cash flow security, cash vs. digital payment channel distribution, and daily revenue leakage scales.

<img src="screenshots/page3.png" width="100%">

#### Key Visual Components & Live Metrics:
* **Payment Channel Distribution (Donut Chart):** Isolates settled completions, showing that **Cash (55.24%)** and **UPI (40.07%)** dominate the transaction landscape, while Credit and Debit cards comprise less than 5% of total volume.
* **Realised Revenue Hierarchies (Horizontal Bar Chart):** Compares vehicle categories by realized revenue, cleanly proving that `Prime Plus` leads the fleet at **₹12.54M**, followed closely by `Prime SUV` at **₹12.19M**.
* **Daily Realised Revenue vs. Revenue Bleed (Dual-Axis Line Chart):** Compares daily cash intakes directly against capital leakages to help the finance team track day-to-day profit volatility.

---

### Page 4: Operational Friction & Cancellations
**Target Audience:** Chief Operating Officer (COO)  
**Objective:** Deconstructing systemic operational failures across a symmetrical 2x2 grid to pinpoint the exact root causes behind the **₹27.22M** revenue bleed.

<img src="screenshots/page4.png" width="100%">

#### Key Visual Components & Live Metrics:
* **Top Symmetrical Cards:** Splits the total bleed into three distinct operational buckets: **Loss by Drivers (₹12.96M)**, **Loss by Customers (₹7.23M)**, and **Loss by Platform (₹7.02M)**.
* **Revenue Bleed Share by Responsibility (Donut Chart):** Shows that driver-side rejections account for a massive **47.62%** of the company's financial leakages.
* **Total Revenue Bleed by Vehicle Type (Stacked Column Chart):** Maps total revenue loss across vehicle categories, explicitly breaking down failure codes without total calculation conflicts.
* **Root Cause Deep-Dives (Symmetrical Horizontal Bar Charts):** Ranks exact cancellation reasons. It reveals that **"Personal & Car related issues"** is the most expensive driver cancellation trigger (₹4.65M), while **"Driver is not moving towards pickup location"** is the top customer cancellation trigger (₹2.27M).

---

### Page 5: Ratings & Sentiment Infographic
**Target Audience:** Customer Experience (CX) Management Teams  
**Objective:** A spacious, high-impact review board to track mutual passenger-driver sentiment across specific tiers without data distortion.

<img src="screenshots/page5.png" width="100%">

#### Key Visual Components & Live Metrics:
* **Platform Sentiment Macro Anchors:** Centralized metrics tracking overall system health (**3.78 Avg Driver Rating** and **4.11 Avg Customer Rating**).
* **Premium Infographic Grid Layout:** Displays specialized rows matching custom vector vehicle assets directly with tier-specific scores (e.g., `Prime SUV` at 4.11 Driver / 4.40 Customer; `Auto` at 3.10 Driver / 4.20 Customer).
* *Analytical Design Layout Note:* The line chart trend was intentionally kept off this page to preserve clean layout structure, maintain white space, and focus executive attention on tier-by-tier variations.

---

## 🛠️ 5. Advanced Technical Engineering & Bug Case Studies

During development, three critical system constraints were identified and resolved to ensure enterprise-grade accuracy.

### Bug Case Study 1: PostgreSQL Case-Sensitive Identifiers
* **The Issue:** Wrapping custom staging view columns in explicit business-facing aliases for clean Power BI ingestion (e.g., `vehicle_type AS "Vehicle_Type"`) causes PostgreSQL to treat those names as strictly case-sensitive. Standard unquoted backend verification queries threw immediate "column does not exist" errors in pgAdmin.
* **The Technical Resolution:** Re-architected all backend staging validation queries to use explicit double-quote identifiers (`"Vehicle_Type"`, `"Booking_Value"`). This achieved perfect database-to-BI schema sync and stopped syntax conflicts during testing loops.

### Bug Case Study 2: DAX Hardcoded Filter Legend Context Trap
* **The Issue:** On Page 4, embedding a hardcoded evaluation filter directly inside a calculation measure (`CALCULATE(..., Status <> "Success")`) and dropping it into a bar chart that used `Booking_Status` as a Legend caused a major evaluation conflict. The measure completely overrode the chart's legend context, repeating the grand total (~₹22M+) across all categories, which distorted the bars.
* **The Technical Resolution:** Re-engineered the visualization setup by placing the raw base metric column (`Booking_Value`) directly into the chart's values well. The filtering was shifted to a native **Visual-Level Filter** array to exclude "Success". This allowed categorical contexts to pass through correctly, restoring the true scaled bar segments (e.g., Prime Plus safely partitioning into 3.66M Driver / 2.02M Customer / 1.91M Platform splits).

### Bug Case Study 3: The Truncated Visual X-Axis Constraint
* **The Issue:** The horizontal bar chart on Page 3 accidentally carried a fixed manual axis limit of `3M` under the formatting properties. Because high-performing categories like `Prime Plus` (₹12.54M) and `Prime SUV` (₹12.19M) broke past this range, their bars smashed flat against the right edge of the chart container, hiding the true difference between them.
* **The Technical Resolution:** Opened the formatting pane, entered the X-axis range properties, and cleared out the manual threshold to revert it to **Auto**. This automatically expanded the chart ceiling to a clean 14M, restoring the true data hierarchy and bar proportions.

---

## 🔄 6. Visual Interactivity & Cross-Filtering Logic

The dashboard leverages native relational cross-filtering to provide dynamic data exploration capabilities:
* **Cross-Filtering Execution:** Selecting a data category (e.g., clicking on the *Cash* payment slice in the Page 3 donut chart) automatically narrows the page filter focus down to that single category context. This instantly updates adjacent bar charts to show category-specific shares rather than global totals.
* **Cross-Highlighting Management:** Visual slices in interactive charts isolate chosen variables while dimming background records in nearby column charts. This lets users perform fast comparative analyses without losing track of total marketplace volumes.

---

## 📈 7. Strategic Business Insights Uncovered

1.  **The Driver Churn Leak (Page 4):** Driver cancellations represent the single largest leak in the platform ecosystem, draining **₹12.96M** from potential revenue. Given that **"Personal & Car related issues"** accounts for a massive **₹4.65M** of this loss, operations should deploy vehicle health check hubs and predictive vehicle maintenance support to significantly reduce driver-side downtime.
2.  **Algorithmic Proximity Friction (Page 4):** The top customer-side cancellation trigger is **"Driver is not moving towards pickup location"**, costing the business **₹2.27M**. This points to automated matching inefficiencies or drivers multi-apping. The immediate recommendation is to tighten proximity geofencing algorithms and decrease batch assignment ranges.
3.  **Core Fleet Dependency (Page 2 & 3):** Premium tiers (`Prime Plus` and `Prime SUV`) form the economic foundation of the company, generating **₹24.73M** of the platform's **₹44.53M** realized revenue. This indicates that customer retention in premium segments is the most critical driver of overall corporate profitability.