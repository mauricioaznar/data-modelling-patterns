# Vol 1, Chapter 3 — Exercises log

History behind the tracker in `EXERCISES.md`: answers to section 0 items and the dated gaps
log. Append new entries; read only when a row's evidence is needed.

## Older tracker evidence (moved from EXERCISES.md, 2026-12-10)

Newest first under each concept; the tracker keeps only the latest entry.

- **PRODUCT (what we offer) + good/service**
  - 2026-11-13 round Q6, short (Jardines Musgo, maintenance): olive tree and compost goods, the workshop a service, the large pot a feature (OPTIONAL; a product only if sold alone), the van an asset ✓ cold (holds 4); (b) the van would sit in the catalogue where it doesn't belong ✓ (the rule "what we offer, not what we own" implied, not said); delivery called a work effort ~.
  - 2026-11-01 round Q5 (Imprenta Sol): cards and paper goods, logo design a service, bought-in paper still a product (the mill a supplier_product row), gloss a feature, the press not a product, flatly, all cold (3 → 4).
  - 2026-10-31 round Q6 (Horno Lino): loaf good, class service, bought-in flour a product, seeds a feature, cold; the wood oven hedged ("if considered a product… I don't know"), not called not-a-product (4 → 3).
  - 10-25 Pedalia: the bought, shelved bell a product (stocked) ✓ cold, a later day, no slip.
  - 10-24 Tostado: the bought, shelved valve a product "because it gets stocked" ✓ cold.
  - 10-19 Q9: toner powder as a feature ✗ (the third product squeezed into one); engraving talk: the feature-or-product test agreed, card 6's W.
  - 10-17 associations: modelled a kit's contents, a substitute and a replacement as features ✗ (each is a product: its own stock, price and code). Q1: put GOOD under category; fixed after a prompt.
  - 10-12 soft ball: kinds right, invented a `service` table; why `good` exists (identification FK) after a hint
- **Category classification (dated, primary)**
  - 10-19 drill: the gel pen under two categories, one primary ✓ unprompted; the seasonal thru date not mentioned. 10-14 neighbourhood (product, category; rollup and market interest beside it) ✓.
  - 10-14 reinforce (rose): primary, dates and why (double count / dropped; history), unprompted.
  - 10-12 Q6: exclusive thru right; primary missed again, then put "on coffee" (it's the classification row). Q4: primary unprompted; Q5: missed dates + primary on the link even with a hint
- **Category rollup (network, not tree)**
  - 2026-11-14 round Q6, short, maintenance (Vinoteca Lía, Rioja gift box): two parents for Wine gift packs ✓, the box in Wine gift packs primary and in Christmas thru 2027-01-07 exclusive ✓ cold; Christmas also marked primary with "no thru date", copied from row 1 (slip, not counted); (b) a parent's row would count it twice ✓, "must go on the leaves" ~ (any category, the ancestors come through the rollup): holds 4.
  - 2026-11-02 round Q7 (Tienda Raíz): kombucha under the leaf only, two parents for Organic drinks, Gifts dated 1 Dec to 1 Jan exclusive, primary on one, cold (holds 4).
  - 10-27 round Q3 (Ferretería Roble): the hedge trimmer under Cordless and Garden tools, no Power tools or Tools row, primary on one, cold (2 → 4).
  - 10-26 Librería Faro: ancestors left out ✓, Gifts dated with exclusive thru ✓ cold, primary reasoned ✓; Crime left out as 'same subtree' as Children's ✗.
  - 10-25 Pedalia: two parents for Kids' bikes ✓ cold; the Rolla Junior classified under the leaf and both parents ✗ (10-12 again).
  - 10-19 drill: "Writing instruments" read as one category over products; subcategories not seen (the item was ambiguous).
  - 10-12 Q6: classified under parents, rollup rows right after prompt; made a service a child category. Q2: unprompted; Q5: read a single parent column as "no multiple descendants"
- **Market interest**
  - 2026-12-12 round Q5, short (Viveros Acebo): the row with thru +1 ✓; market_interest → party_type → party_classification → party, the view for the names ✓ cold (12-10b slip fixed); the classification rows not filtered to the mailing date ✗: stays 3. 2026-12-10 round b Q5, short (Equipos Duna): the row, type to category with both dates ✓ cold; the sale leaves it alone, two separate facts ✓ cold; from the row to the names only "by the party type", party_classification not named ✗: stays 3.
  - 10-14 neighbourhood: links category to party type, dated ✓ (verb loose). Q4: type-level vs a real sale, unprompted
- **Identification codes as rows**
  - 10-12 Q6: EAN-13 + SKU rows typed by identification_type, names right, no dates, unprompted. Q1: shape unprompted; Q3: invented dates; Q4: put the format rule on the code, not the type; names forgotten
- **Feature + applicability**
  - 2026-11-11 round Q4, short (Bicis Ría, Ría 7): battery REQUIRED, rack STANDARD, mudguards OPTIONAL, frame M and L SELECTABLE ✓ cold; an order with no word gets the rack, not the mudguards, read off the applicability type ✓: 3 → 4 (later session the same day as D23).
  - 2026-11-11 round 2026-11-10 Q6, short (Muebles Olmo, Olmo 3 sofa, maintenance): oak legs REQUIRED, fabrics SELECTABLE, footstool a product with a COMPLEMENT association, cold ✓; cushions (in unless left out) OPTIONAL ✗, STANDARD missed twice running (4 → 3).
  - 2026-10-31 round Q4 (Arco 14): both tables named right, applicability types cold (STANDARD said as "required") (3 → 4).
  - 2026-10-30 round Q7 (Brío 2): SELECTABLE ×3, OPTIONAL frother, STANDARD grinder, travel case a product, all cold; but the rows filed under interaction and "comes with every machine" read as a dependency (4 → 3; retest applicability vs interaction cold).
  - 10-25 Pedalia: frame size SELECTABLE (no standard), the €15 factory-fitted kickstand a feature (not stocked, sold alone or worked on; the price doesn't decide it), the bell a product, all cold on a later day.
  - 10-24 Tostado: grind SELECTABLE (must pick one, so not OPTIONAL) and the valve a product, cold, the morning slip corrected unprompted.
  - 10-14 Commuter bike: all types and layers right, unprompted. Warm-up: red pen row as a sentence; SELECTABLE vs OPTIONAL after a concrete prompt (order with no colour), saw OPTIONAL is wrong for a pen.
  - 10-24 Spokes: "not sold but part of something = feature" ✗, the 10-19 slip back (lowered)
- **Feature interaction (rule as data)**
  - 2026-11-11 round Q6, short (Ópticas Brisa, maintenance): blue-light → thin one way and tinted vs blue-light both ways, scoped to the Brisa; polarized → tinted with no product; no product = every product ✓ cold (holds 4); INCOMPATIBILITY typed "clashing (interoperability)", the name slipped again.
  - 2026-10-31 round Q4 (Arco 14): touchscreen needs 16 GB one way, matte vs touchscreen both ways, scoped to the product, cold; INCOMPATIBILITY said as "clash" (3 → 4).
  - 10-14 laptops: rows, scope, direction and symmetry unprompted; second flag after "is that all?". Commuter: layers right; rule backwards, fixed on reread; null product after a reminder. LaserNet: thought rules check against applicability, put an optional feature in interaction (layers mixed).
  - Earlier 10-14: why a row ✓; product context after the BigOffice prompt; unprompted, challenged the global rule and proposed splitting the feature (valid trade-off)
- **Unit of measure + conversion**
  - 10-20 paper: PACK_250's cost (a unit explosion) ✓ unprompted; dimension feature after a hint, its unit first EACH ✗ (SHEET); sheets = Σ quantity × number specified ✓.
  - 10-14 reels: conversion is per unit pair, not product, unprompted. Hose: both rows right; why two places only half there, unsure
- **Manufacturer vs supplier (supplier product)**
  - 10-14 bike shop: supplier rows ✓; Ana's Garage as manufacturer, fixed after the Johnson prompt
- **Reorder guideline (scoped rule)**
  - 2026-11-04 round Q2 (Ferretería Duna, screws 4×40: Calle Mayor reorders at 60 → 150 from 1 Dec, Alicante and any new Elche shop chain-wide): the new row scoped to the Calle Mayor facility, from 1 Dec, thru null, the chain-wide row untouched ✓ cold; Calle Mayor at 60 reorders 150, Alicante at 41 over 40 doesn't, "40 or less" ✓ cold; why facility, not boundary or internal org, given generically ("most specific wins") ✗, then right after discussion (a new shop would fall into a boundary or division rule silently): 3 → 4.
  - 2026-11-03 round Q6 (Papelería Mar, maintenance): the old chain-wide row ended on 1 Dec and a new one started, not updated ✓; most specific wins ✓; but Valencia scoped by geographic boundary, not the shop's facility ✗, its level written 50 for 40, current rows given a thru date; Sagunto at 25 under a level of 30 said not to reorder ("5 short") ✗: 4 → 3.
  - 10-27 Ribera: 60 at the store over 30 chain-wide, "the facility wins over the whole chain", cold (3 → 4).
  - 10-26 Nevada: two rows, one scoped to the Granada facility ✓, Granada at 5 → 12 from Nieve ✓ cold; 'most specific wins' not named, the general row's reach worded muddled.
  - 10-14 helmets: two scoped rows unprompted; Madrid level misread, fixed on prompt. Bike shop: read two scoped levels as one row (level + quantity) twice; given
- **Inventory item (good vs physical stock, subtypes, status)**
  - 2026-12-07b round Q6, short (Electro Delta, 5 of 25 kettles to Castellón, TV L-102 damaged): Valencia left at 25 and no Castellón row ✗, the damage put on L-103 ✗ (misread); three TV rows, no quantity, status updated in place ✓; (b) links would go stale ✓, the history in the movements not named ~: 4 → 3.
  - 2026-11-13 round Q4, short (Ferretería Duna, screws 4×40, 30 of 80 to Alicante): row 1 updated 80 → 50 in place, a new Alicante row at 30, NON_SERIALIZED, no dates ✓ cold (3 → 4); (b) the history in shipments (and production runs ~), dated rows would state the fact twice and could disagree ✓; split ids and rows pointing at a closed item not named.
  - 2026-11-11 round Q2, short (Miel Sierra, lot H-03): from and thru dates put on both items, and the move from P4 to Zaragoza ended item 1 and opened two new items instead of updating the quantities ✗ (the item is the current stock record; receipts, issuances and variances point at it): 4 → 3.
  - 2026-11-08 round Q7 (Ópticas Sauce, short): one row per serial with no quantity, the sprays split 36 GOOD / 4 DEFECTIVE because a row holds one status; status and facility unprompted, cold (holds 4).
  - 10-28 Vinoteca Duero: the bottles in container R2 only, the cabinet at the facility, the arc named and its why (the container knows its facility, a second link could disagree) cold ✓; the cabinet's serial not written.
  - 10-27 Ribera: one row per lot, one per serial, no quantity on serialized ✓ cold; the kind first called "container" (self-caught); no location given ✗.
  - 10-14 Valencia: serialized vs counted, status choice with a new status, unprompted; phone count misread
- **Where stock is (facility XOR container) + lot**
  - 2026-12-02 round Q7, short (Vinos Roca, lot R-12, maintenance): the lot's own columns, no product ✓; P7's 400 in the container with the lot ✓; the Logroño 200 given container P7 and the facility ✗ (a copy slip, the user said), no lot ✗; no kind or status ~; (b) the pallet sits in a facility, both could disagree ✓ (4 → 3).
  - 2026-11-11 round Q2, short (Miel Sierra, lot H-03: 250 on pallet P4 in Teruel, 150 on the Zaragoza shelf; 100 move): the lot's own columns, no product ✓; both items NON_SERIALIZED, one in container P4, one at the Zaragoza facility, **both on H-03 ✓ cold** (missed three rounds running); the lot untouched by the move ✓; P4's facility misread (not counted): 3 → 4.
  - 2026-11-10 round Q2, short, live (Conservas Brava, lot T-08): the lot row and the items right ✓, the recall walk (lot → items → container → facility) ✓ cold; the item rows again without the lot ✗: stays 3.
  - 2026-11-08 round Q3, short (Quesería Valle, lot Q-12): the lot's own columns and no product ✓ cold, container vs facility ✓, the why (two copies drift) ✓ cold; neither item linked to the lot ✗: stays 3.
  - 2026-11-07 round Q3 (Almazara Olivar, lot L-27: 450 on pallet P7 in Martos, 150 on the Jaén shop floor): no product on the lot ✓ cold, the item points at the lot ✓, both items with one place each ✓ cold; the lot's creation date and quantity 600 missed ✗; the recall through the items ✓, "every item has a facility" ~, the arrow worded backwards ~; (c) "repeated lot rows per product" ~, "products expire differently" ✗, the two copies disagreeing missed: stays 3.
  - 2026-11-04 round Q4 (Lácteos Sierra, yogurt lot Y-118, 400 packs: 300 on shelf F2, 100 on the dock floor): two NON_SERIALIZED items, one on the container, one on the facility, both on the lot ✓ cold; the lot as a batch with creation and expiry dates and its size ✓ (the 10-14 "origin" fixed); product put on the lot ✗; the recall by lot_id, the building through container.facility_id for shelved items ✓; the arc's why (the container knows its facility, a second link could disagree) ✓ cold: 2 → 3.
  - 10-14 Valencia: looked through the container to the facility unprompted; lot first read as origin, not yet applied
- **Variance (count adjustments)**
  - 10-14 Valencia: −2 THEFT row ✓; argued reported + correction = derived and saw the convention isn't in the table
- **Price built from components (no price on product)**
  - 2026-11-15 round Q5, short (Cafeteras Lume, E5): base, feature and boundary surcharge rows ✓ cold; the snapshot's why ✓; the place only implied ~, the column's cost unsaid ~: stays 3.
  - 10-19 Q1: the price paid lives on the order ✓, and on the component ✗ (the rule, not the receipt).
  - 10-17 own model: components that add up, on a product or a feature ✓; then a final price on product ✗ (it belongs to the sale, frozen on the order line)
- **Base prices compete, most specific wins**
  - 2026-11-11 round Q7, short (Kayaks Delta, K2, maintenance): Rosa (club, Vigo) 740, Ana (club, Madrid) 800 ✓ cold; not a sum because the prices compete by how specific they are ✓ (holds 4); Ana's "no condition matches" loose (her club does; the row needs Galicia too).
  - 2026-11-01 round Q7 (Bicis Alba, Marta in Girona): 1,140 Catalonia over 1,200, cold (holds 4).
  - 10-26 Nevada (Lucía, Granada): 320 Andalusia over 300, cold.
  - 10-19 Q2: 40 Midwest over 42, "most specific wins", cold ✓.
  - 10-17: primary flag ✗, LIFO ✗; "more conditions match" after a strong hint. Mexico check: 45 over 42 unprompted
- **Conditions ("based on"), empty = any, activation**
  - 2026-11-14 round Q5, short (Bicis Lezo, Escuela Txirrin in Donostia): the Gipuzkoa base a geographic boundary, SCHOOL a party type ✓ cold (the 11-13 slip fixed); the Gipuzkoa base applied to a Donostia school (containment) ✓, 470 − 5% = 446.50 ✓; "one base, discounts stack" ✓; which base wins (most specific) not said: 3 → 4.
  - 2026-11-13 round Q7 (Sillas Nogal): the TRADE condition called "a geographic boundary" ✗ (a party type; the 11-01 slip called CLUB "customer").
  - 2026-10-31 round Q5 (Red Faro): the Sierra Alta region left off the €5 surcharge, so it would hit every customer: retest.
  - 10-25 Pedalia: "the Basque Country inside Bilbao" ✗ (reversed), most specific wins not said.
  - 10-19 Q3: a bare 5% reaches every line ✓ cold. Q5: listed five conditions (not sale type or organization); one customer's price not known (a party type, given).
  - 10-17: category as a condition with a guiding question; quantity range as columns on the discount (place wrong, content right). Activation: Springfield ✗ twice (US geography, closest box), Mexico ✓, AND check ✓ unprompted
- **Feature prices add on top of the base**
  - 2026-12-08 round Q6, short (Colchones Vela, Duo 150, maintenance): four BASE_PRICE rows, product 400 and 360 HOTEL, feature 90 and 70 HOTEL ✓ cold, dates acknowledged, not written ~; the feature linked through product feature applicability as OPTIONAL, and on the order as its own line pointing at the product line ✓ (neighbourhood, unasked); (b) product and feature priced separately ✓; the two totals (430, 490) not given and "added on top" not said ✗ (the part the row is named for skipped): 4 → 3.
  - 2026-11-13 round Q7, short (Sillas Nogal, maintenance): 120 + 25 = 145 ✓, the €25 and €30 compete only within the leather feature, most specific wins, added on top of the chair's base ✓ cold (holds 4); TRADE called "a geographic boundary" ✗ (a party type; logged on conditions).
  - 2026-11-01 round Q7 (Bicis Alba): the rack's €45 Club over €60, added on top, 1,185, cold (holds 4); the condition written as "customer" (a role, not the CLUB party type).
  - 10-26 Nevada: the mount's 15 over 20 competing only with the mount's, added on top, 310 ✓ cold.
  - 10-25 Pedalia (offline): the three rows ✓, the total (435) not given, the kickstand branched because the question leaned on Q1 (Claude's wording).
  - 10-19 Q4: a product + feature row, shape ✓, no business case; per-product engraving rows after asking.
  - 10-17: "not additive, must agree" ✗; then "just components, combined" ✓
- **Charge kind (one-time, recurring, utilization)**
  - 2026-10-31 round Q5 (Red Faro): one-time base beside the recurring one, surcharge recurring, cold; utilization called "quantity based", no "per" columns (2 → 3).
  - 2026-10-30 random (Gimnasio Roble): three kinds applied cold, but only ONE_TIME named, "monthly" given as the kind (RECURRING + per month), UTILIZATION forgotten, the sign-up filed as a surcharge (1 → 2).
  - 10-17: discriminator + own attributes ✓; mandatory on base prices (agreed); discounts parked by the user
- **Estimated cost (product or feature arc)**
  - 2026-11-08 round Q4, short (Carpintería Haya): Burgos's labour on the chair, not a feature, the cushion on its feature, the supplier off, 77 with the most specific labour, all cold (3 → 4); slips: labour 40 for 30, a component name column, the scope as a facility.
  - 2026-11-07 round Q1 (Bicicletas Júcar, city bike + e-assist kit, Júcar Norte): estimates table, supplier kept off ✓, a type on every row ✓, the kit's rows on the feature once ✓, the frame rise ✓, 165 as of 10 Apr ✓, 55 most specific ✓; "the assembly feature" and "the feature frame" ✗, Júcar Norte's from date blank ~, no total (560) ✗; (c) scope and kit have nowhere to go, a supplier row is another fact ✓, a second supplier and margin missed; 2 → 3.
  - 2026-11-04 round Q5 (Mesas Aliso, oak table + leaf, Aliso Portugal): all estimates put on supplier_product ✗, carpentry made a feature ✗, leaf rows hung off the product row ✗, no component type ✗; Feb 2027 read off the ended 120 row ✗, a needless Porto leaf row, no total (265); the dated change ✓, Porto scoped by organization and preferred ✓; history and components ✓, per-org missed; stays 2.
  - 10-19 Q6: "cost by supplier" ✗ (not on the row); components and history ✓ once the columns were listed; geography and organization missed
- **Product-to-product link (recursive, from/to, dated)**
  - 2026-11-08 round Q5 (Papelería Cobre): from the 1 L → to the 0.5 L, quantity 2, cold (the 11-07 reversal fixed).
  - 10-24 Greenleaf compost: the from date unprompted for the first time (1 Oct for 1 Nov, a misread).
  - 10-20 X200 → X300: successor row with its from date ✓ unprompted, and the as-of reading on 1 Nov (stored, not yet in effect) ✓.
  - 10-20 paper: the date missed a third time.
  - 10-19 drill: the successor's from date missed again.
  - 10-19: engraving as a service with a complement ✓ (a valid alternative); "an association is suggested on an order item" ✗ (catalogue data only).
  - 10-17 office shop: all five facts first as features ✗. Replacement as a from → to row ✓ unprompted (no column on product), the date only when asked. Kit: wired product → type ✗; read from/to as a chain needing a root ✗; "a product linked to a product?" settled by the recursive pattern (party relationship, category rollup); kit as `from` ✓, but three rows for two products
- **One typed table vs one entity per kind**
  - 2026-11-08 round Q5, short (Papelería Cobre): per kind readable, a new table per kind, ours flexible, when to pick each ✓; ours' own cost (from/to per type, nullable type-only columns) missed a third time: stays 2.
  - 2026-11-07 round Q5, short (Tinta Roble): successor row ✓; the substitute A5 → A4 ~ (A4 → A5) and no quantity 2 ✗; per kind "readable, quantity only where it applies" ✓ unprompted, ours "new kinds as rows" ✓, "reuse quantity and quantity_used" ✗ (a cost taken for a gain), named ends missed: stays 2.
  - 10-17: chose the typed table, "like party relationship", unprompted ✓. Its cost (from/to mean something different per type) hit as confusion; explained by Claude
- **Type-only attributes on the link**
  - 10-20 paper: substitute quantity 2 on the right column ✓ unprompted (second in a row).
  - 10-19 drill: the bundle's 3 and 2 ✓ unprompted; 5 on a complement ✗, "complement uses quantity" ✗ (the substitute's).
  - 10-19 Q9: the powder's 3 kg as a feature ✗; the redo lost the 2 cartridges (fourth lost quantity).
  - 10-17 kit: the 2 reams lost three times. "A rule about the subtype": the column sits on the package subtype ✓, the 2 is this row's value ✗; rows given
- **Direction per type (substitute one way, incompatibility both)**
  - 10-24 Greenleaf compost: from = the 20 L wanted ✓ cold; the why concrete (reversed, a 10 L request gets 40 L), the rule-per-direction half not named.
  - 10-20 paper: from = the 500 ream wanted ✓ unprompted; the why circular ("that is what it means"), given.
  - 10-19 drill: pen and pack backwards ~; X100 → X200 ✓ once asked to fill the row.
  - 10-19 Q7: SUBSTITUTE, one row ✓, direction backwards ✗ (from = the product wanted). Q8: incompatibility, one row, no direction ✓ unprompted.
  - 10-17: paper question (a/b/c) asked, not answered
- **A kit is priced as its own product (the link carries no price)**
  - 2026-12-08b round Q5, short (Tés Monte): COMPONENT rows, quantities, dates ✓; kit's price a separate row ~ (not written); sum as 25+8 ✗; (b) "more than its parts" ✗ (it's cheaper).
  - 10-19 Q10: "from the starter kit only" ✓ cold. 10-17, the user's question: do the parts' prices stack? Then "kit and parts prices ideally match" ✗ (one fact stored twice; the parts' prices are conditional). Claude laid out own / derived / both
- **Components explode level by level (BOM, good_kind)**
  - 10-28 Jabonería Clara: build and package per row cold ✓, `good_kind` named cold ✓; the table after a nudge, the child's (not the parent's) from an a/b choice, with the right why.
  - 10-27 Panal: the five kinds cold again (Miel sold and a component: finished) ✓; build vs package per row not answered, the lever not named ✗.
  - 10-26 Mecha: all six kinds cold, the matchbox too ✓; build vs package half.
  - 10-25 Molina: all goods products ✓, kinds not recalled, "the kind has the inventory mechanism" ✗, the BOM-vs-package reading missed; taught (1).
  - 10-19 Q9: two rows ✓, summed instead of multiplied ✗ (2 × 3 kg = 6), the cartridge a standalone product ✓, "package" for an assembly ~.
  - 10-24 Spokes: five COMPONENT rows, whole → part, each with its own quantity, three levels kept apart ✓ cold; the spare needs no extra row ✓, unsure why; Q3 explosion 768 spokes, 48 bearings, multiplied down ✓ cold

## Section 0 answers

## Gaps log
Misunderstandings and reinforce attempts, oldest first.

### 2026-10-10: Submodel 1 exam, Q1 (Remember)
Stationery shop: pen 12-pack, gift wrapping, "Pens" + "Back to school", EAN + manufacturer part no.
- Product name on PRODUCT: right.
- Identification: right shape unprompted (an identification type table + a link row per code).
- Categories: named both, linked "Back to school" to party types via marketing (= market
  interest). Didn't name the product↔category link entity.
- **Gap:** called GOOD a subtype of the *category* ("office-utensils (good subtype)"). GOOD and
  SERVICE are subtypes of PRODUCT; gift wrapping was called "a product" but not a service.
- Brought in features (submodel 2, not in the scenario) and product-to-product links (a later
  Ch 3 figure, not shared yet).
- Follow-up (with help): GOOD/SERVICE are PRODUCT subtypes, pen → good, wrapping → service ✓.
  Product category classification + primary flag to stop double counting ✓. Called the
  primary flag a "discriminator" (that word is for the subtype column, e.g. `product_kind`).
  Scores: product 2, classification 2.

### 2026-10-10: Submodel 1 exam, Q2 (Understand)
"Business forms" under "Paper products" and "Printed materials"; dev proposes parent_category_id.
- Single parent column limits a category to one parent; book uses PRODUCT CATEGORY ROLLUP
  (many-to-many) ✓. Called the parent column "one to one" (it's many-to-one).
- Grand total double counting: named both causes unprompted: a product in several categories
  (fix: primary flag ✓) and a category under several parents ✓.
- Assumed "top level" means two levels; the rollup has any depth (ancestor view).
- Open: how to fix the multi-parent double count (follow-up asked).
Scores: rollup 3, classification 3 (primary flag applied unprompted).
- Follow-up: "adding a primary flag would fix it": right if it's a new flag on the rollup (an
  addition to the book); didn't say where. Missed the simpler fix: compute the grand total from
  the sales themselves, not by summing per-parent totals. Rollup stays 3.

### 2026-10-10: Submodel 1 exam, Q3 (Apply)
Rows for pen (EAN + SKU, "Pens" from 2026-01-01, "Back to school" 2026-08-01..09-15 incl.),
gift wrapping (SKU, no category), market interest "Parents" → "Back to school".
- Exclusive thru date 2026-09-16 ✓ (effectivity applied unprompted).
- Identification: one row per code with its type ✓, but gave the codes from/thru dates
  (GOOD IDENTIFICATION has none) and forgot table names.
- Gift wrapping: thought it's an identification row "with from date null"; dates don't apply,
  and from_date is never null where it exists.
- Missing: the product rows (+ good/service), the category rows, the "Pens" classification,
  the primary flags, the market interest row.
- Follow-up: pen GOOD, wrapping SERVICE ✓ (after "what tells them apart"). Market interest
  table + party type link ✓ (no columns or dates). Missed the "Pens" classification row
  (it was in the scenario) and put the primary flag on "Back to school": a temporary,
  promotional category, so the pen would have no primary after 2026-09-15.
Scores: product 2, classification 3 → 2 (gap reappeared), market interest 2, identification 2.

### 2026-10-11: Submodel 1 exam, Q4 (Analyze: which entity owns the fact)
- Pen in "Writing instruments" since 2019, reported under it → classification with primary ✓
  (primary on the lasting category, unprompted: Q3 gap closed).
- Logistics companies buy copiers → market interest (party type + category) ✓.
- Contoso bought three copiers → not this submodel, orders/invoices ✓ (kept type vs fact apart).
- UPC-A is 12 digits → said "product identification"; it's IDENTIFICATION TYPE (our
  value_pattern). Still forgets the table names.
