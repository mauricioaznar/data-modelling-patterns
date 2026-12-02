# Vol 1, Chapter 4 — Exercises

Do these after the chapter's last figure is implemented. Each exercise is small. Answers and
the gaps log go in `EXERCISES-log.md` (or the chapter's SQL files) and get reviewed; no
answers are provided up front. Process: `docs/practice.md`.

**Flow, per submodel (about 3 hours each):** exam (about 6 questions, one at a time, climbing
Bloom's levels) → reinforce each gap with a fresh question → practice scenario → doc entry.
The sections below are a menu of formats, not a list to complete. A submodel is done when
every row scores 3+ and its scenario holds up.

**Submodels:**
1. **Orders, items and order parties** (Figs 4.1–4.5). ~3 h
2. **Order adjustments** (Fig 4.6). ~3 h
3. **Order status, terms and item associations** (Figs 4.7–4.8). ~3 h
4. **Requirements** (Fig 4.9). ~3 h
5. **Requests and quotes** (Figs 4.10–4.11). ~3 h
6. **Agreements** (Figs 4.12–4.13). ~3 h
7. **Agreement terms and pricing** (Figs 4.14–4.16). ~3 h

Fig 4.17, the overall order model, is the architecture figure: no practice of its own, it
gets the architecture card.

## Progress

### Comprehension (0–4 scale)
Built when the last figure is done: one row per concept (a pattern or a small group of tables),
covering every figure, listing the `schema.sql` tables it covers (every table belongs to
some row). "Understood" means: what it's **for**, how it **relates** to its neighbours, and
**spotting a wrong implementation**. No attribute-level detail.
0 untested · 1 recognises · 2 explains with help · 3 explains unprompted · 4 applies cold.
Below 3 = gap: reinforce in a loop until the evidence reaches 3, the neighbourhood question
(which entities it connects to, and what each connection means) is answered, and we agree
it's understood.

| Concept | Fig | Tables | Level | Evidence |
|---|---|---|---|---|
| **Submodel 1: orders, items and order parties** (practice started early, 2026-10-23, the user's call: points 1–9 settled, refactor pending, so explanations use the agreed design, not the old columns) | | | | |
| One order for both directions (supertype/subtype, the order kind) | 4.1–4.2 | `order`, `sales_order`, `purchase_order` | 3 | Q1: the kind named, on the right table; Q4: two order tables judged by repeated columns only, the doubled child tables missed; 2026-10-24 R4: the doubled children (parties, mechanisms) and the trade-off (readability, a true FK) unprompted, the line and its children not named; Lena reinforce (2026-10-24, logged locally, merged 10-29): the kind not stated |
| The line: product, feature or neither, the agreed price as a snapshot, ordered for | 4.2 | `order_item`, `sales_order_item`, `purchase_order_item` | 4 | 2026-11-22 round Q7, short (Pastelería Miel, order 940, maintenance): cakes 3 at 25, the glaze feature and the "Feliz 30" description line both ordered for line 1, all cold with no column list ✓; (b) not in the catalogue, add it if it recurs ✓ (holds 4). 2026-11-08 round Q2, short (Floristería Lis, order 610): the ribbon as a description line ordered for the bouquets, cold with no column list, and why it is neither (not in the catalogue) ✓ (3 → 4); slips: the bouquet at 20 for 25, the ribbon ×1 for ×20. 2026-11-07 round Q6, short (Informática Lince, order 530: two laptops, the upgrade on both, a one-off engraving on both): product, feature and neither lines, quantities, prices ✓ cold (the upgrade's "32" a slip), both child lines ordered for line 1 ✓, but the question listed "ordered for" and the user would have missed it unaided, owned up: 4 → 3; retest ordered for cold, no column list. 2026-10-30 round Q5 (Taller Pino, order 63): the 2 + 1 chair split, the walnut feature line ordered for its line, the fix as a description line with its €25, prices on every line, all cold (3 → 4); the split's why shown, not said; order kind left open, rightly (the question never said whose system). 10-28 recall 3 (Muebles Roca): two sofa lines, each fabric a feature line ordered for its own sofa's line, prices on the lines, cold; the split into two sofa lines a guess, owned up (ordered for cold; stays 3 until the split and the description line are retested cold). 10-27 recall 2 (Ciclos Brava): order items, product/feature/neither and the snapshot cold; ordered for guessed as a link to the product ✗, the description missed (2 → 3). 10-26 Nevada order 77: catalogue rows given for order items ✗, the one-off engraving made a feature (not a description line) ✗, ordered for not named ✗, price put on price_component then the snapshot on the line in part 3 ✓. Q1: price snapshot on the line, unprompted; Q2: said ship-to "per product", not per line; Contoso: split per line right, but asked if serialized goods need a line each; Q4: price drift and product-not-unit both right, unprompted |
| Scoped roles on the order and the line (generic all the way) | 4.3–4.5 | `order_role`, `order_role_type`, `order_item_role`, `order_item_role_type` | 4 | — | 2026-11-18 round Q2, short (Imprenta Luz, order 840): TAKEN_BY us, PLACED_BY Hotel Sur, BILL_TO Grupo Sur ✓ cold (the 11-15 misses fixed); line 1 SHIP_TO Carla, line 2 SHIP_TO Hotel Sur and INSTALLER Hugo ✓ cold; the mechanisms per line and billing on the order ✓ unasked; "placer not specified" (it was: "places") ~; (b) the readability gain ✓, several parties per hat with no fixed limit ✓, right for the question as worded ("on the order" read as the order's hats only, the line roles kept: a fair reading, Claude's wording; the line-level loss Claude meant not counted), a new column per new hat implied: 3 → 4. 2026-11-15 round Q6, short, maintenance (Viveros Norte, order 750): PLACED_BY, ENTERED_BY, SALESPERSON 100 ✓; BILL_TO and TAKEN_BY missing ✗; SHIP_TO per line ✓, parties unnamed ~; the SHIPPING mechanisms per line ✓ unasked; (b) ✓: 4 → 3. 2026-11-03 round Q4 (Clínica Delta, sales order 240): PLACED_BY and BILL_TO the clinic, TAKEN_BY us, ENTERED_BY Sofía (our clerk), SALESPERSON Hugo 100 ✓; line 1 SHIP_TO the clinic, END_USER "front desk" (~, a party only if the unit is tracked as an organization; else the clinic); line 2 SHIP_TO and END_USER Dr. Ríos, her postal address as the line's SHIPPING mechanism ✓ (the 11-02 slip fixed, cold); Andrés kept off the order but (c), why, not answered: 3 → 4. | 2026-11-02 round Q4 (Muebles Encina, order 140): TAKEN_BY cold at last, Tomás kept off it; END_USER on both lines; line 1 SHIP_TO the organization with the branch as a SHIPPING mechanism, INSTALLER; but line 2 SHIP_TO and END_USER the gestoría, not Laura, and Laura as ENTERED_BY (stays 3). undefined
| Where: contact mechanisms with a purpose, on the order and the line | 4.3–4.5 | `order_contact_mechanism`, `order_item_contact_mechanism` | 4 | — | 2026-11-11 round Q5, short (Papelería Arce, order 680): billing on the order, SHIPPING on both lines, Marta's phone DELIVERY_CONTACT on line 2 ✓ cold; the move repointed line 2's link, no second row ✓ cold; the placing phone's purpose written "contact" ~, tables named with "role" in them ~, what doesn't change left implied: 3 → 4. 2026-11-11 round 2026-11-10 Q7, short (Café Norte, order 660, maintenance): placing and billing on the order, line 1 SHIPPING, the phone DELIVERY_CONTACT on line 2 ✓ cold; line 2's Paseo 8 SHIPPING missing ✗; (b) the move added a row and kept the old one, so line 1 ships to two addresses ✗ (4 → 3). 2026-11-01 round Q6 (Librería Atlas, order 84): placing, taking and billing on the order, both SHIPPING lines and the caretaker's phone on line 1, cold (holds 4); purposes named with role words. 2026-10-25 order 31: the billing address on the order (follows BILL_TO) and SHIPPING per line, cold. Q1: both levels right; florist: billing address and purposes missed; Q2: line address missed, "one place" for the who; Contoso: billing and both line addresses right with purposes, placing e-mail missed; Q3: delivery contact put on the order, not the line; 2026-10-24 R2: both line addresses with SHIPPING, unprompted (not asked); R3: placing e-mail on the order and the delivery contact on the line, cold; Lena reinforce (2026-10-24): delivery contact on the order again, placing and taking e-mails missed, line addresses right with purposes |
| Rules beside facts: which hats each order kind allows, and the standing role each needs | 4.5 (points 7, 9) | `order_role_rule`, `order_item_role_rule` | 4 | — | 2026-11-17 round 11-16 Q3, short (Bodegas Cerro, orders 801 and 802): both rule rows open ✓, 801 flagged ✓ cold (the as-of reading), the order date and the rows per order named on a probe: 3 → 4. 2026-11-15 round Q3, short (Editorial Pino, salesperson): the old EMPLOYEE row keeps its from, thru 2028-01-01 ✓, CONTRACTOR from 2027-07-01 ✓ cold (the 11-14 miss fixed); SALES unnamed ~; (b) a data-quality query ✓ but "reads row #1" ✗ (only #2 is in force on 15 Feb 2028, and Ana isn't a CONTRACTOR): stays 3. 2026-11-14 round Q4, short (Imprenta Vela, bill-to): "at most one" in a data-quality check ✓ cold; why not a column ✓ cold at last (each row says what's allowed for a pair, a max there is per hat-and-standing-role pair, not per hat; a per-hat table is where a limit as data would go, the grain); the BILL_TO_CUSTOMER row dated from 2027-03-01 ✗ (it was already in force), SALES not named ~: 2 → 3. 2026-11-13 round Q5, short, warm (reinforce first; Taller Roble, order 700 line 2 with two SHIP_TO): a data-quality check catches it, rows stay, flagged ✓; grouped "by order and order item" ~ (by item and hat); the salespeople's 2 in the check ✓ (warm); why not a column on the rule table not known ✗ (fourth round), given. 2026-11-11 round Q3, short (Taller Roble, order 670): the rule placed in order_role_rule while saying it holds which hats, not how many ✓; the count's check not named ✗ (third round); both rows stay ✓; no reason against the column ✗; block's gain and cost ✓ (both sides, fixed): 3 → 2. 2026-11-10 round Q4, short, live (Imprenta Sol, order 640): no count in the rule table ✓ cold; then a menu with the column back on it, no pick, the existing check missed, 640's flag not said; (b) block's gain only: stays 3. 2026-11-08 round Q2 (b, c): dated 15 Dec it passes, the rule as of the order's date ✓ cold; the flag "or a backend validation" ~; the max-per-order column endorsed ✗, though its costs (only bill-to fills it, nothing says so) seen; rule rows disagreeing and its own check query missed. 2026-11-07 round Q2, (a) only (Vivero Encina, order 520): the rule rows' content cold (salesperson → employee or contractor, the contractor rule ended not deleted, bill-to → bill-to customer, approver → anyone) ✓, written as `order_role_type` rows and without the order kind ~; Marcos's fact row "as a contractor" ✗ (hat vs standing role), the split left out as "the split doesn't happen" ~ (the facts stay, the check flags): stays 3; (b) and (c) still to retest. Florist: the rule row and its after-the-fact check, unprompted (Q1 had said "doesn't do anything"); Q3: stored the taker rule as a role row (question worded ambiguously, retest); Q4: hard-coded taker not seen as a rule, TAKEN_BY read as the client; ops manager: dated rule and after-the-fact check unprompted, but cardinality put in the rule table |
| **Submodel 2: order adjustments** (practice started 2026-10-26, after its overview) | | | | |
| Every price change a typed row, on the order or one line (not a column per charge; the six top types, the sign from the type) | 4.6 (point 10) | `order_adjustment`, `order_adjustment_type` | 4 | 2026-11-20 round Q7, short (Cerámica Alba, maintenance): the 10% DISCOUNT on line 1, the €9 SHIPPING_AND_HANDLING and the €5 SURCHARGE on the order, cold ✓; (b) a merged column loses which value is which ✓, the other kinds (surcharge, fee, tax) have no column ✓; the one-line discount unsaid: stays 4. 2026-11-04 round Q7 (Juguetería Nogal, maintenance): the 10% on line 1, delivery and the Mallorca SURCHARGE on the order, IVA on the order, cold ✓; IVA written 12 for 21 ✗ (slip), the sign from the type unsaid; (b) merged charges lose which is which ✓, but a column on the order can't hold a one-line discount and a new kind needs a new column, unsaid: stays 4. 2026-10-28 recall 1 (Floristería Brisa): the rush SURCHARGE, the delivery shipping, the card FEE, cold; the six named right after Claude's FLOUTS slip (not counted); the card fee on the order with its why, once the wording was fixed (3 → 4). 2026-10-27 round Q1 (Vivero Alba): the six named cold (FLOUTS), the van typed shipping cold; the 5% rush typed MISCELLANEOUS, not SURCHARGE (stays 3). R1 (Olmo e-mail): the van typed shipping, cold (2 → 3). Q3 (Llano): normal delivery typed FEE a third time; the rush, discounts and tax right; a tax_per_line column proposed. 2026-10-27 recall 1 (Tostadero Luna): normal delivery typed FEE, surcharge, fee and discount right, the six not named (3 → 2). Q1 Harina Norte: two rows on the order, typed, cold; the plain delivery typed SURCHARGE, not SHIPPING_AND_HANDLING ✗ (retest the six) |
| An amount or a percentage: the amount the total charged, the percentage of the value before any adjustment, discounts as adjustments by convention | 4.6 (points 11, 42, 43) | `order_adjustment` | 4 | watch: SHIPPING_AND_HANDLING by name ("shipping and delivery" 12-02; adjustment types count) | 2026-12-02 round Q6, short (Ferretería Lumbre, order 960, maintenance): DISCOUNT percentage 10 and the delivery amount 6, both on the order ✓ cold; €11 of 110 ✓, the why: no order of application stored, so each takes the value before any adjustment ✓ (holds 4). 2026-11-10 round Q5, short, live (Joyería Plata, order 650): three rows ✓, the base before any adjustment ✓, the why (no order of application is stored, so each percentage takes the untouched base) ✓ cold: 3 → 4. | 2026-11-02 round Q5 (Floristería Alba, order 150): the line discount as the 40 total, 10% of the 340 source, total 278, and the why (no order of application stored), all cold (3 → 4). undefined
| Sales tax: a dated rate per boundary and optional category, copied onto the order | 4.6 (point 12) | `sales_tax_lookup` | 4 | watch: the adjustment type SALES_TAX by name ("tax rate" 11-22; adjustment types count, the user's call 11-22) | 2026-11-22 round Q4, short (Librería Faro, order 930, cold): four SALES_TAX adjustment rows, the lamp 5 + 2 and the novel 1 + 2 ✓, the general rate kept ✓ (11-21 fixed); (b) within one place the most specific wins, said ✓ (2 → 4). 2026-11-21 round Q4, short (Tienda Valle, order 910): the three rates with their boundaries and dates ✓ (11-20's missing boundary fixed), places add ✓ cold, the oil 2 + 1 without the 6 ✓ (applied, the rule unsaid); the pan given only 1 ✗ (Roca's 6 dropped: 7 due), no adjustment rows ~ (stays 2).
| **Submodel 3: order status, terms and item associations** (practice started 2026-10-30, after its overview; rows added 2026-11-01 from the log) | | | | |
| A status is a dated row on the order or one line, the latest is current; a stored status copies a fact (shipment, invoice), and the fact wins | 4.7 (points 14, 15) | `order_status` (Ch 2's `status_type`, the ORDER_STATUS rows) | 4 | — | 2026-11-14 round Q7, short, maintenance (Librería Onda, order 720): APPROVED on the order, SHIPPED on line 1, BACKORDERED then SHIPPED on line 2 ✓ cold; on 10 Feb backordered, the latest row ✓ (read via when it was entered ~: the as-of uses the status date; a future-dated status called wrong, fair); (b) the shipment the fact, fix the copy ✓: holds 4. 2026-11-03 round Q2 (Tienda Coral, sales order 220): APPROVED on the order, SHIPPED on the lamps line, BACKORDERED on the chairs line by Tuesday ✓ (the 11-02 skipped wait, cold); the chairs' SHIPPED a new row, old rows untouched, the latest current ✓; "which wins if the shipments disagree" left unanswered (the fact wins, shown cold on 11-02 Q2): 3 → 4. 2026-11-01 round Q2 (Hotel Mar, order 91): APPROVED on the order, CANCELLED and SHIPPED on their lines, the latest current, all cold; round Q3 (Mercado Lume, order 75): the invoice the fact and the guards ✓, statuses with no fact behind them the truth ✓, but "both right, leave it as a snapshot" ✗ (fix the copy): stays 3. 2026-10-31 round Q2 (Mercado Lume, order 70): the backorder a status, not an association, cold; but on the order, not the line, and ORDER_BACKORDERED not named. Round Q1: a dated history, the latest current, "a copy from the fact", the live truth in shipments and invoices ✓. 2026-10-30 round Q1 (order 52): APPROVED on the order ✓; the line's backorder made an item association ✗ | | 2026-11-02 round Q2 (Panadería Trigo, order 120): the shipments trusted, the wrong SHIPPED copy removed with its why, cold (the 11-01 slip fixed); round Q3 (Ferretería Nudo, order 130): the drills' wait on line 2 not written at all (stays 3). undefined
| A term is an agreed condition, not money: one bare value read through its type (or none), on the order or one line | 4.7 (points 13–15) | `order_term`, `term_type` | 4 | — | 2026-11-18 round Q4, short (Talleres Brío, PO 850): the late-delivery 5% a term on line 1, value 5 ✓ cold; the 2% a DISCOUNT percentage on the order ✓ cold; the type named "late-arrival" ~ (the type says what the 5 is: a penalty percentage, NONPERFORMANCE_PENALTY_PCT); (b) a term a condition on what may happen, an adjustment a price change now ✓ cold (the effect test, the 11-17 unit-test miss fixed): 3 → 4. 2026-11-17 round 11-16 Q6, short, maintenance (Café Duna, PO 830): the four rows cold ✓ (term on line 1, percentage adjustment on line 2, term and shipping adjustment on the order); the why given as a unit test (money vs other numbers), not the effect (changes what the order costs or not), which misfiles a money penalty: 4 → 3. 2026-11-03 round Q1 (Pastelería Nube, purchase order 210): delivery within 5 days on the boxes line ✓, the late-ribbon 10% a term on the ribbon line ✓ ("applied somewhere else if true"), the regular-customer 2% a DISCOUNT percentage on the order ✓, all cold: 3 → 4. 2026-11-02 round Q1 (Quesería Valle, purchase order 40): the late-milk penalty filed as a SURCHARGE percentage on line 1 ✗ ("I don't know how to model the condition": the type is the condition); delivery within 2 days put on the order, not the milk line ✗; no-returns on line 2 ✓; transport SHIPPING_AND_HANDLING 25 on the order ✓; the days read from the type's name ✓ (first 3 → 2, back to 3 after the user's pushback: the card's "besides money" taught the misfile; the delivery line slip keeps it off 4). undefined
| Item association: a sales line filled by purchase lines (through the subtypes, no quantity) | 4.8 (points 16, 17) | `order_item_association` | 4 | — | 2026-11-20 round Q6, short (Deportes Cima, maintenance): both line-to-line rows right, no quantity said unprompted ✓ cold; (b) an order link can't say which line fills which ✓; called "product association" again ~ (the 11-04 slip, Ch 3's table name): stays 4. 2026-11-04 round Q1 (Vinos Altamar, sales orders 300 and 301, purchase orders 95 and 96): three line-to-line rows, no quantity, cold ✓ (called "product association", purchase → sales instead of the book's sales → purchase: slips); "how many of 95 are Mirador's" can't be answered, a quantity plus balancing guards would be needed ✓ (point 17's agreed design; Claude's key read 18 off the sales line, an allocation the model doesn't store, conceded); a purchase_order_id on the sales order loses the line and a second purchase per order (300 needs 95 and 96) ✓ cold: 3 → 4. 2026-11-03 round Q3 (Distribuciones Faro, sales orders 230 and 231, purchase order 88): association rows between purchase line and sales line, no quantity, many-to-many both ways ✓ (the 11-02 "owned by the purchase line" fixed); the two rows not counted out; Hotel Brisa's 10 not read from its sales line ✗; the colleague's purchase_order_id on the sales order read as a column on the sales line, so the order-level loss (which line, a second purchase per order) missed ✗: stays 3. | 2026-11-02 round Q3 (Ferretería Nudo, orders 130 and 55): no quantity on the link ✓, but the link "owned by the purchase line" and pointing at the sales order, not a row of its own between the two lines ✗ (4 → 3). undefined
| **Submodel 4: requirements** (practice started 2026-11-13, after its overview) | | | | |
| A need before any order: whose (CUSTOMER or INTERNAL) and what kind (PRODUCT or WORK) as two independent columns, broken into parts, needed at a facility | 4.9 (point 18) | `requirement` | 4 | — | 2026-11-21 round Q5, short (Clínica Norte, 6 wheelchairs): INTERNAL, PRODUCT, the description on `requirement` ✓ cold (missed on the subtype twice before), quantity, created and required-by dates, reason, the ward as facility ✓; the product subtype with no product ✓; (b) the product set on the subtype later, the description kept ✓ (3 → 4). 2026-11-20 round Q4, short (Granja Prado, troughs): INTERNAL, PRODUCT, created, required by, budget, reason, the barn as the facility ✓ cold, **quantity 3 ✓** (the fourth time lucky); the description on `product_requirement` again ✗; Inés OWNER ✓ but cued by (b)'s wording (Claude's), an invented "Answerer" type beside it ~, the role undated ~; (b) the barn is a facility, a role holder is a party, the barn goes on the need's facility ✓ cold: stays 3. 2026-11-18 round Q1, short (Panadería Sol, ovens): INTERNAL, PRODUCT, reason, created 3 Mar, by 1 Jul, budget, the Granada bakery as the facility ✓ cold (the 11-17 misses fixed, no teach first); quantity 2 missing ✗ (third time); the description put on the product subtype ~; unasked: the bakery as REQUESTER ✗ (a facility is a place, not a party), "order roles" for requirement roles ~; (b) the address changes and the need points wrong ✓, one address can hold several facilities ✓ cold: 2 → 3. 2026-11-17 round 11-16 Q1, short, reinforce (Clínica Vega, couches): facility and OWNER vs APPROVER right after the teach (with help); INTERNAL, creation date, reason missing; (b) the loss unnamed: stays 2. 2026-11-15 round Q1, short, reinforce (Hoteles Brisa, mattresses): tags, quantity, dates, budget ✓; Marta REQUESTER a role row ✓; Luis typed APPROVER for OWNER ✗; the Cádiz facility missing again ✗; (b) the filter and its cost ✓: stays 2. 2026-11-14 round Q2, short (Clínica Arén: scanner, hearing checks): INTERNAL + product and CUSTOMER tags ✓ cold; Dr. Sanz and Residencia Olmo not written (no requirement role rows) ✗, the Gijón facility missing on the scanner ✗ (Oviedo ✓), the hearing checks called "service" (WORK) ~, 1 Feb as the creation date ~, quantity 1 dropped again; (b) the filters not written ✗, the multiplication ✓ but counted as columns again ✗ (one column, values): 3 → 2. 2026-11-13 round Q1, short (Hotel Brezo: Laredo towels, Congresos Mar's stage): INTERNAL + PRODUCT and CUSTOMER + WORK as two separate tags ✓ cold, the dates and budget ✓; the Laredo hotel put as the towels' party (a facility) ✗, Congresos Mar as a party column (a requirement role) ✗, quantity 200 dropped (slip). (b), reworded after Claude's unclear first version (Claude's share, not counted): a new origin or kind needs one new value per value on the other side ✓; "the proposal adds them as columns" ✗ (it is one column); the query cost and the lost independence not named |
| Desired features, not a product: the product optional on the product subtype, the features Ch 3's, each must-have or optional | 4.9 (point 18) | `product_requirement`, `desired_feature` | 4 | — | 2026-11-18 round Q3, short (Bicis Monte, Trail 5): CUSTOMER, PRODUCT, 10, by 1 May, the Jaca clubhouse as the facility ✓ cold; the Trail 5 on the product subtype ✓ cold (the 11-17 miss fixed); disc brakes optional_ind false, carbon frame true ✓; the description "not mentioned" ~ (not null: "10 bikes"); unasked: Bicis Monte OWNER ~ (not stated), the club REQUESTER ✓, both parties; (b) the Trail 5 is what we sell (a product), the brakes a feature not sold on their own ✓; "part of the product" ~ (a feature is shared across products through applicability), the use (the pick checked against them) unsaid: 3 → 4. 2026-11-17 round 11-16 Q4, short (Muebles Roble, desk chairs): must vs nice ✓ cold, the product subtype with no product ✓; "model" filed as an optional feature ✗, the Valencia office missing ✗; (b) product set, features kept ✓, the why as history only ~: stays 3. 2026-11-15 round Q2, short (Fitness Norte, treadmills): CUSTOMER + PRODUCT at the Bilbao gym ✓, a feature row per wish off the need ✓, the why (any product that satisfies them) ✓ cold; must vs nice not written ✗, the product subtype unnamed ~: 0 → 3
| The commitment: how much of an order line goes to a need (an allocation, not an order), never more than the need | 4.9 | `order_requirement_commitment` | 4 | — | 2026-11-14 round Q3, short (Colegio Faro, POs 410 and 415, 300 chairs): PO 410 line 2 → 200 and PO 415 line 1 → 100 ✓ cold (the cap and the line, the 11-13 misses), the desks line left out ✓, the need with its quantity and facility ✓; (b) yes, 50 uncommitted ✓, "on stock" ~ (ordered, not stock), the new commitment row to the library need not written (the question's "what row says so" read as what shows it's free; Claude's share about half): 3 → 4. 2026-11-13 round Q2, short (Hotel Brezo, POs 95 and 97 for 200 towels): two commitment rows, 120 ✓, 100 ✗ (80: the need is 200, the check catches 220), written per order, not line 1 (~); (b) the promise and the allocation are two facts, one value can't hold both ✓ cold; the supplier and price on the order not named |
| Who answers for a need and where it stands: dated roles (OWNER set per requirement, a part's may differ) and a status history | 4.9 (point 20) | `requirement_role`, `requirement_role_type`, `requirement_status` (Ch 2's `status_type`, the REQUIREMENT_STATUS rows) | 4 | watch: the role's from date (left off 11-20 and 11-21), REQUESTER by name ("keyer" 11-21) | 2026-11-18 round Q5, short (Colegio Sierra, library refit): Marta OWNER on the refit from 1 Feb, Pedro OWNER on the lights from 15 Feb ✓ cold (dated at last, after two misses), no role on the shelves ✓, the parts point at the parent ✓; FULFILLED on each part ✓ unasked; (b) no rollup: the parent can't be assumed fulfilled from its parts, it may hold more than the parts recorded ✓ cold (a parent may need more than its parts); "is it fulfilled?" answered only as "can't be assumed" ~, who writes the refit's FULFILLED (someone records it, a decision) unsaid ~: 3 → 4. 2026-11-17 round 11-16 Q2, short (Museo Alba, exhibition room): each role and status on its own requirement ✓ cold, a FULFILLED row written on the room ✓; roles undated ✗, the why unanswered ✗: 2 → 3. 2026-11-15 round Q4, short (Colegio Mar, hall refit): both OWNER ✓ (roles warm after Q1), undated ✗; the refit's APPROVED put on the lighting ✗; the lighting FULFILLED on 1 Mar ✓, the status a copy of the work effort's fact ✓ unprompted; the refit done? unanswered ✗: 0 → 2
| **Submodel 5: requests and quotes** (practice started 2026-11-17, after its overview) | | | | |
| A request typed by what it asks (information, a proposal, prices), its items carrying needs, no product, many to many; a need younger than its request is a soft rule | 4.10 (point 21) | `request`, `request_type`, `request_item`, `requirement_request` | 3 | retest: the type named on every request, RFQ said by name (12-02: described right, not named); the items describe what we want, not the seller's catalogue | 2026-12-02 round Q1, short (Hotel Mirador, cold): RFP named ✓, request date and answers-due date on the request ✓, three responding parties ✓ (unasked); (b) RFP vs RFQ the right way round ✓ (the 11-22 swap fixed), but the type not named ✗, and "prices on their catalogue" ~ (stays 3). 2026-11-22 round Q2, short (Gimnasio Roble, cold): quantity 12 on the item ✓ and answers due on the request ✓ (both fixed), the need tied ✓; the type left off (a) ~; (b) RFI ✓ "not asking for a price", then RFQ and RFP described in reverse ✗ (stays 3). 2026-11-21 round Q1, short (Escuela Brisa): RFQ for prices ✓ and RFP for the Wi-Fi ✓ cold, required-by on the item ✓, the item tied to the need ✓, responding parties named unprompted ✓; the 40 only in the description (no quantity) ~, the answers-due date on the item (it is the request's) ✗, the type's why "the vendor picked the products" (true of the RFQ too) half, "a solution" ✓ (2 → 3). 2026-11-20 round Q1, short (Hostal Ola): RFP for a price request ✗, its why "the vendor chooses the product" (true of every type: no request item names a product); the item carries the need through `requirement_request` ✓, no product ✓, the request and response dates ✓; the required-by put on the request, the quantity only in the description ~; one need written as two items, one per supplier ✗ |
| Who a request went to, through which contact mechanism and when (several when we shop around, one when it comes in: the part of us that answers), and who else takes part | 4.10 | `responding_party`, `request_role`, `request_role_type` | 4 | watch: ORIGINATOR by name ("sender" 11-21, "requester" 11-22: REQUESTER is a requirement role; role names count, the user's call 11-22) | 2026-11-22 round Q1, short (Hotel Pinar, request 22, cold): both responding party rows with party, mechanism and date ✓, Ana a role row ✓ typed "requester" ✗; (b) the 30 repeated per supplier ✓, each quote on a different item ✓, the comparison put as "clumsy" ~ (3 → 4). 2026-11-21 round Q2, short (Taller Sierra, request 15; not cold: Q1's discussion covered responding parties): both responding party rows with party, mechanism and date sent ✓, Lucía a role row ✓ ("sender" for ORIGINATOR ~); (b) the description and quantity repeated per supplier ✓, the quotes no longer answering one item unsaid (2 → 3, capped). 2026-11-20 round Q1, short (Hostal Ola): party, mechanism and date sent all named ✓, but hung on the request items, one item per supplier ✗; (b) a column loses shopping around ✓; "request-by: us" as a column, not an ORIGINATOR role row ~ |
| A quote is a firm offer, valid between two dates, issued by one party and given to another; proposal vs product quote: same shape, who chose what goes on the lines | 4.11 (point 21) | `quote`, `quote_type`, `quote_role`, `quote_role_type` | 2 | retest: two quote types only, no "quote for information" (invented 11-22 and 12-02); PROPOSAL when we chose the approach, an answer to an RFI is no quote | 2026-12-02 round Q2, short (Estudio Cobalto, cold): issuer and receiver as columns only ✓ (the 11-22 doubling fixed), issue and valid from ✓, valid thru 2027-07-01 exclusive ✓ (second time cold), Nora PREPARER ✓; our three-phase plan typed PRODUCT_QUOTE ✗ (a PROPOSAL); (b) the RFI answer called a "quote for information" ✗ again, and read as catalogue prices (they asked which services) ✗ (3 → 2). 2026-11-22 round Q3, short (Muebles Haya, cold): valid thru 2027-06-01 exclusive ✓ (first time), issuer and receiver ✓, product quote and its why ✓, proposal ✓; a "quote for information" type invented ✗, issuer and receiver repeated as roles ✗ (unasked) (2 → 3). 2026-11-21 round Q3, short (Pinturas Vega, we the issuer): PROPOSAL ✓, issuer us and receiver Hotel Mar ✓, issue and valid from ✓; valid thru 30 Jun for "up to and including 30 Jun" ✗ (exclusive: 1 Jul), again; (b) a new quote row ✓, its type not named, "they proposed the approach" unclear on who chose the lines; unasked item: the job as a product ×2 at 2400 each (stays 2). 2026-11-20 round Q2, short (Colchones Duna): issuer and receiver columns, the issue and valid-from dates ✓; Sara as PREPARER and CONTACT, one party in two rows ✓ (the warm-up miss fixed); the why, one each and required vs roles that can be many ✓ cold ("optional" implied, not said); valid thru 31 Mar for "up to and including 31 Mar" ✗ (2027-04-01), no quote type ✗, Duna labelled "customer" ~ |
| A quote item prices a product or a work effort (the arc), names its own product (it may differ from the need), may answer a request item; terms on the quote or one item | 4.11 | `quote_item`, `quote_term` | 3 | retest: terms; the work-effort side seen once (12-02, unasked) | 2026-12-02 round Q2, short (Estudio Cobalto, unasked): one item, €9,000, pricing a work effort (the arc) ✓ cold, tied to the request item ✓. 2026-11-20 round Q2, short (Colchones Duna): the product, quantity, unit price and `request_item_id` to the request item (not the need) ✓ cold, the warm-up miss fixed |
| Acceptance: an order line accepts one quote item within its validity and keeps its own price and quantity; competing answers; a quote older than its request is a soft rule | 4.11 (point 22) | `order_item.quote_item_id` | 3 | retest in a later session: the quote binds the vendor, not the buyer (untested) | 2026-11-20 round Q3, short (PO 870): line 1 with `quote_item_id`, the price copied from the quote ✓ (the €180 left as "?", from Q2), line 2 unlinked ✓; the as-of test written out `valid_from <= order_date and order_date < valid_thru`, flagged not blocked, inverted for the data-quality query ✓ cold; the case's dates not filled in ~ |
| **Submodel 6: agreements** (practice started 2026-11-23, after its overview) | | | | | |
| An agreement is a contract for a period, typed (sales and purchase under product, employment, other), its parties in roles, not columns; it may formalize a party relationship, whose two ends must then play roles, starting while it's current but free to outlive it | 4.12 (points 23–25) | `agreement`, `agreement_type`, `agreement_role`, `agreement_role_type` | 3 | retest: the agreement type written (left off 12-02) | 2026-12-02 round Q3, short (Cafés Lumbre, first test, cold): from 2027-02-01, thru 2028-02-01 exclusive ✓, signed 2027-01-15 ✓, the customer relationship as optional context ✓; us SUPPLIER, Hotel Alba CUSTOMER, Pilar a role row ("signer") ✓; no agreement type ✗; (b) more than two parties ✓, put through the relationship (two ends) rather than columns ~ (0 → 3) |
| Agreement items: clauses numbered within their agreement, typed (section, pricing program, exhibit, sub-agreement), nested only inside the same agreement; a sub-agreement is an item, with no parties or dates of its own | 4.13 (point 28) | `agreement_item`, `agreement_item_type` | 0 | untested | — |
| Applicability: which customers, products and places an item covers, each an optional list matched against the order (placer or bill-to, the line's product, the ship-to at any depth); nothing of a kind listed means no limit | 4.13 (point 26) | `agreement_organization_applicability`, `agreement_product_applicability`, `agreement_geographical_applicability` | 0 | untested | — |
| An addendum changes the whole agreement or one item (the arc), takes effect while its agreement is in force; no effective date means a draft, not yet in force | 4.13 (point 27) | `addendum` | 0 | untested | — |
| **Submodel 7: agreement terms and pricing** (practice started 2026-11-23, after its overview) | | | | | |
| Terms on the agreement or one item, typed from the shared TERM TYPE list whose top rows are the five kinds; a term's dates sit inside its agreement's; a threshold is cumulative over its dates across every line the item governs | 4.14 (points 30, 31, 33) | `agreement_term` | 0 | untested | — |
| Pricing programs: a key-only subtype of the item that price components point at; a component with no program is a list price; an agreement gets its own components (an agreed base, or a discount on the list), never adopts a list price; regions are boundaries | 4.15 (points 34–36) | `agreement_pricing_program`, `price_component.agreement_item_id` | 0 | untested | — |
| Agreement to order with no line: a view says which items govern a line today (in force on the order date, the other side in a role: customer on a sale, supplier on a purchase, the limits matching); the line stores the program that priced it, and a check flags the two disagreeing | 4.16 (points 37, 41) | `order_item_agreement_item` (view), `order_item.priced_under_agreement_item_id` | 0 | untested | — |

### Open threads
-

## 0. To ponder (collected while reading)
Questions and ideas raised while the chapter was being built, tagged with their figure.
At most 5 per submodel. Answer in a sentence or three under each item. Group them under
`### Submodel N: name` headings, numbered as in STATUS.md, so `npm run check` can count them.

### Submodel 1: orders, items and order parties
1. **[4.2]** ORDER ITEM keeps its own UNIT PRICE, though Ch 3's price components can work out
   a price. Why store it, and what would go wrong if an item only pointed at the price
   components that priced it?
2. **[4.2]** The copier's duplex unit is an ORDER ITEM of its own, "ordered for" the copier's
   item, not a column or a list on the copier's item. What does that buy, and which rules must
   then hold that no foreign key checks?
3. **[4.3]** SALES ORDER names its placing customer, taking organization and bill-to through
   PARTY ROLE, while ORDER ROLE names a PARTY and a type. Why the difference, and how do you
   decide whether a new kind of order party gets a line of its own or a row in ORDER ROLE?
4. **[4.4]** `purchase_order` has the same six party lines as `sales_order`, and every party
   check is written twice. Which Fig 4.1 problem is back, one level down? Why might Silverston
   still draw the lines on each subtype rather than once on ORDER?
5. **[4.5]** Fig 4.5 turns every party and contact mechanism line into a typed row. Name two
   rules that 4.3's columns enforced for free and the rows don't, and describe a business
   for which you'd still choose 4.5.

### Submodel 2: order adjustments
1. **[4.6]** An adjustment is a row, not a `discount` or `tax` column on the order. What does
   that buy? And what does a percentage leave unsaid: of what is it taken, and in which order
   are adjustments applied?
2. **[4.6]** SALES TAX LOOKUP has no line to ORDER ADJUSTMENT. How does a sales tax adjustment
   get its rate, and why copy the rate instead of pointing at the lookup row?
3. **[4.6]** A 10% volume discount on a line could be a lower unit price or an adjustment.
   When would you use each, and what does each make easy or hard to report?

### Submodel 3: order status, terms and item associations
1. **[4.7]** ORDER STATUS is a dated row per change, on the order or on one item, not a
   `status` column on the order. What does each of those two choices buy, and how do you find
   an order's current status?
2. **[4.7]** Shipped, invoiced and backordered can be worked out from other facts, yet the
   book lets you store them as status types. What can go wrong once you store them, and how
   would you catch it?
3. **[4.7]** An ORDER TERM's value is a bare number: 25 means a percentage, 10 a number of
   days, only through the TERM TYPE. What does a query that works out a cancellation deadline
   have to know, and what would you add if terms needed units or text?
4. **[4.8]** ORDER ITEM ASSOCIATION has no quantity. 12564's 100 pens fill a 30-pen and a
   20-pen sales line. What can't the model tell you, and what would you add to fix it? Why
   might Silverston have left it out?

### Submodel 4: requirements
1. **[4.9]** A requirement is a need before any order. Why not record it as a draft order
   instead? Name two things REQUIREMENT holds that an order item can't.
2. **[4.9]** Table 4.11 names no product on any requirement, only desired features. Why might
   a need be described by features rather than by a product, and how would you find the
   products that could fill it?
3. **[4.9]** ORDER REQUIREMENT COMMITMENT carries a quantity; 4.8's ORDER ITEM ASSOCIATION
   doesn't. Why does the commitment need one?
4. **[4.9]** REQUIREMENT has two sets of subtypes (customer or internal; product or work).
   How did we build two independent sets, and what would one four-way list get wrong?

### Submodel 5: requests and quotes
1. **[4.10]** A REQUEST ITEM names no product; it reaches its requirements through
   REQUIREMENT REQUEST, a many-to-many. Why no product, and what would break if each request
   item could carry only one requirement?
2. **[4.11]** QUOTE ITEM names its own product, although you could reach a product from the
   request item through its requirement. Why keep both paths? Use Paperline's quote, or
   Table 4.15's black pens.
3. **[4.11]** Walk Northwind's paper from need to order: which entities and lines does it
   pass through, and which of those links carry a quantity?

### Submodel 6: agreements
1. **[4.12]** An AGREEMENT may point to the PARTY RELATIONSHIP it formalizes, and it also has
   AGREEMENT ROLES. Why both? What goes wrong with only the relationship, and what with only
   the roles?
2. **[4.12]** AGREEMENT is drawn with subtypes (product, sales, purchase, employment, other)
   and with an AGREEMENT TYPE. When does a kind of agreement deserve a subtype box, and when
   is a type row enough?
3. **[4.13]** A pricing program with no product applicability rows: does it apply to every
   product or to none? Pick a reading, and say what each one costs when a new product joins
   the catalogue.
4. **[4.13]** Why record an ADDENDUM instead of editing the item's text, and why may it
   change the whole agreement or one item, but not both?
5. **[4.13]** A SUB AGREEMENT is an item of its agreement, not an AGREEMENT of its own under a
   parent. What can't it have that way (its own parties, its own dates), and when would you
   make it a full agreement instead?

### Submodel 7: agreement terms and pricing
1. **[4.14]** An AGREEMENT TERM has dates of its own, inside an agreement that already has
   dates. Why? Use Table 4.18's two caps on the paper, and say what a term with no dates
   would have to mean.
2. **[4.14]** Order, quote and agreement terms now share one TERM TYPE, with the five
   agreement-term subtypes at its top. What does sharing the list buy, and what goes wrong
   if each term table keeps its own?
3. **[4.15]** An agreed price is a Ch 3 PRICE COMPONENT with one more line, not an AGREEMENT
   PRICE entity of its own. What does reusing PRICE COMPONENT buy, and what must every query
   that reads "the price list" now do differently?
4. **[4.16]** No line joins ORDER to AGREEMENT. How does an order line find the agreement items
   that govern it, and why might Silverston prefer that to an `agreement_id` on the order?
   When would you store the link anyway?
5. **[4.16]** The order line keeps its own unit price (4.2) although the agreement says what
   it should be. Why keep both? Use 12573's paper and 12562's pens: what does comparing
   them catch that neither catches alone?

## 1. Redraw from memory
Without the book, NOTES or schema, write out the chapter's main model in the transcription
notation (entities, key attributes, relationships and cardinality). Then diff it against
`NOTES.md` and list what you missed or got wrong.

## 2. Explain why
Short answers, 2–3 sentences each.
1.
2.
3.

## 3. Spot the flaw
A model with a deliberate mistake. Find it, say what data it would corrupt or fail to hold,
and fix it.

```
```

## 4. Extend it
A new business requirement the chapter's model doesn't cover yet. Change the model (and the
SQL if needed) to support it.

**Requirement:**

## 5. Write the queries
Add each one to `queries.sql` under a `-- name:` header.
1.
2.

## 6. Break the model
Try to insert data that *should* be invalid. For each attempt, note whether it got through,
and if it did, whether it deserves a constraint, a data-quality query, or just a note.
1.
2.

## 7. Trade-offs
Two ways to model the same thing. Which would you choose, for which kind of system, and why?

## 8. In your own words
Rewrite these NOTES.md sections yourself, 3–5 bullets each:
- The problem this pattern solves
- When NOT to use this

## 9. Capstone
A small real-world problem to model from scratch using this chapter's patterns, without the
book. Then compare with the book's model and note the differences.

**Scenario:**
