# TODO

Tick items off (`- [x]`) as they are done; add new items as they come up.
Session-by-session history lives in [CHANGELOG.md](CHANGELOG.md).

## Tooling

The machine currently has Node only; everything runs through PGlite. These tools are not
blockers, but each one unlocks something:

- [x] **Python 3** (3.9.6 found 2026-10-11): handy for scripted file edits and data generation, and needed by some tools
  - [ ] Not on the Git Bash PATH on 2026-10-18 (only the Microsoft Store alias answers `python`); Node did the scripted edits instead. Check where 3.9.6 lives and add it to PATH
- [ ] **PostgreSQL 16+** (native, including `psql`): inspect the DB interactively and compare behaviour against PGlite
- [ ] **Docker Desktop**: throwaway Postgres containers, and later the per-chapter app/deploy experiments
- [ ] **A DB GUI** (DBeaver or pgAdmin): browse tables and relationships visually
- [ ] **VS Code Mermaid preview extension**: render `diagram.md` files locally
- [ ] **Node 18+ as the default**: the shell's nvm default is Node 16, which fails PGlite (`Blob is not defined`). Run with Node 20 (`nvm use 20`) or add an `.nvmrc`
- [x] **Data explorer** (`npm run explore`, `tools/explorer/`): a disposable browser UI over an
  in-memory copy of every chapter. Browse rows, follow foreign keys both ways, run SQL, and
  run each chapter's saved queries (Queries tab; data-quality checks get a red/green badge).

## Workflow tooling

- [x] `npm run check` (`scripts/check.js`): figures classified and built, cards, doc-draft ticks, ponders, queries and data-quality checks, Anki export, changelog, uncommitted files; rewrites each chapter's STATUS.md tables (2026-10-16)
- [x] `STATUS.md` per chapter (Ch 2, Ch 3, template) and the skills `/figures`, `/overview`, `/close-submodel` (2026-10-16)
- [ ] Stop hook that runs `npm run check` at the end of a turn: held back by the user's choice; add it if steps still get skipped
- [x] Roadmap said Done for Ch 2 parties and contact mechanisms, but their practice isn't finished: STATUS.md was right, both rows set back to In progress (2026-10-17)

## Cards

