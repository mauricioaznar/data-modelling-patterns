# Key · round Ch 6, parked

**Parked until the Ch 6 overview:** check every key against the refactored NOTES before use.

For grading only: the wording is in `docs/round-ch6-parked.md`. All seven are first graded
evidence (from 0). **Ch 6 has no tracker rows yet** (its overview hasn't happened): at the
first grading, add the row named in each key to Ch 6's EXERCISES.md, with its level. The
chapter's other rows wait for the overview. If the overview changes a reading, retest the row.

**Type names:** requirement types and requirement role types count, deliverable types don't
(the user's call, 2026-12-23); the rest of Ch 6's lists haven't been ruled on. **Ask the user, list by list, before
grading a name** (practice.md) and add the answer there: purposes, association types, effort role types, rate types. Statuses are shape-only
already. A shape error always fails.

**Don't grade (open points in NOTES):** the level a production run is typed at (10, 15),
an old requirement role name (OWNER for RESPONSIBLE_FOR, AUTHORIZED_BY for APPROVER: merged
2026-12-23, 14), a need typed REPAIR (merged into MAINTENANCE 2026-12-29, 9), the missing quantity on what was produced (38).

## Tables the keys need

- `requirement`: requirement_origin (CUSTOMER, INTERNAL), requirement_kind (PRODUCT, WORK),
  requirement_type_id, description, requirement_creation_date, required_by_date, quantity, …
- `work_requirement` (shares the requirement's key): product_id, fixed_asset_id,
  deliverable_id, all optional.
- `requirement_role`: requirement_id, party_id, requirement_role_type_id, from_date,
  thru_date, comment. Types: CREATED_FOR, CREATED_BY, RESPONSIBLE_FOR, REQUESTER, APPROVER.
- `work_effort`: work_effort_type_id, work_effort_purpose_type_id, name, scheduled and actual
  dates, estimated and actual hours, facility_id, version_of_work_effort_id,
  repaired_fixed_asset_id.
- `production_run` (shares the effort's key): quantity_to_produce, quantity_produced,
  quantity_rejected.
- `work_requirement_fulfillment`: work_effort_id, requirement_id.
  `work_order_item_fulfillment`: work_effort_id, order_item_id (a WORK line).
- `work_effort_association`: work_effort_association_type_id, from_work_effort_id,
  to_work_effort_id, from_date, thru_date. Types: BREAKDOWN; DEPENDENCY over PRECEDENCY and
  CONCURRENCY. From → to: whole → part; first → the one that waits; concurrency either way.
- `work_effort_party_assignment`: work_effort_id, party_id, work_effort_role_type_id,
  facility_id, from_date, thru_date, comment.
- `timesheet`: party_role_id (a WORKER), from_date, thru_date. `time_entry`: timesheet_id,
  work_effort_id, from_datetime, thru_datetime, hours.
- `party_rate`: party_id, rate_type_id, from_date, thru_date, rate.
  `work_effort_assignment_rate`: work_effort_party_assignment_id, and the same.
- `work_effort_inventory_assignment`: work_effort_id, inventory_item_id, quantity.
- `work_effort_fixed_asset_assignment`: work_effort_id, fixed_asset_id, status_type_id,
  from_date, thru_date, allocated_cost. `party_fixed_asset_assignment`: party_id, then the same.
- `work_effort_good_standard`: work_effort_type_id, product_id, estimated_quantity,
  estimated_cost. `work_effort_fixed_asset_standard`: work_effort_type_id,
  fixed_asset_type_id, estimated_quantity, estimated_duration, estimated_cost.
- `work_effort_inventory_produced`: work_effort_id, inventory_item_id.

Thru dates are exclusive: "through 9 June" is stored as 10 June.

## Keys

- **Q1 key (Cuchillos Filo). Row: "The need for work is its own thing: typed, aimed at a
  product, a machine or a deliverable, with people in dated roles" (submodel 1).** (a)
  `requirement`: WORK, INTERNAL, type MAINTENANCE, created 2027-05-03, required by 2027-05-20.
  `work_requirement`: fixed asset 12, no product, no deliverable. `requirement_role`: Lucía
  CREATED_BY from 05-03; Óscar RESPONSIBLE_FOR 05-03 to 05-10; Irene RESPONSIBLE_FOR from
  05-10, open. A CREATED_FOR row for Cuchillos Filo is welcome, not required. No
  `work_effort` ✓. A responsible column, or Óscar overwritten by Irene ✗. A job row in (a) ✗.
  (b) **Wrong.** The need exists before anyone plans the work, and may never be filled. One
  need can take several jobs, and one job can fill several needs, so they're tied many to
  many. Welded together: no list of needs still waiting, and a job's planned dates hide the
  date it was needed by. For 4: need before work, plus one of many to many or needs with no
  job. Full (c): Irene's row closes at 05-24; a new RESPONSIBLE_FOR row for Óscar from 05-24;
  his first row stays.
- **Q2 key (Gorras Alisio). Row: "Work fills needs many to many, or an order line directly; a
  production run carries its counts" (submodel 2).** (a) Two `work_effort` rows, purpose
  PRODUCTION_RUN. `production_run`: first job to produce 500, produced 490, rejected 20;
  second to produce 50, the rest blank. `work_requirement_fulfillment`: first job–71, first
  job–72. `work_order_item_fulfillment`: second job–order 90 line 1. A requirement_id or
  order_item_id column on the job ✗; an invented need for the order ✗ (told there is none);
  two jobs for the two needs ✗; counts of zero for the job not started ~. (b) One run joined
  to two needs counts twice (the fan-out): 490 were made, not 980. The link has no quantity,
  so the model **can't** say who got how many. It knows what each asked for (300, 200) and
  what the run made. Sum runs once, or keep the report at run level. Splitting 294 / 196 by
  the asked quantities is an estimate, not a fact. Full (c): through the need's product or the
  order line's; a run tied to neither has nothing to say.
- **Q3 key (Carpas Poniente). Row: "Efforts tie to efforts in one typed, dated table: part of,
  before, alongside; a redo is a new effort" (submodel 3).** (a) Four
  `work_effort_association` rows, from date 2027-06-01: BREAKDOWN 10 → 20; BREAKDOWN 11 → 20;
  PRECEDENCY 20 → 21; CONCURRENCY 21 – 22 (either direction). A parent column on task 20 ✗
  (two parents); task 20 copied per job ✗; DEPENDENCY as the type ✗ (the grouping row). A
  reversed precedency ✗ unless they state their own from/to meaning. Repeating 10 → 21 and
  10 → 22 ~ (already there). (b) Lost: when the first levelling was planned and done, its
  hours, and that there was a redo at all. Write a **new effort** for the second levelling
  whose `version_of_work_effort_id` is 20; 20 stays as it was. For 4, the version link named or
  described. A second association row in place of the version link ~. Ties from the new effort
  to jobs 10 and 11 are a bonus. Full (c): the row may be written 21 → 22, so a concurrency is
  read from both ends; a precedency has a direction, so from = 20 finds all that waits.
- **Q4 key (Arquitectura Cimbra). Row: "Parties take efforts in dated roles; hours hang on the
  effort, gathered by a worker's timesheet" (submodel 4).** (a) `work_effort_party_assignment`:
  300, Nuria, TEAM_MEMBER, from 2027-03-01, open. `timesheet`: Nuria's EMPLOYEE party role,
  2027-03-01 to 2027-03-16 (03-15 inclusive ~, convention only). `time_entry`: that sheet,
  effort 300, 03-05 9:00–14:00, 5; that sheet, effort 310, 03-08 16:00–18:00, 2. An invented
  assignment to 310 ✗. Hours on the assignment or the effort ✗. The timesheet on the party
  and not its worker role ~, drops to 3. An approver isn't mentioned, not required. (b) Lost:
  the 2 real hours on 310, with nowhere to go, or a fake assignment made up to hold them. The
  hours were worked, and must be paid and counted in 310's cost. Caught by a query: time
  entries with no assignment of that party to that effort (or its parent) on that date. It's a
  review, not always an error. For 4, both halves. Full (c): first row closes at 03-15; a
  second row, same role, from 03-29.
- **Q5 key (Traducciones Babel). Row: "Rates are dated and typed, on a position type, a party or
  an assignment; the most specific wins" (submodel 5).** (a) `party_rate`: Elena,
  REGULAR_BILLING, from 2027-01-01, open, 60. `work_effort_assignment_rate`, assignment 7:
  REGULAR_BILLING from 03-01, open, 80; REGULAR_PAY 03-01 to 06-01, 35; REGULAR_PAY from
  06-01, open, 38. Bill 4 × 80 = **€320**, cost 4 × 38 = **€152**. The 35 overwritten ✗; rates
  as columns on the person or the assignment ✗; 240 billed ✗. A new billing row at 80 from
  06-01 ~ (needless). (b) **Wrong.** They have different owners: 60 is Elena's in general, 80 is
  this job's. The specific one wins, by a business rule in the query, not in the tables. The 60
  still serves her other jobs. A real mistake: **two rates of the same type for the same
  owner, in force at once** (say 80 and 85, both regular billing on assignment 7). For 4, both
  halves. Full (c): May's hours are recosted at 38, so past costs change.
- **Q6 key (Reformas Yeso). Row: "Jobs use up stock and book assets, one job at a time; assets
  also go out to parties, active or lost" (submodel 6).** (a) `work_effort_inventory_assignment`:
  610, item 44, 12. `work_effort_fixed_asset_assignment`: 610, asset 9, ASSET_ASSIGNED, from
  2027-06-07, thru 06-10. `party_fixed_asset_assignment`: Hugo, asset 15, ASSET_LOST, from
  06-01, thru 06-04 (or 06-05). The laser level tied to job 610 ✗ (told: no job); plaster as a
  fixed asset ✗; lost told only by a thru date ✗ (reads as returned); a second row for the loss
  ~. (b) **Nothing stops either**: a foreign key can't compare dates across rows. The mixer is
  the mistake: both jobs have it on **9 June**, and it can only be in one place; a data-quality
  query on overlapping bookings of one asset catches it. Hugo on two jobs the same week is
  normal: people split their time, and the time entries say how. (Hugo twice on *one* job in
  one role would be the mistake.) For 4, the overlap day and the reason for the difference.
  Full (c): which warehouse or lot it came from, what's left of that stock, and a recall's jobs.
- **Q7 key (Chocolates Ámbar). Row: "The kind of work holds the standard, pointing at kinds; the
  job records what it used and gave" (submodel 7).** (a) Normal, on the **work effort type**
  (large dark chocolate batch): `work_effort_good_standard`, good cocoa, 20 kg;
  `work_effort_fixed_asset_standard`, asset **type** tempering machine, 1, 6 hours. Today, on
  **job 700** (typed with that work effort type): `work_effort_inventory_assignment`, item 61,
  23; `work_effort_inventory_produced`, item 62. The type row itself, or saying 700 points at
  it, needed for 4. The standard on the job, or pointing at item 61 or one machine ✗; the used
  cocoa pointing at the good ✗. An asset booking for today isn't told, not required. (b)
  **Wrong.** 20 is what a batch normally takes, used to plan every future one; 23 is what this
  batch took, already on the job. Changing it plans every batch from one odd day, and erases
  the 3 kg overrun, for this batch and against every earlier one (the standard has no dates).
  Change it only when what's normal has changed. For 4, plan against fact plus the lost
  comparison. Full (c): wrong. The standard names the kind of machine; which machine is each
  job's booking. If no. 3 breaks or is taken, any other of its type still meets the plan.
