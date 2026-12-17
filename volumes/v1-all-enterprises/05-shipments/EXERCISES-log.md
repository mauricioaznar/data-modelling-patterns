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
Same rules as W1–W9: cold, one question at a time, logged, no effect on the tracker.

- **W10 · 19, boxes and counts (Apply).** Asked 2026-12-17, not answered yet; ask it again as
  worded here. General Goods sends ABC Corporation purchase shipment 1200: line 1, 300
  staplers; line 2, 50 desk lamps. It arrives in two boxes: box A holds 200 staplers, box B
  the other 100 staplers and all 50 lamps. William opens box B at the dock: the staplers are
  all fine, 5 lamps are broken. (1) Write the rows that say what was packed in which box,
  both boxes. (2) Write what William records for box B.