- Business forms inside Paper → rollup, parent/child right ✓.
- Ribbon stopped selling 2004-01-01 → product.sales_discontinuation_date ✓.
- Paper's ISBN → "relationship table between product and identification" ✓ shape; it links to
  GOOD now (confirmed 2026-10-11), names not recalled.
Scores: classification 2 → 3, market interest 2 → 3, identification stays 2.

### 2026-10-11: Submodel 1 exam, Q5 (Evaluate: flawed schema)
Proposal: product(category_id, sku, upc, discontinued bool), category(parent_category_id),
product_category(product_id, category_id), good_identification(product_id → product, from_date).
- First pass, unprompted: sku/upc columns duplicate good_identification and drift ✓;
  noticed the single category_id on product (reasoning unclear).
- Missed on first pass: single parent, no dates/primary on product_category, two places for
  category, discontinued boolean, FK to product instead of good. Follow-up asked.
- Follow-up (with table-by-table prompts):
  1. parent_category_id: said "can't have multiple descendants" (wrong direction: children are
     fine, it's one *parent* only); asked for rollup dates (the book's rollup has none).
  2. product_category: said "name" missing; missed from/thru (history) and primary (double
     counting), with the report as a hint. **Gap reappeared.**
  3. discontinued boolean: needs the dates, sales vs support ✓.
  4. FK to product: didn't see it; expected product_id. Column name is right, the target is
     `good` (services carry no codes).
Scores: classification 3 → 2, rollup 3 → 2, product 2 (lifecycle dates ✓), identification 2.

### 2026-10-12: Submodel 1, soft ball (print shop: A4 ream + spiral binding)
- Both in `product`, ream GOOD, binding SERVICE; UPC through `good_identification` with a
  UPCA `identification_type` row ✓. Said binding lives in a `services` table (there is none:
  SERVICE is only `product_kind`).
- Why GOOD gets a table: first business reason only ("can't stamp a code on a service" ✓),
  then "goods carry properties" (`good` has no columns). After the hint (what points to
  `good`?): attributes **or relationships** earn a table; GOOD has the identification FK ✓.
Score: product + good/service stays 2 (rule reached with a hint).

### 2026-10-12: Submodel 1 exam, Q6 (Create: bookshop sells coffee beans + tasting workshop)
- First pass: bag as product GOOD + `good` row ✓; EAN-13 and SKU as `good_identification`
  rows typed by `identification_type` ✓ (names right, no dates); Gifts classification closed
  with thru 2026-12-01 (exclusive, not deleted) ✓.
- Missed: primary flag (reports would double count; **gap reappeared**); classified under
  Coffee/Gifts instead of the leaves; workshop made a child category in
  "party-classification-rollup"; added market_interest unasked ("sales" read as marketing).
- Follow-up: "primary flag on coffee" (it's on the bag's Single origin classification row);
  rollups Coffee → Single origin, Gifts → Under $20 ✓; workshop = SERVICE product classified
  under Coffee ✓; market interest defined right (party type ↔ category) and dropped ✓.
Scores: identification 2 → 3; classification, rollup, product stay 2; market interest 3.
Exam (Q1–Q6) done; next: reinforce loop on the rows at 2.

### 2026-10-14: Submodel 1 reinforce, classification primary flag (garden centre: climbing rose)
- Explained through the diskettes' three classification rows (primary moved in 2000, Plastic
  never primary) and the pen's double-primary bad row.
- Fresh question: rose in Shrubs + Pet-safe since 2024-04-01, reported under Shrubs; from
  2027-03-01 reported under Flowering climbers. Rows: Shrubs closed thru 2027-03-01 (exclusive)
  and still primary, Pet-safe open and not primary, new Flowering climbers row primary from
  2027-03-01 ✓, all unprompted. Left out the "why" on the first pass.
- Follow-up: no primary means the product falls out of the report; two primaries double count ✓.
  The closed row keeps true so history isn't lost, and it no longer counts because it has ended ✓.
Score: classification 2 → 3. Neighbourhood question next.
- Neighbourhood: named product and category but couldn't say what a row means ("hard to
  remember the verbs"). Taught the row-to-sentence habit (FK, verb, FK, a clause per column);
  the rose sentence was given on request, no credit. Then, unprompted: rollup links category
  to category ("a category is part of another") ✓; market interest links category to party
  type ✓ (verb loose: "taken into account by"; "is of interest to"). Left out dates in the
  sentences and the explicit contrast with classification.

### 2026-10-14: Submodel 2, mental model walk-through + warm-up (red pen row)
- Taught the three layers through the seed (feature catalogue, applicability, interaction;
  UOM on the side), explorer allowed. The user asked to build mental models for submodels 2–3
  before finishing submodel 1's reinforce.
- Row as sentence: product, feature and dates ✓; thru read as inclusive ("to 2020-01-01");
  left SELECTABLE out of the sentence.
- After a concrete prompt (an order with no colour): SELECTABLE means we must ask, and exactly
  one is picked ✓; with OPTIONAL the order goes through without a colour, which the user called
  wrong for a pen, unprompted (a good Evaluate point: the type on the link carries business meaning).
Score: feature + applicability 0 → 2 (needed the concrete prompt).

### 2026-10-14: Submodel 2, feature interaction (stapler/duplex, scan-to-email)
- Both rules read as sentences, direction and null product right ✓.
- Why a row, not code: rules added without a developer ✓ (unprompted). Knew our version only
  checks after the fact (data-quality query), and what the context-product check flags ✓.
- Why the product context: first said only "it applies whenever selected". After a second
  copier (BigOffice, duplex built into its finisher): an unscoped rule would wrongly flag a
  valid BigOffice order; the dependency belongs to this copier model ✓.
- Unprompted, challenged the global scan-to-email rule (a product may have the card built in)
  and proposed a separate feature, "stapling finisher with duplex": a valid alternative (split
  the feature when it's a different thing; scope the rule when it's the same feature).
Score: feature interaction 0 → 3.

### 2026-10-14: Submodel 2, built-in network card (LaserNet printer + global scan-to-email rule)
- The user asked first: how to group two stapler features (feature category; one FK only, no
  feature hierarchy) and whether "built in" is a feature (no: it's how the product has it;
  feature vs product test; ponder 9a).
- First pass: built-in card typed "standalone" (not a type); no applicability row for
  scan-to-email; re-added a product interaction although the global rule covers it. Saw the
  dependency's direction unprompted ✓.
- Follow-up: REQUIRED over STANDARD, a guess ✓. Put the optional scan-to-email feature in
  *interaction* instead of applicability, and thought interaction rules are checked against
  applicability. **Gap:** mixed up the layers. Applicability is the menu (what the product
  offers, and how); interaction constrains the *chosen* features of a configuration; the check
  counts required and standard features as chosen. ("Included in applicability" was close: it
  passes because the card is REQUIRED.)
Scores: applicability stays 2; interaction 3 → 2 (the layer mix-up undercuts it).
- Asked whether applicability and interaction "never talk": explained the order of the check
  (applicability completes the chosen set, then rules run) and the context-product sanity query.
- Fresh question (Commuter bike: fitted lights, M/L frame, mudguards, rear rack, "rack needs
  mudguards on any bike"): all applicability rows and types right, layers kept apart ✓;
  chosen set (lights + L + rack) and the report (mudguards missing) right ✓. Lights justified
  as "come by default" (STANDARD's wording). Interaction written backwards (mudguards depend
  on rack), fixed when asked to reread it; product context needed the two seed rules as a
  reminder, then null ✓.
Scores: applicability 2 → 3; interaction stays 2 (direction slip, scope after a reminder).

### 2026-10-14: Submodel 2, units of measure (garden hose by the metre, 15 mm diameter)
- Rows: product.uom → metre; a DIMENSION feature, number 15, uom → mm ✓ (unprompted).
- Why two places: "product uom describes the measurement the business is interested in"
  (close: it's the unit you count, sell and stock in) and an unsure idea that the metre hangs in
  both places. Said they're not confident about UOM. Taught: product uom = "how many?" (changes
  per order); a dimension = "what is it like?" (the same for every unit).
Score: unit of measure 0 → 2.
- Asked: do hose and cable have length and width dimensions; are 50 m and 100 m hoses two
  products? Answered: width yes; length only if fixed per unit sold; two products vs a selectable
  length (ponder 7), decided by the barcode (identification hangs on the good).
- Reels ("1 reel = 25 m" and "1 reel = 100 m" in the conversion table): unit is how it's sold ✓;
  a reel depends on the product, so only one conversion can be true; separate "hose reel" /
  "cable reel" units would work ✓. Didn't say where else a reel's length could go. Called
  dimensions "presentational only" (they also feed configuration and rules).
Score: unit of measure 2 → 3.
- Asked for fixes 2 and 3 with rows: reel as a product with a Length dimension (no conversion
  row needed), and an optional product on conversion (same local/global trick as interaction;
  a deviation from the book).

### 2026-10-14: Submodel 2, interaction again (laptops: Model X/Y, chargers, memory, graphics)
- Products separate, chargers SELECTABLE on both; incompatibility 16 GB / Basic board scoped to
  Model X; dependency graphics card → 90 W with no product ✓, all unprompted. Noted unprompted
  that incompatibility is symmetric, so feature vs factor doesn't matter there ✓.
- Report: flagged the Model X rule only; on "is that all?", found the global dependency too ✓.
Score: interaction 2 → 3.

### 2026-10-14: Submodel 3, Fig 3.5 walk-through + bike shop (Velo, CycleTrade, Ana's Garage, reorder)
- Taught Fig 3.5 through the seed (manufacturer column; paper's three supplier_product rows;
  reorder guidelines scoped by facility / boundary / internal org). The user's explorer had run
  since 10-10 and lacked Figs 3.5–3.6; a fresh one was opened.
- Suppliers: two supplier_product rows with lead times and dates ✓; left out preference and
  Velo as manufacturer, both placed right when asked ✓.
- Tune-up: made Ana's Garage the *manufacturer*. After the Johnson maker/supplier prompt: a
  supplier_product row for the service ✓.
- Reorder: read "city centre reorders at 2, the rest of the chain at 10" as one row (level 2,
  quantity 10), twice, even after level vs quantity were defined. **Gap:** didn't see two scoped
  rows (facility vs the chain) with the same column. Answer given on the third pass.
Scores: manufacturer vs supplier 0 → 2; reorder guideline 0 → 1.
- After the example rows, the user saw the cause themself: the quantity was never stated, both
  numbers were levels; a misread. Score stays 1 until a fresh question. Pending (asked,
  unanswered): helmets across Spain at 30 / buy 100, Madrid warehouse at 80.
- Helmets (Spain at 30 / buy 100; Madrid warehouse at 80): two rows, boundary vs facility
  scope, unprompted ✓; Spain's numbers ✓. Madrid given level 30 / quantity 80 (the "reorders
  at" misread again); fixed to level 80 after the prompt, quantity 100 taken from Spain (the
  model doesn't inherit between rows: an assumption to confirm, or leave it empty).
Score: reorder guideline 1 → 2 (scoped rows unprompted; numbers needed a prompt).
- Overlap (Madrid at 50; Spain and Madrid rows both current), ponder 12: found unprompted
  that a boundary row can mean per-warehouse or the total for the area; argued per-warehouse
  with the most specific row winning ✓ (good business reasoning). Asked three times whether
  the *model* records that choice; answered with a precedence order (internal org → geo →
  facility) and "it would behave globally", never "no, it lives in the purchasing code".
  Given: nothing in the table says it; it's a convention in application code or docs. If both
  rows apply, Madrid places two orders (over-ordering). Org and geography are different axes,
  so even the precedence order is a design choice.
Score: reorder guideline stays 2.

### 2026-10-14: Submodel 3, Fig 3.6 walk-through + Valencia phone shop
- Taught Fig 3.6 through the seed. The user's own summary: item + status + facility/container
  ✓, serialized vs counted ✓; variance "adds or subtracts" (it records the difference and why);
  lot as "where the product comes from" ✗ (a batch made or received together; cuts across
  places). Corrected.
- Phones: one serialized row per phone ✓, but only two phones (read the returned one as one of
  the cabinet pair; question wording partly ambiguous). Cracked phone: "damaged", then proposed
  a new "requires repair" status since it won't be sold ✓ (status is a lookup row; DEFECTIVE /
  BEING_REPAIRED exist).
- Cases: 25 at the facility, 40 in container R-2, variance −2 THEFT ✓. Sellable = 63, looking
  through the container to the facility, unprompted ✓.
- Asked whether R-2 should read 40 or 38: chose 40 (reported) + variance (correction) =
  derived total, and noticed unprompted that the table doesn't say which convention holds, like
  the overlapping scopes. Valid design (a ledger); our notes assume quantity_on_hand is updated
  to 38 and the variance explains why. Mixing the two subtracts twice (61). Ponder 14 answered.
Scores: inventory item 0 → 3; facility XOR container + lot 0 → 2 (lot not yet applied);
variance 0 → 3.

