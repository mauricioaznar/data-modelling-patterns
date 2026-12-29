# Vol 1, Chapter 5 — Exercises log

History behind the tracker in `EXERCISES.md`: answers to section 0 items and the dated gaps
log. Append new entries; read only when a row's evidence is needed.

## Section 0 answers

## Gaps log
Misunderstandings and reinforce attempts, oldest first.

### 2026-12-15: round Q5, the type is a direction, short, cold (Sombreros Tejeda; key in docs/keys/round-2026-12-15.md)
- (a) TRANSFER, DROP_SHIPMENT, CUSTOMER_RETURN ✓; the drop ship explained by facilities, not parties ~. (b) The type's flags against the shipment's parties ✓; the INTERNAL_ORGANIZATION role not named ✗, both ends called not internal ✗ (the workshop is). **0 → 3**.

### 2026-12-15: round Q6, the pair, derived, the checks, short, cold (Guitarras Albéniz; key in docs/keys/round-2026-12-15.md)
- (a) All three pairs with their quantities ✓; the rule for shipped in full ✓, proved on 811 instead of 810 ✗. (b) Overdraw against the truck ✓, a foreign key only checks the pointer ✓, the sum over rows not said ~. Pair **0 → 4**, derived **0 → 3**, checks **0 → 3**.

### 2026-12-15: round Q7, shipped features, short, cold (Alfombras Nilo; key in docs/keys/round-2026-12-15.md)
- (a) Green as a feature line ✓; beige as a second shipment line ✗. (b) order_shipment as the link ✓, drawn feature to feature ✗. Taught: a feature can be ordered, not loaded. Ungraded check (red with fringe, shipped without) ✓, the pair after a nudge. **0 → 2**.

### 2026-12-21: round Q2, shipped features, short, cold (Mantas Urdimbre; key in docs/keys/round-2026-12-21.md)
- (a) The colours as shipment_item_feature rows beside the line ✓ (the 12-15 "second line for" gone); one shipment line of 20 with a quantity put on each feature row ✗ (shipment_item_feature has no quantity: two colours in different amounts are two lines); the order_shipment rows not written ✗. (b) A pair from the feature line misleads, the truth is on the shipped features ~; what the pair joins (product line to product line) not said ✗. **Stays 2**.