- [x] Hooks and mantras for cards 1–6 (Claude's, at the user's request, 2026-10-16)
- [x] Card 1: mantra patched to unpack into party_classification (2026-10-16)
- [ ] Rewrite any mantra that fails to explode twice, in your own words
- [x] Anki export: `npm run cards:anki` → `docs/cards-anki.txt` (2026-10-16)
- [x] Card 3: postal addresses, facilities and geography, hook and mantra Claude's at the user's request; cards renumbered in chapter order, old 3–6 now 4–7 (2026-10-16)
- [x] Export: subdecks Data Models::Submodels and Data Models::Patterns, stable note ids, `v1::ch02` tags (2026-10-16)
- [ ] Anki, once: delete *Data Models::Recall* and its two empty subdecks (the old notes, without stable ids); keep *Data Models::Submodels* (7) and *Patterns* (7)
- [x] Workflow reorganised (the user's call, 2026-10-16): Claude drafts each submodel's card and doc entry when its figures land; card pass at the chapter overview (CLAUDE.md)
- [ ] Pick the next deck to add (shortlist 2026-10-16: Traps from the gaps logs, Scenarios as business → model, SQL idioms)
- [x] Card status (the user's call, 2026-10-18): draft / reviewed / done from each chapter's STATUS.md, tagged `dm::status::…`; Submodels and Architecture split into *Drafts* (look up only) and *Settled*; a card joins the study loop at its chapter's overview, which settles it (cards.md, CLAUDE.md, the three skills)
- [ ] Anki, once, after the next re-import: create *Data Models::Submodels::Settled*, *::Architecture::Drafts* and *::Architecture::Settled* if the import didn't; give both Drafts an options preset with *New cards/day* 0 and *Maximum reviews/day* 0; move the existing cards: `"deck:Data Models::Submodels" tag:dm::status::draft` → *Submodels::Drafts*, `"deck:Data Models::Submodels" -tag:dm::status::draft` → *Submodels::Settled*, and both Architecture cards → *Architecture::Drafts*

## Pending question round (asked 2026-10-29, to answer in a later session)

Seven questions, one at a time, in this order. Each one's wording and key is in its chapter's
`EXERCISES-log.md`, under "2026-10-30: question round, pending". **Read only the wording**:
the key sits right under it. Grade, log and update the trackers as usual, then tick here.
- [x] Q1 · Ch 4 · order status, terms and item associations · recall (Mercado Lume, order 52)
- [x] Q2 · Ch 4 · order adjustments · recall (Lámpara Norte, order 61)
- [x] Q3 · Ch 3 · product associations and parts · recall (Cera Viva)
- [x] Q4 · Ch 3 · suppliers and inventory · gap (Farmacia Tajo)
- [x] Q5 · Ch 4 · orders, items and order parties · gap (Taller Pino, order 63)
- [x] Q6 · Ch 2 · communication events and case · maintenance (Clínica Sol and Medisur)
- [x] Q7 · Ch 3 · product features · maintenance (Brío 2)

## Question round 2026-10-31 (asked live, one at a time)

- [x] Q1 · Ch 4 · order status, terms and adjustments · recall (Mercado Lume: what each records)
- [x] Q2 · Ch 4 · order status, terms and item associations · recall (backorder and restock)
- [x] Q3 · Ch 4 · order status, terms and item associations · recall (terms on the order and the line)
- [x] Q4 · Ch 3 · feature applicability vs interaction · gap (10-30 Q7)
- [x] Q5 · Ch 3 · charge kind: base one-time vs surcharge · gap (10-30 Gimnasio Roble)
- [x] Q6 · Ch 3 · product + good/service · maintenance (last 4 on 10-25)
- [x] Q7 · Ch 4 · scoped roles on the order and the line · maintenance (last 4 on 10-25)

## Pending question round (written 2026-11-01, answered on the phone)

Seven questions, written to paste into WhatsApp. The wording is in
[docs/round-2026-11-01.md](docs/round-2026-11-01.md), with no keys. The keys are in the Ch 3
and Ch 4 logs under "2026-11-01: question round, pending": **don't open those before
grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.
- [x] Q1 · Ch 4 · order status, terms and item associations · recall: term or adjustment (Tostadero Brío, order 90) · 3, unit link instead of the type
- [x] Q2 · Ch 4 · order status, terms and item associations · recall: status on the line (Hotel Mar, order 91) · status on the line cold (4 on its part; the row after Q3)
- [x] Q3 · Ch 4 · order status, terms and item associations · recall: a stored status vs its fact (Mercado Lume, order 75) · status row stays 3: the fact named, the copy left standing
- [x] Q4 · Ch 4 · scoped roles on the order and the line · gap (10-31 Q7) (Clima Sur, order 82) · 3, TAKEN_BY and line 1 END_USER missed
- [x] Q5 · Ch 3 · product + good/service · gap (10-31 Q6, not a product) (Imprenta Sol) · 3 → 4, the press not a product, flatly
- [x] Q6 · Ch 4 · contact mechanisms on the order and the line · maintenance (last 4 on 10-25) (Librería Atlas, order 84) · holds 4; the annex made a ship-to party (roles note)
- [x] Q7 · Ch 3 · base prices compete + feature prices add on top · maintenance (last 4 on 10-26) (Bicis Alba) · both hold 4; customer written as the party type (a role)

## Pending question round (written 2026-11-02, answered on the phone)

Seven questions, written to paste into WhatsApp. The wording is in
[docs/round-2026-11-02.md](docs/round-2026-11-02.md), with no keys. The keys are in the Ch 2,
Ch 3 and Ch 4 logs under "2026-11-02: question round, pending": **don't open those before
grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.
- [x] Q1 · Ch 4 · order status, terms and item associations · recall: term or adjustment, the bare value (Quesería Valle, purchase order 40) · stays 3 after pushback (the card's "besides money" taught the misfile); delivery on the order
- [x] Q2 · Ch 4 · order status, terms and item associations · recall: fix the copy when a status and its fact disagree (Panadería Trigo, order 120) · the copy removed, cold (4 on its part; the row after Q3)
- [x] Q3 · Ch 4 · order status, terms and item associations · recall: backorder on the line + item association (Ferretería Nudo, orders 130 and 55) · the wait skipped (status stays 3); the link owned by the purchase line (association 4 → 3)
- [x] Q4 · Ch 4 · scoped roles on the order and the line · gap (11-01 Q4: TAKEN_BY, END_USER on every line) (Muebles Encina, order 140) · stays 3: TAKEN_BY cold, but line 2 given to the gestoría, not Laura
- [x] Q5 · Ch 4 · an amount or a percentage, the base and its why · gap (10-28 Q7) (Floristería Alba, order 150) · 3 → 4, all cold with the why
- [x] Q6 · Ch 2 · specific vs generic relationships · maintenance (last 4 on 10-27) (Academia Brillo) · 4 → 3: the fee's history on the one-row subtype
- [x] Q7 · Ch 3 · category rollup (network, not tree) · maintenance (last 4 on 10-27) (Tienda Raíz) · holds 4

## Question round 2026-11-03 (Q1–Q4 live, Q5–Q7 on the phone)

Q5–Q7 are written to paste into WhatsApp, in
[docs/round-2026-11-03.md](docs/round-2026-11-03.md), with no keys. The keys are in the
Ch 2 and Ch 3 logs under "2026-11-03: question round, pending": **don't open those before
grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.
- [x] Q1 · Ch 4 · order status, terms and item associations · retest: a conditional penalty as a term (Pastelería Nube, purchase order 210) · 3 → 4, all cold
- [x] Q2 · Ch 4 · order status, terms and item associations · retest: the wait on one line (Tienda Coral, order 220) · 3 → 4; "the fact wins" skipped (cold on 11-02)
- [x] Q3 · Ch 4 · order status, terms and item associations · retest: item association (Distribuciones Faro, orders 230, 231, 88) · stays 3: how-many and the order-level column missed
- [x] Q4 · Ch 4 · scoped roles on the order and the line · retest: line roles for a non-payer person (Clínica Delta, order 240) · 3 → 4; (c) Andrés's why unsaid
- [x] Q5 · Ch 2 · specific vs generic relationships · retest: a changing attribute on a dated child (Coworking Faro) · 3 → 4, the dated child cold
- [x] Q6 · Ch 3 · reorder guideline, a scoped rule · maintenance (last 4 on 10-27) (Papelería Mar) · 4 → 3: Valencia as a boundary, Sagunto at 25 under 30 not reordered
- [x] Q7 · Ch 2 · communication events and case · maintenance (last 4 on 10-27) (Taller Ruedas) · 4 → 3: a second work effort on the confirmation call

## Question round 2026-11-04 (asked live)

- [x] Q1 · Ch 4 · order status, terms and item associations · retest: item association (Vinos Altamar, orders 300, 301, 95, 96) · 3 → 4; Claude's "how-many from the sales line" key was an allocation, conceded
- [x] Q2 · Ch 3 · reorder guideline · retest: the shop as a facility scope, the level as the floor (Ferretería Duna) · 3 → 4; the why for the facility only after discussion
- [x] Q3 · Ch 2 · case and work effort · retest: one job, one work effort (Informática Pinar, Hostal Mirlo) · 3 → 4; the event to work effort link is its own table (D16)
- [x] Q4 · Ch 3 · where stock is (facility XOR container) + lot · gap (Lácteos Sierra, lot Y-118) · 2 → 3: the arc cold, product put on the lot
- [x] Q5 · Ch 3 · estimated cost (product or feature arc) · gap (level 2) · stays 2: estimates put on supplier_product again, the arc missed
- [x] Q6 · Ch 2 · move vs typo; shared mechanism · maintenance (last 4 on 10-28) (Gestoría Prado) · stays 4, cold
- [x] Q7 · Ch 4 · every price change a typed row · maintenance (last 4 on 10-28) (Juguetería Nogal) · stays 4; (b) missed the one-line discount and the new-kind breaks

## Question round 2026-11-07 (all seven on the phone)

All seven are written to paste into WhatsApp, in
[docs/round-2026-11-07.md](docs/round-2026-11-07.md), with no keys. The keys are in the
Ch 2, Ch 3 and Ch 4 logs under "2026-11-07: question round, pending": **don't open those
before grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.

- [x] Q1 · Ch 3 · estimated cost (product or feature arc) · gap (level 2), cold after the Card 8 rewrite and D17/D18 (Bicicletas Júcar, city bike + e-assist kit) · 2 → 3: supplier kept off, kit on the feature, as-of row ✓; assembly and frame called features, no total (560); Card 8's cost line now names the components
- [x] Q2 · Ch 4 · rules beside facts · retest (3): dated rule rows, the after-the-fact check, no cardinality in the rule table (Vivero Encina, sales order 520) · closed on (a) only, stays 3: rule content cold; written as order_role_type rows, Marcos's hat as "contractor", the split left out; (b) and (c) to retest
- [x] Q2 (b, c) · Ch 4 · rules beside facts · short, answered 11-08, stays 3: the dates cold (15 Dec passes); the max-per-order column endorsed, its costs seen but not the disagreeing rows or the check query
- [x] Q3 · Ch 3 · where stock is (facility XOR container) + lot · retest (3): the lot holds no product (Almazara Olivar, lot L-27) · stays 3: no product on the lot cold, items right; the lot's creation and quantity missed, (c) missed the two copies disagreeing
- [x] Q4 · Ch 2 · party relationship + type · retest (3): the direction per type, the agent (Viajes Brisa) · scored on (a) only, 3 → 2: employment, customer, supplier ✓; the agent a "contractor" again, Pedro's contact aimed at us
- [x] Q5 · Ch 3 · one typed table vs one entity per kind · gap (level 2): its cost (Tinta Roble) · short version, stays 2: the substitute's arrow reversed, no quantity; shared nullable columns taken for a gain, named ends missed
- [x] Q6 · Ch 4 · the line: product, feature or neither, snapshot, ordered for · maintenance (last 4 on 10-30) (Informática Lince, order 530) · short, (a) only, 4 → 3: lines right, but "ordered for" was cued by the question and wouldn't have come unaided (owned up)
- [x] Q7 · Ch 3 · inventory item (serialized vs counted, status) · maintenance (last 4 on 10-28) (Ópticas Sauce) · short, answered 11-08, stays 4: one row per serial, the sprays split by status, status and facility unprompted
- [x] Distinctions for the round (practice.md): written 11-08, D19 (the hat or the standing role, from Q2) and Trap lines for Card 9 (Q5's reversed arrow) and D18 (Q6's labour); Q2 (b, c) reviewed when it comes back

## Question round 2026-11-08 (all seven on the phone, short)

All seven are written to paste into WhatsApp, short versions first, in
[docs/round-2026-11-08.md](docs/round-2026-11-08.md), with no keys. The keys are in the
Ch 2, Ch 3 and Ch 4 logs under "2026-11-08: question round, pending": **don't open those
before grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.

- [x] Q1 · Ch 2 · party relationship + type · gap (2): the agent cold, the contact's far end (Librería Faro) · stays 2: Norte a distributor and a customer (the agent missed again), the contact's far end fixed but its arrow reversed
- [x] Q2 · Ch 4 · the line · retest (3): ordered for cold, no column list (Floristería Lis, order 610) · 3 → 4: ordered for cold and unprompted, the why right; the price and the ribbon's quantity slipped
- [x] Q3 · Ch 3 · where stock is + lot · retest (3): the lot's own columns, the why cold (Quesería Valle, lot Q-12) · stays 3: both 11-07 misses fixed cold, but the items didn't point at the lot
- [x] Q4 · Ch 3 · estimated cost · retest (3): a component's row on the product, the total (Carpintería Haya) · 3 → 4: Burgos's labour on the product and the total 77, cold; slips: labour 40 for 30, a name column, the scope as a facility
- [x] Q5 · Ch 3 · one typed table vs one entity per kind · gap (2): its cost (Papelería Cobre) · stays 2: the row right cold (arrow and quantity), gains and the per-kind cost right; ours' cost missed again
- [x] Q6 · Ch 4 · amount or percentage · maintenance (last 4 on 10-28) (Herbolario Salvia, order 620) · 4 → 3: rows, base 70 and total 62 cold; the why not given
- [x] Q7 · Ch 2 · communication event + roles · maintenance (last 4 on 10-30) (Gestoría Llano) · stays 4: medium, persons and purpose cold, a case unprompted; the status not given
- [x] Distinctions for the round (practice.md): written 11-08, D22 (agent or distributor?), D15's Trap (Q4's facility scope), Card 1's Trap (Q1's distributor and reversed contact)

- [x] Next round (in round 2026-11-13, Q3): retest party role + role type (3) inside a relationship question: the dated `party_role` rows written beside the relationship rows, graded together, since each relationship points at them (the user's call, 2026-11-11)

## Question round 2026-12-03 (short)

All seven are in [docs/round-2026-12-03.md](docs/round-2026-12-03.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-12-03: question round,
pending": **don't open them before grading**. Read each answer back, grade, log and update the
trackers as usual, then tick here. Gaps: 12-02's misses; maintenance goes to the oldest 4s
(11-11, 11-11).

- [x] Q1 · Ch 4 · quotes (2) · retest: PRODUCT_QUOTE for their product, the price on the item, the request type by name, PROPOSAL vs PRODUCT_QUOTE (Imprenta Sauce) · 2 → 3: the type right by meaning ("quote for product"), PROPOSAL ✓, dates ✓, PREPARER ✓, price on the item ✓; receiver written as us ✗ (slip); request typed "request for product" ✗ (RFQ, second miss), request row stays 3
- [x] Q2 · Ch 4 · agreements: the agreement, its type and parties in roles (3) · retest: the type from our seat, roles that don't swap with the seat (Hotel Brisa, Lavandería Nube) · 3 → 4: PURCHASE from our seat, dates, relationship, the three roles ✓ cold; (b) SALES in their system, roles and dates unchanged, their relationship a customer one ✓
- [x] Q3 · Ch 2 · communication event + roles (3) · retest: the status, FACE_TO_FACE roles, scheduled → completed on one row (Gimnasio Roble) · 3 → 4: status ✓ at last, medium, ORGANIZER/ATTENDEE, purpose row ✓ cold; Marta and Pablo swapped ~ (blame shared)
- [x] Q4 · Ch 2 · case and work effort (3) · retest: rows not rules, the case's own status, the junction from both sides (Inmobiliaria Faro) · 3 → 4: case id on all three events, three junction rows, the case open, both sides of the why ✓ cold
- [x] Q5 · Ch 3 · where stock is + lot (3) · retest after 12-02's copy slips: container XOR facility, the lot on both rows, moving the crate (Quesos Valle, lot Q-31) · 3 → 4: XOR right on both rows, the lot on both, the crate move changes only C4 ✓ cold; kind and status left off ~
- [x] Q6 · Ch 3 · feature + applicability · maintenance (last 4 on 11-11) (Patinetes Volt, Volt 3) · holds 4: five types right, the dated swap, the why ✓ cold
- [x] Q7 · Ch 4 · where: contact mechanisms with a purpose, on the order and the line · maintenance (last 4 on 11-11) (Vivero Sauce, order 990) · holds 4: BILLING, two SHIPPING, DELIVERY_CONTACT, the why ✓ cold; unasked: typed a purchase order (misread)
- [x] Distinctions for the round (practice.md) · no new card: D30's Trap ("request for product" for RFQ, the request typed by who chose the lines); the swapped organizer, the receiver written as us and the purchase label on a sales order are misreads, no card
- [x] After the round (the user's call): card 7's mantra to carry the stock row's kind (serialized or not) and status (good…), left off on 12-02 and 12-03 · done: "physical stock, serialized or not, in a status, in one place"
- [x] Not tested this round: the request type alone (3; named inside Q1's b) · tested in round 2026-12-08b Q6, 3 → 4

## Question round 2026-12-10b (short)

Scope Ch 2 and Ch 3, seven gaps, no maintenance, all cold (the user's call). All seven are in
[docs/round-2026-12-10b.md](docs/round-2026-12-10b.md), short versions first, with no keys.
The keys are in the Ch 2 (Q1–Q3) and Ch 3 (Q4–Q7) logs under "2026-12-10b: question round,
pending": **don't open them before grading**. Read each answer back, grade, log and update
the trackers, then tick here.

- [ ] Q1 · Ch 2 · priority / status types (3) · retest (Náutica Bruma)
- [ ] Q2 · Ch 2 · type / fact / rule layers (3) · untested since October (Teatro Luna)
- [ ] Q3 · Ch 2 · organization type (3) · retest (Red Alma)
- [ ] Q4 · Ch 3 · category classification (3) · retest (Papelería Sur)
- [ ] Q5 · Ch 3 · market interest (3) · untested since October (Equipos Duna)
- [ ] Q6 · Ch 3 · variance (3) · untested since October (Mercería Arco)
- [ ] Q7 · Ch 3 · a kit priced as its own product (3) · retest (Jabones Lino)
- [ ] Distinctions for the round (practice.md)

## Question round 2026-12-10 (short)

Scope Ch 2 and Ch 3 (the user's call). All seven are in
[docs/round-2026-12-10.md](docs/round-2026-12-10.md), short versions first, with no keys.
The keys are in the Ch 2 (Q1, Q2, Q3, Q6) and Ch 3 (Q4, Q5, Q7) logs under "2026-12-10:
question round, pending": **don't open them before grading**. Read each answer back, grade,
log and update the trackers, then tick here. Five gaps and retests, then two maintenance on
the oldest 4s (2026-11-14).

- [x] Q1 · Ch 2 · party supertype (3) · another shot at the 4 (Hotel Balcón) · 3 → 4: the party and person rows, the missing link, cold
- [x] Q2 · Ch 2 · person details (2) · retest (Viajes Norte) · 2 → 3: passports under their citizenships, cold; the SINGLE row missing
- [x] Q3 · Ch 2 · party relationship + type (3) · retest (Bodega Alcor) · 3 → 4: the contact → the organization, Iker's row closed, cold
- [x] Q4 · Ch 3 · unit of measure + conversion (3) · untested since October (Semillas Vega) · 3 → 2: the diagnosis right, the fix still a unit per pack, no dimension
- [x] Q5 · Ch 3 · components level by level (3) · untested since October (Luces Nube) · 3 → 4: rows, the part's kind and the 60 tubes, cold
- [x] Q6 · Ch 2 · party role + role type (4) · maintenance (Estudio Palma) · holds 4: the three roles and the why, cold; the thru stored inclusive (effectivity)
- [x] Q7 · Ch 3 · price conditions (4) · maintenance (Cafés Brezo) · holds 4: rows and both prices, cold
- [x] Distinctions for the round (practice.md) · no new card: Traps on cards 1 (the status never written) and 6 (a sachet per product)
- [ ] Our rule that an organization contact ends at an ORGANIZATION_ROLE leaves out CUSTOMER (which sits outside it), so a customer company's contact breaks it: widen it? (the user's find, 2026-12-10)

## Question round 2026-12-09 (short)

Scope cards 1–16. All seven are in [docs/round-2026-12-09.md](docs/round-2026-12-09.md),
short versions first, with no keys. The keys are in the Ch 2 (Q1, Q6), Ch 3 (Q3, Q7) and
Ch 4 (Q2, Q4, Q5) logs under "2026-12-09: question round, pending": **don't open them
before grading**. Read each answer back, grade, log and update the trackers, then tick
here. Five gaps and retests, then two maintenance on the oldest 4s (2026-11-14).

- [x] Q1 · Ch 2 · person details (1) · retest: typed dated name and status rows, the old ones closed; a passport under each citizenship, and why (Clínica Rivera) · 1 → 2: dated rows ✓ cold, passports on the person again
- [x] Q2 · Ch 4 · addendum (3) · retest cold for 4: the target on each row, the draft now on the clause (Aguas Sierra, agreement 450) · 3 → 4: both targets held cold
- [x] Q3 · Ch 3 · feature prices add on top (3) · retest: the two totals computed, the add said (Ópticas Lince) · 3 → 4: both totals and the add, cold
- [x] Q4 · Ch 4 · quote (3) · retest: PRODUCT_QUOTE by name, valid thru exclusive, each item tied to its request item (Toldos Brisa) · 3 → 4: all three fixed, cold
- [x] Q5 · Ch 4 · applicability (3) · retest: the walk (date, customer role, product, the ship-to up to the region), the component written out (Conservas Mar, agreement 720) · 3 → 4: the whole walk, cold; the component not said
- [x] Q6 · Ch 2 · party relationship + type (4) · maintenance, last 2026-11-14: distributor channel, contact → the organization, the channel ended and a customer relationship started (Editorial Brújula) · 4 → 3: the contact reversed; the customer row seen from the start, better than the key
- [x] Q7 · Ch 3 · category rollup (4) · maintenance, last 2026-11-14: two parents, classified at the leaf only (Jardinería Olmo) · holds 4
- [x] Distinctions for the round (practice.md) · no new card: card 1's Trap (the contact and employment arrows); card 15 changed during the round (the addendum's text)

## Question round 2026-12-08b (short, no maintenance)

Second round of the day; scope cards 1–16; no maintenance (the user's call). All seven are in
[docs/round-2026-12-08b.md](docs/round-2026-12-08b.md), short versions first, with no keys.
The keys are in the Ch 2 (Q1–Q3), Ch 3 (Q4–Q5) and Ch 4 (Q6–Q7) logs under "2026-12-08b:
question round, pending": **don't open them before grading**. Read each answer back, grade,
log and update the trackers, then tick here. Three rows at 0, never tested, then four rows
at 3 that the first round didn't touch.

- [x] Q1 · Ch 2 · person details (0) · first test: dated typed names, marital status, passport under citizenship (Academia Norte) · 0 → 1: name and status overwritten, passport on the person
- [x] Q2 · Ch 2 · organization type (0) · first test: a leaf type each, hierarchy vs a table per kind and its cost (Asesoría Vela) · 0 → 3: leaves right (names shape-only), the cost half-said
- [x] Q3 · Ch 2 · priority / status types (0) · first test: on the relationship, current only, the dates win (Seguros Alba) · 0 → 3: right, but the wording leaned
- [x] Q4 · Ch 3 · category classification (3) · retest: primary on the link, the seasonal row's exclusive thru (Menaje Kaito) · stays 3: primary ✓, thru inclusive again
- [x] Q5 · Ch 3 · a kit priced as its own product (3) · retest: COMPONENT rows with quantities, the kit's own price, none on the link (Tés Monte) · stays 3: rows ✓, the reason missed
- [x] Q6 · Ch 4 · request type (3) · retest: RFQ and RFP by name, the type is what we ask (Hotel Brezo) · 3 → 4: both named, the why as the approach
- [x] Q7 · Ch 4 · agreement items (3) · retest: what each item sits in, the exhibit at the top (Cafés Molino, agreement 330) · 3 → 4: all parents right, the exhibit at the top; (b) the two-agreements step not said
- [x] Distinctions for the round (practice.md) · no new card: Traps on cards 5 (the seasonal thru inclusive) and 9 (the kit "costs more", price for cost); Q1–Q3 went into card 1 itself during the round (the user's call)

## Question round 2026-12-08 (short)

Scope cards 1–16. All seven are in [docs/round-2026-12-08.md](docs/round-2026-12-08.md),
short versions first, with no keys. The keys are in the Ch 4 (Q1, Q3, Q5, Q7), Ch 3 (Q2,
Q6) and Ch 2 (Q4) logs under "2026-12-08: question round, pending": **don't open them
before grading**. Read each answer back, grade, log and update the trackers, then tick here.
Gaps: the addendum (2), the inventory move (12-07b's miss), quote quantities, role vs
classification and agreement terms (back from rest); maintenance goes to the oldest 4s
(11-13, 11-14).

- [x] Q1 · Ch 4 · addendum (2) · retest: the target on each row (clause or agreement), a draft has no effective date (Lácteos Brisa, agreement 820) · 2 → 3: both targets named ✓ cold (missed twice before), draft and dates ✓, the new price component unasked ✓; the text old value only ~
- [x] Q2 · Ch 3 · inventory item (3) · retest: the move (update the old row, a new one at the new place), one status per row (Vivero Lirio) · 3 → 4: Zaragoza 41, Huesca 15, 4 damaged in Zaragoza ✓ cold, no dates, (b) ✓; the update in place implied, not said ~
- [x] Q3 · Ch 4 · quote (3) · retest: quantity on every item, PRODUCT_QUOTE, valid thru exclusive (Rótulos Faro) · stays 3: the quantity column and its why ✓ cold; 1 and 1 for 3 and 200 ✗ (blame shared), thru inclusive ~, PRODUCT_QUOTE unnamed ~, no request item links ~
- [x] Q4 · Ch 2 · role vs classification (3) · retest: four rows with their tables (party_role / party_classification), the test (Editorial Pino) · 3 → 4: rows, tables and dates ✓ cold, (b) ✓; the party not written on each row ~
- [x] Q5 · Ch 4 · agreement terms (3) · retest: what each term sits on, the cap's own dates (Cementos Roca, agreement 905) · 3 → 4: every row names what it sits on, types and dates ✓ cold, (b) ✓; orders for lines ~
- [x] Q6 · Ch 3 · feature prices add on top of the base · maintenance (last 4 on 11-13) (Colchones Vela) · 4 → 3: the four rows and HOTEL ✓ cold, applicability and the order line ✓; the totals (430, 490) and the add skipped ✗
- [x] Q7 · Ch 4 · the commitment · maintenance (last 4 on 11-14) (Hospital Arce) · holds 4: three rows and the open 50 ✓ cold, (b) the quantity ✓; the two needs on one line not said, the order-level reason ~
- [x] Distinctions for the round (practice.md) · no new card: Traps on cards 8 (the total), 14 (quantities 1 and 1, request item links) and 16 (a clause governs lines)

## Question round 2026-12-07b (short)

Second round of the day, a new session; scope cards 1–16. All seven are in
[docs/round-2026-12-07b.md](docs/round-2026-12-07b.md), short versions first, with no keys.
The keys are in the Ch 3 (Q1, Q6–Q7), Ch 4 (Q2–Q4) and Ch 2 (Q5) logs under "2026-12-07b:
question round, pending": **don't open them before grading**. Read each answer back, grade,
log and update the trackers, then tick here. Gaps: the product-to-product link (Q1 swapped in
for the addendum to stay cold, the user's call; the addendum waits for a later session), quote items, acceptance, applicability, the geographic boundary; maintenance
goes to the oldest 4s (11-13, 11-13). Role vs classification and agreement terms rest.

- [x] Q1 · Ch 3 · product-to-product link + direction per type (3) · retest: from/to per type, the from date, one incompatibility row (Pinturas Alba) · 3 → 4 (both rows): three rows, directions, quantity 2, the from date on each ✓ cold; (b) the reversed reading concrete ✓, the one-way rule apart from the quantity ~
- [x] Q2 · Ch 4 · quote item (3) · retest: terms on the quote or one item, the work-effort side (Talleres Vega) · stays 3: terms placed right and why ✓, work effort named ✓; the why of the arc missing, terms dated with the validity ✗, €35 slip
- [x] Q3 · Ch 4 · acceptance (3) · retest: the quote binds the vendor, the line keeps its own quantity and price (Hotel Mirador) · stays 3: the lines and the link ✓; "binds two parties" ✗, the 80-not-100 half unanswered
- [x] Q4 · Ch 4 · agreement applicability (3) · retest: the product row per program, none = no limit, the ship-to walk (Harinas Lince) · stays 3: the product row ✓ (watch fixed), none = no limit ✓; €14 not written, the walk half (no ship-to walk, customer, date)
- [x] Q5 · Ch 2 · geographic boundary (3) · retest: the direct town link when a postal code crosses towns (Mensajería Rayo) · 3 → 4: the direct Robledo link and why ✓ cold; association rows only implied (shared blame)
- [x] Q6 · Ch 3 · inventory item · maintenance (last 4 on 11-13) (Electro Delta) · 4 → 3: TV rows per serial and status in place ✓; the kettle move skipped (no 20, no Castellón row) ✗, damage on the wrong TV; (b) stale links ✓, history in the movements ~
- [x] Q7 · Ch 3 · product good/service · maintenance (last 4 on 11-13) (Cerrajería Llave) · holds 4: good, asset, feature ✓ cold; the call-out a service once the word was explained (shared blame); (b) "we don't sell it" ✓, "count" as a product test ~
- [x] Distinctions for the round (practice.md) · D32 (who the quote binds), D33 (product or work effort on a quote item); Traps on cards 7, 14, 16 and D4

## Question round 2026-12-07 (short)

Scope cards 1–16 (the user’s call). All seven are in [docs/round-2026-12-07.md](docs/round-2026-12-07.md),
short versions first, with no keys. The keys are in the Ch 2 (Q1), Ch 4 (Q2–Q5) and Ch 3
(Q6–Q7) logs under "2026-12-07: question round, pending": **don’t open them before
grading**. Read each answer back, grade, log and update the trackers, then tick here. Gaps:
12-03b’s two rows at 2, the quote type, two rows at 3 since October; maintenance goes to the
oldest 4s (11-11, 11-11). Asked in the user’s order: Q3, Q4, Q5, Q1, Q2, Q6, Q7.

- [x] Q1 · Ch 2 · role vs classification (3) · retest: classification points to no one, a role faces another party (Imprenta Nube, Papelería Sol) · stays 3: the sort ✓ cold, the rules that hang on a role ✓; roles called "party type" ✗, no rows ✗, the test tied to us ~
- [x] Q2 · Ch 4 · one order for both directions (3) · retest: the doubled children, the order kind on the supertype (Ferretería Alba) · 3 → 4: the doubled links and doubled changes, the order kind ✓ cold
- [x] Q3 · Ch 4 · addendum (2) · retest: the arc, created vs effective, no effective date = a draft, the agreement row untouched (Cafés Molino, agreement 310) · stays 2: dates, draft, old value, (b) ✓ cold; neither row names clause 2 or agreement 310 ✗ (second time)
- [x] Q4 · Ch 4 · agreement terms (2) · retest: the cap’s own dates, rebate an incentive, a missing type a new lookup row (Envases Lumen, agreement 470) · 2 → 3: the three 12-03b misses fixed cold, (b) ✓; no row says what it sits on ✗, audit under FINANCIAL ~, cap thru year slip. Card 16: add "no type fits → a new term_type row" to the key with the distinctions
- [x] Q5 · Ch 4 · quotes (3) · retest: PRODUCT_QUOTE by name, the receiver the other party, quantity on the item, PROPOSAL vs PRODUCT_QUOTE (Muebles Roble, Hostal Brisa) · stays 3: PRODUCT_QUOTE, issuer and receiver, (b) ✓ cold; one item, no quantity ✗ (second time), the tables missing, thru not exclusive ~
- [x] Q6 · Ch 3 · feature interaction · maintenance (last 4 on 11-11) (Bicis Ribera, E2) · holds 4: rows, direction, null product, the why ✓ cold; "clashing" for INCOMPATIBILITY (card 6 taught it: card fixed, names count from now); no dates on the table ✗
- [x] Q7 · Ch 3 · base prices compete, most specific wins · maintenance (last 4 on 11-11) (Patines Sur, Rueda 80) · holds 4: 100, 110, 105 and most specific wins ✓ cold; the why thin ~
- [x] Distinctions for the round (practice.md) · no new card: Traps on cards 14 (quote item quantity), 15 (the addendum's target, twice), 16 (terms without what they sit on; no type fits → add one, also in the key) and D14 (roles labelled party type); cards 6 and 9 name their type rows

## Question round 2026-12-03b (short, cold)

The second round of the day, at the user's request: seven first tries on rows never graded,
card 3 included, so no gaps or maintenance this time. All seven are in
[docs/round-2026-12-03b.md](docs/round-2026-12-03b.md), with no keys. The keys are in the Ch 4
(Q1–Q5) and Ch 2 (Q6–Q7) logs under "2026-12-03: second round, pending": **don't open them
before grading**. Read each answer back, grade, log and update the trackers, then tick here.

- [x] Q1 · Ch 4 · agreement items (0) and applicability (0) · cold (Aceites Olivar, agreement 410) · both 0 → 3: the outline right but the exhibit nested under delivery; no product applicability rows; delivery typed payment due (unasked)
- [x] Q2 · Ch 4 · addendum (0) · cold (Panadería Trigo, agreement 520) · 0 → 2: rows and the why ✓; no arc, no effective dates, no draft; the agreement row copied for an extension not yet agreed
- [x] Q3 · Ch 4 · agreement terms (0) · cold (Transportes Cierzo, agreement 630) · 0 → 2: payment and the cumulative cap ✓; the cap dated all year, rebate as a penalty, no-compete left out
- [x] Q4 · Ch 4 · pricing programs (0) · cold (Lácteos Nevada, agreement 740) · 0 → 3: the program link, null = list, reuse ✓; how only the school gets it not said (the 5% as 1 a copy slip)
- [x] Q5 · Ch 4 · agreement to order (0) · cold (Ferretería Roca, agreement 850) · 0 → 3: the view and the stored program ✓; 1201 placed before the agreement missed, no verdicts
- [x] Q6 · Ch 2 · card 3: facility vs postal address (1) · cold (Logística Cumbre) · 1 → 3: containment and the contact links ✓; roles without facility or dates; the why half-made
- [x] Q7 · Ch 2 · card 3: geographic boundary (0) · cold (Seguros Brisa) · 0 → 3: many parents and the recursive walk ✓; the address linked to the code only, the why missed
- [x] Distinctions for the round (practice.md) · D31 (the clause's reach or the price's condition); the rest to the Traps of cards 3, 15 and 16

## Question round 2026-12-02 (short)

All seven are in [docs/round-2026-12-02.md](docs/round-2026-12-02.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-12-02: question round,
pending": **don't open them before grading**. Read each answer back, grade, log and update the
trackers as usual, then tick here. Gaps: 11-22's misses plus one gentle agreements question;
maintenance goes to the oldest 4s (11-10, 11-11).

- [x] Q1 · Ch 4 · requests: typed by what it asks (3) · retest: the type written, RFP vs RFQ the right way round (Hotel Mirador) · stays 3: RFP ✓, dates ✓, the why the right way round ✓ cold; RFQ not named in (b)
- [x] Q2 · Ch 4 · quotes (3) · retest: PROPOSAL, issuer and receiver as columns only, no invented type (Estudio Cobalto) · 3 → 2: columns ✓, exclusive thru ✓, PREPARER ✓; PRODUCT_QUOTE for our plan ✗, "quote for information" again ✗; the quote item on a work effort ✓ (unasked)
- [x] Q3 · Ch 4 · agreements: the agreement, its type and parties in roles (0) · first test; ask whether type names count before grading (Cafés Lumbre) · 0 → 3: dates, relationship, three role rows ✓ cold; no agreement type ✗; (b) more than two parties ✓
- [x] Q4 · Ch 2 · communication event + roles (3) · retest: purpose row on a type, medium apart from roles, what differs by medium (Clínica Lirio) · stays 3: medium, roles, purpose row ✓ cold; no status ✗; (b) the new event row unsaid ~
- [x] Q5 · Ch 2 · case and work effort (3) · retest: FK on the event to its case, the many-to-many junction and its why, the case status (Seguros Olmo) · stays 3: FK and junction ✓ cold; no rows written, the event's status for the case's ✗, the why one-sided ~
- [x] Q6 · Ch 4 · amount or percentage · maintenance (last 4 on 11-10) (Ferretería Lumbre, order 960) · holds 4: both rows, €11 and the why ✓ cold; "shipping and delivery" for SHIPPING_AND_HANDLING (a watch)
- [x] Q7 · Ch 3 · where stock is + lot · maintenance (last 4 on 11-11) (Vinos Roca, lot R-12) · 4 → 3: the lot and P7's row ✓, (b) ✓; the Logroño row given both P7 and the store ✗, no lot on it ✗
- [x] Distinctions for the round (practice.md) · no new card: D30's Trap (our plan typed PRODUCT_QUOTE), card 4's Trap (the event's status for the case's, the junction from one side); card 7 untouched (Q7 a copy slip, the user said)
- [x] The user's questions after Q1, to answer once the round is done (not before: they could spoil later questions): (1) what does a request item carry, beyond its link to a need? (2) the user's restatement: neither request type names a product, the difference is how we want the need solved (the approach); check it

## Question round 2026-11-22 (short)

All seven are in [docs/round-2026-11-22.md](docs/round-2026-11-22.md), short versions first,
with no keys. The keys are in the Ch 2 and Ch 4 logs under "2026-11-22: question round,
pending": **don't open them before grading**. Read each answer back, grade, log and update the
trackers as usual, then tick here. The gaps follow 11-21's plan; maintenance goes to the
oldest 4s (11-08). Responding parties go first, so no earlier talk spoils them.

- [x] Q1 · Ch 4 · requests: who it went to (3) · cold retest: why per-supplier items break, ORIGINATOR by name (Hotel Pinar, request 22) · 3 → 4: both rows and (b) cold; "requester" for ORIGINATOR (a watch)
- [x] Q2 · Ch 4 · requests: typed by what it asks, items carry needs (3) · retest: the type's why, the quantity column, the response date on the request (Gimnasio Roble) · stays 3: quantity and response date ✓ cold; type unwritten, RFQ and RFP swapped (feedback after the round)
- [x] Q3 · Ch 4 · quotes (2) · retest: the exclusive thru, PRODUCT_QUOTE named and why (Muebles Haya) · 2 → 3: the exclusive thru ✓ cold at last, PRODUCT_QUOTE and why ✓; a "quote for information" invented, issuer and receiver doubled as roles
- [x] Q4 · Ch 4 · sales tax (2) · retest: the most specific rate within a place said, the general rate on every line, the adjustment rows (Librería Faro, order 930) · 2 → 4: four adjustment rows, 7 and 3, the rule said, all cold; "tax rate" for SALES_TAX
- [x] Q5 · Ch 2 · communication event + roles (3) · retest: medium, status, purpose type (Agencia Viento) · stays 3: medium and status ✓ cold; purpose "planning" not a named type, roles written as the medium (unasked), (b) half
- [x] Q6 · Ch 2 · case and work effort · maintenance (last 4 on 11-08) (Telecom Ría) · 4 → 3: case, roles and the event-effort junction ✓ cold; events joined to the case by a junction (an FK on the event), the junction's why one-to-many only
- [x] Q7 · Ch 4 · the line: product, feature or neither, ordered for · maintenance (last 4 on 11-08) (Pastelería Miel, order 940) · holds 4: all three lines and ordered for cold; (b) ✓
- [x] Distinctions for the round (practice.md) · D29 REQUESTER or ORIGINATOR, D30 request type or quote type; Card 4's mantra for Q6

## Question round 2026-11-21 (short)

All seven answered and graded 11-21.

All seven are in [docs/round-2026-11-21.md](docs/round-2026-11-21.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-11-21: question round,
pending": **don't open them before grading**. Read each answer back, grade, log and update the
trackers as usual, then tick here. The gaps follow 11-20's plan; maintenance goes to the
oldest 4s (11-08).

- [x] Q1 · Ch 4 · requests: typed by what it asks, items carry needs (2) · retest: RFQ vs RFP, the quantity on the item (Escuela Brisa) · 2 → 3: both types cold, the item carries the need; no quantity column again, the answers-due date on the item, the why half (who picks the product)
- [x] Q2 · Ch 4 · requests: who it went to (2) · retest: responding parties, not items; the mechanism and date sent (Taller Sierra, request 15) · 2 → 3, capped (not cold after Q1's talk): both rows ✓, Lucía a role ("sender" for ORIGINATOR); (b) repetition ✓, the comparison unsaid
- [x] Q3 · Ch 4 · quotes (2) · retest: the type, the exclusive thru; we are the issuer (Pinturas Vega) · stays 2: PROPOSAL and the direction ✓; thru inclusive again; (b) PRODUCT_QUOTE unnamed, who chose the lines unclear
- [x] Q4 · Ch 4 · sales tax (2) · retest: a boundary on every rate, most specific within a place, places add (Tienda Valle, order 910) · stays 2: boundaries ✓, places add ✓, the oil 2 + 1 ✓; the pan's 6 dropped, the within-place rule unsaid, no adjustment rows
- [x] Q5 · Ch 4 · requirements: the need (3) · retest: the description on the requirement, not the subtype (Clínica Norte) · 3 → 4: the description on the requirement cold, every value placed; roles: "keyer" for REQUESTER, no from date (a watch on the roles row)
- [x] Q6 · Ch 2 · communication event + roles · maintenance (last 4 on 11-08) (Seguros Delta) · 4 → 3: roles and (b) ✓ cold; the medium left off, no status, the purpose as free text
- [x] Q7 · Ch 3 · estimated cost · maintenance (last 4 on 11-08) (Velas Luna) · stays 4: rows, arc and organization scope ✓ cold; slips: the sum 3 for 4.00, no from dates, "price" for cost
- [ ] Distinctions for the round (practice.md) · Q4: no card, the rule is on card 11's mantra (the user's call); the pan losing its place's general rate goes to card 11's Trap

## Question round 2026-11-20 (short)

All seven answered and graded 11-20.

All seven are in [docs/round-2026-11-20.md](docs/round-2026-11-20.md), short versions first,
with no keys. The keys are in the Ch 4 log under "2026-11-20: question round, pending":
**don't open it before grading**. Read each answer back, grade, log and update the trackers
as usual, then tick here. Requests and quotes capped at 3, card 14 closed (the 11-18 plan).

- [x] Q1 · Ch 4 · requests: typed, items carry needs, who it went to (0) · first test (Hostal Ola) · 0 → 2 both rows: RFP for prices, the suppliers as items, not responding parties; the tie to the need ✓
- [x] Q2 · Ch 4 · quotes: issuer, receiver, validity, the item answers the request item (0) · first test; retest party column vs role row, one party in two hats (Colchones Duna) · quote 0 → 2 (thru not exclusive, no type), item 0 → 3; two hats on Sara ✓, the column-vs-role why ✓
- [x] Q3 · Ch 4 · acceptance (0) · first test; retest the as-of test written out (PO 870) · 0 → 3: the link and the copied price ✓, the as-of test cold ✓; the dates not filled in
- [x] Q4 · Ch 4 · requirements: the need (3) · retest: the quantity, the description, a role holder is a party, not the facility (Granja Prado) · stays 3: the quantity ✓ at last, the barn a facility ✓; the description on the subtype again, OWNER cued by (b)
- [x] Q5 · Ch 4 · sales tax (3) · retest: the rates, the order date, the stored percentage (Librería Cumbre, order 880) · 3 → 2: no boundary on the rates, the novel taxed 7 + 3 (stacked, not the most specific); the order date and the copy ✓
- [x] Q6 · Ch 4 · item association · maintenance (last 4 on 11-04) (Deportes Cima, order 890) · stays 4: rows and no quantity cold; "product association" again
- [x] Q7 · Ch 4 · adjustments as typed rows · maintenance (last 4 on 11-04) (Cerámica Alba, order 900) · stays 4: all cold
- [ ] Distinctions for the round (practice.md)

## Question round 2026-11-18 (short)

All seven answered and graded 11-18.

All seven are in [docs/round-2026-11-18.md](docs/round-2026-11-18.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-11-18: question round,
pending": **don't open those before grading**. Read each answer back, grade, log and
update the trackers as usual, then tick here. Requests and quotes (card 14) left out: the
user is still studying it (the user's call, 2026-11-18).

- [x] Q1 · Ch 4 · requirements: the need (2) · retest cold: INTERNAL, creation date, reason, the facility and its why (Panadería Sol) · 2 → 3: all cold ✓; quantity dropped again, the bakery made REQUESTER (unasked)
- [x] Q2 · Ch 4 · scoped roles (3) · retest: every hat the scenario names, BILL_TO from "pays", TAKEN_BY us, the party on each line role (Imprenta Luz, order 840) · 3 → 4: every hat cold ✓; (b) right for "on the order" as worded (regraded after pushback, Claude's wording)
- [x] Q3 · Ch 4 · requirements: desired features (3) · retest: the model is the product, not a feature; the facility (Bicis Monte) · 3 → 4: all cold; "part of the product" ~
- [x] Q4 · Ch 4 · terms (3) · retest the why: in the price now? (a money-shaped term, a percentage adjustment) (Talleres Brío, PO 850) · 3 → 4: rows and the effect test cold; the type name ~
- [x] Q5 · Ch 4 · requirements: roles and status (3) · retest: roles dated, why no rollup (Colegio Sierra) · 3 → 4: roles dated cold, the why cold; who records the parent's status unsaid ~
- [x] Q6 · Ch 2 · move vs typo; shared mechanism · maintenance (last 4 on 11-04) (Seguros Faro) · stays 4: all cold; the shared fix reaching both parties unsaid ~
- [x] Q7 · Ch 3 · reorder guideline · maintenance (last 4 on 11-04) (Farmacias Olmo) · stays 4: all cold
- [x] Distinctions for the round (practice.md): Q1's bakery as REQUESTER added to D10's Trap; no new card (the other misses are slips or wording)

## Question round 2026-11-16 (short)

Written 11-16, saved for the next session (the user switched to studying): start at Q1 with the short teach again, as it was never answered.

All seven are in [docs/round-2026-11-16.md](docs/round-2026-11-16.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-11-16: question round,
pending": **don't open those before grading**. Read each answer back, grade, log and
update the trackers as usual, then tick here.

- [x] Q1 · Ch 4 · requirements: the need (2) · reinforce: the facility, OWNER vs APPROVER, facility vs address (Clínica Vega) · stays 2: the taught bits right with help; INTERNAL, creation date, reason, the facility's why missing
- [x] Q2 · Ch 4 · requirements: roles and status (2) · retest: each row on its own requirement, no rollup (Museo Alba) · 2 → 3: rows on the right requirement, the room's row written; roles undated, the why missing
- [x] Q3 · Ch 4 · rules beside facts (3) · retest: the as-of reading, rules in force on the order date (Bodegas Cerro) · 3 → 4: rows and 801 cold; the order date named on a probe
- [x] Q4 · Ch 4 · requirements: desired features (3) · retest: must vs nice, the product picked later (Muebles Roble) · stays 3: must vs nice ✓; the model filed as a feature, the facility missing
- [x] Q5 · Ch 3 · price built from components (3) · retest: name the order line's column (Relojes Faro, order 820) · 3 → 4: rows and the line's price cold; the snapshot's why half re-read from the rule
- [x] Q6 · Ch 4 · terms · maintenance (last 4 on 11-03) (Café Duna, PO 830) · 4 → 3: rows cold, the why a unit test (money or not) instead of the effect on the cost
- [x] Q7 · Ch 2 · purpose (dated, within link) · maintenance (last 4 on 11-04) (Ferretería Norte) · stays 4: all cold
- [x] Distinctions for the round (practice.md): done 11-17 as Traps (D1, D28, the pricing card)
- Scoped roles (3, from 11-15 Q6) waits for the next round (spread: Q3 is on order parties) · in round 2026-11-18, Q2

## Question round 2026-11-15 (short)

All seven are in [docs/round-2026-11-15.md](docs/round-2026-11-15.md), short versions first,
with no keys. The keys are in the Ch 3 and Ch 4 logs under "2026-11-15: question round,
pending": **don't open those before grading**. Read each answer back, grade, log and
update the trackers as usual, then tick here.

- [x] Q1 · Ch 4 · requirements: the need (2) · reinforce, warm: role rows for the people named, the facility, one axis's filter on both designs (Hoteles Brisa) · answered 11-15, stays 2: role rows and the filter's cost ✓; Luis APPROVER for OWNER, the facility missing again
- [x] Q2 · Ch 4 · requirements: desired features (0) · first test: product optional, features must or nice (Fitness Norte) · answered 11-15, 0 → 3: features off the need and the why cold, the facility ✓; must vs nice missed
- [x] Q3 · Ch 4 · rules beside facts (3) · retest: the old rule row keeps its own from (Editorial Pino, salesperson) · answered 11-15, stays 3: the dated rows cold; the check read via row #1, not the rules in force on the order date
- [x] Q4 · Ch 4 · requirements: roles and status (0) · first test, roles warm after Q1: OWNER per part, a part's status not its parent's (Colegio Mar) · answered 11-15, 0 → 2: OWNER both ✓, undated; the refit's status on the lighting; the parent question unanswered
- [x] Q5 · Ch 3 · price built from components (3) · retest: the paid price on the order, not the components or the product (Cafeteras Lume) · answered 11-15, stays 3: the rows and the snapshot's why cold; the place only implied (the 365 given away by Claude's wording)
- [x] Q6 · Ch 4 · scoped roles · maintenance (last 4 on 11-03) (Viveros Norte, order 750) · answered 11-15, 4 → 3: BILL_TO and TAKEN_BY missing; the line mechanisms ✓ unasked
- [x] Q7 · Ch 4 · terms · maintenance (last 4 on 11-03) (Imprenta Duna, PO 760) · not asked: the user started a new round on 11-16; terms moved to round 2026-11-16 Q6, fresh scenario
- [x] Distinctions for the round (practice.md): D27 and D28, written 11-15

## Question round 2026-11-14 (short)

All seven are in [docs/round-2026-11-14.md](docs/round-2026-11-14.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-11-14: question
round, pending": **don't open those before grading**. Read each answer back, grade, log and
update the trackers as usual, then tick here.

- [x] Q1 · Ch 2 · party relationship + type (3), party role (3) · retest: the type by who sells to whom; our own role row; a role outlives a relationship (Cafés Tueste, Granja Alta and Ana) · answered 11-14, both 3 → 4: the types by who sells to whom and our own role cold; the role outlives the deal; Ana dated 2026-03-01 (slip)
- [x] Q2 · Ch 4 · requirements: the need (3) · retest: the facility on every row, the party through a role, the single column's cost (Clínica Arén) · answered 11-14, 3 → 2: the tags cold; no requirement roles (Sanz, Olmo), Gijón missing; (b) no filters, "columns" again
- [x] Q3 · Ch 4 · requirements: the commitment (3) · retest: the cap cold, on the line; one line, two needs (Colegio Faro, POs 410 and 415) · answered 11-14, 3 → 4: 200 and 100 on the lines cold; (b) the 50 free ✓, the library row not written (wording half Claude's)
- [x] Q4 · Ch 4 · rules beside facts (2) · retest cold: why not a column (two rule rows for one hat) (Imprenta Vela, bill-to) · answered 11-14, 2 → 3: the check and the why (per pair, not per hat) cold at last; the old row dated from 1 Mar 27
- [x] Q5 · Ch 3 · conditions (3) · retest: party type vs boundary, containment (Bicis Lezo, Donostia in Gipuzkoa) · answered 11-14, 3 → 4: boundary and party type cold, 446.50, containment applied
- [x] Q6 · Ch 3 · category rollup · maintenance (last 4 on 11-02) (Vinoteca Lía, gift box) · answered 11-14, holds 4: two parents and the exclusive thru cold; Christmas "primary" copied from row 1 (slip)
- [x] Q7 · Ch 4 · status · maintenance (last 4 on 11-03) (Librería Onda, order 720) · answered 11-14, holds 4: the four rows and backordered on 10 Feb cold; the fact wins
- [x] Distinctions for the round (practice.md): written 11-14, no new card (each mix-up already on one); Traps for D10 (Q2: no requirement roles) and D20 (Q4: the old rule row redated); card 13's Trap (Q2, written mid-round). Copy slips (Q1, Q6) get no card
- [ ] Next round: reinforce the need (2): requirement role rows for the people named, the facility on every row, one axis's filter on both designs (values, not columns); retest rules beside facts (3): the old rule row keeps its own from

## Question round 2026-11-13 (short)

All seven are in [docs/round-2026-11-13.md](docs/round-2026-11-13.md), short versions first,
with no keys. The keys are in the Ch 2, Ch 3 and Ch 4 logs under "2026-11-13: question
round, pending": **don't open those before grading**. Read each answer back, grade, log and
update the trackers as usual, then tick here.

- [x] Q1 · Ch 4 · requirements: the need, two independent tag sets · new (0) (Hotel Brezo, towels and a stage) · answered 11-13, 0 → 3: the two tags cold; the hotel as a party (a facility), the customer as a column (a role); (b) reworded, half the cost
- [x] Q2 · Ch 4 · requirements: the commitment · new (0) (Hotel Brezo, POs 95 and 97) · answered 11-13, 0 → 3: allocation vs promise cold; 100 for 80 (the cap)
- [x] Q3 · Ch 2 · party role + role type · retest (3): the dated role rows beside the relationships (Academia Lumen, Clara Vidal) · answered 11-13, stays 3: Clara's rows cold, ours missing, (b) loose; AGENT for SUPPLIER drops party relationship 4 → 3
- [x] Q4 · Ch 3 · inventory item · retest (3): a move updates quantity on hand in place, no dates (Ferretería Duna, screws 4×40) · answered 11-13, 3 → 4: updated in place, no dates, cold; the history in shipments
- [x] Q5 · Ch 4 · rules beside facts · reinforce (2) then fresh: the count in the check, why not a column (Taller Roble, order 700) · answered 11-13, stays 2: the check and flag right (warm); why not a column not known, given
- [x] Q6 · Ch 3 · PRODUCT + good/service · maintenance (last 4 on 11-01) (Jardines Musgo) · answered 11-13, holds 4: all cold, the pot a feature, the van an asset
- [x] Q7 · Ch 3 · feature prices add on top · maintenance (last 4 on 11-01) (Sillas Nogal) · answered 11-13, holds 4: 145 cold; TRADE called a geographic boundary (a party type)
- [x] Distinctions for the round (practice.md): written 11-13, D26 (which level does the value live at?, the user's grain idea from Q5); Traps for D10 (Q1), D20 (Q5), D22 (Q3). Was: include grain (the user's idea, Q5: a value lives at the level it describes; a per-pair max vs a per-hat total), unless a card already covers it

## Question round 2026-11-11 (all seven on the phone, short)

All seven are written to paste into WhatsApp, short versions first, in
[docs/round-2026-11-11.md](docs/round-2026-11-11.md), with no keys. The keys are in the
Ch 2, Ch 3 and Ch 4 logs under "2026-11-11: question round, pending": **don't open those
before grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.

- [x] Q1 · Ch 2 · party relationship + type · retest (3): agent → distributor keeps the channel (Bodegas Cerro, Vinos Ruta) · answered 11-11, 3 → 4: the distributor's channel row cold; the role rows not written (party role row)
- [x] Q2 · Ch 3 · where stock is + lot · retest (3): the lot on the item rows, no walk to cue it (Miel Sierra, lot H-03) · answered 11-11, 3 → 4: both items on H-03 cold; dates put on the items and the move versioned them (inventory item 4 → 3)
- [x] Q3 · Ch 4 · rules beside facts · retest (3): pick the check, not the column; block vs flag both sides (Taller Roble, order 670) · answered 11-11, 3 → 2: the count's check not named and no reason against the column; block's both sides ✓ (reinforce next round)
- [x] Q4 · Ch 3 · feature + applicability · retest (3): STANDARD vs OPTIONAL cold (Bicis Ría, Ría 7) · answered 11-11, 3 → 4: all four types right, the default read off the type
- [x] Q5 · Ch 4 · contact mechanisms on the order and the line · retest (3): every line its SHIPPING row; a move repoints the link (Papelería Arce, order 680) · answered 11-11, 3 → 4: line 2's SHIPPING row and the repointed link cold; the placing phone's purpose said "contact"
- [x] Q6 · Ch 3 · feature interaction · maintenance (last 4 on 10-31) (Ópticas Brisa) · answered 11-11, holds 4: rows, direction and scope cold; INCOMPATIBILITY named "clashing (interoperability)"
- [x] Q7 · Ch 3 · base prices compete · maintenance (last 4 on 11-01) (Kayaks Delta, K2) · answered 11-11, holds 4: 740 and 800 cold, "they compete by how specific they are"
- [x] Distinctions for the round (practice.md): written 11-11, D25 (date the row or update it?, from Q2) and D20's Trap (Q3's rule in `order_role_rule`)

- [x] Next round (in round 2026-11-13, Q4 and Q5): reinforce rules beside facts (2) through 4.5's count check and its seed order 12571, then a fresh question; retest inventory item (3): a move updates quantity on hand in place, no dates on the item

## Question round 2026-11-10 (all seven on the phone, short)

All seven are written to paste into WhatsApp, short versions first, in
[docs/round-2026-11-10.md](docs/round-2026-11-10.md), with no keys. The keys are in the
Ch 2, Ch 3 and Ch 4 logs under "2026-11-10: question round, pending": **don't open those
before grading**. When the answers come back, read each one back, grade, log and update the
trackers as usual, then tick here.

- [x] Q1 · Ch 2 · party relationship + type · gap (2): the agent cold, the contact's arrow, agent → distributor + customer (Hostal Roca, Viajes Duna) · asked live 11-10, 2 → 3: the agent and the contact's arrow cold; (b) the customer row ✓, the distributor's channel row missed
- [x] Q2 · Ch 3 · where stock is + lot · retest (3): the item → lot link cold, the recall walk (Conservas Brava, lot T-08) · asked live 11-10, stays 3: the walk cold, the lot left off the item rows again
- [x] Q3 · Ch 3 · one typed table vs one entity per kind · gap (2): ours' cost cold (Ferretería Pino) · asked live 11-10, 2 → 3: nullable type-only columns cold; from/to said as naming, not meaning per type
- [x] Q4 · Ch 4 · rules beside facts · retest (3): cardinality as its own check, flag don't block (Imprenta Sol, order 640) · asked live 11-10, stays 3: no count in the rule table cold; the column back on the menu, no pick, (b) one-sided
- [x] Q5 · Ch 4 · amount or percentage · retest (3): the why cold (Joyería Plata, order 650) · asked live 11-10, 3 → 4: rows, base and the why cold
- [x] Q6 · Ch 3 · feature + applicability · maintenance (last 4 on 10-31) (Muebles Olmo, Olmo 3 sofa) · answered 11-11, 4 → 3: legs, fabrics and the footstool cold; cushions OPTIONAL for STANDARD
- [x] Q7 · Ch 4 · contact mechanisms on the order and the line · maintenance (last 4 on 11-01) (Café Norte, order 660) · answered 11-11, 4 → 3: order rows, line 1 and the phone cold; line 2's shipping missed, (b) the old link kept
- [x] Distinctions for the round (practice.md): D23 required/standard/optional, D24 change the link or the address; Q1 and Q4 added to D22's and D20's traps

## Comparisons (`comparisons/`, kept apart from the chapters)

- [x] 01 Vendor Price Catalog: source and comparison drafted (2026-11-05)
- [x] 01 Vendor Price Catalog: overview and `EXERCISES.md` started, Q1 (Understand) asked (2026-11-05)
- [ ] 01 Vendor Price Catalog: continue the questions, climbing to Analyze and Evaluate
- [ ] 01 Vendor Price Catalog: settle the open questions in `COMPARISON.md` §5 with the user

## Vol 1: A Library of Universal Data Models for All Enterprises

Chapter titles are from memory; verify them against the book's table of contents.

- [ ] Ch 01: Introduction (read only; key conventions go into README notation)
- [ ] Ch 02: People and Organizations *(figures 2.1–2.13 built; exam done; practice trimmed 2026-10-09 to three submodels, ~3 h each)*
  - [ ] Submodel 1: parties, roles and relationships (reinforce specific vs generic relationships, still 2 on 2026-10-21: the deciding factor is how many kinds; Q13 (the CRM) asked, unanswered, opens the next session; recall relationship naming + 2 rows, scenario, doc entry) · 2026-10-27 Colmena: generic for kinds that keep coming, the view through the roles, the fee as a dated child, cold: specific vs generic 3 → 4
  - [ ] Submodel 2: contact mechanisms (non-solicitation closed at 3 on 2026-10-12; next: exercise 3a (Q3 asked, unanswered), scenario, doc entry) · 2026-10-27 Bodega Sierra: the shared move cold; retest why a typo is fixed in place, and a purpose on one party's link · 2026-10-28 Lumen: the typo's why and a purpose per party's link, cold (both rows 3 → 4)
  - [ ] Postal addresses, facilities and geography (Figs 2.8, 2.11): parked 2026-10-09 by the user's choice; practise them with Shipments
  - [ ] Submodel 3: communication events and case (case vs work effort at 4 cold on 2026-10-21; event role → party, not party role, back to 2 the same day, self-caught, then 4 cold in a later session (Q12); 2026-10-25 FitZone round: work efforts on the event and event roles cold again, a one-call clerk made a case stakeholder ~, how the case ends (status, no thru) not given: retest it; scenario, doc entry) · 2026-10-26 Hostal Lumbre: the end as a status cold (closed), the new event onto the open case missed: retest · 2026-10-27 Óptica Clara: the e-mail onto the open case cold, case row 3 → 4
  - [ ] Confirm PERSON NAME → PERSON NAME TYPE optionality against the book
  - [ ] Try enforcing non-overlapping from/thru periods (exclusion constraint with `btree_gist`; check PGlite support)
  - [ ] **Decided 2026-10-23 (Ch 4 NOTES, point 5): one `role_type` table with a `scope` column for all 18 role-type lookups (Ch 2's facility, communication event and case ones included), plus a scope check per role table; do it in Ch 4's refactor.** History: refactor `role_type` into a ROLE TYPE supertype with a PARTY ROLE TYPE subtype once another role-type subtype appears (see NOTES, Fig 2.4). Triggered 2026-10-18: Ch 4's ORDER ROLE TYPE, then ORDER ITEM ROLE TYPE (Fig 4.5), REQUIREMENT, REQUEST and QUOTE ROLE TYPE (Figs 4.9–4.11), AGREEMENT ROLE TYPE (Fig 4.12), then Ch 5's SHIPMENT RECEIPT ROLE TYPE (Fig 5.4) and ITEM ISSUANCE ROLE TYPE (Fig 5.5): nine role-type lookups now, each its own table (more since: Ch 6's work effort and timesheet role types, Ch 7's INVOICE ROLE TYPE and BILLING ACCOUNT ROLE TYPE, Ch 7 NOTES point 8); Ch 4 NOTES, points 5 and 15, decide at its overview (statuses went the other way: Ch 2's shared `status_type`)
- [ ] Ch 03: Products *(Figs 3.1–3.6 built and confirmed by 2026-10-11; submodel 1 exam done 2026-10-12)*
  - [ ] Submodel 1: product definition, categories, identification (Figs 3.1–3.3): exam done 2026-10-12; reinforce 2026-10-14: classification 2 → 3 and market interest neighbourhood done (both await the user's OK to close); paused by the user's choice to build mental models for submodels 2–3 first; 2026-10-25 Pedalia: two parents ✓ but classified under the parents again (rollup 2); still to do: rollup (classify at the most specific category only), good/service, identification neighbourhood, scenario, doc entry · 2026-10-26 Librería Faro: Crime left out as "same subtree" (2): retest same subtree ≠ containment cold · 2026-10-27 Ferretería Roble: same subtree ≠ containment cold, rollup 2 → 4
  - [ ] Submodel 2: product features (Fig 3.4): walk-through and questions 2026-10-14, all three rows at 3; parked before the neighbourhood question (asked, unanswered); 2026-10-24: "not sold but part of something = feature", the 10-19 slip back, feature row 3 → 2 (retest cold next session); question round Q5 the same day (Tostado: grind and valve, cold): feature and PRODUCT rows 2 → 3, the test cold on a later day for 4; 2026-10-25 Pedalia (frame size, kickstand, bell): all cold, feature and PRODUCT rows 3 → 4; still to do: neighbourhood + OK to close, scenario, doc entry
  - [x] Confirm Figs 3.2–3.4 against the book (2026-10-11): 3.3 now links to a `good` subtype table; 3.4's unit of measure is on DIMENSION only
  - [ ] Submodel 3: suppliers and inventory (Figs 3.5–3.6, built 2026-10-11): both figures walked through 2026-10-14 (rows at 2–3); 2026-10-15: concept session on qoh / balance / variance (in NOTES); next: recall 1, the K-17 lot question (asked, parked by the user), supplier and reorder to 3, neighbourhoods, scenario, doc entry · 2026-10-26 Nevada restocking: supplier rows and the Granada reorder cold, both rows 2 → 3 · 2026-10-27 Farmacia Ribera: reorder 3 → 4 (most specific, own words); the inventory item's location arc missed: retest · 2026-10-28 Vinoteca Duero: the location arc cold with its why (inventory item 3 → 4; neighbourhood left)
  - [x] Share the remaining Ch 3 figures (2026-10-16: Figs 3.7–3.11, the last of the chapter)
  - [x] Figs 3.7–3.11 transcriptions accepted (2026-10-16); doubtful readings moved to "Points to discuss after the overview" in NOTES
  - [x] Settle those 11 points (and Fig 2.14's point 1) against the book (2026-10-17): ten kept, point 11 merged the package and component rows
  - [ ] Overview discussion: `charge_kind` on discounts and surcharges (parked by the user 2026-10-17; base prices: mandatory, agreed), and Fig 2.14's bare event (its point 2)
  - [ ] Refactor candidates from the pricing walk-through (NOTES, point 1; no change until the user agrees): charge kind on base prices, split `per_uom_id`, features in the "price a line" query, depth as a tie-break
  - [x] 3.9a vs 3.9b: build 3.9b, the one Fig 3.11 keeps (the user's choice, 2026-10-16)
  - [x] 3.10: built as 3.11 keeps it (GOOD's subtypes + a COMPONENT association type), on assumptions (2026-10-16); 3.10b's PART discussed, not built. Point 11 settled 2026-10-17: COMPONENT is the one row for packages and assemblies
  - [ ] Submodel 4: pricing and costing (Figs 3.7–3.8): built 2026-10-16 (ponders 15–19); doc draft and card 8 done; walk-through of 3.7 from the user's own model 2026-10-17, parked at the column review (next: the value columns, price and percent); still to do: finish 3.7, 3.8, exercises · 2026-10-26 Nevada (Lucía): 310 cold, base competition and feature prices at 4
  - [ ] Submodel 5: product associations and parts (Figs 3.9–3.10): built 2026-10-16 (ponders 20–23); doc draft and card 9 done; walk-through of 3.9b from the user's own model 2026-10-17, paused at the substitute's direction (a/b/c); 2026-10-21 random recall: Q11 (A and B substitute each other) answered later that day, direction 2 → 3 (the why after a follow-up); 2026-10-24 Spokes: BOM rows and the explosion at 4 cold, BOM row 1 → 3 (`good_kind` left); question round Q3 the same day (Greenleaf compost substitute): the dated link and the direction 2 → 3; 2026-10-25 Molina: `good_kind` 1 (never drilled; taught, card 9 updated); still to do: finish 3.9b, `good_kind` retest cold, exercises · 2026-10-26 Mecha: `good_kind` 1 → 3 cold, build vs package per row to retest · 2026-10-27 Panal: kinds cold again; build vs package per row (the child's kind) missed again: retest · 2026-10-28 Jabonería Clara: rows sorted build / package cold, `good_kind` named cold; the child's (not the parent's) only from an a/b choice: retest cold
  - [ ] Refactor candidate from the associations walk-through (NOTES, point 11; no change until the user agrees): give the seeded starter kit a base price
  - [x] New workflow catch-up (2026-10-16): cards 8–9; doc drafts for Ch 3 submodels 1–5; architecture entries for Ch 2 and Ch 3; Core patterns gains a Ch 3 column and three patterns (rules as rows, exclusive arc, catalogue vs physical instance); question index and roadmap updated
  - [x] Doc drafts for Ch 2 postal addresses, facilities and geography (with its two pitfalls from item 49, roadmap row added) and communication events (the "learnt so far" notes regrouped into the seven sections; "To verify" kept) (2026-10-16)
  - [x] The other session told about the new rules (2026-10-16); it acknowledged with commit f361f95
  - [x] Ch 2: overall figure 2.14 shared (2026-10-16); transcribed with its "How it flows" (no SQL), two points to discuss
  - [x] Cards: a pattern card for P8 · catalogue vs physical instance (new in the doc's Core patterns) (2026-10-16)
  - [ ] Align the doc's Core patterns rows with cards P1–P8 at the overview
  - [ ] Ch 3 overview: the user's feedback on the points to discuss, the doc drafts and the cards; refactor from it; card pass (pattern cards, `npm run cards:anki`); then practice resumes
- [ ] Ch 04: Ordering Products *(Figs 4.1–4.17 shared and built 2026-10-18; overview done 2026-11-23; practice under way; refactor list: point 5's role_type fold still open)*
  - [x] Figs 4.1–4.3 (2026-10-18): 4.1 transcribed, not built (the book's straw man); 4.2 and 4.3 built; ponders 1–3; doc draft and card 10 for submodel 1
  - [x] Figs 4.4–4.6 (2026-10-18): 4.4 and 4.5 built and joined submodel 1 (Figs 4.1–4.5; card 10's heading grew); 4.6 built as submodel 2, order adjustments (card 11, doc draft); ponders 4–5 and submodel 2's 1–3
  - [x] Tables 4.3–4.7 (2026-10-18): the book's sample orders noted under Figs 4.2–4.4; 12560 dated and given Table 4.5's parties; purchase order A2395 seeded (as 2395)
  - [x] Figs 4.7–4.11 with Tables 4.9–4.14 (2026-10-18): 4.7–4.8 built as submodel 3 (order status, terms and item associations, card 12), 4.9 as submodel 4 (requirements, card 13), 4.10–4.11 as submodel 5 (requests and quotes, card 14); doc drafts for all three; Core patterns gains a status-history row; ponders 1–4, 1–4, 1–3
  - [x] Table 4.15 (2026-10-18): the book's quote lines on Fig 4.11; 35678 relinked to the RFP 38967; two new products (PC repair, Johnson black pen); point 22 revised
  - [x] Figs 4.12–4.13 with Table 4.16 (2026-10-18): built as submodel 6, agreements (card 15, doc draft); Core patterns gains Ch 4 examples on seven rows and a new pattern (amendment kept beside the original); ponders 1–5
  - [x] Figs 4.14–4.17 with Tables 4.17–4.19 (2026-10-18): 4.14–4.16 built as submodel 7, agreement terms and pricing (card 16, doc draft); 4.17 is the architecture figure (How it flows, architecture card, doc entry, MAP rewritten); Table 4.17 re-seeds 10002's items; Core patterns gains three patterns; ponders 1–5
  - [ ] Anki: card 10's note id changed with its figures (4.1–4.3 → 4.1–4.5): after re-importing, delete the old card 10 note
  - [x] Ch 4 overview (done 2026-11-23): the 40 points to discuss in NOTES (1–12 from Figs 4.1–4.6; 13–22: term value optional, status and term on order or item, shared status and term types, association sales-to-purchase only and without a quantity, the requirement's product line, Table 4.11's dates and 34988, who owns a part, Table 4.12's dates and types, Table 4.14's dates; 23–28: Table 4.16's 10002 against Ch 2's customer relationship, agreement subtypes as type rows, when a relationship-tied agreement may start, applicability with nothing of a kind, the addendum's arc and dates, an item inside an item; 29–40: 4.14–4.16 as their own submodel, the term kinds as TERM TYPE's top rows, Table 4.18's dates, AGREEMENT's thru date drawn mandatory, a cap and a discount at the same 1,000 reams, the pricing-program subtype table, Ch 3's queries reading agreement prices as list prices, Table 4.19's regions, the order-to-agreement view for sales lines only, 4.17's generic order parties (answers point 8), the commitment drawn to ORDER, what 4.17 leaves out). Point 2 gained Table 4.4's evidence, point 7 Table 4.7's, points 13–15 Fig 4.11's arcs and reused TERM TYPE
  - [ ] Pattern cards for the eight patterns new to Core patterns (specific lines beside a generic role; snapshot of an agreed value; typed rows instead of columns; status history; amendment kept beside the original; one more optional line, not a parallel entity; child dates inside the parent's; derived link instead of a foreign key), at the Ch 4 card pass
  - [x] Ch 4 overview started 2026-10-18. Orders submodel (Figs 4.1–4.5): points 1–9 settled and card 10's explode test done (2026-10-23). Order adjustments (Fig 4.6) overviewed on its own 2026-10-26: points 10–12, 42 (Table 4.8) and 43 settled, refactored, card 11 settled (explode test skipped at the user's call: practice will find the gaps). Order status, terms and item associations (Figs 4.7–4.8) overviewed 2026-10-29: points 13–17 all kept as built (term value nullable, one target per row, one shared lookup per kind, narrow association, no quantity); doc entry gained the whys; concepts walk-through done; card 12 kept, explode half ("on order or line" missed: drill it in practice). Requirements (Fig 4.9) started 2026-11-03: points 18–20 all kept as built (product on the product subtype, Table 4.11 read as 2001 with 34988 unparented, OWNER per requirement); doc entry edited 2026-11-13 (the product line's whys, OWNER per requirement, the role type as a scoped row of the shared ROLE TYPE); no refactor of its own (the role_type fold is on the Ch 4 refactor list); concepts walk-through done 2026-11-13 (cleared up: the commitment is an allocation of an order line to a need, not a weaker order; it exists only once both rows do). Card 13 left to the user's own review (no card review in the overview, the user's call 2026-11-13). Requests and quotes (Figs 4.10–4.11) overviewed 2026-11-17: point 21 kept (23498 in 2002, 38967 a request for proposal; its soft rule already built), point 22 changed (a soft rule for quotes issued before their request, built); doc entry fixed; walk-through done; card 14 settled, tracker rows at 0. Orders (Figs 4.1–4.5) closed 2026-11-23: points 6 and 8 settled (all subtypes kept; a parties view, option C), refactored (generic rows in Chs 4–8, line rules), type names count, Overview ticked. Agreements (Figs 4.12–4.13) and Agreement terms and pricing (Figs 4.14–4.16) points settled 2026-11-23: 23 changed (relationship 28), 24–28 kept; 29–34 kept but 31 (the cap ends with 10002); 35 changed (Ch 3 queries read list prices only), 36 kept, 37 changed (purchase lines too, agreement 70004), 41 changed (priced_under_agreement_item_id); architecture 38–40 settled. Walk-throughs sent as a phone doc (https://claude.ai/artifact/VRppfYKghVrmofqBgzQc9F). Next: the user's "didn't click" answers and type names, then tick Overview for 6, 7 and A, tracker rows at 0, card pass, re-import
  - [ ] Submodel 2 practice (order adjustments), started 2026-10-26: Q1 Harina Norte scored 3 (delivery typed SURCHARGE); 2026-10-27: recall 1 (2, delivery typed FEE), recall 3 (2, the 10% from the wrong base), Q2 sales tax (3), Q3 Llano columns (2, delivery FEE again, the line discount missed), R1 Olmo e-mail (3, all cold); card 11 gets the FLOUTS hook; rows typed 3, amount and percentage 3, tax 3. Next: retest the six cold (FLOUTS), the base before any adjustment, then the scenario and the doc entry · 2026-10-27 round Q1 Vivero Alba: six cold, delivery shipping, base cold (3); the rush typed MISCELLANEOUS: retest SURCHARGE, the base for 4 on a later day · 2026-10-28: recall 1 Floristería Brisa (the rush SURCHARGE, delivery, card FEE cold: typed rows 3 → 4); recall 2 Papelería Sol (the 10% taken after the line discount again: 1, amount and percentage 3 → 2); Q7 Tueste reinforce (the 100 base, total 93, unhinted; the why only "we decided": 2 → 3). Next: the base with its why and the amount as the total cold on a later day, then the scenario and the doc entry
  - [ ] **Next session (the user's call, 2026-10-23):** (1) ~~review the design reference entry *Orders, items and order parties*~~ done 2026-10-23; (2) points 10–40, submodel by submodel, each with its doc entry and card; (3) the refactor below. The user wants to think in orders first, so orders goes first.
  - [ ] Submodel 1 practice (started early, 2026-10-23): Q1–Q4 and three reinforces done; 2026-10-24 R1 (purchase order 9): order hats at 4 cold, roles row 2 → 3; R2–R4 (Greenleaf): SALESPERSON split at 4, END_USER missed; wheres 2 → 3; one order for both directions 2 → 3; 2026-10-25 order 31 (Ofisur): END_USER (one party two hats, and split) and the billing address cold, roles and wheres 3 → 4; next: the line and its children, Create, scenario, doc entry · 2026-10-26 order 77: the line row 3 → 2 (catalogue rows for order items, the one-off engraving a feature): reinforce the line first · 2026-10-27 recall 2 (Ciclos Brava): order items and the snapshot cold, the line row 2 → 3; ordered for (line to line) and the description line still to reinforce · 2026-10-28 recall 3 (Muebles Roca): ordered for line to line cold; the split into two sofa lines a guess (owned up; taught: units that differ split); retest when to split a line and the description line cold
  - [ ] **Ch 4 refactor list** (the running tab: add each agreed change as the overview settles it; NOTES holds the detail under each point's Outcome)
    - [x] Point 8 (2026-11-23, Chs 4–8; views `sales_order_parties`, `purchase_order_parties`, `order_item_ship_to` instead of comparison columns): generic all the way. Every order on `order_role`, `order_item_role` and the order and item contact-mechanism tables; drop the party and mechanism columns of 4.3 and 4.4 (whether they stay as a labelled comparison: confirm then)
    - [ ] Point 5: one `role_type` table with a `scope` column for all 18 role-type lookups (Ch 2's facility, communication event and case ones included), a scope check per role table; touches Chs 2 and 4–8
    - [x] Points 7 and 9 (order rules 2026-11-07, the line twin 2026-11-23): `order_role_rule` (order kind, role type, optional required standing role, from/thru) and its twin `order_item_role_rule`; two checks each; seed rows (purchase PLACED_BY and BILL_TO → INTERNAL_ORGANIZATION, SALESPERSON → EMPLOYEE or CONTRACTOR, …) and a bad row per check; neutral role type names · `order_role_rule` built 2026-11-07 on a worktree branch, merged into main 2026-11-11 (14 rules, two checks, four bad rows plus 12571's second bill-to); left: the line twin (waits for point 8) and the neutral role type names
    - [x] Point 6 (2026-11-23: all three empty subtypes kept, the user's call): `purchase_order_item` left with no column of its own after point 8; decide what the empty subtype becomes
    - [x] Point 12 (2026-10-26): `sales_tax_lookup` gets from/thru dates; seed a rate change; the tax query takes the rate as of the order date; the duplicate check becomes an overlap check; card 11's key
    - [x] Point 42 and 43 (2026-10-26): seed Table 4.8's four adjustments on order 12560 (the diskettes' discount stored as the 6.00 total, a recorded deviation); card 11's key: an amount is the total charged; point 43's convention (unit price before discounts, discounts as adjustments)
    - [x] Card 10 (2026-11-23, S, W and D; mantra kept as the user's): the new mantra, S and D led by the generic tables plus `order_role_rule`; the doc entry updated to match
    - [x] Point 23 (2026-11-23, B, built: relationship 28): seed a customer relationship ACME → ABC Corporation and link agreement 10002 to it; the strict relationship-parties check then passes the book's row
- [ ] Ch 05: Shipments *(Figs 5.1–5.8 shared and built 2026-10-18; ready for the overview)*
  - [x] Figs 5.1–5.3 with Tables 5.1–5.7 (2026-10-18): 5.1–5.2 built as submodel 1, shipments, items and status (card 17), 5.3 as submodel 2, shipments and orders (card 18); doc drafts for both; Core patterns gains a Ch 5 column and two patterns (item-to-item hand-over with its own quantity; plan beside the facts); ponders 1–5 and 1–4
  - [x] Fig 5.4 with Table 5.8 (2026-10-18): built as submodel 3, packages and receipts (card 19, doc draft); Table 5.8 re-seeds 1146, 1149 and 3485 (its "4800 (transfer)") and purchase order 300 follows; Core patterns gains a pattern (shortcut line checked against the path); ponders 1–5
  - [x] Share the rest of Ch 5's figures (2026-10-18: Figs 5.5–5.8 with Tables 5.9–5.11; 5.8 is the architecture figure)
  - [x] Fig 5.5 with Table 5.9 (2026-10-18): built as submodel 4, issuances and picklists (card 20, doc draft); ABC Subsidiary's stock with opening counts; the qoh = balance check; two stray labels read as leftovers; Core patterns gains a pattern (cached balance beside its movements); ponders 1–5
  - [x] Figs 5.6–5.7 with Tables 5.10–5.11 (2026-10-18): built as submodel 5, shipping documents and route segments (card 21, doc draft); DOCUMENT with a type hierarchy; CARRIER as a party role; FIXED ASSET and VEHICLE ahead of Ch 8; 9002 seeded as ours; ponders 1–5
  - [x] Fig 5.8 (2026-10-18): architecture, no SQL; How it flows; doc entry and the Ch 5 architecture card; Vol 1 MAP rewritten
  - [ ] Ch 5 overview, started 2026-12-05: reading doc for card 17 (https://claude.ai/artifact/WMusWkSUbhMNbTUMeUeCGz), points 1–10 waiting on the user's calls. The points to discuss in NOTES (44 in all; 27–44 from Figs 5.5–5.8: the stray labels, Table 5.9's 1,500 in 62002, the issuance's optionality, issuances only outward and from the ship-from site, the ninth role-type lookup, opening counts as variances, PICKLIST with no lines out, no arc on shipping documents, DOCUMENT TYPE beside the subtypes, 9002, Truck #1's shared run counted twice, the segment's optionality and number, CARRIER as a role, VEHICLE ahead of Ch 8, status times moved, 5.8's document line drawn the other way, 5.8's omissions as abbreviation; 1–26 below) (26 before Figs 5.5–5.8: optionality, the subtypes as type rows with ours/theirs flags, no facility, 4800's drop ship, the GOOD line optional, SHIPMENT STATUS's identifier, status types in Ch 2's table, Table 5.3's 4800 year, received vs delivered, what "in response to" may join, ORDER SHIPMENT's identifier, the text's "same place, same product" as checks, Table 5.5's 9200 line 3, ordered features as Ch 4's feature lines, which shipments fill which order lines, shipped features on the shipment line; 17–26: no line from package to shipment, Table 5.8's 4800 as 3485, Table 5.8 replacing our 1146 and 1149, the second 12901, 1146's diskettes in two packages, the receipt's optionality, the receipt's direct order line against ORDER SHIPMENT, receipts on incoming shipments only, SHIPMENT RECEIPT ROLE TYPE's own lookup, ORDER ITEM's attributes again)
  - [ ] Pattern cards for the four patterns new to Core patterns (item-to-item hand-over with its own quantity; plan beside the facts; shortcut line checked against the path; cached balance beside its movements), at the Ch 5 card pass
  - [x] Vol 1 MAP: Ch 5's section rewritten from Fig 5.8's How it flows and marked ✓ (2026-10-18): facilities sit on the route segment, not the shipment; hub table updated, DOCUMENT and FIXED ASSET rows added
  - [x] Check SHIPMENT RECEIPT and ITEM ISSUANCE link to INVENTORY ITEM (recalled 2026-10-15); add the qoh = balance data-quality query (Ch 3 NOTES, Fig 3.6 vocabulary). Both confirmed (Figs 5.4, 5.5) and the query added at Fig 5.5, over items with a receipt, an issuance or an opening count (2026-10-18)
  - [x] Ch 8: Fig 8.5 extends `fixed_asset` and `fixed_asset_type`, built early in Ch 5 for VEHICLE (Ch 5 NOTES, point 41). Done 2026-10-19: no change needed, Ch 5–6 already had every attribute and the subtypes as type rows
- [ ] Ch 06: Work Effort *(all figures shared and built 2026-10-19; overview next)*
  - [x] Figs 6.1–6.3b with Tables 6.1–6.5 (2026-10-19): 6.1–6.2 built as submodel 1, work requirements and roles (card 22), 6.3a as submodel 2, work effort generation (card 23); 6.3b transcribed, not built; doc drafts for both; Core patterns gains a Ch 6 column and a pattern (need apart from what fills it); ponders 1–3 and 1–5
  - [x] Figs 6.4–6.6 with Tables 6.6–6.10 (2026-10-19): 6.4 built as submodel 3, work effort breakdown (card 24), 6.5–6.6 as submodel 4, work effort assignments and time (card 25); doc drafts for both, Ch 6 examples on eight Core patterns rows; ponders 1–3 and 1–4
  - [x] Figs 6.7–6.13 with Tables 6.11–6.18 (2026-10-19): 6.7 built as submodel 5, work effort rates (card 26), 6.8–6.10 as submodel 6, inventory and fixed asset assignments (card 27), 6.11–6.12 as submodel 7, work effort standards and results (card 28); 6.13 the architecture (MAP rewritten, architecture card); doc drafts for all four, a new Core patterns row (general to specific, most specific wins); ponders 1–3, 1–3 and 1–4
  - [ ] Ch 6 overview: the 42 points to discuss in NOTES (points 28–42: rates as their own submodel, which rate wins, POSITION TYPE ahead of Ch 9, from date starred on asset links, Table 6.13's ids and units, Car or Truck #25, the fork lift booked before its effort, "pencil labeler" as a type, the "used to" arc, the goods, no quantity produced, the asset standard on FIXED ASSET in 6.13, what 6.13 leaves out, two status groups, billing after the raise; points 15–27: JOB, WORK EFFORT TYPE as kinds of work with standard hours, 51245 and "1200", dependency direction, Bob Jenkins's missing dates, Jane Smith's year, status keyed by type, the two 29005s, time outside assignments, thru date starred, submodel 4's figures, two places for "started at"; and the type drawn mandatory, REQUIREMENT TYPE beside the kinds, 2001 or 2002, Table 6.3's dates and roles before creation, purpose optional, pencils, 51298's blank, 32898's date, no effort types, 6.3a or 6.3b, WORK ORDER ITEM as a subtype set, one fixed asset per need, the overlapping role types)
  - [ ] Pattern cards for "need apart from what fills it" and "general to specific, most specific wins", at the Ch 6 card pass
- [ ] Ch 07: Invoicing *(all figures shared and built 2026-10-19; overview next)*
  - [x] Figs 7.1a–7.3b with Tables 7.1–7.6 (2026-10-19): 7.1a built as submodel 1, invoices and invoice items (card 29), 7.2–7.3a as submodel 2, invoice parties and billing accounts (card 30); 7.1b and 7.3b transcribed, not built; doc drafts for both, Core patterns gains a Ch 7 column; ponders 1–3 and 1–4
  - [x] Figs 7.4–7.10 with Tables 7.7–7.12 (2026-10-19): 7.4 built as submodel 3, invoice status and terms (card 31), 7.5–7.7 as submodel 4, billing for what was delivered (card 32), 7.8a as submodel 5, payments (card 33), 7.9 as submodel 6, financial accounts (card 34); 7.8b transcribed, not built; 7.10 the architecture (MAP rewritten, architecture card); doc drafts for all five, Ch 7 examples on eleven Core patterns rows, four question index rows; ponders 1–3, 1–4, 1–3, 1–3
  - [ ] Ch 7 overview: revisit Ch 4 point 11 (a percentage taken from the value before any adjustment, kept for now 2026-10-26): if invoicing needs discounts before tax, add an order of application on the six top adjustment types
  - [ ] Ch 7 overview: the 29 points to discuss in NOTES (points 13–29: term value drawn mandatory, Table 7.9's 30002 and its credit, no hours on time entry billing, Table 7.10's orders read as our purchases, two billing routes, the payment application arc, the $12.84 row, Table 7.11's tax and totals, 990023's quantity, no PAID status, the non-returnable feature line, an amount on adjustments only, 7.10's swapped captions, the bank number as a bigint key, one FK for receipts and checks, Table 7.12's other payments and ids; points 1–12 as before: the item type drawn mandatory, amount per unit and Table 7.3's tax, 7.1b's percentage (settled by 7.10), 30002 before Ch 4's order 12560, Table 7.4's addresses, sender and receiver role types, 30010 neither side ours, two more role-type lookups, Table 7.6's Joe or John, the role identifiers, 7.3a or 7.3b (settled by 7.10), who owes an account invoice)
- [ ] Ch 08: Accounting and Budgeting *(all figures shared and built 2026-10-20; overview next)*
  - [x] Figs 8.1–8.3b with Tables 8.1–8.5 (2026-10-19): 8.1 built as submodel 1, chart of accounts (card 35), 8.2–8.3b as submodel 2, accounting transactions (card 36); doc drafts for both, Core patterns gains a Ch 8 column and a pattern (event and its balanced postings); ponders 1–3 and 1–5
  - [x] Figs 8.4–8.7 with Tables 8.6–8.10 (2026-10-19): 8.4 joins submodel 1 (subsidiary accounts, card 35), 8.5 joins submodel 2 (depreciation methods, card 36), 8.6–8.7b built as submodel 3, budgets (card 37); 8.7a transcribed, not built; doc entries revised and drafted, Ch 8 examples on ten Core patterns rows, a question index row; ponders 4–5 (submodel 1) and 1–5 (submodel 3)
  - [x] Figs 8.8–8.12 with Tables 8.11–8.14 (2026-10-20): 8.8–8.9 join submodel 3 (reviews and scenarios, card 37), 8.10–8.11 built as submodel 4, budget usage and the ledger (card 38); 8.12 the architecture (MAP rewritten, architecture card); doc entries revised and drafted, Ch 8 examples on eight Core patterns rows, a question index row; submodel 3 ponders 2 and 5 swapped, submodel 4 ponders 1–4
  - [ ] Ch 8 overview: the 39 points to discuss in NOTES (25–39: the review's comment on the review, our reviewers, amount or percentage, the application's arc, scenarios on the item as first entered, the payment allocation's amount, order items by a plain column and 8.12's REQUIREMENT ITEM BUDGET ALLOCATION, our allocations, usage rolled up through parts, a type's shares adding to 100, our xref rows, budget against the books, 8.12 drawing 8.7a, 8.3a over 8.3b, 8.12's omissions; 13–24: no arc on the account references, a subsidiary on its parent's number, where 8.4 and 8.5 belong, date acquired starred, the sold engraver's open method, the budget description as comment, standard vs accounting period, 8.7a not built, revision numbers, the revised amount as a change, our departments and dates, item parts adding up; 1–12: accounts beyond Table 8.1, ABC Subsidiary's dates, no amount on the transaction, 39776's $700 or $900, source documents for Table 8.3, 46325 as a disbursement, the detail's account mandatory, the flag kept, 8.3b as an add-on, 45783's unnamed invoice, engraver or equipment, the subtypes as type rows)
  - [ ] Pattern card for "event and its balanced postings", at the Ch 8 card pass
- [ ] Ch 09: Human Resources *(Figs 9.1–9.14 shared and built 2026-10-20; overview next)*
  - [x] Figs 9.1–9.6 with Tables 9.1–9.5 (2026-10-20): 9.1 transcribed, not built (the naive emp dept model); 9.3–9.4 built as submodel 1, positions (card 39), 9.2 and 9.5–9.6 as submodel 2, employment, fulfillment and reporting (card 40); doc drafts for both, Ch 9 column in Core patterns with examples on twelve rows, two question index rows, roadmap In progress; ponders 1–5 and 1–5
  - [x] Figs 9.7–9.14 with Tables 9.6–9.12 (2026-10-20): 9.7–9.8 built as submodel 3, pay and benefits (card 41); 9.9 as submodel 4, payroll (card 42); 9.10–9.11 as submodel 5, applications and qualifications (card 43); 9.12a and 9.13 as submodel 6, performance and termination (card 44); 9.12b transcribed, not built; 9.14 the architecture figure (architecture card, MAP ✓); doc drafts for all four and the architecture entry; ponders 5, 4, 4 and 4
  - [ ] Ch 9 overview: the points to discuss in NOTES (1–52: 9.1 not built, 9.2 as a view, its dashed lines, Mike Johnson's employer before 1990, Sue Jones as Ch 8's Susan Jones, positions named by their type, Table 9.1's types, approval optional, text type ids, the title for Ch 6's types, standard hours on the class, Business Analyst's thru date, System(s) Administrator, UNION as a role, position status as a current value, the hiring company an ORGANIZATION, Mike Johnson's one clerk day, fulfillment by a person, job shares, Table 9.4's reversed headers, Dec 30, Table 9.4's slots, one primary line, Table 9.5's slots; thru rate, rate type in the key, Table 9.8 elsewhere, GG-5/6/8, two hourly rates, steps without history, John Smith's employer, undated vacation, days as a period, deductions on the paycheck, gross on the payment, check 1001 electronic, preferences on roles, no deposit/deduction arc, the source line's label, referrer optional, application status, the qualification key, skill level as rating, degree and certification groups, the note type box, MANAGER, 9.12b not built, `employment_termination`, employment status solid, claim status, what 9.14 leaves out, the three anchors)
- [ ] **Warehouse chapters set aside (the user's call, 2026-10-20):** after Ch 9 we jump to Vol 2 and come back later. Their cards carry `- **Kind:** OLAP`. Before starting, settle what replaces the submodel as the unit (a star schema?) and the practice shape. Check this list against the book's contents: the 2nd edition may run Ch 10–14 as warehouse and Ch 15 as implementing.
- [ ] Ch 10: Creating the Data Warehouse Data Model from the Enterprise Data Model
- [ ] Ch 11: A Sample Data Warehouse Data Model
- [ ] Ch 12: Additional Star Schema Designs
- [ ] Ch 13: Implementing the Universal Data Models

## Core app (the user's call, 2026-10-20)

One app over all of Vol 1's core OLTP models, Ch 2–9, in place of one app per three
chapters. Vol 2's industry types are extra documentation on top.

- **Gate (the user's decision, 2026-10-14):** before the app starts, every tracker row of Ch 2–9 reaches 4 (applies cold, later session, no hints).
- [ ] Agree on the problem, the stack and the ops/testing practice. Ideas from the old per-3-chapter plan: Express + Knex with a deploy, Fastify + Drizzle with k6 stress testing, Next.js + Prisma with Playwright E2E.
- [ ] Open: do the industry types get an app of their own, or versions of the core app?
- [ ] Revisit Ch 4 point 43 (2026-10-26): a discount folded into the unit price or kept as an adjustment. Convention for now: the unit price is before discounts, discounts are adjustments, but both are allowed and nothing checks it. Decide whether the app enforces it (a limit of Silverston's design: nothing tells the two apart)
- [ ] Revisit Ch 4 point 44 (2026-12-01): a price built from two deals. `priced_under_agreement_item_id` holds one program; proposed a junction `order_item_price_component` plus a nullable `order_adjustment.price_component_id`. Silverston's design kept for now; decide with point 43
- [ ] Repricing (discussed 2026-10-27, Ch 4 adjustments): `order_adjustment.price_component_id`, optional (null = typed by hand), our deviation from the book. It reaches a list component or, through `agreement_item_id`, an agreement's, and keeps the copied amount or percentage beside it (a link for provenance, not for the value). Without it, repricing can't tell generated rows from hand-typed ones, since matching only finds candidates. Decide together with the repricing rule: which date prices the order, when prices freeze, what triggers a reprice. Components change only by a new dated row, never by an edit
- [ ] Integrity in the database (the user's call, 2026-10-23): the repo keeps simple keys and data-quality checks; the app enforces its rules as constraints (composite FKs such as role type + scope, exclusive arcs, triggers or exclusion constraints where keys can't reach, e.g. date overlaps and shares adding to 100), each with a negative test (an insert that must fail). The repo's data-quality checks are its spec.

## Vol 2: A Library of Universal Data Models by Industry Types

- [ ] Next after Ch 9's overview and practice (the user's call, 2026-10-20)
- [ ] A new Anki deck for the industry cards; agree on its name and shape before the first Vol 2 card. Vol 1's deck names stay as they are.
- [ ] Each industry chapter's star schemas get cards with `- **Kind:** OLAP`
- [ ] Add chapter list once started

## Vol 3: Universal Patterns for Data Modeling

- [ ] Add chapter list once started

## Open decisions

- [ ] Should Vol 3 extend Vol 1's tables (current loader behaviour) or load into a clean slate?
