# Practice: one submodel at a time

How the user practises once the reading for a submodel is done. Read this when practice starts
or resumes, not every session.

## Aim
- **Conceptual understanding at a high level.** Implementation depth comes later (the core app).
- **What "understood" means**, for every concept: the user can (a) say what the table or
  pattern is **for**, meaning the problem it solves and what the naive design gets wrong;
  (b) say how it **relates** to its neighbours, conceptually rather than column by column; and
  (c) **spot a wrong implementation** of it and say what data it would lose or corrupt.
  Attribute lists, syntax and exact cardinalities are out of scope. Going deeper risks
  overlearning; a concept can be revisited later (question rounds, the core app, later chapters).
- **Patterns over tables.** Every submodel is practised through the patterns it uses (see Core
  patterns in the design reference doc). At least one question per submodel asks which pattern
  is at work, or which entity owns a fact.

## Time budget
- **About 3 hours per submodel**, split roughly: exam 45 min · reinforce 1 h 15 min · practice
  scenario 45 min · finishing the doc entry 15 min.
- Go over only when a gap still needs reinforcing; say so and agree before continuing.
- Don't build more exercises than fit the budget. Unused menu items are fine to leave undone.

## Submodels
A submodel is a group of figures that answer one set of business questions (e.g. Ch 2:
parties/roles/relationships · contact mechanisms, facilities and geography · communication
events and case). Agree the split at the start of a chapter's practice and list it at the top
of the chapter's `EXERCISES.md`.

## Files
- **`EXERCISES.md`**: the working file. At the top: the submodel list, the **comprehension
  tracker** (rows grouped by submodel) and **open threads**. Below: section 0 "To ponder"
  (at most 5 per submodel) and the format menu (sections 1–9). Answered items keep their
  question and a one-line pointer to the log.
- **`EXERCISES-log.md`**: the history. Answers by item number and the dated **gaps log**.
  Append here; read it only when a row's evidence is needed.