### 2026-10-15: Submodel 3, concept discussion (qoh, balance, variance)
- Session-start recall 1 (K-17 recall, lot) asked; the user gave a model tour instead and
  parked the question to discuss concepts first.
- Tour gaps: claimed "our convention" leaves quantity_on_hand alone ✗ (notes update it; the
  ledger version was only called valid); left out the serialized / non-serialized subtypes ✗;
  lot now a batch ✓; reason as a lookup ✓.
- Chose the book's convention (the repo stays the book's; simplify only when first building
  tables). Proposed two qoh columns (reported + after variance); taught denormalization and
  why it gains nothing here.
- Ledger walk-through: daily carry-over framing ✗ (no daily figure; order matters; theft is
  found at a count, not recorded when it happens); missing starting point ✓ (good catch);
  "ledger = sum" ✗ twice (ledger = the rows, balance = their sum); qoh as "counted snapshot" ✗
  (the system's belief); variance as "the count" ✗ (the gap the count finds). Final summary in
  the user's words ✓. Vocabulary now in NOTES.
No scores changed (concept discussion, not assessment). Recall 1 still open.

### 2026-10-17: Submodel 4, pricing walk-through from the user's own model (Fig 3.7)
- The user asked to start from how they imagine pricing and be led to the implementation.
- First model: product price + feature prices, each times quantity, components added on top ✓
  (backbone right). Break #1 (42 list, 40 Midwest, +3 Mexico all summed): "product and feature
  prices must agree, not add" ✗; "we need a base amount" ✓.
- Picking the component: primary flag ✗ (one winner for everyone), "a rule" ✓ but vague;
  "when it's included in the product" ✗ (all three are); geographic boundary ✓ but "a
  subtype" ✗ (conditions are links, subtypes are what it is). Table given.
- Competing base prices: LIFO ✗ (time is the dates' job); "more conditions match" ✓ after a
  strong hint. Quantity range as from/thru columns on the discount (content ✓, place ✗:
  QUANTITY BREAK, shared, on the supertype). Category as a condition ✓ (guiding question).
- Column review started: final price on product ✗ (belongs to the sale); type column ✓
  (not null, lookup); charge kind: discriminator + own attributes ✓, never empty on base
  prices (agreed, refactor), discounts parked by the user. One-line formula given on request.
- Activation ("the hierarchy cascade" confused the user): explained as walk-up trees + plain
  checks + AND. Springfield ✗ (thought it was in Chicago; Claude's tree also wrongly put the
  Chicago area beside Illinois), table check 2/4 (Chicago again, list price left out),
  Mexico ✓ (45 over 42), AND check ✓ unprompted.
Scores (new rows): components 0 → 2, base competition 0 → 2, conditions 0 → 2, feature
prices 0 → 2, charge kind 0 → 1. Parked at the column review; next: the value columns
(price, percent).

### 2026-10-17: Submodel 5, associations walk-through from the user's own model (Fig 3.9b)
- Office shop, five facts at once (kit contents, one-way paper substitute, X100 → X200, toner
  with copiers, gel pen vs carbon forms). First answer, all features ✗: the kit as one product
  with features, the papers as selectable features, the replacement as applicability dates;
  asked whether associations hold product-to-feature rules ✗ (that's applicability, 3.4). "Too
  complex": blame mostly Claude's (five facts at once), so one fact at a time from here.
  Bridge given: an association is 3.4's feature interaction one level up.
- Replacement: from X100 → to X200 as a link row ✓ unprompted (dodged `replaced_by_product_id`;
  same direction as the schema); the date only after a prompt.
- Table or type: chose one typed table, "like party relationship" ✓ unprompted.
- Kit: linked each product to the type ✗. "Not a chained relationship, nor a root": read
  from/to as a sequence ✗; explained as one row per pair, a star with the kit at the root,
  and as option b's cost (generic from/to). "A product linked to a product?" settled by the
  recursive pattern. Then `b1 → (p1..p3)`: kit as from ✓, three rows for two products ✗, the
  quantity missing for the third time. "A rule about the subtype": the column is the package
  subtype's ✓ (3.9b), the 2 is the row's value ✗. Rows given.
- Substitute: "subtype relationship" (the type, not the rows); a/b/c offered, not answered.
- The user's own question: do a kit's parts' prices stack? No: the kit has its own price
  components; the association is a contents list for picking and stock. The user then proposed
  kit and parts prices "ideally match" ✗ (one fact stored twice; parts' prices are
  conditional). Claude's table: own price (the book), derived in code, both (never). Found:
  the seeded starter kit has no price (NOTES point 11). Ponder 24 added.
- Questions paused by the user to reflect; the session ended with a commit.
Scores (new rows): link 0 → 2, typed table 0 → 2, type-only attributes 0 → 1, kit pricing
0 → 1; direction and BOM untested. Next: the paper question (a/b/c).

### 2026-10-19: Submodels 4–5, high-level pass (during an NFL game)
- The user's rewrites of cards 8 and 9 checked first: card 8's hook "the product recipe" cued
  card 9's BOM (now "the price recipe"), discounts and surcharges "add up" became "stack per
  unit"; card 9 listed package and component as two types ✗ (point 11: one COMPONENT row),
  "named" in place of "dated", "replacement" for substitute (it named the successor on 10-17).
- Q1 where the price paid lives: orders ✓, also "price component" ✗ (the rule, not the
  receipt). Q2 42 everyone vs 40 Midwest: most specific wins ✓ cold. Q3 a bare 5% discount:
  "all items" ✓ (empty = any). Q4 product + feature on one row: right shape, no business case.
- Engraving digression (the user's): proposed engraving as a service linked by a complement,
  a valid alternative. "An association is suggested on an order item" ✗ (catalogue data; the
  order ties lines with "ordered for"); "a feature is part of the product" ✗ (it describes a
  product, applicability says which). Agreed test: sold alone, stocked or worked on → product;
  a choice describing the thing bought → feature. Card 6's W gains it.
- Q5 one customer's price: listed five conditions (missed sale type and organization), didn't
  know. Claude's slip: hinted at Ch 4, which the user hasn't read (chapters 4–8 are built,
  not read). Answered within Ch 2–3: a party type (a real segment, not a type of one).
- Q6 what 3.8 answers that one cost column can't: "cost by supplier" ✗ (not on the row);
  after the columns were listed, components and history ✓; geography/organization missed.
- Q7 premium stands in for standard: SUBSTITUTE, one row ✓, direction backwards ✗ (from =
  the product wanted). Q8 gel pen vs carbon forms: one row, no direction ✓ unprompted.
- Q9 copier, 2 cartridges, 3 kg powder each: 2 rows ✓, "sum" ✗ (multiply: 6 kg), powder as a
  feature ✗ (third product squeezed into a feature), cartridge standalone ✓, "package" ~
  (COMPONENT, an assembly). Redo: both rows mashed into one, the 2 lost again.
- Q10 the kit's price: from the kit only ✓ cold.
Scores: base competition 2 → 3, conditions 2 → 3, estimated cost 0 → 2, direction 0 → 2,
kit pricing 1 → 3, BOM 0 → 1; feature prices and type-only attributes stay (2, 1). Next: the
quantity on the link and the substitute's direction, retested cold.

### 2026-10-19: Mixed drill (features, products, associations, categories), items 1–6
- 1 nibs on a fountain pen: product + selectable features ✓. The user's questions: a standard
  size among others is STANDARD + SELECTABLE rows; a dearer size is a price row, not a new
  product (that needs its own stock or barcode).
- 2 a pack of 5 cartridges sold separately: complement ✓, a product ✓ (implied), direction
  backwards ~ (pen → pack), `quantity_used` 5 on a complement ✗. Then "complement uses
  quantity" ✗ (the substitute does). Printer → cartridge can be COMPONENT (ships inside) and
  COMPLEMENT (refills) at once; only components explode. The user mapped the printer back onto
  the pen (Claude's example invited it): the 5 is the pack's contents, not the pen's.
- 3 "Writing instruments": category + classification ✓; subcategories + rollup the likelier
  reading, not seen (Claude's plural made it ambiguous).
- 4 the gel pen under two categories: two classifications, one primary ✓ unprompted; the
  seasonal row's thru date added by Claude.
- 5 X100 → X200: successor ✓, direction ✓ once asked to fill the row, from date ✗ again.
- 6 a bundle of 3 notebooks and 2 gel pens: a product + two COMPONENT rows with 3 and 2 ✓
  unprompted, the first quantity that came unprompted; the bundle kept apart from item 4's
  category of the same name.
- 7 (two 250-sheet packs for a 500-sheet ream) asked, unanswered: the user went to sleep.
Scores: type-only attributes 1 → 2; direction stays 2; the link stays 2 (dates). Next: item 7
opens the next session.

### 2026-10-20: Submodel 5, item 7 (the paper substitute) and a units digression
- Item 7: two products, SUBSTITUTE from the 500 ream to the 250 pack, quantity 2 ✓ unprompted;
  the date missed a third time. The why for the direction was circular ("that is what it
  means"); Claude gave it (from = the product asked for, to = what may be given instead).
- The user's question: sheets sold in one unit. A unit per pack size (PACK_250): its cost (a unit
  explosion) ✓ unprompted. Built after hints: product in EACH, a DIMENSION feature per pack
  size in SHEET (first EACH ✗), REQUIRED applicability (STANDARD offered ~), no conversion
  row; sheets = sum of quantity x number specified ✓ (multiplied, unlike the toner on 10-19).
  "Product carries quantity 1" ✗ (the product names its unit only).
- Card 6 gains both statements (S: counted vs inside; W: the PACK_250 trap). CLAUDE.md: the
  user answers in short bits; no next question until they say done.
Scores: type-only attributes 2 -> 3; direction stays 2 (the why); the link stays 2 (dates).
- Q2 X200 -> X300: SUCCESSOR from X200 to X300, from 2026-11-15, thru null ✓, the date unprompted
  (first time in four); on 1 Nov the row is stored but not in effect ✓. "Old machine" for the
  cartridge (slip). Asked for a UI banner with boobs; declined.
- The user's question: what should a successor carry over? Claude (own view, the book is
  silent): nothing flows by itself, on purpose. Copy-then-review on setup, the old product's
  discontinuation dates for retiring it, and rewrite or resolve at read time for references.
  The user called read-time resolution a costly luxury; Claude held that the query is cheap
  (two recursive CTEs here already), the cost is the business rules, worth it at scale.
  English: predecessor / successor; "first generation" over "original" (OEM in cartridges).
Scores: the link stays 2 (one dated row; retest cold once more before 3).

### 2026-10-21: Random recall across Chs 2–3 (the Ch 3 questions; Ch 2's are in its gaps log)
- Q2 (on our pens, gold engraving can't go with the transparent barrel): product feature
  interaction, INCOMPATIBILITY, read both ways ✓ unprompted; the type called
  "interoperability" (vocabulary); the product context column left out. The applicability vs
  interaction mix-up didn't come back.
- Q3 (Gel pens under Pens and under Back to school): two rollup rows, one child, two parents ✓
  unprompted, the first practice of the rollup.
- Q5 (500 reams in Main, 200 in the Annex): two non-serialized inventory items, one per
  facility, the count in quantity on hand ✓; the good each row is stock of left out, though
  the question asked what each row points at.
- Q6 (the Fine Pen's base is $2, the West region gets 10% off): two components on the pen,
  the base with no conditions, the discount on the West boundary, "each says when it
  applies" ✓. Left out: ONE_TIME on the base (agreed at the overview), the from dates, the
  currency. The user's questions: currency vs unit of measure (a currency is a unit of measure
  subtype); a price in pesos is a second base row, and the line's currency filters which rows
  compete (a percent has no currency, an amount does).
- Q9 (the Gel Pen 0.7 also in Back to school, September only): a classification row, dated,
  kept apart from Q3's rollup ✓ cold. Claude first marked the primary flag and exact dates as
  missing; the user pushed back (neither was asked, and `primary_flag` defaults to false) and
  was right.
- Q11 (Pens A and B substitute for each other: how many association rows, and why?) asked,
  parked by the user unanswered.
Scores: interaction 3; rollup 3; inventory item 3; price components 3; classification 4.
Next: Q11 (direction) opens the next session.

### 2026-10-21 (later session): Submodel 5, Q11 (A and B substitute for each other)
- SUBSTITUTE (called "replacement"), not successor (OBSOLESCENCE in our seed) ✓; two rows,
  "direction matters", quantity 1 ✓. The why was the claim again; after the follow-up "why
  can't one row cover both ways?": substitution isn't symmetric (standard may stand in for
  premium, not the reverse), and one row read both ways would imply the reverse and hand out
  the luxury paper ✓. "Circular" for the implied reverse (wording). Claude tied it to Q2:
  substitute = a row each way, incompatibility = one row read both ways.
- The user asked why 3 and not 4: the why came after a narrowing follow-up (the Q8 flag
  precedent, right but late).
Scores: direction 2 → 3. For a 4: the asymmetry as the why on the first pass, in a new story.

### 2026-10-23: Submodel 4 cold retest (the Trail 29 bike)
- Pricing: two bases, $950 on Colorado the more specific ✓; the $900 thru-dated at 2026-12-01
  and a new $990 from 2026-12-01, no overwrite ✓ cold; club 10% as a discount on the party type
  ✓, but without the product, so it reads as 10% off anything a club buys; carbon wheels called
  a surcharge ✗: it's a base price on the feature, which adds to the winning base (the
  selectable applicability named ✓). Missed again: the charge kind, the currency.
- The order: two lines, the wheels ordered for the bike, each with its final price as a
  snapshot ✓. The sum: (950 + 250) × 0.1 ✗, twice over: 10% *off* is × 0.9, and the discount
  is the bike's only. Right: bike $855 (950 beats 990 on 15 Dec, then −10%), wheels $250,
  $1,105. Same slip as 2026-10-19 (an adjustment applied the wrong way); Colorado comes from
  the ship-to address, not named.
Scores: price components 2 → 3; feature prices stay at 2.

### 2026-10-24: Submodel 5, BOM retest (Spokes' Tourer: 2 Rolla wheels; a wheel, 1 hub and 32 spokes; a hub, 2 bearings)
- Before answering, asked: "something that doesn't get sold but is part of something is a
  feature, correct?" ✗: the 2026-10-19 slip ("a feature is part of the product") back. The
  agreed test restated: sold alone, stocked or worked on → product; a choice describing the
  thing bought → feature. Being sold doesn't decide it. Feature row 3 → 2.
- Pushback: "anything can be a feature or a product, depending on the operation" (half right:
  it depends on what *this* business does with the thing; a shop that buys whole wheels could
  hold "32 spokes" as a dimension feature of the wheel) and "a product is something you build
  on your own" (the test misremembered: card 6 says sold alone, stocked *or* worked on in its
  own right). Held: Spokes stocks spokes and builds with them, so they're products; a feature
  can't have a supplier product, an inventory item or a `quantity_used` (all point at product).
- The answer: Tourer → Rolla 2, Tourer → frame 1, Rolla → hub 1, Rolla → spoke 32, hub →
  bearing 2, all COMPONENT, from = the whole ✓ cold (10-19's mashed row and lost 2 not
  repeated). The spare: no row given ✓, "every product is in the catalogue, so what difference
  does it make" ✓, then hedged with a "spare" category or an association "joined to whom" (no
  association; a category is an optional extra for browsing). Not named: the one real
  difference is a base price component on the Rolla, which its parts never get (the starter
  kit gap, point 11). Score: 4 on the rows; BOM 1 → 3, the explosion still to retest.
- Q3 (10 Tourers and 4 spare Rollas: spokes and bearings from stock): 20 + 4 = 24 wheels, 24 ×
  32 spokes, 24 × (1 hub × 2) bearings, i.e. 768 and 48 ✓ cold, multiplied down (10-19's sum
  not repeated), the spares merged at the wheel level. Slip in the follow-up: "each bicycle
  carries 32 spokes and 2 bearings" (each *wheel*; a bike carries 64 and 4). Fair point raised:
  the question assumed a build to order (blame Claude's). Asked: does ordering an assembly
  always need its components? (no: the BOM is the recipe; an order line orders the Tourer, and
  stock of finished Tourers ships as is) and do prices double count? (no: a line takes the
  price of the product it orders, not a "root"; components carry no price into it, only
  features ordered for the line add on top). Score: 4 on the explosion; BOM stays 3 until
  `good_kind` is asked.
- Follow-up (the user's, after the price point): "optional or selectable features get added
  separately on the order line with their price" ✓, prompted by Claude's mention. Sharpened:
  a SELECTABLE feature is always chosen (one of its type must be), so it always gets a line,
  maybe at 0.00; the line is ordered for the product's line and names only the feature (Ch 4,
  point 2). No score change (prompted).

### 2026-10-24: question round Q3, Submodel 5 (Greenleaf: from 1 Nov 2026, offer two 10 L bags when the 20 L is out; not the reverse)
- One SUBSTITUTE row, from = the 20 L wanted, to = the 10 L offered, 2 on `quantity` (not
  `quantity_used`) ✓ cold. The from date given unprompted for the first time (missed 10-17,
  10-19, 10-20), but 1 October, not 1 November (a misread, not a gap).
- Why the direction: "read the other way, a 10 L request gets two 20 L bags, 40 L" ✓,
  concrete, not circular as on 10-20. Not named: the row states the rule "when from is
  wanted, offer quantity × to", so flipping it states a rule Greenleaf never made, and the
  reverse, if allowed, is a second row with its own quantity. Score: 3. Link (dated) 2 → 3,
  direction 2 → 3.

### 2026-10-24: question round Q5, Submodels 1–2 (Tostado: a grind picked per bag; a bought, shelved valve sealed into every bag, never sold alone)
- Grind: a SELECTABLE feature of the bag ✓ cold, OPTIONAL ruled out because one must be
  picked, no STANDARD feature present ✓.
- Valve: a product "because it gets stocked" ✓ cold, the morning slip named and corrected
  unprompted ("I was only considering elements that could get sold"). Not named, not asked:
  what follows (a COMPONENT row bag → valve, the supplier product, the shelf stock as an
  inventory item, all pointing at product).
- Fairness point (the user's): the wording didn't say a grind is required, and "whole bean"
  as a grind is coffee jargon. Read right anyway, so no blame to split; "must pick one" would
  have been crisper. Score: 4. Feature row 2 → 3 and PRODUCT row 2 → 3; 4 waits for a later
  day, since the test slipped this morning.

### 2026-10-25: question round Q1, Submodels 1–2 (Pedalia's City bike: a frame size the buyer must pick; a €15 kickstand the factory fits; a bell bought by the box, shelved, fitted to every bike)
- Frame size: SELECTABLE, no standard ✓ cold.
- Kickstand: a feature, "not stocked, sold or modified on its own" ✓ cold. The price is the
  bait (being sold doesn't decide it) and it held.
- Bell: a product, "it is stocked" ✓ cold. Not named, not needed: Pedalia also works on it
  (fits it), and stock means a supplier product and an inventory item, both on product.
- The test on a later day, in a new setting, with no slip. Score: 4. PRODUCT row 3 → 4
  (good vs service still open), feature row 3 → 4.

### 2026-10-25: question round Q4, Q6, Q7, sent as text (the user answers offline, brings the answers to a later session)
- Q4 (rollup): Pedalia's "Bikes", "Kids" (also helmets, gloves) and "Kids' bikes", which sits
  under both. Which rows in which tables so the Rolla Junior (a kids' bike) shows under all
  three, and how many classification rows does it need? Key: two rollup rows (Kids' bikes →
  Bikes, → Kids), one classification row (→ Kids' bikes, primary, dated); the parents come
  through the rollup; one parent column can't hold two parents.
- Q6 (feature prices): City bike base €400 for anyone, €420 in the Basque Country; the
  kickstand's base €15. Ane in Bilbao buys both: the rows, what she pays, why. Key: three
  components; 435, the most specific product base wins (Bilbao inside the Basque Country),
  the feature's base adds on top and competes only with that feature's.
- Q7 (`good_kind`): Molina buys burrs, motors and casings, builds a burr set from 2 burrs, a
  grinder from 1 burr set, 1 motor, 1 casing, and sells only the grinder. Each good's kind,
  and what the kind tells that the COMPONENT rows can't. Key: grinder FINISHED_GOOD, burr set
  SUBASSEMBLY, burr, motor, casing RAW_MATERIAL; packages and assemblies share the COMPONENT
  row, only the kind tells a BOM line from a package line (and a raw material made of
  something is caught by a check).
- **Q7 answered the same day (in this session, not offline).** "Burr, motor, casing and
  grinder are all products" ✓ (the burr set too, by the same test); "the burr set and the
  grinder are assemblies made of components" ✓ for the structure, but no kinds given (asked):
  RAW_MATERIAL, SUBASSEMBLY and FINISHED_GOOD not recalled, and "assembly" for both blurs the
  subassembly with the finished good. What the kind tells: "which items are complete, not
  add-ons" ~ (half the finished-good idea; "add-on" is feature vocabulary); "the good kind has
  the inventory mechanism" ✗ (inventory item points at any good; the kind doesn't decide
  stocking). Missed: the COMPONENT row is shared by assemblies and marketing packages, only
  the kind tells a BOM line from a package line, and a raw material with components is a
  check failure. Blame split: `good_kind` had never been tested or drilled (only settled at
  the overview, point 11), so the question tested something never taught in practice: mostly
  mine. Score: 1. Taught in chat. Retest cold on a later day.
- **Q6 answered the same day (pasted in this session).** Catalogue rows: two bike bases and
  one kickstand base ✓. Geography: "assuming the Basque Country is inside Bilbao's borders"
  ✗, the containment reversed (Bilbao sits inside the Basque Country, so Ane's sale matches
  the €420 condition; the 10-17 Springfield activation slip, again); why 420 beats 400 (most
  specific wins) not said. The kickstand: the text pointed at Q1, which the WhatsApp copy
  didn't carry, so the user branched (standard → 420; optional or selectable → its component
  counted separately on the order; a product → its own line). Blame: mostly Claude's (the
  question wasn't self-contained), though it did say "the feature" with its own €15 base.
  "Counted separately" implies adding, but no total given: Ane pays 435 (the 420 base wins,
  the feature's base adds on top and competes only with that feature's). Score: 2. Feature
  prices stay at 2; conditions row keeps 3, the containment to retest.
  The user's defence: 420 picked as "the one that belongs to Bilbao", one base only, so one
  wins. Credit for one base winning and the right one; held at 2, since "the one that
  matches" is the wrong rule: the €400 base (no condition) matches Ane too (empty = any), and
  the more specific one wins. Asked whether the kickstand is STANDARD: no, OPTIONAL (Q1: the
  buyer can add it).
- **Q4 answered the same day (pasted in this session).** Rollup: Kids' bikes under both Bikes
  and Kids ✓ cold, the network read right (two parents). Helmets and gloves made
  subcategories of Kids: a fair reading of "Kids also holds helmets and gloves" (Claude's
  wording, ambiguous; meant products classified under Kids). Classification: three rows, the
  Rolla Junior under Kids' bikes (primary ✓), Bikes and Kids ✗: the 10-12 Q6 gap again
  (classified under the parents). One row is enough; the parents come through the rollup,
  and the extra rows double-count in rolled-up totals and can drift from the rollup. Score:
  2. Rollup stays at 2 (the rollup half at 3, classifying under parents still open).
  Pushback (the user's): "classify at the leaf" assumes products always sit on a leaf, and
  what a category is stays grey. Half right, Claude's overstatement: the rule is the most
  specific category that is true (it may be an inner node), and no row for an ancestor of a
  category already used, since a rollup means containment. Grey categories are why the model
  is a dated network with a primary flag; the no-ancestor rule is Claude's normalisation
  reading, not a book quote. Grade held at 2 (the stated tree made both parent rows copies).
  Follow-ups: "isn't primary for double counting?" Yes, across categories where neither
  contains the other (primary picks one for one-bucket reports); it can't stop rows that copy
  the tree. The user saw it: the full classification is built from the row plus the rollup,
  never stored. The rule per product, not per category (Kids can still hold a helmet's row);
  "real category" (Claude's vague word) = one not reached by climbing the rollup from a
  category the product already has; walked through with a table.

### 2026-10-26: question round Q1, Submodel 5 (Mecha: wax and wicks bought, a candle body poured, the Vela Lavanda sold; matchboxes bought and sold loose; a Gift Box of 3 candles and 1 matchbox)
- Key: wax, wick RAW_MATERIAL; candle body SUBASSEMBLY; Vela Lavanda, matchbox, Gift Box
  FINISHED_GOOD. Both kinds of line are COMPONENT rows; the child's kind tells them apart
  (raw or subassembly → a build line; finished good → a package line).
- Answer: all six kinds right, cold (the matchbox too, bought in but sold as it comes).
  Part 2 ✗ half: "the association tree only tells how a product gets built" (no, Gift Box →
  Vela Lavanda is a COMPONENT row too), and `good_kind` named as the lever but framed as
  bought vs built (that tells raw from subassembly, not a build line from a package line).
  Score: 3 (part 1 at 4, part 2 at 2). `good_kind` 1 → 3; the line rule to retest cold.

### 2026-10-26: question round Q3, Submodels 1 and 4 (Librería Faro: Books → Fiction → Crime, Books → Children's, Gifts on its own; a children's crime novel, shown in Gifts 1 Dec 2026 – 6 Jan 2027)
- Key: three rows, Crime, Children's (neither contains the other) and Gifts from 2026-12-01
  thru 2027-01-07 (exclusive); none for Fiction or Books (reached by the rollup). Primary:
  one of Crime or Children's, a business call (the report that needs one bucket); not Gifts.
- Answer: Gifts with 011226 / 070127 ✓ (exclusive thru cold); Children's ✓, primary ✓
  (Gifts is temporary; children's books have their own section); no Books row ✓. Crime left
  out ✗: "both leaves of the same subtree", plus a shopper's view (an adult browsing Crime).
  Same subtree is not containment: Crime and Children's are siblings' descendants, both
  true, so both get a row; what a shelf shows is a display choice, and primary covers the
  one-bucket report. Without Crime the book doesn't reach Fiction either. Arrival date not
  given in the question (Claude's blame, the user's −1 accepted). Score: 2. Rollup row
  stays 2: no ancestor rows ✓, the rule misread as "one per subtree".

### 2026-10-26: question round Q4, Submodel 4 (Nevada Sports: Pico €300 any, €320 Andalusia; binding mount €20 any, €15 Andalusia; €25 off for Students; Lucía, a student in Granada)
- Key: 320 (Andalusia contains Granada, more specific than any) + 15 (the mount's own bases
  compete) − 25 (every matching discount applies) = 310; 300 and 20 match too but lose.
- Answer: all of it ✓ cold, both "match but less specific" said, 310 given. The containment
  (Granada inside Andalusia) used, not stated. Score: 4. Base competition 3 → 4, feature
  prices 2 → 4 (the 10-25 gaps, containment and the sum, closed).

### 2026-10-26: question round Q7, Submodel 3 (Nevada Sports: Altura makes the Pico; Nieve preferred, 5 days, Montaña backup, 10 days; reorder at 4 → 10 in general, at 6 → 12 at the Granada store; Granada has 5)
- Key: `product.manufacturer_party_id` → Altura; two `supplier_product` rows (preference
  type, rating type, standard lead time, available from); two `reorder_guideline` rows for
  the good, one unscoped (4, 10), one based on the Granada facility (6, 12), the most
  specific wins; Granada at 5 ≤ 6 → reorder 12, from Nieve (the preference guides the buyer).
- Answer: (1) all ✓ cold; the rating named "quality type" (purpose right). (2) two rows,
  one scoped to Granada ✓, level read as "falls to" ✓; "if stock gets lower than 5 anywhere
  but Granada it doesn't trigger a restock" muddled (read as: Granada follows only its own
  row); the rule not named; the general row's scope called "the general area" (it's empty =
  any). (3) 12 from Nieve ✓. Score: 3. Manufacturer vs supplier 2 → 3, reorder 2 → 3.
  Clarified by the user: the Granada row triggers at ≤ 6 in Granada only, and never
  elsewhere ✓ (the muddle was wording). Held at 3: the rule (most specific wins, the general
  row loses in Granada) not named, and the general row's scope is empty = any.

### 2026-10-27: round Q3, Submodel 1 (Ferretería Roble: Tools → Power tools → Cordless, Tools → Garden tools; a cordless hedge trimmer from 1 Mar 2027; a one-bucket report at the second level)
- Key: two rows, Cordless and Garden tools, from 2027-03-01, thru null; none for Power tools
  (an ancestor of Cordless) or Tools (reached by the rollup). Both under Tools, neither
  contains the other, so both get a row. The report: primary on one of the two, a business
  call.
- Answer: Cordless and Garden tools, dates right, no ancestor rows, cold ✓; the primary flag
  on either one, not both ✓. Same subtree vs containment passed cold, a day after Faro.
  Score: 4. Rollup 2 → 4 (the most specific true categories, none an ancestor of another).

### 2026-10-27: round Q4, Submodel 5 (Panal: bulk honey and glass jars filled into Miel de Azahar 250 g, sold; dippers bought and sold as they come; a Breakfast Set of 2 jars and 1 dipper; four COMPONENT rows shown)
- Key: (1) honey, jar RAW_MATERIAL; Miel de Azahar, dipper, Breakfast Set FINISHED_GOOD.
  (2) Miel → honey and Miel → jar are build lines (the child is a raw material); Set → Miel
  and Set → dipper are package lines (the child is a finished good). The database tells them
  apart by the child's `good_kind`, not the association type.
- Answer: (1) all five right, cold, Miel too (worked on and a component, but sold, so
  finished) ✓. (2) not answered as asked: the kinds re-justified, no row called build or
  package, no lever named ✗ (the same gap as Mecha's part 2). Score: 2. Row stays 3: the
  kinds are solid on a second day; the line rule (the child's kind) still to retest cold.

### 2026-10-27: round Q6, Submodel 3 (Farmacia Ribera: paracetamol 40 boxes lot B-221 and 25 boxes lot B-305 on shelf A3; two blood pressure monitors BP-9001, BP-9002 on shelf C1; reorder level 30 chain-wide, 60 at the Calle Mayor store)
- Key: (1) four items: two NON_SERIALIZED (paracetamol, one per lot, 40 and 25, in container
  A3), two SERIALIZED (monitor, serial each, no quantity, in container C1); the location
  arc: a container or a facility, exactly one (here the shelf, which sits in the store).
  (2) 60: the facility-scoped guideline is more specific than the chain-wide one; most
  specific wins.
- Answer: (1) one row per lot with its quantity ✓, one row per serial ✓, quantity empty on a
  serialized item ✓ (first said 0, then "assumed 1"); the kind first given as "container"
  then corrected to serialized / non-serialized, self-caught ✓; where it is not given for
  any row ✗ (the shelf, through the container arc). (2) 60, "the facility wins over the
  whole chain" ✓ cold, most specific in its own words. Score: 3. Inventory item stays 3
  (the location arc to retest); reorder guideline 3 → 4.

### 2026-10-28: Q4, Submodel 5 (Jabonería Clara: olive oil and lye bought, the Jabón de Oliva bar made and sold; sponges bought and sold as they come; a Bath Set of 2 bars and 1 sponge; four COMPONENT rows shown)
- Key: (1, Analyze) Jabón → olive oil and Jabón → lye are build lines; Bath Set → Jabón and
  Bath Set → sponge are package lines. (2, Analyze) the child's `good_kind`, on `good`: a
  RAW_MATERIAL or SUBASSEMBLY child makes a build line, a FINISHED_GOOD child a package line.
  The parent can't decide it: both parents are finished goods.
- Answer: (1) all four right, cold ✓ (first time: Mecha and Panal never sorted the rows).
  (2) `good_kind` named cold ✓, the kinds right (no subassembly) ✓; the table and whose kind
  not said. Guiding question: "goods" ✓; "whose kind" not understood (Claude's question too
  compressed); with a table of rows a and c and an a/b choice, the child's ✓, with the why
  (both parents finished, no difference) ✓; the rule offered as "we can suspect", raw only
  (subassembly too, and it's the rule we built, not a hunch). Score: 3. Row stays 3: the
  child's kind to retest cold.

### 2026-10-28: Q5, Submodel 3 (Vinoteca Duero's Valladolid warehouse: 30 bottles of Ribera Crianza in rack R2; a wine-cooling cabinet, serial WC-77, on the floor in no rack)
- Key: (1, Apply) bottles NON_SERIALIZED, quantity 30, `container_id` R2, no facility;
  cabinet SERIALIZED, `serial_num` WC-77, no quantity, `facility_id` the warehouse, no
  container. (2, Understand) the container only: R2 already sits in the warehouse, and the
  arc allows exactly one, so the location can't contradict itself.
- Answer: (1) the bottles exactly as the key, the arc named unprompted ✓; the cabinet's kind,
  null quantity (first "0q", corrected in the same line) and the facility ✓; the serial
  WC-77 not written ✗ (asked: "quantity or serial"). (2) the container only, with the why: a
  facility as well would have to agree with the container's, and could drift ✓ cold.
  Score: 3 (the serial). Inventory item 3 → 4: yesterday's gap, the location arc, cold with
  its why; the serial per item was right yesterday. Neighbourhood still to ask.

### 2026-10-30: question round, pending (asked 10-29, answered in a later session; order in TODO)
- **Q3 · Product associations and parts · Apply, Understand (recall: the child's
  `good_kind`).** Cera Viva makes a candle from wax and a cotton wick, both bought in, and
  sells it alone; it also sells a gift set: one candle and a matchbox (bought in, also sold
  alone). Write the component rows and say for each whether it's a build (BOM) or a package
  line, and what decides. Key: candle ← wax, candle ← wick: build (children raw material);
  gift set ← candle, gift set ← matchbox: package (children finished goods). The child's
  `good_kind` decides, not the parent's; the row itself is the same COMPONENT link.
- **Q4 · Suppliers and inventory · Apply, Analyze (gap: where stock is, lot).** Farmacia
  Tajo's Toledo warehouse holds ibuprofen 400 mg: 200 boxes of lot L-77 (made 2026-03-01,
  expires 2027-03-01) in bin B4; 100 boxes of L-77 on the receiving floor, in no bin; 50
  boxes of lot L-81 in bin B4. A recall of L-77 arrives. Write the rows, then say how you
  find every place holding L-77 and how much ibuprofen is at Toledo. Key: `lot` rows L-77
  and L-81 (creation date, quantity, expiry); `container` B4 (type bin) located at Toledo;
  three non-serialized `inventory_item` rows, each with its lot: L-77 in B4 (200), L-77 at
  Toledo directly (100), L-81 in B4 (50); facility XOR container on each. Recall: items by
  lot, place = the container's facility or the item's own. Toledo total 350, which must look
  through containers (filtering on the item's facility alone gives 100).
- **Q7 · Product features · Apply (maintenance: feature + applicability, last 4 on 10-25).**
  Brío 2 espresso machine: the buyer must pick black, red or white; a milk frother can be
  added; a built-in grinder comes with every machine; a travel case is also sold on its own.
  Write the rows. Key: colour features (one category) black, red, white each SELECTABLE on
  Brío 2; frother OPTIONAL; grinder STANDARD; the travel case a product, not a feature (sold
  alone), linked to Brío 2 by a product association if anything (complement).

### 2026-10-30: round Q3 answered, Products and parts (Cera Viva; key above)
- Answer: four COMPONENT rows, whole → part ✓; candle builds, gift set packages ✓; the child
  decides ✓; "raw or subassembly → build" ✓. But subassembly also listed under package (a
  contradiction), and raw justified as "only bought in" ✗ (the matchbox is bought in and
  finished: `good_kind` is the good's role in making, not its source). No quantities.
- Score: 3. Rows and decider cold; the reasons need one clean pass for 4.

### 2026-10-30: round Q4 answered, Suppliers and inventory (Farmacia Tajo; key above)
- Answer: L-77 in B4 (200) ✓, L-77 at Toledo with no container (100) ✓, facility XOR
  container applied ✓; the Toledo total looks through containers, 350 ✓ (the gap, cold).
  The L-81 item written with "no lot" ✗; `lot` and `container` rows not written (the lot's
  dates described ✓); recall found items by lot ✓ but places not resolved (container's
  facility or the item's own).
- Score: 3. Where stock is fixed cold; the lot dropped once, so lot stays the open gap.
- After grading: lot quantities given (L-77 300, L-81 50) ✓. Taught: `lot.quantity` is as
  made or received; on hand is the sum of items. Score kept.

### 2026-10-30: round Q7 answered, Product features (Brío 2; key above; the shop's catalogue)
- Answer: black, red, white SELECTABLE ✓, frother OPTIONAL ✓, grinder STANDARD ✓, the
  travel case a product of its own, not a feature ✓, "some kind of association" hinted
  (the complement, not named). But the rows filed in the interaction table ("leaning
  interaction") ✗: they are `product_feature_applicability`; and "comes with every machine"
  read as a dependency, possibly a global applicability rule ✗: that is STANDARD; a
  dependency is an interaction between two features. The colour category not mentioned.
- Score: 4 → 3. The applicability types right cold, but the table that holds them named
  wrong and the two rule tables confused: retest applicability vs interaction cold.

### 2026-10-30: random, Submodel 4 (Gimnasio Roble: membership €40 a month, a €25 sign-up, sauna €3 per visit; our catalogue)
- Asked: Apply, write the price rows. Key: three BASE `price_component` rows on the
  membership (a service): 40 RECURRING per MONTH (`per_time_frequency_id`), 25 ONE_TIME, 3
  UTILIZATION per visit (`per_uom_id`); currency and from date on each.
- Answer: membership a service ✓; 40 a base ✓ "of monthly kind" (the kind is RECURRING,
  the month its "per": two columns, merged); 25 a SURCHARGE ✗ (a sign-up is a price of its
  own, a one-time base beside the recurring one; a surcharge adds to a base under a
  condition), ONE_TIME ✓; 3 "something × 3", UTILIZATION not recalled, per visit not said.
- Score: 1 → 2. The three-way split applied cold and unhinted, but one kind name of three,
  the "per" folded into the kind, and the one-time base filed as a surcharge.

### 2026-10-31: round Q4, Submodel 2 gap (applicability vs interaction; Arco 14 laptop; our catalogue)
- Asked: Apply. Arco 14: the buyer must pick 8 GB or 16 GB of memory; a touchscreen can be
  added; a matte screen finish can be added; a webcam comes with every one; the touchscreen
  needs the 16 GB; the matte finish can't go with the touchscreen. Write the rows, saying
  which table each goes in. Key: `product_feature_applicability` on Arco 14: 8 GB and 16 GB
  SELECTABLE, touchscreen OPTIONAL, matte OPTIONAL, webcam STANDARD; `product_feature_interaction`
  (feature to feature, Arco 14 as context or none): touchscreen DEPENDENCY → 16 GB (one
  way), matte INCOMPATIBILITY touchscreen (both ways, one row). Product + feature =
  applicability; feature + feature = interaction.
- Answer: applicability rows on Arco 14: 8 GB and 16 GB SELECTABLE ✓, touchscreen and matte
  OPTIONAL ✓, webcam "required" (STANDARD by name). Interaction rows scoped to Arco 14 ✓:
  touchscreen DEPENDENCY on 16 GB, one way ✓ (said unprompted); matte vs touchscreen a
  "clash", non-directional ✓ (INCOMPATIBILITY not recalled). Product + feature and feature
  + feature kept apart, both tables named right.
- Score: feature + applicability 3 → 4; feature interaction 3 → 4 (rows, scope, direction
  and symmetry cold, a later day). Two type names loose: STANDARD, INCOMPATIBILITY.

### 2026-10-31: round Q5, Submodel 4 gap (charge kind; Red Faro internet plan; our catalogue)
- Asked: Apply. Red Faro's Fibra plan: €30 a month; €50 to install, once; €0.10 per GB
  used; customers in the Sierra Alta region pay €5 a month more. Write the price rows. Key:
  on the Fibra plan (a service), BASE 30 RECURRING per MONTH; BASE 50 ONE_TIME; BASE 0.10
  UTILIZATION per GB (`per_uom_id`); SURCHARGE 5 RECURRING per MONTH with the Sierra Alta
  `geographic_boundary_id` condition. The installation a second base (a price of its own),
  the region extra a surcharge (adds to a base under a condition). Currency and from date on
  each.
- Answer: four `price_component` rows on the product ✓; 30 BASE RECURRING ✓; 50 BASE
  ONE_TIME ✓ (the 10-30 sign-up-as-surcharge miss not repeated); 0.10 BASE "quantity based"
  (UTILIZATION by name); 5 SURCHARGE RECURRING ✓. Missing: the "per" columns (month, GB) and
  the Sierra Alta condition on the surcharge ✗ (without it, every customer pays the €5).
- Score: charge kind 2 → 3 (kinds right cold, one-time base vs surcharge fixed; UTILIZATION
  and the "per" columns missing for 4). Conditions row kept at 3, the region missed: retest.

### 2026-10-31: round Q6, Submodel 1 maintenance (product + good/service; Horno Lino bakery; our catalogue)
- Asked: Apply. Horno Lino bakes and sells sourdough loaves; runs a Saturday baking class;
  sells bags of flour it buys from a mill (the same flour goes into its loaves); a loaf can
  have seeds on top for €0.50 more; it bakes in a wood oven. Which are products, which goods
  and which services, and which are not products at all? Key: loaf PRODUCT + GOOD; class
  PRODUCT + SERVICE; flour bag PRODUCT + GOOD (offered for sale, stocked; buying it in
  doesn't stop it being a product; its use in the loaf is a component link, not asked); seeds
  a PRODUCT FEATURE on the loaf (not sold on its own); the oven not a product (not offered;
  an asset).
- Answer: loaf PRODUCT + GOOD ✓ (baking itself a work effort, not sold: a good aside); class
  PRODUCT + SERVICE ✓ (Saturdays: no place in the product, a schedule); flour bag PRODUCT +
  GOOD ✓, bought in and still a product, and unprompted: flour → loaf a COMPONENT
  association ✓, the mill a `supplier_product` row ✓ (called "guideline"); seeds a FEATURE ✓,
  its €0.50 "a surcharge? one time" (hedged; a feature's own price component, adding to the
  loaf's base); the oven "if considered a product… I don't know" ✗ (a hedge counts as a
  blank: not a product, nothing we offer; an asset we use).
- Score: product + good/service 4 → 3 (the offered test failed on the one thing not
  offered). The feature price hedged, the feature-price row not lowered: retest.

### 2026-11-01: question round, pending (written for the phone; wording in `docs/round-2026-11-01.md`; order in TODO)
- **Q5 · Product + good/service · gap (10-31 Q6, the oven) · Apply; Understand for the
  whys.** Imprenta Sol: business cards, a logo design service, reams of paper bought from a
  mill, a gloss finish on the cards, the press it prints on. Key: business cards PRODUCT +
  GOOD; logo design PRODUCT + SERVICE; paper reams PRODUCT + GOOD (offered and stocked; buying
  them in doesn't stop them being a product; the mill a `supplier_product` row, not asked);
  gloss a PRODUCT FEATURE on the business cards (chosen on a product, never sold alone; its
  applicability type not asked); the press not a product (never offered; an asset the shop
  uses). A hedge on the press counts as a blank, as with the oven.
- **Q7 · Base prices compete + feature prices add on top · maintenance (both last 4 on
  10-26; the feature price also the 10-31 Q6 retest) · Apply; Understand for the why.**
  Bicis Alba: the Ruta's base €1,200 any, €1,140 Catalonia; its rack (a feature) €60 any,
  €45 for the Club party type; Marta, Club, in Girona (Catalonia). Key: both bases match (no
  condition = any; Catalonia contains Girona), €1,140 wins (most specific: more conditions
  match); both rack prices match, €45 wins, competing only with the rack's own prices, never
  the bike's; the feature price adds on top of the base: 1,140 + 45 = €1,185.

### 2026-11-01: round Q5, product + good/service gap (Imprenta Sol; key above)
- Answer: business cards PRODUCT + GOOD ✓; logo design PRODUCT + SERVICE ✓; paper reams
  PRODUCT + GOOD ✓, the mill a `supplier_product` row unprompted ✓; gloss a feature applied
  to the cards ✓ (OPTIONAL, not asked: fair), its feature type guessed PRODUCT_QUALITY (a
  fair pick from the nine; OTHER also defensible; the subtypes not known, owned up); the
  press not a product, flatly ✓ ("an internal operation", the work effort chapter's ground:
  printing is the work, the press a fixed asset it uses, Ch 6). No hedge this time.
- Score: PRODUCT + good/service 3 → 4 (the not-a-product called cold on a later day, the
  10-31 oven hedge gone). Feature row stays 4.

### 2026-11-01: round Q7, base and feature prices maintenance (Bicis Alba; key above)
- Answer: both bike bases match, €1,140 (Catalonia) wins over the no-condition €1,200, most
  specific ✓; the line takes 1,140 ✓; the rack's two base prices (on the feature) match, €45
  wins ✓, added on top: 1,140 + 45 = €1,185 ✓, all cold. That the rack's prices compete only
  among themselves shown by the layout, not said. Slips: Catalonia called a province (it's
  an autonomous community; Girona is the province; the boundary type doesn't change the
  match); the condition written "party type: customer" and "a member = customer": CUSTOMER is
  a party role (Ch 2), the party type is CLUB. Blame on member/customer about 70/30
  Claude's: the wording said "Club customers (a party type)" and then "a Club member".
- Score: base prices holds 4, feature prices holds 4. Note for Ch 2: party type vs party role.


### 2026-11-02: question round, pending (written for the phone; wording in `docs/round-2026-11-02.md`; order in TODO)
- **Q7 · Maintenance · category rollup, a network (last 4 on 10-27) · Apply.** Tienda Raíz:
  Food, Drinks, Organic, Organic drinks (under Drinks and Organic); a kombucha, also under
  Gifts in December. Key: `product_category_rollup` Drinks (parent) → Organic drinks (child)
  and Organic → Organic drinks: two parents, a network, not a tree. Food has no rows (nothing
  says Drinks sits under it). `product_category_classification`: kombucha → Organic drinks,
  primary, from a start date, thru null; kombucha → Gifts, not primary, from 1 Dec, thru
  1 Jan (exclusive). No rows for Drinks or Organic: the ancestor view gives them. Gifts needs
  its own category row first.

### 2026-11-02: round Q7, maintenance (category rollup, a network; Tienda Raíz; key above)
- Answer: rollup Drinks → Organic drinks and Organic → Organic drinks ✓ (two parents, cold);
  Food left without rows ✓. Classification: kombucha → Organic drinks, primary ✓ (no start
  date: none was given, Claude's wording); kombucha → Gifts, 1 Dec to 1 Jan with the thru
  exclusive ✓, not primary ✓. No rows for Drinks or Organic ✓.
- The user flagged Gifts as missing from the category list: fair, the wording should have
  listed it (the key only noted that Gifts needs its own category row). Blame Claude's.
- Score: category rollup holds 4 (new date).

### 2026-11-03: question round, pending (written for the phone; wording in `docs/round-2026-11-03.md`; order in TODO)
- **Q6 · Maintenance · reorder guideline, a scoped rule (last 4 on 10-27) · Apply,
  Analyze.** Papelería Mar, the black cartridge. Key: (a) `reorder_guideline` rows, all
  for the cartridge (a good): chain-wide (scoped to the internal organization Papelería
  Mar, or unscoped) level 20, quantity 50, from its start, thru 1 Dec (exclusive); chain-
  wide level 30, quantity 50, from 1 Dec, thru null (a new row, the old one ended, not
  updated); Valencia shop (facility) level 40, quantity 100, from its start, thru null.
  (b) Valencia at 35: its own facility row wins (the most specific scope), 35 ≤ 40, so it
  reorders 100. Sagunto at 25: no facility row, so the chain-wide row current on 10 Dec
  (level 30), 25 ≤ 30, reorders 50. The old level-20 row no longer applies (as-of test).

### 2026-11-03: round Q6, maintenance (reorder guideline; Papelería Mar; key above)
- Answer: (a) row 1 chain-wide ("no condition"), level 20, quantity 50, ended on 1 Dec ✓;
  row 2 Valencia scoped by geographic boundary ✗ (the question named the shop: a
  facility; a boundary covers every shop in the area), level 50 ✗ (40); row 3 chain-wide
  level 30, quantity 50, from 1 Dec ✓ (a new row, the old one ended, not updated); the
  current rows given "thru date set" ~ (null while current). (b) Valencia: its own row
  wins, most specific ✓, reorders 100 ✓. Sagunto: row 3 by the as-of test ✓, but "30 or
  less is not the case ... 5 short" ✗: 25 is below the level of 30, so it reorders 50.
- Blame: the user's; "when stock falls to" was in the wording.
- Score: reorder guideline 4 → 3 (back in the gap pool). Next: the shop as a facility
  scope, and the level as the floor.

### 2026-11-04: round Q2, Submodel 3 retest (reorder guideline; Ferretería Duna, screws 4×40)
- Asked live. One chain-wide row (from 2026-01-01, level 40, quantity 100). From 1 Dec 2026
  the Calle Mayor shop in Elche reorders at 60, 150 boxes; Alicante stays chain-wide; a
  second Elche shop opening next year starts chain-wide too. (a) the rows, (b) 3 Dec:
  Calle Mayor has 60, Alicante 41, (c) why that scope and not another.
- Answer: (a) the chain-wide row kept as is; a new row with the Calle Mayor facility, from
  1 Dec 2026, thru null, 60 and 150 ✓ cold (the 11-03 boundary scope and thru on current
  rows fixed). (b) Calle Mayor: its row, most specific, reorders 150 ✓; Alicante: the
  chain-wide row, no reorder until "40 or less" ✓ (the 11-03 floor miss fixed). (c) "the
  most specific zone wins" ✗: the mechanism, not why the facility over the Elche boundary
  (which would catch the new shop) or an internal organization; "zone" blurs the three (D15).
- Pushback: Claude wrote that an internal-organization scope is "wider still"; the user
  was right that it isn't wider than the chain-wide row, and it isn't wider than a boundary
  in general either: it scopes by who runs the shops, not which shop. After discussion the
  user gave the full why (a boundary or division row would catch a new shop silently); not
  counted cold.
- Score: reorder guideline 3 → 4 (the why for the facility to watch at its next maintenance).

### 2026-11-04: round Q4, Submodel 3 gap (where stock is + lot; Lácteos Sierra, yogurt lot Y-118)
- Asked live. One warehouse in Getafe, a cold room with shelves, a dock with an open floor.
  Lot Y-118 of Natural yogurt 4-pack: 400 packs, made 1 Nov, best before 20 Nov; 300 on
  shelf F2, 100 on the dock floor. (a) the lot and item rows, (b) the recall: every pack
  and its building, (c) why facility or container, never both.
- Answer: (a) two NON_SERIALIZED items, 300 with container F2, 100 with the facility (the
  dock as a facility, or the warehouse if the dock isn't one), both on Y-118 ✓ cold; the
  lot with 1 Nov, 20 Nov and 400 ✓ (a batch, not an origin: the 10-14 gap fixed), but a
  product on the lot ✗ (it's reached through the items; a copy could disagree). (b) filter
  items by lot; the building directly or through `container.facility_id` ✓. (c) the
  container knows its facility, two links could disagree, one fact in one place ✓ cold.
- Discussion: a lot with no items can't say its product (the price of keeping product off;
  born with its items, items stay at 0 on hand so the recall still reaches the product, a
  DQ query for itemless lots); `lot.quantity` is the batch's size, not the sum on hand; an
  item is "part of" the lot, not an allocation; only `inventory_item` points at `lot`;
  production runs, consumption and shipments reach it through the items (Ch 5, Ch 6).
- Score: where stock is + lot 2 → 3. Next: the lot holds no product.

### 2026-11-04: round Q5, Submodel 3 gap (estimated cost; Mesas Aliso, oak table + leaf)
- Asked live. Oak and walnut dining tables, an extension leaf option on either. Oak table:
  oak wood 120, carpentry 90; the leaf: hinges and runners 40, fitting 25; oak wood 140 from
  1 Jan 2027; the subsidiary Aliso Portugal (Porto) does carpentry at 60. (a) the rows
  (Apply), (b) Aliso Portugal's oak table with the leaf in Feb 2027: rows and total (Analyze),
  (c) "a cost column on the product and one on the feature" (Evaluate).
- Answer: (a) every estimate put on `supplier_product` ✗ (the 10-19 slip again: the table is
  `estimated_product_cost`, no supplier on it); carpentry made a feature ✗ (it's a LABOR
  component of the oak table; the leaf is the feature); the leaf rows hung off the oak
  product's row ✗ (the arc: they point at the leaf feature itself, so they serve the walnut
  table too); no cost component type ✗; the hinges row not in the paste ~; the 1 Jan 27
  change as thru on the old row plus a new 140 row ✓; Aliso Portugal's row scoped by the
  organization ✓, but on the carpentry "feature" ✗; from dates left blank ~ (not null).
  (b) oak wood from row #1 ✗ (that row ended 1 Jan 27; Feb takes the 140 row); Porto
  carpentry over the 90 ✓ (most specific wins); a new Porto leaf row #7 ✗ (the rest is the
  same: the general leaf rows apply); no total given ✗ (140 + 60 + 40 + 25 = 265).
  (c) history ✓, the split into components ✓ ("multiple costs"), "multiple suppliers" ✗;
  the per-organization cost (Porto's 60) missed.
- Score: estimated cost stays 2. Next: the table's name, carpentry as a component type not
  a feature, the arc points at the feature itself, the as-of row in a dated set.

### 2026-11-07: round Q1, Submodel 3 gap (estimated cost; Bicicletas Júcar, city bike + e-assist kit)
- Written for the phone, answered in chat. City and folding bikes, an e-assist kit on
  either; city bike frame 150 (bought from Cuadros Ebro), assembly 70; the kit's motor and
  battery 300, fitting 40; frame 165 from 1 Mar 2027; Júcar Norte (Castellón) assembles for
  55. (a) the rows (Apply), (b) Júcar Norte's city bike with the kit on 10 Apr 2027: rows
  and total (Analyze), (c) "put the 150 on Cuadros Ebro's supplier row" (Evaluate).
- Answer: (a) every row in the estimates table, Cuadros Ebro left to `supplier_product` ✓
  (the 11-04 gap fixed); a type on every row, MATERIALS or LABOR ✓; the kit's rows on the
  feature itself, written once ✓; the frame rise as thru 1 Mar 27 on the 150 row plus a 165
  row from 1 Mar 27 ✓; Júcar Norte scoped by organization ✓. But the Júcar Norte row
  "pointing to the assembly feature" and the rise on "the feature frame" ✗ (components
  called features, though the first rows pointed at the product); Júcar Norte's from date
  left unspecified ~ (not null: 1 Jan 2026); a "value" column naming each component ~
  (there is none: the type says it). (b) 165 as of 10 Apr ✓, 55 most specific over 70 ✓,
  the kit's 300 + 40 with nothing competing ✓; no total ✗ again (560). (c) the scope has
  nowhere to go ✓, the kit can't be split out ✓, a supplier row is another fact (who can
  supply, lead time, quality) with its own dates ✓; a second frame supplier giving two
  answers and margin missed.
- Discussion: the motor and battery have no name column; the type carries the kind of cost
  (PURCHASED_PART under MATERIALS, the frame's too: Cuadros Ebro decides the type, never
  the row); two finer child types if the motor and battery are costed apart. Card 8's cost
  line rewritten at the user's request to name the components (option B: "what the customer
  picks … split into the components we spend"); D18's Trap gains the slip. The guiding
  question (which arc column the 55 row fills) left unanswered.
- Score: estimated cost 2 → 3 (not 4: "feature" for a component came back twice). Next:
  retest cold, a component's row on the product (Júcar Norte's LABOR row); give the total.

### 2026-11-07: round Q3, Submodel 2 retest (where stock is + lot; Almazara Olivar, lot L-27)
- Written for the phone, asked in chat one part at a time (the user found the full text too
  long). Lot L-27 bottled 3 Oct 2026, 600 × 1 L extra virgin, best before 3 Oct 2028; 450 on
  pallet P7 in the Martos warehouse, 150 on the Jaén shop floor. (a) the lot and item rows
  (Apply), (b) the recall walk (Analyze), (c) "add product_id to the lot" (Evaluate).
- Answer: (a) no product on the lot ✓ cold (the 11-04 gap fixed); "the item has the link to
  the lot, not the other way round" ✓; expiry and the lot's name ✓; the creation date and
  the quantity 600 missed ✗ (both not null; the lot linked to "the 600 bottles inventory
  item row", which doesn't exist: 600 is the batch's own size); the 450 NON_SERIALIZED on
  container P7, the 150 NON_SERIALIZED on the Jaén shop facility, both on L-27 ✓ cold.
  (b) the product through the items ✓, container → facility ✓; "every lot row has a link to
  an inventory item" ~ (the arrow backwards, right in (a)); "every inventory item has a link
  to the facility" ~ (the pallet's 450 reach Martos only through P7: facility or container,
  never both); "group by lot" ~ (filter by L-27, then group). (c) one lot row per product,
  the lot's name and creation date repeated ~ (a real cost only if a lot held several
  products); "products on the lot expire differently" ✗ (one batch, one expiry); found it
  "tempting"; the core risk missed: the product on the lot and on every item, two copies that
  can disagree; and the recall still needs the items for the buildings.
- Score: where stock is + lot stays 3 (applied cold, but the why missed in (c) and the lot
  lost its own columns). Next: the why cold (a copy on the lot can disagree with its
  items), the lot's own columns (creation, quantity, expiry).

### 2026-11-07: round Q5, Submodel 4 gap (one typed table vs one entity per kind; Tinta Roble)
- Short version, asked in chat (the user's new default): Roble 2 replaces Roble 1 from
  1 Jan 2027; two A5 notebooks stand in for one A4, one way only. (a) the two
  `product_association` rows (Apply); (b) "a replacement table and a substitute table":
  what each design gives (Evaluate). The incompatibility, the gift box and the choice were
  cut.
- Answer: (a) "successor" Roble 1 → Roble 2 from 2027-01-01 ✓ (OBSOLESCENCE; Card 9 says
  successor); the substitute as A5 → A4 ~ ("A5 can replace A4" right, the arrow reversed:
  from is the one replaced, so A4 → A5) and no quantity 2 ✗ (the type-only column the
  question pointed at). (b) per kind: readable, `quantity` only on the substitute table,
  none on replacement ✓ unprompted (type-only columns where they apply); ours: new kinds as
  rows ✓; "reuse quantity and quantity_used" ✗ (each is used by one type only: nullable
  columns are the typed table's cost, not a gain); named ends (original, substitute) missed,
  though (a) had just tripped on from/to; one query for everything linked, NOT NULL by
  structure missed.
- Score: one typed table vs one entity per kind stays 2 (the from/to cost hit again in (a)
  and missed in (b); the shared columns taken for a gain). Next: the cost cold: from/to
  mean something different per type, type-only columns nullable and checked by queries.

### 2026-11-08: round Q7, Submodel 3 maintenance (inventory item; Ópticas Sauce, last 4 on 10-28)
- Short version, sent on WhatsApp 2026-11-07 with no column list, answered in chat today:
  two pairs of Sauce Sun (serials), SS-101 fine and SS-102 scratched, sold at a discount;
  40 lens sprays (counted), 4 with broken nozzles. (a) the inventory item rows (Apply),
  (b) the sprays: one row or two, and why (Understand). (c), the stock column on the
  product, was cut.
- Answer: (a) SS-102 SERIALIZED, no quantity, "damaged but sellable at a discount"
  (SLIGHTLY_DAMAGED) ✓; SS-101 good, no quantity ✓ (its kind left implied by the first
  row); the sprays NON_SERIALIZED, 36 good and 4 "damaged, not sellable" (DEFECTIVE) ✓;
  the product on every row ✓; the status and a facility on every row, unprompted ✓.
  "The rows are datd" was not decoded and isn't counted (if it means dated: an item
  carries no date, it is the stock as it stands, and counts change it through variance
  rows). (b) two rows: the 4 are in another state and there's no other way to say so (a
  row holds one status) ✓ cold.
- Score: inventory item stays 4 (maintenance passed, cold; status and where unprompted).

### 2026-11-08: round Q3, Submodel 3 retest (where stock is + lot; Quesería Valle, lot Q-12)
- Short, both parts in one go: lot Q-12 made 2 Nov 2026, 200 cheeses, best before 2 Feb
  2027; 150 on rack R4 in the Ávila warehouse, 50 on the Segovia shop floor. (a) the lot
  row and the item rows (Apply), (b) "put the product on the lot" (Evaluate).
- Answer: (a) the lot: its name, quantity 200, creation 2026-11-02, expiry 2027-02-02, no
  product ✓ cold (both 11-07 misses fixed); item 1 NON_SERIALIZED cheese 150 in container
  R4, no facility ✓; item 2 NON_SERIALIZED cheese 50 on the Segovia shop floor ✓; but
  neither item points at lot Q-12 ✗ (the link that ties the stock to its batch, which the
  recall walks; right on 11-07). (b) two copies of the product that can drift ✓ cold (the
  11-07 why); "a lot can't say 150 and 50 for two products (cheese and potatoes)" ~ (a lot
  is one batch of one product; the quantities sit on the items); that the recall walks the
  items anyway, so the copy saves nothing, not said.
- Score: where stock is + lot stays 3 (the lot's columns and the why both came back cold,
  but the items lost their lot). Next: the item → lot link cold, with the recall walk.

### 2026-11-08: round Q4, Submodel 4 retest (estimated cost; Carpintería Haya)
- Short, on WhatsApp, both parts in one go: the Haya chair since 1 Jan 2026, wood 40 (from
  Maderas Sil), labour 30, the Burgos workshop's labour 25; a cushion option on any chair,
  fabric 12. (a) the estimate rows (Apply), (b) a cushioned chair made in Burgos: the rows
  that count and the total (Analyze).
- Answer: (a) MATERIALS 40 on the chair ✓; LABOR on the chair written 40 ~ (30: a slip);
  LABOR 25 on the chair (the product, not a feature) scoped to Burgos ✓ cold (the 11-07
  gap); MATERIALS 12 on the cushion feature ✓; all from 2026-01-01 ✓; Maderas Sil left off
  ✓ unprompted. A "component" column naming wood, labour, fabric on every row ~ (again, as
  on 11-07: there's no such column, the type says the kind of cost; a finer child type if
  wood is costed apart). The scope as "the workshop Burgos facility" ~ (an estimate is
  scoped to a geographic boundary or one of our organizations, not a facility; the
  question's "workshop" invited it, so the blame is shared). (b) rows 1, 3 and 4: 40 + 25 +
  12 = 77 ✓ cold, the 25 most specific over the 30 ✓, the total given ✓ (missed twice
  before).
- Score: estimated cost 3 → 4 (both 11-07 gaps fixed cold; the slips noted). Next: none;
  the name column and the facility scope to watch.

### 2026-11-08: round Q5, Submodel 5 gap (one typed table vs one entity per kind; Papelería Cobre)
- Short, both parts in one go: two 0.5 L bottles of Cola Cobre stand in for one 1 L, one
  way only. (a) the product association row (Apply), (b) a table per kind
  (product_substitute with original, substitute, quantity, ...): what each design gives
  and costs (Evaluate).
- Answer: (a) SUBSTITUTE from the 1 L → to the 0.5 L, quantity 2 ✓ cold (the 11-07 arrow
  and quantity both fixed). (b) per kind: readable, "specific readable names" ✓ (the named
  ends, said loosely); its cost: each new kind a new table, and everything built on the
  generic type has to learn it ✓; ours: flexible, new kinds as rows ✓; when to pick it
  (kinds that keep coming) ✓, a good Evaluate call. No shared-columns gain claimed this
  time ✓. Missed again: what ours costs (from/to mean something different per type;
  type-only columns like quantity nullable, checked by queries instead of NOT NULL), and
  the per-kind table's type-only columns being NOT NULL where they apply.
- Score: one typed table vs one entity per kind stays 2 (gains and the per-kind cost
  right, but the generic table's own cost, the row's whole gap, missed a third time). Next:
  ours' cost cold, from/to per type and nullable type-only columns.

### 2026-11-10: round Q2, Submodel 3 retest (where stock is + lot; Conservas Brava, lot T-08)
- Short, live, both parts in one go: lot T-08 made 3 Nov 2026, 500 tins, best before 3 Nov
  2029; 300 in bin B2 in the Vigo warehouse, 200 on the Lugo shop shelves. (a) the lot row
  and the item rows (Apply), (b) the recall walk from the lot (Analyze).
- Answer: (a) the lot: name, creation 2026-11-03, expiry 2029-11-03, quantity 500, no
  product ✓ cold. Item 1 NON_SERIALIZED, 300, container B2 (the container sits in a
  facility, its own table) ✓; item 2 NON_SERIALIZED, 200, facility the Lugo shop ✓; product
  on both ✓. But neither row carries lot T-08 ✗ (the same miss as 11-08). (b) lot → the
  items that link to it → each item's facility, or its container joined to the
  container's facility ✓ cold; the product filter not needed, since the lot already picks
  the items ✓ (a sharp aside). The walk was cued by "starting from the lot".
- Score: where stock is + lot stays 3 (the walk cold and right, but the link left off the
  rows a second time). Next: write the lot on the item rows cold, without a walk to cue it.
- Discussion: the tables with `inventory_item.lot_id` filled in; the FK sits on the many
  side (the item), so the recall searches items by lot_id, and the lot knows nothing of its
  items. The user owned the miss ("I should have included the lot in the item rows").
  Agreed for the next retest: lot_id on the item rows unprompted, plus today's walk and
  the why (batch vs stock), makes it a 4.

### 2026-11-10: round Q3, Submodel 5 gap (one typed table vs one entity per kind; Ferretería Pino)
- Short, live, both parts in one go: drill D1 doesn't work with battery B2; since 1 Nov
  2026 screw pack S10 supersedes S8. (a) the product association rows (Apply), (b) two
  things the one table costs us (Evaluate).
- Answer: (a) "clash" D1 → B2 ~ (the type is INCOMPATIBILITY; own word, concept right; its
  from/to carry no direction, not said), the missing from date flagged as required ✓
  (from_date not null); "successor" S8 → S10 from 2026-11-01 ✓ (OBSOLESCENCE, superseded
  by, arrow and date right). (b) readable columns lost: generic from/to instead of
  meaningful FK names ~ (close to "from/to mean something different per type", but the
  cost to a reader or a query, that the type must be known to read the arrow, not said);
  nullable type-only columns, where a per-kind table holds its own quantity NOT NULL ✓
  cold (missed three times before).
- Score: one typed table vs one entity per kind 2 → 3 (both costs named, the nullable one
  cold at last; from/to said as naming, not as meaning per type). Next: from/to per type
  as a reading cost (incompatibility has no direction, obsolescence old → new).
- Discussion: the user pushed back ("I said it: meaningful FK and column names"); held at
  ~, since that names the per-kind gain, not our cost. Agreed for next time (the user's
  words): explain what our design costs us, not what the other design gains.

### 2026-11-11: round 2026-11-10 Q6, Submodel 2 maintenance (feature + applicability; Muebles Olmo, Olmo 3 sofa)
- Short, both parts in one go: oak legs always; grey, blue or green fabric, one must be
  picked; cushions included unless left out; a €90 footstool also sold on its own.
  (a) the applicability rows (Apply), (b) is the footstool a feature, and why (Understand).
- Answer: (a) oak legs REQUIRED ✓; grey, blue, green SELECTABLE ✓ cold; cushions OPTIONAL
  ✗ (key: STANDARD, in by default and can be left out; OPTIONAL is out unless asked for).
  No dates (not asked for in the short version, fine). (b) a product, not a feature: sold
  and stocked on its own ✓ cold; a COMPLEMENT product association sofa → footstool ✓
  unprompted.
- STANDARD missed a second time in a row: said as "required" on 10-31, as "optional" now.
  The four types are known; which way the default runs isn't held.
- Score: feature + applicability 4 → 3. Next: STANDARD vs OPTIONAL cold (default in, can
  be removed vs default out, can be added).

### 2026-11-11: round 2026-11-11 Q2, Submodel 3 retest (where stock is + lot; Miel Sierra, lot H-03)
- Short, both parts in one go: lot H-03 of rosemary honey made 2026-10-02, 400 jars,
  best before 2028-10-02; 250 on pallet P4 in the Teruel warehouse, 150 on the Zaragoza
  shop's shelf. (a) the rows that record the stock (Apply), (b) 100 jars move from P4 to
  the Zaragoza shelf: which rows change, which don't (Analyze).
- Answer: (a) the lot: H-03, creation 2026-10-02, expiration 2028-10-02, quantity 400, no
  product ✓ cold. Item 1 NON_SERIALIZED, 250, honey, container P4 ✓; item 2
  NON_SERIALIZED, 150, honey, facility the Zaragoza shop ✓; **both on lot H-03 ✓ cold**,
  the link missed 11-07, 11-08 and 11-10, now with no walk to cue it. P4 said to sit in
  "the Zaragoza shelf" facility, not the Teruel warehouse: a misreading, not counted. A
  from date and a null thru date put on both items ("set, but I didn't find it") ✗:
  `inventory_item` has no effectivity. (b) item 1 ended on the move date, a new P4 item
  at 150 and a new Zaragoza item at 100 opened from it, all on H-03 ✓ in substance; the
  lot and item 2 unchanged ✓ (the 400 is the batch, not what's left; the why wasn't
  asked). But the move versions the stock rows instead of updating them ✗: in the book,
  P4's item goes 250 → 150 on hand and Zaragoza's 150 → 250 (or a new item there), same
  rows, same ids.
- Why the dates don't fit (for the discussion): the inventory item is the current stock
  record, and other rows point at it (its variances here; Ch 5's shipment receipts and
  item issuances, whose balance the stored quantity on hand must equal). Ending it and
  opening a new one on each move leaves those pointing at a closed row and splits one
  stock into many ids. The history of moves is those events, not versions of the item.
- Score: where stock is + lot 3 → 4 (the lot on both items cold, the lot left alone by
  the move). Inventory item 4 → 3: a move updates quantity on hand in place, and the item
  carries no dates (retest).
- Discussion (asked to keep it short): a variance on the ended item points at a stale row
  ✓ (the user's words). Where the history lives: not known; the user read "no dates" as
  losing it. Taught: the item holds only the current quantity; the history is the events
  that point at it (receipts in, issuances out, variances for counts), and quantity on
  hand is their balance. A move is an issuance from P4's item and a receipt into
  Zaragoza's (a transfer shipment, Claude's recall of the shipments chapter, unverified).

### 2026-11-11: round 2026-11-11 Q4, Submodel 2 retest (feature + applicability; Bicis Ría, Ría 7)
- Short, both parts in one go: battery always fitted; rear rack on unless you ask to take
  it off; mudguards only if asked; frame M or L, one must be picked. (a) how each applies
  to the bike (Apply), (b) an order for a Ría 7 in M that says nothing else: rack,
  mudguards, and which row tells us (Understand).
- Answer: (a) battery REQUIRED, rear rack STANDARD, mudguards OPTIONAL, frame M and L
  SELECTABLE ✓ all cold; **STANDARD vs OPTIONAL right way round** (missed 10-31 and in
  round 2026-11-10 Q6). (b) the rack leaves on the bike, the mudguards don't ✓; the
  applicability row's type tells us: REQUIRED and STANDARD come without a word on the
  order, OPTIONAL and SELECTABLE only when the order names them ✓ cold.
- Score: feature + applicability 3 → 4. The 11-10 Q6 grading and D23 were earlier the
  same day, in another session; a later session with no hints, so it counts as cold, and
  the next maintenance check confirms it.

### 2026-11-11: round 2026-11-11 Q6, Submodel 2 maintenance (feature interaction; Ópticas Brisa, last 4 on 10-31)
- Short, both parts in one go: on the Brisa frame blue-light coating needs thin lenses,
  tinted can't take blue-light; on every frame polarized needs tinted. (a) the
  interaction rows (Apply), (b) why the first two name the frame and the third doesn't,
  and what goes wrong if the first names no product (Analyze).
- Answer: (a) DEPENDENCY blue-light → thin, one way, scoped to the Brisa ✓; tinted vs
  blue-light, direction doesn't matter, scoped to the Brisa ✓, typed "clashing
  (interoperability)" ~ (INCOMPATIBILITY; "clash" on 10-31 too, and interoperability means
  the opposite, working together); DEPENDENCY polarized → tinted, one way, no product ✓.
  All cold. (b) a product on the row confines the rule to that product, no product means
  every product ✓; with no product the first rule would bind every frame ✓ (the harm, a
  blue-light order on another frame flagged for lacking thin lenses, left implied).
- Score: feature interaction holds 4 (a pass; the type's name slipped a second time, a
  naming slip, not the concept).

### 2026-11-11: round 2026-11-11 Q7, Submodel 4 maintenance (base prices compete; Kayaks Delta, K2, last 4 on 11-01)
- Short, both parts in one go: K2 base prices €800, €760 in Galicia, €740 for CLUB
  customers in Galicia; Rosa (club, Vigo) and Ana (club, Madrid) order today. (a) each
  one's base price (Apply), (b) why Rosa's isn't 800 − 40 − 20 or any sum (Understand).
- Answer: (a) Rosa 740, both conditions match ✓ cold; Ana 800, the base with no
  conditions ✓ cold, worded "not a single condition matches" ~ (her club status does; the
  CLUB row also needs Galicia, so the row doesn't). Asked where −40 and −20 came from
  (the gaps between the three prices; the question's shorthand, fair to ask). (b) "prices
  that compete with each other depending on how specific they are" ✓, a readable
  catalogue with no extra step to compute ✓; stacked, every extra matching row would cut
  the price further ✓ (muddled wording); "we have ruling to determine which one apply a
  reduction", unclear at first, then explained ✓: stacking would need rules stored
  somewhere to say which rows reduce, and which to pick when several boundaries match
  (the order of application nobody stores).
- Score: base prices compete holds 4.

### 2026-11-13: question round, pending (wording in `docs/round-2026-11-13.md`; order in TODO)
- **Q4 key (inventory item; Ferretería Duna, screws 4×40).** (a) Before: one
  inventory_item, NON_SERIALIZED, the screws, facility Calle Mayor, quantity on hand 80, no
  dates. After: the same row, same id, 80 → 50 in place; a new item at Alicante, 30 (none
  there before). (b) Dates make each move end a row and open new ones: one stock splits
  into many ids, and the rows pointing at it (variances; Ch 5's receipts and issuances)
  point at a closed one. The history lives in those events; quantity on hand is their
  balance.
- **Q6 key (PRODUCT + good/service, maintenance; Jardines Musgo).** (a) Products: the
  olive tree (good), the workshop (service), the compost (good, bought in; Abonos Sur a
  supplier_product row). The large pot: a feature of the tree. The van: not a product,
  an asset we use (Ch 6's fixed asset, recall). Delivery is a charge on the order, not the
  van. (b) A product is what we offer for sale, not what we own or bought; the van is
  never sold, so as a product it'd show in the catalogue and in pricing.
- **Q7 key (feature prices add on top, maintenance; Sillas Nogal).** (a) 120 + 25 = 145.
  (b) A feature's price components compete only with that feature's (most specific wins:
  TRADE over any), and the sum of the winners adds on top of the product's base; the base
  and the feature price answer different parts of the price.

### 2026-11-13: round 2026-11-13 Q4, Submodel 3 retest (inventory item; Ferretería Duna, screws 4×40)
- (a) Apply: before, one NON_SERIALIZED item, 80, Calle Mayor; after, the same row at 50
  and a new Alicante row at 30, no dates, no lot invented ✓ cold (the 11-11 versioning fixed).
- (b) Analyze: the history lives in shipments ✓ (and production runs ~, Ch 6's work efforts,
  a plausible receipt source); dated stock rows would state the same fact a second time
  and could disagree with the events ✓. Not named: one stock split into many ids, and
  rows pointing at a closed item.
- Score: inventory item 3 → 4.

### 2026-11-13: round 2026-11-13 Q6, Submodel 1 maintenance (PRODUCT + good/service; Jardines Musgo, last 4 on 11-01)
- (a) Apply: olive tree good, workshop service, compost good ✓; the large pot a feature,
  OPTIONAL, a product only if stocked or sold alone ✓ (reasoned); the van an asset ✓;
  delivery "a work effort" ~ (not asked; a charge on the order, carried by a shipment).
- (b) Analyze: the van would put an item in the catalogue that doesn't belong there ✓;
  "a product is what we offer, not what we own" implied, not said.
- Score: holds 4.

### 2026-11-13: round 2026-11-13 Q7, Submodel 4 maintenance (feature prices add on top; Sillas Nogal, last 4 on 11-01)
- (a) Apply: 120 + 25 = 145 ✓ cold. The €25 "more specific since it mentions a geographic
  boundary" ✗: TRADE is a party type (the 11-01 slip named CLUB "customer").
- (b) Understand: the leather seat's two prices compete only within the feature, most
  specific wins, not with the chair's base ✓.
- Score: feature prices add on top holds 4; the condition kind logged on conditions (3).

### 2026-11-14: question round, pending (wording in `docs/round-2026-11-14.md`; order in TODO)
- **Q5 key (conditions, containment; Bicis Lezo).** (a) Three price components on the Lezo
  bike: BASE 500, no condition (empty = any); BASE 470, based on the geographic boundary
  Gipuzkoa; DISCOUNT 5%, based on the party type SCHOOL (a party type, not a boundary, not
  a customer). (b) Donostia sits inside Gipuzkoa, so the Gipuzkoa row holds (containment
  through the boundary hierarchy, the customer's address in Donostia); 500 and 470 compete,
  the more specific 470 wins; the SCHOOL discount applies on top: 470 × 0.95 = 446.50.
- **Q6 key (category rollup, maintenance; Vinoteca Lía, last 4 on 11-02).** (a) Rollup:
  Wine gift packs → Gifts, Wine gift packs → Red wines (two parents, a network). The box:
  Wine gift packs, primary, from 2026-11-01, open; Christmas from 2026-12-01 thru
  2027-01-07 (exclusive), not primary. (b) Gifts, Red wines and Wines are ancestors,
  reached through the rollup; a row there states the same fact twice, and the two drift
  when the tree changes.

### 2026-11-14: round 2026-11-14 Q5, Submodel 4 retest (conditions; Bicis Lezo)
- Short, both parts in one go. (a) Apply: BASE 500 no condition, BASE 470 geographic
  boundary Gipuzkoa, DISCOUNT 5% party type SCHOOL, all on the Lezo bike ✓ cold (the 11-13
  boundary-for-party-type slip fixed). "What kind of thing it points at" called vague: fair,
  Claude's wording (meant the condition's kind, which the user gave anyway).
- (b) Analyze: 470 − 5% of 470 = 446.50 ✓; the Gipuzkoa base used for a school in Donostia
  (containment) ✓, not said aloud; "one base only, discounts and surcharges stack" ✓. Which
  base wins and why (the more specific) not said.
- Score: conditions 3 → 4.

### 2026-11-14: round 2026-11-14 Q6, Submodel 1 maintenance (category rollup; Vinoteca Lía, last 4 on 11-02)
- Short, both parts in one go. (a) Apply: rollup Red wines → Wine gift packs and Gifts →
  Wine gift packs ✓ (two parents); the box in Wine gift packs from 2026-11-01, primary, open
  ✓; in Christmas from 2026-12-01 thru 2027-01-07 ✓ (exclusive, cold). The Christmas row
  also says "primary, no thru date", word for word from row 1, beside its own thru: a copy
  slip, not counted (the second copied row today, after Q1's dates).
- (b) Understand: Gifts and Wines are parents, a row there would count the box twice ✓.
  "A product must go on the leaves" ~: it may sit on any category; the point is that the
  ancestors are reached through the rollup, so a row there says the same thing twice.
- Score: category rollup holds 4.

### 2026-11-15: question round, pending (wording in `docs/round-2026-11-15.md`; order in TODO)
- **Q5 key (price built from components; Cafeteras Lume, E5).** (a) `price_component`:
  BASE_PRICE 300 for the E5; BASE_PRICE 40 for the frother feature (a feature price adds on
  top); SURCHARGE 25 for the Canary Islands boundary. Rosa (Tenerife, in the Canaries) pays
  300 + 40 + 25 = 365. (b) The agreed price lives on her order: the line's unit price (the
  frother on the line or its own feature line), the surcharge as the line's or order's
  adjustment, a snapshot. The components are rules, the order is the receipt. A product
  column holds one value: it can't vary by feature, place, party type or date, and it
  repeats the base component. Full: 15 Mar order 280 + 40 + 25 = 345 (the old base thru
  2027-03-01); (c) the February order's price holds: the snapshot on the order, not the
  components as of the ship date.

### 2026-11-15: round 2026-11-15 Q5, retest (price built from components; Cafeteras Lume, E5)
- Cold. (a) BASE_PRICE 300 on the E5, the frother a feature with its own 40, the 25 SURCHARGE
  conditioned on a geographic boundary, all one-time ✓; the conditions met, so all three add
  up ✓ (the 365 given away by (b)'s wording, Claude's slip, not graded). (b) the agreed
  price fixed so a later price change doesn't touch the order ✓ (the snapshot); where it
  lives only implied ("the order"), the line's unit price and the surcharge as an
  adjustment not named ~; a product column can't vary by feature, place or date not said ~.
  Neither old slip (on the component, on the product). Stays 3: name the place next time.

### 2026-11-16: question round, pending (wording in `docs/round-2026-11-16.md`; order in TODO)
- **Q5 key (price built from components, retest; Relojes Faro).** (a) `price_component`
  BASE_PRICE 200 for the Classic, from its start, open; DISCOUNT price 20 (an amount) for
  the Classic, from 2027-12-01 thru 2028-01-01 (exclusive). 10 Dec: 200 − 20 = 180; 10 Jan:
  200 (the discount out of force). No price column on the product. (b) `order_item.unit_price`
  on order 820's line 1: 180. In January it still shows 180: the line is the agreed fact, a
  snapshot; the components are the catalogue's rules and move on without touching it. Full:
  a feature price component 30 for engraving; 210 with engraving (or the engraving its own
  line at 30, ordered for line 1, the watch at 180); (c) a component: one dated row, every
  December order gets it, and quotes show it; an adjustment on each order needs keying 31
  days of orders and lets one be missed (an adjustment is for what's agreed on one order).
- **Q5 graded 2026-11-17 (short): price built from components 3 → 4.** (a) BASE 200 for
  the Classic; DISCOUNT 20 from 2027-12-01 thru 2028-01-01 (exclusive) ✓; 180 in December,
  200 in January ✓ cold. (b) order_item, "price" (unit_price) ✓ cold, the 11-15 miss
  fixed; 180 in January, a snapshot agreed on the order date ✓. Then "the rule still
  applies because the order is dated within the discount" ~: the line shows 180 because
  it is stored, not because the components are read again (two sources of truth). Watch
  it in maintenance.

### 2026-11-18: question round, pending (wording in `docs/round-2026-11-18.md`; order in TODO)
- **Q7 key (reorder guideline, maintenance; Farmacias Olmo, last 4 on 11-04).** (a) Row 1:
  SPF 50, chain-wide (scoped to our internal organization, or no scope), from 2026-01-01,
  open, level 30, quantity 100: untouched. Row 2: SPF 50, `facility_id` Cádiz Playa, from
  2027-06-01, open, level 80, quantity 200. (b) Cádiz Playa at 60 ≤ 80 reorders 200, from
  row 2 (most specific wins); Sevilla at 35 > 30 doesn't reorder, from row 1. Full: row 1
  thru 2028-01-01, row 3 chain-wide from 2028-01-01, level 40, quantity 150; on 10 Jan 2028
  Cádiz Playa still reads row 2 (reorders 200), Sevilla reads row 3, 35 ≤ 40, reorders 150;
  (c) the rule is about this shop; scoped to the province, any new pharmacy there would
  fall under it silently.
- **Q7 graded 2026-11-18 (short, maintenance): reorder guideline stays 4.** (a) two rows for
  the SPF 50 good: chain-wide (no scope), level 30, quantity 100, from 2026-01-01, left
  open; the Cádiz Playa facility, level 80, quantity 200, from 2027-06-01 ✓ cold. (b) Cádiz
  Playa at 60 reorders 200, reading its facility row (most specific wins: chain, boundary,
  facility) ✓; Sevilla at 35, above 30, doesn't reorder, reading the chain-wide row ✓, both
  cold. Word check: "limit" is the reorder level.

### 2026-11-21: question round, pending (wording in `docs/round-2026-11-21.md`; order in TODO)
- **Q7 key (estimated cost, maintenance; Velas Luna, last 4 on 11-08).** (a)
  `estimated_product_cost`, all from 2027-01-01, no name column (the type says what the cost
  is): Lavanda MATERIALS 2.00; Lavanda LABOR 1.50, no scope; Lavanda LABOR 1.20, scope the
  organization Velas Luna Sur (not the workshop: the scope is a boundary or one of our
  organizations, never a facility); the gift box feature MATERIALS 0.80 (on the feature, not
  the product). (b) 2.00 + 1.20 (Sur's labour, the most specific, replaces the 1.50) + 0.80
  (the feature adds) = 4.00. Full: (a) Lavanda FREIGHT (or OTHER) 0.30, scope the boundary
  Canary Islands; (c) the box is a feature any candle can carry: costed once on the
  feature, it applies to every product sold with it.

### 2026-11-21: round 2026-11-21 Q7, estimated cost maintenance (Velas Luna; key above)
- Mantra recited first, unprompted: cost on what the customer picks (product or feature),
  split by component type, narrowed by place or organization ✓.
- (a) Lavanda MATERIALS 2, LABOR 1.5, LABOR 1.2 scoped to Velas Luna Sur (the organization,
  not the workshop: 11-08's facility slip fixed) ✓; the gift box MATERIALS 0.8 on the
  feature ✓; no name column ✓. ~ No from dates (2027-01-01 given; `from_date` is required).
  ~ "price" for the cost column: a cost is what it takes us, a price is what we charge.
- (b) Sur's 1.20 replaces the 1.50, the feature adds ✓; the sum written 3 ✗ (0.80 + 1.20 +
  2.00 = 4.00), arithmetic, not the model.
- Row stays 4 (the concept cold; slips on the dates and the sum). Round closed.

### 2026-12-02: question round, pending (wording in `docs/round-2026-12-02.md`; order in TODO)
- **Q7 key (where stock is + lot, maintenance; Vinos Roca, lot R-12; last 4 on 11-11).**
  (a) `lot`: creation date 2027-03-10, quantity 600, expiration 2030-03-10 (no product: the
  items say what it holds). `inventory_item` ×2, both NON_SERIALIZED, the Crianza 2024, lot
  R-12, status GOOD: 400 in **container P7** (no facility), 200 at the **Logroño store
  facility** (no container). P7 is a `container` row located at the Haro facility. (b) The
  pallet already sits in a facility; storing both repeats the place and lets them disagree
  when the pallet moves (the exclusive arc, a check constraint). Full: (c) the P7 row
  400 → 300 and the Logroño row 200 → 300, updated in place; no new rows.

### 2026-12-02: round 2026-12-02 Q7, where stock is + lot maintenance (Vinos Roca; key above)
- Cold. (a) The lot: R-12, created 2027-03-10, expires 2030-03-10, quantity 600, no product ✓.
  Item 1: the Crianza 2024, 400, container P7, lot R-12 ✓. Item 2: 200 given container P7
  **and** the Logroño store facility ✗ (the 200 sit on no pallet; and both at once breaks the
  arc the user explained in (b)), no lot ✗ (the 200 are from R-12). Likely row 1 copied and
  half edited, but the rows are the answer. Kind NON_SERIALIZED and status GOOD left off ~.
  (b) The container already sits in a facility; both could disagree ✓. 4 → 3.
- The user, after grading: row 2 was row 1 copied, the container left in by mistake.
  Accepted as a slip, so no Trap on card 7 (slips get no card). The row still drops to 3:
  practice.md's maintenance rule counts a slip.
- The missing lot on row 2 a slip too, the user said: both errors are copy slips, no
  concept missed. Still 3 under the maintenance rule; expected back at 4 next round.

### 2026-12-03: question round, pending (wording in `docs/round-2026-12-03.md`; order in TODO)
- **Q5 key (where stock is + lot retest after 12-02's copy slips; Quesos Valle, lot Q-31).**
  (a) `lot`: creation date 2027-02-02, quantity 120, expiration 2027-08-02 (no product).
  `inventory_item` ×2, NON_SERIALIZED, the cured cheese, lot Q-31, status GOOD: 80 in
  **container C4** (no facility), 40 at the **Burgos shop facility** (no container). C4 is
  a `container` row located at the Burgos cold store facility. Both on one row ✗; the lot
  missing on either ✗. (b) Only C4's row changes: its facility becomes the shop's back room
  (a facility, maybe inside the shop). The 80 wheels' row points at the crate, not at a
  place, so it follows the crate with no update: storing the place on the stock row too
  would have to change in step, or disagree. Full: (c) the counter row 40 → 10, updated in
  place (the sale itself is a shipment or an issuance, later chapters).
- **Q6 key (feature + applicability, maintenance; Patinetes Volt, Volt 3; last 4 on
  11-11).** (a) `product_feature_applicability`, all from 2027-01-01, open: motor
  **REQUIRED**, bell **STANDARD**, phone holder **OPTIONAL**, black **SELECTABLE**, white
  **SELECTABLE** (two rows, both colour features of one type). (b) Close the phone holder's
  OPTIONAL row thru **2028-01-01** (exclusive) and add a STANDARD row from 2028-01-01. Not an
  edit: applicability is dated, and orders and quotes from 2027 must still read it as
  optional; editing rewrites history. Full: (c) motor, bell and black ship; no phone holder:
  the applicability type says what comes when the order says nothing (STANDARD in, OPTIONAL
  out, REQUIRED always).

### 2026-12-03: round 2026-12-03 Q5, where stock is + lot retest (Quesos Valle; key above)
- Cold. (a) Lot Q-31: created 2027-02-02, expires 2027-08-02, 120 ✓. Items: 80, lot Q-31,
  container C4, facility null ✓; 40, lot Q-31, the Burgos shop counter as a facility (a
  room), container null ✓. The 12-02 copy slips gone. Kind NON_SERIALIZED and status GOOD
  left off ~ (as on 12-02). (b) Only C4's facility link changes ✓; a stock row points at
  the crate or a place, not both, since the crate has its own facility and the two could
  disagree ✓. 3 → 4.

### 2026-12-03: round 2026-12-03 Q6, feature + applicability maintenance (Patinetes Volt; key above)
- Cold. (a) Motor REQUIRED, bell STANDARD, phone holder OPTIONAL, black and white
  SELECTABLE as two rows, all from 2027-01-01 ✓. (b) Folded into (a): the OPTIONAL row thru
  2028-01-01 (exclusive) and a STANDARD row from 2028-01-01 ✓. Why not edit: orders taken in
  2027 were made on the holder being optional, and that the rule changed is a business fact
  worth keeping ✓. Holds 4.

### 2026-12-07: question round, pending (wording in `docs/round-2026-12-07.md`; order in TODO)
- **Q6 key (feature interaction, maintenance, at 4, last 2026-11-11; Bicis Ribera).** (a)
  Three `product_feature_interaction` rows: `DEPENDENCY`, feature 750 Wh battery, factor
  reinforced frame, product Ribera E2 (read: choosing the battery needs the frame; reversed
  ✗). `INCOMPATIBILITY`, 750 Wh battery and child seat, product E2, **one row**, either
  order (two mirrored rows ~). `DEPENDENCY`, dynamo light → hub dynamo, **product null**.
  The type name matters for the two values here (INCOMPATIBILITY said as "clash" twice
  before: name it). (b) Rows, not code: the rule is a business fact that changes (a new
  battery, a new seat) without a release; every screen, import and check reads the same
  rows; a data-quality query can test past orders against them. The dynamo row has no
  product: the rule holds for every product; the E2 rows are scoped to the E2. Full: (c)
  applicability says whether a feature is offered on a product (STANDARD, OPTIONAL,
  REQUIRED, SELECTABLE…), alone; "can't go with the battery" is a rule between two
  features, so it's an interaction, and "not available" would remove the seat from every
  E2, battery or not (layers mixed).
- **Q7 key (base prices compete, maintenance, at 4, last 2026-11-11; Patines Sur).** (a)
  Escuela Bahía (Cádiz, 12 pairs): **€100** (the row with both conditions). Lucía (Sevilla,
  1 pair): **€110**. Escuela Norte (Bilbao, 15 pairs): **€105**. (b) Four BASE_PRICE
  components match Bahía's order; base prices **compete** and the **most specific** (the
  most conditions met) wins, so one is chosen, not added (discounts and surcharges add on
  top, a base price doesn't). Why: each base price is a full price for a context, so
  summing them prices one pair at €435; empty conditions = any, so "anyone" matches
  everyone and only wins when nothing narrower does. A tie between equally specific rows is
  a data problem (not in this scenario). Full: (c) 12 × (100 + 8) = **€1,296**: the feature
  price adds on top of the chosen base.

### 2026-12-07: round 2026-12-07 Q6, feature interaction maintenance (Bicis Ribera; key above)
- (a) DEPENDENCY 750 Wh battery → reinforced frame on the E2, direction noted ✓; battery
  vs child seat on the E2, either order ✓, typed "clashing" (INCOMPATIBILITY, third time);
  DEPENDENCY dynamo light → hub dynamo, product null ✓.
- (b) Rows: no programmer, a screen updates them, faster; likened to identification codes
  as rows ✓. "The rules carry effectivity dates" ✗: product_feature_interaction has none.
  Null product = every product, scoped only when needed ✓.
- Names: asked (practice.md), the user: they count, but card 6 taught "needing or
  clashing", so the slip is the card’s; hold 4 this time. Card 6 now names DEPENDENCY and
  INCOMPATIBILITY; practice.md lists the two as graded. Holds 4.

### 2026-12-07: round 2026-12-07 Q7, base prices maintenance (Patines Sur; key above)
- (a) Bahía 100, Lucía 110, Norte 105 ✓ cold (asked where Andalucía is first: geography,
  given). (b) The most specific base wins, only one picked ✓; the why (each base is a full
  price for its context, so a sum is meaningless) unsaid ~. Holds 4.

### 2026-12-07b: question round, pending (wording in `docs/round-2026-12-07b.md`; order in TODO)
- **Q1 key (product-to-product link and direction per type, at 3; Pinturas Alba).** (a)
  Three `product_association` rows, every one with **from_date 2027-06-01** (the date
  missed three times in October; a row without it ✗), thru null. OBSOLESCENCE: from
  **Mate 15 L** → to **Mate Plus 15 L** (old → new). SUBSTITUTE: from **Mate Plus 15 L**
  (the one wanted) → to **Mate Plus 7.5 L**, **quantity 2** (on `quantity`, not
  `quantity_used`, which is COMPONENT's). INCOMPATIBILITY: **one** row, Base X and Mate
  Plus 15 L either way round. Features or columns on product instead of rows ✗. Type
  names: not on practice.md's graded list (card 9 names them since 12-07); grade the shape,
  and ask the user whether these names count. (b) A substitute is one-way: the row reads
  "asked for *from*, offer *quantity* of *to*", and the shop may not offer it the other
  way; an incompatibility is symmetric, so one row, and the check reads both columns.
  Reversed, a request for Mate Plus 7.5 L would be offered two 15 L tins (30 L for 7.5),
  and the real substitution disappears. A circular "that's what it means" ~ (the 10-20
  miss). Full: (c) on 15 May none of the three rows is in force yet (from 1 Jun): Mate
  15 L is sold as usual, no successor shown.
- **Q6 key (inventory item, maintenance at 4; Electro Delta).** (a) Kettles: the Valencia
  row **updated** 25 → **20** in place; a **new** Castellón row, 5, NON_SERIALIZED, GOOD,
  product Hervi 2. TVs: **three rows**, one per serial, SERIALIZED, no quantity (or 1);
  L-102's status updated to DEFECTIVE (any damaged status from the list); the other two
  untouched. Ending the Valencia row and opening new ones ✗ (the 11-11 miss); one TV row
  with quantity 3 ✗. (b) The item is the current stock record; its history lives in the
  movements that point at it (the shipment or issuance for the 5, a variance for a count
  fix); dated item rows would state the fact twice and could disagree, and every receipt
  or issuance would need repointing. Full: (c) the container V3 on the TV rows and **no**
  facility (the arc: the container knows its facility).
- **Q7 key (product good/service, maintenance at 4; Cerrajería Llave).** (a) 1 padlock: a
  product, a **good** (bought in and stocked still counts; the maker or supplier on
  supplier_product). 2 call-out: a product, a **service**. 3 machine: **not a product**,
  something we own and use, not something we offer. 4 brass finish: a **feature** of the
  padlock (OPTIONAL; a product only if sold alone). Hedging on 3 ✗ (the 10-31 miss).
  (b) The product table holds what we **offer for sale**, not what we own; the machine
  would show in the catalogue, priced and orderable. "We don't sell it" said plainly
  passes. Full: (c) key cutting is a service product, priced per key (a base price
  component, €4, per each), or the key a good plus the cutting a service; not a feature.

### 2026-12-08: round 2026-12-07b Q7, product good/service, maintenance (Cerrajería Llave; key above)
- (a) 1 padlock a good, bought in and counted ✓ cold. 2 call-out: "I don't understand"; the
  word "call-out" explained (we go and open the door, for a fee), not the concept (the
  blame mine: the wording), then a service ✓; its why "it is billed" thin, since goods are
  billed too (offered for sale, nothing stocked) ~. 3 machine an asset, not something we
  sell ✓ flatly, no hedge (the 10-31 miss stays fixed). 4 brass finish a feature, not
  sold separately ✓.
- (b) "We don't sell it" ✓ (passes). Around it, two wrong tests: "something we build,
  count" (we count the machines too, and a service is a product with nothing to count) ~.
- Holds 4. The test is *offered for sale*; counting is the good-vs-service split, not the
  product test.

### 2026-12-08: round 2026-12-07b Q6, inventory item, maintenance (Electro Delta; key above)
- (a) Kettles: one Valencia row, quantity **25**, NON_SERIALIZED, GOOD. The move of 5 to
  Castellón missing: no update 25 → 20 and no new Castellón row ✗ (the 11-13 skill, done
  cold then). TVs: three rows, one per serial, quantity null, SERIALIZED ✓; the damage put
  on **L-103**, not L-102 ✗ (a misread); status updated in place, "no new row" ✓.
- (b) Other entities point at the item row, so a new dated row would leave those links
  stale ✓ (the repointing half). Not said: the history already lives in the movements (the
  shipment for the 5, a variance for a count fix), so dated rows would state it twice and
  could disagree ~.
- 4 → 3: update in place and one row per serial hold; a whole event skipped, the why half.

### 2026-12-07: round 2026-12-07b Q1, product-to-product link and direction per type (Pinturas Alba; key above)
- (a) OBSOLESCENCE from Mate 15 L → Mate Plus 15 L, SUBSTITUTE from Mate Plus 15 L → Mate
  Plus 7.5 L quantity 2, INCOMPATIBILITY one row Base X with Mate Plus 15 L, every row from
  2027-06-01 ✓ cold. The from date, missed three times in October, on every row unprompted.
  Type names all right (whether they count still to settle with the user).
- (b) The substitute's quantity only reads one way; reversed, a 500 ml request gets two 1 L
  (2 L) ✓ concrete; incompatibility symmetric, one row ✓. Not said apart: the direction is
  the business rule itself, even with no quantity ("not the other way round"; a premium
  tin may stand in for a cheap one, not the reverse) ~. Loose wording: "both come
  together regardless of the quantity" for "symmetric, and no quantity".
- Both rows 3 → 4.


### 2026-12-08: question round, pending (wording in `docs/round-2026-12-08.md`; order in TODO)
- **Q2 key (inventory item, the move; Vivero Lirio, Terra 20 L compost).** (a) The
  Zaragoza row (NON_SERIALIZED, GOOD, facility Zaragoza) **updated in place** 60 → **41**;
  a **new** row: Terra 20 L, NON_SERIALIZED, **DEFECTIVE** (or SLIGHTLY_DAMAGED; a
  status row, any sensible name), quantity **4**, Zaragoza; a **new** row: GOOD, **15**,
  facility Huesca. No from/thru dates on any row. Leaving Zaragoza at 60 or 45, or no
  Huesca row ✗ (the 12-07b miss); ending the old row and opening new ones ✗ (the 11-11
  miss). (b) A row holds one status: the status is a column on the stock row, so a
  quantity in two states is two rows; a count of torn ones on the row would be a second
  fact the status table can't type. Full: (c) the movements: Ch 5's shipment items or
  issuances (an internal transfer), and the variance for the torn bags (Ch 3's
  `inventory_item_variance`, with a reason); the stock row is the current state only.
- **Q6 key (feature prices add on top; Colchones Vela, Duo 150, maintenance).** (a) Four
  `price_component` rows, BASE_PRICE for the product, each with a from date: Duo 150
  **400** (no condition); Duo 150 **360**, party type HOTEL (a classification; a role or
  "customer" as the condition ✗ as in 11-01); topper feature **90**; topper feature **70**,
  party type HOTEL. Hotel: 360 + 70 = **430**; private: 400 + 90 = **490**. (b) Components
  compete only within what they price: the base prices compete among themselves (most
  specific wins), the feature's prices among themselves, then the feature's winner is
  **added** on top of the base's winner. Full: (c) one combined row duplicates both facts;
  a change to the topper's hotel price must be found and edited in every combination row,
  and the base's own changes too; the components are the facts, the total is computed.

### 2026-12-08: round 2026-12-08 Q2, inventory item, the move (Vivero Lirio; key above)
- Answer: before, Terra 20 L, 60, Zaragoza, container null, GOOD, NON_SERIALIZED. After:
  Zaragoza 41 GOOD; Huesca 15 GOOD; Zaragoza 4 "damaged (not available for sale)"; all
  NON_SERIALIZED, container null, no dates. (b) One status column: a row describes one set
  of products alike; a different status, place or product needs its own row ("a row can
  describe two statuses" read as can't, a slip).
- Grade: the move ✓ cold (12-07b skipped it), three rows right, no dates, the arc ✓,
  status per row ✓, (b) ✓. ~: before/after lists don't say the 41 row is the old one
  updated (the shape implies it). **3 → 4.**

### 2026-12-08: round 2026-12-08 Q6, feature prices add on top, maintenance (Colchones Vela; key above)
- Answer: price components (dates carried, not given): Duo 150, base, 400, party type
  null; Duo 150, base, 360, HOTEL; feature topper, base, 90, null; feature topper, base,
  70, HOTEL. The feature linked to the product through feature applicability, OPTIONAL.
  (b) Product and feature are separate things priced separately: a rule through the
  applicability, a fact on the order through an item pointing at the item.
- Grade: the rows ✓ cold, HOTEL as the condition ✓, the neighbourhood ✓ unasked. ✗: no
  totals (430 for a hotel, 490 private) and "added on top" never said: the half of the
  question that shows the row's concept skipped (like 12-07b's kettle move). **4 → 3.**

### 2026-12-08b: question round, pending (wording in `docs/round-2026-12-08b.md`; order in TODO)
- **Q4 key (category classification; Menaje Kaito, Wok 30).** (a) Two
  `product_category_classification` rows: Wok 30 → "Asian cooking", from a date, thru
  null, **primary true**; Wok 30 → "Christmas gifts", from 2026-11-01, thru
  **2027-01-07** (exclusive), primary false. A category column on the product ✗; the
  seasonal row without its thru ✗. (b) "Main" is a fact about the product **in a
  category**, so it lives on the link; on the product it couldn't say which category, and
  one product per category would need it per row anyway. Full: (c) the wok counted twice
  in December, once per category; count on the primary row only, or per category on
  purpose.
- **Q5 key (a kit priced as its own product; Tés Monte starter kit).** (a) Kit a product
  (good). Two `product_association` rows, type **COMPONENT**, from the kit to each part,
  from 2027-03-01: kit → teapot, quantity used **1**; kit → tin, quantity used **2**.
  Prices: `price_component` BASE_PRICE teapot 25, tin 8 (already there), kit **36**, from
  2027-03-01. **No price on the association rows** ✓ required. (b) The kit is a product
  sold at its own price; the parts' prices are what each sells for alone, and may change
  or be conditional; a derived 41 isn't the price, and storing both would be one fact
  twice. Full: (c) computed on the fly: the parts' current prices × quantities (25 + 2×8
  = 41) minus 36 = €5; nothing stored.
### 2026-12-08: round 2026-12-08b Q4, category classification, short (Menaje Kaito; key above)
- (a) Two classification rows ✓, Wok 30 → Asian cooking primary true, → Christmas gifts
  primary false ✓: the mark on the link, cold. The main row "should have dates", none
  written ~. The seasonal thru written 6 Jan 2027 as given ✗: inclusive, store
  **2027-01-07** (exclusive); the same slip as today's first round (quote thru). Table
  named "product classification" ~ (`product_category_classification`).
- (b) "A product can belong to many categories" ✓, the root. Then a detour: on the product,
  we'd drop the link and queries would have to read both ~. Not said plainly: "main" is a
  fact about the product *in a category*; a flag on the product can't say which one.
- Follow-up: the user meant the product-side option as a FK (`primary_category_id`), not a flag, so (b) made more sense than read: a real alternative. Its cost: two places say the same thing (the FK can name a category the product isn't linked to: a data-quality query), and no dates, so the main category has no history. My feedback first assumed a flag (blame mine).
- Category classification **stays 3** (primary ✓; the exclusive thru missed again).

### 2026-12-08: round 2026-12-08b Q5, a kit priced as its own product, short (Tés Monte; key above)
- (a) Two COMPONENT associations from the kit: → teapot qty 1, → tin qty 2, from
  2027-03-01, thru null ✓ (dates added mid-answer). The kit's price "a separate price
  component row", 36, not written out ~; nothing put on the association ✓ by implication.
  The parts' sum given as 25 + 8 ✗ (2 tins: 25 + 2×8 = 41).
- (b) ✗ "The kit carries more than its parts (labour, packaging), hence 36": the numbers
  say the opposite, the kit is €5 cheaper (a bundle price). Not said: the kit is a product
  sold at its own price, a business decision; the parts' prices are what each sells for
  alone and can change; a derived price isn't the price, and storing both is one fact twice.
- A kit priced as its own product **stays 3** (rows ✓; the reason missed).


### 2026-12-09: question round, pending (wording in `docs/round-2026-12-09.md`; order in TODO)
- **Q3 key (feature prices add on top; Ópticas Lince, Aura; retest from 3).** (a) Four
  `price_component` rows, BASE_PRICE, each with a from date: Aura **120** (no condition);
  Aura **100**, party type STUDENT (a classification; a role or "customer" ✗); the
  anti-glare feature **40**; the feature **30**, party type STUDENT. (b) Student: 100 +
  30 = **130**; non-student: 120 + 40 = **160**. How: the base prices compete among
  themselves (the student's most specific wins), the feature's among themselves, then the
  feature's winner is **added** on top of the base's winner. The totals not computed, or
  "added" not said ✗ (the 12-08 miss). Full: (c) the combined row repeats both facts; a
  change to the coating's student price must be found in every combination row; the
  components are the facts, the total is computed.
- **Q7 key (category rollup; Jardinería Olmo, Tijera Pro 20; maintenance).** (a)
  `product_category_rollup`: Tools → Hand tools; Hand tools → Pruning shears; Gifts →
  Gardener gifts; Gardener gifts → **Pruning shears** (two parents: a network, not a
  tree). One `product_category_classification`: Tijera Pro 20 → **Pruning shears** only,
  from a date, primary. (b) The ancestors come through the rollup: a report under Hand
  tools, Tools, Gardener gifts or Gifts already reaches it; a row on a parent too would
  count it twice there and duplicate a fact the rollup already holds. Full: (c) yes,
  through Gardener gifts up to Gifts; once, since one path leads there (a walk that can
  meet a category by two paths must count distinct products).

### 2026-12-09: round 2026-12-09 Q3, feature prices, short (Ópticas Lince; key above)
- (a) Four base price rows, one-time: Aura 120 and 100 for students, coating 40 and 30 for
  students, students as a party type ✓ cold. (From dates first marked ~,
  Claude's mistake: the scenario gave none.)
- (b) 160 and 130, computed ✓; the most specific base wins within the product and within the
  feature, then the winners add up ✓ cold: the 12-08 miss (totals and the add) fixed.
- Feature prices **3 → 4**.

### 2026-12-09: round 2026-12-09 Q7, category rollup, short (Jardinería Olmo; maintenance)
- (a) The four rollup rows, pruning shears under both hand tools and gardener gifts, and the
  Tijera Pro 20 on pruning shears only, primary ✓ cold. No dates given, as the user pointed
  out.
- (b) A second row on a parent makes a report count it twice ✓. "A leaf" ~: the rule is the
  most specific category that fits, leaf or not; the parents reached through the rollup
  left implied.
- Category rollup **holds 4**.

### 2026-12-10: question round, pending (wording in `docs/round-2026-12-10.md`; order in TODO)
- **Q4 key (unit of measure + conversion; Semillas Vega; from 3).** (a) Keep only 1 KG =
  1,000 G: true for every product. The two sachet rows contradict each other, because the
  seeds in a sachet are a fact of the **product**, and a conversion is per unit pair. Instead:
  each seed product's unit is SACHET (or EACH), plus a DIMENSION `product_feature` each,
  50 and 20, its unit SEED, with a `product_feature_applicability` row tying it to its
  product (REQUIRED; STANDARD ~). The 50 on the product itself, or a unit per pack size
  (SACHET_50), ✗. Grass seed's unit is KG (unasked). (b) 30 × 50 + 40 × 20 = **2,300**:
  units sold × the dimension's number, then add. Full: (c) "1 sachet" would have two answers
  and the row names no product to choose by.
- **Q5 key (components level by level; Luces Nube; from 3).** (a) Five COMPONENT rows, whole →
  part, `quantity_used`: lamp → base 1, **build**; lamp → arm 2, **build**; arm → tube 3,
  **build**; set → lamp 1, **package**; set → bulb 2, **package**. Decided by the **child's
  `good_kind`**: base and tube raw material, arm subassembly → build; lamp and bulb finished
  good → package. Not the parent, not whether it's bought in (the bulb is bought and
  finished; the 10-30 slip), not the association type. No from dates given, so don't count
  them. (b) 10 × 1 × 2 × 3 = **60**: multiply down the levels (adding them ✗, the 10-19
  slip). Full: (c) the kind is the good's role in making, not its source; sold as it comes,
  so finished.
- **Q7 key (price conditions; Cafés Brezo; maintenance).** (a) Three `price_component` rows on
  the bag: BASE_PRICE **20**, no conditions; BASE_PRICE **18**, party type RESTAURANT;
  DISCOUNT **€1**, geographic boundary Asturias **and** quantity break from 10, from
  2027-11-01 thru **2028-01-01** (exclusive). Both conditions on the one row; a role or
  "customer" for the party type ✗. The bases' from dates weren't given, so don't count them.
  (b) Restaurant: 18 wins as the more specific base, the discount matches → **17**. Office:
  the 20 base only (8 bags miss the break) → **20**. Gijón matches through containment in
  Asturias. Full: (c) an empty condition means any, so every order of 10 or more, anywhere,
  gets €1 off.

### 2026-12-10: round 2026-12-10 Q4, unit of measure + conversion, short (Semillas Vega; key above)
- (a) Keeps only the kilo row ✓; the two sachets aren't comparable and each new packaged
  product would need its own sachet unit ✓ (the unit explosion, cold). The replacement ✗: a
  tomato sachet and a sunflower sachet "of 100", with each product a fraction of it. That
  is still a unit per product (the PACK_250 trap on card 6), and nobody sells sachets of
  100. The DIMENSION feature (50 and 20 SEED) and its applicability not reached.
- (b) Not answered ✗ (2,300).
- Unit of measure + conversion **3 → 2**.

### 2026-12-10: round 2026-12-10 Q5, components level by level, short (Luces Nube; key above)
- (a) Five COMPONENT rows, whole → part, each with its quantity used, three build and two
  package ✓ cold. What decides: the kind of the part (raw, subassembly, finished), read from
  whether it's sold on its own ✓ cold; the bought-in bulb a package line ✓ (the 10-30 slip
  gone). "Or counted" as a second test ~ (raw materials are counted too).
- (b) 10 sets = 10 lamps = 20 arms = 60 tubes ✓ cold (the 10-19 slip, adding, gone).
- Components level by level **3 → 4**.

### 2026-12-10: round 2026-12-10 Q7, price conditions, short (Cafés Brezo; maintenance)
- (a) Two bases, 18 for the restaurant party type, and one discount row carrying both
  Asturias and the quantity break, thru 2028-01-01 (exclusive) ✓ cold.
- (b) Restaurant 17 (18 and the discount), office 20 (the plain base only) ✓ cold. Why 18
  beats 20 and Gijón matching through Asturias left implied ~.
- Price conditions **holds 4**.

### 2026-12-10: round 2026-12-10b Q4, category classification, short (Papelería Sur; key above)
- (a) Two classification rows, the primary on Bags, the seasonal thru 2027-10-01 (exclusive)
  ✓ cold: the 12-08b slip fixed (also effectivity's, today's Q6 miss).
- (b) A flag on the product says "main", but not in which category; it means something only
  on the link ✓ cold.
- Category classification **3 → 4**.

### 2026-12-10: round 2026-12-10b Q5, market interest, short (Equipos Duna; key in docs/keys)
- (a) RESTAURANT → Cold rooms, from 2026-01-01, thru null ✓ cold.
- (b) The purchase changes nothing: two separate facts ✓ cold (written "no, it does", read as
  doesn't, from the reason). Row to names: "by the party type" only; the hop through the
  current `party_classification` rows not named ✗.
- Market interest **stays 3**.

### 2026-12-10: round 2026-12-10b Q6, variance, short (Mercería Arco; key in docs/keys)
- Q5 follow-up (discussion, no score): party_classification named when asked for the table;
  the current-rows test still left out.
- (a) A variance row for each stock row, quantities 36 and 25: the count, not the gap ✗
  (the 10-15 slip again); a red row, stolen, with nothing missing ✗. Stock row updated ✓.
- (b) The stock row read, the variance only the why ✓ cold; 36 not said outright ~. Receipts
  and issuances named as the rest of the history ✓ (they explain the number, not needed to read it).
- Variance **3 → 2**.

### 2026-12-10: round 2026-12-10b Q7, a kit's own price, short (Jabones Lino; key in docs/keys)
- Q6 follow-up (discussion, no score): −4 for blue once asked; red not answered.
- (a) Three base rows, the box 18 on its own product ✓ cold. The soap's 7 row belongs to (b),
  harmless; "jan26" for jan27 a slip.
- (b) The soap's 6 closed thru 2027-09-01 (exclusive) and a 7 row from that day; brush and box
  unchanged ✓. The box is the product, the ingredients are priced apart ✓ cold.
- A kit priced as its own product **3 → 4**.

### 2026-12-11: round Q4, identification codes as rows, short (Droguería Nube; key in docs/keys/round-2026-12-11.md)
- (a) The EAN row, typed and on its product ✓ cold (the 12-09b miss fixed). The stock code
  SH-20 skipped ~: a slip, since both rows were written cold on 12-09b.
- (b) The pattern on the identification type, one per type, compared with each code by a
  data-quality query ✓ cold. The ISBN type row implied, not written.
- Identification codes as rows **3 → 4**.

### 2026-12-11: round Q5, unit of measure + conversion, short (Especias Zafra; key in docs/keys/round-2026-12-11.md)
- (a) The unit on each product (jar, bag), a dimension feature for what's inside (50 grams, 1
  kg), each applied to its product ✓ cold: the 12-10 miss fixed, no unit per pack.
- (b) 40 × 50 g converted by 1/1000, plus 3 × 1 kg ✓ cold; the total (5 kg) not said ~ (slip).
  "per jar" in the description ties a feature other products could share (a nit).
- Unit of measure + conversion **2 → 4**.

### 2026-12-11: round Q6, variance, short (Tornillos Duero; key in docs/keys/round-2026-12-11.md)
- (a) Locks −3 (broken), handles +2 (typing), dated, no row for the hinges ✓ cold: the gap,
  signed, not the count (the 12-10b miss fixed). The locks' variance "linked to the hinges
  row" (slip). The stock rows not updated ✗: still 60 and 30.
- (b) The before read straight off the untouched stock rows: consistent with (a), but that's
  the October convention (leave qoh, add the variances on read), not ours; on 12-10b the stock
  row was updated and read alone, right. Ours: 57 − (−3) = 60, 32 − 2 = 30.
- Variance **2 → 3**.

### 2026-12-11: round Q7, one typed table and type-only columns, short (Barcos Nerea; key in docs/keys/round-2026-12-11.md)
- (a) COMPONENT Alba set → ropes, quantity_used 4; SUBSTITUTE 20 m chain → 10 m chain in the
  quantity column; both dated, the right way round ✓ cold. The substitute's quantity 1 ✗: two
  chains stand in for one, so 2.
- (b) The question asked what gas → solar says under each type; not answered ✗ (OBSOLESCENCE:
  solar replaces gas; INCOMPATIBILITY: they don't go together, and the direction means
  nothing). The nulls of the type-only columns for the other types ✓; "a single subtype table
  for those two" ~ (unclear which two).
- One typed table **stays 3**; type-only attributes on the link **stays 3**.

### 2026-12-13: round 2026-12-12 Q5, market interest, short (Viveros Acebo; key in docs/keys/round-2026-12-12.md)
- (a) A party_type (landscapers) and a product_category (fruit tree) as set-up rows; the market_interest row, fruit tree → landscapers, from 2027-02-01, thru 2027-06-01 ✓ cold (exclusive thru).
- (b) market_interest → party_type → party_classification → party, and a view to give persons and organizations one name column (party_display_name) ✓ cold, party_classification named (the 12-10b slip fixed). The classification rows not filtered to those current on 10 Mar (from ≤ d, thru null or > d) ✗: a landscaper who stopped being one in 2026 would get the mailing.
- Market interest **stays 3** (the as-of filter). Effectivity 3 → 4 (Ch 2 tracker).

### 2026-12-13: round 2026-12-12 Q6, variance, short (Mermeladas Tilo; key in docs/keys/round-2026-12-12.md)
- (a) Two inventory_item_variance rows on the fig jam stock row, 2027-02-28: −3 broken, −1 lost with no explanation ✓; the stock row's quantity on hand updated 50 → 46 ✓ cold (the 12-11 slip fixed). Facility left as "not mentioned" though the scenario named the main store (~; the check needs a facility or a container).
- (b) Before = the stock row with the variances backed out, 46 + 1 + 3 = 50 ✓ cold. "The variance rows pointing at the row" takes all of them, not only that count's (~), and movements after the count unsaid (fine at short level).
- Variance **3 → 4**.

### 2026-12-13: round 2026-12-12 Q7, one typed table + type-only columns, short (Ciclos Arga; key in docs/keys/round-2026-12-12.md)
- (a) One Candado Z is a component of the Kit Urbano ✓; Luz L2 succeeds Luz L1 from 1 Mar 2027 ✓; two Cámara 28" Fina substitute one Cámara 28" ✓ (the 12-11 quantity retest); Portabultos P and Sillín Carbono S incompatible, either way round ✓; all cold.
- (b) Readability: a row means something only through its type; the schema doesn't enforce it, data-quality queries catch a column used on the wrong type ✓ cold.
- One typed table **3 → 4**; type-only attributes **3 → 4**.

### 2026-12-15: round Q4, market interest, short, cold (Azulejos Darro; key in docs/keys/round-2026-12-15.md)
- (a) Nerva out, Olmeda in on its first day ✓; Quirós, starting three weeks later, let in ✗. (b) The path and both tables filtered ✓, but "current" meant "not expired": from_date never tested ✗. Taught: started, and not ended. Market interest **stays 3**.
