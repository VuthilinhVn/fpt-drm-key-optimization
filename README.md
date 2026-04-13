# 🔐 FPT Play — DRM Key Usage Analysis & Budget Optimization

> **A data analytics project to provide data-driven insights for optimizing Digital Rights Management (DRM) key budget allocation on FPT Play, a Vietnamese streaming platform.**

> **Đây là dự án phân tích dữ liệu để cung cấp những đề xuất cho việc Tối ưu ngân sách DRM Key của FPT Play, một nền tảng xem  trực tuyến của Việt Nam**

> **这是一个数据分析项目，旨在为越南流媒体平台 FPT Play 的数字版权管理（DRM）密钥预算分配优化提供数据驱动的洞察。**


---

## Executive Summary

FPT Play holds **380,000 DRM keys** (334,000 currently assigned), yet peak daily usage across the April–June 2020 period was only **14,109 keys/day** — a utilization rate of **4.22%**. This project delivers the analytical foundation to right-size that holding, potentially unlocking significant budget savings.

| Metric | Value |
|---|---|
| Total Quota | 380,000 keys |
| Currently Held | 334,000 keys |
| Avg Daily Usage (our dataset) | ~11,164 keys/day | 11173.816666666667
| Peak Day Ever | 14,109 keys | 14133
| Recommended Safe Ceiling | ~16,000 keys (avg + 2σ + 20% buffer) |
| Estimated Excess Holding | ~318,000 keys (~95% unnecessary) |

> ⚠️ **Important caveat:** This analysis covers April–June 2020, a COVID-19 lockdown period representing *peak* viewership. Normal usage would likely be lower, which strengthens the over-provisioning finding.

---

## Business Context
Please read `docs/bussinessãy-logic.md` to understand this Project of Business Context.

Hãy đọc nội dung `docs/bussinessãy-logic.md` để hiểu thêm về bối cảnh kinh doanh của dự án này.

请阅读`docs/bussinessãy-logic.md`以了解这项目的商业背景。

---

## Dataset Overview

| Table | Records | Description |
|---|---|---|
| `Log_Get_DRM_List` | 663,594 | DRM key requests for Phim Gói (K+/Đặc Sắc) package |
| `MV_PropertiesShowVN` | 28,807 | Content metadata — isDRM flag identifies locked content |
| `CustomerService` | 160,125 | Customer subscription records with ServiceID |
| `Log_BHD_MovieID` | ~millions | Viewing logs for BHD film content |
| `Log_FimPlus_MovieID` | ~millions | Viewing logs for FIM+ content |

**Date Range:** April 3 – June 1, 2020 (60 usable days)

**Critical Discovery:** `Log_Get_DRM_List` captures only one content type (Phim Gói), not all DRM sources. A proper count requires combining all three log sources.

---

## Methodology

### Phase 1 — Data Understanding & Setup | Hiểu Data và cài đặt | 了解数据并设置
- Validated all six datasets: zero null values, correct date ranges
- Discovered 40,763 unique devices / 39,705 unique customers → **1.03 devices per customer**
- Identified that only **23% of content** in `MV_PropertiesShowVN` requires DRM keys
- Reverse-engineered correct business logic from the original developer's SQL query

### Phase 2 — Descriptive Analytics
Built the complete DRM key calculation combining all three sources:

```
BHD logs ──JOIN MV_PropertiesShowVN with condition isDRM = 1  ──┐
                                                                ├── UNION (deduplicate) ──┐
FIM+ logs ──JOIN MV_PropertiesShowVN with condition isDRM = 1 ──┘                          ├── UNION ──▶ COUNT DISTINCT per day
                                                                                           │
Phim Gói   ── JOIN CustomerService  ───────────────────────────────────────────────────────┘
```

**Results:**
| Metric | Value |
|---|---|
| Average daily keys | 11,173.816 |
| Minimum | 9,032 | 
| Maximum | 14,133 | 
| Std Deviation | 1,307 |
| Weekday avg (Mon–Thu) | 10,710 |
| Weekend avg (Sat–Sun) | 12,256 |

### Phase 3 — Statistical Thresholding
Applied **2-sigma** methods to identify abnormal safe DRM hold thresholding.
                **safe_ceiling = mean + 2*stddev + buffer** 

| Method | Upper Fence | Lower Fence |
|---|---|---|
| 2σ | 13,773 | 8,555 |

**Weekly trend:**
| Weekly | Avg Keys | Std Dev | Context |
|---|---|---|---|
| Weekday | 10,710 | 982 | Lockdown peak — elevated, stable |
| Weekend | 12,256 | 1,133 | Reopening — declining, more volatile |

---

## Key Findings

### Finding 1 — Normal Operating Range: 9,000–14,000 keys/day
The current quota of 380,000 is massively oversized for observed demand.

### Finding 2 — Demand is Cyclical (+15% on weekends)
Budget planning must account for weekly and seasonal patterns. Lockdowns spike demand; reopening deflates it.

### Finding 3 — Only 4.22% of Held Keys Are Used on Peak Days
```
Keys currently held    = 334,000
Peak day ever recorded =  14,133
Utilization rate       =   4.22%

Recommended safe ceiling  = avg + 2σ + 20% buffer ≈ 16,000 keys
Estimated excess holding  = 334,000 - 16,000      = 318,000 keys
```

---



## How to Run

### Prerequisites
- Databricks workspace (Community Edition works)

### Setup
```bash
git clone https://github.com/<your-username>/drm-key-optimization.git
cd drm-key-optimization
```

### Step 1 — Create project database
Create your new Databricks SQL editor and import data csv files.

### Step 2 — Run Core Analysis
Execute the SQL files

### Step 3 — Review Findings
See `docs/FINDINGS.md` for the complete analytical report with business recommendations.

---

## Tech Stack

| Tool | Purpose |
|---|---|
| **Databricks** | Primary analysis environment (SQL) |
| **Apache Spark SQL** | Distributed query execution |

---

## Author

**Mia Wu** — Data Analyst, FPT Play  
*Analysis period: April–June 2020*