- **Tracker rows stay short** (the user's call, 2026-12-10): `Evidence` holds the **latest
  entry only**, opening with its date (`YYYY-MM-DD`), under 650 characters. When a new entry
  goes in, the old one moves to *Older tracker evidence* at the top of the chapter's log.
  Six cells in every row: Concept, Fig, Tables, Level, Next, Evidence.
- **`npm run round`** reads the trackers for you: the gaps, the oldest 4s, the pending round
  and the scenario names already used. Don't read the trackers, the logs or the old rounds
  to pick questions.

## Steps (per submodel)
- **0. Tracker rows.** One row per concept (a pattern or a small group of tables that make
  sense together), listing the `schema.sql` tables it covers so every table belongs to some row.
  Aim for 3–6 rows per submodel, all starting at 0. Don't test anything that isn't in a row.
- **1. Exam: one question at a time, climbing Bloom's levels.** About 6 questions, roughly one
  per level, stopping to reinforce when a level is shaky:

  | Level | Question type |
  |---|---|
  | Remember | Name the entities or subtypes involved |
  | Understand | Why is it shaped this way? What does the naive design get wrong? |
  | Apply | Model a concrete business scenario (rows, not a full schema) |
  | Analyze | Which entity owns this fact? Which pattern is this? |
  | Evaluate | Find and explain the flaw in a proposed model |
  | Create | Sketch a minimal model for a new problem |

  Record answers in `EXERCISES-log.md`.
- **2. Reinforce (close the gaps).** Any row below 3 is a gap. Explain it **through the
  chapter's own schema** (its tables and seed rows, and why each exists), then ask a fresh
  question in a new setting with no hints. If it falls short, log it, explain from a different
  angle, and ask again. Before closing a row, ask one short **neighbourhood question**: which
  entities does it connect to, and what does each connection mean? A row is closed when the
  evidence reaches 3, the neighbourhood is answered, **and** the user agrees. Use cheap formats:
  a sketch on paper, or Claude runs SQL and the user predicts the result. No full schema
  rewrites.
- **3. Practice scenario (Create).** One small new-domain problem for this submodel, modelled
  on paper: the minimal entities, what was borrowed from the book and what was left out on
  purpose. This is where scores of 4 come from.
- **4. Finish the doc entry (`/close-submodel`).** The draft exists since the reading (five sections, see
  `CLAUDE.md`). Add the pitfalls from the user's mistakes and the scenario, fix what practice
  proved wrong, drop the Draft mark and mark it Done on the roadmap. Swap the card's
  Trap for one of the user's real mistakes.
- **Submodel done when:** every row scores 3+, the scenario holds up, and the doc entry is
  written. **Chapter done when** all its submodels are done; then tick it in `TODO.md`.

## Reviewing and scoring
- **Don't include answers.** Review attempts like a pull request: say what's wrong, then ask a
  guiding question before giving the fix. Explain the book's reasoning before any pragmatic
  critique, and check the schema before claiming how the model works.
- Log every misunderstanding in `EXERCISES-log.md` and keep the tracker current. Score each
  concept on the **0–4 evidence scale**, citing the answer behind each score: 0 untested ·
  1 recognises (understood once explained, or picked from options) · 2 explains with help ·
  3 explains unprompted · 4 applies cold (new setting, later session, no hints). Score strictly
  from evidence, not impressions. A gap that reappears lowers its row.
- **Data explorer (`npm run explore`):** keep it closed for the exam and gap checks, and open
  for learning and for checking an answer *after* giving it from memory. An answer found with
  the explorer open scores 2 at most ("with help").
- **The design reference doc, too:** its drafts now exist before practice and answer some of
  the ponders, so the same rule applies. Keep it closed for the exam and gap checks.
- **The question round of seven** (one per session, across finished and in-practice
  submodels of all chapters): 5 gaps and retests (rows below 4 and the last session's
  misses), then 2 maintenance questions. No recalls
  (the user's call, 2026-11-03): no session-start questions and nothing between rounds.
  One question at a time, each naming its Bloom level.
- **No teaching before a question** (the user's call, 2026-11-18): no short teach, worked
  twin example or hint ahead of a round question, reinforces included, unless the user asks
  for one in words. Teaching comes in the feedback, after the answer. A teach before the
  question makes the answer "with help" and loses the cold test.
- **Do type names count? Ask, type by type** (the user's call, 2026-11-22): a type's
  names are graded when telling its values apart is the lesson: the request types (RFI, RFQ,
  RFP), the quote types (PROPOSAL vs PRODUCT_QUOTE), CUSTOMER vs INTERNAL requirements, the request role types (ORIGINATOR, CONTACT…), the
  adjustment types, and Orders' three lists (the user's call, 2026-11-23): the order role
  types (PLACED_BY, TAKEN_BY, BILL_TO, SALESPERSON, ENTERED_BY, APPROVER, REVIEWER), the
  order item role types (SHIP_TO, END_USER, INSTALLER) and the order contact mechanism
  purposes (ORDER_PLACING, ORDER_TAKING, BILLING, SHIPPING, DELIVERY_CONTACT), since the
  purpose is where the bill and the goods go. Agreements' three lists count too (the user's
  call, 2026-12-02): the agreement types (SALES, PURCHASE under PRODUCT; EMPLOYMENT; OTHER
  over PARTNERSHIP, DISTRIBUTION), the agreement role types (SUPPLIER, CUSTOMER, EMPLOYER,
  EMPLOYEE, PARTNER, DISTRIBUTOR, SIGNATORY) and the agreement item types (SECTION,
  PRICING_PROGRAM, EXHIBIT, SUB_AGREEMENT). The product feature interaction types count too (the
  user's call, 2026-12-07): DEPENDENCY and INCOMPATIBILITY, not "needing" or "clashing". The product association types count too (the user's call, 2026-12-07): COMPONENT, SUBSTITUTE, OBSOLESCENCE, COMPLEMENT, INCOMPATIBILITY. The communication event role types count too (the user's call, 2026-12-13, to make rounds harder): CALLER, CALLEE, SENDER, RECIPIENT, CC, ORGANIZER, ATTENDEE; a role that names someone else's part (CALLER for the one who organizes a video call) fails. The shipment types count too (the user's call, 2026-12-14): CUSTOMER_SHIPMENT, PURCHASE_RETURN under OUTGOING; PURCHASE_SHIPMENT, CUSTOMER_RETURN under INCOMING; TRANSFER; DROP_SHIPMENT ("internal" for a transfer fails). The shipment receipt role types (RECEIVER, INSPECTOR) and the item issuance role types (ISSUER, APPROVER) count too (the user's call, 2026-12-18). The requirement types (PRODUCTION_RUN, INTERNAL_PROJECT, MAINTENANCE, repairs included since 2026-12-29) and the requirement role types (RESPONSIBLE_FOR, APPROVER, REQUESTER, CREATED_FOR, CREATED_BY) count too (the user's call, 2026-12-23). A name that means something else is then a real mistake. Where the values
  are only a lookup list, the shape is graded and the name is not: so far the
  communication event purpose types (a purpose row pointing at a type passes, whatever it's
  called) and every status (the user's call, 2026-12-02: a status present, on the right
  thing, as a row from the type list; a missing status fails, any sensible name passes), and
  the organization types (the user's call, 2026-12-08: a leaf under the right grouping, LEGAL
  or INFORMAL, passes whatever it's called; a grouping as the type, or a leaf under the wrong
  one, fails), and the rejection reasons (the user's call, 2026-12-18: "broken" for DAMAGED
  passes), and the shipment method types and the fixed asset type VEHICLE (the user's call,
  2026-12-21: any sensible name passes), and the deliverable types (the user's call,
  2026-12-23). From the same call, the document types count
  (BILL_OF_LADING, PACKAGING_SLIP, EXPORT_DOCUMENTATION, MANIFEST, PORT_CHARGES_DOCUMENT,
  TAX_AND_TARIFF_DOCUMENT, HAZARDOUS_MATERIALS_DOCUMENT, OTHER_SHIPPING_DOCUMENT), and so does
  the CARRIER role. **For any other type, ask the user before grading the name**, and add the answer
  here. A shape error always fails: free text where a type row belongs, or one thing written
  as another (the medium as the role).
- **Two versions of each question, short by default for now** (the user's call,
  2026-11-07): the full version is the usual scenario with three parts (about 30 minutes
  of writing on the phone). The short one must fit **15 minutes including the feedback**:
  a scenario cut to the facts its key tests, and **two parts, each with a small answer**
  (the user's call, 2026-11-08): two or three rows, e.g. two hats on the order and two on
  the lines, not the whole set a mnemonic lists. **Give all of a question's parts in one go**
  (the user's call, 2026-11-08), so feedback on one part can't steer the answers to the
  next; grade them together once the user says they're done. Keep the concept and the
  Bloom levels the row needs; the short version drops volume, not the test. Write both
  into the round file when the round is written; give the short one unless the user asks
  for the full. Don't list the columns to fill when one of them is what's tested ("which
  line it's ordered for" gave ordered for away, 2026-11-07). When a cut changes a convention's cue (e.g. "until 31 Dec" for an
  exclusive thru date), don't count the result against the user.
- **Writing a round, cheaply** (the user's call, 2026-12-10): `npm run round` to pick the
  rows; `npm run round -- used "Name" …` to check new scenario names; `npm run round -- tables
  a b c` for the columns; then only the NOTES slices a question needs. The wording goes in
  `docs/round-<date>.md`; the keys **and the tables they need** go in
  `docs/keys/round-<date>.md`, not in the logs; the order goes in TODO.
- **Grading a round:** open its wording and key files, nothing else unless an answer raises
  something they don't settle. To update a row, grep it by concept. When the last question and
  the distinctions are done, move the round's section from TODO to the top of
  `docs/rounds-done.md`, an archive that isn't read.
- **Show the whole round in chat once it is written** (the user's call, 2026-11-11): the
  closing message gives all seven short questions, WhatsApp-ready (the text between the lines
  in the round file, `*bold*` kept), so the user can copy them to the phone and answer
  offline. Grading still takes one question at a time, as the answers come back.
- **Maintenance in question rounds** (the user's call, 2026-10-29): the round's 2
  maintenance questions go to rows already at 4, picked across chapters by the oldest
  evidence date in the comprehension tables, each in a fresh scenario. A slip drops the row
  to 3 and back into the gap pool; a pass adds the new date, which pushes its next check
  further out. The other 5 stay on gaps and retests.
- **Spread a round's scope** (the user's call, 2026-11-02): prefer questions on different
  rows and topics, but it isn't required. When two questions share a row, the discussion of
  the first means the second can't count as cold, so that row can't reach 4 this round; the
  user accepts that. Answers written before any feedback (a round answered on the phone)
  are all cold, so give no feedback on one question while later ones are still unanswered
  unless the user asks for it (the user's call, 2026-11-18: the facility in Q1 and Q3 of
  round 2026-11-18 both graded cold).
- **Distinctions after each round** (the user's call, 2026-11-02): once a round is graded,
  review its mistakes and suggest distinction cards (`docs/cards.md`, *Deck: distinctions*)
  for the mix-ups between two known options. Don't repeat a concept: when a card already
  covers it, add the mistake to that card's Trap instead. Slips that aren't a choice (a
  typo, a skipped part) get no card.
