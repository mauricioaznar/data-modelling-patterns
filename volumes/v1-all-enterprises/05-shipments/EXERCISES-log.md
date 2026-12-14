# Vol 1, Chapter 5 — Exercises log

History behind the tracker in `EXERCISES.md`: answers to section 0 items and the dated gaps
log. Append new entries; read only when a row's evidence is needed.

## Section 0 answers

## Gaps log
Misunderstandings and reinforce attempts, oldest first.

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
