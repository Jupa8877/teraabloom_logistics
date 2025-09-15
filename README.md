# TerraBloom Organics – Supply Chain Risk & Logistics Dataset  

## 📌 Project Overview  
TerraBloom Organics is a sustainable coffee company sourcing artisanal beans from small-scale farms worldwide. The company is facing **late shipments, high spoilage rates, and inconsistent sourcing times**.  

This synthetic dataset has been created to support **portfolio projects in supply chain analytics and data engineering**. It enables analysis of logistics inefficiencies, supplier reliability, and disruptions across a three-year period (2023–2025).  

The dataset is fully relational and designed to highlight **realistic supply chain risk scenarios**, including:  
- Seasonal spikes in demand (holidays).  
- Supplier-specific delays caused by port congestion.  
- Spoilage risks tied to product shelf life and shipping delays.  

---

## 📂 Dataset Contents  

The dataset consists of **four interrelated tables**:  

### 1. `products.csv`  
Details on TerraBloom’s coffee products.  
- `product_id` – Unique identifier (alphanumeric).  
- `product_name` – Coffee variety (e.g., *Ethiopian Yirgacheffe*).  
- `bean_type` – Arabica, Robusta, etc.  
- `storage_condition` – Recommended storage (e.g., *cool, dry warehouse*).  
- `avg_shelf_life_days` – Average shelf life (days).  

---

### 2. `suppliers.csv`  
Profiles of coffee suppliers.  
- `supplier_id` – Unique identifier.  
- `supplier_name` – Supplier company name.  
- `country_of_origin` – Supplier’s country.  
- `reliability_score` – Float between 0.6–0.95.  
- `avg_lead_time_days` – Average shipment lead time.  

---

### 3. `shipments.csv`  
Records of shipments over 2023–2025.  
- `shipment_id` – Unique identifier (alphanumeric).  
- `product_id` – Foreign key → `products`.  
- `supplier_id` – Foreign key → `suppliers`.  
- `shipment_ready_date`, `shipment_pickup_date` – Handling dates.  
- `estimated_arrival_date`, `actual_arrival_date` – Expected vs. actual delivery.  
- `shipment_status` – *On Time, Delayed, Spoiled*.  
- `shipping_mode` – *Air Cargo* / *Ocean Freight*.  
- `airline_name` / `steamship_line_name` – Carrier details.  
- `logistics_rates_Airlines_Steamshiplines` – Carrier cost per kg.  
- `trucking_companyforpickup`, `trucking_company_rates` – Local pickup logistics.  
- `quantity_shipped_kg` – Shipment weight.  
- `spoilage_rate_kg` – Actual spoiled volume.  

---

### 4. `disruptions.csv`  
Details of shipment disruptions.  
- `disruption_id` – Unique identifier.  
- `shipment_id` – Foreign key → `shipments`.  
- `disruption_type` – *Weather Delay, Customs Hold, Port Congestion*.  
- `start_date`, `end_date` – Disruption window.  
- `impacted_location` – Location of disruption.  

---

## 🔍 Key Features & Insights  
- **Relational schema** connecting products, suppliers, shipments, and disruptions.  
- **Seasonality effects** built into demand patterns.  
- **Supplier risk modeling** (port congestion, delays, reliability).  
- **Spoilage analysis** tied to product shelf life and logistics delays.  
- Designed for **SQL, Tableau, and Python analytics projects**.  

---

## 🎯 Example Analysis Questions  
- Which suppliers have the highest frequency of late shipments?  
- How do spoilage rates differ between air vs. ocean freight?  
- What impact do port congestion events have on lead times?  
- Are certain products more prone to spoilage during holiday demand peaks?  

---

## 📥 Files for Download  
- products.csv  
- suppliers.csv  
- shipments.csv  
- disruptions.csv  

---

## 🛠️ Suggested Tools for Analysis  
- **SQL** – Relational joins, aggregation, anomaly detection.  
- **Tableau / Power BI** – Dashboarding for shipment delays and spoilage trends.  
- **Python (Pandas, Matplotlib, Seaborn)** – Statistical and predictive modeling.  

---

⚡ Created for educational and portfolio use. Data is **synthetic but realistic**.  