### 2026-12-21: round Q3, what was packed, short, cold (Vajillas Loza; key in docs/keys/round-2026-12-21.md)
- (a) Two packages, four content rows, each box × shipment line with its quantity ✓ (the walk-through's one row per box gone); the good copied onto each content row ~ (it comes from the shipment line; a copy can disagree). (b) Pointing at the shipment loses which good each row is ✓, the link belongs on the line ✓. **0 → 4**.

### 2026-12-21: round Q4, what was counted, short, cold (Quesos Aldea; key in docs/keys/round-2026-12-21.md)
- (a) One receipt on box 1: 28 accepted into item 7, 2 rejected with a reason ✓; the good on the receipt not given ~ (a box can hold several goods), nor its date and time ~; the roles missing: Marta RECEIVER, Jorge INSPECTOR ✗. (b) Nothing for the unopened box ✓; packed is the promise, the receipt what we found ✓. **0 → 3**.

### 2026-12-21: round Q5, the receipt settles one order line, short, cold (Tintes Añil; key in docs/keys/round-2026-12-21.md)
- (a) 100 − 50 − 40, the sum of accepted over the receipts linked to 600/1 ✓; the result (10) and the rejected still owed not said out loud ~. (b) Read as the column replacing the receipts: history lost ✓ under that reading; with the receipts kept (as worded), the cost is a second copy to keep in step on every receipt, correction and deletion, or it drifts ✗ not given. **0 → 3**.

### 2026-12-21: round Q6, an issuance needs a stock, short, cold (Bombillas Chispa; key in docs/keys/round-2026-12-21.md)
- (a) Two issuances on item 31, the first with shipment line 88/1 and sheet line 14/2, the second with neither ✓; Nuria APPROVER, Iván ISSUER on both ✓; the good copied onto each issuance ~ (it comes through the inventory item; the same copy as Q3), no times ~. (b) The office one isn't shipped, our own use ✓; what both still need named as the good ✗ (the stock, inventory item 31, which (a) had). **0 → 3**.

### 2026-12-21: round Q7, on hand from its movements, short, cold (Ladrillos Barro; key in docs/keys/round-2026-12-21.md)
- (a) 2,000 opening count as a variance + 1,500 + 800 accepted (the 100 rejected left out) − 1,200 − 900 − 30 = 2,170 ✓; the −30's table (variance) not named ~. (b) "Nothing catches it, only a human count" ✗: the stored quantity on hand (2,170) checked against the sum of movements (170) flags it. Shared blame: the question never mentioned the stored total. **0 → 3**.

### 2026-12-22: round b Q1, the checks on a receipt, short, same day, scored as cold (Relojería Péndulo; key in docs/keys/round-2026-12-22b.md)
Box and receipt right (own box, item 12, 2 and 1, reason, no order line). The return's shipment, its line answering 61/1 and the packing row not written, though (b) argued from the box's inferred shipment: with no packing row, nothing can be inferred. Direction explained unprompted. What catches it left out. 1 → 2.

### 2026-12-22: round b Q2, a transfer is both, short, same day, scored as cold (Yogures Cabaña; key in docs/keys/round-2026-12-22b.md)
Issuance from item 40 and receipt into item 41 both right, the 3 burst rejected. Stock is per place, said unprompted. Left out: the two totals (140, 87). Slip outside the question: the packing row named the good instead of shipment line 12/1, the same slip as Vajillas Loza (2026-12-21). 1 → 4.

### 2026-12-22: round b Q3, a paper names one thing, short, same day, scored as cold (Jarrones Celadón; key in docs/keys/round-2026-12-22b.md)
Each paper at its own level, the joins to reach each one, and the copy that can disagree: all right, all three missed or partly missed in the morning. Left: written as one table again, not document plus shipping_document sharing a key. 1 → 3.

### 2026-12-22: round b Q4, legs and plan beside actual, short, same day, scored as cold (Hamacas Bahía; key in docs/keys/round-2026-12-22b.md)
Opened with a run-through of the mantra. Legs, times and carriers right; the late leg told apart from the shipment on time. Slips: the ferry leg typed ground; the shipped status dated 11:00 instead of 7:30; the van on the leg though the mantra says a truck trip is a run; the statuses kept as "a separate fact" without the why. Plan beside actual 2 → 3, legs stay 3.

### 2026-12-22: round b Q5, the truck's trip, short, same day, scored as cold (Cestas Mimbre; key in docs/keys/round-2026-12-22b.md)
Two runs and both totals right. The five legs never written, so the link from shipment to run was said in (b) but not shown; the runs don't name truck 5 or their start. 205's blank read as unknown ("a truck we don't know"), the D40 mix-up again, though the verdict was right. 2 → 3.

### 2026-12-22: round b Q6, a shipment is its own thing, and its two ends, short, same day, scored as cold (Tambores Zarza; key in docs/keys/round-2026-12-22b.md)
Of the three trucks, only the split order was explained. Parties required and the delivery place optional until shipped: right, but called a facility, the postal address and facility mix-up. The ends and facility 2 left unanswered. Both 0 → 2.

### 2026-12-22: round b Q7, the carrier and its methods, short, same day, scored as cold (Sartenes Forja; key in docs/keys/round-2026-12-22b.md)
Role, the two method rows, the query and both causes with their fixes, all right. The pair table was called a subtype table, a loose term. 0 → 4.

### 2026-12-23: round Q1, the shipment line, short, cold (Acuarios Coral; key in docs/keys/round-2026-12-23.md)
Good or description right, and why a catch-all product is a trap explained unprompted. The type rule reasoned out (a return answers a customer delivery), but not as a stored rule with a query. Slips: the pump's line answers the aquarium's return; shipment 70, going out to the hotel, typed CUSTOMER_RETURN, which their own rule in (b) would reject; both lines numbered 1. The question never said how the pump reached us. 0 → 3.

### 2026-12-23: round Q2, a shipment is its own thing, short, a day after (Botas Sendero; key in docs/keys/round-2026-12-23.md)
Both trucks explained, the two missed on 2026-12-22, and the $90 on one order rejected for the right reason (the other looks free, someone has to remember). Left: asked where the $90 belongs, the answer was "both orders", not the shipment. Partly the question's fault: it said there was no shipment table and never asked what to add. 2 → 3.

### 2026-12-23: round Q3, the two ends and the type, short (Cometas Alisio; key in docs/keys/round-2026-12-23.md)
The shipment row right: parties, postal address, blank until past SCHEDULED, the query that flags it. Facility 2 left out, the second round running. (b) names the query and the roles against the flags, but never says which end fails. Ends 2 → 3, type stays 3.

### 2026-12-23: round Q4, derived and the checks on a pair, short, cold (Violines Cremona; key in docs/keys/round-2026-12-23.md)
The sum right, on the right line, with order 51's share left out. Address and good caught, and the foreign key's limit said. The purchase shipment was read on its own (goods coming in, fine) and not against the line it was tied to, a sale. "Delivered" used for shipped. Both stay 3; the first is settled with Q6, which tests its caching half.

### 2026-12-23: round Q5, the checks on a receipt, short, a day after (Tablas Marea; key in docs/keys/round-2026-12-23.md)
The return is its own shipment at last, third time asked. Left: the receipt's facts written on the packaging content row, so nothing says what was packed (the 4 against 3 check then has nothing to compare with); the return line answers nothing; the receipt on July's box explained by contents, though those agree, and not by where the box's shipment ended (said unprompted the day before). "The count" in (b) was vague and had to be cleared up. Stays 2.

### 2026-12-23: round Q6, what was counted and what is still owed, short, cold (Mochilas Cumbrera; key in docs/keys/round-2026-12-23.md)
Quantities, stock and reason right; roles, good and time missing again. The order line was left blank as on a return, though these zips were ordered, so 220 can't be worked out from the rows as written. The cost of the copy and when to allow it both right, which settles Q4's derived row. Counted 3 → 2, owed stays 3, derived 3 → 4.

### 2026-12-23: round Q7, an issuance needs a stock, and on hand, short, cold (Cascos Halcón; key in docs/keys/round-2026-12-23.md)
The issuance right: the stock, not the good, and both links blank. A header over it (issuance, then issuance item) isn't in the model. The check's formula right, then not followed: 80 + 40 - 10 = 110, the 40 read as issued but still on the shelf (that's a picklist line, not an issuance). The fixing row left out. Issuance 3 → 4, on hand stays 3.

### 2026-12-24: round Q1, plan beside the facts, short, two days after (Faroles Candil; key in docs/keys/round-2026-12-24.md)
- (a) Estimates 4 and 8 Jan on the shipment ✓; on time on arrival, status against estimate ✓; two legs with a run each, unasked, the right home for the second try ✓. Departed status dated 4 Jan, not 5 ✗; the leaving verdict not given ✗; the 8 Jan status written "departed", read as a slip for arrived; leg 2 written as leaving on the 8th, not the 7th, both legs numbered 1 ~; the order line on the shipment line instead of an order_shipment pair ~ (not asked). (b) Looks shipped twice, the data can't tell ✓; the number (40 of 20) not said ~. **Stays 3**.

### 2026-12-24: round Q2, the checks on a receipt, short, a day after (Zuecos Brea; key in docs/keys/round-2026-12-24.md)
- (a) Return shipment and line of 5 ✓, PURCHASE_RETURN for CUSTOMER_RETURN ✗, no link to 48/1 ✗. Receipt: 3 accepted into 27, 2 rejected with a reason, order line blank ✓; time left off ~ (not told to the user until Q3 is graded). First version had package, packing row and receipt apart ✓, on box 9; told that the returning box had no number and to pick one, the user removed box and packing: "a receipt can exist without a box" ✗ (the package is mandatory). Not counted: box 9 in (a), since the question never said the returning box had no number.
- (b) "Count" was ambiguous, explained before the final answer. Box 9 wrong ✓, but caught by accepted + rejected ≠ the box's 12 ✗. The order line wrong, written only for goods we bought ✓; what a check compares not said ~: this half counts for the row graded in Q3. **Stays 2**.

### 2026-12-24: round Q3, what was counted and what is still owed, short, a day after (Telares Urdaibi; key in docs/keys/round-2026-12-24.md)
- (a) The receipt whole, with its good, stock, reason and order line 60/1 ✓; RECEIVER and INSPECTOR rows ✓; 9:15 left off ~. **What was counted 2 → 3**.
- (b) 95 ✓, "the 15 do not count" read with the sum: they don't count as received, so they're still owed ✓; the stored 120 flagged by comparing it with the accepted sum ✓; "grouped by product" ~. **Still owed 3 → 4** (with Q2's blank order line).

### 2026-12-24: round Q4, the sheet plans, and on hand, short (Cucharas Boj; key in docs/keys/round-2026-12-24.md)
- (a) Sheet kept as the intention ✓; variance -9 on item 16, reason missing ✓; issuance on 16, 52/1, 8/1 ✓, its 61 in the text but not on the row ~; no dates ~. **The sheet plans 3 → 4**.
- (b) 55 ✓, the sheet's 20 left out ✓; variance +85 on item 17, initial count ✓ (written as 55 - 140 = 85, sign slip); no date ✗. **On hand stays 3**. Dates are the round's pattern so far: Q1's wrong day, Q2's and Q3's receipt time, Q4's three rows.

### 2026-12-24: round Q5, legs that chain, and the truck's trip, short, two days after (Trineos Nival; key in docs/keys/round-2026-12-24.md)
- (a) Two legs plus a legs-shipment link table (leg 1 to 301 and 302, leg 2 to 301) instead of three legs ✗: holds the facts, but shares the trip twice (link and run), and a leg number belongs to one shipment. Carrier, method, facilities, run ✓; CARRIER role not named ~; actual times dropped, read as excused ~. Run: miles and gallons ✓, fixed asset 6 and the 8:00 start missing ✗.
- (b) One carrier column loses 301's second carrier ✓. The train isn't ours ✓, but "we cannot know the mileage" is unknown, not doesn't apply ~. **Both stay 3**.
- Discussion: the user objected that legs 301/1 and 302/1 repeat carrier, method, places and times. Right, and the link table is a legitimate design when shipments always travel as one block; the leg per shipment stays because places and times can differ on one truck. Kept as is for now (the user's call).

### 2026-12-24: round Q6, plan beside actual on the leg, and the status history, short, two days after (Campanas Bronce; key in docs/keys/round-2026-12-24.md)
- (a) Three verdicts right, each against its own plan ✓; leg 1's late start (40 min) not said ~; statuses dated 3 Feb with no time ✗; leg 2's planned arrival written 11:30 for 17:00, a slip.
- (b) A customer return or a drop shipment ("dropoff"), where someone else moves the goods and we don't know the legs ✓: one situation, twice. Scheduled and cancelled not given ~. **Stays 3**.

### 2026-12-24: round Q7, a paper names exactly one thing, short, two days after (Acordeones Fuelle; key in docs/keys/round-2026-12-24.md)
- (a) Levels right: shipment 34, box 6 alone ✓; "tax" for TAX_AND_TARIFF_DOCUMENT ~; one shipment-documents table holding the insurance policy "on nothing" ✗.
- (b) SHIPPING_DOCUMENT is the group, the type must be a leaf, a query checks it ✓. The policy isn't incomplete ✓, but the reason given, "one thing or nothing", would let a shipping paper cover nothing ✗. **3 → 2**.

## Warm walk-through (ungraded, cards 17–18, 2026-12-14)
The user's call: a tracked questionnaire after the overview to speed comprehension. It
doesn't count for the tracker; every row still starts at 0.

- **W1 · 17, a shipment isn't an order (Understand).** Got: one order line can't split over
  several trucks. Partly: "can't track status" (an order line can carry a status; the real
  loss is that status, dates, cost and ends belong to the truck, so a truck shared by many
  order lines repeats them, free to disagree). Missed: one truck for several orders, and
  movements with no order (returns, transfers).
- **W2 · 17, the type is a direction (Apply, Understand).** Got: 9000 customer shipment,
  4800 drop ship (said "dropoff"), 3485 ours to ours (said "internal": the type is
  TRANSFER); the flags say an end must be one of ours, checked against the parties'
  INTERNAL_ORGANIZATION role. Missed: on the estimated ship date; why flags at all (the
  per-type facts live in the rows, so the check names no type code and a new type is just a
  row); the flags-agree-with-group check.
  Discussion: checks 1 and 2 first swapped (check 1 = facts obey the type rows; check 2 = the
  type rows agree with their group); fuzzy on why direction is stored twice (the groups are
  the book's drawing and cover only two of four directions, the flags are complete and
  machine-readable; storing a fact twice earns an agreement check). The user asked what the
  groups are for: mostly the drawing and roll-ups, the flags do the work. Type names now
  count (docs/practice.md). "Dropoff" said twice for DROP_SHIPMENT.
- **W3 · 17, the ends are party + postal address (Understand).** Got: the hat lives on the
  order (said "status" for roles), a copy could disagree; addresses required past a status,
  by a data-quality query. Partly: the facility "isn't always known" (true, but only argues
  for a nullable column). Missed: the facility is already known elsewhere (the route
  segment's ship-from, or the goods' inventory item location), so a header column is a
  third copy; an address isn't a facility; why optional (a SCHEDULED shipment exists before
  its docks are known).
- **W4 · 17, plan beside the facts (Apply, Understand).** Got: one day late leaving and
  arriving (sources implied, not named); overwriting the estimate loses "was it late?".
  Wrong: the second trip as "a different shipment" (same goods, same lines, same order
  shipments: it's a second route segment; SHIPPED is a milestone, the first time it left).
- **W5 · 17, the shipment line (Apply, Understand).** Got: c has neither good nor
  description; d is a wrong response pair. Partly: d framed through orders ("customer
  returns for sales orders"), when the rule is between shipment types, in
  shipment_response_rule (a customer return answers a customer shipment; 1146 is a purchase
  shipment). Missed: part 2 skipped (the good is optional because not everything shipped is
  a catalogue good; `not null` forces a fake MISC good).
- **W6 · 18, order line and shipment line meet as a pair (Understand, Apply).** Asked anew
  2026-12-14 (the first wording was lost): Acme's 7001/1 (100 pens) out as 60 on 9500 and
  40 on 9510, whose 70-pen line also fills 7002/1 (30). Got: the order-level link can't
  allocate; the line-level link is better but all-or-nothing; the junction lets one
  shipment line serve several orders; 7001/1 is shipped in full. Partly: "allocation" for
  what's missing (one column holds one shipment; no line; no quantity); "all items
  allocated" for the sum. Missed: the 70-pen line can't point at two order lines; the
  junction's own quantity (the point of the pattern); part 2's rows not written (7001/1–9500
  60, 7001/1–9510 40, 7002/1–9510 30); part 3's rule named (sum 60 + 40 = 100 against the
  line's quantity, derived, not stored).
- **W7 · 18, the four checks on a pair (Analyze, Understand).** Bad pairs on 9500's pen line
  (60): a staplers, b Denver ship-to vs Chicago, c 60 + 25, d a purchase line. Got: a same
  good, b ship-to vs destination, d purchase line on a customer shipment; FKs only check
  existence. Wrong: c read as "more than requested" (the order line); the rule is no
  overdraw of the shipment line (85 against the 60 it carries). Missed: d's either-way
  case (DROP_SHIPMENT takes both kinds); why not keys: each rule compares values reached
  through two parents (or a sum over rows), which needs a composite FK we rule out, and no
  FK can sum.
- **W8 · 18, shipped features beside ordered ones (Understand, Apply).** 7001/1 ordered
  blue; 9500 went out black, 9510 blue. Got: substitutions as the reason. Partly: the
  shipped ink "on the shipment item" (it's rows in shipment_item_feature, not a column).
  Wrong: the query through product association (Ch 3's product-to-product links; this is
  ordered vs shipped features). Missed: part 1's second reason (a shipment line serves
  several order lines, or none, so there's no one order line to read from); where blue
  lives (the Ch 4 feature line under 7001/1); the query (order_shipment sets the order
  line's feature lines beside the shipment line's features; differs = blue vs black, the
  "ordered against shipped" query in queries.sql).
  Discussion: the user asked how a feature gets substituted. Nothing in the model says so
  (Ch 3 has product substitutes and feature interactions only); Silverston records the
  difference (Table 5.7, mistake or accepted substitute in prose) but doesn't govern it.
- **W9 · 18, derived vs stored (Apply, Evaluate).** Got: order_shipment → order_item →
  order; a cached `quantity_shipped` gains a faster read and needs a data-quality query
  against the sum. Partly: the path starts mid-way (9510 → its shipment_items → ...), no
  answer given (7001 and 7002, distinct); "instead of making joins" (it's a sum over one
  table, no join). Missed: the cost (every insert, correction, delete or return must update
  it, or it drifts); a verdict with its condition (allow only if the sum is shown slow, the
  pairs stay the truth, the check compares); the pattern's name (cached balance beside its
  movements, Ch 5's quantity on hand).

## Warm walk-through (ungraded, cards 19–20, from 2026-12-17)
One question at a time, logged, no effect on the tracker. Warm, with aid (the user's call,
2026-12-18): each question opens with the tables it needs and a worked example on another case.

Six planned: W10–W12 on card 19, W13–W15 on card 20.

- **W10 · 19, boxes and counts (Apply).** Purchase shipment 1200 (300 staplers, 50 lamps) in
  two boxes, A 200 staplers, B 100 staplers and 50 lamps; William opens B, 5 lamps broken.
  Done warm 2026-12-18. Got: accepted and rejected quantities, 45 + 5 lamps in one receipt
  with a reason. Wrong: box B packed as one row of 150 (it takes one row per shipment line per
  box), pointed at the shipment, not its line; a receipt for box A, which nobody opened;
  the stock filled with a quantity. Missed: the order lines (900/1, 900/2) left blank.
  Discussion: asked what "stock" references (inventory_item, one good in one place; Claude's
  column label was loose).
- **W11 · 19, what is still owed (Apply, Understand).** Asked 2026-12-18. Purchase order 900,
  900/1 300 staplers, 900/2 50 lamps; receipts B 100/0 and 45/5 DAMAGED, A 180/20
  WRONG_PRODUCT, C (a later shipment) 10/0 staplers and 5/0 lamps. (1) What is owed on each
  line? (2) One quantity_received column on the order line instead: two questions it can no
  longer answer.
  Done warm 2026-12-18. Got: 10 and 0 owed, rejected staplers kept out of the sum; the column
  loses what was rejected, where it went and the history (how many deliveries, when). Nothing
  wrong. Not said: who signed; "received" doesn't say whether it means accepted.
  Discussion: receipts aren't deliveries (five receipts, two shipments, reached through the
  package's contents); the user saw unprompted that a receipt doesn't update the inventory
  item by itself (quantity on hand is a cached total beside its movements).
- **W12 · 19, three bad receipts (Analyze, Understand).** Asked 2026-12-18. Box D, purchase
  shipment 1220: 100 notebooks (line 1, for 910/1), 40 calculators (line 2, for 910/2). Box E,
  customer shipment 9600 to ACME: 60 pens. (1) What is wrong with each, judged alone: a
  notebooks from D, 910/1, 100 accepted, 10 rejected DAMAGED; b calculators from D, 910/1, 40
  accepted; c pens from E, no order line, 60 accepted. (2) In b every foreign key is valid;
  why do they let it through?
  Done warm 2026-12-18. Got: a (110 counted of 100 packed), b (the receipt's order line isn't
  the one the box's line fills), part 2 (a foreign key can't compare values). Wrong: c read as
  a return; 9600 is outgoing, and a receipt exists only where goods reach us. A return is its
  own incoming shipment, tied to the sale by the shipment response, its order line empty.
  Discussion: "provenance" used for existence; the term is referential integrity.
- **W13 · 20, the sheet and what was taken (Apply, Understand).** Asked 2026-12-18. Shipment
  9700 to ACME: line 1, 120 staplers; line 2, 30 lamps. Sheet P7: item 1, 80 staplers from the
  floor; item 2, 40 staplers from bin S-4; item 3, 30 lamps from the floor. Rosa finds 70
  staplers on the floor, so takes 70 there and 50 from the bin; 30 lamps as planned; and 2
  lamps for our own office, on no sheet. (1) Write the issuances. (2) Should she change the
  sheet to 70 and 50? Why?
  Done warm 2026-12-18. Got: 70, 50 and 30 as taken, one issuance per stock, the office lamps
  on no sheet line; the sheet stays as the plan. Wrong: the 2 office lamps put on ACME's line 2
  (no shipment line; 32 issued for a line of 30). Slip: 9000 (the example's shipment) for
  9700. Missed: which information is lost (ten staplers short on the floor, a reason to count).
- **W14 · 20, does the quantity on hand add up (Apply, Analyze, Understand).** Asked
  2026-12-18. Staplers, floor: opening count +50, receipts 100 and 180, issued 250 and 70,
  count -10 MISCOUNT, stored 0. Lamps, floor (started empty): receipts 45 and 5, issued 30 and
  2, stored 18. Staplers, bin S-4: opening count +90, issued 50, stored 90. (1) What should
  each be? (2) Which stored total is wrong, and the likeliest cause? (3) With nobody having
  recorded bin S-4's opening count, what does the sum give, and what does that say?
  Done warm 2026-12-18. Got all three parts: 0, 18, 40; bin S-4's stored 90 never had the
  issued 50 subtracted; without the opening count the sum is -50, which no shelf can hold.
  Added in feedback: the record is off, not the shelf (a movement in is missing); a missing
  opening count isn't always negative. The question's comma lists confused: one movement per row.
- **W15 · 20, the transfer and two bad issuances (Apply, Analyze).** Asked 2026-12-18.
  Transfer 9800, 10 lamps from ABC Corporation (18 on hand) to ABC Subsidiary (0 on hand), one
  box F; 9 arrive fine, 1 broken. (1) Which record is written at each end, with its
  quantities, and what is each stock's on hand afterwards? (2) What is wrong with each
  issuance: a 30 from stapler stock at ABC Corporation for 9700's lamp line; b 120 from
  stapler stock at ABC Subsidiary for 9700's stapler line, 9700 leaving ABC Corporation?
  Done warm 2026-12-18. Got: an issuance of 10 at one end, a receipt of 9 and 1 at the other,
  8 and 9 on hand (the old "us to us, so neither" slip gone); b, stock from the wrong
  warehouse. Wrong: a passed as fine bar the facility; it takes staplers for a lamp line, and
  the inventory item already says both the good and the place.

## Warm walk-through (ungraded, card 21, 2026-12-21)
Same rules as W10–W15: warm, with the tables and a worked example. Three questions, since the
points had already covered most of the card.

- **W16 · 21, legs and chaining (Understand).** Shipment 9700, three legs, legs 2 and 3 by a
  parcel service whose hub is unknown (both facilities blank); shipment 9800, leg 1 ends at ABC
  Corporation's warehouse, leg 2 starts at General Goods's. (1) Does each hand-over hold, break
  or can't you tell? (2) What do one carrier and one vehicle column on SHIPMENT lose?
  Got: 9800 breaks; the route is lost. Wrong: 9700 called fine, though two blanks can't be
  compared. Missed: who carried which stretch, which vehicle, which leg ran late.
- **W17 · 21, lateness and the status history (Understand).** Shipment 9900: leg 1 planned
  08:00–10:00, actual 08:00–11:30; leg 2 planned 12:00–15:00, actual 12:30–14:50; RECEIVED at
  14:20. (1) Which leg was late, and was the shipment? (2) "The status is a copy of the legs,
  overwrite it with 14:50": what's wrong, what instead?
  Got: leg 1 late by 1 h 30, leg 2 early by 10 minutes; don't overwrite, the status is a fact
  of its own (the "cached result" slip of point 42 gone); whether a status is a copy depends on
  the submodel. Missed: the shipment itself was on time; find out which record is wrong and fix
  that one. Slip: "snapshot" used for a copy that follows its source (that's a cache).
- **W18 · 21, carrier methods and the shared run (Understand).** 9910 and 9911 on Truck #25 at
  08:00 (75,000–75,040, 2 gallons each), 9912 on it at 13:00 (75,040–75,100, 3 gallons), 9913 by
  Truck with Air Goods Delivery Express, which offers Air and Ground. (1) Which leg fails the
  carrier check, and which two things could be wrong? (2) Miles and gallons for the truck?
  Wrong: 9913 not found; the shared run read as bad data (same mileage, same start) and the
  blank vehicle as an error, though it's the carrier's own; 7 gallons, the 08:00 trip counted
  twice (100 miles and 5 gallons). Partly the question's fault: "what could be wrong in the
  data" invited a hunt over the whole table. A retry (three shipments on one trip) was left
  unanswered: test this one first.

### 2026-12-28: round Q1, the checks on a receipt, short, four days after (Abanicos Brisuela; key in docs/keys/round-2026-12-28.md)
- (a) CUSTOMER_RETURN, its line of 6 in response to 58/1 ✓; a new box and its own packing row ✓; one receipt, 4 into item 31, 2 rejected with a reason, no order line ✓. The receipt points at the packing row instead of the box, its good left to that row ~ (the good is what we found, the packing row what was promised). The shop and us as the two ends not written ~.
- (b) Box 21 caught by the type of the shipment its contents lead to ✓ (transfers left out ~); 5 + 2 = 7 against 6 packed ✓; both as data-quality queries ✓. **2 → 4**.

### 2026-12-28: round Q2, a paper names exactly one thing, short, four days after (Botijos Rambla; key in docs/keys/round-2026-12-28.md)
- (a) The bill of lading on shipment 45, the hazardous materials paper on line 45/2 ✓, the manual with no link ✓. The links sit on the documents list itself; a second list, "package documents", has three rows of "package something", though no paper here is about a box and the manual is no shipping paper ✗ (the shape missed for the fourth time).
- (b) Adding shipment 45 called wrong, but read as moving the link from the line to the shipment ("we wouldn't know which item is dangerous": true of that reading) ~; the copy that can disagree, and exactly one, not said. The slip with no link wrong, meaningless without its box ✓; why the manual is no precedent not said ~. **Stays 2**.
- Discussion, ungraded: why not one table, first answered with several shipments per paper ✗; after the teaching, the subtype keeps columns that do not apply away from other papers ✓ (own words). Caught Claude overselling the split: finding a paper with no link reads the type in either design ✓ (Evaluate).

### 2026-12-28: round Q3, a shipment is its own thing, short, five days after (Peonzas Giro; key in docs/keys/round-2026-12-28.md)
- (a) Two shipments with $140 and $60, a line of 50 and one of 20, three order_shipment rows (30, 20, 20) ✓. The date as an "actual delivery date" on the shipment ~ (it was the ship date; what happened is a dated status); a truck number on the shipment ~; the type and the two ends not written ~.
- (b) 70 and 70 wrong: a guess at each order's share, reads as the full cost of each, and the trip costs the whole ✓. Order 31's ship date (two dates, one slot) not answered ✗. **Stays 3**.

### 2026-12-28: round Q4, the two ends, and the type is a direction, short, five days after (Escobas Retama; key in docs/keys/round-2026-12-28.md)
- (a) From us, Calle Olmo 4, to Bazar Quintana, Plaza Mayor 2, CUSTOMER_SHIPMENT, estimated 9 February ✓. Facility 3 not placed ✗ (it goes on the first leg's from-facility). Ends **stay 3**.
- (b) TRANSFER wrong, since the role is dated and read on the ship date ✓. The check looks for a CUSTOMER role ✗: the flags ask whether each end is ours (INTERNAL_ORGANIZATION), and a party can be a customer and ours at once, so the CUSTOMER role settles nothing. The from end not judged ✗. Type **stays 3**.

### 2026-12-28: round Q5, the shipment line, short, five days after (Cojines Pluma; key in docs/keys/round-2026-12-28.md)
- (a) CUSTOMER_SHIPMENT; 4 cushions answering 83/1, 10 answering nothing, the curtain as a description with no good ✓.
- (b) The types are compared, not the goods ✓; customer shipment with customer return, purchase shipment with purchase return ✓. The query and the rule table not named ✗; the bad pair read as purchase shipment against customer return ✗ (it is CUSTOMER_SHIPMENT, 90, answering PURCHASE_SHIPMENT, 60). **Stays 3**.

### 2026-12-28: round Q6, the checks on a pair, short, five days after (Percheros Fresno; key in docs/keys/round-2026-12-28.md)
- (a) 110 judged fine ✗: the ordered quantities, the address and the direction checked, but 20 + 15 = 35 is drawn from a line of 30. 112 wrong, its direction goes the other way ✓ (missed on 2026-12-23). 113 right, a drop shipment to the customer's address ✓; "10 were remaining" ~ (after 110's 20, order 70 has 20 left; 10 only if the rejected 112 counts).
- (b) Wrong: a foreign key only checks that the row it points at exists ✓; the direction needs a data-quality query ✓. The sum over several rows not said ✗ (it follows from the missed overdraw). **Stays 3**.

### 2026-12-28: round Q7, legs that chain, and the truck's trip, short, four days after (Regaderas Cinc; key in docs/keys/round-2026-12-28.md)
- (a) Legs: three, one per shipment, facilities chained, train and truck, the actual times with the estimates blank ✓. The carrier as a bare party, no CARRIER role ~ (Claude didn't repeat in the question that this name counts); 402's only leg numbered 2 ✗. Legs **stay 3**.
- (a) Run: one, truck 11, 52,000 to 52,030, 3 gallons, both road legs on it ✓; its start time left off ✗ (third time). Both shipments typed TRANSFER ✗, not scored (not in the key): facility 9 is a shop's, so CUSTOMER_SHIPMENT; the question didn't say the shop is a customer.
- (b) 60 wrong: the legs share one run, 30 ✓. "Unknown" wrong: miles and gallons are for our own assets, not a vendor's ✓ (doesn't apply, in own words). Run **stays 3**.

### 2026-12-29: round Q1, a paper names exactly one thing, short, a day after (Tapices Lana; key in docs/keys/round-2026-12-29.md)
- (a) Three rows in documents; two in shipping documents sharing their numbers, the export paper on shipment 64, the slip on box 12; none for the rental contract ✓ (the shape missed four times). The types not written ~.
- (b) Wrong: a copy that disagrees once the box's shipment changes ✓; a data-quality query wants a single link among shipment, line and box ✓. The box read as having its own link to the shipment ~ (it goes through its contents). **2 → 4**.

### 2026-12-29: round Q2, the shipment line, short, a day after (Castañuelas Ébano; key in docs/keys/round-2026-12-29.md)
- (a) PURCHASE_SHIPMENT; 8 cords answering 99/1, 20 cords answering nothing, the tin of polish as a description with no good ✓.
- (b) A data-quality query against a rule table of valid pairs ✓; purchase shipment answering purchase shipment isn't valid, purchase shipment answering purchase return is (103 against 99) ✓. Nothing missing. **3 → 4**.

### 2026-12-29: round Q3, the two ends, and the type is a direction, short, a day after (Abrigos Escarcha; key in docs/keys/round-2026-12-29.md)
- (a) TRANSFER, both addresses, 20 January ✓; facility 12 on the leg's from-facility ✓ (missed three times); Rutas Páramo as a CARRIER role on the leg, by road ✓. No from- or to-party on the shipment, though all the role rows were written ✗; the leg's to-facility says Tiendas Nevasca, a party, when that facility isn't known ✗. Ends **stay 3**.
- (b) The type's two flags compared with the parties' roles on the ship date, by a data-quality query; Nevasca was INTERNAL_ORGANIZATION on 20 January, with dated roles to prove it ✓. For a flag that says not ours, it looks for a CUSTOMER or SUPPLIER role ✗ (as on 12-28). Our own end not judged; wrong, and TRANSFER, left for the reader ✗. Type **stays 3**.

### 2026-12-29: round Q4, plan beside the facts, short, five days after (Bufandas Merino; key in docs/keys/round-2026-12-29.md)
- (a) CUSTOMER_SHIPMENT with both estimates; departed 11 January, arrived 15 January as statuses ✓. The estimates compared with the statuses ✓; the verdicts left as "we can judge if they shipped earlier and/or arrived late" ✗. The shipment line without its quantity (it's on the order_shipment row) ~.
- (b) 50 allocated against 25 ordered, two shipments ✓. "The data can tell us it is a mistake": only that something is off ~; called an overdraw, though each shipment line gives 25 of its 25 (it's the order line that is over-shipped) ~. **Stays 3**.

### 2026-12-29: round Q5, what was counted, short, five days after (Dedales Costura; key in docs/keys/round-2026-12-29.md)
- (a) Two receipts on box 22, the thimble, item 45, order line 63/1: 48 accepted and 2 rejected as bent at 9:20, 30 accepted at 16:45 ✓ (the hours missed on 12-24 now written); nothing for box 23 ✓. The day as 12 January, not 11 ~ (a slip).
- (b) Wrong: only 80 counted, 50 + 30, and box 23's 20 are promised until someone opens it ✓. The key wanted 78 accepted and 2 refused said too, so first graded 3; the user objected that the claim was about what was received, and 80 answers it. Upheld: the question didn't ask for the split, and (a) already writes it. **3 → 4**.

### 2026-12-29: round Q6, on hand, short, five days after (Sellos Lacre; key in docs/keys/round-2026-12-29.md)
- (a) 60 - 45 = 15, the 5 refused left out ✓; 125 closes the gap, a variance row on item 28, reason initial inventory ✓. No date on the row ✗ (as on 12-24): it belongs on 1 October.
- (b) 20 October given as -45, the stock without the row, though asked with it in ✗ (125 - 45 = 80). "Not needed" wrong, since the stock would go below nothing in October ✓; the check comparing 140 with 15 not said ~. **Stays 3**.

### 2026-12-29: round Q7, plan beside actual on the leg, short, five days after (Marionetas Hilo; key in docs/keys/round-2026-12-29.md)
- (a) Shipped 5 February 9:25, delivered 5 February 18:20 ✓. Leg 1 left 25 minutes late, leg 2 arrived 20 minutes late ✓; leg 1's arrival, 10 early, and leg 2's leaving, 40 late, not judged ✗, though each leg was asked for. The shipment not late: its plan is a day, with no hour ✓.
- (b) Scheduled and cancelled, each as a dated status row ✓; the example rows sit on shipment 88 itself, which was delivered ~ (only an illustration). **Stays 3**.
