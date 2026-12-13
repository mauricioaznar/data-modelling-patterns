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

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| **Submodel 1: orders, items and order parties** (practice started early, 2026-10-23, the user's call: points 1–9 settled, refactor pending, so explanations use the agreed design, not the old columns) | | | | | |
| One order for both directions (supertype/subtype, the order kind) | 4.1–4.2 | `order`, `sales_order`, `purchase_order` | 4 | — | 2026-12-07 round Q2, short (Ferretería Alba, cold): every table that links to orders (adjustments, quotes, requirements) doubles its link, and every change made twice ✓; (b) one order and one order item with their children once, sale or purchase on the order kind ✓ (the 10-24 miss fixed); agreements named as linking by key (it's a view) ~: 3 → 4. Q1: the kind named, on the right table; Q4: two order tables judged by repeated columns only, the doubled child tables missed; |
| The line: product, feature or neither, the agreed price as a snapshot, ordered for | 4.2 | `order_item`, `sales_order_item`, `purchase_order_item` | 4 | — | 2026-11-22 round Q7, short (Pastelería Miel, order 940, maintenance): cakes 3 at 25, the glaze feature and the "Feliz 30" description line both ordered for line 1, all cold with no column list ✓; (b) not in the catalogue, add it if it recurs ✓ (holds 4). |
| Scoped roles on the order and the line (generic all the way) | 4.3–4.5 | `order_role`, `order_role_type`, `order_item_role`, `order_item_role_type` | 4 | — | 2026-11-18 round Q2, short (Imprenta Luz, order 840): TAKEN_BY us, PLACED_BY Hotel Sur, BILL_TO Grupo Sur ✓ cold (the 11-15 misses fixed); line 1 SHIP_TO Carla, line 2 SHIP_TO Hotel Sur and INSTALLER Hugo ✓ cold; the mechanisms per line and billing on the order ✓ unasked; "placer not specified" (it was: "places") ~; (b) the readability gain ✓, several parties per hat with no fixed limit ✓, right for the question as worded ("on the order" read as the order's hats only, the line roles kept: a fair reading, Claude's wording; the line-level loss Claude meant not counted), a new column per new hat implied: 3 → 4. |
| Where: contact mechanisms with a purpose, on the order and the line | 4.3–4.5 | `order_contact_mechanism`, `order_item_contact_mechanism` | 4 | — | 2026-12-03 round Q7, short (Vivero Sauce, order 990, maintenance): BILLING on the order, SHIPPING on each line to its own address, Carla's mobile DELIVERY_CONTACT on line 2 ✓ cold; (b) billed as a whole, each line can ship elsewhere, shipping on the order would force one place ✓ (holds 4). Unasked: the order typed purchase for a sales order ✗ (a misread; its roles were sales-shaped), the head office as an e-mail address ~ (the wording's share). |
| Rules beside facts: which hats each order kind allows, and the standing role each needs | 4.5 (points 7, 9) | `order_role_rule`, `order_item_role_rule` | 4 | — | 2026-11-17 round 11-16 Q3, short (Bodegas Cerro, orders 801 and 802): both rule rows open ✓, 801 flagged ✓ cold (the as-of reading), the order date and the rows per order named on a probe: 3 → 4. |
| **Submodel 2: order adjustments** (practice started 2026-10-26, after its overview) | | | | | |
| Every price change a typed row, on the order or one line (not a column per charge; the six top types, the sign from the type) | 4.6 (point 10) | `order_adjustment`, `order_adjustment_type` | 4 | — | 2026-11-20 round Q7, short (Cerámica Alba, maintenance): the 10% DISCOUNT on line 1, the €9 SHIPPING_AND_HANDLING and the €5 SURCHARGE on the order, cold ✓; (b) a merged column loses which value is which ✓, the other kinds (surcharge, fee, tax) have no column ✓; the one-line discount unsaid: stays 4. |
| An amount or a percentage: the amount the total charged, the percentage of the value before any adjustment, discounts as adjustments by convention | 4.6 (points 11, 42, 43) | `order_adjustment` | 4 | watch: SHIPPING_AND_HANDLING by name ("shipping and delivery" 12-02; adjustment types count) | 2026-12-02 round Q6, short (Ferretería Lumbre, order 960, maintenance): DISCOUNT percentage 10 and the delivery amount 6, both on the order ✓ cold; €11 of 110 ✓, the why: no order of application stored, so each takes the value before any adjustment ✓ (holds 4). |
| Sales tax: a dated rate per boundary and optional category, copied onto the order | 4.6 (point 12) | `sales_tax_lookup` | 4 | watch: the adjustment type SALES_TAX by name ("tax rate" 11-22; adjustment types count, the user's call 11-22) | 2026-11-22 round Q4, short (Librería Faro, order 930, cold): four SALES_TAX adjustment rows, the lamp 5 + 2 and the novel 1 + 2 ✓, the general rate kept ✓ (11-21 fixed); (b) within one place the most specific wins, said ✓ (2 → 4). |
| **Submodel 3: order status, terms and item associations** (practice started 2026-10-30, after its overview; rows added 2026-11-01 from the log) | | | | | |
| A status is a dated row on the order or one line, the latest is current; a stored status copies a fact (shipment, invoice), and the fact wins | 4.7 (points 14, 15) | `order_status` (Ch 2's `status_type`, the ORDER_STATUS rows) | 4 | — | 2026-11-14 round Q7, short, maintenance (Librería Onda, order 720): APPROVED on the order, SHIPPED on line 1, BACKORDERED then SHIPPED on line 2 ✓ cold; on 10 Feb backordered, the latest row ✓ (read via when it was entered ~: the as-of uses the status date; a future-dated status called wrong, fair); (b) the shipment the fact, fix the copy ✓: holds 4. |
| A term is an agreed condition, not money: one bare value read through its type (or none), on the order or one line | 4.7 (points 13–15) | `order_term`, `term_type` | 4 | — | 2026-11-18 round Q4, short (Talleres Brío, PO 850): the late-delivery 5% a term on line 1, value 5 ✓ cold; the 2% a DISCOUNT percentage on the order ✓ cold; the type named "late-arrival" ~ (the type says what the 5 is: a penalty percentage, NONPERFORMANCE_PENALTY_PCT); (b) a term a condition on what may happen, an adjustment a price change now ✓ cold (the effect test, the 11-17 unit-test miss fixed): 3 → 4. |
| Item association: a sales line filled by purchase lines (through the subtypes, no quantity) | 4.8 (points 16, 17) | `order_item_association` | 4 | — | 2026-11-20 round Q6, short (Deportes Cima, maintenance): both line-to-line rows right, no quantity said unprompted ✓ cold; (b) an order link can't say which line fills which ✓; called "product association" again ~ (the 11-04 slip, Ch 3's table name): stays 4. |
| **Submodel 4: requirements** (practice started 2026-11-13, after its overview) | | | | | |
| A need before any order: whose (CUSTOMER or INTERNAL) and what kind (PRODUCT or WORK) as two independent columns, broken into parts, needed at a facility | 4.9 (point 18) | `requirement` | 4 | — | 2026-11-21 round Q5, short (Clínica Norte, 6 wheelchairs): INTERNAL, PRODUCT, the description on `requirement` ✓ cold (missed on the subtype twice before), quantity, created and required-by dates, reason, the ward as facility ✓; the product subtype with no product ✓; (b) the product set on the subtype later, the description kept ✓ (3 → 4). |
| Desired features, not a product: the product optional on the product subtype, the features Ch 3's, each must-have or optional | 4.9 (point 18) | `product_requirement`, `desired_feature` | 4 | — | 2026-11-18 round Q3, short (Bicis Monte, Trail 5): CUSTOMER, PRODUCT, 10, by 1 May, the Jaca clubhouse as the facility ✓ cold; the Trail 5 on the product subtype ✓ cold (the 11-17 miss fixed); disc brakes optional_ind false, carbon frame true ✓; the description "not mentioned" ~ (not null: "10 bikes"); unasked: Bicis Monte OWNER ~ (not stated), the club REQUESTER ✓, both parties; (b) the Trail 5 is what we sell (a product), the brakes a feature not sold on their own ✓; "part of the product" ~ (a feature is shared across products through applicability), the use (the pick checked against them) unsaid: 3 → 4. |
| The commitment: how much of an order line goes to a need (an allocation, not an order), never more than the need | 4.9 | `order_requirement_commitment` | 4 | watch: the many-to-many said (one line, two needs) | 2026-12-08 round Q7, short (Hospital Arce, POs 610 and 615, needs R-12 and R-14, maintenance): three commitment rows per line with quantities 250, 150, 150 ✓ cold, R-12 full and R-14 50 open ✓; (b) one id couldn't say how much is committed ✓; the first reason about the order (which item) answers a different question, and the line serving two needs not said ~: holds 4. |
| Who answers for a need and where it stands: dated roles (OWNER set per requirement, a part's may differ) and a status history | 4.9 (point 20) | `requirement_role`, `requirement_role_type`, `requirement_status` (Ch 2's `status_type`, the REQUIREMENT_STATUS rows) | 4 | watch: the role's from date (left off 11-20 and 11-21), REQUESTER by name ("keyer" 11-21) | 2026-11-18 round Q5, short (Colegio Sierra, library refit): Marta OWNER on the refit from 1 Feb, Pedro OWNER on the lights from 15 Feb ✓ cold (dated at last, after two misses), no role on the shelves ✓, the parts point at the parent ✓; FULFILLED on each part ✓ unasked; (b) no rollup: the parent can't be assumed fulfilled from its parts, it may hold more than the parts recorded ✓ cold (a parent may need more than its parts); "is it fulfilled?" answered only as "can't be assumed" ~, who writes the refit's FULFILLED (someone records it, a decision) unsaid ~: 3 → 4. |
| **Submodel 5: requests and quotes** (practice started 2026-11-17, after its overview) | | | | | |
| A request typed by what it asks (information, a proposal, prices), its items carrying needs, no product, many to many; a need younger than its request is a soft rule | 4.10 (point 21) | `request`, `request_type`, `request_item`, `requirement_request` | 4 | watch: "lines" for the type's why (the items carry our need in every type; the type is what we ask for) | 2026-12-08b round Q6, short (Hotel Brezo, cold): RFQ and RFP both named ✓; the why as the approach and its price ✓, "who chooses the lines" ~ (3 → 4). |
| Who a request went to, through which contact mechanism and when (several when we shop around, one when it comes in: the part of us that answers), and who else takes part | 4.10 | `responding_party`, `request_role`, `request_role_type` | 4 | watch: ORIGINATOR by name ("sender" 11-21, "requester" 11-22: REQUESTER is a requirement role; role names count, the user's call 11-22) | 2026-11-22 round Q1, short (Hotel Pinar, request 22, cold): both responding party rows with party, mechanism and date ✓, Ana a role row ✓ typed "requester" ✗; (b) the 30 repeated per supplier ✓, each quote on a different item ✓, the comparison put as "clumsy" ~ (3 → 4). |
| A quote is a firm offer, valid between two dates, issued by one party and given to another; proposal vs product quote: same shape, who chose what goes on the lines | 4.11 (point 21) | `quote`, `quote_type`, `quote_role`, `quote_role_type` | 4 | — | 2026-12-09 round Q4, short (Toldos Brisa, La Ola): PRODUCT_QUOTE by name, thru 5 Apr exclusive, issuer and receiver, quantities 4 and 2, each item tied to its request item ✓ cold (every 12-07 and 12-08 miss fixed); (b) the foreign key to the request item ✓ cold: 3 → 4. |
| A quote item prices a product or a work effort (the arc), names its own product (it may differ from the need), may answer a request item; terms on the quote or one item | 4.11 | `quote_item`, `quote_term` | 3 | retest the why: a one-off job for this customer, priced whole; labour alone doesn't decide it (a catalogue service like a standard installation is a product, kind SERVICE) | 2026-12-13 round Q4, short (Cristalería Tejo, cold): the job a work effort at €1,800, the panes a product ✓; payment days on the quote, warranty 60 months on the job item, no dates on the terms ✓ (the 12-07b slip fixed); why: not in the catalogue, priced whole ✓, but "human labour" and "can't be quantified" given as reasons ✗ (a service can be a product): stays 3. 2026-12-07b round Q2, short (Talleres Vega, cold): PAYMENT_DUE_DAYS 30 on the quote, WARRANTY_MONTHS 24 on the pads item ✓ and why (on the quote it would cover the fitting) ✓; fitting a work effort, pads a product ✓ named, the why not given ✗; both terms dated with the quote's validity ✗ (a quote term has no dates; the warranty runs from delivery); the pads' €35 left out (slip ~): stays 3. |
| Acceptance: an order line accepts one quote item within its validity and keeps its own price and quantity; competing answers; a quote older than its request is a soft rule | 4.11 (point 22) | `order_item.quote_item_id` | 4 | maintenance; watch: name the tie (order_item.quote_item_id) and give every line its verdict, the one after the validity included | 2026-12-13 round Q5, short (Óptica Lumbral, cold): the 15 and 25 Mar lines at €25 inside the validity, up to the 40 quoted ✓; the quote binds us only, the clinic to nothing ✓ (the 12-07b "binds two parties" fixed); the tie not named and the 2 Apr line given no verdict ~: 3 → 4. 2026-12-07b round Q3, short (Hotel Mirador, quote 75, cold): line 1 80 at €6 tied to quote 75 item 1, line 2 50 at €6.50 untied ✓, why: inside the validity, the €6 agreed ✓; (b) "binds two parties" ✗ (the vendor only), "only an offer until accepted" ~, the 20 Feb price held at €6 ✓, ordering 80 not 100 not answered ✗: stays 3. |
| **Submodel 6: agreements** (practice started 2026-11-23, after its overview) | | | | | |
| An agreement is a contract for a period, typed (sales and purchase under product, employment, other), its parties in roles, not columns; it may formalize a party relationship, whose two ends must then play roles, starting while it's current but free to outlive it | 4.12 (points 23–25) | `agreement`, `agreement_type`, `agreement_role`, `agreement_role_type` | 4 | — | 2026-12-03 round Q2, short (Hotel Brisa, Lavandería Nube): PURCHASE under PRODUCT from our seat ✓, signed 2027-03-20, from 2027-04-01, thru 2028-04-01 exclusive ✓, the supplier relationship Nube → us ✓; roles us CUSTOMER, Nube SUPPLIER, Raúl SIGNATORY ✓, all cold; (b) in Nube's system SALES ✓, the roles stay (still customer and supplier) ✓, dates the same ✓, and unasked their relationship is a customer one (Brisa → Nube) ✓: 3 → 4. |
| Agreement items: clauses numbered within their agreement, typed (section, pricing program, exhibit, sub-agreement), nested only inside the same agreement; a sub-agreement is an item, with no parties or dates of its own | 4.13 (point 28) | `agreement_item`, `agreement_item_type` | 4 | watch: why the parent must be in the same agreement (two agreements' dates and parties), not just that items have none | 2026-12-08b round Q7, short (Cafés Molino, cold): all five items and their parents ✓, the exhibit at the top ✓; (b) items carry no dates or parties ✓, the two-agreements consequence not said ~ · 2026-12-03b round Q1, short (Aceites Olivar, cold): Prices a section, two programs inside it, delivery a section, seq plain integers ✓; the exhibit nested under delivery ✗; the delivery term typed payment due ✗ (unasked) |
| Applicability: which customers, products and places an item covers, each an optional list matched against the order (placer or bill-to, the line's product, the ship-to at any depth); nothing of a kind listed means no limit | 4.13 (point 26) | `agreement_organization_applicability`, `agreement_product_applicability`, `agreement_geographical_applicability` | 4 | watch: the walk ends at the price component (its value) | 2026-12-09 round Q5, short (Conservas Mar, agreement 720): the tuna and Galicia on clause 1 ✓, clause 2 no limit (said as "covers nothing", meaning all orders) ✓; (b) the walk: customer, order date, product, ship-to within Galicia ✓ cold (the 12-07b miss fixed); the component giving the 2.10 not said ~: 3 → 4. |
| An addendum changes the whole agreement or one item (the arc), takes effect while its agreement is in force; no effective date means a draft, not yet in force | 4.13 (point 27) | `addendum` | 4 | — | 2026-12-09 round Q2, short (Aguas Sierra, agreement 450): row 1 on the agreement, row 2 on item 2, created and effective dates, the draft with none ✓ cold (the target held); (b) 0.30, the change only a draft ✓ cold; the old value in the text ✓ (as the card says): 3 → 4. |
| **Submodel 7: agreement terms and pricing** (practice started 2026-11-23, after its overview) | | | | | |
| Terms on the agreement or one item, typed from the shared TERM TYPE list whose top rows are the five kinds; a term's dates sit inside its agreement's; a threshold is cumulative over its dates across every line the item governs | 4.14 (points 30, 31, 33) | `agreement_term` | 4 | watch: a clause term governs lines, not orders | 2026-12-08 round Q5, short (Cementos Roca, agreement 905): PAYMENT_DUE_DAYS 60 on the agreement (FINANCIAL), QUANTITY_NOT_TO_EXCEED 5,000 on clause 1 (THRESHOLD) thru 2027-07-01, YEAR_END_REBATE_PCT 2 on clause 2 (INCENTIVE), every row naming what it sits on, exclusive thru dates ✓ cold (the 12-07 miss fixed); (b) the rule covers every order, not only bags; on clause 1 it would cover only what that clause governs ✓; said as orders that carry the items (billed as a whole), not the lines clause 1 governs ~: 3 → 4. |
| Pricing programs: a key-only subtype of the item that price components point at; a component with no program is a list price; an agreement gets its own components (an agreed base, or a discount on the list), never adopts a list price; regions are boundaries | 4.15 (points 34–36) | `agreement_pricing_program`, `price_component.agreement_item_id` | 4 | maintenance; watch: write the agreement (SALES) and its roles (CUSTOMER, SUPPLIER) when asked to tie it to the party; the view, not a data-quality query, picks the governing items | 2026-12-13 round Q2, short (Catering Almendro, cold): the €4.50 BASE on the PRICING_PROGRAM subtype, thru +1, the €6 list price with no program ✓; both pay €6: the hospital in no role, the school's order after the agreement ✓; the agreement and role rows not written ~, the view called a data-quality query ~: 3 → 4. 2026-12-03b round Q4, short (Lácteos Nevada, cold): list price with no program, the €1.00 base and the yoghurt discount on the program ✓, the why (reuse) ✓; the 5% written as 1 (a copy slip, not counted); how only the school gets it given after the feedback |
| Agreement to order with no line: a view says which items govern a line today (in force on the order date, the other side in a role: customer on a sale, supplier on a purchase, the limits matching); the line stores the program that priced it, and a check flags the two disagreeing | 4.16 (points 37, 41) | `order_item_agreement_item` (view), `order_item.priced_under_agreement_item_id` | 4 | maintenance; watch: name both checks (the stored program against the view, the price against the agreement price) | 2026-12-13 round Q3, short (Panadería Espiga, cold): a verdict per line, line 1 before the agreement, line 2 governed but at list, line 3 out on 1 Sep (exclusive thru) ✓; the line stores the program that priced it beside its own price, a data-quality query flags them disagreeing ✓: 3 → 4. 2026-12-03b round Q5, short (Ferretería Roca, cold): the view and its checks, the stored program ✓; 1201's date before the agreement missed, no verdicts given ✗ |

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
