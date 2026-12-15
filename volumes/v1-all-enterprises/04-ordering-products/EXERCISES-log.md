# Vol 1, Chapter 4 — Exercises log

History behind the tracker in `EXERCISES.md`: answers to section 0 items and the dated gaps
log. Append new entries; read only when a row's evidence is needed.

## Older tracker evidence (moved from EXERCISES.md, 2026-12-10)

Newest first under each concept; the tracker keeps only the latest entry.

- **One order for both directions (supertype/subtype, the order kind)**
  - 2026-10-24 R4: the doubled children (parties, mechanisms) and the trade-off (readability, a true FK) unprompted, the line and its children not named; Lena reinforce (2026-10-24, logged locally, merged 10-29): the kind not stated
- **The line: product, feature or neither, the agreed price as a snapshot, ordered for**
  - 2026-11-08 round Q2, short (Floristería Lis, order 610): the ribbon as a description line ordered for the bouquets, cold with no column list, and why it is neither (not in the catalogue) ✓ (3 → 4); slips: the bouquet at 20 for 25, the ribbon ×1 for ×20.
  - 2026-11-07 round Q6, short (Informática Lince, order 530: two laptops, the upgrade on both, a one-off engraving on both): product, feature and neither lines, quantities, prices ✓ cold (the upgrade's "32" a slip), both child lines ordered for line 1 ✓, but the question listed "ordered for" and the user would have missed it unaided, owned up: 4 → 3; retest ordered for cold, no column list.
  - 2026-10-30 round Q5 (Taller Pino, order 63): the 2 + 1 chair split, the walnut feature line ordered for its line, the fix as a description line with its €25, prices on every line, all cold (3 → 4); the split's why shown, not said; order kind left open, rightly (the question never said whose system).
  - 10-28 recall 3 (Muebles Roca): two sofa lines, each fabric a feature line ordered for its own sofa's line, prices on the lines, cold; the split into two sofa lines a guess, owned up (ordered for cold; stays 3 until the split and the description line are retested cold).
  - 10-27 recall 2 (Ciclos Brava): order items, product/feature/neither and the snapshot cold; ordered for guessed as a link to the product ✗, the description missed (2 → 3).
  - 10-26 Nevada order 77: catalogue rows given for order items ✗, the one-off engraving made a feature (not a description line) ✗, ordered for not named ✗, price put on price_component then the snapshot on the line in part 3 ✓. Q1: price snapshot on the line, unprompted; Q2: said ship-to "per product", not per line; Contoso: split per line right, but asked if serialized goods need a line each; Q4: price drift and product-not-unit both right, unprompted
- **Scoped roles on the order and the line (generic all the way)**
  - 2026-11-15 round Q6, short, maintenance (Viveros Norte, order 750): PLACED_BY, ENTERED_BY, SALESPERSON 100 ✓; BILL_TO and TAKEN_BY missing ✗; SHIP_TO per line ✓, parties unnamed ~; the SHIPPING mechanisms per line ✓ unasked; (b) ✓: 4 → 3.
  - 2026-11-03 round Q4 (Clínica Delta, sales order 240): PLACED_BY and BILL_TO the clinic, TAKEN_BY us, ENTERED_BY Sofía (our clerk), SALESPERSON Hugo 100 ✓; line 1 SHIP_TO the clinic, END_USER "front desk" (~, a party only if the unit is tracked as an organization; else the clinic); line 2 SHIP_TO and END_USER Dr. Ríos, her postal address as the line's SHIPPING mechanism ✓ (the 11-02 slip fixed, cold); Andrés kept off the order but (c), why, not answered: 3 → 4.
  - 2026-11-02 round Q4 (Muebles Encina, order 140): TAKEN_BY cold at last, Tomás kept off it; END_USER on both lines; line 1 SHIP_TO the organization with the branch as a SHIPPING mechanism, INSTALLER; but line 2 SHIP_TO and END_USER the gestoría, not Laura, and Laura as ENTERED_BY (stays 3). undefined
- **Where: contact mechanisms with a purpose, on the order and the line**
  - 2026-11-11 round Q5, short (Papelería Arce, order 680): billing on the order, SHIPPING on both lines, Marta's phone DELIVERY_CONTACT on line 2 ✓ cold; the move repointed line 2's link, no second row ✓ cold; the placing phone's purpose written "contact" ~, tables named with "role" in them ~, what doesn't change left implied: 3 → 4.
  - 2026-11-11 round 2026-11-10 Q7, short (Café Norte, order 660, maintenance): placing and billing on the order, line 1 SHIPPING, the phone DELIVERY_CONTACT on line 2 ✓ cold; line 2's Paseo 8 SHIPPING missing ✗; (b) the move added a row and kept the old one, so line 1 ships to two addresses ✗ (4 → 3).
  - 2026-11-01 round Q6 (Librería Atlas, order 84): placing, taking and billing on the order, both SHIPPING lines and the caretaker's phone on line 1, cold (holds 4); purposes named with role words.
  - 2026-10-25 order 31: the billing address on the order (follows BILL_TO) and SHIPPING per line, cold. Q1: both levels right; florist: billing address and purposes missed; Q2: line address missed, "one place" for the who; Contoso: billing and both line addresses right with purposes, placing e-mail missed; Q3: delivery contact put on the order, not the line;
  - 2026-10-24 R2: both line addresses with SHIPPING, unprompted (not asked); R3: placing e-mail on the order and the delivery contact on the line, cold; Lena reinforce (2026-10-24): delivery contact on the order again, placing and taking e-mails missed, line addresses right with purposes
- **Rules beside facts: which hats each order kind allows, and the standing role each needs**
  - 2026-11-15 round Q3, short (Editorial Pino, salesperson): the old EMPLOYEE row keeps its from, thru 2028-01-01 ✓, CONTRACTOR from 2027-07-01 ✓ cold (the 11-14 miss fixed); SALES unnamed ~; (b) a data-quality query ✓ but "reads row #1" ✗ (only #2 is in force on 15 Feb 2028, and Ana isn't a CONTRACTOR): stays 3.
  - 2026-11-14 round Q4, short (Imprenta Vela, bill-to): "at most one" in a data-quality check ✓ cold; why not a column ✓ cold at last (each row says what's allowed for a pair, a max there is per hat-and-standing-role pair, not per hat; a per-hat table is where a limit as data would go, the grain); the BILL_TO_CUSTOMER row dated from 2027-03-01 ✗ (it was already in force), SALES not named ~: 2 → 3.
  - 2026-11-13 round Q5, short, warm (reinforce first; Taller Roble, order 700 line 2 with two SHIP_TO): a data-quality check catches it, rows stay, flagged ✓; grouped "by order and order item" ~ (by item and hat); the salespeople's 2 in the check ✓ (warm); why not a column on the rule table not known ✗ (fourth round), given.
  - 2026-11-11 round Q3, short (Taller Roble, order 670): the rule placed in order_role_rule while saying it holds which hats, not how many ✓; the count's check not named ✗ (third round); both rows stay ✓; no reason against the column ✗; block's gain and cost ✓ (both sides, fixed): 3 → 2.
  - 2026-11-10 round Q4, short, live (Imprenta Sol, order 640): no count in the rule table ✓ cold; then a menu with the column back on it, no pick, the existing check missed, 640's flag not said; (b) block's gain only: stays 3.
  - 2026-11-08 round Q2 (b, c): dated 15 Dec it passes, the rule as of the order's date ✓ cold; the flag "or a backend validation" ~; the max-per-order column endorsed ✗, though its costs (only bill-to fills it, nothing says so) seen; rule rows disagreeing and its own check query missed.
  - 2026-11-07 round Q2, (a) only (Vivero Encina, order 520): the rule rows' content cold (salesperson → employee or contractor, the contractor rule ended not deleted, bill-to → bill-to customer, approver → anyone) ✓, written as `order_role_type` rows and without the order kind ~; Marcos's fact row "as a contractor" ✗ (hat vs standing role), the split left out as "the split doesn't happen" ~ (the facts stay, the check flags): stays 3; (b) and (c) still to retest. Florist: the rule row and its after-the-fact check, unprompted (Q1 had said "doesn't do anything"); Q3: stored the taker rule as a role row (question worded ambiguously, retest); Q4: hard-coded taker not seen as a rule, TAKEN_BY read as the client; ops manager: dated rule and after-the-fact check unprompted, but cardinality put in the rule table
- **Every price change a typed row, on the order or one line (not a column per charge; the six top types, the sign from the type)**
  - 2026-11-04 round Q7 (Juguetería Nogal, maintenance): the 10% on line 1, delivery and the Mallorca SURCHARGE on the order, IVA on the order, cold ✓; IVA written 12 for 21 ✗ (slip), the sign from the type unsaid; (b) merged charges lose which is which ✓, but a column on the order can't hold a one-line discount and a new kind needs a new column, unsaid: stays 4.
  - 2026-10-28 recall 1 (Floristería Brisa): the rush SURCHARGE, the delivery shipping, the card FEE, cold; the six named right after Claude's FLOUTS slip (not counted); the card fee on the order with its why, once the wording was fixed (3 → 4).
  - 2026-10-27 round Q1 (Vivero Alba): the six named cold (FLOUTS), the van typed shipping cold; the 5% rush typed MISCELLANEOUS, not SURCHARGE (stays 3). R1 (Olmo e-mail): the van typed shipping, cold (2 → 3). Q3 (Llano): normal delivery typed FEE a third time; the rush, discounts and tax right; a tax_per_line column proposed.
  - 2026-10-27 recall 1 (Tostadero Luna): normal delivery typed FEE, surcharge, fee and discount right, the six not named (3 → 2). Q1 Harina Norte: two rows on the order, typed, cold; the plain delivery typed SURCHARGE, not SHIPPING_AND_HANDLING ✗ (retest the six)
- **An amount or a percentage: the amount the total charged, the percentage of the value before any adjustment, discounts as adjustments by convention**
  - 2026-11-10 round Q5, short, live (Joyería Plata, order 650): three rows ✓, the base before any adjustment ✓, the why (no order of application is stored, so each percentage takes the untouched base) ✓ cold: 3 → 4.
  - 2026-11-02 round Q5 (Floristería Alba, order 150): the line discount as the 40 total, 10% of the 340 source, total 278, and the why (no order of application stored), all cold (3 → 4). undefined
- **Sales tax: a dated rate per boundary and optional category, copied onto the order**
  - 2026-11-21 round Q4, short (Tienda Valle, order 910): the three rates with their boundaries and dates ✓ (11-20's missing boundary fixed), places add ✓ cold, the oil 2 + 1 without the 6 ✓ (applied, the rule unsaid); the pan given only 1 ✗ (Roca's 6 dropped: 7 due), no adjustment rows ~ (stays 2).
- **A status is a dated row on the order or one line, the latest is current; a stored status copies a fact (shipment, invoice), and the fact wins**
  - 2026-11-03 round Q2 (Tienda Coral, sales order 220): APPROVED on the order, SHIPPED on the lamps line, BACKORDERED on the chairs line by Tuesday ✓ (the 11-02 skipped wait, cold); the chairs' SHIPPED a new row, old rows untouched, the latest current ✓; "which wins if the shipments disagree" left unanswered (the fact wins, shown cold on 11-02 Q2): 3 → 4.
  - 2026-11-01 round Q2 (Hotel Mar, order 91): APPROVED on the order, CANCELLED and SHIPPED on their lines, the latest current, all cold; round Q3 (Mercado Lume, order 75): the invoice the fact and the guards ✓, statuses with no fact behind them the truth ✓, but "both right, leave it as a snapshot" ✗ (fix the copy): stays 3.
  - 2026-10-31 round Q2 (Mercado Lume, order 70): the backorder a status, not an association, cold; but on the order, not the line, and ORDER_BACKORDERED not named. Round Q1: a dated history, the latest current, "a copy from the fact", the live truth in shipments and invoices ✓.
  - 2026-10-30 round Q1 (order 52): APPROVED on the order ✓; the line's backorder made an item association ✗
  - 2026-11-02 round Q2 (Panadería Trigo, order 120): the shipments trusted, the wrong SHIPPED copy removed with its why, cold (the 11-01 slip fixed); round Q3 (Ferretería Nudo, order 130): the drills' wait on line 2 not written at all (stays 3). undefined
- **A term is an agreed condition, not money: one bare value read through its type (or none), on the order or one line**
  - 2026-11-17 round 11-16 Q6, short, maintenance (Café Duna, PO 830): the four rows cold ✓ (term on line 1, percentage adjustment on line 2, term and shipping adjustment on the order); the why given as a unit test (money vs other numbers), not the effect (changes what the order costs or not), which misfiles a money penalty: 4 → 3.
  - 2026-11-03 round Q1 (Pastelería Nube, purchase order 210): delivery within 5 days on the boxes line ✓, the late-ribbon 10% a term on the ribbon line ✓ ("applied somewhere else if true"), the regular-customer 2% a DISCOUNT percentage on the order ✓, all cold: 3 → 4.
  - 2026-11-02 round Q1 (Quesería Valle, purchase order 40): the late-milk penalty filed as a SURCHARGE percentage on line 1 ✗ ("I don't know how to model the condition": the type is the condition); delivery within 2 days put on the order, not the milk line ✗; no-returns on line 2 ✓; transport SHIPPING_AND_HANDLING 25 on the order ✓; the days read from the type's name ✓ (first 3 → 2, back to 3 after the user's pushback: the card's "besides money" taught the misfile; the delivery line slip keeps it off 4). undefined
- **Item association: a sales line filled by purchase lines (through the subtypes, no quantity)**
  - 2026-11-04 round Q1 (Vinos Altamar, sales orders 300 and 301, purchase orders 95 and 96): three line-to-line rows, no quantity, cold ✓ (called "product association", purchase → sales instead of the book's sales → purchase: slips); "how many of 95 are Mirador's" can't be answered, a quantity plus balancing guards would be needed ✓ (point 17's agreed design; Claude's key read 18 off the sales line, an allocation the model doesn't store, conceded); a purchase_order_id on the sales order loses the line and a second purchase per order (300 needs 95 and 96) ✓ cold: 3 → 4.
  - 2026-11-03 round Q3 (Distribuciones Faro, sales orders 230 and 231, purchase order 88): association rows between purchase line and sales line, no quantity, many-to-many both ways ✓ (the 11-02 "owned by the purchase line" fixed); the two rows not counted out; Hotel Brisa's 10 not read from its sales line ✗; the colleague's purchase_order_id on the sales order read as a column on the sales line, so the order-level loss (which line, a second purchase per order) missed ✗: stays 3.
  - 2026-11-02 round Q3 (Ferretería Nudo, orders 130 and 55): no quantity on the link ✓, but the link "owned by the purchase line" and pointing at the sales order, not a row of its own between the two lines ✗ (4 → 3). undefined
- **A need before any order: whose (CUSTOMER or INTERNAL) and what kind (PRODUCT or WORK) as two independent columns, broken into parts, needed at a facility**
  - 2026-11-20 round Q4, short (Granja Prado, troughs): INTERNAL, PRODUCT, created, required by, budget, reason, the barn as the facility ✓ cold, **quantity 3 ✓** (the fourth time lucky); the description on `product_requirement` again ✗; Inés OWNER ✓ but cued by (b)'s wording (Claude's), an invented "Answerer" type beside it ~, the role undated ~; (b) the barn is a facility, a role holder is a party, the barn goes on the need's facility ✓ cold: stays 3.
  - 2026-11-18 round Q1, short (Panadería Sol, ovens): INTERNAL, PRODUCT, reason, created 3 Mar, by 1 Jul, budget, the Granada bakery as the facility ✓ cold (the 11-17 misses fixed, no teach first); quantity 2 missing ✗ (third time); the description put on the product subtype ~; unasked: the bakery as REQUESTER ✗ (a facility is a place, not a party), "order roles" for requirement roles ~; (b) the address changes and the need points wrong ✓, one address can hold several facilities ✓ cold: 2 → 3.
  - 2026-11-17 round 11-16 Q1, short, reinforce (Clínica Vega, couches): facility and OWNER vs APPROVER right after the teach (with help); INTERNAL, creation date, reason missing; (b) the loss unnamed: stays 2.
  - 2026-11-15 round Q1, short, reinforce (Hoteles Brisa, mattresses): tags, quantity, dates, budget ✓; Marta REQUESTER a role row ✓; Luis typed APPROVER for OWNER ✗; the Cádiz facility missing again ✗; (b) the filter and its cost ✓: stays 2.
  - 2026-11-14 round Q2, short (Clínica Arén: scanner, hearing checks): INTERNAL + product and CUSTOMER tags ✓ cold; Dr. Sanz and Residencia Olmo not written (no requirement role rows) ✗, the Gijón facility missing on the scanner ✗ (Oviedo ✓), the hearing checks called "service" (WORK) ~, 1 Feb as the creation date ~, quantity 1 dropped again; (b) the filters not written ✗, the multiplication ✓ but counted as columns again ✗ (one column, values): 3 → 2.
  - 2026-11-13 round Q1, short (Hotel Brezo: Laredo towels, Congresos Mar's stage): INTERNAL + PRODUCT and CUSTOMER + WORK as two separate tags ✓ cold, the dates and budget ✓; the Laredo hotel put as the towels' party (a facility) ✗, Congresos Mar as a party column (a requirement role) ✗, quantity 200 dropped (slip). (b), reworded after Claude's unclear first version (Claude's share, not counted): a new origin or kind needs one new value per value on the other side ✓; "the proposal adds them as columns" ✗ (it is one column); the query cost and the lost independence not named
- **Desired features, not a product: the product optional on the product subtype, the features Ch 3's, each must-have or optional**
  - 2026-11-17 round 11-16 Q4, short (Muebles Roble, desk chairs): must vs nice ✓ cold, the product subtype with no product ✓; "model" filed as an optional feature ✗, the Valencia office missing ✗; (b) product set, features kept ✓, the why as history only ~: stays 3.
  - 2026-11-15 round Q2, short (Fitness Norte, treadmills): CUSTOMER + PRODUCT at the Bilbao gym ✓, a feature row per wish off the need ✓, the why (any product that satisfies them) ✓ cold; must vs nice not written ✗, the product subtype unnamed ~: 0 → 3
- **The commitment: how much of an order line goes to a need (an allocation, not an order), never more than the need**
  - 2026-11-14 round Q3, short (Colegio Faro, POs 410 and 415, 300 chairs): PO 410 line 2 → 200 and PO 415 line 1 → 100 ✓ cold (the cap and the line, the 11-13 misses), the desks line left out ✓, the need with its quantity and facility ✓; (b) yes, 50 uncommitted ✓, "on stock" ~ (ordered, not stock), the new commitment row to the library need not written (the question's "what row says so" read as what shows it's free; Claude's share about half): 3 → 4.
  - 2026-11-13 round Q2, short (Hotel Brezo, POs 95 and 97 for 200 towels): two commitment rows, 120 ✓, 100 ✗ (80: the need is 200, the check catches 220), written per order, not line 1 (~); (b) the promise and the allocation are two facts, one value can't hold both ✓ cold; the supplier and price on the order not named
- **Who answers for a need and where it stands: dated roles (OWNER set per requirement, a part's may differ) and a status history**
  - 2026-11-17 round 11-16 Q2, short (Museo Alba, exhibition room): each role and status on its own requirement ✓ cold, a FULFILLED row written on the room ✓; roles undated ✗, the why unanswered ✗: 2 → 3.
  - 2026-11-15 round Q4, short (Colegio Mar, hall refit): both OWNER ✓ (roles warm after Q1), undated ✗; the refit's APPROVED put on the lighting ✗; the lighting FULFILLED on 1 Mar ✓, the status a copy of the work effort's fact ✓ unprompted; the refit done? unanswered ✗: 0 → 2
- **A request typed by what it asks (information, a proposal, prices), its items carrying needs, no product, many to many; a need younger than its request is a soft rule**
  - 2026-12-03 round Q1(b), short (Librería Olmo): RFP for the approach ✓ cold; their price question typed "request for product" ✗ (RFQ, a request for quote: the name missed a second time); "they chose the lines" ~ (11-20's who-picks framing, half back): stays 3.
  - 2026-12-02 round Q1, short (Hotel Mirador, cold): RFP named ✓, request date and answers-due date on the request ✓, three responding parties ✓ (unasked); (b) RFP vs RFQ the right way round ✓ (the 11-22 swap fixed), but the type not named ✗, and "prices on their catalogue" ~ (stays 3).
  - 2026-11-22 round Q2, short (Gimnasio Roble, cold): quantity 12 on the item ✓ and answers due on the request ✓ (both fixed), the need tied ✓; the type left off (a) ~; (b) RFI ✓ "not asking for a price", then RFQ and RFP described in reverse ✗ (stays 3).
  - 2026-11-21 round Q1, short (Escuela Brisa): RFQ for prices ✓ and RFP for the Wi-Fi ✓ cold, required-by on the item ✓, the item tied to the need ✓, responding parties named unprompted ✓; the 40 only in the description (no quantity) ~, the answers-due date on the item (it is the request's) ✗, the type's why "the vendor picked the products" (true of the RFQ too) half, "a solution" ✓ (2 → 3).
  - 2026-11-20 round Q1, short (Hostal Ola): RFP for a price request ✗, its why "the vendor chooses the product" (true of every type: no request item names a product); the item carries the need through `requirement_request` ✓, no product ✓, the request and response dates ✓; the required-by put on the request, the quantity only in the description ~; one need written as two items, one per supplier ✗
- **Who a request went to, through which contact mechanism and when (several when we shop around, one when it comes in: the part of us that answers), and who else takes part**
  - 2026-11-21 round Q2, short (Taller Sierra, request 15; not cold: Q1's discussion covered responding parties): both responding party rows with party, mechanism and date sent ✓, Lucía a role row ✓ ("sender" for ORIGINATOR ~); (b) the description and quantity repeated per supplier ✓, the quotes no longer answering one item unsaid (2 → 3, capped).
  - 2026-11-20 round Q1, short (Hostal Ola): party, mechanism and date sent all named ✓, but hung on the request items, one item per supplier ✗; (b) a column loses shopping around ✓; "request-by: us" as a column, not an ORIGINATOR role row ~
- **A quote is a firm offer, valid between two dates, issued by one party and given to another; proposal vs product quote: same shape, who chose what goes on the lines**
  - 2026-12-08 round Q3, short (Rótulos Faro, Cafetería Luna): issuer us and receiver Luna ✓, a quantity on every item ✓ (missed 12-03 and 12-07) with the why ✓ cold (our offer may differ from the ask); the quantities written 1 and 1, not 3 and 200 ✗ (shared: the wording gave only the asked quantities; 1 invents a number as much as copying would); valid thru 12 May for an inclusive 12 May ~ (again); "quote for product", PRODUCT_QUOTE not named ~; no item tied to its request item ~: stays 3.
  - 2026-12-07 round Q5, short (Muebles Roble, Hostal Brisa): PRODUCT_QUOTE by name ✓ (12-03 fixed), issuer us and receiver the Hostal ✓ (12-03 slip fixed), the item tied to its request item ✓; (b) PROPOSAL, who chose the lines (product or work) ✓ cold; one item only, priced 300 for the chair, the tables missing, no quantity ✗ (second time); valid thru 3 Mar for an inclusive 3 Mar ~: stays 3.
  - 2026-12-03 round Q1, short (Imprenta Sauce, Librería Olmo): "quote for product" for their product ✓ by meaning, PRODUCT_QUOTE not named ~; (b) PROPOSAL when we set the approach ✓ cold; issuer us ✓, valid from 2027-02-12 and thru 2027-03-13 exclusive ✓, Lucía PREPARER ✓, the price on the item tied to the request item ✓ (unasked, cold); receiver written as Imprenta Sauce (us) for Librería Olmo ✗ (slip), the item's quantity 500 missing ~, the product "copy" for A5 print ~, no issue date ~: 2 → 3.
  - 2026-12-02 round Q2, short (Estudio Cobalto, cold): issuer and receiver as columns only ✓ (the 11-22 doubling fixed), issue and valid from ✓, valid thru 2027-07-01 exclusive ✓ (second time cold), Nora PREPARER ✓; our three-phase plan typed PRODUCT_QUOTE ✗ (a PROPOSAL); (b) the RFI answer called a "quote for information" ✗ again, and read as catalogue prices (they asked which services) ✗ (3 → 2).
  - 2026-11-22 round Q3, short (Muebles Haya, cold): valid thru 2027-06-01 exclusive ✓ (first time), issuer and receiver ✓, product quote and its why ✓, proposal ✓; a "quote for information" type invented ✗, issuer and receiver repeated as roles ✗ (unasked) (2 → 3).
  - 2026-11-21 round Q3, short (Pinturas Vega, we the issuer): PROPOSAL ✓, issuer us and receiver Hotel Mar ✓, issue and valid from ✓; valid thru 30 Jun for "up to and including 30 Jun" ✗ (exclusive: 1 Jul), again; (b) a new quote row ✓, its type not named, "they proposed the approach" unclear on who chose the lines; unasked item: the job as a product ×2 at 2400 each (stays 2).
  - 2026-11-20 round Q2, short (Colchones Duna): issuer and receiver columns, the issue and valid-from dates ✓; Sara as PREPARER and CONTACT, one party in two rows ✓ (the warm-up miss fixed); the why, one each and required vs roles that can be many ✓ cold ("optional" implied, not said); valid thru 31 Mar for "up to and including 31 Mar" ✗ (2027-04-01), no quote type ✗, Duna labelled "customer" ~
- **A quote item prices a product or a work effort (the arc), names its own product (it may differ from the need), may answer a request item; terms on the quote or one item**
  - 2026-12-13 round Q4, short (Cristalería Tejo, cold): the job a work effort at €1,800, the panes a product ✓; payment days on the quote, warranty 60 months on the job item, no dates on the terms ✓ (the 12-07b slip fixed); why: not in the catalogue, priced whole ✓, but "human labour" and "can't be quantified" given as reasons ✗ (a service can be a product): stays 3.
  - 2026-12-07b round Q2, short (Talleres Vega, cold): PAYMENT_DUE_DAYS 30 on the quote, WARRANTY_MONTHS 24 on the pads item ✓ and why (on the quote it would cover the fitting) ✓; fitting a work effort, pads a product ✓ named, the why not given ✗; both terms dated with the quote's validity ✗ (a quote term has no dates; the warranty runs from delivery); the pads' €35 left out (slip ~): stays 3.
  - 2026-12-02 round Q2, short (Estudio Cobalto, unasked): one item, €9,000, pricing a work effort (the arc) ✓ cold, tied to the request item ✓.
  - 2026-11-20 round Q2, short (Colchones Duna): the product, quantity, unit price and `request_item_id` to the request item (not the need) ✓ cold, the warm-up miss fixed
- **Acceptance: an order line accepts one quote item within its validity and keeps its own price and quantity; competing answers; a quote older than its request is a soft rule**
  - 2026-11-20 round Q3, short (PO 870): line 1 with `quote_item_id`, the price copied from the quote ✓ (the €180 left as "?", from Q2), line 2 unlinked ✓; the as-of test written out `valid_from <= order_date and order_date < valid_thru`, flagged not blocked, inverted for the data-quality query ✓ cold; the case's dates not filled in ~
- **An agreement is a contract for a period, typed (sales and purchase under product, employment, other), its parties in roles, not columns; it may formalize a party relationship, whose two ends must then play roles, starting while it's current but free to outlive it**
  - 2026-12-02 round Q3, short (Cafés Lumbre, first test, cold): from 2027-02-01, thru 2028-02-01 exclusive ✓, signed 2027-01-15 ✓, the customer relationship as optional context ✓; us SUPPLIER, Hotel Alba CUSTOMER, Pilar a role row ("signer") ✓; no agreement type ✗; (b) more than two parties ✓, put through the relationship (two ends) rather than columns ~ (0 → 3)
- **Applicability: which customers, products and places an item covers, each an optional list matched against the order (placer or bill-to, the line's product, the ship-to at any depth); nothing of a kind listed means no limit**
  - 2026-12-07b round Q4, short (Harinas Lince, agreement 610, cold): Murcia and bread flour rows on clause 1 ✓ (the 12-03b product miss fixed), clause 2 none = no limit ✓, the component on the program ✓ but no €14 or BASE_PRICE ~; (b) product and zone matched, suggested not enforced ✓, but the ship-to as the source and its walk up to Murcia, the customer role and the order date not said ✗: stays 3.
  - 2026-12-03b round Q1, short (Aceites Olivar, cold): Andalucía on the tins program ✓, none of a kind = no limit ✓ cold; no product applicability rows (the product only on the price component) ~
- **An addendum changes the whole agreement or one item (the arc), takes effect while its agreement is in force; no effective date means a draft, not yet in force**
  - 2026-12-08 round Q1, short (Lácteos Brisa, agreement 820): row 1 on clause 3, row 2 on the whole agreement ✓ cold (the twice-missed target fixed), created and effective dates ✓, the extension a draft with no effective date ✓, (b) still 31 Dec 2027 until signed ✓; the new €0.38 as a new price component on the program, the old one closed ✓ (unasked, the full version's c); the text holds the old value only ~, agreement 820 not named on row 2 ~ (one agreement in play): 2 → 3.
  - 2026-12-07 round Q3, short (Cafés Molino, agreement 310): created 14 Mar and effective 1 Apr ✓, the early end a draft with no effective date ✓, the old value in the text ✓, (b) still 31 Dec because unsigned ✓ cold, the change applied only once in force ✓ (the 12-03b ✗✗ fixed); neither row names what it changes (clause 2 or agreement 310) ✗ again: stays 2.
  - 2026-12-03b round Q2, short (Panadería Trigo, cold): two addendum rows and the why (history) ✓; created 1 Jun for 10 May, no effective dates, no clause or agreement named ✗; the extension applied now by copying the agreement row and repointing its children ✗✗
- **Terms on the agreement or one item, typed from the shared TERM TYPE list whose top rows are the five kinds; a term's dates sit inside its agreement's; a threshold is cumulative over its dates across every line the item governs**
  - 2026-12-07 round Q4, short (Envases Lumen, agreement 470): rebate an INCENTIVE ✓, the cap a THRESHOLD with its own quarter dates ✓ (thru written 2028-04-01 for 2027-04-01, a slip; (b) shows it), the audit a new type ✓, (b) not broken, April outside the cap’s dates ✓ cold (all three 12-03b misses fixed); no row says what it sits on (the cap on clause 1) ✗; the audit filed under FINANCIAL ~ (no money in it: LEGAL or OTHER): 2 → 3.
  - 2026-12-03b round Q3, short (Transportes Cierzo, cold): payment term ✓, the cap on clause 2 and cumulative across orders ✓; the cap dated the whole year and its end not tied to the thru date ✗; rebate typed a non-performance penalty ✗; the no-compete left out for want of a type ✗

## Section 0 answers

## Submodel 1 exam (2026-10-23)

**Q1 (Remember): purchase order 7, Acme, Denver and Boston lines, Joe phoned it in.** Taker:
`order_role` TAKEN_BY → Acme, on the order (right; said the rule table "doesn't do anything":
it stores nothing here, but its check needs Acme to hold SUPPLIER). Boston: the line's
`order_item_contact_mechanism` → the office address (right, purpose not named); **missed the
ship-to hat**, `order_item_role` SHIP_TO → the Boston office. Phone: `order_contact_mechanism`
(right). Price: `order_item`'s snapshot (right). Line roles missed for the second time today
(the explode test's S).

**Reinforce (roles), the florist:** florist TAKEN_BY ("seller") in `order_role`, rule (SALES,
TAKEN_BY) → INTERNAL_ORGANIZATION checked after the fact (right, unprompted); bouquet on the line,
price snapshot (right); the mother as `order_item_role` SHIP_TO + `order_item_contact_mechanism`,
same level, after a guiding question (right; reasoned "either level for one line": corrected,
ship-to is a line fact by design); bill-to in `order_role` (right). Missed: PLACED_BY, the
billing address on `order_contact_mechanism`, purposes.

**Q2 (Understand): Hilda's three baskets to Ana, Bea (same apartment) and Carla, against a
teammate's ship-to columns on `order`.** What breaks: "only one place gets the order" (half: one
recipient *and* one address; the shared apartment shows the who breaks even where the where
holds, and "place" is the who/where blur again). Agreed design: SHIP_TO as a role on the line
(right, unprompted, first time today). Said "per product (or feature)": it's per line, so three
baskets of one product need three lines; a feature line follows its parent. Missed: the line's
address (`order_item_contact_mechanism`, Ana's and Bea's lines on the same address row: two
who's, one where) and the why (one bill, many destinations; hats as rows, not columns).
Score: 2.

**Reinforce (who and where), Contoso's 20 laptops:** PLACED_BY Contoso, TAKEN_BY us, BILL_TO
Fabrikam in `order_role`; Fabrikam's 1 Market Street on `order_contact_mechanism` with a billing
purpose (right, purpose named unprompted); two lines, 12 and 8, each with `order_item_role`
SHIP_TO Contoso and `order_item_contact_mechanism` to its office's address, one who and two
wheres (right, unprompted); the address reached through the office's facility contact mechanism
(right). Missed: Priya's e-mail as the order's ORDER_PLACING mechanism. Wondered whether
serialized laptops need a line each: no, the line orders the catalogue product; serial numbers
live on inventory items and meet the order at shipment (Ch 3's catalogue vs physical instance).
Score: 3.

**Q3 (Analyze): seven facts around the Contoso order, where each lives.** 1, Fabrikam at 1
Market Street: party contact mechanism, plus the head office facility to the address (right).
2, the invoice address on this order: `order_contact_mechanism` BILLING, with BILL_TO Fabrikam
(right). 3, $1,150: the line's price snapshot (right). 4, Priya works for Contoso: "employment?"
(half: a party relationship, but EMPLOYMENT is employee to *internal* organization; a customer's
staff is an ORGANIZATION CONTACT RELATIONSHIP, Priya-as-CONTACT to Contoso-as-CUSTOMER, drawn
Contoso to Priya, reversed). 5, only internal organizations take a sales order: a PLACED_BY role
row (wrong twice: the hat is TAKEN_BY, and the fact is a rule, `order_role_rule`; blame split,
Claude worded it "only one of our internal organizations", which also reads as one taker per
order, a check query). 6, serial LX-4471: "shipments" (half: the serial lives on Ch 3's
inventory item, the shipment links it to the Austin line; not on the order, right). 7, the
Denver front desk phone: a receiver role for the courier, an order-level mechanism, and an
employment between courier and Contoso (wrong: `order_item_contact_mechanism` on the Denver
line, purpose DELIVERY_CONTACT; no party needed, the carrier is Ch 5's). Whys mostly not given.
Score: 2.

**Q4 (Evaluate): a teammate's sketch, five points.** 1, two order tables: repetition of dates,
quantity and price (half: the small cost; the big one is every child table, roles, contact
mechanisms, status, terms, adjustments, doubled or arced, and no single place for "all orders";
fix not named: one `order` with the kind and subtypes). 2, ship-to address and phone columns:
one of each, no second destination or delivery contact (right; missed the single `customer_id`
who, no bill-to or placer, and the phone with no purpose; fix not named). 3, price looked up
live: past orders drift (right). 4, lines on the product, not the unit: fine, which unit is
decided at shipment (right, unprompted). 5, `taken_by = 'Northwind'`: read TAKEN_BY as the
client and blamed the wording (wrong: on a sale the taker is us; the flaw is a rule hard-coded in
the schema, broken by a second internal organization and undatable; fix: an `order_role_rule`
row, checked by a query; the wording was clear, the blame is the user's). Score: 2.

**Reinforce (rules beside facts), the ops manager's four notes:** 1, salespeople employees only
from 2027: thru-date the CONTRACTOR rule at 2027-01-01 (exclusive), older orders still pass
because they fall inside its dates (right, unprompted); called the hat PLACED_BY (wrong:
SALESPERSON), and proposed a new EMPLOYEE row that already exists. 2, exactly one bill-to: an
`order_role_rule` row (wrong: a rule row says which standing role a hat needs, not how many;
cardinality is a check query, as the seed's second bill-to shows). 3, Ana the salesperson on
12580: a role row, flagged after the fact if she lacks EMPLOYEE (right), but again as PLACED_BY.
4, ship to anyone: no rule row, so nothing is flagged (right). Rules: 3. Hats: the salesperson
filed as the placer twice, minutes after "the buyer places, the seller takes".

**Reinforce (hats and wheres), 2026-10-24, Lena's copier purchase from Globex:** PLACED_BY
Northwind (internal organization), APPROVER Dana, BILL_TO Northwind, two lines (2 and 1
copiers), SHIP_TO Northwind and a SHIPPING address on each line (right). Lena filed as
SALESPERSON (wrong, third time: she keyed it in, ENTERED_BY; a purchase credits no sale).
TAKEN_BY Globex missed. Order kind never stated. Placing and taking e-mails missed (again).
HQ address on the order with no purpose (BILLING). Denver's front desk phone on the order
(again: the Denver line's DELIVERY_CONTACT). Sara (END_USER) and TechFix (INSTALLER) missed on
the Denver line; TechFix sent to work effort instead (the job is Ch 6's, the hat is the line's).
Left out: the e-mail as a communication event (fair), Marco not mentioned (fine: Globex's
organization contact, Ch 2). Asked about a subcontractor relationship (not needed: neither end
is ours). Score: 2.

## Submodel 1 round (2026-10-24)

**R1 (Apply): purchase order 9, Acme buys 500 reams from Paperco; Lin keys it in, Raj signs
it off, the invoice goes to Acme.** PLACED_BY Acme (internal organization), TAKEN_BY Paperco,
BILL_TO Acme (internal organization), Lin as "Captured By" (the hat right, ENTERED_BY's name
forgotten), Raj as approver (right). Direction flipped right on a purchase, the person who
keys the order kept off PLACED_BY, point 7's internal-organization rule named unprompted.
The line (copy paper, 500) given though not asked. Score: 4 for the order hats; the row
goes 2 → 3, with the line hats and SALESPERSON left to retest.

**R2 (Apply): Greenleaf sells Hotel Sol palms and soil; the soil goes to Verde SL, which also
uses it; Marta and Joel split the sale 70/30.** SALESPERSON twice on the order with the
70/30 shares (right, cold), SHIP_TO per line (right, cold), and both line addresses with the
SHIPPING purpose though not asked. Missed: END_USER for Verde SL on line 2 (it receives and
uses, two hats). Score: 3. The row stays at 3; SALESPERSON is at 4, END_USER to retest.

**R3 (Apply): the same order, placed from orders@hotelsol.es; for line 2 the driver rings
Verde SL's site mobile first.** The e-mail on `order_contact_mechanism` with a placing
purpose ("issuer", tied to the placed-by hat unprompted) and the mobile on
`order_item_contact_mechanism` as DELIVERY_CONTACT, both cold: the two 10-23 misses (the
placing e-mail at Contoso, the delivery contact on the order in Q3) not repeated. Score: 4;
the wheres row goes 2 → 3 (billing address not retested).

**R4 (Evaluate): two separate tables, `sales_order` and `purchase_order`, no shared order;
what doubles besides the columns?** "Everything that hangs off an order repeats": the
participants, the contact mechanisms, status, connected twice and maybe built twice; and the
other side weighed, "specific only gains readability and a true FK", unprompted. The 10-23
Q4 miss (judged by repeated columns only) not repeated. Not named: the line itself and all
that hangs off it (item roles, item mechanisms, the ordered-for lines), and "every order a
party is in" becoming a union; dates and types are columns, not doubled tables. Score: 3; the
row goes 2 → 3.

## Submodel 1 round (2026-10-25)

**Q2 (Apply): order 31, Ofisur sells desks to Grupo Lema, which places and pays; the invoice
to Calle Mayor 5; line 1, Norte Logística receives and uses 20; line 2, Norte receives 10 for
its tenant Studio Vela.** First asked "who are we?": the wording ("in Ofisur's system")
hinted rather than said, Claude's blame. Then: the sales kind, PLACED_BY and BILL_TO Grupo
Lema, TAKEN_BY Ofisur, the billing address on `order_contact_mechanism` with BILLING; line 1
SHIP_TO and END_USER both for Norte Logística (R2's END_USER miss fixed), line 2 SHIP_TO
Norte and END_USER Studio Vela; SHIPPING per line. All cold. Not asked: both lines link one
address row. Score: 4. Roles 3 → 4, wheres 3 → 4 (the billing address retested, the florist
miss fixed).

## Submodel 2 exam (2026-10-26)

**Q1 (Remember): Harina Norte's order 40, 20 sacks of flour at €30, a 5% loyalty discount
and a €25 delivery charge on the whole order.** Two independent `order_adjustment` rows,
both on the order and not the line (right); the discount typed DISCOUNT with a 5 percentage
(right; LOYALTY_DISCOUNT under it not named, not needed); the delivery stored as a 25 amount
(right) but typed SURCHARGE ✗: a plain delivery charge is SHIPPING_AND_HANDLING (FREIGHT
under it). Blame about 80/20 the user's: the six top types name shipping and handling, but
Table 4.8, seen this morning, files a delivery *outside the normal area* under SURCHARGE.
Score: 3. Typed rows 0 → 3; amount or percentage: the split right, its points (the total,
the base, the convention) untested.

## Gaps log
- 2026-10-23, Q1: who vs where on a line. Gave the ship-to address, not the ship-to party
  (`order_item_role`). Same gap as card 10's S. Reinforce.
- 2026-10-23, florist: line-level ship-to right after a nudge; missed the placer and the
  billing address (where follows the bill-to hat to the order), and named no purposes.
- 2026-10-23, Q2: ship-to hat on the line unprompted (progress), but the line's address
  dropped this time, and the breakage described as "one place": who and where still blur.
  Destination is per line, not per product. No why given. Reinforce.
- 2026-10-23, Contoso reinforce: who and where both on each line, unprompted, split per line.
  Roles to 3. Still open: the placing mechanism on the order (Priya's e-mail missed), and
  catalogue product vs serialized instance on a line (asked, explained).
- 2026-10-23, Q3: a rule stored as a role row (fact 5), and a line-level delivery contact put
  on the order with an invented courier role (fact 7). Priya as employment, not an organization
  contact, direction reversed (Ch 2). Whys mostly missing. Reinforce rules beside facts and
  the line's wheres beyond shipping.
- 2026-10-23, Q4: TAKEN_BY read as the client minutes after it was explained, and a hard-coded
  rule not seen as one: rules beside facts down to 2. Two order tables judged by repeated
  columns, not by doubled child tables. Fixes rarely named.
- 2026-10-23, ops manager reinforce: dated rules and the after-the-fact check right, unprompted
  (rules back to 3); cardinality put in the rule table. SALESPERSON filed as PLACED_BY twice:
  the placer / taker / salesperson trio is a gap (roles down to 2). Reinforce.
- 2026-10-24, R2 (Greenleaf): one party that receives and uses got only SHIP_TO; END_USER
  missed. A party doing two things on a line needs two role rows.
- 2026-10-24, Lena's copiers: SALESPERSON misfiled a third time (now for the person who keyed
  it in), TAKEN_BY missed on a purchase, order kind unstated. Wheres: the delivery contact on
  the order again, placing e-mail missed again, purposes dropped at the order level. The
  line's other hats (END_USER, INSTALLER) unknown. Roles and wheres stay at 2.
Misunderstandings and reinforce attempts, oldest first.

### 2026-10-26: question round Q6, Submodel 1 (Nevada Sports order 77: Javier in Madrid, a Pico €300, the optional binding mount €20, a one-off engraving of his name at an agreed €12, not in the catalogue)
- Key: three order items. Line 1 names the Pico (product), unit price 300. Line 2 names the
  binding mount (feature), ordered for line 1, 20. Line 3 names neither, its description says
  "engraving: Javier", 12, ordered for line 1 (it's on that board). Prices live on the lines,
  agreed snapshots; the price components say what we'd charge, and the engraving has none.
  The €330 rise changes nothing on order 77.
- Answer: (1) catalogue rows instead of order items ✗ (product, features, applicability
  OPTIONAL); the engraving made a feature with an applicability row ✗ (a one-off pollutes the
  catalogue; the description line is the book's answer); the mount a feature "since it is
  optional" (the reason is off: optional is the applicability type). Ordered for not named.
  (2) prices on `price_component` ✗ (that's the list; the agreed price is on the line).
  (3) nothing changes, snapshot on the order item ✓, which contradicts (2). Score: 2. The line
  row 3 → 2: order items vs catalogue, the description line and ordered for to reinforce.

### 2026-10-27: session recall 1, Submodel 2 (Tostadero Luna, €400 of beans to a café in Zaragoza: €8 normal van delivery, €12 extra outside the usual zone, €2.50 order processing, 5% off for three years as a customer)
- Key: the six top types are DISCOUNT, SURCHARGE, SALES_TAX, SHIPPING_AND_HANDLING, FEE and
  MISCELLANEOUS_CHARGE. (1) SHIPPING_AND_HANDLING (it pays for moving the goods); (2) SURCHARGE
  (an extra on top of the normal, like the book's out-of-area delivery); (3) FEE; (4) DISCOUNT
  (a loyalty discount). All four go on the order, and none on a line. Rows 1–3 hold an amount
  and row 4 a percentage of the €400.
- Answer: (1) FEE ✗, the delivery mis-typed again (it was SURCHARGE in Q1); (2) SURCHARGE ✓;
  (3) FEE ✓; (4) DISCOUNT ✓. The six not named; the level and amount vs percentage not
  answered. Score: 2. Typed rows 3 → 2: the delivery has gone wrong twice, in two different
  ways. Test: "what is the charge paying for?" Moving the goods means SHIPPING_AND_HANDLING.

### 2026-10-27: session recall 2, Submodel 1 (Ciclos Brava: Lucía orders a Turia bike listed at €900, its optional rear rack €40, a one-off hand-painted club logo on the frame at an agreed €60; the Turia's list price rises to €950 a week later)
- Key: three order items. Line 1 names the Turia (product), unit price 900. Line 2 names the
  rack (feature), ordered for line 1, 40. Line 3 names neither: its description says what it
  is ("hand-painted club logo"), 60, ordered for line 1 (it's on that frame). Each price is the
  line's unit price, an agreed snapshot. The rise to €950 changes nothing on the order.
- Answer: order items this time, not catalogue rows ✓ (the slip from order 77 fixed);
  product, feature and neither ✓; the rack "linked to the product" (a guess) ✗: it's linked to
  the bike's line, through ordered for; the painting's description and its ordered for missed;
  prices on the order as a snapshot ✓ (on each line, as its unit price); the rise changes
  nothing ✓. Score: 3. The line row 2 → 3; ordered for (one line to another) still to reinforce.

### 2026-10-27: session recall 3, Submodel 2 (Harinera Sur to Panadería Olmo: 10 bags of yeast at €4, 20 boxes of flour at €15; €1 off each box, 10% off the order, €12 for delivery outside the usual zone)
- Key: three rows. DISCOUNT on line 2, amount 20.00 (the total charged, never the €1 per
  unit); DISCOUNT on the order, percentage 10; SURCHARGE on the order, amount 12.00. Line 2's
  unit price stays 15: the unit price is before discounts, and the discount is an adjustment
  so that reports can see it. The 10% is taken from the value before any adjustment, 340, so
  it's 34. Total: 340 − 20 − 34 + 12 = 298.
- Answer: types, levels and amount vs percentage all right, the surcharge with its reason ✓;
  the numbers not given (the 20.00 total never said); the "total" example muddled (2 × 10 + 1
  each = 22 is the line's charge, the adjustment's amount is 2); line 2's unit price not
  named, the reason given was "totals are calculated", not the convention ✗; the 10% taken
  after the line discount (32), total 300 ✗. Score: 2. Amount and percentage row 0 → 2: the
  base before any adjustment and the 15-not-14 convention to reinforce.

### 2026-10-27: Q2, Submodel 2 (Pinecone Supplies, order 501 dated 2026-10-20 to an Austin café, shipped 2026-11-05: an espresso machine (Equipment) and coffee beans (Food); lookup rows Texas 6.25, Texas Food 0, Austin 2.0 to 2026-11-01, Austin 2.5 from it; in December Texas 6.25 corrected to 6.5)
- Key: every boundary the ship-to lies in adds its rate, and per boundary a category rate
  beats the general one, as of the order date (not the ship date). Line 1: Texas 6.25 + Austin
  2.0 = 8.25; line 2: Texas Food 0 + Austin 2.0 = 2.0. Two SALES_TAX adjustments, one on each
  line, the rate copied into the percentage column (8.25, 2.0); no link to the lookup row. The
  December fix changes nothing on order 501: the copy is a snapshot.
- Answer: rows A+C and B+C ✓, C not D by the order date ✓ (the ship date bait avoided);
  the totals 8.25 and 2.0 not said; why B beats A not said (not asked); on the order
  adjustment pointing at the line ✓, the type and the copied percentage not said; the
  snapshot and the optional check ✓. Score: 3. Tax row 0 → 3. A habit across the session:
  numbers left out when asked for (recall 3 and Q2).

### 2026-10-27: Q3, Submodel 2 (Ferretería Llano's columns: order discount_pct, shipping_cost, tax_rate; line discount_per_unit. Order 88: 20 boxes of screws at €5 with €0.50 off each, a drill at €120; 5% loyalty, 3% cash, €9 normal delivery, €4 rush, VAT 21% on both lines)
- Key: (1) the two discounts squeeze into one 8 (they compound differently and lose their
  reasons); no column for the rush; a per-line tax column is one more column per charge (the
  naive trap again). (2) DISCOUNT on line 1, amount 10.00; DISCOUNT on the order, 5; DISCOUNT
  on the order, 3; SHIPPING_AND_HANDLING on the order, amount 9.00; SURCHARGE on the order,
  amount 4.00; SALES_TAX on each line, 21. (3) We store 10.00, the total. At 30 boxes their
  0.50 × 30 = 15 follows by itself; our 10.00 goes stale until the line is repriced. On this
  point their design is better; it's the cost of storing amounts as totals.
- Answer: (1) the 8 losing its audit trail ✓, the rush with no column ✓, then a tax_per_line
  column proposed ✗ (the column-per-charge trap). (2) both order discounts, the rush, the tax
  per line ✓; the €9 normal delivery typed FEE ✗ (third time, half an hour after FLOUTS); the
  line's €0.50 discount row missed ✗. (3) discount_per_unit read as 50% ✗ (it's €0.50, an
  amount); "ours recalculates" ✗, the opposite of what was agreed earlier this session.
  Score: 2. Typed rows stays 2 (the delivery again); amount and percentage 2 → 1.
- Revised after the user's pushback: under their reading (0.50 as 50%), "ours recalculates"
  is right for a percentage row, so part 3 holds one mistake, the misreading (the question
  said €0.50; the column name alone is ambiguous). No evidence on the stale amount: amount
  and percentage back to 2. Part 2's missed line row held (the question asked for every
  adjustment, "order or line"); the layout shares a little of the blame. Score stays 2.

### 2026-10-27: R1 reinforce, Submodel 2 (Panadería Olmo's e-mail: 30 bags of flour at €12 with "the usual €1 off each bag", 5 trays of yeast at €8, the normal van €10; then 40 bags)
- Key: two items (flour 30 at 12, yeast 5 at 8); DISCOUNT on line 1, amount 30.00;
  SHIPPING_AND_HANDLING on the order, amount 10.00. At 40 bags the quantity becomes 40 and the
  discount's 30.00 goes stale (should be 40.00): the row stores the total, not "€1 a bag", so
  nothing in the model notices. Before the freeze the app reprices; a check can only compare
  against a rule stored somewhere (a price component for Olmo's €1).
- Answer: every row and number right, cold; the delivery typed shipping ✓ (first time today);
  the stale 30 → 40 ✓; "frozen" used for stale (the freeze is the business rule, staleness
  comes from storing the total), and a data-quality query said to flag it (it can't without a
  stored rule). Score: 3. Typed rows 2 → 3, amount and percentage 2 → 3.
- Layout note for Q3 (Llano): the €0.50 sat in the line list under a separate "on the whole
  order" list; blame about half and half. Hidden adjustments now marked "(watch the lines)".

### 2026-10-27: round Q1, Submodel 2 (Vivero Alba: 20 pots at €8, 10% off the pots, a 5% rush on the order, the van €12)
- Key: (1) the six cold. (2) DISCOUNT on line 1, percentage 10; SURCHARGE on the order,
  percentage 5; SHIPPING_AND_HANDLING on the order, amount 12.00. (3) Both percentages are
  taken on the value before any adjustment: the line's 20 × 8 = 160, so −16; the rush also
  on 160, so +8. Total 160 − 16 + 8 + 12 = 164.
- Answer: (1) all six named cold, through FLOUTS ✓. (2) the discount and the delivery right,
  delivery typed shipping cold ✓; the rush typed MISCELLANEOUS ✗ (an extra charge on top is a
  surcharge; "other" is the leftover bin, only when nothing else fits). (3) 160 as the base,
  each adjustment on the source and independent of the others, −16, the rush +8, cold ✓
  (part 3 worded badly at first; reworded on request). Score: 3. Typed rows stays 3 (the six
  and the delivery cold, the rush in the leftover bin); amount and percentage stays 3 (the
  base cold, the same day as its mistake: 4 on a later day).

### 2026-10-28: session recall 1, Submodel 2 (Floristería Brisa, order 18, a bouquet of roses: an €8 same-day rush, the €6 normal delivery, €2 for paying by bank card)
- Key: (1, Remember) the six top types: DISCOUNT, SURCHARGE, SALES_TAX,
  SHIPPING_AND_HANDLING, FEE and MISCELLANEOUS_CHARGE. (2, Apply) the rush SURCHARGE (an
  extra on top of the normal), the delivery SHIPPING_AND_HANDLING (it pays for moving the
  goods), the card FEE. All three go on the order (not asked).
- Answer: (1) all six ✓, but not cold: Claude called the user "Señor FLOUTS" just before,
  the hook itself (Claude's slip; yesterday's cold naming stands). (2) all three ✓ cold: the
  rush SURCHARGE (yesterday's MISCELLANEOUS fixed on a later day), the delivery shipping,
  the card FEE. Levels given unasked: the card fee put on the item, from a question that
  named no lines and a follow-up that offered "a card" as one (about 70/30 Claude's); once
  the card read as a bank card, the order, "a payment fee for the order, not one item" ✓.
  Score: 4. Typed rows 3 → 4.

### 2026-10-28: session recall 2, Submodel 2 (Papelería Sol, order 9: 10 notebooks at €6; on the line a DISCOUNT stored as the 10.00 total; on the order a 10% loyalty DISCOUNT)
- Key: (1, Apply) the 10% is of the value before any adjustment, 10 × 6 = 60, so 6.00;
  total 60 − 10 − 6 = 44. (2, Understand) every percentage is taken from the source value,
  so each adjustment row stands alone and no order of application is needed:
  `order_adjustment` stores none (point 11, our assumption, not the book's; real billing
  takes discounts before tax, revisit at Ch 7).
- Answer: (1) the line discount first, then 10% of 50: 5 and 45 ✗, the Olmo slip again on a
  later day. (2) "by convention" ✓, but the convention's direction reversed ✗; no why. After
  "it runs the other way", 60 − (10 × 1) − (60 × 0.10) ✓ (picked between the two). The
  follow-up (a 5% rush beside the 10%: which first, and where is that stored?) was a dud,
  Claude's: two percentages give the same total in either order. The order only bites when
  an amount and a percentage mix (here: the €10 first gives 45, the 10% first gives 44).
  Not counted against the user. Score: 1. Amount and percentage row 3 → 2: the base before
  any adjustment, and its why (no sequence stored), to reinforce.

### 2026-10-28: session recall 3, Submodel 1 (Muebles Roca, order 14: Ana orders two Lino sofas (€700), one in grey velvet (+€60), one in blue linen (+€40), both fabrics selectable features)
- Key: (1, Apply) four order items: line 1 the Lino (product), 1 at 700; line 2 grey velvet
  (feature), 1 at 60, ordered for line 1; line 3 the Lino, 1 at 700; line 4 blue linen
  (feature), 1 at 40, ordered for line 3. Two sofa lines, not one at quantity 2: they
  differ. (2, Analyze) `ordered_for_order_item_id` points line to line; a link to the
  product couldn't tell the two sofas apart.
- Answer: all four lines exactly as the key, with the quantities and prices on the lines,
  cold ✓; ordered for named as the item id ✓, line to line (yesterday's guess, a link to the
  product, fixed on a later day). Score: 4, revised to 3: the user then said the two sofa
  lines were a guess, and asked how they differ (taught: a line holds units alike in
  everything the line and its children say; ordered for points at a line, not a unit, so
  units that differ in a feature, price, ship-to or date split). The line row stays 3:
  ordered for cold; when to split a line and the description line to retest cold.

### 2026-10-28: round Q7, Submodel 2 reinforce (Tueste Café Supplies, order 30: 4 bags of coffee at €10; a grinder at €60 with a DISCOUNT of amount 5.00 on its line; on the order an €8 SHIPPING_AND_HANDLING and a 10% loyalty DISCOUNT)
- Key: (1, Apply) the source is 40 + 60 = 100; the 10% is of that, 10.00 (not of 95 after the
  grinder's discount, not of 108 with the delivery). Total 100 − 5 + 8 − 10 = 93. (2,
  Understand) every percentage is taken from the value before any adjustment, so each row
  stands alone and no order of application is needed; `order_adjustment` stores none.
- Answer: (1) −10 and 93 ✓, the source per line and the delivery kept out of the base,
  unhinted (taught this morning in recall 2, so 3 at most). The grinder's discount written as
  quantity × 5: a fair reading of "€5 off the grinder" (per grinder × 1 = the 5.00 total);
  Claude's note against it withdrawn after the user's pushback (the wording put a per-unit
  phrase beside the stored total, and at quantity 1 the two can't be told apart). The user
  then explained it unprompted: the stored amount is the total, quantity × the per-unit
  discount, so two grinders would store 10 ✓ (the amount as the total, a day after Olmo's
  R1).
  (2) "from the source total, not the total with adjusted items" ✓; the why only "we have
  decided" ~ (the convention, not its reason). Score: 3. Amount and percentage 2 → 3; the
  base with its why, and the amount as the total, cold on a later day for 4.

### 2026-10-30: question round, pending (asked 10-29, answered in a later session; order in TODO)
- **Q1 · Order status, terms and item associations · Apply (recall: on order or line).**
  Mercado Lume takes sales order 52 from Hostal Brisa: line 1, 40 towels; line 2, 12
  bathrobes. On 2026-10-29 the order is approved; the same day line 2 goes on backorder
  (robes out of stock). Brisa pays net 30 on the whole order, and the robes can't be
  returned. Write the rows: table, type, what each points at. Key: `order_status`
  ORDER_APPROVED on order 52 (item null), ORDER_BACKORDERED on line 2 (order null), each
  with its datetime; `order_term` PAYMENT_DUE_DAYS 30 on the order, NO_EXCHANGE_OR_REFUND
  on line 2 with no value (the type says it all). One target per row, never both.
- **Q2 · Order adjustments · Apply (recall: the percentage's base).** Lámpara Norte's order
  61, line 1: 10 desk lamps at €20. On that line, a €15 goodwill discount and a 10% trade
  discount. Write the rows and the line's total. Key: two `order_adjustment` rows on line 1,
  both DISCOUNT (or a subtype), one amount 15 (the total, not per lamp), one percentage 10;
  the 10% taken from 200, the value before any adjustment (20, not 18.50), so 200 − 15 − 20
  = 165; why: no row depends on another, no order of application.
- **Q5 · Orders, items and order parties · Apply (gap: splitting lines, the description
  line).** Taller Pino takes order 63: 3 Nórdica chairs at €90, two in oak, one in walnut
  (walnut a €40 feature); and a one-off fix of a wobbly leg on the customer's old chair,
  agreed by phone at €25, not in the catalogue. Write the order items. Key: two chair lines
  (2 and 1), because units differ in a feature; a walnut feature line (qty 1, €40) ordered
  for the walnut chair's line (oak: no line if standard, or a €0 feature line ordered for
  the oak line if selectable; either, said why); the fix a line with no product and no
  feature, a description and the agreed €25 as its snapshot. Prices on every line.

### 2026-10-30: round Q1 answered, Submodel 3 (Mercado Lume, order 52; key above)
- Answer: (1) `order_status` APPROVED on order 52 with its date ✓, and unprompted: statuses
  stack in time, one row points at the order or a line ✓. (2) The backorder as an item
  association (sales line linked, purchase not yet) ✗: it is an ORDER_BACKORDERED status on
  line 2; an association is the later link to the purchase line that restocks it. (3) Net 30
  as an `order_adjustment` DISCOUNT of 30 on the order ✗: a condition, not money, so
  `order_term` PAYMENT_DUE_DAYS 30 (days). (4) `order_term` with no value ✓, but on the
  order ✗: only the robes, so line 2.
- Score: 1. Placement (order or line) right once in three; terms vs adjustments and status
  vs association blurred. Reinforce: what each of the three tables records.
- Pushback: "pays net 30" read as paid now, so an adjustment (+). Wording partly Claude's
  (present tense), but a payment now is a payment (invoicing chapter), not an adjustment
  either: adjustments change what's owed, payments settle it. Score kept. Line statuses
  seen as unusual; taught they are routine (lines move apart: backordered, shipped, cancelled).

### 2026-10-30: round Q2 answered, Submodel 2 (Lámpara Norte, order 61; key above)
- Answer: base 200 = 10 × 20 ✓, the 10% of 200 not 185 ✓ (cold, unhinted), the €15 once as
  a total ✓. Arithmetic slip: wrote −10 for 200 × −0.10, total 175 (key 165). Rows not
  written (two `order_adjustment` DISCOUNT rows on line 1, one amount 15, one percentage 10).
  No why given.
- Score: 3. The base applied cold on a later day, but the why (each row stands alone, no
  order of application) still missing for 4.
- The why reached with help (asked what deleting the €15 would do if the 10% were taken
  from 185): "chained adjustments need a stored order; from baseline values (the line's or
  the order's) they're independent" ✓. Score kept at 3; the why unprompted for 4.

### 2026-10-30: round Q5 answered, Submodel 1 (Taller Pino, order 63; key above)
- Answer: two chair lines, 2 oak at €90 and 1 walnut at €90 ✓ (the split cold, no hint);
  oak taken as standard, so no feature line ✓ (assumption said); the walnut feature line,
  qty 1, €40, ordered for the walnut chair's line ✓; the fix a line with no product and no
  feature, a description and €25 ✓; prices on every line ✓. Unprompted: TAKEN_BY Taller
  Pino, PLACED_BY the unnamed customer ✓. Order kind "not disclosed": fair, since the
  question never said whose system it is (the question's gap, not the user's).
- Score: 4. The split and the description line applied cold on a later day (the 10-28
  retest). The why of the split (units differing in a feature) was shown, not said.

### 2026-10-31: round Q1, Submodel 3 recall (Mercado Lume: what a status, a term and an adjustment each record)
- Asked: Understand, one line each with a grocery example. Key: status = a dated state
  (where the order or one line stands; the latest row is current), e.g. ORDER_SHIPPED;
  term = an agreed condition on the order or a line, one bare value read through its type
  (or none), e.g. PAYMENT_DUE_DAYS 30, NO_EXCHANGE_OR_REFUND; adjustment = money that
  changes the total, on the order or a line, e.g. a 5% DISCOUNT, SHIPPING_AND_HANDLING.
- Answer: status a dated history, latest is current, shipped / invoiced ✓; "a copy from
  the fact": fair, a SHIPPED status restates what the shipment records. Term "what should
  happen if an event" (half: agreed conditions, some conditional), but the example a 25
  discount for 1000 units ✗ (a catalogue price rule with a quantity break, an adjustment once
  applied); asked whether a term carries two numbers (no: one value, its type says what it
  means). Adjustment: extra charges and discounts on a line or the order, the types listed,
  30% discount ✓; terms called "suggestions" ✗ (agreed and binding, just not money); "check the
  catalogue and recalculate" first read as the total coming from the catalogue; the user's
  meaning: the order stores what was agreed, and how it was reached (which base won, which
  discount matched) is read from the price components as of the order date ✓ (the misreading
  mine). Status "a copy from the fact": a dated handshake, the live truth in the related
  tables (shipments, invoices) ✓; a check can catch the two disagreeing.
- Score: status 3, adjustment 3, term 1 → 2 (the condition sense half there, the example
  still money). Mnemonic given: where it stands, what's agreed, what it costs.

### 2026-10-31: round Q2, Submodel 3 recall (Mercado Lume, sales order 70: honey backordered, bought in)
- Asked: Apply. Mercado Lume's sales order 70, line 1: 200 jars of honey, none in stock on
  3 Nov. On 4 Nov Mercado Lume orders 500 jars from Apiarios Sol (purchase order 15, line 1);
  200 of them are meant for order 70. Write the rows for 3 Nov and for 4 Nov. Key: 3 Nov an
  `order_status` ORDER_BACKORDERED on sales line 1 (the line, not the order), with its
  datetime; 4 Nov purchase order 15 with its line (a purchase, Mercado Lume the placer,
  Apiarios Sol the taker) and an `order_item_association` sales line 1 → purchase line 1 (no
  quantity on it, as drawn; the 200 is a known gap, NOTES point 17). Not an adjustment, not a
  term. The backorder status stays until a later status (e.g. shipped) stacks on top.
- Answer: order 70 and line 70-1 taken as existing (the wording left the order date open:
  the question's gap). 3 Nov: "could have" a status on order 70, "waiting on goods": a
  status, not an association ✓ (the 10-30 Q1 mistake not repeated), but on the order, not
  the line, ORDER_BACKORDERED not named, and offered rather than written. 4 Nov: the purchase
  order and its line ✓ (numbered 69, not 15; parties not named); the sales line linked to
  the purchase line through the subtypes ✓, and unprompted: the link carries no quantity ✓.
  An ORDERED status dated 4 Nov on "line 1" (which order's line not said).
- Score: item association 4 (cold, a later day, its gap seen unprompted); backorder as a
  status 3 (right table, unprompted; the line level and the name missing).

### 2026-10-31: round Q3, Submodel 3 recall (Mercado Lume, sales order 71 to Hotel Brisa)
- Asked: Apply. Order 71 (already placed): line 1 olive oil, line 2 fresh fish. Agreed with
  the hotel: pay within 30 days; the oil delivered within 5 days; no returns on the fish
  once delivered; 5% off the whole order for loyalty. Write the rows. Key: three
  `order_term` rows: PAYMENT_DUE_DAYS 30 on the order; DELIVERY_WITHIN_DAYS 5 on line 1;
  NO_EXCHANGE_OR_REFUND on line 2 with no value; the 5% an `order_adjustment` DISCOUNT,
  percentage 5, on the order (money, so not a term). Each term on the order or one line,
  never both.
- Answer: four terms: net 30 ✓ (level not said), delivery within 5 days on line 1 ✓, no
  returns with no value ✓ (its line not said), and the 5% loyalty discount as a term ✗
  ("all terms, what was agreed"): money, so an `order_adjustment`. The Q1 boundary (money or
  not) missed again, 20 minutes after it was taught.
- Score: term 2 kept (typed values, a line-level term and a valueless one right; the
  money-vs-condition line failed again). The wording shares the blame: the list sat under
  "Agreed with the hotel", the mnemonic's word for a term. Retest on a later day.

### 2026-10-31: round Q7, Submodel 1 maintenance (scoped roles; Oficina Viva, sales order 80 to Grupo Lema)
- Asked: Apply. We are Oficina Viva (office furniture). Grupo Lema's buyer Lucía places
  order 80 by phone; our rep Diego takes it and gets the full commission; Nora, our clerk,
  keys it in; Grupo Lema's head office pays. Line 1, 10 desks: delivered to the Sevilla
  branch, whose team uses them. Line 2, 20 chairs: delivered to Grupo Lema's warehouse, then
  assembled at the Sevilla branch by Montajes Sur. Write the role rows. Key: on the order:
  PLACED_BY Grupo Lema (Lucía too, or as the placer's contact, said which), TAKEN_BY
  Oficina Viva, SALESPERSON Diego (100%), ENTERED_BY Nora, BILL_TO Grupo Lema head office.
  Line 1: SHIP_TO and END_USER the Sevilla branch. Line 2: SHIP_TO the warehouse, INSTALLER
  Montajes Sur, END_USER the Sevilla branch. Nora not PLACED_BY or SALESPERSON; roles per
  line where lines differ.
- Answer: PLACED_BY Grupo Lema with Lucía as its contact ✓, with the why unprompted (a
  person with two employers would leave the placer ambiguous); SALESPERSON Diego ✓;
  ENTERED_BY Nora ✓; BILL_TO Grupo Lema ✓. Line 1 SHIP_TO and END_USER Sevilla ✓ (the
  END_USER written on line 2, a typo by the user's word); line 2 SHIP_TO the warehouse ✓.
  Missed: TAKEN_BY Oficina Viva, line 2's END_USER, and INSTALLER Montajes Sur on line 2.
- Score: scoped roles 4 → 3 (three hats left off either way; the per-line split and the placer's why cold).

### 2026-11-01: question round, pending (written for the phone; wording in `docs/round-2026-11-01.md`; order in TODO)
- **Q1 · Submodel 3 recall · term or adjustment (the 10-31 Q3 retest) · Apply.** Tostadero
  Brío, sales order 90 to Restaurante Ola (line 1 beans, line 2 grinders): paid within 15
  days; 4% off the order, a launch promotion; the grinders cancellable without penalty up to
  5 days before delivery; €10 for delivery. Key: `order_term` PAYMENT_DUE_DAYS 15 on the
  order (item null); `order_adjustment` DISCOUNT, percentage 4, on the order (money, so not a
  term, though it was promised); `order_term` PENALTY_FREE_CANCEL_DAYS 5 on line 2 only;
  `order_adjustment` SHIPPING_AND_HANDLING, amount 10, on the order (a normal delivery: not
  FEE or SURCHARGE). Test: does it change the money? One target per row. The list sits
  under "the order confirmation lists", not "agreed", so the wording leans neither way.
- **Q2 · Submodel 3 recall · status on the line, named · (a) Apply, (b) Understand.**
  Sales order 91 to Hotel Mar (line 1 beans, line 2 a roasting machine): approved 3 Nov, the
  machine cancelled 4 Nov, the beans shipped 6 Nov. Key: (a) `order_status` ORDER_APPROVED
  on order 91 (item null), 3 Nov; ORDER_CANCELLED on line 2 (order null), 4 Nov, not on the
  order, which lives on; ORDER_SHIPPED on line 1, 6 Nov; each with its datetime. (b)
  ORDER_SHIPPED: the latest row pointing at line 1 with a datetime on or before 7 Nov; rows
  stack, none is overwritten. The order's APPROVED row is the order's, not line 1's.
- **Q3 · Submodel 3 recall · a stored status vs its fact (the 10-29 walk-through slip) ·
  (a) Evaluate, (b) Understand.** Mercado Lume, sales order 75: an "invoiced" status row
  dated 10 Nov, the invoice record dated 12 Nov. Key: (a) 12 Nov: the fact wins, the status
  is a copy, so fix the status row (re-date it or remove it); not "neither is true". (b) Two
  places hold one fact, so one can change without the other (a status keyed by hand, an
  invoice re-dated or cancelled later); stored anyway as a quick, dated history of where the
  order stands without joining shipments and invoices, with a data-quality query comparing
  the two to catch the drift (or derive it instead).
- **Q4 · Submodel 1 gap · scoped roles (10-31 Q7: TAKEN_BY, END_USER, INSTALLER) · Apply.**
  Clima Sur, sales order 82: Pablo of Hotel Faro places it; our reps Inés and Raúl split the
  commission; Grupo Faro (the parent) pays; line 1 air conditioners to the hotel, installed by
  Frío Norte, used by the hotel; line 2 filters to Grupo Faro's depot, used by its team. Key:
  `order_role` PLACED_BY Hotel Faro (Pablo as its contact, or Pablo himself; said which),
  TAKEN_BY Clima Sur, SALESPERSON Inés 50 and Raúl 50 (`percent_contribution`), BILL_TO Grupo
  Faro. `order_item_role` line 1: SHIP_TO Hotel Faro, INSTALLER Frío Norte, END_USER Hotel
  Faro; line 2: SHIP_TO Grupo Faro (the depot is the where, a contact mechanism, not asked),
  END_USER Grupo Faro. Inés is not TAKEN_BY: the organization takes the order. "Handles the
  sale" was chosen over "takes it", so the TAKEN_BY recall is unhinted either way.
- **Q6 · Submodel 1 maintenance · contact mechanisms with a purpose on the order and the line
  (last 4 on 10-25) · Apply.** Librería Atlas, sales order 84 from Colegio Pinar. Key:
  `order_contact_mechanism` secretaria@pinar.example ORDER_PLACING, pedidos@atlas.example
  ORDER_TAKING, Calle Mayor 5 BILLING; `order_item_contact_mechanism` line 1 Calle Olmo 2
  SHIPPING, line 1 600 111 222 DELIVERY_CONTACT, line 2 Calle Mayor 5 SHIPPING. Calle Mayor 5
  is one `contact_mechanism` row, linked twice with a different purpose on each link.

### 2026-11-01: round Q4, Submodel 1 gap (scoped roles; Clima Sur, sales order 82; key above)
- Answer: PLACED_BY Hotel Faro with Pablo as its contact ✓; SALESPERSON Inés 50 and Raúl 50 ✓;
  BILL_TO Grupo Faro ✓. Line 1 SHIP_TO Hotel Faro ✓, INSTALLER Frío Norte ✓ (missed on
  10-31); line 2 SHIP_TO and END_USER Grupo Faro ✓ (missed on 10-31). Missed: TAKEN_BY Clima
  Sur (second round running) and line 1's END_USER Hotel Faro ("the hotel uses them" was in
  the question). Side slip, not scored here: invented `order_role_contact` /
  `order_item_role_contact` tables hanging the e-mail and the depot off the role; in the
  generic model a contact mechanism hangs off the order or the line with a purpose
  (`order_contact_mechanism`, `order_item_contact_mechanism`). Q6 tests that.
- Score: scoped roles stays 3 (INSTALLER and line 2's END_USER now cold; TAKEN_BY still
  missing, and the END_USER moved lines). Next retest: TAKEN_BY cold, END_USER on every line.

### 2026-11-01: round Q1, Submodel 3 recall (term or adjustment; Tostadero Brío, sales order 90; key above)
- Answer: (a) a term on the order, 15 ✓, typed "net pay in 15 days" (PAYMENT_DUE_DAYS) ✓;
  (b) an adjustment on the order, DISCOUNT, a percentage ✓, with the why cold (money changes,
  so not a term, though agreed: the 10-31 slip fixed) ✓, but the value written 5, not 4 ✗
  (a slip); (c) a term on line 2 only, 5 ✓; (d) an adjustment on the order, amount 10 ✓,
  typed "shipping and delivery" (SHIPPING_AND_HANDLING, close enough) ✓. Extra ✗: a link from
  the term to a time-frequency unit, "otherwise 5 what?": the type answers that
  (PENALTY_FREE_CANCEL_DAYS); the value is bare and read through its type (ponder 96's "what
  would you add if terms needed units" is where a unit link would come in).
- Score: term row 2 → 3 (all four sorted right, the discount's why cold); not 4 while the
  unit link stands in for the type.

### 2026-11-01: round Q2, Submodel 3 recall (status on the line; Tostadero Brío, sales order 91 to Hotel Mar; key above)
- Answer: (a) APPROVED 3 Nov on order 91 ✓; CANCELLED 4 Nov on line 2 ✓ (the order lives
  on); SHIPPED 6 Nov on line 1 ✓; all cold. "Linked to order 91, line item #2" read as the
  item of order 91 (the row points at the line, order_id null: one target per row); the table
  (`order_status`) implied by "order status rows", not named. (b) SHIPPED, the latest row
  pointing at line 1 ✓; the as-of cut (on or before 7 Nov) left out, harmless here.
- Score: the line-level status cold on a later day (10-31 put the backorder on the order):
  the status part at 4; the row waits for Q3 (the fact wins).

### 2026-11-01: round Q3, Submodel 3 recall (a stored status vs its fact; Mercado Lume, sales order 75; key above)
- Answer: (a) "both are right, one more right": the invoice is the fact ✓, it drifts with
  nothing to stop it, the guards named (write the status with the invoice, a job, a
  data-quality query) ✓; then "leave it as is, a snapshot of the invoice date" ✗: a status
  saying invoiced on 10 Nov when no invoice existed until 12 Nov is wrong, not a snapshot;
  re-date or remove it, or an as-of query on 11 Nov answers wrong. (b) the drift and decisions
  made on the copy ✓; stored for a fast, dated history without the joins ✓; beyond the key:
  statuses with no fact behind them (APPROVED) are themselves the truth, and you must know the
  catalogue to tell the two kinds apart ✓.
- Score: status row stays 3. Q2's status on the line cold (4 on its part), but the fact
  wins only half: named, then left standing ("both right", the 10-29 hedge again). Retest:
  the action when the copy and the fact disagree.
- After grading: the user's reading was the invoice re-dated later, the status left stale;
  the fix (update the status date, or remove the row) said once asked. Score held at 3: the
  written answer said leave it; retest cold on a later day.

### 2026-11-01: round Q6, Submodel 1 maintenance (contact mechanisms with a purpose; Librería Atlas, sales order 84; key above)
- Answer: on the order: pedidos@ "taken by", secretaria@ "placed by", the postal address
  "bill to" ✓ (the purposes named with role words: ORDER_TAKING, ORDER_PLACING, BILLING; the
  billing address not named Calle Mayor 5); on line 1: Calle Olmo 2 SHIPPING ✓ (discussed
  earlier that day, a freebie), 600 111 222 DELIVERY_CONTACT ✓ (on the line, not the order:
  the old 10-24 slip gone); line 2 Calle Mayor 5 SHIPPING ✓. Calle Mayor 5 as one mechanism
  linked twice not said (not asked). Roles added unasked: PLACED_BY, TAKEN_BY, BILL_TO ✓ (the
  10-31 and Q4 TAKEN_BY gap filled, prompted by the question naming "we take it"); SHIP_TO on
  line 1 given to "the school annex" as a party ✗: the annex is a place of Colegio Pinar,
  the where (Calle Olmo 2), so SHIP_TO Colegio Pinar (the Q4 depot point again).
- Score: contact mechanisms stays 4 (every row cold, both levels, the delivery contact on
  the line). Note for the roles row: place-as-party slip, retest with the TAKEN_BY one.

- After grading: SHIP_TO the organization, the place a SHIPPING mechanism; purposes renamed ORDER_TAKING, ORDER_PLACING, BILLING; both by the user, once pointed out.

### 2026-11-02: question round, pending (written for the phone; wording in `docs/round-2026-11-02.md`; order in TODO)
- **Q1 · Submodel 3 recall · term or adjustment, the bare value read through the type ·
  (a) Apply, (b) Understand.** Quesería Valle, purchase order 40 to Granja Roble (line 1
  milk, line 2 rennet). Key: (a) `order_term` NONPERFORMANCE_PENALTY_PCT 3 on line 1 (a
  condition: money only if the milk is late, so the order's price doesn't change; the book
  files it as a term); `order_term` DELIVERY_WITHIN_DAYS 2 on line 1; `order_term`
  NO_EXCHANGE_OR_REFUND on line 2, no value; `order_adjustment` SHIPPING_AND_HANDLING, amount
  25, on the order (it changes the money now). One target per row. (b) The type: its name and
  description say percent or days, so `term_value` stays a bare number and no unit link is
  needed (the 11-01 Q1 extra). The penalty is the twist: "pays us 3%" sounds like money, but
  nothing is charged unless the condition happens.
- **Q2 · Submodel 3 recall · a stored status vs its fact (the 11-01 Q3 retest: fix the copy)
  · (a) Evaluate, (b) Understand.** Panadería Trigo, sales order 120: a "shipped" status row
  dated 14 Nov, no shipment at all. Key: (a) trust the shipments (the fact); the status row
  is a copy that was keyed wrong, so remove it (or record the truth with a new row, e.g.
  ORDER_BACKORDERED, if the history should show the mistake); a data-quality query comparing
  statuses with shipments catches the drift. Not "keep both". (b) The latest `order_status`
  row for order 120 left after the fix (e.g. ORDER_APPROVED, or ORDER_BACKORDERED if added),
  found as the row with the greatest datetime on or before today; rows stack, none overwritten.
- **Q3 · Submodel 3 recall · backorder on the line + item association · (a) Apply,
  (b) Understand.** Ferretería Nudo, sales order 130 (line 2 drills) and purchase order 55
  (line 1, 25 drills). Key: (a) `order_status` ORDER_BACKORDERED on sales line 2 (order
  null), 5 Nov; `order_item_association` sales order 130 line 2 → purchase order 55 line 1
  (through `sales_order_item` and `purchase_order_item`). Not on the order: the cement isn't
  waiting. (b) Nowhere on the link: the association has no quantity. The 10 is the sales
  line's own quantity; the other 15 just go to stock (Ch 3's inventory once received).
- **Q4 · Submodel 1 gap · scoped roles (11-01 Q4: TAKEN_BY, END_USER on every line; SHIP_TO
  the organization) · Apply.** Muebles Encina, sales order 140. Key: `order_role` PLACED_BY
  Gestoría Prado (Laura as its contact, or Laura herself; said which), TAKEN_BY Muebles
  Encina (the organization, not Tomás, though he "takes the call"), SALESPERSON Tomás 100,
  BILL_TO Gestoría Prado. `order_item_role` line 1: SHIP_TO Gestoría Prado (Calle Sauce 4 is
  the where, a SHIPPING contact mechanism, not a party), INSTALLER Montajes Río, END_USER
  Gestoría Prado; line 2: SHIP_TO Laura, END_USER Laura (a person can hold line roles).
- **Q5 · Submodel 2 gap · amount or percentage, the base and its why (10-28 Q7: the base and
  why cold on a later day) · (a) Apply, (b) Apply, (c) Understand.** Floristería Alba, sales
  order 150 (line 1 20 × €15 = 300, line 2 5 × €8 = 40). Key: (a) `order_adjustment` DISCOUNT
  amount 40 on line 1 (the amount is the total charged, not €2 per unit); DISCOUNT (or
  LOYALTY_DISCOUNT) percentage 10 on the order; SHIPPING_AND_HANDLING amount 12 on the order.
  (b) 10% of 340 (the lines before any adjustment) = 34; total 340 − 40 − 34 + 12 = 278.
  (c) Our convention: every percentage is of the value before any adjustment, because nothing
  stores an order of application (no sequence on the adjustment or its type); so the result
  doesn't depend on which row is read first. The book is silent; real billing would usually
  discount first (point 11).

### 2026-11-02: round Q1, Submodel 3 recall (term or adjustment; Quesería Valle, purchase order 40; key above)
- Answer: (a) the late-milk penalty an `order_adjustment` SURCHARGE, percentage 3, on line 1,
  "I don't know how to model the condition" ✗; delivery within 2 days a term ✓ but on the
  order ✗ (the question said "the milk": line 1); the rennet's no-returns a term on line 2 ✓;
  transport an adjustment on the order, amount 25, "shipping and delivery" ✓. (b) the 2's
  days from the type's name ✓; the 3's percent from the adjustment's percentage column
  (consistent with the misfiling).
- Why the penalty is a term: nothing is charged unless the milk is late, so the order's
  price doesn't change; the condition the user couldn't place is exactly what the term's
  type holds (NONPERFORMANCE_PENALTY_PCT: "if they fail, they pay this %"). And a SURCHARGE
  runs the wrong way: on our purchase order it raises what we pay Granja Roble, while the
  penalty is money they'd pay us. If it's ever triggered, the money appears later (on the
  invoice, Ch 7), not on the order.
- Blame: about 70/30 the user's. "Pays us 3%" was a deliberate money-sounding twist, and the
  D1 test ("does it change the money?") reads ambiguously for money that may come later;
  the delivery line slip is the user's alone.
- Score: term row 3 → 2. D1's test sharpened to "the order's price, now", with this trap.
  Next retest: a conditional penalty or rebate as a term, and the target line when the
  wording names one item.
- Pushback (the same day): the user filed the penalty by the mnemonic on the cards, "what's
  agreed besides money", and the 3% is money. Fair: that wording (tightened by Claude on
  10-31) says a term is never about money, and the book's own terms include money ones
  (NONPERFORMANCE_PENALTY_PCT, CANCELLATION_CHARGE_PCT). The misfile is the rule taught, not
  a recall failure, so the blame turns about 70/30 Claude's on that part. Row back to 3; the
  delivery-on-the-order slip still keeps it off 4. Taught: a term is the rule (what happens
  if), and if the penalty triggers, the fact lands downstream on the invoice (Ch 7), not as
  an order adjustment; the order keeps what was agreed when it was placed.

### 2026-11-02: round Q2, Submodel 3 recall (a stored status vs its fact; Panadería Trigo, sales order 120; key above)
- Answer: (a) trust the shipments ✓; the status a copy that doesn't reflect the truth, likely
  added ahead of time ✓ (a cause named); remove the status row ✓, cold: the 11-01 Q3 slip
  ("keep both as a snapshot") fixed. (b) the latest status row for the order ✓; "it could be
  nothing" ✓ given the wording.
- Not given, offered as upgrades: the goods waiting for flour is itself a status worth
  recording (ORDER_BACKORDERED, dated now), so the order doesn't go silent once the wrong row
  is gone; and a data-quality query comparing SHIPPED rows with shipments catches the next
  one. "On or before the as-of time" left implicit.
- Blame on (b): Claude's. The question listed no other rows, so "the latest left, maybe
  none" was the only possible answer.
- Score: this part at 4 cold (the fix and its why). The status row's level is set after Q3,
  which tests the status on the line.

### 2026-11-02: round Q3, Submodel 3 recall (backorder on the line + item association; Ferretería Nudo, orders 130 and 55; key above)
- Answer: (a) the wait not written ✗ (key: `order_status` ORDER_BACKORDERED on sales order
  130's line 2, order null, 5 Nov); the link as "the purchase line has a link to the sales
  order; the purchase line owns the link" ✗: it is its own row in `order_item_association`,
  pointing at both lines (sales order 130 line 2 → purchase order 55 line 1), owned by
  neither, many to many. (b) no quantity on the link, "only a pointer" ✓; where the 10 lives
  (the sales line's own quantity, the 15 go to stock) not said.
- The user asked why the association came back when its row was at 4: the recall targeted
  the wait on the line (10-31 put a backorder on the order), and the link rode along to check
  it hadn't decayed. The answer took it as an association question and skipped the wait.
- Blame: about 80/20 the user's; "the rows that record the wait and the link" named both,
  but bundling a fresh target with a familiar one invited the skip.
- Score: status row stays 3 (the fix-the-copy part at 4 in Q2, the wait on the line missed
  here); item association 4 → 3 (the link pointed at the order and owned by the purchase
  line). Next: a line-level backorder cold, the association as its own row between two lines.

### 2026-11-02: round Q4, Submodel 1 gap (scoped roles; Muebles Encina, sales order 140; key above)
- Answer: on the order PLACED_BY Gestoría Prado ✓, TAKEN_BY Muebles Encina ✓ (cold, after two
  rounds missing it, and Tomás kept off it despite "takes the call"), SALESPERSON Tomás 100 ✓,
  BILL_TO Gestoría Prado ✓; Laura as ENTERED_BY ✗ (that's whoever keys it in on our side; she
  is the placer's contact). Line 1 SHIP_TO Gestoría Prado with Calle Sauce 4 as a SHIPPING
  `order_item_contact_mechanism` ✓ (the 11-01 place-as-party slip fixed), INSTALLER Montajes
  Río ✓, END_USER Gestoría Prado ✓ ("sensing a division": the branch could be its own
  organization if the gestoría's units are tracked; the question gave none). Line 2 SHIP_TO
  Gestoría Prado ✗ and END_USER Gestoría Prado ✗: Laura receives it and uses it, so both are
  Laura, a person; the gestoría only pays (BILL_TO on the order).
- Blame: the user's; "delivered to Laura's home ... she uses it" named her twice.
- Score: scoped roles stays 3. Both 11-01 targets met cold (TAKEN_BY, END_USER on every
  line); the line roles defaulted to the payer on line 2, and ENTERED_BY misused. Next: a
  line whose receiver and user aren't the customer organization; ENTERED_BY vs the placer's
  contact.

### 2026-11-02: round Q5, Submodel 2 gap (amount or percentage, the base and its why; Floristería Alba, sales order 150; key above)
- Answer: (a) line 1 DISCOUNT amount 40 (20 × €2, the total, not per unit) ✓; the order
  DISCOUNT percentage 10 ✓; the order SHIPPING_AND_HANDLING amount 12 ✓. (b) 10% of 340 = 34 ✓,
  total 300 + 40 − 40 − 34 + 12 = 278 ✓. (c) every adjustment is taken from the source
  values, because nothing records an order of application between them ✓, cold.
- Score: amount or percentage 3 → 4 (the base, the total as the amount and the why, all cold
  in a later session, unhinted).

### 2026-11-03: round Q1, Submodel 3 retest (term or adjustment; Pastelería Nube, purchase order 210)
- Asked live. Line 1 500 cake boxes, line 2 200 rolls of ribbon; (a) the boxes within 5
  days, (b) 10% off the ribbon if it arrives late, (c) 2% off the whole order, regular
  customer.
- Answer: (a) a term on the boxes line, the days read from the type's name, value 5 ✓.
  (b) a term on the ribbon line, the percent read from the type, value 10, "an agreement
  applied somewhere else if true" ✓ (the triggered money lands later, on the invoice).
  (c) an `order_adjustment` DISCOUNT on the order, 2 in the percentage column, taken from
  the order's total ✓.
- Both 11-02 slips fixed cold: the conditional penalty as a term, and the line the wording
  names.
- Score: term row 3 → 4.

### 2026-11-03: round Q2, Submodel 3 retest (status on the order and the line; Tienda Coral, sales order 220)
- Asked live. Line 1 6 desk lamps, line 2 4 office chairs; approved Monday, lamps shipped
  Tuesday, chairs out of stock until they ship the next Tuesday.
- Answer: (a) APPROVED on the order (Monday), SHIPPED on the lamps line and BACKORDERED on
  the chairs line (Tuesday) ✓. (b) a new SHIPPED row on the chairs line, dated the
  shipment's day; earlier rows kept, never updated ✓. (c) the latest row is current, the
  rest is history ✓; which wins when the shipments disagree: not answered.
- The 11-02 miss (the wait on the line not written) fixed cold. The skipped half was shown
  cold on 11-02 Q2 (the shipments win, fix the copy), so every part of the row now has a
  cold pass on a later day.
- Score: status row 3 → 4 (the skip noted; a slip on "the fact wins" next time drops it).

### 2026-11-03: round Q3, Submodel 3 retest (item association; Distribuciones Faro, sales orders 230 and 231, purchase order 88)
- Asked live. Sales 230 (Hotel Brisa) line 1 10 kettles, sales 231 (Café Muro) line 1 5
  kettles, both filled by purchase 88 (Hervidores Sur) line 1 15 kettles. (a) the rows,
  (b) how many go to Hotel Brisa and why no quantity, (c) a `purchase_order_id` column on
  the sales order instead.
- Answer: (a) `order_item_association` rows, purchase line to sales line, no quantity ✓
  (a row of its own between two lines: the 11-02 slip fixed), but not counted out (two
  rows: 88/1 to 230/1, 88/1 to 231/1). (b) the link says which, not how many; a quantity
  would mean handling allocation ✓; many-to-many both ways ✓; how Hotel Brisa's 10 is
  known not answered (its own sales line's quantity) ✗. (c) read as a column on the sales
  line: "one purchase line per sales line" ✓ for that reading, but the column was on the
  sales order: it points at an order, not a line, so it can't say which sales line waits
  on which purchase line, and a sales order filled by two purchases can't be written ✗.
- Blame: (c) about 80/20 the user's (the question said "on the sales order"); the misread
  matters because the level is the 11-02 gap.
- Score: association stays 3. Next: the level (line to line, never the order) and the
  how-many read from the sales line.

### 2026-11-03: round Q4, Submodel 1 retest (scoped roles; Clínica Delta, sales order 240)
- Asked live. Andrés (the clinic's office manager) phones it in, Sofía (our clerk) keys
  it, Hugo gets full credit, the clinic pays. Line 1 a reception desk to the clinic, used
  by its front desk; line 2 a chair to Dr. Paula Ríos's home, used by her.
- Answer: (a) PLACED_BY Clínica Delta, TAKEN_BY Oficinas Lux, BILL_TO Clínica Delta,
  ENTERED_BY Sofía, SALESPERSON Hugo 100 ✓ (the 11-02 ENTERED_BY misuse fixed). (b) line 1
  SHIP_TO the clinic ✓, END_USER "front desk" ~ (a party only if the clinic's units are
  tracked as organizations; the question gave none, so the clinic); line 2 SHIP_TO and
  END_USER Dr. Ríos ✓, with SHIPPING postal addresses as `order_item_contact_mechanism`
  rows on each line ✓ (unasked). (c) not answered; Andrés left off the order, which is
  right: the clinic places it, Sofía keys it; he is the clinic's contact, a Ch 2
  relationship, not an order role.
- The 11-02 targets (line roles for a person who isn't the payer, ENTERED_BY vs the
  placer's contact) met cold.
- Score: scoped roles 3 → 4 (the why in (c) unsaid; second skipped last part this round).

### 2026-11-04: round Q1, Submodel 3 retest (item association; Vinos Altamar, sales orders 300 and 301, purchase orders 95 and 96)
- Asked live. Sales order 300 (Restaurante Olivo): line 1 12 Albariño, line 2 6 Rioja.
  Sales order 301 (Hotel Mirador): line 1 18 Albariño. No stock. Purchase order 95 (Bodega
  Rías) line 1 30 Albariño, for both; purchase order 96 (Bodegas Haro) line 1 6 Rioja.
  (a) the association rows, (b) how many of 95's 30 are Mirador's and where it's read,
  (c) a `purchase_order_id` column on the sales order instead.
- Answer: (a) 95/1 → 300/1, 95/1 → 301/1, 96/1 → 300/2, no quantity ✓ cold; called
  "product association rows" (Ch 3's table) and drawn purchase → sales (the book reads
  sales → purchase, "used to fulfill"): slips, no data changes. (b) the link points, it
  doesn't allocate; the question can't be answered; a quantity would need guards when
  either side's quantity changes ✓. (c) can't tell which purchase line fills which sales
  line, and a sale can't point at two purchases ✓ (order 300 needs 95 and 96; not named).
- Claude first graded (b) ✗ ("read 18 off Mirador's sales line"); the user's pushback
  ("you are allocating") was right: that reading assumes 301/1 draws only on 95 and none
  from stock, which the link (used to fulfill, not fully fulfills) doesn't guarantee. Point
  17's outcome says the split isn't recorded. The tracker's retest note (the how-many read
  from the sales line) was Claude's key and contradicted NOTES; the 11-02 and 11-03 "how
  many" misses were the key's fault, not the user's (11-03's order-level miss stands).
- Score: association 3 → 4.

### 2026-11-04: round Q7, maintenance (every price change a typed row; Juguetería Nogal, order 410)
- Asked live. Line 1: two train sets at €45; line 2: a dolls' house at €120. 10% off the
  train sets, €12 delivery for the order, €6 extra for Mallorca, IVA 21% on the order.
  (a) the adjustment rows (Apply), (b) "discount, delivery, surcharge and tax columns on the
  order" (Evaluate).
- Answer: (a) DISCOUNT 10% on line 1 ✓ cold; SHIPPING AND HANDLING €12 on the order ✓;
  SURCHARGE €6 on the order ✓; the tax on the order as a percentage ✓, but written 12 for 21
  ✗ (a slip) and called "tax rate" for SALES TAX ~; signs as − for the discount, + for the
  rest ✓, though the model stores both positive and the sign comes from the type (unsaid ~).
  (b) one column per kind merges two charges of the same kind and loses which is which and
  where it came from ✓; that a column on the order can't hold the train-set discount on one
  line, and that a new kind of charge needs a new column, unsaid ✗.
- Score: every price change a typed row stays 4 ((a) placed the discount on the line
  cold); next time, the line-level break and the new-kind break in (b).

### 2026-11-07: round Q2, Submodel 1 retest (rules beside facts; Vivero Encina, sales order 520)
- Asked in chat, cut short and one part at a time after the user found the phone text too
  long ("contractors only until 31 Dec 2026" in Claude's cut, not "from 1 Jan 2027"; the
  one-bill-to rule dropped). Closed on (a) only (the user's call): (b) the check and its
  date and (c) cardinality in the rule table were not asked.
- Answer: (a) salesperson → employee and salesperson → contractor as two rows ✓ cold, the
  contractor rule ended with a thru date, not deleted ✓ (31 Dec 2026 for the exclusive 1 Jan
  2027, Claude's wording, not counted), bill-to → bill-to customer ✓, approver → null ✓
  (with a "?"); but written as rows of `order_role_type` ~ (the hat list; the rules go in
  `order_role_rule` beside it, agreed at the overview and only built today), no order kind ~.
  Facts: Nuria SALESPERSON ✓, Jardines Ribera BILL_TO ✓, Marcos "as a contractor" ✗ as
  written (the hat is SALESPERSON; CONTRACTOR is his standing role, read by the check), the
  50/50 left out, volunteered as "the split doesn't happen and a data-quality query flags
  Marcos" ~ (the query ✓, but the facts are stored as they happened; the rule only flags).
- Discussion: what `order_role_rule` holds (kind, hat, required standing role or null,
  dates); the order kind because hats are neutral (BILL_TO needs BILL_TO_CUSTOMER on a
  sale, INTERNAL_ORGANIZATION on a purchase); the rule points at a role type, the fact at
  the party, and only the check walks party → party_role. The user had the table built in
  a side session (`claude/order-role-rule-b262b3`, not merged yet).
- Score: rules beside facts stays 3. Next: (b) and (c) cold (facts stored, flagged after
  the fact on the order date; no cardinality in the rule table), the hat vs the standing
  role on a fact row.

### 2026-11-08: round Q2 (b, c), Submodel 1 retest (rules beside facts; Vivero Encina, sales order 520)
- Short, sent on WhatsApp 2026-11-07, answered in chat today. Order 520 on 12 Jan 2027,
  Nuria an employee and Marcos a contractor selling it 50/50; contractors stop being
  salespeople from 1 Jan 2027; one bill-to per order. (b) what gets flagged, by what, when;
  the same order dated 15 Dec 2026 (Analyze). (c) "add a max-per-order column to the rule
  rows" for the one bill-to: right place, why? (Evaluate).
- Key: (b) Marcos (the only salesperson rule in force needs EMPLOYEE, he holds CONTRACTOR),
  flagged by the data-quality check after the fact, nothing blocked; Nuria passes; dated
  15 Dec 2026 it passes, the rule read as of the order's date. (c) no: a rule row says
  which hat and which standing role, not how many; a hat with several rule rows would carry
  several counts that can disagree; cardinality is its own check query with a bad seed row.
  Spoilers in the (a) feedback: grade (b) on the dates and (c) on the why.
- Answer: (b) flagged by a data-quality query (spoiled, not counted); "or a validation rule
  in the backend" ~ (blocking at insert loses the fact as it happened: the order was sold
  50/50, the rule only flags it); Marcos not named as the one flagged, nor why ~. Dated in
  December: not flagged, the rule's time frame covers the order ✓ cold (the date reasoning).
  (c) "that was what I would do" ✗ (the verdict); against it: harder to read ~, only the
  bill-to would use the column ✓ (a type-only nullable column, Q5's cost seen unprompted),
  "no place holds that rule, only a convention" ✓ (nothing says which rows may fill it).
  Missed: several rule rows for one hat, each with its own count, can disagree; where it
  belongs (its own check query).
- Score: rules beside facts stays 3 (the dates cold, but the verdict in (c) went the wrong
  way). Next: cardinality cold (its own check, not a column), flag don't block.
### 2026-11-07: round Q6, Submodel 1 maintenance (the line; Informática Lince, order 530)
- Short version, asked in chat, (a) only (the user tired): two Lince 14 laptops at €1,100,
  both with the 32 GB upgrade (+€150 each), the studio's logo engraved on both lids, a
  one-off job (€20 each). (a) the order lines: product, feature or neither, quantity, unit
  price, ordered for (Apply). The split was cut (both laptops alike).
- Answer: line 1 Lince 14 (product) ×2 at 1,100 ✓, "serial numbers, but one row" ✓; line 2
  the 32 GB upgrade (feature) ×2, ordered for line 1 ✓, its unit price written "32" ~ (a
  slip for 150); line 3 neither ×2 at 20, ordered for line 1 ✓. The feature justified by
  "some labour is needed" ~ (labour is a cost component, D18; it's a feature because the
  customer picks it on the laptop). The user owned up: the question listed "which line it's
  ordered for", and they would have missed it without that (the wording's hint, Claude's).
- Score: the line 4 → 3 (everything else cold, but ordered for no longer recalled unaided,
  by the user's own account). Next: ordered for cold, with no column list in the question.

### 2026-11-08: round Q2, Submodel 1 retest (the line; Floristería Lis, sales order 610)
- Short, both parts in one go (the user's new rule): 20 rose bouquets at €25, the hotel's
  name printed on each bouquet's ribbon, a one-off at €1 each. (a) the order lines (Apply),
  (b) why the ribbon is neither a product nor a feature (Understand). No column list.
- Answer: (a) line 1 the bouquet (product) ×20 ✓, its unit price written 20 ~ (25: a slip);
  line 2 neither product nor feature, the description ✓, ordered for line 1 ✓ cold and
  unprompted (the 11-07 gap); its quantity 1 at €1 ✗ (€1 each on 20 bouquets: ×20 at 1, or
  the line charges €1 instead of €20). (b) not in the catalogue, so only a description,
  and it has to be on the order ✓.
- Score: the line 3 → 4 (ordered for came back cold with no cue, neither and its why
  right); the two numbers are slips, but a line has to multiply out (quantity × unit
  price is what's charged).

### 2026-11-08: round Q6, Submodel 2 maintenance (amount or percentage; Herbolario Salvia, order 620)
- Short, both parts in one go: 3 teas at €8 and a tea set at €46 with €6 off it; on the
  order a €5 delivery and a 10% member discount. (a) the adjustment rows (Apply), (b) the
  total, what the 10% is taken from, and why (Understand).
- Answer: (a) DISCOUNT amount 6 "on the tea line" ✓ (read as the tea set's line; the
  wording could mean the teas); shipping amount 5 on the order ✓; DISCOUNT percentage 10
  on the order ✓. (b) the lines before any adjustment, 24 + 46 = 70 ✓ cold, 10% of 70 = 7
  ✓ (written "70 × .01", a typo), total 62 ✓. The why not given ✗ (each percentage of the
  value before any adjustment, so the result doesn't depend on the order adjustments are
  applied in and none is taken on another); it was the weak part on 10-28 too ("we
  decided").
- Score: amount or percentage 4 → 3 (the numbers and the base cold, but the why, asked,
  missing again). Next: the why cold.

### 2026-11-10: round Q4, Submodel 1 retest (rules beside facts; Imprenta Sol, order 640)
- Short, live, both parts in one go: rule "exactly one bill-to per sales order"; order 640
  keyed with two, Café Luna and its parent Grupo Luna. (a) where the rule lives and what
  it does about 640 (Analyze), (b) block the insert: what each way gives and costs
  (Evaluate).
- Answer: (a) the rule tables hold the allowed hats (order and item), with no count, so
  any number of bill-tos fits ✓ cold (the rule table says which, not how many). Then a
  menu, no pick ✗: a data-quality query ✓, "add the column" ✗ (the 11-08 verdict: several
  dated rule rows per hat would carry counts that disagree), or app validation; and "a
  future solution, not something we have" ✗ (4.5's check, more than one row for a job the
  columns held once, already counts per order and role type). What it does about 640 not
  said ✗ (flags it after the fact, both rows stay stored). (b) blocking gives clean data
  from then on ✓; its costs not given ✗ (needs a trigger or app code, can't keep the order
  while someone sorts out who pays, a changed dated rule would block rows legal on their
  date); flagging's side not given ✗.
- Score: rules beside facts stays 3 (no count in the rule table cold, but the column
  still on the menu, no flag, and (b) one-sided). Next: pick the check query and say why
  not the column; what a flag does to the facts; both sides of block vs flag.

### 2026-11-10: round Q5, Submodel 2 retest (amount or percentage; Joyería Plata, order 650)
- Short, live, both parts in one go: a ring at €120 and two chains at €30, 10% off the
  ring; on the order 5% off for cash and a €10 gift wrap. (a) the adjustment rows (Apply),
  (b) what the 5% is taken from, and why (Understand).
- Answer: (a) DISCOUNT percentage 10 on line 1 ✓; DISCOUNT percentage 5 on the order ✓;
  FEE (or MISCELLANEOUS_CHARGE) amount 10 on the order ✓. All cold. (b) the total before
  any discount is applied ✓ (said "discount", where the key says any adjustment: the gift
  wrap stays out of the base too ~). Why: nothing records the order adjustments are
  applied in, so a base taken after another adjustment would need an extra sequencing
  column on the types ✓ cold (the why, missed on 10-28 and 11-08, now in the user's own
  framing: the result doesn't depend on the order of application). Not said: none is
  taken on another.
- Score: amount or percentage 3 → 4 (rows and base cold, the why given unprompted).

### 2026-11-11: round 2026-11-10 Q7, Submodel 1 maintenance (contact mechanisms on the order and the line; Café Norte, order 660)
- Short, both parts in one go: order 660 placed from compras@hotelalba.es, billed to Calle
  Mayor 5; line 1 to Calle Sur 2; line 2 to Paseo 8, call Luis on 600 111 222. (a) where
  each goes (Apply), (b) line 1 moves to Calle Sur 4: what changes, what doesn't (Analyze).
- Answer: (a) every mechanism in `contact_mechanism`, linked through the two typed tables
  ✓; the e-mail ORDER_PLACING and Calle Mayor 5 BILLING on the order ✓; line 1's address
  SHIPPING ✓ (written "Calle Mayor 2" for Calle Sur 2, a slip); the phone on line 2 as
  DELIVERY_CONTACT ✓. Line 2's Paseo 8 SHIPPING row missing ✗. (b) a new SHIPPING row on
  line 1 for the new postal address ✓, the phone and the order's rows unchanged ✓; but
  "the other rows don't change" keeps line 1's Calle Sur 2 row too ✗: the table has no
  dates, so line 1 now ships to two addresses. The old row is replaced (or repointed);
  only the old address's own `contact_mechanism` row stays. The new address as a new
  `contact_mechanism` row (and on the hotel's party) not said.
- Score: contact mechanisms on the order and the line 4 → 3. Next: every line's SHIPPING
  row cold; a move replaces the line's link, the old address itself stays.

### 2026-11-11: round 2026-11-11 Q3, Submodel 1 retest (rules beside facts; Taller Roble, order 670)
- Short, both parts in one go: rule "one placing customer per sales order"; order 670
  keyed with two, Hotel Pinar and its owner Grupo Pinar. (a) where the rule lives and what
  happens to 670's rows (Analyze), (b) a max-per-order column on the rule table plus a
  blocked insert: one reason against the column, one gain and one cost of blocking
  (Evaluate).
- Answer: (a) "order_role_rule" ✗ as the rule's home: the user said in the same breath
  that it holds which hats are allowed, not how many ✓ cold (third round running), so the
  "one" lives nowhere in their answer; the count's own check, 4.5's "more than one of a
  job the columns held once", not named ✗ (missed 11-08 and 11-10 too; a menu item on
  11-10, gone today). Nothing happens to the rows ✓ (both stay stored). The flag on 670
  not said, not counted: the question asked about the rows, and a flag lists the order,
  it doesn't touch the rows (the question's wording, Claude's share). (b) no reason
  against the column ✗: "we'd lose the fact" is a cost of blocking (several dated rule
  rows per hat would carry counts that disagree; every other hat leaves it empty).
  Blocking's gain (saved data follows our rules) ✓ and its costs (the order can't be saved
  until the block is lifted; the fact of what came in is lost) ✓: both sides, the 11-10
  gap fixed.
- Score: rules beside facts 3 → 2. The two gaps the retest targeted (the check holds the
  count, why not the column) both came back missing; only block vs flag improved. A gap
  that reappears lowers its row. Reinforce through the schema: 4.5's check query in
  `queries.sql` and the seed order it catches (order 12571, two BILL_TO), then a fresh
  question next round.
- Discussion (after the hint "a hat can have several dated rule rows"): the other hats
  leave it null or 0, which confuses ✓; old orders would disagree when the number changes
  ~: that's the dated rule's job (a change is a new rule row, and the check reads the
  rule as of the order's date). The point missed: one hat has several rule rows at once
  (one per allowed standing role), so each carries its own max and they can say
  different things; the count is about the order and the hat, not about a pairing. Not
  cold, so the score stays 2.

### 2026-11-11: round 2026-11-11 Q5, Submodel 1 retest (contact mechanisms on the order and the line; Papelería Arce, order 680)
- Short, both parts in one go: order 680 from Colegio Pinar, placed by phone from 911 222
  333, billed to Calle Real 1; line 1 to Calle Real 1; line 2 to Avenida Lago 9, ask for
  Marta on 655 444 333. (a) where each address and phone goes (Apply), (b) line 2 moves to
  Calle Real 1: what changes, what doesn't (Analyze).
- Answer: (a) on the order: 911 222 333 and Calle Real 1 BILLING ✓; the phone's purpose
  written "contact" ~ (ORDER_PLACING, the line it was placed from; right cold on 11-10
  with an e-mail, so a naming slip). On the lines: Calle Real 1 SHIPPING on line 1 ✓,
  **Avenida Lago 9 SHIPPING on line 2 ✓ cold** (the 11-10 miss), 655 444 333
  DELIVERY_CONTACT on line 2 ✓. Tables named "order-role-contact-mechanism" and
  "order-item-role-contact-mechanism" ~: the links are order → mechanism and line →
  mechanism, with no role between (the rows themselves say "to the order", "to line 1",
  so a naming slip). (b) line 2's SHIPPING link updated to Calle Real 1 ✓: **the link
  repointed, no second row kept** (the 11-10 miss), no new address since Calle Real 1
  exists ✓. What doesn't change left implied ("this line gets updated"); Avenida Lago 9's
  own row and Marta's phone not considered ~.
- Score: contact mechanisms on the order and the line 3 → 4 (both targets cold; the
  purpose word and the "what doesn't" are thin, held to ORDER_PLACING next time).
- Discussion: asked what purpose Avenida Lago 9 could keep; on "the address row stays,
  the link changes" the user confirmed (b) meant the link only, the address row
  untouched ✓ (D24 held). The "own row not considered" above was implicit, not missed.

### 2026-11-13: question round, pending (wording in `docs/round-2026-11-13.md`; order in TODO)
- **Q1 key (requirements, the need; Hotel Brezo).** (a) Towels: INTERNAL, PRODUCT,
  quantity 200, required by 2026-12-01, budget 1,600, at the Laredo hotel facility, no
  parent (a product_requirement row, product optional; the size could be desired features).
  Stage: CUSTOMER (Congresos Mar's), WORK, required by 2027-01-15, at the Laredo hall
  facility; the customer through a requirement role, not a column. (b) Four values hide two
  independent questions: "every customer need" or "every work need" must list values; a
  new value on one axis (e.g. a third origin) doubles the list; the product subtype table
  can't key off one axis. Two columns, each exclusive, any pair allowed.
- **Q2 key (requirements, the commitment).** (a) Two order_requirement_commitment rows:
  PO 95 line 1 → towels, 120; PO 97 line 1 → towels, 80 (the need is 200; 20 of line 1's
  100 are not committed to it, so never more than the need; committing 100 is what the
  check catches). (b) The commitment is an allocation: how much of an order line goes to a
  need. The supplier, price and promise to deliver belong to the order (and its roles),
  the need exists before any order, one line can serve several needs and one need several
  lines; both are promises, the facts come with shipments and invoices.
- **Q5 key (rules beside facts, reinforce then fresh).** (a) The count check groups
  order_item_role by order item and hat (SHIP_TO) and lists line 2, two parties; the rows
  stay stored, flagged, nothing deleted. (b) The 2 goes in the check (a SALESPERSON branch,
  having count(distinct party) > 2 per order), not the rule table: SALESPERSON has two rule
  rows (EMPLOYEE, AGENT), each would carry its own max and could disagree, and the count is
  per order and hat, not per hat-and-standing-role pairing; every other hat leaves it empty.
  Warm: the reinforce came first, so 3 at most.

### 2026-11-13: round 2026-11-13 Q1, Submodel 4 first test (the need; Hotel Brezo)
- Short, both parts in one go. (a) Apply: the two requirement rows. Answer: towels
  INTERNAL + PRODUCT, by 2026-12-01, budget 1,600 ✓; stage CUSTOMER + WORK, by
  2027-01-15, at the Laredo facility, "build a stage" ✓; the two tags kept apart cold ✓.
  "Party: Laredo hotel" on the towels ✗ (a facility, needed at); "party: Congresos Mar" ✗
  (no party column: a requirement role); quantity 200 dropped (slip).
- (b) Analyze, first wording ("one column … four values", not saying it replaces the two
  tags) read as dropping the table, so the user listed the row's columns: Claude's share
  (about 70%), not counted. Reworded, cold: a new origin or kind means one new value per
  value on the other side ✓ (said "two columns for each", and on follow-up meant columns: the proposal pictured as a column per pair ✗; corrected: one column, a value per pair, nothing adds a column); "on the proposal
  they're added as columns" ✗ (ours is two columns, the proposal one). Not named: "every
  customer need" must list two values, and the two questions stop being independent.
- The user's question: why roles dated and the requirement not? Taught: date a row when
  the fact can stop being true while its parent lives on; the requirement's life is its
  status history, its crew changes (requirement role dated like party role; order role
  not, fixed at the order).
- Score: the need 0 → 3. Retest: the facility on every row, the party through a role,
  the single column's cost.

### 2026-11-13: round 2026-11-13 Q2, Submodel 4 first test (the commitment; Hotel Brezo)
- (a) Apply: two commitment rows ✓, PO 95 120 ✓, PO 97 100 ✗ (80: never more than the
  need; 220 > 200 is what the check catches); "order 95", not line 1 (~). The user asked
  how to know the committed amount when it isn't given: taught, it's our decision, capped
  by what's still uncommitted (200 − 120 = 80); the other 20 stay free.
- (b) Understand: what the order promised and what it allocates to the need differ, one
  value can't mean both ✓ cold. Not named: the supplier and price belong to the order.
- Score: the commitment 0 → 3. Retest: the cap cold, on the line.

### 2026-11-13: round 2026-11-13 Q5, Submodel 1 reinforce + warm retest (rules beside facts; Taller Roble, order 700)
- Reinforce text given first (the count lives in the check; the rule table holds hats
  allowed and standing roles, one row per pair, dated), so warm.
- (a) Apply: a data-quality query catches line 2, the rows stay, flagged ✓; grouped "by
  order and order item, one query each" ~ (line 2: by order item and hat, SHIP_TO).
- (b) Analyze: the 2 goes in the check ✓ (warm); why not a column: "I don't know" ✗,
  the fourth round without it. Given: SALESPERSON has two rule rows (EMPLOYEE, AGENT), so
  a max column would sit on both and could say 2 and 3; the count is about the order and
  the hat, not a hat-and-standing-role pair; every other hat leaves it empty.
- The user said they might be low and struggling to recall; offered to stop, they chose
  to carry on.
- Score: rules beside facts stays 2 (the why still missing; the rest warm).
- Discussion after grading: the user asked why not a max per pairing row. Taught grain:
  per-pair maxes allow 2 employees + 2 agents; the total belongs at order kind + hat, a
  grain the rule table lacks (shown as a hypothetical `order_role_limit` table, one row per
  kind + hat). The user's summary, fixed to "per order kind, not one order": understood,
  not cold, so no score change.

### 2026-11-14: question round, pending (wording in `docs/round-2026-11-14.md`; order in TODO)
- **Q2 key (the need, retest; Clínica Arén).** (a) Scanner: INTERNAL, PRODUCT, quantity 1,
  required by 2027-03-01, budget 30,000, at the Gijón clinic facility (a product
  requirement, product optional); a requirement role OWNER, Dr. Sanz, dated from creation.
  Hearing checks: CUSTOMER, WORK, from 2027-02-01 (the need's date; "monthly" in the
  description), at the Oviedo home facility; Residencia Olmo through a requirement role
  (REQUESTER), not a column; no facility put in as a party. (b) Ours: origin = 'CUSTOMER'.
  Theirs: type in ('customer product', 'customer work'), a list of values; a new kind or
  origin multiplies the values and every such filter must be edited; the two questions stop
  being independent, and the product subtype can't key off one axis.
- **Q3 key (the commitment, retest; Colegio Faro).** (a) PO 410 line 2 → the wing's need,
  200; PO 415 line 1 → the wing's need, 100 (the cap: 300 − 200); line 1 of PO 410 (desks)
  nothing; on the lines, not the orders. (b) Yes: line 1 has 50 left; a second commitment row,
  PO 415 line 1 → the library need, 50. One line can serve several needs, one need several
  lines; the line's committed total (150) never above its quantity, each need's never above
  the need.
- **Q4 key (rules beside facts, retest cold; Imprenta Vela).** (a) SALES, BILL_TO,
  BILL_TO_CUSTOMER, from the old date, open; SALES, BILL_TO, DISTRIBUTOR, from 2027-03-01,
  open. "At most one" lives in the count's data-quality check (order role rows grouped by
  order and hat, more than one party flagged). (b) The hat now has two rule rows, so a max
  column sits on both and they can disagree (1 and 2); the count is per order and hat,
  not per hat-and-standing-role pair (the grain: a value lives at the level it describes);
  every hat without a limit leaves it empty.
- **Q7 key (status, maintenance; Librería Onda, last 4 on 11-03).** (a) Order 720:
  ORDER_APPROVED 2027-02-03. Line 1: ORDER_SHIPPED 2027-02-05. Line 2: ORDER_BACKORDERED
  2027-02-05, ORDER_SHIPPED 2027-02-12. On 10 Feb line 2 is backordered: the latest row on
  or before that date. Rows added, never updated. (b) The shipment is the fact, the status a
  copy of it: trust the shipment and fix the status row's date to 13 Feb (and look for why
  they disagree).

### 2026-11-14: round 2026-11-14 Q2, Submodel 4 retest (the need; Clínica Arén)
- Short, both parts in one go. (a) Apply: scanner, product, budget 30,000, by 2027-03-01,
  INTERNAL ✓; hearing checks, CUSTOMER, at the Oviedo home facility ✓. Not written: Dr. Sanz
  as the scanner's OWNER and Residencia Olmo as the checks' REQUESTER (requirement role rows)
  ✗, the second round running; the Gijón clinic facility on the scanner ✗. "Service" for the
  checks ~ (the kind is WORK; good/service is Ch 3's product split). 1 Feb as the creation
  date ~ (it's when the checks are needed; creation is when we record the need). Quantity 1
  dropped (yesterday too).
- (b) Analyze: the filters not written ✗ (asked). The multiplication ✓, but "the number of
  columns" ✗ again (one column, a value per pair). "Adding a row is easier, no code change"
  unclear: a new value is a lookup row in both designs; what differs is what breaks.
  Given: ours `requirement_origin = 'CUSTOMER'`; theirs `requirement_type in
  ('CUSTOMER_PRODUCT', 'CUSTOMER_WORK')`, so every one-axis query hard-codes the list and
  silently misses a new kind; the two questions stop being independent.
- Score: the need 3 → 2 (the role and column gaps reappeared; the tags still cold).
  Reinforce next round: requirement role rows written for the people named, the facility
  on every row, one axis's filter on both designs.

### 2026-11-14: round 2026-11-14 Q3, Submodel 4 retest (the commitment; Colegio Faro)
- Short, both parts in one go. (a) Apply: PO 410 line 2 → the wing's need, 200 ✓; PO 415
  line 1 → 100 ✓ cold (the cap: 300 − 200, the 11-13 miss); on the lines ✓; the desks line
  left out ✓. The need written too: INTERNAL, PRODUCT, quantity 300 ✓ (the dropped quantity
  fixed), by 2027-09-01, the new wing as its facility ✓.
- (b) Understand: yes, 50 of line 1's 150 uncommitted ✓; "50 are on stock" ~ (ordered, not
  yet stock). The row that says so not written: a new commitment, PO 415 line 1 → the
  library's need, 50, so one line serves two needs. Read "what row says so" as what shows
  the 50 are free (the existing commitment beside the line): a fair reading, so the
  ambiguity is about half Claude's.
- Score: the commitment 3 → 4 (the cap and the line cold, the retest's points).

### 2026-11-14: round 2026-11-14 Q4, Submodel 1 retest cold (rules beside facts; Imprenta Vela)
- Short, both parts in one go. (a) Apply: BILL_TO + BILL_TO_CUSTOMER and BILL_TO +
  DISTRIBUTOR rows ✓, the DISTRIBUTOR from 2027-03-01 ✓; the BILL_TO_CUSTOMER row also dated
  from 2027-03-01 ✗ (it was in force before: its old from, open, untouched); the order kind
  SALES not written ~. "At most one" in a data-quality check ✓ cold.
- (b) Analyze: "each row describes what is allowed for a bill-to, not how many"; with several
  standing roles per hat, a max column is the max for that pair, not for the bill-to ✓ cold,
  the fifth round's first (the grain, from 11-13's talk, unprompted). A separate per-hat
  table with a max is the right grain for a limit kept as data ✓ (11-13's hypothetical
  `order_role_limit`); ours keeps it in the check. "Could disagree" not said, implied.
- Score: rules beside facts 2 → 3 (the why and the check cold; the old row's date wrong).

### 2026-11-14: round 2026-11-14 Q7, Submodel 3 maintenance (status; Librería Onda, last 4 on 11-03)
- Short, both parts in one go. (a) Apply: ORDER_APPROVED 2027-02-03 on the order,
  ORDER_SHIPPED 2027-02-05 on line 1, ORDER_BACKORDERED 2027-02-05 then ORDER_SHIPPED
  2027-02-12 on line 2 ✓ cold. On 10 Feb: backordered, the latest ✓; reasoned through when
  the row was entered ~ (the as-of reads the status date: the latest on or before 10 Feb);
  a status dated ahead of the event called wrong, since a status records what happened ✓.
- (b) Evaluate: the shipment is the fact, the status its copy; fix the copy ✓. Looking for
  why they disagree not said.
- Score: status holds 4.

### 2026-11-15: question round, pending (wording in `docs/round-2026-11-15.md`; order in TODO)
- **Q1 key (the need, reinforce; Hoteles Brisa).** (a) `requirement`: INTERNAL, PRODUCT,
  "40 mattresses", quantity 40, required by 2027-04-01, budget 12000, created 2027-01-10,
  needed at the Cádiz hotel (a facility row). A `product_requirement` row (product optional).
  `requirement_role`: Marta REQUESTER from 2027-01-10; Luis OWNER from 2027-01-10. (b) Ours:
  `where requirement_kind = 'PRODUCT'`. Theirs: `where requirement_type in
  ('INTERNAL_PRODUCT', 'CUSTOMER_PRODUCT')`. Cost: every filter on one axis lists values from
  the other; a new value on one axis (a PARTNER origin, say) multiplies the values and means
  editing every filter that names them. Two independent facts, two columns. Full (c): roles
  are dated, typed and open (more than one, an APPROVER, a hand-over), columns hold one each.
- **Q2 key (desired features; Fitness Norte).** (a) `requirement` CUSTOMER, PRODUCT, quantity
  10, by 2027-05-01, at the Bilbao gym (facility); Gimnasio Atlas a REQUESTER role (not asked,
  welcome). `product_requirement` with `product_id` null (no model picked). `desired_feature`:
  incline (a Ch 3 `product_feature`) `optional_ind` false; heart-rate monitor `optional_ind`
  true. (b) No product is chosen yet: the customer says what they want, in features, and
  several products may meet it; the quote or order picks the product later. Ch 3's features,
  so they can be matched to products. Full (c): `product_feature_applicability` (which
  products offer the incline and folding, as standard or optional).
- **Q3 key (rules beside facts, retest; Editorial Pino).** (a) `order_role_rule`: (SALES,
  SALESPERSON, EMPLOYEE, from 2020-01-01, thru 2028-01-01): the old row keeps its own from
  and gets a thru; (SALES, SALESPERSON, CONTRACTOR, from 2027-07-01, open). (b) The
  data-quality query: each order role needs a rule row for its order kind and hat, in force
  on the order date, whose required role the party holds. On 2028-02-15 only the CONTRACTOR
  row is in force; Ana holds EMPLOYEE, so 770 is flagged. Full (c): 765 is fine (the EMPLOYEE
  row still in force on 2027-12-10); undated rules would flag 765 after 1 Jan 2028, judging
  an old order by today's rule.
- **Q4 key (requirement roles and status; Colegio Mar). Roles warm after Q1.** (a)
  `requirement_role`: Pilar OWNER on the refit from 2027-01-10; Jordi OWNER on the lighting
  (OWNER is set per requirement, a part's may differ; the flooring's owner unstated, so no
  row, or Pilar if asked). `requirement_status`: refit REQUIREMENT_CREATED 2027-01-10,
  REQUIREMENT_APPROVED 2027-01-20. (b) Lighting REQUIREMENT_FULFILLED 2027-03-01, a row on the
  lighting. The refit isn't done: its own latest status is APPROVED, and the flooring is
  still open; a part's status says nothing of its parent's. Full: Jordi's row thru
  2027-02-15, Pilar OWNER on the lighting from 2027-02-15; (c) a column holds one value, so
  the history (when created, approved) is lost.
- **Q6 key (scoped roles, maintenance; Viveros Norte, order 750).** (a) `order_role`:
  PLACED_BY Hotel Sol, BILL_TO Hotel Sol, TAKEN_BY us (Viveros Norte), ENTERED_BY Eva,
  SALESPERSON Tomás (100). `order_item_role`: line 1 SHIP_TO Hotel Sol; line 2 SHIP_TO
  Carlos Díaz. (b) Each line can go to a different party; one ship-to on the order can't say
  that line 2 goes to Carlos. Full (c): a data-quality query summing `percent_contribution`
  per order for SALESPERSON, flagging any order not at 100.
- **Q7 key (terms, maintenance; Imprenta Duna, PO 760).** (a) `order_term` on line 1:
  DELIVERY_WITHIN_DAYS 3, NONPERFORMANCE_PENALTY_PCT 5. `order_term` on the order:
  PAYMENT_DUE_DAYS 30. The €15 an `order_adjustment` SHIPPING_AND_HANDLING 15 on the order.
  (b) A term is an agreed condition, not money: the 5% may never apply, and it changes no
  price now; an adjustment changes what the order costs. Full (c): once late, the penalty
  becomes money on a later document (an invoice or credit, Ch 7), not on the order.

### 2026-11-15: round 2026-11-15 Q1, Requirements reinforce (the need; Hoteles Brisa)
- Warm (the teach came first). (a) INTERNAL + PRODUCT, quantity, required by, budget and
  creation date ✓; Marta a REQUESTER role row from 2027-01-10 ✓ (role rows written, the
  11-14 miss fixed); Luis typed APPROVER ✗ ("answers for it" is OWNER), no from date; the
  Cádiz hotel facility missing ✗ (third time, right after the teach). (b) Ours filters the
  kind alone, theirs lists every value with product in it, a new origin multiplies the
  values and every filter must be edited ✓ (filters described, not written; "one row" meant
  one value, the user clarified). Stays 2: retest cold next round (the facility, OWNER vs APPROVER).

### 2026-11-15: round 2026-11-15 Q2, Requirements first test (desired features; Fitness Norte)
- Cold. (a) CUSTOMER + PRODUCT, quantity 10, by 2027-05-01, the Bilbao gym facility ✓
  (the facility at last); a features table hanging off the need, one row per feature ✓
  (named "requirement-feature", the model's `desired_feature` ~); must vs nice not
  written ✗ (`optional_ind`: incline false, monitor true); the product subtype with no
  product not named ~; Gimnasio Atlas's REQUESTER role not written (not asked). (b) the
  features list what any product must satisfy, no product picked ✓. 0 → 3.

### 2026-11-15: round 2026-11-15 Q3, retest (rules beside facts; Editorial Pino, salesperson)
- Cold. (a) EMPLOYEE from 2020-01-01 thru 2028-01-01 (the old row keeps its own from, the
  exclusive thru) ✓, CONTRACTOR from 2027-07-01 open ✓: the 11-14 miss fixed. SALES not
  named again ~. (b) a data-quality query ✓; "it reads row #1" ✗: the check reads the
  SALES + SALESPERSON rules in force on the order date (2028-02-15), which is only #2; Ana
  holds EMPLOYEE, not CONTRACTOR, so no in-force rule matches and 770 is flagged. #1 is
  out of force that day. The as-of reading not shown: stays 3.

### 2026-11-15: round 2026-11-15 Q4, Requirements first test (roles and status; Colegio Mar)
- Roles warm after Q1. (a) Pilar and Jordi both OWNER ✓ (which requirement each is on left
  implied ~; no from dates ✗). The APPROVED status put on the lighting ✗ (the refit was
  approved); the creation date read from the requirement's own column ✓ (fair: the column
  exists; a CREATED status row would start the history). (b) The lighting's status row on
  1 Mar ✓ ("completed" for REQUIREMENT_FULFILLED ~); the status a copy, the fact in the work
  effort (Ch 6) ✓ unprompted. Whether the refit is done not answered ✗ (no: its own latest
  status is APPROVED and the flooring is open; a part's status isn't its parent's). 0 → 2.

### 2026-11-15: round 2026-11-15 Q6, maintenance (scoped roles; Viveros Norte, order 750)
- Cold. (a) PLACED_BY Hotel Sol, ENTERED_BY Eva, SALESPERSON Tomás 100, on the order ✓;
  BILL_TO Hotel Sol missing ✗ ("pays for it" in the scenario), TAKEN_BY us missing ✗. A
  SHIP_TO role on each line ✓, the party on each not named ~ (implied by the addresses);
  unasked, each line's SHIPPING contact mechanism, the hotel's and Carlos's homes ✓. (b)
  lines ship separately; one ship-to on the order loses that ✓. 4 → 3.

### 2026-11-16: question round, pending (wording in `docs/round-2026-11-16.md`; order in TODO)
- **Q1 key (the need, reinforce; Clínica Vega).** (a) `requirement`: INTERNAL, PRODUCT,
  "6 examination couches", quantity 6, required by 2027-06-01, budget 4800, reason "the old
  ones failed inspection", created 2027-02-05, `facility_id` the Sevilla clinic (a Ch 2
  facility row). A `product_requirement` row (product null). `requirement_role`: Nuria
  REQUESTER from 2027-02-05; Raúl OWNER from 2027-02-05 ("answers for it"); Elena APPROVER
  from 2027-02-12 ("signed it off"). (b) An address is how to reach a place, a facility is
  the place itself: a building we have, with its rooms, its stock, its parties and its own
  addresses (Ch 2, facility vs postal address). Storing the address loses the link to the
  clinic (no "every need of the Sevilla clinic"), breaks when the clinic's address changes
  or is fixed, and confuses where it's needed with where it's delivered (chosen on the
  order). Full: Raúl's OWNER thru 2027-04-01, Sara OWNER from 2027-04-01; (c) a column holds
  one owner with no dates: the hand-over overwrites Raúl, and a second approver needs a
  new column.
- **Q1 graded 2026-11-17 (short, reinforce, right after the teach): the need stays 2.**
  (a) quantity, date, budget, PRODUCT ✓; the Sevilla clinic as the facility ✓, Nuria
  REQUESTER, Raúl OWNER, Elena APPROVER with their dates ✓ (the two 11-15 misses fixed, but
  straight after a teach with a twin example, so with help). INTERNAL missing ✗ (the
  "whose" column), the creation date and the reason missing ✗; "product: examination
  couches" unclear (description, the product subtype with no product). Raúl's date left
  "not specified" (the scenario gave none; mostly Claude's share, not counted: the need's
  creation date is the natural pick, and from_date is not null). (b) "we lose the place
  where it's needed" ~: the address also says where; what is lost unsaid (the link to the
  clinic as a thing: all its needs, its stock and rooms; the address changing or being
  fixed; where it's needed vs where it's delivered). Retest cold next round.
- **Q2 key (requirement roles + status; Museo Alba).** (a) On the room: Inés OWNER from
  2027-03-01; statuses REQUIREMENT_CREATED 2027-03-01, REQUIREMENT_APPROVED 2027-03-15. On
  the alarms (`part_of_requirement_id` the room): Pablo OWNER from his start (2027-03-01 or
  when stated), REQUIREMENT_APPROVED 2027-03-20 (a CREATED row welcome). (b) No: the room's
  own latest status is still APPROVED. The parts' FULFILLED rows (cases 05-01, alarms 05-10)
  say nothing of the parent's. Someone records REQUIREMENT_FULFILLED on the room when it's
  confirmed (10 May or later); the model doesn't roll statuses up, because a parent may need
  more than its parts (the room's own sign-off) and a status is a recorded fact, not a
  sum. Full: cases REQUIREMENT_CANCELLED 2027-03-25; (c) parents with no open part (every
  part's latest status FULFILLED or CANCELLED) whose own latest status isn't.
- **Q2 graded 2026-11-17 (short): requirement roles + status 2 → 3.** (a) Inés OWNER on
  the room, Pablo OWNER on the alarms ✓; APPROVED 15 Mar on the room, APPROVED 20 Mar on
  the alarms ✓ cold (the 11-15 miss, the parent's status on a part, fixed); the creation
  date on the requirement row ✓ (a CREATED status not written, welcome only). Roles undated
  again ✗ (second time). (b) a new FULFILLED row on the room once both parts are fulfilled
  ✓ (no rollup assumed, the 11-15 unanswered part); "the room row is linked to" its parts ~
  (the link is on the part, part_of_requirement_id); why the model doesn't write it
  unanswered ✗ (a status is a recorded fact, not a sum; a parent may need more than its
  parts). Retest: dated roles, the why.
- **Q3 key (rules beside facts, retest; Bodegas Cerro).** (a) `order_role_rule`: (SALES,
  PLACED_BY, CUSTOMER, from 2022-01-01, open); (SALES, PLACED_BY, DISTRIBUTOR, from
  2027-03-01, open). Nothing closes: a thru on the CUSTOMER row is wrong. (b) The check
  reads, for each order, the SALES + PLACED_BY rules in force on the order date. 801
  (2027-02-10): only the CUSTOMER row is in force; Vinos Ruta holds DISTRIBUTOR, so 801 is
  flagged. 802 (2027-04-05): both rows in force; the DISTRIBUTOR row matches, so 802 passes.
  Running it "today" changes nothing: the order date picks the rules. Full: the CUSTOMER
  row thru 2028-01-01; 803 flagged (only DISTRIBUTOR in force on 2028-03-03); (c) editing
  the row rewrites history: 801-era orders by customers would be judged by the new rule.
- **Q3 graded 2026-11-17 (short): rules beside facts 3 → 4.** (a) both rows, SALES +
  PLACED_BY, CUSTOMER from 2022-01-01 and DISTRIBUTOR from 2027-03-01, neither closed ✓
  cold. (b) 801 flagged ✓ cold, which only the as-of reading gives; the mechanism first
  said as "that time frame" ~, then, on a probe (order date or today?), the order date
  ✓, and the rows per order ✓ (801 the CUSTOMER row only, 802 both). The 11-15 miss (the
  expired row read) fixed.
- **Q4 key (desired features; Muebles Roble).** (a) `requirement` CUSTOMER, PRODUCT, quantity
  15, by 2027-09-01, `facility_id` the Valencia office; `product_requirement` with
  `product_id` null; `desired_feature`: armrests `optional_ind` false, headrest
  `optional_ind` true (both Ch 3 `product_feature` rows). (b) `product_requirement.product_id`
  set to the Ergo 300. The desired features stay: they record what the customer asked for,
  so the pick can be checked against them (and a later pick, too). Full: Despacho Lago
  REQUESTER from its date; (c) Ch 3's `product_feature_applicability` for the Ergo 300 and
  armrests (standard or optional, in force): the must needs a row; none = it fails the need.
- **Q4 graded 2026-11-17 (short): desired features stays 3.** (a) CUSTOMER, PRODUCT, 15,
  by 1 Sep ✓; the product subtype with no product yet ✓; armrests optional_ind false,
  headrest true ✓ cold (the 11-15 miss fixed). "Model" written as a third desired feature,
  optional ✗: the model is the product (product_id, null for now), not a feature. The
  Valencia office (facility) missing ✗; the description put on the subtype ~ (it is on
  requirement). (b) product_id set on the product subtype ✓, the features stay ✓; why: a
  record of the need as raised ~ (the use unsaid: the pick, and any later pick, is checked
  against them).
- **Q6 key (terms, maintenance; Café Duna, PO 830).** (a) `order_term` on line 1:
  DELIVERY_WITHIN_DAYS 5. `order_adjustment` on line 2: DISCOUNT, percentage 3. `order_term`
  on the order: PAYMENT_DUE_DAYS 60. `order_adjustment` on the order: SHIPPING_AND_HANDLING,
  amount 12. (b) A term is an agreed condition read through its type, not money: the 60
  days changes no price; the €12 and the 3% change what the order costs. Full (c): nothing
  on the order; the delivery date lives on the shipment (Ch 5), compared with the term.
- **Q6 graded 2026-11-17 (short): terms 4 → 3.** (a) all four cold ✓: the 5 days
  a term on line 1, the 3% a percentage adjustment on line 2, the 60 days a term on the
  order, the €12 a shipping adjustment (amount) on the order. (b) ✗ in part: "an adjustment
  can only handle money, a term handles numbers not tied to currency" is a unit test, not
  the effect test. It puts these four right, but the 3% is no currency either, and a
  late-delivery 10% penalty (Pastelería Nube, 11-03) is about money yet is a term. The
  test is whether the row changes what the order costs (adjustment) or states a condition
  agreed for it (term). The "not money" wording on the tracker row and card 12 invites
  the unit reading (Claude's share of the blame).

### 2026-11-18: question round, pending (wording in `docs/round-2026-11-18.md`; order in TODO)
- **Q1 key (the need, retest cold; Panadería Sol).** (a) `requirement`: INTERNAL, PRODUCT,
  "2 new ovens", quantity 2, created 2027-03-03, required by 2027-07-01, budget 9000,
  reason "the old ones use too much power", `facility_id` the Granada bakery (a Ch 2
  facility). A `product_requirement` row, `product_id` null (no model yet). Role rows not
  asked (a REQUESTER welcome). (b) An address is how to reach a place; a facility is the
  place itself. Any two of: the link to the bakery as a thing (every need of the Granada
  bakery, its stock and rooms); the address can change or be fixed while the bakery stays,
  and the need would point at the old street; where it's needed vs where it's delivered
  (chosen on the order). Full: Lucía REQUESTER from 2027-03-03, Andrés APPROVER from
  2027-03-10 (OWNER not stated: don't invent one); (c) one fused column needs a value per
  pair, a new origin or kind multiplies them, and "every internal need" becomes a pattern
  match; the two facts are independent.
- **Q2 key (scoped roles, retest; Imprenta Luz, order 840).** (a) `order_role`: PLACED_BY
  Hotel Sur; TAKEN_BY Imprenta Luz (us); BILL_TO Grupo Sur ("pays"). `order_item_role`:
  line 1 SHIP_TO Carla Vidal (a person; END_USER welcome); line 2 SHIP_TO Hotel Sur,
  INSTALLER Hugo Paz. (b) A column per hat holds one party: the two lines ship to different
  parties, so one ship-to on the order can't say which; on the order Hugo would read as
  installing the menus too; each new hat (INSTALLER) means a new column, and a second party
  in a hat (two salespeople) needs another. Full: BILLING on the order (Grupo Sur's Madrid
  address), line 1 DELIVERY_CONTACT Carla's mobile, SHIPPING per line (Carla's or the
  hotel's address); (c) the employee is his standing role (Ch 2, dated, on our books); the
  hat is what he does on this one line (Ch 4); the rule beside the facts may require the
  standing role for the hat.
- **Q3 key (desired features, retest; Bicis Monte).** (a) `requirement` CUSTOMER, PRODUCT,
  "10 bikes", quantity 10, required by 2027-05-01, `facility_id` the Jaca clubhouse;
  `product_requirement.product_id` the Trail 5; `desired_feature`: disc brakes
  `optional_ind` false, carbon frame `optional_ind` true (both Ch 3 `product_feature`
  rows). (b) The Trail 5 is the product (what we'd sell, one per need, on the product
  subtype); a feature is a property any product may offer. The features record what the
  club asked for, so the Trail 5 (or any later pick) can be checked against them. Full:
  Club Ciclista Pico REQUESTER from its date; (c) Ch 3's `product_feature_applicability`:
  rim brakes STANDARD for the Trail 5, no row for disc brakes, so the pick fails the must:
  pick another product or go back to the club (a data-quality query can flag it).
- **Q4 key (terms, retest the why; Talleres Brío, PO 850).** (a) `order_term` on line 1:
  NONPERFORMANCE_PENALTY_PCT 5. `order_adjustment` on the order: DISCOUNT, percentage 2.
  (b) The test: is it in the price now? The 2% changes what the order costs today; the 5%
  is a condition agreed for an event that may never happen, so it changes no price on the
  order (both are percentages, both about money: the unit doesn't decide). Full:
  `order_term` on line 2 DELIVERY_WITHIN_DAYS 10; `order_adjustment` on the order
  SHIPPING_AND_HANDLING amount 40; (c) the order stays as agreed; the late delivery is a
  fact on the shipment or receipt (Ch 5), compared with the term; the 5% becomes money
  later (a charge or credit on the invoice, Ch 7), not a row on the order.
- **Q5 key (requirement roles + status, retest dated roles and the why; Colegio Sierra).**
  (a) On the refit: Marta OWNER from 2027-02-01. On the lights (`part_of_requirement_id` the
  refit): Pedro OWNER from 2027-02-15. The shelves (part of the refit) named by no one: no
  role row needed. (b) No: the refit's own latest status is whatever was recorded on it,
  not FULFILLED; the parts' FULFILLED rows (shelves 04-01, lights 04-20) say nothing of the
  parent. A status is a recorded decision, not a sum: the parent may need more than its
  parts (its own sign-off), so the children can prompt it, never write it; someone records
  FULFILLED on the refit. Full: REQUIREMENT_APPROVED on the refit 2027-02-10; Pedro's OWNER
  thru 2027-03-01, Ana OWNER on the lights from 2027-03-01; (c) parents with no open part
  (every part's latest status FULFILLED or CANCELLED) whose own latest status isn't.
- **Q1 graded 2026-11-18 (short, cold, no teach first): the need 2 → 3.** (a) INTERNAL,
  PRODUCT, the reason, created 2027-03-03, required by 2027-07-01, budget 9000, the Granada
  bakery as `facility_id` ✓ cold: the 11-17 misses (INTERNAL, creation date, reason) all
  fixed. Quantity 2 missing ✗ (dropped on 11-13, 11-14 and now). The description put on
  `product_requirement` ~ (it is on `requirement`; the subtype holds only the product, null
  here). Unasked, not counted but flagged: the bakery as REQUESTER ✗ (`requirement_role`
  holds a party; the bakery is a facility, a place; the requester is whoever logged it, us
  or a person), our organization OWNER ~ (fine when no person is named), "order roles" for
  requirement roles (word check). (b) the address changes or is fixed and the need points
  wrong ✓; one address can hold several facilities, so which one is lost ✓, both cold.
  Retest: the quantity, a role holder is a party.
- **Q2 graded 2026-11-18 (short, cold): scoped roles stays 3.** (a) every hat ✓ cold:
  TAKEN_BY Imprenta Luz, PLACED_BY Hotel Sur, BILL_TO Grupo Sur (the 11-15 misses fixed);
  line 1 SHIP_TO Carla, line 2 SHIP_TO Hotel Sur and INSTALLER Hugo. Standing roles named
  beside each (internal organization, customer, employee) ✓; Grupo Sur as "customer" ~
  (a bill-to customer). Placer called "not specified, assumed" ~: the scenario said
  "places". Unasked ✓: SHIPPING mechanisms per line, BILLING on the order. (b) readability
  the gain ✓; several parties per hat, any fixed number of columns a limit ✓; but generic,
  not order 840's loss: columns on the order can't say line 1 ships to Carla and line 2 to
  the hotel, and would make Hugo install the menus too ✗; a new hat needs a new column
  unsaid. Retest: the line-level loss, cold.
- **Q2 regraded 2026-11-18 after the user's pushback: 3 → 4.** The question said "one
  column per hat on the order", which reads as the order's own hats only, with the line
  roles kept; on that reading the answer is right (one party per column, a fixed limit,
  readability the gain). The line-level loss was Claude's intent, not the wording: Claude's
  share, not counted. (a) already showed the line scope cold. Next time: "instead of every
  role row, the lines' too".
  The user owned up: the line roles didn't come to mind for (b), and the answer would have
  changed. Not a lost point (not asked), but watch it: the next maintenance on this row asks
  for the line-level loss, worded so it's plain.
- **Q3 graded 2026-11-18 (short, cold): desired features 3 → 4.** (a) CUSTOMER, PRODUCT,
  quantity 10, required by 2027-05-01, the Jaca clubhouse as the facility ✓ cold (the 11-17
  facility miss fixed, and the quantity kept this time); `product_requirement.product_id`
  the Trail 5 ✓ cold (the 11-17 model-as-feature miss fixed); disc brakes optional_ind
  false, carbon frame true ✓. Description "not mentioned" ~: the column is not null, and
  "10 bikes" or "Trail 5 bikes" fills it. Unasked: Bicis Monte OWNER ~ (nobody was said to
  answer for it), the club REQUESTER ✓, both parties (the Q1 flag fixed). (b) the Trail 5
  is what we sell, a product; the brakes a feature, not sold on their own ✓. "Part of the
  product we sell" ~: a feature belongs to no single product, many products offer it through
  applicability; why keep the features (any pick is checked against them) unsaid, not asked.
- **Q4 graded 2026-11-18 (short, cold): terms 3 → 4.** (a) `order_term` on line 1, value 5 ✓;
  `order_adjustment` DISCOUNT, percentage 2, on the order ✓, both cold. The term type named
  "late-arrival" ~: a bare value is read through its type, so the type must say what the 5
  is (a penalty percentage: NONPERFORMANCE_PENALTY_PCT). (b) a term is a condition on what
  may happen, an adjustment a price change already in force, "the adjustment looks at what
  it is now" ✓ cold: the effect test, not the unit (the 11-17 miss fixed).
- **Q5 graded 2026-11-18 (short, cold): requirement roles + status 3 → 4.** (a) Marta OWNER
  on the refit from 2027-02-01, Pedro OWNER on the lights from 2027-02-15 ✓ cold: the roles
  dated, missed on 11-15 and 11-17. No role on the shelves ✓; the parts point at the parent
  through a column ✓ (the 11-17 "linked to" slip fixed). Unasked ✓: FULFILLED on the shelves
  (04-01) and the lights (04-20). (b) the refit can't be taken as fulfilled from its
  children, since it may need more than the parts recorded, and deriving it would skip
  them ✓ cold (the 11-17 unanswered why). ~: "is it fulfilled?" left at "can't be assumed"
  (on 21 Apr its own latest status still stands), and the other half unsaid: a status is a
  recorded decision, so someone records FULFILLED on the refit when it's confirmed.

### 2026-11-20: question round, pending (wording in `docs/round-2026-11-20.md`; order in TODO)
- **Q1 key (requests: typed by what it asks, items carry needs; who it went to; Hostal
  Ola).** (a) `request`: RFQ (prices), request date 2027-03-02, response required
  2027-03-15, a description. `request_item`: seq 1, required by 2027-04-01, quantity 30, a
  description, **no product**. `requirement_request`: that item → the 1 Mar need. (b) Two
  suppliers on one request, each with its own mechanism (e-mail, web form) and date sent
  (03-02, 03-03): `responding_party` rows. A column holds one supplier and no how or when;
  shopping around would mean two requests for one question. Full: the two
  `responding_party` rows; `request_role` Pablo ORIGINATOR and APPROVER (one party, two
  rows); (c) the request asks for what the need needs; picking a product is the
  supplier's answer (the quote item names it).
- **Q2 key (quote: issuer and receiver, valid dates, the item answers the request item;
  columns vs roles).** (a) `quote`: PRODUCT_QUOTE, issued by Colchones Duna, given to Hostal
  Ola, issued 2027-03-10, valid from 2027-03-10, valid thru **2027-04-01** (exclusive).
  `quote_item`: seq 1, product the Nube, quantity 30, unit price 180, `request_item_id` →
  Hostal Ola's request item (**not** the need). (b) `quote_role`: Sara PREPARER, Sara
  CONTACT (one party, two rows). Every quote has exactly one issuer and one receiver, so
  plain columns; other parties are optional, any number, and one party can wear several
  hats, so role rows. Full: `quote_term` PAYMENT_DUE_DAYS 30 on the quote,
  DELIVERY_WITHIN_DAYS 10 on the item; (c) the need and request item say what's wanted;
  the quote item names the supplier's product, which may differ (the quote's choice).
- **Q3 key (acceptance; the as-of test written out).** (a) PO 870, `order_kind` PURCHASE.
  Line 1: product Nube, quantity 30, unit price 180 (its own copy), `quote_item_id` → the
  Nube quote item. Line 2: pillows, 30, unit price 12, `quote_item_id` null (nothing
  quoted). (b) `valid_from_date <= order_date and valid_thru_date > order_date`:
  2027-03-10 <= 2027-03-20 and 2027-04-01 > 2027-03-20 ✓ (a data-quality query, not a
  block). Full: (b) 1 Apr fails (04-01 > 04-01 is false); (c) the quote binds the vendor,
  not the buyer: Hostal Ola owes Descanso Real nothing (and its quote had lapsed anyway);
  Colchones Duna owes the quoted price while the quote is valid.
- **Q4 key (the need, retest: quantity, description, a role holder is a party; Granja
  Prado).** (a) `requirement`: INTERNAL, PRODUCT, description "water troughs", **quantity
  3**, created 2027-04-05, required by 2027-06-01, budget 1200, reason "the old ones leak",
  `facility_id` the Olivar barn. `product_requirement`, `product_id` null.
  `requirement_role`: Inés OWNER from 2027-04-05 (REQUESTER welcome, also her). (b) A role
  holder is a party who answers for the need; the barn is a facility, the place where it's
  needed, and goes on `facility_id`. Full: Jorge APPROVER from 2027-04-08; statuses
  (e.g. CREATED 04-05, APPROVED 04-08, FULFILLED 05-15) as dated rows; (c) who answers for
  a need changes over its long life (a hand-over), while an order's hats are fixed facts
  of one transaction.
- **Q5 key (sales tax, retest: the rates, the order date, the stored percentage).** (a)
  `sales_tax_lookup`: Comarca Norte, no category, 7, from 2026-01-01 thru 2027-07-01;
  Comarca Norte, no category, 8, from 2027-07-01; Comarca Norte, Books, 3, from 2026-01-01.
  (b) Two SALES_TAX `order_adjustment` rows, one per line: the novel 3 (the books rate,
  more specific), the lamp 7: read as of the **order date** 06-28, not the ship date; the
  percentage copied onto the row. Full: (b) dated 2 Jul, the lamp 8, the novel 3; (c) the
  copy is a snapshot of what was agreed; a pointer would make the order's tax follow later
  changes to the rate row (and a fix to a typo in it).
- **Q6 key (item association, maintenance; last 4 on 11-04).** (a)
  `order_item_association`: sales 890 line 1 → purchase 360 line 1; sales 890 line 2 →
  purchase 361 line 1 (on the sales and purchase item subtypes). (b) One sale's lines are
  filled by different purchases (two suppliers here), and a purchase line can fill lines of
  several sales: only line to line says which goods fill which. Full: (c) no quantity is
  drawn, so the 12-of-20 split isn't recorded; add a quantity to the association (our
  addition), as the requirement commitment has.
- **Q7 key (adjustments, maintenance; last 4 on 11-04).** (a) `order_adjustment`: DISCOUNT
  (a subtype welcome), percentage 10, on line 1 (`order_item_id`); SHIPPING_AND_HANDLING,
  amount 9, on the order; SURCHARGE, amount 5, on the order. (b) Any two: a column on the
  order can't say a discount is on one line; every new kind of charge needs a new column
  (the island €5 has none); two charges of one kind need two columns; the type that says
  what each is. Full: FEE, amount 2, on the order; (c) the type decides the sign: a
  DISCOUNT lowers the price, every other type raises it.

### 2026-11-20: round 2026-11-20 Q1, requests first test (Hostal Ola; key above)
- Mantra recited first, card closed: all of card 14's chain right in words, including
  "sent to responding parties by a contact mechanism".
- (a) Request date 03-02 and response due 03-15 ✓; the need tied through
  `requirement_request` at the item ✓ (the user's own doubt, item or document: the item);
  no product ✓. ✗ RFP for "ask for their prices" (RFQ); the why given, "the vendor chooses
  the product", holds for every request type, so it can't pick one: the type is what we
  ask for (information, an approach and a price, prices for items). ✗ Two request items,
  one per supplier, each with party, mechanism and date sent: the right three facts on the
  wrong table; they are `responding_party` rows on the request, and the need is one item.
  ~ Required-by on the request (it's on the item), the 30 only in the description (the
  quantity column again), "request-by: us" as a column (an ORIGINATOR role row).
- (b) A supplier column loses asking many for one request ✓; the quote item answering the
  request item ✓, but the fan-out is per request, not per item.
- Rows: request typed + items 0 → 2; who it went to 0 → 2.

### 2026-11-20: round 2026-11-20 Q2, quotes first test (Colchones Duna; key above)
- (a) Issuer Duna, receiver Hostal Ola, issued and valid from 03-10 ✓. ✗ Valid thru
  31 Mar for "up to and including 31 Mar" (exclusive: 2027-04-01; the cue was given in
  words). ✗ No quote type (PRODUCT_QUOTE). ~ Duna labelled "(customer)": it's the vendor;
  the quote names parties, not their roles. Item: Nube, 30, €180, `request_item_id` → the
  request item ✓ (warm-up 2's miss, the requirement, fixed).
- (b) Sara PREPARER and CONTACT, two rows, one party ✓ (warm-up 4's miss fixed). Why:
  exactly one issuer and receiver, required, known at creation ✓; roles "can be many" ✓,
  "optional" implied, not said ~.
- Rows: the quote 0 → 2; the quote item 0 → 3.

### 2026-11-20: round 2026-11-20 Q3, acceptance first test (PO 870; key above)
- (a) Line 1: Nube, 30, `quote_item_id` → the quote item ✓; the price "copied from the
  quote" ✓, its value left as "?" (the €180 was in Q2, not repeated in Q3: shared, mostly
  the user's, since "accepting the Nube quote" points at it). Line 2: pillows, 30, €12, no
  link ✓.
- (b) `valid_from <= order_date and order_date < valid_thru` ✓ cold (the 11-19 retest: the
  as-of test written out), a flag not a block, and the query inverts it to list the bad
  rows ✓. Not filled with the case's dates (asked) ~: 03-10 <= 03-20 < 04-01.
- Row: acceptance 0 → 3.

### 2026-11-20: round 2026-11-20 Q4, the need retest (Granja Prado; key above)
- (a) INTERNAL, PRODUCT, created 04-05, by 06-01, budget 1200, reason, the Olivar barn as
  the facility ✓; quantity 3 ✓ (dropped in the three rounds before). ✗ The description on
  `product_requirement` again (it holds only the optional product; the description is a
  `requirement` column). Roles: OWNER Inés ✓, but (b) named OWNER, so it's cued (Claude's
  wording, the user called it); an "Answerer" type beside it ~ (no such type: OWNER is the
  one who answers for it; REQUESTER would be her second hat, since she logged it); no from
  date ~ (requirement roles are dated: 2027-04-05).
- (b) A facility is a place, a role holder is a party; with the barn as owner nobody
  answers for the need; the barn goes on the need's facility ✓ cold (11-18's miss fixed).
- Row: the need stays 3; the next retest is the description alone.

### 2026-11-20: round 2026-11-20 Q5, sales tax retest (Librería Cumbre, order 880; key above)
- (a) 7% thru 2027-07-01, 8% from 2027-07-01, 3% for books, from 2026-01-01 ✓ (exclusive
  thru ✓). ✗ "No place condition" on all three: `geographic_boundary_id` is required, the
  rate is Comarca Norte's. ~ "A custom table we built" (the book's SALES TAX LOOKUP; only
  the dates are ours); "1 jan2" a typo; the 7% row labelled #3 in (b).
- (b) The order date 28 Jun over the ship date 3 Jul ✓, the copy onto a SALES_TAX
  adjustment ✓. ✗ Asked to choose between two readings, the user confirmed: the 7% on the
  whole order and the novel's 3% on its line, so the novel pays 10% ("they stack, they
  don't get the more specific"). Key: one SALES_TAX row per line, the lamp 7, the novel 3:
  within one boundary the category rate replaces the general one (the 4.6 tax query picks
  the category row first); rates of different boundaries add (state + city). Adjustments
  of different kinds stack, which is what the user carried over.
- Row: sales tax 3 → 2. Distinction candidate: tax rates within a boundary (most specific
  wins) vs across boundaries (add) vs adjustments (stack).
- Follow-up: the user asked whether "on everything" could read as the order. Shared, mostly
  the user's: the rates are the region's, stated before any order exists, and "but 3% on
  books" marks an exception; Claude could have written "on every product, books excepted".
  The grade stands: the missing boundary and the stacking don't come from the wording.

### 2026-11-20: round 2026-11-20 Q6, item association maintenance (Deportes Cima; key above)
- (a) PO 360 line 1 fills SO 890 line 1, PO 361 line 1 fills SO 890 line 2 ✓; no quantity,
  "what fills what, no allocation" ✓ unprompted. Named "order-item-product-association" ~
  (`order_item_association`; product association is Ch 3's), as on 11-04.
- (b) An order-to-order link says the orders are tied but not which lines fill which ✓
  (read as "wouldn't be able to tell"; the answer wrote "would"). The scenario's case, one
  sale filled by two suppliers, not named.
- Row stays 4.

### 2026-11-20: round 2026-11-20 Q7, adjustments maintenance (Cerámica Alba; key above)
- (a) DISCOUNT 10% on line 1, SHIPPING_AND_HANDLING €9 and SURCHARGE €5 on the order ✓ cold.
- (b) One column mixing several discounts or charges loses which value is which ✓ ("would"
  for "wouldn't" again); the other kinds (the island surcharge, fees, tax) have no column
  and get forced into the wrong one ✓. A column on the order can't hold a one-line
  discount: unsaid, not needed for two.
- Row stays 4. Round closed.

### 2026-11-21: question round, pending (wording in `docs/round-2026-11-21.md`; order in TODO)
- **Q1 key (requests retest: the type by what it asks, the item carries the need; Escuela
  Brisa).** (a) `request`: RFQ (prices for items we name), request date 2027-02-15,
  response required 2027-02-26, a description. `request_item`: seq 1, required by
  2027-03-15, **quantity 40**, a description, no product. `requirement_request`: that item →
  the 12 Feb need. The three shops are not asked for rows here (they'd be
  `responding_party`, never items). (b) RFP: we ask for an approach and its price, and the
  firm decides what goes on the lines. The type is what we ask for: information (RFI), an
  approach and a price (RFP), prices for items we name (RFQ). "The vendor chooses the
  product" holds for every type, so it can't decide one (11-20's miss). Full: (c) one
  request can bundle items for several needs, and one need can go out on several requests:
  many to many, item by item.
- **Q2 key (who a request went to, retest: responding parties, not items; Taller Sierra).**
  (a) `responding_party`: request 15, Frenos Ebro, the pedidos@ebro.es mechanism, date sent
  2027-05-04; request 15, Recambios Sur, its fax number, 2027-05-06. `request_role`: Lucía
  ORIGINATOR (a from date not needed: request roles aren't dated). (b) An item is what we
  ask for, a responding party is whom we ask: per-supplier items repeat the 200 pads (the
  need counted twice, or split), and each supplier's quote would answer a different item,
  so the answers can't be compared on one item. Full: Lucía CONTACT, a second row (one
  party, two hats); (c) a party has many mechanisms; the row records the one actually used
  for this request, and when (a fact of sending, not a lookup).
- **Q3 key (the quote retest: the type, the exclusive thru, issuer vs receiver; we're the
  vendor; Pinturas Vega).** (a) `quote`: **PROPOSAL**, issued by Pinturas Vega, given to
  Hotel Mar, issue date 2027-06-08, valid from 2027-06-08, valid thru **2027-07-01**
  (exclusive), a description; the €2,400 belongs on a quote item, not the row. (b) The tins'
  quote is a PRODUCT_QUOTE: same shape, but the hotel chose what goes on the lines (items
  from our catalogue), while in a proposal we chose the approach. Issuer and receiver stay
  the same. Full: (c) `valid_from_date <= 2027-07-01 and valid_thru_date > 2027-07-01`:
  06-08 <= 07-01 ✓, 07-01 > 07-01 ✗: expired ("up to and including 30 Jun").
- **Q4 key (sales tax retest: a boundary on every rate, most specific within a place,
  places add; Tienda Valle, order 910).** (a) `sales_tax_lookup`: Provincia Roca, no
  category, 6, from 2026-01-01; Provincia Roca, Food, 2, from 2026-01-01; Villa Clara, no
  category, 1, from 2027-03-01. Every row names its boundary. (b) As of the order date
  04-10, per line, through SALES_TAX `order_adjustment` rows with the percentage copied: the
  oil 2 (Roca's food rate replaces its 6) + 1 (Villa Clara) = 3; the pan 6 + 1 = 7. Two
  rows per line (one per place) or one summed row both pass, if the why is right. Full: (c)
  a rate is a place's law: without the boundary we can't tell which rates apply to the
  customer's address, nor that two places add.
- **Q5 key (the need retest: the description on the requirement; Clínica Norte).** (a)
  `requirement`: INTERNAL, PRODUCT, **description** "wheelchairs" (on `requirement`),
  quantity 6, created 2027-02-02, required by 2027-03-01, reason "the old ones are worn
  out", `facility_id` the Ala Este ward. `product_requirement`: `product_id` null (no model
  yet). `requirement_role`: Marta OWNER from 2027-02-02 (REQUESTER welcome). (b)
  `product_requirement.product_id` set to Rueda Lite; the description, quantity and dates
  stay on `requirement`: the need as it was stated. Full: (a) a part, `part_of` the
  wheelchairs need: description "bariatric wheelchairs", quantity 2, same subtypes;
  `requirement_role` Pablo OWNER of the part (a part's owner may differ); (c) every
  requirement has a description, work needs too; the subtype holds only what is
  product-specific, the optional product.

### 2026-11-21: round 2026-11-21 Q1, requests retest (Escuela Brisa; key above)
- (a) RFQ ✓, request date 02-15 ✓ (called creation time ~). Item: required by 03-15 ✓, the
  40 only in the description ✗ (the `quantity` column, missed for the fourth round), the
  answers-due 02-26 on the item ✗ (`response_required_date` is the request's: one deadline
  for the whole request). `requirement_request` item → the need ✓. Responding parties, one
  per shop, mechanism unknown ✓ unprompted (11-20's items-per-supplier miss not repeated).
  No product unsaid (not needed).
- (b) RFP ✓; "a solution" ✓ is the approach. ✗ half: "we didn't select the products, he
  did" holds for the RFQ too (the tablets request names no product; the shops pick the
  model). The type is what we ask for: information, an approach and its price, or prices
  for items we describe.
- Row: request typed + items 2 → 3 (both types cold; the why and the quantity to retest).

### 2026-11-21: round 2026-11-21 Q2, responding parties retest (Taller Sierra; key above)
- Not cold: Q1's feedback and the user's follow-ups (what joins items to a request, the
  new-request test table) covered responding parties. Capped at 3 (Claude's table, mostly).
- (a) Two `responding_party` rows: Frenos Ebro, pedidos@ebro.es, 2027-05-04; Recambios Sur,
  its fax, 2027-05-06 ✓. Lucía as a `request_role` row ✓, typed "sender" ~ (ORIGINATOR).
  Unasked, the request row: RFQ ✓, request date 05-04, the answers-due date noted as not
  given ✓.
- (b) Per-supplier items repeat the description and quantity ✓. Unsaid: each supplier's
  quote would answer a different item, so the answers can't be compared on one item; the
  need tied twice.
- Row: who it went to 2 → 3 (capped).

### 2026-11-21: round 2026-11-21 Q3, the quote retest (Pinturas Vega; key above)
- (a) PROPOSAL ✓ ("quote for proposal" ~), issuer Pinturas Vega, receiver Hotel Mar ✓ (we
  the vendor, direction right), issued and valid from 06-08 ✓. ✗ Valid thru 30 Jun for "up
  to and including 30 Jun": the exclusive thru is 2027-07-01 (11-20's miss again, the words
  given both times). Unasked, the item: "coat of anti-damp paint" as a product, quantity 2,
  unit price 2400 ✗ (that totals 4800; the job is one item at 2400, a work effort on the arc,
  not a product).
- (b) A new quote row with its own date ✓ (true, but not what changes). The type not named
  (PRODUCT_QUOTE); "they proposed the approach" doesn't say who chose the lines (the hotel,
  from our catalogue).
- Follow-up: the user meant (b) as "a different type needs its own row, since one row holds one" ✓. Shared, mostly Claude's: "what changes in that quote's row" invited a row-to-row comparison, and that reasoning was under-credited. Still unnamed: PRODUCT_QUOTE and who chose the lines. The grade stands on the thru date.
- Row: the quote stays 2.

### 2026-11-21: round 2026-11-21 Q4, sales tax retest (Tienda Valle, order 910; key above)
- (a) Roca 6 no category, Roca 2 food, Villa Clara 1 no category, each from its date, no
  thru ✓ cold, every row with its boundary ✓ (11-20's "no place condition" fixed).
- (b) The customer's place decides ✓; Villa Clara's 1 on both lines ✓; the oil gets Roca's
  food 2, not 6 + 2 ✓ (applied; the rule, the category rate replaces the general one within
  a place, unsaid). ✗ The pan gets only the 1: Roca's 6 dropped, so 7 due, 1 charged. The why
  "rates stack across places" ✓ is half the rule. ~ No SALES_TAX `order_adjustment` rows
  with the copied percentage (asked: "order 910's tax rows"); the order date unsaid.
- Row: sales tax stays 2 (close to 3: the boundary and adding across places are cold; the
  pan's wrong total and the unsaid within-place rule hold it).

### 2026-11-21: round 2026-11-21 Q5, the need retest (Clínica Norte; key above)
- (a) `requirement`: INTERNAL, PRODUCT, **description "wheelchairs" on the requirement** ✓
  cold (11-18 and 11-20's miss fixed), quantity 6, created 02-02 ("requested date" ~),
  required by 03-01, reason, the Ala Este ward as facility, no budget ✓. The product subtype
  with no product yet ✓; "desired products: not yet specified" ~ (desired features; none
  given, fine). Roles: OWNER Marta ✓, "keyer" Marta ~ (REQUESTER); no from date on either ~
  (requirement roles are dated: 2027-02-02; also left off on 11-20).
- (b) The product set on `product_requirement` from the catalogue ✓; the description stays
  on the requirement ✓, "to preserve the past facts" ~ (it's the need as stated; the product
  is the later choice of how to meet it).
- Row: the need 3 → 4. The roles row stays 4 with a watch on its from date.

### 2026-11-22: question round, pending (wording in `docs/round-2026-11-22.md`; order in TODO)
- **Q1 key (who a request went to, cold retest; Hotel Pinar, request 22).** (a)
  `responding_party`: request 22, Colchones Duna, the ventas@duna.es mechanism, date sent
  2027-04-10; request 22, Descanso Norte, its fax number, 2027-04-12. `request_role`: Ana
  **ORIGINATOR** (by name; not dated). (b) Any two: an item is what we ask for, a responding
  party is whom we ask; the 30 mattresses counted twice (60 asked, or the need split); each
  supplier's quote answers a different item, so the quotes can't be compared on one item;
  adding a third supplier means a new item, not a row; who it went to, how and when have no
  home on an item. Full: Ana CONTACT, a second row (one party, two hats); (c) any number of
  parties, each in any number of hats, and one party in two hats: a column holds one.
- **Q2 key (the request retest: the type's why, the quantity, the response date; Gimnasio
  Roble).** (a) `request`: RFQ, request date 2027-03-08, **response required 2027-03-19
  (on the request)**, a description. `request_item`: seq 1, **quantity 12**, required by
  2027-04-05, a description, no product. The tie to the need (`requirement_request`) welcome,
  not asked. (b) RFI: we ask for information. The type is what we ask for: information
  (RFI), an approach and its price (RFP), prices for items we describe (RFQ). Not "who picks
  the product" (11-20, 11-21). Full: (a) `requirement_request` item → the 3 Mar need; (c) one
  deadline for the whole request's answers; each item can be needed on a different day.
- **Q3 key (the quote retest: the exclusive thru, PRODUCT_QUOTE and why; Muebles Haya).**
  (a) `quote`: **PRODUCT_QUOTE**, issued by Muebles Haya, given to Oficinas Lago, issue date
  2027-05-05, valid from 2027-05-05, valid thru **2027-06-01** (exclusive, for "up to and
  including 31 May"), a description; the €180 belongs on a quote item. (b) PRODUCT_QUOTE:
  the customer chose what goes on the lines (our Haya 120, named in their request); in a
  PROPOSAL we choose the approach and the lines. Same shape. Full: (a) `quote_item`: Haya 120,
  quantity 20, unit price 180, `request_item_id` to their item if we hold it; (c)
  `valid_from_date <= 2027-06-01 and valid_thru_date > 2027-06-01`: 05-05 <= 06-01 ✓,
  06-01 > 06-01 ✗: expired.
- **Q4 key (sales tax retest: the rule said, the general rate on every line, the adjustment
  rows; Librería Faro, order 930).** (a) SALES_TAX `order_adjustment` rows per line, the
  percentage copied as of the order date 03-15: the novel 1 (Sol, books) + 2 (Brisa) = 3;
  the lamp 5 (Sol, general) + 2 (Brisa) = 7. Two rows per line (one per place) or one summed
  row both pass. (b) Within one place the most specific rate replaces the general one: Sol's
  book rate replaces its 5 for the novel; the lamp has no category rate, so it gets Sol's
  general 5. Places add: Brisa's 2 on top of either. Full: (c) `sales_tax_lookup`: Provincia
  Sol, no category, 5, from 2026-01-01; Provincia Sol, Books, 1, from 2026-01-01; Ciudad
  Brisa, no category, 2, from 2027-01-01.
- **Q7 key (the line, maintenance; Pastelería Miel, order 940; last 4 on 11-08).** (a)
  Line 1: the birthday cake product, quantity 3, unit price 25. Line 2: the chocolate glaze
  feature, quantity 3, unit price 4, **ordered for line 1**. Line 3: no product, no feature,
  description "Feliz 30", quantity 3, unit price 3, **ordered for line 1**. Prices on the
  lines (snapshots). (b) Not in the catalogue: no product or feature row to point at, so a
  description line with its own price. Full: (c) split line 1 into a 1-cake line and a
  2-cake line; the glaze ×1 ordered for the 1-cake line; "Feliz 30" either ×3 on the two
  lines or one row per cake line.

### 2026-11-22: round 2026-11-22 Q1, responding parties cold retest (Hotel Pinar, request 22; key above)
- Cold: first question of the round, no talk before it.
- (a) Two `responding_party` rows, each with the party, the mechanism and the date sent ✓
  (Duna's date written 20 Apr for 10 Apr: a slip). Ana a `request_role` row ✓, typed
  "requester" ✗ (ORIGINATOR; "sender" on 11-21; REQUESTER is a requirement role type, so a
  mix-up between the two role sets). Unasked and right: the request typed RFQ with its date
  and description, a request item with quantity 30 and no product, `requirement_request`
  item → the need.
- (b) The 30 repeated per supplier ✓; each quote links to a different item, not one shared
  item ✓; the consequence put as "clumsy" ~ (the answers can't be compared on one item, and
  the need gets counted per supplier).
- Row: who a request went to 3 → 4 (the structure cold twice running; ~60%: the role type's
  name is wrong for the second time), with a watch on ORIGINATOR.

### 2026-11-22: round 2026-11-22 Q2, requests retest (Gimnasio Roble; key above)
- Cold for the quantity: the user asked about it after Q1 and chose to wait (no answer given).
- (a) Request date 03-08 ✓, answers due 03-19 **on the request** ✓ (11-21's miss fixed).
  Item: **quantity 12** ✓ (the column at last, cold), needed by 04-05 ✓, a description ✓
  (repeats the 12, harmless). `requirement_request` item → the 3 Mar need ✓, responding
  parties ✓ unasked. The request's type not written ~ (RFQ: prices for items we describe).
- (b) RFI ✓, "we are not asking for a price, only which models" ✓: the type is what we ask
  for. Then RFQ and RFP described in reverse ✗: "quote: they choose the approach, we describe
  the problem" is the RFP; "proposal: we describe the approach" is neither (in an RFQ we
  describe the items, they price them). Also "quote" and "proposal" for request types
  (the request types are RFI, RFQ, RFP; PROPOSAL is a quote type). Feedback on this held
  until after the round: Q3 tests the quote types (the user's call, no hints on later
  questions).
- Row: request typed + items stays 3 (~55%: the quantity and the response date cold ✓, the
  type unwritten in (a), RFQ and RFP swapped in (b)).

### 2026-11-22: round 2026-11-22 Q4, sales tax retest (Librería Faro, order 930; key above)
- Cold: Q3 not yet asked, Q1 and Q2's feedback touched no tax.
- (a) The rate looked up by date, place and category and copied onto the order ✓. Four
  `order_adjustment` rows, percentages, each on its line ✓ (written for the first time):
  the lamp 5 + 2 = 7 ✓ (the general rate kept: 11-21's dropped 6 fixed), the novel 1 + 2 = 3
  ✓ (Sol's book rate replaces its 5; Brisa's 2 added). Typed "tax rate" ~ (the adjustment
  type is SALES_TAX).
- (b) "Same boundary, the most specific wins, if it applies" ✓ cold: the rule said, not only
  applied. The lamp's side (no book rate, so Sol's general 5) implied by "if they apply", not
  spelled out ~.
- Row: sales tax 2 → 4 (~60%: every target of the retest cold in one go; two levels at once
  because the answer both says and applies the rule). The adjustment type's name a watch.

### 2026-11-22: round 2026-11-22 Q3, the quote retest (Muebles Haya; key above)
- Cold: Q2 (b)'s feedback was held for this question. The user opened with card 15's mantra
  from memory (issuer to receiver, dated, terms on document or one line, items price a
  product, answer a request, order lines accept; an offer until then) ✓.
- (a) Issuer us, receiver Oficinas Lago ✓, valid from 05-05 ✓, **valid thru 2027-06-01** ✓
  (exclusive, cold: the first time in three rounds); issue date written 5 May 2026 for 2027
  (a slip). Unasked: the item, 20 at 180 ✓, linked to "the need line (request)" ~ (the
  request item, not the need); quote roles "owner us, receiver Oficinas Lago" ✗ (issuer and
  receiver are the quote's columns; roles are the other hats, PREPARER, CONTACT), the
  column-vs-role split right on 11-20.
- (b) Product quote ✓: "they know the approach, a specific model and prices" ✓ (who chose
  the lines); proposal: we fit the solution to the problem ✓. ✗ "quote for information": no
  such quote type (RFI is a request type, answered with information, not an offer); the
  request types and the quote types merged, as in Q2 (b). Type names count here (the
  11-22 rule).
- Row: the quote 2 → 3 (~60%: the exclusive thru and PRODUCT_QUOTE's why cold ✓; a third
  quote type invented, issuer and receiver doubled as roles).
- After grading, Q2 (b)'s held feedback given (Q3 done): the request types vs the quote
  types.

### 2026-11-22: round 2026-11-22 Q7, the line maintenance (Pastelería Miel, order 940; key above)
- (a) Line 1 the cakes, 3 at 25 ✓; line 2 the glaze feature, 3 at 4, ordered for line 1 ✓;
  line 3 a description line "Feliz 30", 3 at 3, ordered for line 1 ✓; all cold, no column
  list given ("linked to" for ordered for ~, the right column). Unasked: the order kind sales
  ✓, Café Nube as placer and us as taker ✓ (PLACED_BY, TAKEN_BY).
- (b) Not in the catalogue, a one-off ✓ (no product or feature row to point at); "if it
  happens often, add it to the catalogue" ✓, unprompted.
- Row: the line holds 4.

### 2026-12-01: warm-ups on cards 15 and 16 (Vinos Sierra, agreement 900; ungraded, rows stay 0)
- Warm 1 (agreements): dates and exclusive thru ✓ cold; tree (program, section nested) ✓;
  (c) ✓. Slips: Vinos Sierra as "Internal Org" (a Ch 2 role, not an agreement role: SUPPLIER);
  the carrier typed DISTRIBUTOR (a new CARRIER role type was the point); only the product limit
  built, Norte and Jalisco missed; product applicability assumed to take a category (my
  question named no products: blame mostly mine).
- Warm 2 (terms and pricing): terms on agreement vs item ✓, cap as QUANTITY_NOT_TO_EXCEED 6000
  ✓. Slips, one pattern (the wrong level): the price component keyed to the agreement, not the
  program; the view said to return price components, not items; priced_under read as the
  component, not the program; (c) "only one agreement would apply" (backwards; several items
  govern a line). Exclusivity's value given as a name (term_value is numeric; the who is the
  role).
- Candidate traps: card 15, a contract role copied from a label already on the list; card 16,
  keys one level off (agreement for item, component for program, order for line).
- Warm 3 (purchase side, addendum; Tostadores Altura, Cooperativa Sierra Azul): (b) addendum
  on the item ✓, old component closed at the exclusive 2027-07-01 and a new one added ✓ (dates
  of the addendum not given); (c) the supplier in the role on a purchase ✓, priced_under the
  program ✓, 90 ✓ but read off "the addendum applies" instead of the component in force on the
  order date. (a) us as "Internal Org" again (CUSTOMER), the certifier typed SUPPLIER (a new
  CERTIFIER type): the contract-role slip three times in one session, card 15's lead trap.
- Warm 4 (relationship, cap, late cancellation; Imprenta Lince, Editorial Faro): (a)
  party_relationship_id and SUPPLIER/CUSTOMER ✓ (the role slip fixed); (b) the threshold as a
  term, a running sum flagged ✓ (on the item, over the term's dates and the view's lines, not
  said); (c) values stay and the stored-program check flags ✓; the end recorded "through an
  addendum" (the view reads the agreement's thru date) and the fix "delete the order" (the
  order happened: re-bill or write off). Missed: 3003 leaving the view also leaves the cap's sum.
- Warm 5 (leftovers; Elevadores Cumbre, Grupo Torre): (a) from and exclusive thru ✓ cold, the
  term outside the agreement's dates caught by its check ✓; the type called "buying" (we sell:
  SALES under PRODUCT), the own-seat slip again. (b) section, exhibit, sub-agreement with 3.1
  part of it ✓, the geo row unasked ✓, no roles or dates of its own ✓. (c) governs ✓, the path
  from Monterrey to Nuevo León not given (postal_address_boundary, then
  geographic_boundary_ancestor, any depth); the order date wasn't given (mine).
- Warm-ups overall: solid cold on exclusive thru, the item tree, term placement, addenda
  closing and opening components, the view's inputs, the stored program and its check. Watch:
  naming from our own seat (internal org twice, "buying"); keys one level off (Warm 2 only,
  right in 3–5); addendum read as what changes the data (it's the paper trail); "delete it".

### 2026-12-02: question round, pending (wording in `docs/round-2026-12-02.md`; order in TODO)
- **Q1 key (the request retest: the type written, RFP vs RFQ the right way round; Hotel
  Mirador).** (a) `request`: **RFP**, request date 2027-01-04, response required
  2027-01-25 (on the request), a description. The three agencies are responding parties,
  welcome, not asked. (b) **RFQ**: we describe what we want (200 sheets washed a week) and ask
  only its price; in an RFP we ask them for the approach (how they'd do it) and its price.
  Not "who picks the product" (11-20, 11-21). Full: (c) one type per request, and the two
  needs go to different parties, with different deadlines: two requests.
- **Q2 key (the quote retest: two types, issuer and receiver as columns; Estudio Cobalto).**
  (a) `quote`: **PROPOSAL**, issued by Estudio Cobalto, given to Hotel Ola (**two columns,
  not role rows**), issue date 2027-06-03, valid from 2027-06-03, valid thru **2027-07-01**
  (exclusive), a description; the €9,000 belongs on the items. `quote_role`: Nora
  **PREPARER**. Issuer or receiver also written as roles ✗ (11-22's doubling). (b) No: a
  quote is a firm offer with prices, valid between two dates. A list of services answers an
  RFI; it offers nothing at a price. There is no "information" quote type (11-22's
  invention). Full: (c) three `quote_item` rows, each pricing a work effort (the arc's other
  side, no product), quantity 1, unit price 3000.
- **Q3 key (agreements, first question: the agreement, its type, its parties in roles, the
  relationship it formalizes; Cafés Lumbre).** (a) `agreement`: **SALES_AGREEMENT** (our
  seat: we sell), agreement date 2027-01-15, from 2027-02-01, thru **2028-02-01**
  (exclusive), `party_relationship_id` → the customer relationship Hotel Alba → us, a
  description. `agreement_role`: us SUPPLIER, Hotel Alba CUSTOMER, Pilar SIGNATORY (no
  dates). The relationship's two ends both play roles ✓. **Type names: ask the user before
  grading them** (practice.md's default, still open for agreements). (b) An agreement can
  have any number of parties (a three-way partnership, signatories, guarantors), and one
  party can wear more than one hat; two columns hold exactly two. Full: (c) nothing ends:
  the agreement must start while the relationship is current, but it may outlive it; it
  runs to 2028-02-01.
- **Q6 key (amount or percentage, maintenance; Ferretería Lumbre, order 960; last 4 on
  11-10).** (a) `order_adjustment` on the order (no line): **DISCOUNT**, percentage 10, no
  amount (a child type like a trade discount is fine); **SHIPPING_AND_HANDLING**, amount 6,
  no percentage. (b) **€11**: the percentage is of the value before any adjustment,
  80 + 10 × 3 = 110, so the delivery isn't discounted (not 10% of 116). Full: (c) DISCOUNT
  amount 5 on the drill's line; the 10% stays €11 (still of the value before any
  adjustment).

### 2026-12-02: round 2026-12-02 Q1, requests retest (Hotel Mirador; key above)
- Cold. (a) RFP ✓, request date 2027-01-04 and answers due 2027-01-25 on the request ✓, a
  description ✓; three responding party rows, one per agency ✓ (unasked; mechanism and date
  sent not given, fine). (b) The difference the right way round ✓: in an RFP we describe the
  problem and they give the approach, in an RFQ we know what we want and ask prices (the
  11-22 swap fixed). But "which type" left unanswered: RFQ never named ✗ (type names count
  for requests). "Prices on their product catalogue" ~: the RFQ's items describe what we
  want (no product), the laundry is a service. Stays 3, close; next retest is the name.

### 2026-12-02: round 2026-12-02 Q2, the quote retest (Estudio Cobalto; key above)
- Cold. (a) Issuer Estudio Cobalto and receiver Hotel Ola as columns, not repeated as roles ✓
  (11-22's doubling fixed); issue date and valid from 2027-06-03 ✓; valid thru 2027-07-01
  exclusive ✓; Nora PREPARER ✓. Type PRODUCT_QUOTE ✗: we came with our own plan (three
  phases), so we chose what goes on the lines: PROPOSAL. Unasked: one quote item, €9,000,
  pricing a work effort, tied to the request item ✓ (the arc's work-effort side, cold).
  (b) "Quote for information" ✗, the same invented type as 11-22 (RFI is a request type;
  the quote types are PROPOSAL and PRODUCT_QUOTE); the request read as "our catalogue
  prices" ✗ (they asked which services we offer). The reply is no quote: it offers nothing at
  a price and binds us to nothing; it's an e-mail, a communication event. 3 → 2.
- Distinction candidate: D30 (request type or quote type) already covers it, so its Trap
  gets "quote for information", twice.

### 2026-12-02: round 2026-12-02 Q3, agreements first test (Cafés Lumbre; key above)
- Cold, first agreements question. (a) From 2027-02-01, thru 2028-02-01 (exclusive) ✓, the
  signing date 2027-01-15 ✓, the customer relationship (Hotel Alba CUSTOMER → us INTERNAL
  ORGANIZATION) as optional context ✓. Roles: us SUPPLIER ✓, Hotel Alba CUSTOMER ✓, Pilar
  "signer" (SIGNATORY in our list) ✓. No agreement type ✗: SALES_AGREEMENT, from our seat,
  and the scenario said "sales agreement"; no description (not graded). (b) "An agreement
  can have more than two parties" ✓, framed against the relationship (two ends) rather than
  against two columns ~; one party in several hats unsaid. 0 → 3.
- Names count for agreement types, role types and item types (the user's call 12-02, in
  practice.md). "Signer" for SIGNATORY ~ (a near miss, not a different role); the grade
  stays 3, the missing type being the miss. Card 15's mantra gained the three lists (PEO,
  SC · EE · PD + Signatory, SPES).

### 2026-12-02: round 2026-12-02 Q6, amount or percentage maintenance (Ferretería Lumbre; key above)
- Cold. (a) The base worked out, 80 + 30 = 110 ✓; DISCOUNT on the order, percentage 10 ✓;
  the delivery on the order, amount 6 ✓, typed "shipping and delivery" ~ (SHIPPING_AND_HANDLING;
  adjustment types count, a near miss). (b) €11 ✓; why: no order of application is stored,
  so each adjustment takes the value before any adjustment, the order's or the line's ✓ (so
  the €6 isn't discounted). Holds 4, watch the type's name.

### 2026-12-03: question round, pending (wording in `docs/round-2026-12-03.md`; order in TODO)
- **Q1 key (the quote retest at 2: PRODUCT_QUOTE this time, the price on the item, the
  request type by name; Imprenta Sauce).** (a) `quote`: **PRODUCT_QUOTE** (they named the
  product, we price it), issued by Imprenta Sauce, given to Librería Olmo (**two columns, not
  role rows**), issue date 2027-02-12, valid from 2027-02-12, valid thru **2027-03-13**
  (exclusive), a description. The €0.80 and the 500 belong on the item, not the quote (the
  price on the quote row ~). `quote_role`: Lucía **PREPARER**. (b) Their request is an
  **RFQ** (we know what we want, we ask its price). The other way: an **RFP** answered by a
  **PROPOSAL** (they ask for our approach, our plan chooses what goes on the lines). An
  invented type ("quote for information", 11-22 and 12-02) or a request type on the quote
  ✗ (D30). Full: (c) one `quote_item`: product A5 print (the arc's product side, no work
  effort), quantity 500, unit price 0.80, tied to the request item.
- **Q2 key (the agreement type, from our seat; Hotel Brisa and Lavandería Nube).**
  (a) `agreement`: **PURCHASE_AGREEMENT** (we buy the service), agreement date 2027-03-20,
  from 2027-04-01, thru **2028-04-01** (exclusive), a description, optionally the
  relationship. `agreement_role`: Lavandería Nube **SUPPLIER**, us **CUSTOMER**, Raúl
  **SIGNATORY**. (b) In their system the type is **SALES_AGREEMENT** (they sell); the roles
  stay the same (Nube still SUPPLIER, Brisa still CUSTOMER: a role says what the party is
  in the deal, not whose seat), so do the dates. Raúl may be absent there or still
  SIGNATORY for Brisa; their own signatory is theirs. Swapping the roles ✗. Full: (c) the
  supplier relationship (Nube SUPPLIER → Brisa CUSTOMER), by the agreement's
  `party_relationship_id` (one column, optional).
- **Q7 key (contact mechanisms with a purpose, on the order and the line, maintenance;
  Vivero Sauce, order 990; last 4 on 11-11).** (a) `order_contact_mechanism`: the Valencia
  head office address, **BILLING**. `order_item_contact_mechanism`: line 1 → the Dénia
  restaurant address **SHIPPING**; line 2 → the Jávea house address **SHIPPING**; line 2 →
  Carla's mobile **DELIVERY_CONTACT**. Purpose names count. (b) The bill is one per order,
  for the whole order; the goods of each line can go to a different place (here they do),
  so the shipping link sits on the line (on the order only when all lines share it). Full:
  (c) on the order: the restaurant's e-mail **ORDER_PLACING**, our sales phone
  **ORDER_TAKING**.

### 2026-12-03: round 2026-12-03 Q1, the quote retest (Imprenta Sauce; key above)
- Cold. (a) Type "quote for product": PRODUCT_QUOTE by meaning ✓, not by name ~ (a near
  miss, like "signer" for SIGNATORY). Issuer us ✓; receiver "Imprenta Sauce" ✗, that's us:
  Librería Olmo (a slip, but the row is the answer). Valid from 2027-02-12 ✓, thru
  2027-03-13 exclusive ✓; issue date left off ~. Unasked: a quote item with the price 0.80
  and the request item it answers ✓ (the price off the quote row, cold); product "copy" for
  the A5 print ~, quantity 500 missing ~. Lucía PREPARER ✓. (b) "Request for product" ✗:
  the name is RFQ (request for quote), missed the second round running. "They chose the
  lines" ~: the who-picks framing from 11-20 creeping back for requests (it fits quotes: in
  a PROPOSAL we choose the lines). RFP and PROPOSAL for our own approach ✓. Quote row 2 → 3
  (12-02's PRODUCT_QUOTE-for-our-plan and "quote for information" both gone); request row
  stays 3.

### 2026-12-03: round 2026-12-03 Q2, agreements retest (Hotel Brisa; key above)
- Cold. (a) Type "product (purchase)": PURCHASE_AGREEMENT under PRODUCT ✓ (12-02's missing
  type fixed, from our seat), agreement date 2027-03-20 ✓, from 2027-04-01 ✓, thru
  2028-04-01 exclusive ✓, the supplier relationship Nube → us ✓. Roles: us CUSTOMER, Nube
  SUPPLIER, Raúl SIGNATORY ✓ (names right). (b) In Nube's system: SALES ✓; the roles stay,
  "we are still the customer and they the supplier" ✓ (the trap avoided); dates the same ✓.
  Beyond the key: their relationship is a customer one (Brisa CUSTOMER → Nube) ✓, right:
  the relationship type follows the seat as the agreement type does, the roles don't.
  3 → 4.

### 2026-12-03: round 2026-12-03 Q7, contact mechanisms on the order and the line maintenance (Vivero Sauce; key above)
- Cold. (a) `order_contact_mechanism`: the Valencia head office, billing ✓ (typed an
  e-mail address ~: "bill their head office" read as a mechanism of the user's choosing; the
  link's purpose is what's tested). `order_item_contact_mechanism`: line 1 → Dénia SHIPPING,
  line 2 → Jávea SHIPPING, line 2 → Carla's mobile DELIVERY_CONTACT ✓. Unasked: the order
  typed purchase ✗ though the scenario said "sales order 990 from Restaurante Mar" (the
  roles written sales-shaped: Mar placing, us taking, so a misread label); ship-to item roles
  with no party ~; no prices (none given, fair). (b) The bill is one per order; each line
  may ship to its own place; shipping on the order would send everything to one place ✓;
  END_USER, INSTALLER and the delivery contact per line too ✓. Holds 4.

### 2026-12-03: second round, pending (wording in `docs/round-2026-12-03b.md`; order in TODO)
- **Q1 key (agreement items and applicability, cold, both at 0; Aceites Olivar, agreement 410).**
  (a) `agreement_item` rows, all with `agreement_id` 410, seq numbered **within the
  agreement** (plain integers, 1–5 in any order; "1.1" as a seq ~, the nesting belongs in
  `part_of_agreement_item_id`, not the number): "Prices" **SECTION**, no parent; the tins
  **PRICING_PROGRAM**, part of "Prices"; the bottles **PRICING_PROGRAM**, part of "Prices";
  delivery **SECTION**, no parent; Exhibit A **EXHIBIT**, no parent, the PDF in
  `agreement_image` (a file reference). The prices as a separate items table or as columns
  on the item ✗ (the € figures come as Ch 3 price components pointing at the program, Fig
  4.15, not asked here). (b) `agreement_product_applicability`: 1.1 → the 5-litre tin,
  1.2 → the 1-litre bottle; `agreement_geographical_applicability`: 1.1 → the boundary
  Andalucía. No organization applicability needed: Rama is already a party to the agreement
  (its CUSTOMER role), and none of a kind = no limit. 1.2 with no geographic row = **no
  limit of that kind**: it applies wherever the bottles ship (point 26); "applies nowhere" ✗.
  Full: (c) **No**: agreement 410 is in force in June and Rama is in a role ✓, the product
  matches ✓, but the ship-to (Madrid) isn't inside Andalucía through the boundary hierarchy
  ✗; every kind of limit the item has must match. Order: agreement in force and party in a
  role, then each applicability kind the item has.
- **Q2 key (addenda, cold, at 0; Panadería Trigo, agreement 520).** (a) Two `addendum`
  rows. The price change: `agreement_item_id` = clause 3, `agreement_id` **null** (the arc:
  one item), created 2027-05-10, effective **2027-06-01**, text "croissants €0.95". The
  extension: `agreement_id` 520, item **null** (the whole agreement), created 2027-05-20,
  effective **null** (a draft, not yet in force; point 27), text "extended to 30 Jun 2028".
  The agreement's thru date left alone until the extension takes effect ✓; changing it now
  ✗. A new `price_component` (€0.95 from 2027-06-01 on the program, the €0.90 one closed)
  is a bonus ✓, not asked. (b) Rewriting the text loses what was signed and when it
  changed: the addendum keeps both beside the text it changes, dated. The second row says
  it's not in force: no effective date (and it changes the whole agreement, not a clause).
  Full: (c) both FKs set breaks the arc (exactly one): one change is to the item, so name
  only clause 3 (or two addenda if both really change).
- **Q3 key (agreement terms, cold, at 0; Transportes Cierzo, agreement 630).** (a)
  `agreement_term` rows: **PAYMENT_DUE_DAYS** on agreement 630, value 30, from 2027-01-01,
  thru null or 2028-01-01; **YEAR_END_REBATE_PCT** on agreement 630, value 2, same dates;
  **QUANTITY_NOT_TO_EXCEED** on **clause 2** (the item, not the agreement), value 400, from
  2027-01-01, thru **2027-07-01** (exclusive); **NO_COMPETE_AFTER_END_DAYS** on agreement
  630, value 90, from 2027-01-01, thru null (the 90 is the value, not dates past the end).
  Own type names ~ if the meaning is right; one term row naming both agreement and item ✗.
  (b) **Yes**: 150 + 150 + 150 = 450 > 400, all before 1 Jul: a threshold is cumulative over
  its dates across every line the item governs, not per order (point 33). The **thru date**
  (2027-07-01) stops the counting. Full: (c) financial (payment), incentive (rebate),
  threshold (cap), legal (no compete); one shared `term_type` hierarchy, the five kinds at
  its top, so an order's or quote's payment term and an agreement's are the same type and
  can be compared.
- **Q4 key (pricing programs, cold, at 0; Lácteos Nevada, agreement 740).** The pricing
  clause is an `agreement_item` typed **PRICING_PROGRAM** (plus its `agreement_pricing_program`
  row, the key-only subtype; ~ if missing). (a) `price_component`: **BASE_PRICE**, milk,
  €1.20, `agreement_item_id` **null** (the list price), from a date; **BASE_PRICE**, milk,
  €1.00, `agreement_item_id` = the program, dated with the school year; **DISCOUNT**,
  yoghurts, **percent 5**, `agreement_item_id` = the program. A new price table, or prices
  as columns on the item ✗. (b) The program FK: null = a list price for anyone, set = agreed
  in that program, which reaches the school only through the agreement (in force, Pinar in
  a role, the applicability). No table of its own because a price component already holds
  everything a price needs (product, dates, amount or percent, region, quantity break): one
  more column reuses it, and one pricing query reads both. Full: (c) €0.60 list (the base,
  no program) less 5% (the program's discount) = €0.57 × 200 = **€114**.
- **Q5 key (agreement to order, cold, at 0; Ferretería Roca, agreement 850).** (a) **1201
  no**: placed 15 Feb, before the agreement is in force (1 Mar); **1202 yes**: in force,
  Alba in the CUSTOMER role, product cement ✓, Huesca inside Aragón through the boundaries
  ✓; **1203 no**: Madrid isn't inside Aragón (the geographic limit). (b) Through a view
  (`order_item_agreement_item`): agreements in force on the order date with the order's
  placing or bill-to party in a role (customer on a sale), each item whose limits all match
  (none of a kind = no limit). The line still stores its own unit price (the snapshot of
  what was charged, 4.2) and the program that priced it (`priced_under_agreement_item_id`).
  Full: (c) the data-quality query comparing the line's price to the agreement price, or
  the stored program to the view; keeping both is what lets a mismatch show at all: the
  agreement says what it should be, the line what it was.

### 2026-12-03: round 2026-12-03b Q1, agreement items and applicability, cold (Aceites Olivar; key above)
- (a) Corrected mid-answer to: #1 "Prices" SECTION, #2 tins and #3 bottles PRICING_PROGRAM
  part of #1, #4 delivery SECTION ✓, seq 1–5 plain integers, nesting in the parent ✓; the
  exhibit typed EXHIBIT with the PDF as its image ✓ but nested inside #4 ✗ (it sits at the
  top: "Exhibit A" isn't 2.x; the paste flattened the indentation, so a small share of the
  blame is the format's). Unasked, right: each program's price as a BASE_PRICE component
  pointing at the program subtype row, the product on it, one-time. Unasked, wrong: the
  48-hour delivery as a term "legal, payment due days 2" ✗ (DELIVERY_WITHIN_DAYS, under the
  other-term kind; payment is a different term). Agreement items 0 → 3.
- (b) Geographic applicability Andalucía moved onto the tins program ✓ (first on #1, fixed
  unprompted). The kinds named generically (place, product, organization), but no
  `agreement_product_applicability` rows written for 1.1 and 1.2 ~ (the product went on the
  price component only; the item's coverage and the price's product are separate rows).
  None of a kind = no limit, so 1.2 applies in every region ✓ cold. Applicability 0 → 3.

### 2026-12-03: round 2026-12-03b Q2, addenda, cold (Panadería Trigo; key above)
- (a) Two `addendum` rows ✓ with their text. #1 created "1 Jun" ✗ (that's the effective
  date; created 10 May) and no effective date column at all on either row ✗. Neither row
  says what it changes: no clause 3 on #1, no agreement 520 on #2 (the arc) ✗. Unasked,
  right: the €0.90 component closed, a new €0.95 one from 2027-06-01 ✓. Unasked, wrong: the
  extension applied now, by copying agreement 520 into a new row and repointing its items
  and terms ✗✗ (Hotel Lago hasn't agreed, so nothing is in force; and the addendum is the
  history, so the agreement keeps its identity).
- (b) "Overwriting loses history" ✓ (said of the price row). "Your second row" read as the
  price row, not the draft addendum: the wording was ambiguous with price rows in the
  answer (blame about 60/40, mine). The draft (no effective date = not yet in force) and
  whole agreement vs one clause not given ✗. Addendum 0 → 2.
- Discussion: where the agreement's old thru date goes once the extension is in force. The
  book's way kept (the user's call): the agreement row is updated, the old value lives in
  the addendum's text; dated rows (price components) need no such trick. The user's lesson:
  "the previous value is kept as text when no new row is possible", and the copy of the
  agreement hung from missing it. The arc, the two dates and the draft are separate misses.

### 2026-12-03: round 2026-12-03b Q3, agreement terms, cold (Transportes Cierzo; key above)
- (a) Payment due 30 days, financial, on the agreement, its dates ✓. The 2% rebate typed
  NONPERFORMANCE_PENALTY_PCT, financial ✗ (an incentive, YEAR_END_REBATE_PCT: the
  penalty is what we'd pay for failing). The cap "threshold" on clause 2, value 400 ✓
  (QUANTITY_NOT_TO_EXCEED unnamed ~), but dated the whole year, thru 2028-01-01 ✗ (thru
  2027-07-01: the term's own dates, inside the agreement's). The no-compete left out ("I
  don't have that one") ✗: term types are a lookup list, so a new LEGAL_TERM row
  (NO_COMPETE_AFTER_END_DAYS, 90 on the agreement) is the answer.
- (b) Broken ✓, at the third order, counted across orders ✓ (300 then 450; "500" a sum slip).
  "The term value holds the threshold" for which column says when it stops counting ✗ (the
  thru date), consistent with (a)'s whole-year dates. Agreement terms 0 → 2.

### 2026-12-04: round 2026-12-03b Q4, pricing programs, cold (Lácteos Nevada; key above)
- (a) The €1.20 a BASE_PRICE with no program, the list price ✓ (no from date: one is
  required ~). The €1.00 a BASE_PRICE linked to the program ✓. The yoghurt DISCOUNT linked
  to the program ✓, but its value written "1" ✗ (5, in the percent column: "5% off our list
  price"). The school year dated as calendar 2027 ~ (no exact dates given: blame mostly
  mine). The program's item row not written ~ (not asked).
- (b) The link to the pricing program tells them apart; no link = a list price ✓ cold. How
  the program reaches only the school (agreement in force, Pinar in a role, the
  applicability) not said ~. No table of its own: reuse the price component instead of
  duplicating it ✓. Pricing programs 0 → 3.
- After the grade: the "1" for 5% was a copy-paste slip from row #2 (the user's word,
  credible: the row copies #2's shape), so not counted as a miss. Asked to explain (b), the
  user gave the path: the rule finds the agreement by its dates, the party's role and the
  product ✓, but after the feedback, so the score stays 3 (a cold 4 needs it unprompted).

### 2026-12-04: round 2026-12-03b Q5, agreement to order, cold (Ferretería Roca; key above)
- (a) The checks named in order (dates, the customer's role, product applicability, the
  region) ✓, but no verdict per order: "the dates pass" for all three ✗ (1201 was placed
  15 Feb, before the agreement starts on 1 Mar); the region left open ("lazy"): Zaragoza
  and Huesca in Aragón, Madrid not. Knowing Spain's regions isn't graded (the user's
  point, agreed): the method for the region was right; the dates miss is the user's.
- (b) The view, the order date inside the agreement's dates, the party in a role on the
  agreement and the order, each applicability kind set or no limit ✓ cold; the line stores
  the program that priced it, no agreement key on the order ✓. The line's own unit price
  (the snapshot of what was charged) not named ~. Agreement to order 0 → 3.

### 2026-12-07: question round, pending (wording in `docs/round-2026-12-07.md`; order in TODO)
- **Q2 key (one order for both directions, at 3; Ferretería Alba).** (a) Any two, each
  concrete: every child doubles (lines, order roles, line roles, contact mechanisms,
  statuses, terms, adjustments: two of each, kept in step by hand); everything that points
  at an order or a line later (shipments, invoices, the sales-line-to-purchase-line item
  association, requirement commitments, quote acceptance) needs two FKs or an arc; "all our
  orders" queries become unions; a rule fixed in one copy drifts from the other. "More
  tables" alone ~. (b) One `order` supertype with an **order kind** (SALES or PURCHASE, a
  discriminator on the supertype) and `sales_order` / `purchase_order` subtypes sharing its
  key, for what differs; one `order_item` (with its own subtypes as drawn), and every child
  table hangs on `order` / `order_item` once. The kind not stated ✗ (the 10-24 miss). Full:
  (c) the colleague's design lets a plain FK say "a sales line only"; with one table that
  rule (a sales line filled by purchase lines, a SUPPLIER only on a purchase) becomes a
  check on the kind or a data-quality query.
- **Q3 key (addendum, at 2; Cafés Molino, agreement 310).** (a) Two `addendum` rows. The
  delivery change: `agreement_item_id` = clause 2, `agreement_id` **null** (the arc: one
  item), created **2027-03-14**, effective **2027-04-01**, text holding the **old value** ("delivery within 5 days"; the 12-04 decision: the old value lives in the
  addendum, the item updated once in force; the new value passes too).
  The early end: `agreement_id` 310, item **null** (the whole agreement), created
  **2027-09-02**, effective **null** (a draft: Brasa hasn't signed; point 27), text "ends
  30 Sep 2027". Both FKs set "to be safe" ✗; created and effective swapped or merged ✗
  (the 12-03b miss). Bonus ✓: the clause 2 term row (DELIVERY_WITHIN_DAYS 5) closed
  2027-04-01 and a new one (3) from 2027-04-01, not asked. (b) **31 Dec 2027** (stored as
  thru 2028-01-01, exclusive; "31 Dec" passes): the agreement row is untouched, because
  the early end has no effective date, so it isn't in force; the agreement changes only
  when an addendum takes effect. "30 Sep" ✗; copying the agreement row ✗✗ (the 12-03b
  miss). Full: (c) a copied agreement loses its identity (orders, applicability and terms
  pointing at 310 now point at the wrong row or must be moved), the history of what was
  signed when, and the draft becomes fact before anyone agreed.
- **Q4 key (agreement terms, at 2; Envases Lumen, agreement 470).** (a) Three
  `agreement_term` rows. The rebate: `YEAR_END_REBATE_PCT` (an **INCENTIVE**), on agreement
  470, value 3, 2027-01-01 thru 2028-01-01 (or thru null, inside the agreement). The cap:
  `QUANTITY_NOT_TO_EXCEED` (a **THRESHOLD**), on **clause 1** (item, agreement null), value
  50000, from **2027-01-01 thru 2027-04-01** (exclusive): its **own** dates, not the
  agreement's (the 12-03b miss). The audit: no type fits, so **a new `term_type` row** (e.g.
  `AUDIT_PER_YEAR` under LEGAL_TERM or OTHER_AGREEMENT_TERM; either passes) on agreement 470,
  value 1, dated with the agreement; leaving it out ✗ (the 12-03b miss), free text ✗.
  Rebate typed a penalty ✗ (the 12-03b miss). (b) **Not broken**: a threshold is cumulative
  across every line the item governs, **within the term's dates**; only February's 30,000
  falls inside 1 Jan–31 Mar, and April's order is after the cap stopped counting (its thru
  date). Adding 60,000 and calling it broken ✗. Full: (c) `EXCLUSIVE_SUPPLIER` is the wrong
  way round (that binds the customer); none fits "we won't sell to Lago", so a new LEGAL
  type (e.g. NO_SALE_TO_NAMED_COMPETITOR) on clause 1 or the agreement, dated with it; the
  rival named in the text or a future link, not as a value.
- **Q5 key (quotes, at 3; Muebles Roble, Hostal Brisa).** (a) `quote`: type
  **PRODUCT_QUOTE** (by name: the 12-03 retest; "quote for product" ~), issued by **us**
  (Muebles Roble), given to **Hostal Brisa** (the receiver written as us ✗, the 12-03
  slip), issue 2027-02-03, valid from 2027-02-03, valid thru **2027-03-04** (exclusive).
  Two `quote_item` rows: Nogal chair, **quantity 20**, €80; Nogal table, **quantity 5**,
  €300; each tied to its request item (bonus ✓). The price as a quote column ✗. (b)
  **PROPOSAL**. The two have the same shape; the difference is who chose what goes on the
  lines: a product quote prices the products the customer listed, a proposal answers with
  our own approach (and price) to a need they described. "Proposal = services, product
  quote = goods" ✗ (a proposal can be all goods). Full: (c) an `order_item` for 18 Nogal
  chairs at €80 with `quote_item_id` → the chair item, accepted within the validity
  (20 Feb ✓); the line keeps its own quantity (18, not 20) and its own unit price (the
  snapshot), which may differ from the quote's.

### 2026-12-07: round 2026-12-07 Q3, addendum retest (Cafés Molino; key above)
- (a) Two rows: created 2027-03-14, effective 2027-04-01 ✓; created 2027-09-02, effective
  null because unsigned ✓ (a draft, cold). Text as the old value ("delivery within 5 days",
  "thru 31 Dec 27") ✓, the 12-04 decision; the key had said the new value, my slip, fixed.
  Neither row names what it modifies: no `agreement_item_id` (clause 2) on #1, no
  `agreement_id` (310) on #2 ✗, the arc missed a second time (12-03b too).
- (b) 31 Dec 2027 because no one signed ✓ cold; unprompted: the change applies to the
  clause only once its effective date comes ✓. The copy-the-agreement ✗✗ of 12-03b gone.
- Addendum stays 2: effectivity and drafts now cold, the arc still missing.

### 2026-12-07: round 2026-12-07 Q4, agreement terms retest (Envases Lumen; key above)
- (a) Rebate: YEAR_END_REBATE_PCT under INCENTIVE, 3, 2027-01-01 thru 2028-01-01 ✓. Cap:
  QUANTITY_NOT_TO_EXCEED under THRESHOLD, 50,000, from 2027-01-01, thru written 2028-04-01
  (a slip for 2027-04-01: (b) reads the quarter right) ~. Audit: a new type, "annual
  audit", value null (the type says it all) ✓, filed under FINANCIAL ~ (no money in an
  audit right: LEGAL or OTHER), thru null ~. None of the three says what it sits on: the
  cap belongs on clause 1, the other two on agreement 470 ✗ (asked for in the question).
- (b) Not broken: April falls outside the cap’s 1 Jan–31 Mar ✓ cold.
- The user: the audit was unfair, no card covers it. Answered: the test was making a new
  type when none fits (passed); card 16 lacks that line, to add with the round’s
  distinctions. Agreement terms 2 → 3.

### 2026-12-07: round 2026-12-07 Q5, quotes retest (Muebles Roble; key above)
- (a) PRODUCT_QUOTE ✓ by name, issued by us, given to Hostal Brisa ✓ (the 12-03 receiver
  slip fixed), valid from 2027-02-03 ✓ (written "3feb37", a typo), thru 2027-03-03 for an
  inclusive 3 Mar ~ (2027-03-04 exclusive). One item: Nogal chair at €300 (the tables’
  price) answering request item 1 ✓ for the link; the table item missing, no quantity on
  either ✗ (quantity missed on 12-03 too).
- (b) PROPOSAL; they describe the need, we choose the approach and the lines (product or
  work); a product quote when they name the products ✓ cold.
- Quotes stay 3: the type and the receiver fixed, the item still without its quantity.

### 2026-12-07: round 2026-12-07 Q2, one order for both directions retest (Ferretería Alba; key above)
- (a) Everything that links to an order (adjustments, quotes, requirements…) needs its
  link twice ✓; a change to one mechanism made on both ✓. Agreements listed among them ~
  (no key joins an order to an agreement: the view would need both tables, same cost).
- (b) order, order_item, statuses, terms, item terms once; sale or purchase on the order
  kind ✓ cold (the 10-24 miss fixed). Subtypes unnamed, fine: none have attributes in 4.2
  (the key over-asked; fixed).
- 3 → 4.

### 2026-12-07b: question round, pending (wording in `docs/round-2026-12-07b.md`; order in TODO)
- **Q2 key (quote item: work effort, terms; Talleres Vega, request from Transportes Roca).**
  (a) Item 1: product = the brake pad set, quantity **40**, unit price **35**, product set
  and work effort null. Item 2: **work effort** = fitting the pads on Roca's 10 vans,
  quantity 1, unit price **600**, product null (the arc). A FITTING service product priced
  per set passes only if argued as a catalogue service; then the €600 must still read as
  the job's price. Validity on the quote (from 2027-03-05, thru **2027-04-06** exclusive).
  Terms: `PAYMENT_DUE_DAYS` 30 on the **quote** (item null); `WARRANTY_MONTHS` 24 on
  **item 1** (quote null). Free-text terms ✗; both FKs on one term ✗. (b) The arc: a quote
  item prices a product (what we sell from the catalogue) or a work effort (a job done for
  this customer, priced as a whole); the fitting is Roca's job, not a catalogue line.
  A term on the quote covers every item, so the warranty would cover the fitting too; on
  one item it covers only the pads. Full: (c) each item's `request_item_id` → the
  matching request item (pads, fitting), not the requirement.
- **Q3 key (acceptance; Hotel Mirador, quote 75 from Textiles Alba).** A purchase order (we
  buy). (a) Line 1 (20 Feb): towels, quantity **80**, unit price **6**,
  `quote_item_id` → quote 75 item 1 (inside its validity, thru 2027-03-01 exclusive); it
  keeps its own quantity (80, not 100) and its own price (copied, a snapshot). Line 2
  (10 Mar): 50 at **6.50**, **no** quote link: the quote expired on 1 Mar and the price
  was agreed anew. (b) The quote binds the **vendor** (Alba must hold €6 until 28 Feb, the
  jump on 15 Feb doesn't change our 20 Feb price); it doesn't bind **us**: we may order
  less (80) or nothing. Saying it binds both ✗. Full: (c) the as-of check (order date
  inside the quote's validity) in a data-quality query; flagged, not blocked (point 22:
  a soft rule, the vendor may honour a late order).
- **Q4 key (applicability; Harinas Lince, agreement 610 with Grupo Sur).** (a) Clause 1 (a
  PRICING_PROGRAM item): `agreement_product_applicability` → bread flour 25 kg;
  `agreement_geographical_applicability` → the **Murcia** region boundary; no
  organization row needed (none of a kind = no limit; the customer is already the
  agreement's CUSTOMER role; a row for Grupo Sur passes). Price: a `price_component`
  BASE_PRICE **€14**, product bread flour, pointing at the clause 1 pricing program. The
  product applicability row apart from the component's product is the watch item (missed
  12-03b). Clause 2: **no applicability rows** = covers everything, everywhere. (b) The
  order date inside 610's dates; Grupo Sur plays CUSTOMER on 610 (placer or bill-to on the
  order); the line's product matches clause 1's product row; the line's ship-to address
  (Cartagena) walks up the boundaries to Murcia (any depth); so the clause 1 component
  prices the line, and the line stores the program. Missing the ship-to walk ~. Full: (c)
  the clause stops saying what it covers: the program could no longer be shown without
  reading its price components, and a non-price clause has none to read.

### 2026-12-07: round 2026-12-07b Q2, quote items and terms (Talleres Vega; key above)
- (a) Terms: PAYMENT_DUE_DAYS 30 on the quote ✓, WARRANTY_MONTHS 24 on the pads item ✓;
  both given from 5 Mar thru 5 Apr ✗: `quote_term` carries no dates, the validity sits on
  the quote, and a 24-month warranty can't end on 5 Apr (its clock starts at delivery).
  Items: pads quantity 40, the €35 left out (slip ~); fitting €600, quantity 1 ✓.
- (b) Warranty on the item because on the quote it would cover the fitting job ✓ cold.
  Fitting a work effort, pads a product ✓ named; why they differ not given ✗ (a one-off job
  for Roca's vans, planned and priced as a whole, vs a catalogue product with its own price
  and stock). The user asked for (b) to be reworded: "points at" was vague (Claude's
  wording); the reworded version asked the why explicitly.
- Stays 3.

### 2026-12-07: round 2026-12-07b Q3, quote acceptance (Hotel Mirador; key above)
- (a) Line 1: 80 towels at €6, `quote_item_id` → quote 75 item 1 ✓ (its own quantity, 80);
  line 2: 50 at €6.50, no link ✓. Why: inside the validity and the €6 agreed ✓; the 1 Mar
  expiry for line 2 implied, not said.
- (b) "It binds two parties" ✗: the quote binds the vendor only (Alba must hold €6 until
  28 Feb, whatever the market does); we're free to order less or nothing. "Only an offer
  until accepted" is half of it ~. The 20 Feb line keeps €6 ✓. Ordering 80, not 100, not
  answered ✗. Wording: "pacted" for "agreed".
- Stays 3.

### 2026-12-07: round 2026-12-07b Q4, agreement applicability (Harinas Lince; key above)
- (a) Clause 1: geographical applicability → Murcia ✓, product applicability → bread flour
  ✓ cold (the 12-03b watch item fixed); a price component on the pricing program ✓, but
  its value (€14) and type (BASE_PRICE) and product not written ~ (second values slip of
  the day, after Q2's €35). Clause 2: no applicability rows = no limit ✓.
- (b) The view matches the zone and the product and suggests, not enforces ✓. Not said ✗:
  which order fact the zone is matched against (the line's ship-to address, Cartagena,
  walked up the boundaries to Murcia, at any depth); Grupo Sur in the CUSTOMER role on 610
  (the placer or bill-to); the order date inside 610's dates. Half the walk.
- Stays 3.


### 2026-12-08: question round, pending (wording in `docs/round-2026-12-08.md`; order in TODO)
- **Q1 key (addendum; Lácteos Brisa, agreement 820 with Supermercados Nora).** (a) Two
  `addendum` rows. Row 1: **agreement_item_id → clause 3 of 820** (agreement_id null),
  created 2027-05-10, effective **2027-06-01**, text "yogurt €0.40 → €0.38". Row 2:
  **agreement_id → 820** (item null), created 2027-05-20, effective **null** (a draft),
  text "end 31 Dec 2027 → 30 Jun 2028". A row that doesn't name its target ✗ (missed 12-03b
  and 12-07: the watch item); both FKs on one row ✗. The agreement row untouched.
  (b) Still **31 Dec 2027** (thru 2028-01-01 exclusive): the extension has no effective
  date, so it's not in force; the agreement's thru date changes only once it is. Full:
  (c) a new `price_component` (BASE_PRICE 0.38, the yogurt, clause 3's pricing program,
  from 2027-06-01); the €0.40 row gets thru 2027-06-01. The addendum records the change,
  the component carries the price.
- **Q3 key (quote, quantities; Rótulos Faro to Cafetería Luna).** (a) `quote`: type
  **PRODUCT_QUOTE**, issued by us, given to Cafetería Luna (issuer and receiver), issue
  date 2027-04-12, valid from 2027-04-12, valid thru **2027-05-13** exclusive. Items:
  1 = shop sign, quantity **3**, 180; 2 = menu card, quantity **200**, 0.90; each
  `request_item_id` → its request item. A missing quantity ✗ (missed 12-03 and 12-07);
  thru 05-12 for an inclusive 12 May ~. (b) The quote item is our own firm offer: it may
  offer a different quantity (a batch, a minimum) or answer only part of the request, and
  the price holds for that quantity; the request item is the customer's ask, a different
  fact by a different party. Full: (c) no problem: the item keeps 250 and still points at
  the request item through `request_item_id`; the request isn't changed.
- **Q5 key (agreement terms, what each sits on; Cementos Roca, agreement 905).** (a) Three
  `agreement_term` rows, each naming what it sits on: `PAYMENT_DUE_DAYS` (under
  FINANCIAL_TERM) 60 on **agreement 905** (item null), from 2027-01-01, thru 2028-01-01;
  `QUANTITY_NOT_TO_EXCEED` (THRESHOLD) 5000 on **clause 1** (agreement null), from
  2027-01-01, thru **2027-07-01** exclusive; `YEAR_END_REBATE_PCT` (INCENTIVE) 2 on
  **clause 2**, the 2027 dates. A row that doesn't say what it sits on ✗ (the 12-07 miss);
  free text ✗. (b) A term on clause 1 covers only the lines clause 1 governs: bulk orders
  (clause 2) would have no payment term. A term for every line sits on the agreement.
  Full: (c) no: the cap's dates end 2027-07-01; the July order falls outside, the
  threshold is cumulative over its own dates only (first half: under 5,000 if so).
- **Q7 key (commitment; Hospital Arce, needs R-12 and R-14, maintenance).** (a) Three
  `order_requirement_commitment` rows: (PO 610 line 1 → R-12, **250**); (PO 615 line 2 →
  R-12, **150**); (PO 615 line 2 → R-14, **150**). Open: R-12 **0** (400 of 400),
  R-14 **50**. Per order, not per line ~ (the 11-13 miss). (b) The line serves two needs
  and a need is filled by two lines: many to many, and each pairing has its own quantity;
  one requirement id on the line can't hold either. Full: (c) R-12 would reach 500 for a
  need of 400: the data-quality check (sum of commitments ≤ the need's quantity) flags it.

### 2026-12-08: round 2026-12-08 Q1, addendum retest (Lácteos Brisa; key above)
- Answer: row 1 "to item #3 (clause)", created 10 May 27, effective 1 Jun 27, old value
  "natural yogurt 0.4 a pot"; the change also makes a new price component on the pricing
  program, copied from the old one with the new from date, thru null and the new price,
  the old row's thru set. Row 2 "to the agreement (whole)", created 20 May, effective null,
  old value "valid thru 31dec27". (b) ends 31 Dec 27: row 2 is a draft; only once signed
  (an effective date) does the extension apply and the thru date change.
- Grade: the target on both rows ✓ cold (missed 12-03b and 12-07), dates and the draft ✓,
  (b) ✓, the price component move ✓ unasked. ~: the text keeps only the old value (the
  new one lives elsewhere, so it passes; "0.40 → 0.38" reads better); row 2 says "the
  agreement" without 820. **2 → 3** (fixed cold once; 4 when it holds next round).

### 2026-12-08: round 2026-12-08 Q3, quote retest (Rótulos Faro; key above)
- Answer: quote, issuer Rótulos Faro (us), receiver Cafetería Luna, valid from 12 Apr 27,
  valid thru 12 May 27, type "quote for product". Items: signs, quantity 1, 180; menu
  cards, quantity 1, 0.90 ("you didn't give the offered quantity; copying the request's
  isn't a fact, the offer could differ"). (b) The offer can differ: not enough stock to
  fill the whole request, or another reason.
- Grade: a quantity on every item ✓ (the twice-missed column) and the why ✓ cold. ✗: 1
  and 1. Blame split about 60/40 the user's: the wording named only the asked quantities
  and "signs €180 each", so the offered quantity had to be inferred (Claude's share); but
  a quote answering a request for 3 and 200, with nothing saying otherwise, offers 3 and
  200, and 1 is an invented number too, one that misstates what we sent. ~: valid thru
  inclusive again (2027-05-13 exclusive); PRODUCT_QUOTE not named (quote types count);
  neither item tied to its request item. **Stays 3.**

### 2026-12-08: round 2026-12-08 Q5, agreement terms retest (Cementos Roca; key above)
- Answer: payment due days 60, 2027-01-01 to 2028-01-01, on the agreement, FINANCIAL;
  quantity not to exceed 5,000, 2027-01-01 to 2027-07-01, on item 1 (bagged cement),
  THRESHOLD; year-end rebate % 2, 2027-01-01 to 2028-01-01, on item 2, INCENTIVE.
  (b) The rule applies to every order, not only bags; on the item it would apply only to
  orders carrying those items (orders billed as a whole), a different rule.
- Grade: what each sits on ✓ on every row (the 12-07 miss), types and dates ✓, the cap's
  own half-year ✓, exclusive thru ✓, (b) ✓ cold. ~: "orders that carry the items" for
  the lines clause 1 governs; the billing aside muddles it. **3 → 4.**

### 2026-12-08: round 2026-12-08 Q7, the commitment, maintenance (Hospital Arce; key above)
- Answer: commitments: PO 610 line 1 → R-12, 250; PO 615 line 2 → R-12, 150; PO 615 line
  2 → R-14, 150. Only 50 open, on R-14. (b) An order carries several items, so we couldn't
  tell which item is committed; and we couldn't tell how much is committed.
- Grade: rows per line with quantities ✓ cold, open amounts ✓ (R-12 full implied), (b)
  the quantity ✓. ~: the first reason answers "why not on the order", not "why not a
  column on the line"; the line serving two needs (R-12 and R-14, so one id can't hold
  both) not said. **Holds 4.**

### 2026-12-08b: question round, pending (wording in `docs/round-2026-12-08b.md`; order in TODO)
- **Q6 key (request type; Hotel Brezo).** (a) The laundries: **RFQ** (request for quote):
  we name the service and the volume and ask for prices. The consultancy: **RFP** (request
  for proposal): we ask for the approach and its price. "Request for product" or prices
  without the name ✗ (request types count). (b) The type is what we ask for: a price for
  what we've specified (RFQ), or a way to do it plus its price (RFP). "Who picks the
  product" isn't the difference: the vendor answers in every request. Full: (c) one
  `request_item` (required-by date, 500 kg a week as its quantity or description, no
  product) carrying the need through `requirement_request`; three `responding_party`
  rows, one per laundry, with mechanism and date.
- **Q7 key (agreement items; Cafés Molino, agreement 330).** (a) Items of agreement 330,
  seq plain integers: 1 **SECTION** (prices), top level; 2 **PRICING_PROGRAM** (coffee),
  part of 1; 3 **PRICING_PROGRAM** (tea), part of 1; 4 **SECTION** (delivery), top level;
  5 **EXHIBIT** (delivery addresses), **top level**, not inside the delivery section (the
  12-03b miss: it covers the whole agreement). Any numbering passes if each item's parent
  is right. (b) An item is part of its own agreement: its parent must be an item of the
  same agreement, or the nested item would have two agreements' dates and parties over
  it (a data-quality query checks it; no composite FK). Full: (c) no: a sub-agreement is
  an item, with no parties or dates of its own; own dates need an agreement of its own.

### 2026-12-08: round 2026-12-08b Q6, request type, short (Hotel Brezo; key above)
- (a) Laundries **RFQ** (request for quote), the consultancy **RFP** (request for
  proposal) ✓ cold, both named: the 12-02 / 12-03 naming miss fixed.
- (b) In the RFQ we set the approach and ask the price; in the RFP we describe the
  problem and the vendor brings the approach and its price; both ask a price ✓. ~ "We
  choose the lines" / "the vendor chooses what goes in the lines" leans on the old
  who-picks framing: the request items carry our need in both; what differs is what we ask
  for (a price for what we've specified, or a way to do it plus its price).
- Request type **3 → 4**.

### 2026-12-08: round 2026-12-08b Q7, agreement items, short (Cafés Molino; key above)
- (a) #1 SECTION (prices) on the agreement, #2 and #3 PRICING_PROGRAM inside #1, #4 SECTION
  (delivery) on the agreement, #5 EXHIBIT **on the agreement** ✓ cold: the 12-03b miss
  (the exhibit nested under the section above it) fixed. Unasked, right: each program's
  price component points at it.
- (b) ~ The premise is right: an item has no dates or parties of its own, they sit on the
  agreement. The step that closes it isn't said: so the item's parent must be in the same
  agreement, or the nested item would fall under two agreements' dates and parties (a
  data-quality query, not a composite FK, checks it).
- Agreement items **3 → 4** (the watched point applied cold; b half-closed).
- Follow-up in chat: the user first said the structure can't hold it (agreement_id is one FK, no M:N). Shown the second door, the plain FK part_of_agreement_item_id that never checks the parent's agreement; restated unprompted: the item escapes to another agreement unless the 4.13 data-quality query catches it ✓. Blame ~80/20 (the wording could have said "its parent item").

### 2026-12-09: question round, pending (wording in `docs/round-2026-12-09.md`; order in TODO)
- **Q2 key (addendum; Aguas Sierra, agreement 450 with Bar Centro; held for a 4).** (a) Two
  `addendum` rows. Row 1: **agreement_id → 450** (item null), created 2027-04-08,
  effective **2027-05-01**, text "end 31 Dec 2027 → 30 Jun 2028"; the agreement's thru
  moves to 2028-07-01 (exclusive) once in force. Row 2: **agreement_item_id → clause 2
  of 450** (agreement null), created 2027-04-20, effective **null** (a draft), text
  "still water €0.30 → €0.28". A row that doesn't name its target ✗ (the watch item,
  fixed 12-08: hold it cold); both FKs on one row ✗. (b) **€0.30**: the €0.28 change has
  no effective date, so it isn't in force, and the price component for €0.30 is untouched;
  the agreement itself is in force on 15 May (the original dates cover it anyway). Full:
  (c) row 2 gets effective 2027-07-01; a new `price_component` BASE_PRICE 0.28, still
  water, clause 2's program, from 2027-07-01, and the €0.30 row thru 2027-07-01. The
  addendum records the change, the component carries the price.
- **Q4 key (quote; Toldos Brisa to La Ola; retest from 3).** (a) `quote`: type
  **PRODUCT_QUOTE** (they chose the products; a name, quote types count), issued by us,
  given to La Ola, issue date 2027-03-05, valid from 2027-03-05, valid thru
  **2027-04-05** (exclusive; 04-04 for an inclusive 4 Apr ✗, missed 12-07 and 12-08).
  Items: 1 = Model R 3 m, quantity **4**, 900; 2 = Model R 4 m, quantity **2**, 1,150.
  (b) Each `quote_item.request_item_id` → the request item it answers: La Ola's request
  (from 2027-03-03) has one item per awning, and the link says which asks got an answer
  (a request item with no quote item pointing at it went unanswered). The quote's
  receiver alone isn't enough ✗ (it says who, not which ask). Full: (c) yes: the item is
  our own firm offer, it may differ from the ask (5, not 4), and still points at the
  request item it answers.
- **Q5 key (applicability; Conservas Mar, agreement 720 with Grupo Lonja; retest from 3).**
  (a) Clause 1 (PRICING_PROGRAM): `agreement_product_applicability` → tuna in oil 250 g;
  `agreement_geographical_applicability` → the **Galicia** region boundary; no
  organization row needed (Grupo Lonja is the agreement's CUSTOMER; a row passes). The
  price: a `price_component` BASE_PRICE **€2.10**, the tuna, pointing at clause 1's
  program (written out: the 12-07b watch). Clause 2: **no applicability rows** = no
  limit. (b) The walk: the order date (10 Mar 2027) is inside 720's dates; Grupo Lonja
  plays CUSTOMER on 720 and is the order's placer or bill-to; the line's product matches
  clause 1's product row; the line's **ship-to** (the Vigo shop) walks up the boundaries
  (Vigo → Pontevedra → Galicia, any depth) to Galicia; so clause 1's component prices the
  line, and the line stores the program. Missing the ship-to walk, the customer role or
  the date ✗ (the 12-07b miss). Full: (c) Oviedo is in Asturias: the walk never reaches
  Galicia, so clause 1 doesn't apply; the list price (a component with no program)
  prices the line.

### 2026-12-09: round 2026-12-09 Q2, addendum, short (Aguas Sierra; key above)
- (a) Row 1 on the agreement, row 2 on item 2 ✓ cold, with the draft now on the clause (the
  target held a second time); created and effective dates ✓, the unsigned one's effective
  date null ✓. The old value in the text on both rows ✓, as the
  card and the 12-04 decision say (first marked ~, Claude's mistake, as on 12-08; the user
  caught it). Open: a draft's new value (€0.28) then has no home. Unasked, right: the component changes only once the
  addendum is effective.
- (b) €0.30, the second addendum is only a draft ✓ cold.
- Addendum **3 → 4**.

### 2026-12-09: round 2026-12-09 Q4, quote, short (Toldos Brisa; key above)
- (a) PRODUCT_QUOTE by name, valid thru 5 Apr 2027 (exclusive), issuer us and receiver La
  Ola, quantities 4 and 2 at 900 and 1,150, each item tied to its request item ✓ cold:
  every 12-07 and 12-08 miss fixed. The issue date isn't written (valid from is, the same
  day); both items numbered #1 (typo); neither counted.
- (b) The quote item's foreign key to the request item ✓ cold; the unanswered ask (a request
  item nothing points at) left implied.
- Quote **3 → 4**.

### 2026-12-09: round 2026-12-09 Q5, applicability, short (Conservas Mar; key above)
- (a) Clause 1 on the tuna and on Galicia ✓ cold; clause 2 "covers nothing", which the user,
  asked which orders that means, read as all of them ✓ (loose wording, the idea held cold
  on 12-07b).
- (b) A view or query checks, in turn: Grupo Lonja is the agreement's customer, the order's
  date is inside 2027, the line's product matches, the ship-to lies within Galicia at any
  depth ✓ cold: the 12-07b miss (the walk) fixed. The last step, clause 1's price component
  giving the line its €2.10, not said ~.
- Applicability **3 → 4**.

### 2026-12-13: round 2026-12-13 Q2, pricing programs, short, cold (Catering Almendro, Colegio Prado; key in docs/keys/round-2026-12-13.md)
- (a) A price_component BASE €4.50 for the menu, from 2027-01-01 thru 2028-01-01, on the program ✓; the agreement_item of type PRICING_PROGRAM with its key-only subtype row, which the component points at ✓; the €6 list component apart, no program ✓. Not written: the agreement row (SALES) and the agreement_role rows (Colegio Prado CUSTOMER, us SUPPLIER), the rows that tie the €4.50 to the school (~; the role used in (b)).
- (b) Both pay €6 ✓: Hospital Luz plays no role in the agreement; the school's 5 Jan 2028 order falls outside the agreement's dates ✓ cold (the watch: how the program reaches only its customer). Called "a data-quality query": it is the view order_item_agreement_item that lists the governing items; data-quality queries flag lines that disagree with it (vocabulary).
- Pricing programs **3 → 4**.

### 2026-12-13: round 2026-12-13 Q3, agreement to order with no line, short, cold (Panadería Espiga, Hotel Duna; key in docs/keys/round-2026-12-13.md)
- (a) Line 1 (20 Feb): outside the agreement, €0.80 wrong, list €1.00 ✓; line 2 (15 Apr): inside, €1.00 wrong, €0.80 ✓; line 3 (1 Sep): one day after the end, €1.00 right ✓; all cold (the 12-03b miss of a date before the agreement fixed; the exclusive thru read right).
- (b) The line stores the program that priced it (priced_under_agreement_item_id) ✓; a data-quality query flags lines and agreement items that don't match ✓; the line's own price is independent of the program's ✓ (the retest point). The stored unit price €1.00 not said explicitly (~), and only one of the two checks named (fine).
- Agreement to order with no line **3 → 4**.

### 2026-12-13: round 2026-12-13 Q4, quote item product or work effort, short, cold (Cristalería Tejo, Hotel Faro; key in docs/keys/round-2026-12-13.md)
- (a) Item 1 on a work effort, quantity 1, €1,800 ✓; item 2 the spare pane product, quantity 5, unit price written 4 (a slip for €40, not counted) ✓; the request item column noted as empty ✓. PAYMENT_DUE_DAYS 30 on the quote, WARRANTY_MONTHS 60 on item 1, no dates on either term ✓ cold (the 12-07b slip fixed). Term type names shape-only.
- (b) "Not in the catalogue as a product" and "priced as a whole" ✓; "human labour" and "it can't be quantified" ✗: a labour service we offer to everyone at a list price is a product (product_kind SERVICE), and this job has a clear quantity (12 windows). The decider: a one-off job for this customer, priced whole.
- Quote item product or work effort **stays 3**.

### 2026-12-13: round 2026-12-13 Q5, acceptance, short, cold (Óptica Lumbral, Clínica Sauce; key in docs/keys/round-2026-12-13.md)
- (a) The 15 Mar and 25 Mar lines at €25, inside the validity, the supplier's rise not reaching them ✓; past 40 frames we may price differently ✓. Not said: that those lines are tied to the quote item (order_item.quote_item_id), and a verdict for the 2 Apr line (after the validity: not tied, our current price) ~.
- (b) The quote binds us, the issuer, to the price for that quantity within the validity ✓; the clinic is bound to nothing and may ask for anything ✓ cold (the 12-07b slip fixed; "order less or nothing" said loosely). Called it "a mini agreement": close, but an agreement binds both sides, a quote only its issuer (a firm offer).
- Acceptance **3 → 4**.

### 2026-12-15: round Q2, quote item product or work effort, short, cold (Lámparas Ocaso; key in docs/keys/round-2026-12-15.md)
- (a) Swapped: the catalogue installation a work effort, the one-off chandelier a product ✗; 8 × €35 as one line of €240 ✗. (b) The rule right (in our catalogue or not) and the contradiction noticed ✓. Taught: thing or action doesn't decide; could the next customer buy it off our list? Ungraded check (bulbs, an antique lamp's repair) ✓. Quote item **stays 3**.
