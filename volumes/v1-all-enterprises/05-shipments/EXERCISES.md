# Vol 1, Chapter 5 — Exercises

Do these after the chapter's last figure is implemented. Each exercise is small. Answers and
the gaps log go in `EXERCISES-log.md` (or the chapter's SQL files) and get reviewed; no
answers are provided up front. Process: `docs/practice.md`.

**Flow, per submodel (about 3 hours each):** exam (about 6 questions, one at a time, climbing
Bloom's levels) → reinforce each gap with a fresh question → practice scenario → doc entry.
The sections below are a menu of formats, not a list to complete. A submodel is done when
every row scores 3+ and its scenario holds up.

**Submodels:**
1. **Shipments, items and status** (Figs 5.1–5.2). ~3 h
2. **Shipments and orders** (Fig 5.3). ~3 h
3. **Packages and receipts** (Fig 5.4). ~3 h
4. **Issuances and picklists** (Fig 5.5). ~3 h
5. **Shipping documents and route segments** (Figs 5.6–5.7). ~3 h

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
| **Submodel 1: shipments, items and status** (practice started 2026-12-15, after its overview) | | | | | |
| A shipment is its own thing, not a status or a date on the order: one truck for several orders, one order line over several trucks, movements with no order | 5.1 | `shipment` | 3 | retest: an order line over two trucks has two ship dates and one slot on the order; the real leaving date as the shipped status, not a delivery date on the shipment; no truck on the shipment (it comes through the leg and its run) | 2026-12-28 round Q3, short (Peonzas Giro, five days after): the shipment added, each cost and date once on it, the orders reaching it through the lines, 30, 20 and 20 ✓ (the 12-23 miss fixed); 70 and 70 a guess, the trip costs the whole ✓; what order 31's one ship date would say not answered, though asked ✗; the ship date written as an actual delivery date, a truck number on the shipment ~ (stays 3). 2026-12-23 round Q2 (Botas Sendero): cost written twice ✓, the missing shipment table not named ~ (2 → 3). |
| The type is a direction: a leaf under its group, its flags checked against the parties' INTERNAL_ORGANIZATION roles and against the group | 5.1 (points 2, 4) | `shipment_type`, view `shipment_end` | 3 | retest: an end that isn't ours is only the absence of the INTERNAL_ORGANIZATION role, no CUSTOMER or SUPPLIER role looked for (a party can be ours and a customer at once); a verdict said for each end, ours too, and the right type; the flags-agree-with-group check untested | 2026-12-29 round Q3, short (Abrigos Escarcha, a day after): TRANSFER ✓; the two flags against the parties' roles on the ship date, INTERNAL_ORGANIZATION named, Nevasca ours on 20 January ✓; for the end that isn't ours it still looks for a CUSTOMER or SUPPLIER role ✗ (again); no verdict on our own end, and the change never called wrong in so many words ✗ (third time) (stays 3). 2026-12-28 round Q4, short (Escobas Retama, five days after): the role is dated and read on the ship date, so buying the shop later changes nothing ✓; CUSTOMER_SHIPMENT ✓; the check reads the CUSTOMER role instead of INTERNAL_ORGANIZATION ✗ (said right on 12-23); no verdict on our own end, though asked end by end ✗ (again) (stays 3). |
| Each end a party and a postal address, no role and no facility; the addresses optional until past SCHEDULED | 5.1 (point 1) | `shipment` (its ends) | 3 | retest: the from- and to-party written on the shipment, beside the addresses; a facility we don't know left blank on the leg, never a party in its place | 2026-12-29 round Q3, short (Abrigos Escarcha, a day after): facility 12 on the leg's from-facility ✓ (missed three times, now right); both addresses and the planned ship date ✓; no from- or to-party on the shipment ✗ (written on 12-28); the to-facility filled with Tiendas Nevasca, a party ✗ (stays 3). 2026-12-28 round Q4, short (Escobas Retama, five days after): both ends whole, party plus postal address, with the planned ship date ✓; facility 3 not placed, though asked to place every fact ✗ (third time) (stays 3). |
| Plan beside the facts: estimates on the header, one dated milestone per status | 5.2 (points 6, 9) | `shipment` (its dates), `shipment_status` | 3 | retest: the two verdicts said outright, with the days (left a day early, arrived a day late); more shipped than ordered shows something is off, not whether the same goods were recorded twice or extra ones went out | 2026-12-29 round Q4, short (Bufandas Merino, five days after): both estimates on the shipment, both statuses dated when it really happened ✓ (the 12-24 miss fixed); the estimates compared with the statuses ✓, but "we can judge if" it left early or arrived late, no verdict given ✗ (third time); 50 allocated against 25 ordered ✓ (the number, missed twice); read as proof of a mistake, when 25 extra could really have gone out ~ (stays 3). 2026-12-24 round Q1, short (Faroles Candil, two days after): both estimates on the shipment ✓; arrived on time, the arrived status against the estimate ✓; the second try as a leg, not a second plan ✓; the departed status dated 4 Jan, the plan, when it left on the 5th (the same answer's leg says 5) ✗; "did it leave late" not answered ✗ (again); a second shipment reads as shipped twice, the data can't tell it's the same goods ✓, 40 of 20 not said ~ (stays 3). |
| The shipment line: a good or a contents description, maybe answering another line, the allowed pairs stored as rules | 5.2 (points 5, 10) | `shipment_item`, `shipment_response_rule` | 4 | — | 2026-12-29 round Q2, short (Castañuelas Ébano, a day after): PURCHASE_SHIPMENT, the 8 answering 99/1, the 20 and the tin of polish answering nothing, the tin as a description with no good ✓; a data-quality query against the rule table of valid pairs, named ✓ (missed twice); the pair as recorded, purchase shipment answering purchase shipment, not valid, and the valid one, purchase shipment answering purchase return, 103 against 99 ✓ (misread 12-28) (3 → 4). 2026-12-28 round Q5, short (Cojines Pluma, five days after): CUSTOMER_SHIPMENT ✓, the replacement answering 83/1, the 10 extra and the curtain answering nothing, the curtain as a description ✓ (all the 12-23 misses in the rows fixed); the check compares shipment types, not goods, though the goods matched ✓; what catches it not named ✗ (again); the pair given as purchase shipment against customer return, when 90 is a customer shipment ✗ (stays 3). |
| **Submodel 2: shipments and orders** (practice started 2026-12-15, after its overview) | | | | | |
| Order line and shipment line meet as a pair with its own quantity (many to many) | 5.3 (point 11) | `order_shipment` | 4 | — | 2026-12-15 round Q6, short (Guitarras Albéniz, cold, first graded): all three pairs with their own quantities, 810/1 from both trucks (30 and 20) and truck 72's line split over two orders (20 and 20) ✓ (the walk-through's missing quantity fixed) (0 → 4). |
| Derived, not stored: shipped in full is a sum, a shipment's orders come through its lines; a cached total needs its check | 5.3 | `order_shipment` (read) | 4 | — | 2026-12-23 round Q4 and Q6, short (Violines Cremona, Mochilas Cumbrera, cold): the order_shipment rows of the right line, 25 + 20 = 45 against 60, order 51's 15 left out ✓ (the 12-15 miss fixed); a stored total is a copy to update on every change, allowed when the query is expensive and run often ✓; the verdict (not in full) left to the reader ~; the check against the sum not said ~ (3 → 4). 2026-12-15 round Q6 (Guitarras Albéniz): the sum given for the wrong line (0 → 3). |
| The checks on a pair: same good, same destination, no overdraw of the shipment line, the right kind of order | 5.3 (points 12, 15) | `order_shipment` (checks) | 3 | retest: add up each shipment line's ties against what it carries, beside the order line's (two sums, two limits); no foreign key can sum over rows | 2026-12-28 round Q6, short (Percheros Fresno, cold, five days after): a purchase shipment tied to a sales line judged wrong by its direction ✓, the drop shipment right ✓, a foreign key only checks that the row exists and a data-quality query catches the direction ✓; 20 + 15 = 35 out of a line of 30 passed as fine ✗, only the order side checked, so the sum over rows not said ✗ (stays 3). 2026-12-23 round Q4, short (Violines Cremona, cold): wrong address ✓, wrong good ✓; a foreign key only checks that the row exists ✓; a purchase shipment tied to a sales line judged right ✗; what does catch them not named (not asked) ~ (stays 3). 2026-12-15 round Q6 (Guitarras Albéniz): the overdraw read against the truck and caught by a query ✓, the sum over rows not said (0 → 3). |
| Shipped features beside the ordered ones, compared through the pair | 5.3 (points 14, 16) | `shipment_item_feature` | 4 | — | 2026-12-22 round Q2, short (Cunas Nido, cold, retest): two shipment lines (18, 12), one feature row each, no quantity on the feature ✓; two order_shipment rows from order line 1, 12 and 18 ✓ (both 12-21 misses fixed); the bridge order line → pair → shipment line → its features ✓; the ordered colour read loosely as "the order's features", not the feature line under line 1 ~ (2 → 4). 2026-12-21 round Q2, short (Mantas Urdimbre, cold): colours as shipment_item_feature rows ✓; one line of 20 with a quantity on each feature ✗; no order_shipment rows ✗; what the pair joins not said ✗ (stays 2). |
| **Submodel 3: packages and receipts** (practice started 2026-12-18, after its overview) | | | | | |
| What was packed: one row per shipment line per box, with its quantity; the package's shipment comes from its contents | 5.4 (point 17) | `shipment_package`, `packaging_content`, view `shipment_package_shipment` | 4 | — | 2026-12-21 round Q3, short (Vajillas Loza, cold): four content rows, box × line with quantity ✓; pointing at the shipment loses which good ✓; the good copied onto the content row ~ (0 → 4). |
| What was counted: one good out of one box, accepted into a stock or rejected for a reason; a box nobody opened has no receipt; receiver and inspector sign | 5.4 (points 22, 25) | `shipment_receipt`, `rejection_reason`, `shipment_receipt_role`, `shipment_receipt_role_type` | 4 | — | 2026-12-29 round Q5, short (Dedales Costura, cold, five days after): two receipts on box 22, 48 and 2 with a reason, then 30, each with its hour ✓ (the 12-24 miss fixed), nothing for box 23 ✓; 100 wrong, 80 received and box 23 still to open ✓; the split into 78 and 2 is in the rows, not repeated in (b), which didn't ask for it; the day written as the 12th, not the 11th ~ (3 → 4, first graded 3, the user's challenge upheld). 2026-12-24 round Q3, short (Telares Urdaibi, a day after): one receipt on box 14, the good named, 105 into item 33, 15 refused with a reason ✓; Nuria RECEIVER and Pablo INSPECTOR as role rows on the receipt ✓ (missed 12-21 and 12-23, now fixed); the day written, 9:15 dropped though every fact needed a place ~ (2 → 3). 2026-12-23 round Q6 (Mochilas Cumbrera, cold): receipt right, no roles, good or time ✗ (3 → 2). |
| The receipt settles one order line; what is still owed is ordered less accepted, derived; a received quantity on the line loses the history | 5.4 (point 23) | `shipment_receipt` (its order line) | 4 | — | 2026-12-24 round Q3 and Q2, short (Telares Urdaibi, Zuecos Brea, a day after): the receipt settles 60/1 ✓ (left blank 12-23), and stays blank on a return, written only for goods we bought ✓; 200 - 105 = 95, the refused not subtracted ✓; the stored number checked against the accepted of the linked receipts, 120 flagged ✓; the right value (105) not said, the order's total "grouped by product" instead of the line's own quantity ~ (3 → 4). 2026-12-23 round Q6 (Mochilas Cumbrera): 220 ✓, order line blank ✗ (stays 3). |
| The checks on a receipt: its good in the box, no more counted than packed, the order line tied to the box's line, only where goods reach us | 5.4 (points 22–24) | `shipment_receipt` (checks) | 4 | for maintenance: the receipt points at the box and names its good itself, not at the packing row; a transfer can be received too (the test is that the shipment ends at one of ours) | 2026-12-28 round Q1, short (Abanicos Brisuela, four days after): CUSTOMER_RETURN, its line answering 58/1, a new box and its packing row, the receipt apart, no order line ✓ (all the 12-24 misses fixed); the old box caught by its shipment, with quantities that matched ✓ (missed twice); 7 counted against 6 packed ✓; the receipt hung on the packing row, not the box ~; transfers left out of what can be received ~ (2 → 4). 2026-12-24 round Q2 (Zuecos Brea): PURCHASE_RETURN, no response link, old box caught by its quantity ✗ (stays 2). |
| **Submodel 4: issuances and picklists** (practice started 2026-12-18, after its overview) | | | | | |
| The sheet plans, the issuance takes: one issuance per stock drained, the sheet left as it was | 5.5 (point 33) | `picklist`, `picklist_item`, `item_issuance` | 4 | — | 2026-12-24 round Q4, short (Cucharas Boj, two days after): the sheet kept, the intention apart from the movement ✓; one issuance of the 61 left, on item 16, 52/1 and 8/1 ✓; the gap corrected on the stock, a variance of -9, reason missing ✓ (the 12-22 miss fixed); that the stored 70 was already wrong implied by the correction, not said outright ~; no dates on either row ~ (3 → 4). 2026-12-22 round Q4 (Aceitunas Morera, cold): the sheet kept ✓, what the gap tells and the recount not said ✗ (0 → 3). |
| An issuance needs a stock; its shipment line and its sheet line are optional; issuer and approver sign | 5.5 (points 29, 31) | `item_issuance`, `item_issuance_role`, `item_issuance_role_type` | 4 | — | 2026-12-23 round Q7, short (Cascos Halcón, cold): item 9, 10, no shipment line, no sheet line ✓; what every row needs is the stock and the quantity ✓, no good copied on (both 12-21 misses fixed); the time left off ~; an issuance header invented over the row ~ (3 → 4). 2026-12-21 round Q6 (Bombillas Chispa): ISSUER and APPROVER ✓, the good named instead of the stock ✗ (0 → 3). |
| On hand is received less issued plus counted; the stored total is checked against its movements, the opening count included | 5.5 (point 32) | `item_issuance`, `shipment_receipt`, Ch 3's `inventory_item` and `inventory_item_variance` | 3 | retest: the date of the opening count, the day the system started, and the stock on a past date with that row in; the check comparing the stored total with the movements | 2026-12-29 round Q6, short (Sellos Lacre, cold, five days after): 60 - 45 = 15, the refused left out ✓; a variance row of 125 on item 28 as the initial inventory ✓; the row has no date ✗ (again); 20 October answered without the row, -45, not 125 - 45 = 80 ✗; the row is needed, a shelf can't hold less than nothing ✓; the check's 15 against 140 not said ~ (stays 3). 2026-12-24 round Q4, short (Cucharas Boj, a day after): 90 - 35 = 55, the issued taken off though the truck hasn't left, the sheet's 20 and the refused left out ✓ (the 12-23 miss fixed); an opening count of 85 on item 17 as a variance row ✓ (not answered 12-23); the row has no date ✗, so nothing places it on 1 June (stays 3). 2026-12-23 round Q7 (Cascos Halcón, cold): the check named ✓; the 40 issued added, 110 for 30 ✗; the fixing row not written ✗ (stays 3). |
| Leaving a stock is an issuance, reaching one a receipt, a transfer both; the checks: same good, no more than the line, stock at the ship-from address | 5.5 (point 30) | `item_issuance` (checks) | 4 | — | 2026-12-22 round b Q2, short (Yogures Cabaña, same day, scored as cold, the user's call): one issuance of 60 from item 40 on line 12/1, one receipt on box 7 into item 41, 57 accepted, 3 rejected with a reason ✓ (both misses of the morning fixed); each place must track its own stock, or nobody updates it ✓; the two totals asked for (140 and 87) not given ~; the packing row named the good, not line 12/1 (not asked) ~ (1 → 4). 2026-12-22 round Q4, short (Aceitunas Morera, cold, first graded): one issuance of 94 tied to shipment line 33/1 and sheet line 5/1 ✓; it drains Sevilla's item 21, not Jaén's 20 ✗; no receipt into Sevilla ✗ (0 → 1). |
| **Submodel 5: shipping documents and route segments** (practice started 2026-12-21, after its overview) | | | | | |
| A paper names exactly one thing: shipment, line or box; its kind is a leaf row of the type tree, and only SHIPPING DOCUMENT gets a table | 5.6 (points 34, 35) | `document`, `document_type`, `shipping_document` | 4 | for maintenance: the type written on each paper (EXPORT_DOCUMENTATION, PACKAGING_SLIP, a contract type outside the group); a box reaches its shipment through its contents, not by a link of its own | 2026-12-29 round Q1, short (Tapices Lana, a day after): three documents, two shipping_document rows sharing their keys, the export paper on shipment 64, the slip on box 12 only, no row for the rental contract ✓ (the two tables, missed four times, now right); the second link a copy that disagrees when the box's shipment changes, caught by a query that wants a single link ✓; the papers named but their types not written ~ (2 → 4). 2026-12-28 round Q2, short (Botijos Rambla, four days after): the bill on shipment 45, the hazardous paper on line 45/2 only, the manual on nothing ✓; a packing slip that names nothing is wrong ✓ (the 12-24 miss fixed); the links written on the document itself, and a second list, "package documents", with a row for all three papers, the manual too ✗ (fourth time); "as well" read as "instead", so the copy that can disagree not said ~ (stays 2). |
| A shipment travels in numbered legs that chain, facility to facility; each leg has its own carrier, method, vehicle and times | 5.7 (points 38, 39) | `shipment_route_segment` | 3 | retest: the carrier as a party in the CARRIER role; the leg number restarts in each shipment (a shipment's only leg is 1) | 2026-12-28 round Q7, short (Regaderas Cinc, cold, four days after): three legs, one per shipment, chained 2 → 5 → 9, with a fitting method and the actual times ✓ (both 12-24 misses fixed); the carrier written as a bare party ~ (again); 402's only leg numbered 2 ✗ (stays 3). 2026-12-24 round Q5, short (Trineos Nival, two days after): the legs chain 1 → 4 → 7, a carrier and a fitting method on each ✓, the truck through the run ✓ (both 12-22 misses fixed); one carrier column can't hold 301's two carriers ✓; one leg shared by 301 and 302 through a link table, not a leg each ✗; the CARRIER role not named ~ (again); actual times left out, only the planned were excused ~ (stays 3). 2026-12-22 round b Q4 (Hamacas Bahía): legs chain, carriers ✓; ferry by ground ✗; van on the leg ~ (stays 3). |
| Plan beside actual on the leg; the status history is a record of its own, not a copy of the legs | 5.7 (point 42) | `shipment_route_segment`, `shipment_status` (read) | 3 | retest: a verdict on every leg, leaving and arriving, each against its own plan (four verdicts for two legs) | 2026-12-29 round Q7, short (Marionetas Hilo, cold, five days after): shipped 9:25 and delivered 18:20, with their hours ✓ (the 12-24 miss fixed); scheduled and cancelled as what only a status can tell ✓ (named at last); the shipment on time, its plan being a day with no hour ✓; only leg 1's leaving (25 late) and leg 2's arriving (20 late) judged, leg 1's arrival (10 early) and leg 2's leaving (40 late) skipped, though asked ✗ (stays 3). 2026-12-24 round Q6, short (Campanas Bronce, two days after): leg 1 late, leg 2 early, the shipment on time, each against its own plan ✓; both statuses with the day only, though the times were asked for ✗, so 8:40 as the shipped time stays unproven; the statuses hold what we can't see when someone else moves the goods ✓ (why they're separate, missed 12-22, now said), but both cases given are that one, scheduled and cancelled not named ~ (stays 3). 2026-12-22 round b Q4 (Hamacas Bahía): times on both legs ✓; shipped written at leg 2's start ✗ (2 → 3). |
| The carrier is a role on a party and offers only some methods; the leg's pair is checked against the list | 5.7 (point 40) | `carrier_shipment_method`, `shipment_method_type` | 4 | — | 2026-12-22 round b Q7, short (Sartenes Forja, same day, scored as cold, the user's call; first graded): Rutas Ebro as a CARRIER party role, two method rows (truck, rail) on that role ✓; a data-quality query, the leg's method not among the carrier's ✓; both causes with their fixes, add the method to the list or correct the leg ✓; the pair table called a "subtype table" ~; what a carrier lookup loses not asked (0 → 4). |
| Mileage and fuel belong to the truck's trip: count each trip once; the vehicle is an asset of ours, blank when the carrier's | 5.7 (points 37, 41) | `vehicle_run`, `shipment_route_segment` (its run), `fixed_asset`, `fixed_asset_type` | 3 | retest: the run's own start time; deleting a leg erases that shipment's journey | 2026-12-28 round Q7, short (Regaderas Cinc, cold, four days after): one run with its truck, miles and gallons, both road legs pointing at it ✓; 60 wrong, one shared run, 30 ✓; the train's blank doesn't apply, the run is for our own vehicles ✓ (D40 fixed); no start on the run ✗ (third time) (stays 3). 2026-12-24 round Q5, short (Trineos Nival, two days after): one run with its miles and gallons, once, both shipments reaching it, none on the train's leg ✓ (who rode on which run, missed 12-22, now written); no truck and no start on the run ✗ (again); the train's blank right because it isn't ours ✓, then explained as numbers we can't know ~ (D40 again) (stays 3). 2026-12-22 round b Q5 (Cestas Mimbre): two runs, totals ✓; riders not written ✗; truck and start left off ~ (2 → 3). |

### Open threads
-

## 0. To ponder (collected while reading)
Questions and ideas raised while the chapter was being built, tagged with their figure.
At most 5 per submodel. Answer in a sentence or three under each item. Group them under
`### Submodel N: name` headings, numbered as in STATUS.md, so `npm run check` can count them.

### Submodel 1: shipments, items and status
1. **[5.1]** SHIPMENT points at PARTY for its sender and receiver, where Ch 4's SALES ORDER
   pointed at PARTY ROLE ("ACME as placing customer"). What would a role add on a shipment,
   and what tells you which side is ours without one?
2. **[5.1]** A customer shipment and a purchase return both leave one of our organizations
   for an outside party. If the direction is the same, what in the data tells them apart, and
   why keep them as two types?
3. **[5.2]** The estimated ship and arrival dates sit on SHIPMENT; when it really shipped and
   arrived sits in SHIPMENT STATUS. Why not an `actual_ship_date` column beside the estimate?
   What does the history answer that the column couldn't?
4. **[5.2]** SHIPMENT STATUS is identified by its shipment and its status type, where Ch 4's
   ORDER STATUS has an id of its own. What can a shipment's history not record because of
   that, and would you keep the book's identifier?
5. **[5.2]** Ch 4 let a status sit on the whole order or on one item. A shipment's status sits
   only on the shipment. When would a status per shipment item be missed, and what would you
   reach for instead?

### Submodel 2: shipments and orders
1. **[5.3]** ORDER SHIPMENT joins an order *item* to a shipment *item*, with a quantity. Why
   not a line from ORDER to SHIPMENT, or a foreign key from SHIPMENT ITEM to ORDER ITEM? Use
   9000's pen line and order 100's pencil line to show what each would lose.
2. **[5.3]** Table 5.5's 9200 carries 1,500 pencils that no line of Table 5.6 claims. Is that
   an error? Name two kinds of shipment line that rightly fill no order line, and say how the
   data tells them apart from a mistake.
3. **[5.3]** Blue pens were ordered and black ones shipped. The book records the shipped
   features on the shipment line, not on ORDER SHIPMENT. What can each place say that the
   other can't, when one shipment line fills two orders?
4. **[5.3]** A drop shipment fills two order lines at once. Which ones, whose are they, and
   why can't a customer shipment do the same?

### Submodel 3: packages and receipts
1. **[5.4]** SHIPMENT PACKAGE has no line to SHIPMENT. How do you find a package's shipment,
   and what stops one box from holding two shipments' goods? Would you add the line?
2. **[5.4]** A receipt points straight at an ORDER ITEM, though ORDER SHIPMENT already ties
   the shipment line to its order lines. What does each path say, and what must hold between
   them?
3. **[5.4]** A receipt counts one good out of one package, not one shipment line. Using
   1146's pencils (two cartons) and 1149's package 53100 (three lines), say why.
4. **[5.4]** The receipt names the INVENTORY ITEM the goods were stored into. What does that
   buy over just adding to Ch 3's quantity on hand, and what does the quantity on hand
   become?
5. **[5.4]** Receipts are for incoming shipments. ACME signs for shipment 9000 at its door:
   where, if anywhere, does this model record that?

### Submodel 4: issuances and picklists
1. **[5.5]** 9000's 1,000 pens leave in two issuances, 800 and 200. Why not one issuance,
   and what would be lost if the shipment line pointed at one INVENTORY ITEM itself?
2. **[5.5]** Table 5.9 sets 9200's pencils, 1,000 in one box and 500 in another, beside
   issuances of 1,000 and 500. Which box did issuance 13802 fill, according to the model?
   Would you add the line the stray "issued via" label hints at, and what would it cost?
3. **[5.5]** One shipment line, three quantities: picked, issued, packed. Say what each
   records and what a gap between any two of them means on the warehouse floor.
4. **[5.5]** PICKLIST has no line to SHIPMENT. How do you find the shipments a picklist
   served, and what does a picker gain from a sheet that isn't tied to one shipment?
5. **[5.5]** Ch 3 stored a quantity on hand and promised a check once receipts and
   issuances existed. Say the balance in words, why the stock 9000 drew on needs an opening
   count, and what the check finding item 19 means.

### Submodel 5: shipping documents and route segments
1. **[5.6]** A bill of lading covers the shipment, a packing slip one box, a
   hazardous-materials sheet one line. Why three optional lines rather than one to
   SHIPMENT, and what would one line lose?
2. **[5.6]** The eight kinds of shipping document are drawn as subtypes but become rows of
   DOCUMENT TYPE, while SHIPPING DOCUMENT gets a table of its own. What decides which way a
   subtype goes?
3. **[5.7]** Why a table of route segments rather than a carrier, a method and a vehicle on
   SHIPMENT? Use 9000's two trucks to show what the columns would lose.
4. **[5.7]** Truck #1 carries 9000 and 9002 on one run, and Table 5.11 repeats the run's
   mileage and fuel on both. What goes wrong when you total fuel per truck, and what would
   you add to fix it?
5. **[5.7]** CARRIER SHIPMENT METHOD lists what each carrier offers. What does it let you
   check about a segment, and why does the segment still name its method itself?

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
