# Automotive Battery Fitment Database (Sample — SQL, CSV, JSON)

[![Full Database](https://img.shields.io/badge/Full%20Database-SQL%20%2F%20CSV-blue)](https://fitment-api.com/dumps?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)
[![REST API](https://img.shields.io/badge/REST%20API-OpenAPI%203.0-green)](https://api.fitment-api.com/docs)
[![Live Demo](https://img.shields.io/badge/Live%20Demo-Battery%20Finder-orange)](https://fitment-api.com/batteries?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)

A free, normalized sample of the **Vehicle Battery Fitment Database** by **[Fitment API](https://fitment-api.com/batteries?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)** in **MySQL (SQL)**, **CSV**, and **JSON** formats.

Designed for **auto parts e-Commerce stores** (OpenCart, WooCommerce, Shopify, Magento), **marketplaces**, **repair shop / ERP systems**, and **automotive fitment widgets** requiring accurate **Make → Model → Year / Engine Modification → Battery Specifications** lookup.

---

## Covered Vehicle Types

The full dataset uses a unified schema covering 4 transport categories (`brands.vehicle_type`):

- **Passenger Cars (`car`)** — conventional, Start-Stop (AGM / EFB), auxiliary & backup batteries
- **Motorcycles & Scooters (`moto`)**
- **Trucks & Commercial Vehicles (`truck`)**
- **Boats & Marine (`boat`)**

---

## Key Battery & Vehicle Attributes

Every vehicle modification is linked to detailed, structured battery specifications:

| Category | Fields Included |
| :--- | :--- |
| **Vehicle Hierarchy** | `vehicle_type`, `brand`, `model_group`, `model`, `chassis_code`, `year_from`, `year_to` |
| **Engine & Modification** | `power_kw`, `power_hp`, `fuel_type`, `engine_cc`, `engine_liters`, `cylinders`, `body_type`, `drive_type`, `engine_codes`, `start_stop_type` |
| **Electrical Specs** | `voltage`, `capacity_ah` (Ah), `cca_en` (Cold Cranking Amps, EN), `technology` (AGM, EFB, SLI / Wet, Gel, Lithium), `role` (`main`, `start_stop`, `conventional`, `auxiliary`, `backup`) |
| **Physical Fitment** | `length_mm`, `width_mm`, `height_mm`, `polarity` (`right`, `left`, `right_narrow`, `left_narrow`), `case_size` (DIN / L1–L6 / JIS / BCI), `hold_down` (B13, B00, etc.) |
| **Installation Metadata** | `coding_required` (BMS registration required), `install_complexity`, `units` (quantity per vehicle) |

---

## Database Schema (Normalized 4-Table Structure)

```text
brands (id, vehicle_type, name, year_from, year_to)
  └── models (id, brand_id, model_group, name, chassis_code, year_from, year_to)
        └── modifications (id, model_id, name, power_kw, power_hp, date_from, date_to, year_from, year_to, fuel_type, engine_cc, engine_liters, cylinders, body_type, drive_type, engine_codes, start_stop_type)
              └── battery_specs (id, modification_id, sort_order, role, technology, voltage, capacity_ah, cca_en, length_mm, width_mm, height_mm, polarity, case_size, hold_down, coding_required, install_complexity, units)
```

---

## Quick Start (SQL Import & Example Query)

### 1. Import into MySQL / MariaDB
```bash
mysql -u root -p your_database < data/sql/battery_fitment_sample_mysql.sql
```

### 2. Example: Find Battery Specs by Brand, Model & Year
```sql
SELECT
  b.name AS brand,
  m.name AS model,
  m.chassis_code,
  modif.name AS modification,
  modif.year_from,
  modif.year_to,
  bs.role,
  bs.technology,
  bs.capacity_ah,
  bs.cca_en,
  CONCAT(bs.length_mm, 'x', bs.width_mm, 'x', bs.height_mm) AS dimensions_mm,
  bs.polarity,
  bs.case_size,
  bs.coding_required
FROM brands b
JOIN models m ON m.brand_id = b.id
JOIN modifications modif ON modif.model_id = m.id
JOIN battery_specs bs ON bs.modification_id = modif.id
WHERE b.vehicle_type = 'car'
  AND b.name = 'BMW'
  AND modif.year_from <= 2020
  AND (modif.year_to IS NULL OR modif.year_to >= 2020)
ORDER BY m.name, modif.name, bs.sort_order;
```

---

## Sample vs. Full Database / REST API

| Feature | Free GitHub Sample | Full SQL / CSV Dump | Fitment REST API |
| :--- | :---: | :---: | :---: |
| **Schema & Data Quality** | Identical 4-table schema | Full production dataset | Real-time JSON (`OpenAPI 3.0`) |
| **Vehicle Coverage** | Selected demo brands | All brands (Cars, Moto, Trucks, Boats) | All brands + live updates |
| **Updates** | Static demo | Free updates included | Automatic |
| **Access / Hosting** | Local | Self-hosted (no rate limits) | Cloud API + [MCP Server](https://mcp.fitment-api.com/mcp) |
| **Link** | This repository | [Get Full Dump](https://fitment-api.com/dumps?utm_source=github&utm_medium=readme&utm_campaign=battery_sample) | [Get Free API Key](https://fitment-api.com/cabinet?utm_source=github&utm_medium=readme&utm_campaign=battery_sample) |

---

## Use Cases

- **Auto Parts e-Commerce Filters**: Build YMM (Year / Make / Model / Engine) battery selectors for OpenCart, WooCommerce, Magento, PrestaShop, or custom storefronts.
- **Catalog Enrichment**: Map SKU stock (Varta, Bosch, Exide, Banner, Yuasa, etc.) by `capacity_ah`, `cca_en`, `length_mm × width_mm × height_mm`, `polarity`, and `technology`.
- **Service Stations & Parts ERP**: Check `coding_required` (BMS) and `install_complexity` before quoting battery replacement.
- **AI Agents & Chatbots**: Connect directly via the [Fitment API MCP Server](https://mcp.fitment-api.com/mcp) for automated automotive parts lookup.

---

## Other Automotive Fitment Databases

Looking for more vehicle compatibility datasets? Explore our full catalog at **[fitment-api.com](https://fitment-api.com/?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)**:

- [Tires & Wheels Fitment Database (PCD, ET, DIA, OEM & Tuning Sizes)](https://fitment-api.com/tyres?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)
- [Motorcycle Tires Fitment Database](https://fitment-api.com/moto-tires?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)
- [Wiper Blades Fitment Database & Mount Types](https://fitment-api.com/wipers?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)
- [Automotive Bulbs / Lamps Fitment Database (ECE Codes)](https://fitment-api.com/lamps?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)
- [Studio Tire & Wheel Photos CDN](https://fitment-api.com/photos?utm_source=github&utm_medium=readme&utm_campaign=battery_sample)

---

## FAQ

**Can I use this sample in production?**
This repository contains a limited demo subset for schema evaluation, prototyping, and testing. For full vehicle coverage and commercial use, purchase the [full SQL/CSV dump](https://fitment-api.com/dumps?utm_source=github&utm_medium=readme&utm_campaign=battery_sample) or subscribe to the [Fitment REST API](https://fitment-api.com/batteries?utm_source=github&utm_medium=readme&utm_campaign=battery_sample).

**Does the database support Start-Stop (AGM / EFB) and auxiliary batteries?**
Yes. Each modification can have multiple `battery_specs` rows distinguished by `role` (`main`, `start_stop`, `conventional`, `auxiliary`, `backup`) and `technology`, along with `coding_required` for BMS registration.

**Is there a free API sandbox?**
Yes — you can register at [fitment-api.com/cabinet](https://fitment-api.com/cabinet?utm_source=github&utm_medium=readme&utm_campaign=battery_sample) to get a free sandbox API key and test `/v1/batteries/...` endpoints right away.

---

## License

This sample dataset is provided for evaluation, testing, and non-commercial prototyping. Full commercial licensing is available at [fitment-api.com](https://fitment-api.com/batteries).

---

<sub>Keywords: car battery fitment database, automotive battery database sql, vehicle battery csv dataset, battery lookup by car model, AGM EFB start-stop battery database, CCA Ah dimensions polarity database, база підбору акумуляторів SQL CSV, база даних автомобільних акумуляторів.</sub>