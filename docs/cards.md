# Cards: mantras that explode

A solo routine for every morning, separate from the deep-dive sessions. The deep dives build
understanding; this keeps it from fading. No Claude needed, about 30 minutes, pen and paper.

**Anki:** `npm run cards:anki` writes `docs/cards-anki.txt`; import it with File → Import.
This file stays the source of truth: edit here, rerun, re-import. Each note's id comes from
the volume, chapter and figures in its heading (an architecture card's from its volume and
chapter, a pattern's from its number, a distinction's from its D number), so renumbering or rewording a card updates its note;
keep those stable. Anki's scheduling replaces the boxes below; still write S · W · T · D on
paper before you flip.

**Decks and status** (the user's call, 2026-10-18). Submodel and architecture cards each
split into *Drafts* and *Settled*; patterns stay in *Data Models::Patterns*, distinctions in
*Data Models::Distinctions*:

| Status (tag) | Comes from the chapter's STATUS.md | Deck |
|---|---|---|
| `dm::status::draft` | Overview not ticked yet | *Data Models::Submodels::Drafts* or *::Architecture::Drafts* |
| `dm::status::reviewed` | Overview ticked (or `–`: built before overviews existed) | *…::Settled* |
| `dm::status::done` | Doc done ticked (practice closed); not for architecture cards | *…::Settled* |

- **Drafts are for looking up, not studying.** Give both Drafts subdecks an options preset
  with *New cards/day* 0 and *Maximum reviews/day* 0: you can browse them, but studying
  *Data Models* never serves them.
- **A re-import updates a note's text and tags but never moves its card**: Anki's deck
  column only places new cards. So when an overview settles a chapter, move its cards by
  hand, once per kind: Browse, search `"deck:Data Models::Submodels::Drafts" tag:v1::ch03`
  (with the chapter's tag), select all, Change Deck to *Data Models::Submodels::Settled*;
  then the same with *Architecture*.
- **Work in progress, for extra rehearsal** (the user's call, 2026-11-20): a third subdeck,
  *Data Models::Submodels::Work in progress*, made in Anki and run by hand. Move a card
  there when its mantra or Trap changes, and back to *Settled* when it holds. The export
  never names it: a re-import updates the text and leaves the card where you put it.

**OLAP cards** (the user's call, 2026-10-20). A warehouse card (a star schema: Vol 1's
warehouse chapters, or the end of a Vol 2 chapter) carries a `- **Kind:** OLAP` bullet under
its Cue. The export tags it `dm::olap` and puts **[OLAP]** on its front; it stays in its
usual deck. No bullet means OLTP. Search `tag:dm::olap` to drill only the star schemas.

## The idea: compress, then decompress

Each submodel gets a **card** with three layers, from smallest to biggest:

1. **Hook**: one sentence at most, ideally two to four words or an image (the user's call,
   2026-12-03). Just enough to start the mantra.
2. **Mantra**: as long as the submodel needs, no word limit (the user's call, 2026-11-18), but
   as compressed as it can be (2026-12-03): a short one can leave concepts out. It names the **spine** entities in the
   order they connect, with one verb per link, and ends with the **twist** (the thing the
   naive model gets wrong).
3. **Explosion**: what the mantra must unpack into, in one fixed shape (below). This is the
   answer key, and it's hidden on the card so you recall before you look.

Why the fixed shape: a mantra on its own is a password, not a model. You could recite it for
months and still not know what `party_relationship` points at. What makes memory stick is
**pulling it out of your head against a cue** and then checking, not re-reading. So the
mantra is only the zip file; the drill is unzipping it.

### The explosion shape: S · W · T · D

| Letter | What you produce | Time |
|---|---|---|
| **S**pine | The 3–6 core entities, each with its one-line job | 1 min |
| **W**hy | The problem it solves, and what the naive model breaks | 30 s |
| **T**rap | One mistake you actually made (from the gaps log), and the fix | 30 s |
| **D**raw | Boxes and lines from memory: which table points at which | 1 min |

Three minutes a card. If it takes ten, it's not a card any more: stop and flag it for a
deep-dive session.

## Rules for a good mantra

- **Claude drafts it, you own it.** Claude writes each card when its figures land (the user's
  call, 2026-10-16). Generating a mantra is half the encoding, so rewriting one in your own
  words is worth more than re-reading it; Claude checks a rewrite still explodes (does every
  spine entity fall out of it?) and isn't wrong.
- **Spine nouns in connection order.** "A party plays a role; two roles make a relationship"
  tells you `party_relationship` hangs off roles, not parties. Order *is* the model.
- **One verb per link.** The verb is the FK. "plays", "pairs", "groups", "triggers".
- **End on the twist.** The surprising bit is the part you'll forget first.
- **Lossy is fine.** Attributes, cardinalities and type tables don't go in the mantra. They come
  back with the drawing, or they don't matter (see `practice.md`: attributes are out of scope).
- **Rewrite freely.** If a mantra fails to explode twice in a row, it's a bad mantra, not a bad
  you. Rewrite it, and bring it to the next session.

## The 30-minute morning

| Min | Block | What you do |
|---|---|---|
| 0–5 | **Map** | On a blank page, draw the chain of every submodel so far as boxes (Party → Contact → Places → Comms → Product → Features → Inventory…) and write each one's hook. No peeking; then check it against each chapter's "How it flows" (its architecture figure). |
| 5–20 | **Deck** | The cards due today (see Schedule). For each: read the cue, say the mantra out loud, write S · W · T · D, then open the key and grade yourself. |
| 20–27 | **Twist** | Pick one due card and apply it to a random business (a dentist, a bike shop, a school, a festival). Two or three example rows, in your head or on paper. This is the step that stops it being parroting. |
| 27–30 | **Log** | One line per card in the log below: date, card, grade, box. Circle anything to bring to the next session. |

While the deck is small (it is now), the Deck block will finish early. Use the spare minutes
on Twist or on the pattern deck, not on adding more cards than you've studied.

## Grading and schedule (Leitner boxes)

Grade each card after opening the key:

- **✓ clean**: all of S, W, T and the drawing right → move up one box.
- **~ shaky**: one piece missing or wrong → stay in the same box.
- **✗ miss**: the mantra didn't come, or two or more pieces wrong → back to box 1, and circle it.

| Box | Review every | Means |
|---|---|---|
| 1 | day | new or just missed |
| 2 | 3 days | came back once |
| 3 | week | holding |
| 4 | 2 weeks | solid; most of the deck should end up here |

New cards start in box 1. Claude drafts a card when its figures are built, but it enters the
deck **at its chapter's overview**, once your feedback has confirmed it (the user's call,
2026-10-18): before that, it's Claude's reading, there to look up but not to drill. Overviews
should follow a chapter's last figure within days, so nothing waits weeks to be revised. Its
Trap starts as the naive-model mistake and becomes one of yours when practice ends.

---

## Deck: submodels

Cue · hook · mantra · the key (click to open, **after** you've recalled). Claude drafts the
hook and mantra when the figures land: rewrite any that don't explode, in your own words.

### Card 1 · V1 Ch 2 · Parties, roles and relationships (Figs 2.1–2.7)
- **Cue:** "Who is this, what are they to us, and how are they tied to each other?"
- **Hook:** people wearing hats
- **Mantra:** A party is who; a role is one end it holds (its hat); a relationship is the bond between
  two ends, and a type names each end; it carries a priority and a status; a class says what it is underneath. A person's details
  are dated rows, not columns, and a passport belongs to a citizenship; an organization points
  at a leaf type, legal or informal. Seven types: CAPS
  point at us, REC each its own way.

<details><summary>Key</summary>

- **S:** `party` (person or organization: one supertype, a `party_kind` discriminator) ·
  `party_role` (a party plays a `role_type`, dated) · `party_relationship` (from party role →
  to party role, of a `party_relationship_type` that says which role types it joins;
  `priority_type_id` and `status_type_id` on it, plain FKs to lookups, one value each with
  no dates: a stale status loses to the thru date, and "when did it go on hold" needs a dated
  status table) ·
  `party_classification` (what a party *is*, e.g. an industry or a size band, vs. what it
  *does* for us) · person details: `person_name` (typed FIRST, LAST…, dated: a new
  surname closes the old row), `marital_status` (dated), `citizenship` (person → a
  COUNTRY, dated) ← `passport` (number, issue and expiration dates: a country issues it
  to its citizen, so two citizenships, a passport under each) · organization:
  `organization_type` rows, not a table per kind (no attributes of their own), LEGAL
  (CORPORATION, GOVERNMENT_AGENCY) and INFORMAL (TEAM, FAMILY, OTHER_INFORMAL); point at a
  leaf. The cost: the schema can't enforce what differs by kind (`federal_tax_id_num` on
  an informal one, a grouping as the type), so data-quality queries catch it.
- **W:** the same company is a customer, a supplier and a partner at once. Naive model:
  separate customer and supplier tables, so the name and address are duplicated, drift, and
  "everyone we deal with" needs a union.
- **T:** the relationship joins *roles*, not parties; and the specific tables (employment,
  customer relationship, rollup) vs. the one generic `party_relationship` (your open gap:
  specific vs generic). Agencia Ola, selling our trips on commission, made a contractor (an
  agent: an organization role); Pedro, Agencia Ola's contact, aimed at us (2026-11-07);
  Distribuciones Norte, selling our gift cards on commission, made a distributor and a
  customer, and Inés's contact written organization → person (2026-11-08); then Marta's
  the same way, and from memory employment and the contact both pointed at us. Emma Clarke
  married: her surname and marital status overwritten as values on the person, and her
  passport hung on the person, not the citizenship (2026-12-08).
  Noa, student and then teacher: the two roles hung on a name, with no party or person row
  for both to point at (2026-12-09).
  Nadia, single until the wedding: only the married row written. No row means unknown, so a
  known SINGLE gets its own row, closed that day.
  Talleres Mistral's low priority and hold left unwritten: both are columns on the customer
  relationship. Hilos Alba typed LEGAL, a grouping, passed unnoticed (2026-12-10).
  Cooperativa Lino's LEGAL spotted, but "why did the database take it?" read as subtype
  tables: the types are rows of one table, and an FK checks only that the row exists, never
  that it is a leaf (2026-12-13).
  A passport written without the citizenship it hangs on.
- **D:** party ← party_role → role_type; party_relationship → party_role twice;
  party_relationship → party_relationship_type → role_type twice; person ← person_name,
  marital_status, citizenship ← passport.
- **CAPS** (the seven types, part 1: each points at us, from role → to role):
  **C** customer relationship (CUSTOMER → INTERNAL_ORGANIZATION) ·
  **A** distribution channel relationship (DISTRIBUTION_CHANNEL, i.e. an AGENT or a
  DISTRIBUTOR → INTERNAL_ORGANIZATION) ·
  **P** partnership (PARTNER → INTERNAL_ORGANIZATION) ·
  **S** supplier relationship (SUPPLIER → INTERNAL_ORGANIZATION).
- **REC** (part 2: each its own way, from role → to role):
  **R** organization rollup (ORGANIZATION_UNIT → ORGANIZATION_ROLE, the larger
  organization it sits within) ·
  **E** employment (INTERNAL_ORGANIZATION → EMPLOYEE; there is no EMPLOYER role) ·
  **C** organization contact relationship (CONTACT, a person → ORGANIZATION_ROLE, the
  organization they speak for).
</details>

### Card 2 · V1 Ch 2 · Contact mechanisms (Figs 2.9–2.10)
- **Cue:** "How do we reach this party, for what, and since when?"
- **Hook:** the switchboard
- **Mantra:** Postal, phone and e-mail are one mechanism; the party's link to it owns the dates, the
  purposes and the "don't call"; mechanisms forward to mechanisms.

<details><summary>Key</summary>

- **S:** `contact_mechanism` (one supertype for postal address, telecom number, e-mail) ·
  `party_contact_mechanism` (this party uses this mechanism, dated, with the non-solicitation
  flag, extension and optional role) · `party_contact_mechanism_purpose` (why we use that link:
  billing, shipping, home…, each dated) · `contact_mechanism_link` (one mechanism tied to
  another, e.g. call forwarding).
- **W:** columns like `home_phone`, `work_phone`, `fax` on the party: a fixed number of slots,
  no history, a shared switchboard copied onto every person, no place to say "don't call".
- **T:** the purpose and the do-not-solicit flag belong to the **link** (party + mechanism),
  not to the mechanism or the party. The same number can be fine to call for one party and
  off-limits for another.
  Iria's promotions opt-out on the home phone shared with Bruno: the flag put on the link,
  but not why: on the number it silences Bruno too, on Iria every way to reach Iria
  (2026-12-09).
  Refugio Alud's satellite phone and radio both given a type and a table, by "a new type earns a
  subtype table": own columns earn the table (the radio's frequency and call sign), the same
  columns earn only a type row (the satellite phone) (2026-12-11).
- **D:** party ← party_contact_mechanism → contact_mechanism (→ postal / telecom / electronic);
  party_contact_mechanism ← purpose → purpose_type; contact_mechanism_link → contact_mechanism
  twice.
</details>

### Card 3 · V1 Ch 2 · Postal addresses, facilities and geography (Figs 2.8, 2.11)
- **Cue:** "Which areas is this address inside, and which physical places do parties use?"
- **Hook:** the map and the floor plan
- **Mantra:** An address lies in many boundaries, boundaries in many boundaries; a facility nests
  in one, hosts roles, has mechanisms: a place isn't an address.

<details><summary>Key</summary>

- **S:** `postal_address` (only the street part: address lines and directions; a
  contact-mechanism subtype since Fig 2.10, so parties reach it through
  `party_contact_mechanism`) · `geographic_boundary` (city, state, postal code, country, sales
  territory… as `geographic_boundary_type` rows; country lives here, so citizenship points at
  it) linked to addresses by `postal_address_boundary` · `geographic_boundary_association` (a
  boundary within another, many-to-many) · `facility` (a physical place: warehouse, building,
  floor, room as `facility_type` rows, with square footage and one `part_of_facility_id` parent) ·
  `facility_role` (a party owns, rents, uses or manages it) and `facility_contact_mechanism` (its
  own address, phone…), both dated by us.
- **W:** `city`, `state`, `zip`, `country` columns on the address: no place for a sales
  territory, no "everything inside the Midwest" query, and a second country list for
  citizenship. And a warehouse modelled as its address: a campus has several buildings at one
  address, a warehouse can have a mailing and a dock address, a room has a phone and no address,
  and there's nowhere to put square footage or who leases it.
- **T:** facilities nest by **containment** (room in floor in building), not by size; a
  warehouse's two addresses is a facility ↔ mechanism question, not a legal boundary (your
  first answers to item 49). Don't swap the two nestings: boundaries are many-to-many (a postal
  code crosses city lines), facilities have one parent. Yours: the address linked to its postal code
  only, though the code crosses two towns (only a direct link to the town says which); and
  facility roles written without their facility or their dates. The rule: link the address
  to each area the climb up can't tell apart (as many links as needed, not as many as
  possible); above that, every level has one answer, and areas like a territory are found by
  the climb. Linking every area (code, town, state, country) is also fine.
- **D:** contact_mechanism ← postal_address (shared key); postal_address ←
  postal_address_boundary → geographic_boundary → type; geographic_boundary_association →
  geographic_boundary twice (from within, to in); facility → facility (part of), → type; party ←
  facility_role → facility, → role type; facility ← facility_contact_mechanism →
  contact_mechanism. Ch 3 reuses both: reorder guidelines per facility or boundary, inventory in
  a facility.
</details>

### Card 4 · V1 Ch 2 · Communication events and case (Figs 2.7, 2.12–2.13)
- **Cue:** "Who talked to whom, how, about what, and what happened next?"
- **Hook:** the meeting minutes
- **Mantra:** An event happens via a medium, with parties in roles the medium allows (a
  call's Caller and Callee, an e-mail's **SRC**, a meeting's **OA**), for purposes; it
  belongs to one case and shares its work efforts. Event and case have a status column
  each. The case's people are a **CROW**: Customer, Reporter, Owner, Watcher.

<details><summary>Key</summary>

- **S:** `communication_event` (one contact, occurs via a medium, has a status, optionally in
  the context of a party relationship) · `communication_event_role` (any number of parties take
  part, each in a role: caller, receiver, attendee…) · `communication_event_purpose` (what it was
  about) · `communication_case` (looking back: groups the events about one issue; an event
  joins at most one case, through an optional FK on the event) ·
  `work_effort` via `communication_event_work_effort` (looking forward: the work an event
  triggers, many-to-many).
- **W:** an event tied to exactly one relationship (Fig 2.7) can't hold a three-way meeting or a
  call with someone we have no relationship with yet. A case alone can't say what work came
  out of a call.
- **T:** case vs work effort: the case **groups past events**; the work effort is **future work
  they cause** (your open gap). Also `valid_contact_mechanism_role`: a rule stored as rows.
  The event's status given when the case's was asked (the case has its own: CASE_OPEN); the
  event-to-effort junction justified from one side only (it takes both: one call booked two
  jobs, one job needed two events). The event's medium read off a contact mechanism, and
  the event said to hold the rule: it points at the medium's type itself, and only a query
  compares it with the rule rows (2026-12-10).
  CALLER for whoever organizes a video call (an ORGANIZER, with ATTENDEEs).
- **D:** communication_event ← event_role → party; event → case; event ← event_work_effort →
  work_effort; event → party_relationship (optional).
</details>

### Card 5 · V1 Ch 3 · Product definition, categories, identification (Figs 3.1–3.3)
- **Cue:** "What do we sell, how do we group it, and what codes is it known by?"
- **Hook:** one product, many shelves, many barcodes
- **Mantra:** A product sits on its lowest true shelves, never two in a line, dated, one
  primary; shelves stack on shelves; party types browse shelves; codes are rows, not columns.

<details><summary>Key</summary>

- **S:** `product` (what we offer, good or service via `product_kind`; not who supplies it, not
  stock) · `product_category` with `product_category_rollup` (many parents allowed) ·
  `product_category_classification` (product in a category, dated, one flagged primary) ·
  `market_interest` (which party types care about which categories) · `good_identification`
  (SKU, UPC, ISBN… as type + value rows).
- **W:** a single `category_id` column on the product (one category, no history, no second
  hierarchy) and a column per code (`sku`, `upc`, `isbn`: empty for most products, a schema
  change for every new code).
- **T:** a product can belong to any true category, as long as that category neither
  belongs to one that already contains the product nor contains one that does; when two are
  in a line, keep the lower one (the rollup gives the rest; same subtree ≠ in a line: Crime
  and Children's both). The primary flag is a rule a plain FK can't hold (data-quality query). Rollup,
  good/service and identification are still unpractised; expect this card to be shaky.
  Wok 30 in "Christmas gifts" to 6 Jan inclusive stored thru 6 Jan, not 2027-01-07 (the
  thru is exclusive: +1 day) (2026-12-08).
  Martillo Pro's EAN and SKU rows written without their product, and "13 digits" left to the
  check alone: the type's row stores the pattern, the query reads it (2026-12-09).
  Market interest to names: "by the party type", but a type lists nobody; the parties come
  through their current `party_classification` rows (2026-12-10).
  Viveros Acebo: party_classification named, but not filtered to the rows current on the
  mailing date, so past and future landscapers get the mail too (2026-12-13).
  A mailing list that only drops ended classifications: a party classified from next
  month gets in too (current = started, and not ended).
- **D:** product ← classification → category; category ← rollup → category (parent, child);
  category ← market_interest → party_type; good (= product) ← good_identification →
  identification_type.
</details>

### Card 6 · V1 Ch 3 · Product features (Fig 3.4)
- **Cue:** "What options does a product come in, which are standard, and which can't go together?"
- **Hook:** build-your-own bike
- **Mantra:** Features come as a BBQ DiSCo SHOw (brand, billing, quality; dimension, size,
  colour; software, hardware, other) and attach to products as required, standard, optional
  or selectable; features constrain features, by DEPENDENCY or INCOMPATIBILITY, sometimes only
  inside one product.

<details><summary>Key</summary>

- **S:** `product_feature`, typed by `product_feature_type`, the nine subtypes as rows
  (BRAND, BILLING, PRODUCT_QUALITY; DIMENSION, SIZE, COLOR; SOFTWARE, HARDWARE, OTHER: a
  BBQ DiSCo SHOw; dimensions carry a unit of measure) · `product_feature_applicability` (this feature on this product is required,
  standard, optional or selectable) · `product_feature_interaction` (DEPENDENCY: feature A needs
  feature B; INCOMPATIBILITY: A and B can't go together, one row either way; optionally only
  within one product) · `unit_of_measure` with
  conversions. The product's unit says how it's counted (EACH); a dimension says what's inside
  (250 SHEET).
- **W:** a column per option on the product, or a separate product row for every combination
  (red-small, red-large, blue-small…): an explosion of near-duplicates and no rules between
  them. The other way round: whatever is sold alone, stocked or worked on in its own right (a
  kit's contents, a substitute, a walk-in engraving) is a product. A feature only describes
  what was bought, on a line ordered for the product's line. A unit per pack size (PACK_250)
  is product data disguised as a unit and explodes: count the product in EACH, put the
  contents in a SHEET dimension.
- **T:** applicability is feature ↔ **product**; interaction is feature ↔ **feature** (you mixed
  them up once). Null product on an interaction = it holds everywhere.
  Sachets of 50 and of 20 seeds "fixed" with a tomato sachet and a sunflower sachet: still a
  unit per product. One SACHET unit, and 50 SEED as the dimension.
- **D:** product ← applicability → feature; feature ← interaction → feature (twice) and →
  product (optional); feature → uom.
</details>

### Card 7 · V1 Ch 3 · Suppliers and inventory (Figs 3.5–3.6)
- **Cue:** "Who can supply it, when do we reorder, and where is the physical stock?"
- **Hook:** the warehouse floor
- **Mantra:** Suppliers offer products, dated; guidelines say when to reorder a good, and where,
  dated; items are the physical stock in one place, serialized or non-serialized, in a status;
  variances explain the count. A lot is only a batch (made, expires, how many); its items name
  the product.

<details><summary>Key</summary>

- **S:** `supplier_product` (this organization can supply this product, dated, with lead time,
  preference, rating) · `reorder_guideline` (for a good, dated: `reorder_level` (reorder at or
  below it) and `reorder_quantity` (how many to order), optionally
  per facility, geographic boundary and/or internal organization; none = everywhere) ·
  `inventory_item` (physical stock of a good: serialized or not, in a facility **or** a
  container, in a status, optionally from a lot) · `inventory_item_variance` (a count found a
  difference, with a reason).
- **W:** a `supplier_id` and a `stock` column on the product: one supplier, one number for all
  warehouses, no lot to recall, no story of where the missing reams went.
- **T:** good = catalogue description, inventory item = the physical thing. The variance
  *explains* a change to quantity_on_hand; it doesn't replace it (the book's convention, and
  the qoh = balance check). Overlapping reorder scopes need a written convention.
  Yours: a move written as ending the item and opening new ones, with dates on the items
  (2026-11-11); a move of 5 of 25 kettles left out entirely (2026-12-08). A move is two
  changes: the old row updated in place (25 → 20) and a new row where the stock went (5).
  Mercería Arco's 40 blue spools counted at 36, its 25 red at 25: variances of 36 and 25. A
  variance is the gap (−4), not the count, and no gap means no row (2026-12-10).
  Tornillos Duero's −3 and +2 right, but the stock rows left at 60 and 30 and read as the
  before: the count updates the stock row (57, 32); before = now − the variance (2026-12-11).
- **D:** product ← supplier_product → organization; good ← reorder_guideline → facility /
  boundary / organization; good ← inventory_item → facility | container, → lot, → status;
  inventory_item ← variance → reason.
</details>

### Card 8 · V1 Ch 3 · Pricing and costing (Figs 3.7–3.8)
- **Cue:** "What do we charge, under which conditions, and what does it cost us?"
- **Hook:** the price recipe
- **Mantra:** Price components are conditional rules on **CROPS** (Category, Region,
  Organization, Party type, Sale type), quantity and order value, empty = any: the most
  specific base wins per charge (once, every, per use); matching discounts and surcharges
  stack on it per unit.

  Cost hangs on what the customer picks (a product or a feature), split into the components
  we spend (materials, labour, other), narrowed by place or org.

<details><summary>Key</summary>

- **S:** `price_component` (one pricing rule: base price, discount, surcharge or suggested
  price; for a product and/or a feature; optional "based on" conditions: region, party type,
  category, quantity break, order value, sale type, organization; a charge kind, required on a
  base or suggested price and optional (= any) on a discount or surcharge; recurring is "per" a
  time frequency, usage "per" a unit of measure, two columns) · `quantity_break` and
  `order_value` (ranges, exclusive thru) · `estimated_product_cost` (a dated estimate per cost component type, for a product **or** a
  feature, optionally scoped to a geographic boundary or an organization; no supplier on it) · `cost_component_type` (a hierarchy under materials, labour, other) · currency
  and time-frequency units of measure.
- **W:** a `price` column on the product: one number, so no discounts, regions, quantity breaks
  or history. One `cost` number gives no margin by materials or labour.
- **T:** *(the naive-model trap until practice gives yours)* looking up "the price" of a
  product: there isn't one. A price is computed per order line: base prices compete within a charge kind (one wins
  per kind, plus one per chosen feature; different kinds add up), every matching discount and surcharge adjusts it per unit, and
  the suggested price never enters. Yours: the order line's agreed price explained as the
  rule "still applying" on the order date. The line stores what was agreed
  (`order_item.unit_price`) and nothing reads the components again: delete the rule, or
  haggle to 175, and the line keeps its own number. And the product and its feature
  "priced separately" with no total given: the base's winner plus the feature's winner is
  the price (360 + 70 = 430).
- **D:** product and/or feature ← price_component → region / party type / category / quantity
  break / order value / sale type / organization (all optional), → currency; product | feature
  ← estimated_product_cost → cost_component_type, geographic boundary / organization (optional).
</details>

### Card 9 · V1 Ch 3 · Product associations and parts (Figs 3.9–3.10)
- **Cue:** "Which products go with, stand in for, supersede, can't go with or are built from which others?"
- **Hook:** the product tree family
- **Mantra:** A typed, dated link joins two products: COMPONENT (package or assembly),
  SUBSTITUTE, OBSOLESCENCE (superseded by), COMPLEMENT, INCOMPATIBILITY. Components explode level by level. Each good is bought in, built in or sent out.

<details><summary>Key</summary>

- **S:** `product_association` (from product → to product, dated, with a reason; what "from"
  and "to" mean depends on the type) · `product_association_type` (COMPONENT, SUBSTITUTE,
  OBSOLESCENCE, COMPLEMENT, INCOMPATIBILITY; component is 3.9b's marketing package and
  3.10a's product component, one link for a kit and a BOM alike) · `quantity_used` and
  `instruction` for components, `quantity` for substitutes · `good.good_kind`: raw material (bought
  input), subassembly (built input), finished good (sold as it comes). The kind is one
  column on a good; the component rows link two goods (what goes into what, how many). Only
  the kinds tell a build line (grinder → burr set) from a package line (gift box → grinder),
  and a raw material with components is a check failure.
- **W:** columns like `replaced_by_product_id` and `substitute_product_id`: one of each, no
  dates, no reason, and a new column for every new kind of link.
- **T:** *(the naive-model trap until practice gives yours)* forgetting direction. Substitution
  needs a row each way; incompatibility is read both ways; a BOM explosion multiplies
  quantities down the levels and needs a cycle guard. Two A5 notebooks standing in for one
  A4 written A5 → A4, with no quantity (from is the one replaced: A4 → A5, quantity 2)
  (2026-11-07). Tés Monte's €36 kit "costs more for its packaging", when its parts sell
  for 25 + 2×8 = €41 alone: it's €5 cheaper. Price isn't cost: the kit's own price is a
  business decision, and a derived one would be a fact stored twice (2026-12-08).
  Two 10 m chains for one 20 m written with quantity 1 (it's 2); and gas → solar not read
  per type: OBSOLESCENCE says solar replaces gas, INCOMPATIBILITY has no direction, so in one
  table the type tells you what from and to mean (2026-12-11).
- **D:** product ← association (from), association (to) → product; association → type; good
  (= product) carries good_kind. Not built: 3.10b's PART, the physical side of a product,
  which would take the assemblies and leave the component link only the packages.
</details>

### Card 10 · V1 Ch 4 · Orders, items and order parties (Figs 4.1–4.5)
- **Cue:** "What was ordered, which way, at what price, and who placed, took, pays and receives it?"
- **Hook:** one order pad, two desks
- **Mantra:** One order for buying and selling; items name a product or feature. The order
  wears PTB SEAR (placer, taker, bill-to; salesperson, entered-by, approver, reviewer), every
  line wears SEI (ship-to, end user, installer).

<details><summary>Key</summary>

- **S:** the generic set (4.5), eight tables: `"order"` · `order_item` · `order_role` +
  `order_role_type` (PLACED_BY, TAKEN_BY, BILL_TO; SALESPERSON with a percent share,
  ENTERED_BY, APPROVER, REVIEWER) · `order_item_role` + `order_item_role_type` (SHIP_TO,
  END_USER, INSTALLER) · `order_contact_mechanism` and `order_item_contact_mechanism` (a
  mechanism with a purpose, straight on the order or the line, never on a role). In detail:
  `"order"` (the header: order date, entry date; `order_kind` SALES or PURCHASE) ·
  `order_item` (one line, numbered within its order: quantity and the unit price agreed that
  day; for a product **or** a feature, the feature's line "ordered for" the product's line) ·
  `sales_order`, `purchase_order`, `sales_order_item` (the customer's PO number) and
  `purchase_order_item`: the subtypes, kept even with only their keys, where a kind's own
  columns land and what Fig 4.8 points at · every party a row in `order_role` or
  `order_item_role` (a party plus a hat), every mechanism a row in `order_contact_mechanism`
  or `order_item_contact_mechanism` (a mechanism plus a purpose: ORDER_PLACING, ORDER_TAKING,
  BILLING; SHIPPING on the line). The guards: `order_role_rule` and its twin
  `order_item_role_rule` (order kind, hat, the standing role its wearer must hold, dated;
  null = anyone). Reading: `sales_order_parties` and `purchase_order_parties` give back the
  columns of Figs 4.3–4.4, `order_item_ship_to` each line's ship-to; views, they store nothing.
- **W:** Fig 4.1's twin models: sales order + customer and purchase order + supplier, copies of
  each other. Every rule and report written twice, a party that buys and sells is two unrelated
  rows, one party per order, and no place for a feature or a ship-to per line. Half a step
  out: Figs 4.3–4.4's party columns on each subtype, one per hat, mirrored, so every check is
  written twice and a new hat is a new column. 4.5's rows are the way out.
- **T:** *(the naive-model trap until practice gives yours)* pricing an old order from today's
  price list: the item keeps the price agreed that day, because price components change. And
  pointing an order at a PARTY: it loses which hat the party wore (placer or bill-to).
- **D:** order ← item (part of) → product | feature; item → item (ordered for); sales_order
  and purchase_order (= order), sales_order_item and purchase_order_item (= item); order ←
  order_role → party, → order_role_type; item ← order_item_role → party, →
  order_item_role_type; order ← order_contact_mechanism and item ← order_item_contact_mechanism
  → contact_mechanism, → contact_mechanism_purpose_type (Ch 2); order_role_rule →
  order_role_type, → role_type (Ch 2), and its line twin the same. Not built: 4.1's twin model.
</details>

---

### Card 11 · V1 Ch 4 · Order adjustments (Fig 4.6)
- **Cue:** "What changes an order's price besides quantity × unit price, and which tax rate applies where?"
- **Hook:** a receipt whose stickers FLOUTS the printed price
- **Mantra:** Every price change is a typed row, on document or one item, typed by what it
  pays for; tax rate copied from place, category and date. Per place the most specific rate
  wins; places add up.

<details><summary>Key</summary>

- **S:** `order_adjustment` (an amount **or** a percentage, stored positive; an amount is the
  total charged, never per unit; for the whole order **or** one item; discounts live here, the
  unit price is before discounts) · `order_adjustment_type` (the book's six subtypes on top, FLOUTS: **F**ee,
  **L**ess = discount, **O**ther = miscellaneous, **U**pcharge = surcharge, an extra on top of
  the normal, **T**ax = sales tax, **S**hipping = shipping and handling, moving the goods; finer
  types under them) ·
  `sales_tax_lookup` (a rate per geographic boundary, which is required, optionally per
  product category, null = every category, dated: the rate in force on the order date).
  Per item, because what it is (the category) and where it ships (the ship-to) are both on
  the line; on the order only when every line gets the same rate. Within one boundary the
  category rate **replaces** the general one; different boundaries (state + city) add.
- **W:** a column per charge on the order (`discount`, `tax`, `freight`): every new kind of
  charge is a schema change, two discounts don't fit, and a discount on one line has nowhere
  to go.
- **T:** *(the naive-model trap until practice gives yours)* pointing the tax adjustment at
  the lookup row instead of copying its rate: correcting the row rewrites old orders. And
  forgetting the sign: a discount stored like a charge adds to the bill. And stacking the
  general rate on the whole order with the books rate on the novel's line (10% for a 3%
  book): within one place the rates compete, they don't add. And a rate with "no place
  condition": the boundary is whose rate it is.
- **D:** order ← adjustment → item (one or the other); adjustment → adjustment_type (→ its
  parent type); sales_tax_lookup → geographic_boundary (Ch 2), → product_category (Ch 3). No
  line from the lookup to the adjustment: the rate is copied.
</details>

---

### Card 12 · V1 Ch 4 · Order status, terms and item associations (Figs 4.7–4.8)
- **Cue:** "Where does an order or a line stand, under which agreed terms, and which purchase will fill a sales line?"
- **Hook:** a parcel tracker with fine print
- **Mantra:** Status rows stack in time, terms carry typed numbers, on document or one item;
  purchase lines fill sales lines. Terms are **LIFTO**: Legal, Incentive, Financial,
  Threshold, Other. Financial is a bank, **PNC**: Payment due days, Nonperformance penalty
  %, Cancellation charge %. Legal is the **PNW NET**: Penalty-free cancel days, No exchange
  or refund, Warranty months; No compete after end days, Exclusive supplier, Termination
  notice days. Incentive: Year-end rebate %. Threshold: Quantity or Dollars not to exceed.
  Other: Delivery within days, Central contact required.

<details><summary>Key</summary>

- **S:** `order_status` (a status from Ch 2's shared `status_type`, ORDER_STATUS group, and a
  datetime; for the order **or** one line; the latest row is the current status) ·
  `order_term` + `term_type` (a condition agreed for the order **or** one line, with an
  optional number whose meaning, a percentage or days, comes from the type) ·
  `order_item_association` (a sales line filled by a purchase line, many to many; its FKs
  point at `sales_order_item` and `purchase_order_item`, so the direction is built in).
- **W:** one `status` column on the order forgets when each state was reached, and can't say
  the paper shipped while the copier waited. A column per condition (`cancel_fee`,
  `refund_days`) for every new term. And with no link from a sale to the purchase that fills
  it, nobody knows which customers wait on a late delivery.
- **T:** *(the naive-model trap until practice gives yours)* storing "backordered" or
  "shipped" and trusting it: those follow from the association, shipments and invoices, and a
  stored copy can contradict them. And reading a term's value without its type: 10 of what?
  Yours: the association pointed at the sales **order** (or owned by the purchase line), not a
  row between two lines. The link says which purchase fills which sale, never how many:
  when one purchase line fills several sales lines, the split isn't stored.
- **D:** order ← status → item (one or the other); status → status_type (Ch 2, ORDER_STATUS
  group); order ← term → item (one or the other); term → term_type; sales_order_item ←
  association → purchase_order_item. No quantity on the association.
</details>

---

### Card 13 · V1 Ch 4 · Requirements (Fig 4.9)
- **Cue:** "What is needed, by whom, by when, and which order lines commit to filling it?"
- **Hook:** a shopping list in pencil
- **Mantra:** A need answers the big 7: whose, what, where, whens, why, how many,
  and the budget. It wants features, must or nice, not a product; people hold it through
  dated roles, **RAR** (Responsible, Approver, Requester), and it moves through dated statuses; order lines commit
  up to what's left.

<details><summary>Key</summary>

- **S:** `requirement` (the need: description, `requirement_creation_date` (when we record
  it), `required_by_date` (when it's due), budget, quantity, reason; no from/thru, its life
  is its statuses;
  `requirement_origin` CUSTOMER or INTERNAL and `requirement_kind` PRODUCT or WORK, two
  independent sets; part of another requirement; needed at a facility) ·
  `product_requirement` (an optional product) + `desired_feature` (a Ch 3 feature, must-have
  or optional) · `order_requirement_commitment` (an order line committed to a need, with a
  quantity) · `requirement_role` + type (RESPONSIBLE_FOR, APPROVER, REQUESTER; dated) ·
  `requirement_status` (REQUIREMENT_STATUS group in Ch 2's `status_type`, dated).
- **W:** jumping straight to a draft order loses the need itself (by when, for how much,
  why, who asked). One need often takes several orders, and a need is described before any
  product is chosen.
- **T:** the place and the people as columns on the need (2026-11-13: the Laredo hotel and
  Congresos Mar as "party"; 11-14: Dr. Sanz and Residencia Olmo left out): the place is
  `facility_id`, the people requirement role rows (RESPONSIBLE_FOR, REQUESTER). The one-column design
  pictured as a column per pair: it is one column with a value per pair (CUSTOMER_PRODUCT),
  so "every customer need" lists values, and a new kind edits every such filter. A line's
  whole 100 committed where only 80 of the need was left: commit up to what's left. The
  description put on `product_requirement`: the subtype holds only the optional product;
  the description is the requirement's, beside its quantity.
- **D:** requirement → requirement (part of); requirement → facility (Ch 2);
  product_requirement (= requirement) → product (Ch 3, optional); product_requirement ←
  desired_feature → product_feature (Ch 3); requirement ← commitment → order_item;
  requirement ← role → party, → role type; requirement ← status → status_type (Ch 2).
</details>

---

### Card 14 · V1 Ch 4 · Requests and quotes (Figs 4.10–4.11)
- **Cue:** "Whom did we ask for information, proposals or prices, what did they quote, and which quote became an order?"
- **Hook:** sealed bids on the table
- **Mantra:** A request asks for information, a proposal or a quote; deadlined; sent to
  responding parties by a contact mechanism; its items carry needs, never a product.
  Roles: **OCA** (Originator, Contact, Approver).

  A quote is a **Proposal** or a **Product quote**; it runs issuer to receiver, dated, with
  terms on document or one item; its items price a product or work and answer request
  items. An order line accepts a quote item: until then it's only an offer. Roles: **PAC** (Preparer, Approver, Contact).

<details><summary>Key</summary>

- **S:** `request` + `request_type` (RFI, RFP, RFQ; request date, answer-by date) ·
  `request_item` (required-by date, quantity, maximum amount; no product) ·
  `requirement_request` (which needs an item carries, many to many) · `responding_party`
  (to whom, through which contact mechanism, when) · `request_role` · `quote` + `quote_type`
  (issued by, given to, valid from and thru) · `quote_item` (prices a product **or** a work
  effort; may answer a request item; accepted through `order_item.quote_item_id`) ·
  `quote_term` (on 4.7's `term_type`) · `quote_role`. A proposal and a product quote are
  built alike: the vendor chose a proposal's lines, the buyer's request named a product
  quote's. A quote is an offer until an order line accepts it. Two soft rules (queries): a
  need younger than the request carrying it, a quote older than the request it answers.
- **W:** requests and quotes kept as e-mails, or as draft orders marked "quoted": no link from
  the question to the needs behind it, no room for competing offers, and an offer mixed up
  with a commitment.
- **T:** a request for proposal for "send us your prices" (a request for quote): the type
  is what we ask for, not "the vendor picks the product", which holds for every request.
  One need written as one request item per supplier, each with its party, mechanism and
  date: those are responding parties on the request, and every supplier gets the same
  items. A valid thru stored inclusive. Also: reaching the quoted product through request
  item → requirement → product: the supplier may quote something else (Table 4.15's black
  pens for a blue need, recycled paper). A quote item without its quantity: the price list
  isn't an offer until it says how many. Yours: the pads line written with its quantity
  but not its price (€35), and the quote's terms given the quote's validity dates
  (2026-12-07b): a quote term is a type and a value, no dates. Quantities written 1 and 1
  when the quote answers a request for 3 and 200: the offered quantity is the one quoted,
  not a placeholder; and the items left untied to the request items they answer.
- **D:** request ← request_item ← requirement_request → requirement; request ←
  responding_party → party, → contact_mechanism; request ← request_role → party; quote →
  party ×2 (issued by, given to); quote ← quote_item → product | work_effort (arc);
  quote_item → request_item (a response to); order_item → quote_item (the acceptance of);
  quote ← quote_term → quote_item (arc), → term_type; quote ← quote_role → party. The chain:
  requirement → request item → quote item → order item → commitment back to the requirement.
</details>

---

### Card 15 · V1 Ch 4 · Agreements (Figs 4.12–4.13)
- **Cue:** "Which standing agreements do we have, with whom, and which of their clauses apply to this order line?"
- **Hook:** a tabbed binder
- **Mantra:** Agreements name parties by role, maybe a relationship, and are typed **PEO**;
  items nest, are **SPES**, and apply to product, organization, place (none = no limit);
  addenda amend a clause **or** the whole, written then effective (none = draft), the old
  and new value in their text.

<details><summary>Key</summary>

- **S:** `agreement` + `agreement_type` (a hierarchy: PRODUCT over SALES and PURCHASE,
  EMPLOYMENT, OTHER over PARTNERSHIP and DISTRIBUTION; named from our seat: what we sign
  as seller is our SALES_AGREEMENT; signed on a date, in force from and thru) ·
  `agreement.party_relationship_id` (optional: the relationship it formalizes; starts while
  it's current, may outlive it) ·
  `agreement_role` + `agreement_role_type` (any number of parties in typed roles:
  SUPPLIER, CUSTOMER, EMPLOYER, EMPLOYEE, PARTNER, DISTRIBUTOR, SIGNATORY) ·
  `agreement_item` + `agreement_item_type` (SECTION, PRICING_PROGRAM, EXHIBIT,
  SUB_AGREEMENT; numbered; part of another item in the same agreement; a sub-agreement is an
  item, with no parties or dates of its own) · `agreement_organization_applicability`,
  `agreement_product_applicability`, `agreement_geographical_applicability` (what a clause
  is limited to; none of a kind = no limit) · `addendum` (on the agreement **or** one item;
  created and effective dates; no effective date = a draft, not yet in force; once in force,
  the agreement row is updated; the addendum's text says the old and the new value, since
  the row loses the old one and a draft's new one is nowhere else).
- **W:** contracts as files in a folder, or contract columns on the customer: one contract
  per customer, two parties at most, no clause-level scope, and changes typed over what was
  signed.
- **T:** *(the naive-model trap until practice gives yours)* keeping only the party
  relationship: Table 4.16's three partners fit no single relationship. And editing a
  clause's text in place instead of adding an addendum. Yours: the extension applied by
  copying the agreement row and repointing its clauses (the addendum keeps the history, and
  the row is updated once it's in force); addenda naming neither the clause nor the
  agreement, with one date for two (twice: the foreign key goes on every addendum); the exhibit nested under the section above it.
- **D:** agreement → agreement_type (→ parent type); agreement → party_relationship
  (optional, Ch 2) → party_role ×2 → party; agreement ← agreement_role → party, →
  agreement_role_type; agreement ← agreement_item → agreement_item_type, → agreement_item
  (part of, same agreement); agreement_item ← organization | product | geographical
  applicability → organization | product | geographic_boundary; addendum → agreement |
  agreement_item (arc). The rule: the relationship's two ends play roles in the agreement.
</details>

---

### Card 16 · V1 Ch 4 · Agreement terms and pricing (Figs 4.14–4.16)
- **Cue:** "Under which terms and at which prices did we agree, and which of them govern this order line?"
- **Hook:** a price sheet against an order line
- **Mantra:** Terms hang on the agreement or one item; agreed prices are price components on
  a pricing program. No key from the order: the rule finds the agreement, and the line keeps
  only the program that priced it.

<details><summary>Key</summary>

- **S:** `agreement_term` (on the agreement **or** one item; a value, from and thru dates
  inside the agreement's) · `term_type` (a hierarchy: LEGAL, FINANCIAL, INCENTIVE, THRESHOLD,
  OTHER at the top; shared with order and quote terms; when no type fits, add one under its
  kind) · `agreement_pricing_program` (a
  subtype table of `agreement_item`) · `price_component.agreement_item_id` (null = a list
  price) · the view `order_item_agreement_item` (which items govern a line, sales or purchase)
  · `order_item.priced_under_agreement_item_id` (the program that priced the line that day, a
  snapshot beside the view).
- **W:** conditions buried in the contract's text, or a column per kind (`max_quantity`,
  `exclusive_flag`); agreed prices in a `contract_price` table that repeats every pricing
  condition; an `agreement_id` typed on the order.
- **T:** *(the naive-model trap until practice gives yours)* storing `agreement_id` on the
  order: several items govern one line at once (a price program here, an exclusivity there),
  and a typed key goes stale or is keyed wrong. And recording a cap that no query adds up.
  Yours: a half-year cap dated with the whole agreement; a rebate typed as a
  non-performance penalty; an order placed before the agreement started counted as governed;
  terms written without what they sit on (the cap belongs on its clause); a term left out
  because no type fitted; the program's price component written without its value or
  type (€14, BASE_PRICE, 2026-12-07b); a clause's term said to cover "the orders that
  carry its items": a clause governs order lines, and one order may mix lines of two
  clauses.
  Yours: calling the view that finds the governing clause a data-quality query; the
  view answers, the query catches lines that disagree with it.
- **D:** agreement_term → term_type (→ its kind), → agreement | agreement_item (arc);
  agreement_item ← agreement_pricing_program ← price_component (Ch 3's conditions: region,
  quantity break), its product inside the program's applicability; order_item ⇢
  agreement_item, derived: the agreement in force on the order date, the other side in an
  agreement_role (the customer on a sale, the supplier on a purchase), the item's applicability matching (organization, product, ship-to
  boundary); order_item → agreement_pricing_program (priced under, stored). Checks: dates
  inside the agreement's; the charged price against the agreement price; a running total
  past a threshold; a stored program the view no longer matches.
</details>

---

### Card 17 · V1 Ch 5 · Shipments, items and status (Figs 5.1–5.2)
- **Cue:** "What is being shipped, from whom and where to whom and where, which way does it go, and did it leave and arrive as planned?"
- **Hook:** a van with plans in marker and a stamped log
- **Mantra:** Party and address to party and address. The type is the direction: out, a
  **customer shipment** or **purchase return**; in, a **purchase shipment** or **customer
  return**; ours to ours, a **transfer**; theirs to theirs, a **drop shipment**. Its flags
  match the parties. A line is a good or a description, and may answer another; estimates on
  the header, one milestone per status.

<details><summary>Key</summary>

- **S:** `shipment` (estimated ready, ship and arrival dates, latest cancel date, estimated
  and actual cost; shipped from and to a `party` and a `postal_address`; an inquiry
  `contact_mechanism`; a receiving `telecommunications_number`) · `shipment_type` (a
  hierarchy: OUTGOING over CUSTOMER_SHIPMENT and PURCHASE_RETURN, INCOMING over
  PURCHASE_SHIPMENT and CUSTOMER_RETURN, TRANSFER, DROP_SHIPMENT; `from_internal` and
  `to_internal` flags, ours) · the view `shipment_end` (whose ends are ours, from
  INTERNAL_ORGANIZATION roles) · `shipment_item` (a `good` or a contents description, a
  quantity, numbered within its shipment, maybe in response to another line) ·
  `shipment_response_rule` (ours: which shipment type may answer which) ·
  `shipment_status` (SHIPMENT_STATUS group in Ch 2's `status_type`: scheduled, shipped, in
  route, delivered, cancelled; a datetime; a milestone log, one row per type).
- **W:** a ship date, a carrier and a "quantity shipped" on the order: no room for a line in
  two trucks or a truck for two orders, for returns and transfers with no order, or for a
  drop ship we never touch. And the real ship date typed over the estimate: "was it late?"
  is gone.
- **T:** *(the naive-model trap until practice gives yours)* pointing the shipment line at
  the order line: a line of pens filling two orders, or a return with no order, has nowhere
  to go. And trusting the type alone for the direction, when the parties at each end say
  otherwise. And making the addresses `not null`: the scheduled shipment, docks not known
  yet, can't exist.
  Yours: a drop ship explained by "no facility of ours" (the ends are parties); and
  checking the flags without saying against what: each party's INTERNAL_ORGANIZATION role.
  And one truck's cost given to "both orders": it goes once, on the shipment.
  The real date put on the shipment as a column: it's a dated status. And every role row
  written, but no from- or to-party on the shipment itself.
- **D:** shipment → shipment_type (→ its group); shipment → party ×2 (sender, receiver;
  Ch 2), → postal_address ×2 (source, destination), → contact_mechanism (inquiry), →
  telecommunications_number (receiving); shipment ← shipment_item → good (Ch 3), →
  shipment_item (in response to); shipment ← shipment_status → status_type (Ch 2,
  SHIPMENT_STATUS group); shipment_type ← shipment_response_rule ×2 (answering, answered).
  Rules: the type's flags match the parties' INTERNAL_ORGANIZATION roles and agree with
  their group; each address is one its party has on file, and both are set once past
  SCHEDULED; a response pair is one the rule table lists, never within one shipment.
</details>

---

### Card 18 · V1 Ch 5 · Shipments and orders (Fig 5.3)
- **Cue:** "Which order lines does a shipment line fill, how much of each, and did what went out match what was ordered?"
- **Hook:** a packing slip stapled to two orders
- **Mantra:** Lines meet in pairs with their own quantity: one order line over many trucks,
  one truck line for many orders; full is a sum; same good, same place, no overdraw, right
  kind; shipped features beside ordered ones.

<details><summary>Key</summary>

- **S:** `order_shipment` (an `order_item` from Ch 4 and a `shipment_item`, with the
  quantity shipped; the pair identifies it) · `shipment_item_feature` (a Ch 3
  `product_feature` the shipment line went out with) · what was ordered: Ch 4's feature
  lines under the order line.
- **W:** a `shipment_id` on the order, or an `order_item_id` on the shipment line. The first
  can't say which line or how much; the second can't let one truck line fill two orders.
  And "shipped" typed in as a status.
- **T:** *(the naive-model trap until practice gives yours)* linking ORDER to SHIPMENT: which
  line, and how much of it, is lost. And storing "shipped in full" instead of adding up the
  quantities.
  Yours: the shipped colour written as a second shipment line, copying the order. And a
  supplier's delivery tied to a sales line because the shipment looked fine on its own:
  check that the two fit together.
- **D:** order_item (Ch 4) ← order_shipment → shipment_item (a quantity); shipment_item ←
  shipment_item_feature → product_feature (Ch 3); the order line's own features: its
  feature lines (ordered for). Checks: the same good; the line's ship-to is the shipment's
  destination; no shipment line drawn on beyond its quantity; sales lines on customer
  shipments, purchase lines on purchase shipments, either on a drop ship. Derived: the
  orders on a shipment; shipped in full = the sum against the line's quantity.
</details>

---

### Card 19 · V1 Ch 5 · Packages and receipts (Fig 5.4)
- **Cue:** "Which packages hold which lines, how much of an incoming package was accepted or rejected and why, where did it go, and which order line does it settle?"
- **Hook:** a box cutter and a clipboard
- **Mantra:** Lines ride in boxes, each with its quantity; the contents name the shipment. A
  receipt counts one good out of one box: accepted into stock, rejected for a reason,
  settling one order line; only where goods reach us; receiver and inspector sign.

<details><summary>Key</summary>

- **S:** `shipment_package` (the date it was made up; no FK to `shipment`) ·
  `packaging_content` (a shipment line in a package, with the quantity packed) ·
  `shipment_receipt` (within a package; of a `good`, stored into an `inventory_item`,
  applied to an `order_item`, all three optional; time, what the receiver wrote, quantity
  accepted, quantity rejected, a `rejection_reason`) · `shipment_receipt_role` + type
  (receiver, inspector) · the view `shipment_package_shipment` (a package's shipment, from
  its contents).
- **W:** a "received" tick or a received quantity on the order line or the shipment line:
  nothing says which box, how much was rejected and why, who signed, or where it was put
  away, and each partial delivery overwrites the last.
- **T:** *(the naive-model trap until practice gives yours)* counting receipts per shipment
  line and forgetting the package: 1149's three lines share one box, 1146's pencils fill two.
  And trusting the receipt's own order line without checking it against ORDER SHIPMENT.
  Yours: a transfer given neither receipt nor issuance because it's "us to us": each
  warehouse has its own stock, so it needs both. A receipt written with no box: the package
  is the one link it can't do without. The good made mandatory: a gadget outside
  the catalogue has none. "The last order is filled last", used to say which order is short:
  only the receipt's own order line says it. And a receipt taken for an invoice or an order:
  it's the count of goods in.
  Two lines in one box packed as a single row of 150: 150 of what?
- **D:** shipment_item ← packaging_content → shipment_package ← shipment_receipt → good
  (Ch 3), → inventory_item (Ch 3), → order_item (Ch 4), → rejection_reason;
  shipment_receipt ← shipment_receipt_role → party (Ch 2), → role type. Derived: a package's
  shipment, through its contents. Checks: one shipment per package; no more packed than the
  line carries; the receipt's good in its package; no more counted than it holds; a
  rejection needs a reason; an accepted good needs its stock; no empty good while one in
  the package is uncounted; the receipt's order line tied to its shipment line by ORDER
  SHIPMENT; receipts only on shipments that end at one of ours.
</details>

---

### Card 20 · V1 Ch 5 · Issuances and picklists (Fig 5.5)
- **Cue:** "Which stock was pulled for each outgoing line, by whom and from which picklist, and does each quantity on hand still match its movements?"
- **Hook:** a pick sheet beside a stock ledger
- **Mantra:** The sheet plans, the issuance takes: from one stock, maybe for a shipment line,
  maybe by a sheet line; only where goods leave us, from that address; issuer and approver
  sign. On hand is received minus issued plus counted.

<details><summary>Key</summary>

- **S:** `item_issuance` (from an `inventory_item`; for a `shipment_item` and by a
  `picklist_item`, both optional; issued datetime, quantity) · `picklist` (date created) +
  `picklist_item` (an inventory item and a quantity to pick) · `item_issuance_role` + type
  (issuer, approver).
- **W:** a "quantity shipped" on the shipment line and a quantity on hand typed over by
  hand: nothing says which stock was drained, who pulled it or whether the pick was
  followed, and the stored total drifts from what really came and went without anyone
  noticing.
- **T:** *(the naive-model trap until practice gives yours)* tying an issuance to its box
  (the figure's stray label) or a picklist to one shipment; and checking the quantity on
  hand from zero when the stock predates the system, with no opening count. Yours: a
  transfer with no issuance because the goods stay ours: they still leave one warehouse's
  stock. And the good wanted on the issuance: its stock already says it.
  Goods for our own office put on the customer's line: they leave the shelf, not on a truck.
  A transfer written as one issuance, from the wrong stock, with no receipt at the other
  end: it leaves one stock (an issuance) and reaches another (a receipt).
  The opening count written with no date, twice: it belongs on the day the system started, or
  the shelf reads below nothing until the count.
- **D:** inventory_item (Ch 3) ← item_issuance → shipment_item (optional), → picklist_item
  (optional) → picklist; picklist_item → inventory_item; item_issuance ←
  item_issuance_role → party (Ch 2), → role type. Derived: a picklist's shipments, through
  its issuances. Checks: the issued good is the line's; no more issued than the line
  carries; the issuance's stock is its picklist item's; issuances only on shipments that
  leave one of ours, from stock at the ship-from address; qoh = receipts − issues +
  variances.
</details>

---

### Card 21 · V1 Ch 5 · Shipping documents and route segments (Figs 5.6–5.7)
- **Cue:** "Which papers cover a shipment, one of its lines or one of its boxes, and by which legs, carriers, methods and trucks does it travel, planned against actual?"
- **Hook:** a bill of lading clipped to a truck's logbook
- **Mantra:** One paper, one thing: shipment, line or box. Eight kinds, all leaves: three for
  the load (**bill of lading, manifest, packaging slip**), three for the border (**export,
  port charges, tax and tariff**), one for danger (**hazardous materials**), one **other**.
  Numbered legs, facility to facility, each with a party in its **CARRIER role** and a method
  it offers, plan beside actual. Our truck's trip is one run: its miles count once.

<details><summary>Key</summary>

- **S:** `document` (a type, a description) + `document_type` (a tree: the
  SHIPPING_DOCUMENT row over eight kinds as rows; the mantra's load, border and danger
  groups are only a memory aid, not rows, and don't say which level a paper covers) · `shipping_document` (shares the
  document's key; for a `shipment`, a `shipment_item` or a `shipment_package`, exactly
  one) · `shipment_route_segment` (numbered within its shipment; method and carrier role
  required; run, from and to facility optional; estimated and actual start and arrival) ·
  `shipment_method_type` · `carrier_shipment_method` (what each carrier offers) ·
  `vehicle_run` (ours: one trip of one vehicle, its start, start and end mileage and fuel,
  once; blank on a carrier's leg) · `fixed_asset` + type (VEHICLE; one table for all
  assets, shared with Chs 6 and 8).
- **W:** a bill-of-lading number, a carrier and a tracking number as columns on SHIPMENT:
  one kind of paper at one level, one carrier for the whole trip, a carrier that's only a
  label (no phone, no freight invoice), and no way to tell which truck or leg ran late.
  Mileage and fuel on each leg, as the book draws them: a shared trip counted twice.
- **T:** *(the naive-model trap, then yours)* facilities on the shipment instead of its
  legs; a packing slip that also names its shipment, a copy that can only contradict.
  Yours: a workshop's fire policy filed as a shipping document that covers nothing: it's a
  document, with no shipping row. A run with no truck or start.
  A leg's carrier written as a bare party: it's a party in the CARRIER role. A shipment's
  only leg numbered 2: the numbers restart in each shipment.
  Yours: every paper tied to the shipment, when the bill covers the load, the hazardous
  paper a line, the slip a box. Legs written with no carrier: each names who carried it,
  our own CARRIER role included. Two shipments on one trip read as bad data or a
  duplicate leg to delete: each keeps its leg, and both point at one run. A blank run on
  a carrier's leg read as missing: it doesn't apply. Two blank facilities read as a chain
  that holds: it's "can't tell". The status history taken for a cache of the legs: it's
  the shipment's own record. A supplier's facility left empty by rule: fill it when its
  paperwork names it.
- **D:** document → document_type (→ its parent); shipping_document (is a document) →
  shipment | shipment_item | shipment_package; shipment ← shipment_route_segment →
  shipment_method_type, → party_role (Ch 2, CARRIER), → vehicle_run → fixed_asset (Ch 8,
  VEHICLE), → facility (Ch 2) twice; carrier_shipment_method → party_role, →
  shipment_method_type. Checks: a shipping document names exactly one level; a document's
  type is a leaf; a shipping row exactly when the type sits under SHIPPING_DOCUMENT; the
  carrier role is a carrier and offers the leg's method; a run's asset is a vehicle; leg
  times and run mileage run forward; each run starts at its vehicle's last end mileage (a
  gap is an unrecorded trip, an overlap a trip recorded twice); legs chain where both ends
  are known; no leg number or carrier method twice.
</details>

---

### Card 22 · V1 Ch 6 · Work requirements and roles (Figs 6.1–6.2)
- **Cue:** "What work is needed, of which type, on which product, machine or deliverable; whose need is it, and who answers for it, since when?"
- **Hook:** a job board, nobody on the job yet
- **Mantra:** A need for work, not the job. Its type picks one target: product, machine or
  deliverable; many machines, many child needs. People hold it in dated roles, **RAR**
  (Responsible, Approver, Requester) plus created for and created by; one responsible at a
  time.

<details><summary>Key</summary>

- **S:** `work_requirement` (shares Ch 4's `requirement` key; an optional `product`,
  `fixed_asset` or `deliverable`) · `requirement_type` (a tree: PRODUCT_REQUIREMENT, and
  WORK_REQUIREMENT over PRODUCTION_RUN, INTERNAL_PROJECT and MAINTENANCE, repairs included; blank is
  fine for goods, never for work) · `deliverable` + type (what a project hands over: the 2002
  plan) · `fixed_asset` (gains acquired, last and next service, capacity) ·
  `requirement_role` (Ch 4's, dated, with a comment: RESPONSIBLE_FOR answers for it,
  APPROVER gave the OK, REQUESTER asked, CREATED_FOR whose need, CREATED_BY typed it in).
- **W:** one `job` table with `product_id`, `machine_id`, `report_name` and
  `responsible_party_id`: the need welded to the job that fills it, so a need nobody has
  started can't exist, and a stand-in for the responsible person overwrites them.
- **T:** *(the naive-model trap until practice gives yours)* a second machine column, or a
  list of machines, for "Repair 14 PCs": once they're known, one child need per PC, and the
  parent's machine stays blank on purpose.
  Yours: the need and the job swapped: `work_requirement` is the need, `work_effort` the job
  that fills it. And the kind and type check taken for one on the job: it looks only at
  `requirement`, a WORK kind with a type under WORK_REQUIREMENT.
- **D:** requirement (Ch 4) → requirement_type (→ its parent); requirement → requirement
  (part of); work_requirement (is a requirement) → product (Ch 3) | fixed_asset (Ch 5) |
  deliverable → deliverable_type, all optional; requirement ← requirement_role → party
  (Ch 2), → requirement_role_type (Ch 4). Checks: a leaf type that agrees with the kind;
  work needs typed and with their row; maintenance names a machine unless it's
  split into parts; a production run names a product and a quantity; assets dated; a role
  row once; one responsible at a time.
</details>

---

### Card 23 · V1 Ch 6 · Work effort generation (Fig 6.3a)
- **Cue:** "What work is planned and done, at what level and for what purpose, where, which needs and order lines does it fill, and how many did a production run make and reject?"
- **Hook:** a foreman with two clipboards: needs and orders
- **Mantra:** The job fills; needs and work lines get filled, many to many. How big, always:
  **program, project, phase, task, activity**. What for, if one fits: **production run,
  maintenance, work flow, research**. Only a run counts, made and rejected; its product comes
  through its links, so a mixed run splits.

<details><summary>Key</summary>

- **S:** Ch 2's `work_effort` gains actual start, completion and hours, special terms, an
  optional `facility` and an optional `work_effort_purpose_type` (PRODUCTION_RUN,
  MAINTENANCE, WORK_FLOW, RESEARCH) beside its required `work_effort_type` (the level:
  PROGRAM, PROJECT, PHASE, TASK, ACTIVITY, and JOB for the runs, from 6.4) ·
  `production_run` (shares the effort's key: to produce, produced, rejected; no product) ·
  `work_requirement_fulfillment` (effort ↔ work requirement, no quantity) ·
  `order_item_kind` (PRODUCT unless marked WORK) · `work_order_item_fulfillment` (effort ↔
  WORK order line, no quantity) · Ch 4's `order_requirement_commitment`, the other path:
  line, need, job.
- **W:** a job with one `requirement_id` and one `order_item_id`: 28045 fills two needs, and
  ACME's line takes two runs.
- **T:** *(the naive-model trap until practice gives yours)* looking for the product on the
  production run (it comes through the need or the line); summing a shared run against each
  need it fills.
  Yours: two runs filling one need read as a job split into runs: each run is a job of its
  own, and a split is 6.4's breakdown. And a need said to fulfill an order line: only the
  job fulfills; the need is a stop on the way.
- **D:** work_effort → work_effort_type (Ch 2), → work_effort_purpose_type (optional), →
  facility (Ch 2, optional); production_run (is a work_effort); work_requirement_fulfillment
  → work_effort, → work_requirement; work_order_item_fulfillment → work_effort, →
  order_item (Ch 4, WORK); order_requirement_commitment (Ch 4) → order_item, → requirement.
  6.3b drops the direct path. Checks: a production_run row exactly when the purpose says so;
  direct links only to WORK lines; no link twice. Lists to look through, not errors: jobs
  with no purpose (no OTHER row to hide in); unsplit runs leading to two products; WORK
  lines with no job yet; jobs scheduled after their need was due.
</details>

---

### Card 24 · V1 Ch 6 · Work effort breakdown (Fig 6.4)
- **Cue:** "What is this work made of, which parts serve two jobs, what must finish before what or run alongside, which effort redoes which, and what's the standard time for each kind of work?"
- **Hook:** a Gantt chart pinned on the factory wall: bars nested under bars, arrows from
  one bar's end to the next one's start, and one set-up bar with two parents

- **Mantra:** Efforts link to efforts: part-of, before, alongside, one typed dated table.
  Kinds of work carry standard hours.

<details><summary>Key</summary>

- **S:** `work_effort_association` (from effort, to effort, `from_date`, `thru_date`) typed
  by `work_effort_association_type` (BREAKDOWN; DEPENDENCY over PRECEDENCY and CONCURRENCY)
  · `work_effort.version_of_work_effort_id` ("redone via") · Ch 2's `work_effort_type`
  gains a parent: the levels (PROGRAM to ACTIVITY, plus JOB) group the kinds of work, each
  with its standard hours.
- **W:** a `parent_id` on the effort: Table 6.6's set-up 120001 serves runs #1 and #2, and
  "set-up before operating" has nowhere to go.
- **T:** *(the naive-model trap until practice gives yours)* reading a concurrency from one
  end only; a breakdown that loops back on itself.
- **D:** work_effort_association → work_effort (from), → work_effort (to), →
  work_effort_association_type (→ parent); work_effort → work_effort (version of, optional),
  → work_effort_type (→ parent, the level). Checks: no grouping row as a type; no cycle; a
  precedency's second effort not scheduled before the first ends.
</details>

---

### Card 25 · V1 Ch 6 · Work effort assignments and time (Figs 6.5–6.6)
- **Cue:** "Who works on this effort, as what, where and when; what can each party do; what state is the work in; and who spent how many hours on which effort, on whose approved timesheet?"
- **Hook:** a project room door with a roster of dated name badges (one a consulting firm's
  logo), a skills chart beside it, and a punch clock whose cards are stamped with job
  numbers
- **Mantra:** Parties take efforts in dated roles; skills describe the party. Workers book
  hours on efforts, gathered per timesheet.

<details><summary>Key</summary>

- **S:** `work_effort_party_assignment` (effort, party, `work_effort_role_type`, optional
  facility, from, thru, comment) · `party_skill` (years, rating) + `skill_type` ·
  `work_effort_status` (a dated history, Ch 2's `status_type` under WORK_EFFORT_STATUS) ·
  `timesheet` (a WORKER party role, a period) · `time_entry` (timesheet, effort, from and
  thru datetimes, hours) · `timesheet_role` + type (approver, keyed in by) · WORKER over
  Ch 2's EMPLOYEE and CONTRACTOR.
- **W:** an `assigned_to` and an `hours` column on the job: one person, no role, no dates,
  no "when" for the hours; John Smith's return after his vacation and USA Consulting
  can't be held.
- **T:** *(the naive-model trap until practice gives yours)* hanging time on the assignment
  (it hangs on the effort, so time without an assignment slips through); PERSON where the
  book says PARTY.
- **D:** work_effort_party_assignment → work_effort, → party (Ch 2), → work_effort_role_type,
  → facility (Ch 2, optional); party_skill → party, → skill_type; work_effort_status →
  work_effort, → status_type (Ch 2); timesheet → party_role (Ch 2, a WORKER); time_entry →
  timesheet, → work_effort; timesheet_role → timesheet, → party, → timesheet_role_type.
  Checks: no overlapping assignment; a skill once; statuses from the group, once each,
  completed after started; worker timesheets; entries inside their sheet and their span; no
  self-approval.
</details>

---

### Card 26 · V1 Ch 6 · Work effort rates (Fig 6.7)
- **Cue:** "What does an hour of this person on this job cost us and bill the client, regular or overtime, on a given day, and what's the standard rate for a position or a party?"
- **Hook:** a pay slip and an invoice side by side for the same hours, three price tags
  stapled above them: one for the job title, one for the person, one for this job only

- **Mantra:** Hours × the rate in force. Rates are dated and typed, on a position type, a
  party or an assignment; the most specific wins.

<details><summary>Key</summary>

- **S:** `rate_type` (regular and overtime, billing and pay) · `work_effort_assignment_rate`
  (assignment, rate type, from, thru, rate) · `party_rate` (party, …) ·
  `position_type_rate` (position type, …) · `position_type`, built ahead of Ch 9.
- **W:** an `hourly_rate` column on the person: billing and pay can't differ, a raise
  rewrites past invoices, and Table 6.11's six rows (two of them after the raise) can't be
  held.
- **T:** *(the naive-model trap until practice gives yours)* expecting the model to say
  which rate wins (it's a business rule; the cost query takes the assignment's, else the
  party's); dropping the overtime rate once it equals regular.
- **D:** work_effort_assignment_rate → work_effort_party_assignment (→ work_effort, →
  party), → rate_type; party_rate → party (Ch 2), → rate_type; position_type_rate →
  position_type, → rate_type. Checks: two rates of one type in force at once for the same
  owner; an assignment rate outside its assignment's dates.
</details>

---

### Card 27 · V1 Ch 6 · Inventory and fixed asset assignments (Figs 6.8–6.10)
- **Cue:** "Which stock did this job use up; which machines, vehicles and tools are booked on which job and when; and who has which asset checked out, active or lost?"
- **Hook:** a workshop booking board with machine names down the side and job cards pinned
  in dated slots, a bin of used-up parts below, and a sign-out sheet by the door where one
  line says LOST
- **Mantra:** Jobs use up stock items and book assets, one job at a time. Assets also go
  out to parties, active or lost.

<details><summary>Key</summary>

- **S:** `work_effort_inventory_assignment` (effort, inventory item, quantity) ·
  `work_effort_fixed_asset_assignment` (effort, asset, status, from, thru, allocated cost,
  comment) · `party_fixed_asset_assignment` (party, asset, status, …) · `fixed_asset_type`
  nests, its top rows the subtypes PROPERTY, VEHICLE, EQUIPMENT, OTHER · `fixed_asset`
  gains a description and a capacity unit · statuses: two groups in Ch 2's `status_type`
  (requested, assigned; active, lost).
- **W:** a `materials` text and a `machine_id` on the job: no stock count can use the text,
  one machine per job, no dates, so nobody sees the labeler is double-booked.
- **T:** *(the naive-model trap until practice gives yours)* pointing use at the GOOD
  instead of the INVENTORY ITEM; trusting a thru date to say an asset was lost.
- **D:** work_effort_inventory_assignment → work_effort, → inventory_item (Ch 3);
  work_effort_fixed_asset_assignment → work_effort, → fixed_asset, → status_type (Ch 2);
  party_fixed_asset_assignment → party (Ch 2), → fixed_asset, → status_type; fixed_asset →
  fixed_asset_type (→ parent), → unit_of_measure (Ch 3). Checks: an item twice on one
  effort; a serialized item used more than once; one asset on two jobs or two holders at
  once; a foreign status; a capacity with no unit; an asset used after it was lost.
</details>

---

### Card 28 · V1 Ch 6 · Work effort standards and results (Figs 6.11–6.12)
- **Cue:** "What does a kind of work normally need and break into, is there enough for the jobs planned, and what did each job actually produce or repair?"
- **Hook:** a recipe card clipped to a finished cake: the card lists the ingredients, the
  tins and the cooks for "a large batch"; the plate shows what came out of this one

- **Mantra:** The kind of work holds the recipe (skills, goods, asset types, its own
  breakdown); the job records what came out.

<details><summary>Key</summary>

- **S:** `work_effort_skill_standard` (type, skill type, people, duration, cost) ·
  `work_effort_good_standard` (type, good, quantity, cost) ·
  `work_effort_fixed_asset_standard` (type, asset type, quantity, duration, cost) ·
  `work_effort_type_association` (from type, to type, 6.4's association type) ·
  `work_effort_type` repairs an asset type or produces a deliverable type or a product (at
  most one) · `work_effort_inventory_produced`, `work_effort_deliverable_produced` ·
  `work_effort.repaired_fixed_asset_id`.
- **W:** copying the materials list onto every job, or keeping it in a spreadsheet: no way
  to predict what next month's jobs need, or to compare it with what they used.
- **T:** *(the naive-model trap until practice gives yours)* pointing a standard at a real
  asset or stock item; mixing the type's parent ("a kind of") with its association ("made
  of"); expecting a quantity on what was produced.
- **D:** work_effort_skill_standard → work_effort_type, → skill_type; good standard → good
  (Ch 3); fixed asset standard → fixed_asset_type; work_effort_type_association →
  work_effort_type (from, to), → work_effort_association_type; work_effort_type →
  fixed_asset_type | deliverable_type | product (an arc); inventory produced → work_effort,
  → inventory_item (Ch 3); deliverable produced → work_effort, → deliverable; work_effort →
  fixed_asset (repaired). Checks: a grouping row as a type association; a kind twice in one
  type's standards; a repair of another asset than the need names.
</details>

---

### Card 29 · V1 Ch 7 · Invoices and invoice items (Fig 7.1a)
- **Cue:** "What does this bill charge for, line by line, and which lines are tax, fees, discounts or corrections of other lines?"
- **Hook:** a till receipt where the tax, the delivery fee and yesterday's refund are all
  printed as lines, each with an arrow to the line it touches
- **Mantra:** Every charge is a typed line; an adjustment points at what it adjusts, a
  feature at what it was sold with.

<details><summary>Key</summary>

- **S:** `invoice` (date, message, description; `invoice_kind` SALES or PURCHASE) ·
  `invoice_item` (seq within the invoice, taxable flag, quantity optional and signed, amount
  per unit; for a product, a feature, a serialized inventory item, or only a description;
  "adjusted by" and "sold with", both recursive) · `invoice_item_type` (ACQUIRING_ITEM over
  product, feature, work effort, time entry; ADJUSTMENT over discount, surcharge, sales tax,
  shipping and handling, fee, miscellaneous: 7.1b's two subtype sets as top rows).
- **W:** `tax_amount` and `freight_charge` columns on the invoice and one `product_id` per
  line: a new fee is a schema change, a discount on one line has nowhere to go, two servers
  with different features can't keep them apart, and a mistake gets fixed by editing a legal
  document.
- **T:** *(the naive-model trap until practice gives yours)* correcting a billed quantity in
  place instead of adding a −2 line that points back; putting the product and its feature on
  one line; tying an invoice-level tax to a line.
- **D:** invoice ← invoice_item → invoice_item_type (→ parent type); item → product,
  product_feature, inventory_item (Ch 3; all optional); item → item (adjustment for; sold
  with). Checks: a seq twice on one invoice; a grouping-row type; a line that bills nothing; a
  feature not sold with a product line of its invoice; an adjustment of another invoice's
  line, or a correction of another product; an inventory item of a different product.
</details>

---

### Card 30 · V1 Ch 7 · Invoice parties and billing accounts (Figs 7.2–7.3a)
- **Cue:** "Who is billed and who bills, where did the invoice go, who else touched it, and when it's billed to an account, who actually owes?"
- **Hook:** a family phone bill addressed to the account, not the person; inside the
  envelope, the account card lists Mum as primary payer and whoever is secondary this year

- **Mantra:** Billed from a party, billed to a party or an account; sent anywhere; extra
  people are dated roles.

<details><summary>Key</summary>

- **S:** `invoice` gains billed to (party), billed from (party, mandatory), addressed to and
  sent from (any contact mechanism), and `billing_account_id` in an arc with billed to ·
  `invoice_role` (party, type, datetime, percentage) + `invoice_role_type` (entered by,
  approver, sender, receiver) · `billing_account` (from, thru, description, billed at a
  contact mechanism) · `billing_account_role` (party, type, from, thru) +
  `billing_account_role_type` (primary payer, secondary payer, service rep, manager, sales
  rep). Ch 4's orders gain a requested bill-to account, in an arc with the bill-to role.
- **W:** a `customer_id` and a `billing_address` on the invoice: no e-mailed bills, no
  approver or clerk, no way to bill a household account whose payers change, no splitting one
  customer's office supplies from its consulting.
- **T:** *(the naive-model trap until practice gives yours)* pointing billed to at an account
  *and* a party; reading "who owes" off the account without the invoice date; addressing a bill
  to any mechanism the party has instead of one it uses for billing.
- **D:** invoice → party (billed to | billing_account: the arc), → party (billed from), →
  contact_mechanism (addressed to, sent from; Ch 2); invoice ← invoice_role → party, →
  invoice_role_type; billing_account → contact_mechanism (billed at); billing_account ←
  billing_account_role → party, → billing_account_role_type; sales_order, purchase_order (Ch
  4) → billing_account. Checks: addressed where the party takes no bills; a mechanism the
  sender doesn't hold; a role twice; an account invoice outside the account's dates or
  addressed off the account; two primary payers at once; no primary payer on the date.
</details>

---

### Card 31 · V1 Ch 7 · Invoice status and terms (Fig 7.4)
- **Cue:** "Where is this bill now and since when, and what are its payment terms, late fees and line-level conditions?"
- **Hook:** an envelope stamped APPROVED, SENT and, in red, VOID, each with a date, and a
  small-print box on the back: net 30, 2% late, one line marked "no returns"
- **Mantra:** Status is a dated history, never PAID; terms copy onto the bill or one line,
  never both.

<details><summary>Key</summary>

- **S:** `invoice_status` (invoice, status type, date) with the types as an INVOICE_STATUS
  group in Ch 2's `status_type` (approved, sent, void; received for supplier bills) ·
  `invoice_term` (term type, invoice or item, value) on Ch 4's shared `term_type`.
- **W:** a `status` column and a `payment_terms` text on INVOICE: no history (was 30005 sent
  before it was voided?), no second term, no term on one line, nothing to compute a due date
  from.
- **T:** *(the naive-model trap until practice gives yours)* storing PAID as a status
  beside the payments that already say so; pointing at the agreement's term instead of
  copying it; a term on both the invoice and a line.
- **D:** invoice ← invoice_status → status_type (Ch 2); invoice ← invoice_term (arc: invoice
  | invoice_item) → term_type (Ch 4). Current status = the latest. Checks: a status outside
  the group; before the invoice date; anything after a void; a status twice on one day; a
  term type twice on one invoice or line.
</details>

---

### Card 32 · V1 Ch 7 · Billing for what was delivered (Figs 7.5–7.7)
- **Cue:** "Which shipment lines, hours, jobs or order lines does this invoice line charge for, and what's delivered or worked but not billed?"
- **Hook:** an invoice line with four strings pinned to it, running back to a delivery note,
  a timesheet, a project plan and a purchase order
- **Mantra:** An invoice line points back at what caused it: a shipment, hours, a job or an
  order line. One route per line.

<details><summary>Key</summary>

- **S:** `shipment_item_billing` (shipment item, invoice item) · `time_entry_billing` (time
  entry, invoice item) · `work_effort_billing` (work effort, invoice item, percentage) ·
  `order_item_billing` (order item, invoice item, quantity, amount). All many to many.
- **W:** a `shipment_item_id` (or `order_item_id`) on the invoice line, or an `invoiced`
  flag on the time entry: one line can't gather three shipments, an order line can't be
  billed in parts, and a void bill leaves nothing to say what's unbilled again.
- **T:** *(the naive-model trap until practice gives yours)* billing one line through both
  its order and its shipment (counted twice); counting a void invoice as billing; billing a
  time entry on two lines with no hours to split it.
- **D:** invoice_item ← shipment_item_billing → **shipment_item** (Ch 5); invoice_item ←
  time_entry_billing → **time_entry** (Ch 6); invoice_item ← work_effort_billing →
  **work_effort** (Ch 6); invoice_item ← order_item_billing → **order_item** (Ch 4). Checks:
  a pair twice; another product shipped than billed; shipped to someone else than billed; a
  link on a line of the wrong type; an entry on two lines; an effort over 100%; an order
  line billed past its quantity or on the other kind of invoice; a line on both routes.
</details>

---

### Card 33 · V1 Ch 7 · Payments (Fig 7.8a)
- **Cue:** "Who paid whom, how and how much, which invoices or which account it settles, and what's still owed?"
- **Hook:** one check pinned across two bills, with the stub split $6,000 and $1,000, and a
  second bill held by two smaller checks
- **Mantra:** A payment goes party to party; applications split it over invoices, or on
  account. Balance is computed, never stored.

<details><summary>Key</summary>

- **S:** `payment` (kind RECEIPT or DISBURSEMENT, method type, from party, to party,
  effective date, ref num, amount, comment) · `payment_application` (payment, invoice or
  billing account: the arc, amount applied) · `payment_method_type` · view `invoice_total`.
- **W:** `paid_date` and `amount_paid` on INVOICE, or `invoice_id` on PAYMENT: no partial
  payments, no one check for several bills, no money received before anyone knows which bill
  it's for.
- **T:** *(the naive-model trap until practice gives yours)* storing an outstanding balance
  that drifts from the lines; a receipt applied to a purchase invoice; applying more of a
  payment than it's worth.
- **D:** payment → payment_method_type, → **party** (from, to; Ch 2); payment ←
  payment_application → invoice | billing_account (the arc). Outstanding = invoice_total −
  applications. Checks: a payment the wrong way round (receipt not to, disbursement not from,
  an internal organization); applied past its amount; an invoice paid past its total; a
  receipt on a purchase bill or back. 7.8b (per-line applications) dropped.
</details>

---

### Card 34 · V1 Ch 7 · Financial accounts (Fig 7.9)
- **Cue:** "Which payments went into which deposit or withdrawal, on which bank account, who may act on it, and what's its balance?"
- **Hook:** a bank deposit slip with four checks stapled to it and a total of $917.04 at the
  bottom, next to a statement with one line for the whole slip
- **Mantra:** Payments aren't cash until banked: receipts gather into a deposit, a check
  clears as a withdrawal; parties hold the account in roles.

<details><summary>Key</summary>

- **S:** `financial_account` (the bank's number as id, kind BANK or INVESTMENT, optional
  type: checking, savings, IRA, mutual fund; name) · `financial_account_role` (party, type:
  owner, signer, administrator; from, thru) · `financial_account_transaction` (kind DEPOSIT,
  WITHDRAWAL or ADJUSTMENT, account, executed by, transaction and entry date; an amount for
  adjustments only) · `payment` gains its transaction.
- **W:** a `bank_account_id` or a `deposited_date` on PAYMENT: no deposit slip to match the
  statement's one line, no bank fees, no record of who banked it.
- **T:** *(the naive-model trap until practice gives yours)* giving the deposit an amount
  that can disagree with its receipts; a check put in a deposit; a withdrawal executed by
  someone with no role on the account.
- **D:** **payment** (Ch 7) → financial_account_transaction → financial_account (→
  financial_account_type), → **party** (executed by); financial_account ←
  financial_account_role → **party**, → financial_account_role_type. Checks: a type outside
  the account's kind; a payment in the wrong kind of transaction; a withdrawal that isn't
  one check; a deposit with no payments; executed by someone without a role that day; a role
  twice.
</details>

---

### Card 35 · V1 Ch 8 · Chart of accounts (Figs 8.1, 8.4)
- **Cue:** "Which ledger accounts does each of our organizations keep, since when, of which kind, broken down by which customer, supplier or product, and how does each cut its year into periods?"
- **Hook:** one printed chart of accounts pinned on the wall of two offices, with a
  different set of lines highlighted in each and "marketing" crossed out in only one; under
  "receivables", a sticky note per customer
- **Mantra:** One chart for everyone; each organization switches accounts on by date,
  splits them into subsidiaries about someone, and cuts its own periods.

<details><summary>Key</summary>

- **S:** `general_ledger_account` (the account number as id: 110 cash; name, description,
  type) · `general_ledger_account_type` (asset, liability, owners equity, revenue,
  expense) · `organization_gl_account` (internal organization, account, from, thru;
  subsidiary of another, referencing a supplier or bill-to customer role, a product
  category or a product) · `accounting_period` (internal organization, period type,
  within, number, from, thru) · `period_type` (fiscal year, quarter, month).
- **W:** an account name typed on each ledger line, or one chart per company: renaming
  breaks history, two companies' "cash" can't be added up, and one company's split of an
  account changes the other's. "120-ACME" in the chart: the chart grows with every customer
  and nothing says the account is about ACME.
- **T:** *(the naive-model trap until practice gives yours)* ending an account in the chart
  when only one organization stopped using it; periods for the enterprise when fiscal
  years differ; a new chart number per customer instead of a subsidiary account.
- **D:** **organization** (Ch 2, an INTERNAL_ORGANIZATION role) ← organization_gl_account →
  general_ledger_account → general_ledger_account_type; organization_gl_account ↺
  subsidiary of, → **party_role** (supplier, bill-to customer), **product_category**,
  **product** (Ch 3; all optional); **organization** ← accounting_period → period_type, ↺
  within. Checks: an account kept by an organization that was never internal; the same
  account twice at once; a subsidiary of another organization or number, or outside its
  parent's dates; a "customer" whose role is something else; a period inside another
  organization's or outside its parent's dates.
</details>

---

### Card 36 · V1 Ch 8 · Accounting transactions (Figs 8.2–8.3b, 8.5)
- **Cue:** "What did each business event do to the books: which debits and credits on which accounts, from which invoice, payment or asset, which credit settled which debit, and what was each account's balance for a period?"
- **Hook:** a cash register receipt for $900 stapled to a ledger page where it becomes three
  lines: $882 cash and $18 discount on the left, $900 receivables on the right; beside it a
  machine's tag reading "1999 double-declining, 2000 straight-line"
- **Mantra:** One event, typed and traced to its document or asset, splits into debits and
  credits that cancel; balances are sums, stored only as checked caches.

<details><summary>Key</summary>

- **S:** `accounting_transaction` (type, from party, to party for external ones, at most
  one of invoice, payment, inventory item variance; the fixed asset for a depreciation;
  transaction and entry date, description; no amount) · `accounting_transaction_type` (a
  hierarchy: INTERNAL, EXTERNAL → OBLIGATION, PAYMENT over the book's subtypes, Table 8.3's
  types below) · `transaction_detail` (transaction, seq, organization GL account, amount,
  debit or credit, associated with another detail) · `organization_gl_account_balance`
  (account, period, amount) · `depreciation_method` (description, formula) ·
  `fixed_asset_depreciation_method` (asset, method, from, thru).
- **W:** one ledger row with an account, an amount and an optional `invoice_id`: a split
  payment or an asset sale becomes several unrelated rows, nothing proves they balance, and
  no line says which payment settled which invoice. A `depreciation_method` column on the
  asset rewrites last year's figures when the method changes.
- **T:** *(the naive-model trap until practice gives yours)* an amount on the transaction
  that can disagree with its details; a stored balance with no check against its postings;
  a depreciation with a receiver, or of no asset.
- **D:** **party** (from, to) ← accounting_transaction → accounting_transaction_type (↺),
  → **invoice**, **payment** (Ch 7), **inventory_item_variance** (Ch 3), **fixed_asset**
  (Ch 5–6); accounting_transaction ← transaction_detail (↺ associated with) →
  **organization_gl_account** (8.1); organization_gl_account_balance →
  organization_gl_account, **accounting_period** (8.1); **fixed_asset** ←
  fixed_asset_depreciation_method → depreciation_method. Checks: a grouping row as type;
  parties, documents or an asset that don't fit the subtype; debits ≠ credits; a posting to
  a closed account or another organization's books; a stored balance off its postings; a
  depreciation with no method that day; two methods at once.
</details>

---

### Card 37 · V1 Ch 8 · Budgets (Figs 8.6–8.9)
- **Cue:** "Who asks for how much money, for which period, for what and why; where is each budget in its approval, and who said yes or no; how was it revised, item by item; and what would it be in a good or a bad year?"
- **Hook:** a department's budget sheet with a "why" column, a rubber stamp trail down the
  margin (created, submitted, SENT BACK, submitted, approved) with a reviewer's initials on
  each stamp, red pencil deltas beside three lines, and two sticky notes at the bottom:
  "poor year −20%", "great year +25%"
- **Mantra:** Budget: a party, a period; items say what and why; status and reviews
  approve; revisions are deltas; scenarios are what-ifs.

<details><summary>Key</summary>

- **S:** `budget` (type, standard time period, comment) · `budget_type` (operating,
  capital: the subtypes as rows) · `standard_time_period` (period type, from, thru) ·
  `budget_item` (budget + seq, item type, part of another item, amount, purpose,
  justification) · `budget_item_type` · `budget_status` (Ch 2 status types under
  BUDGET_STATUS, date, comment) · `budget_role` + `budget_role_type` (the party it's for,
  the initiator) · `budget_revision` (budget + seq, date) · `budget_revision_impact`
  (revision, item, signed change, add/delete flag, reason) · `budget_review` (budget,
  reviewer, result type, date, comment) + `budget_review_result_type` · `budget_scenario` ·
  `budget_scenario_rule` (scenario × item type, an amount or a %) ·
  `budget_scenario_application` (scenario, an item or a whole budget, an amount or a %).
- **W:** a spreadsheet per department with a total: no place in the organization tree to
  roll up, no approval history or reviewer, no item kinds to compare across departments,
  each revision overwrites what was asked for, and every "what if" is another copy of the
  sheet.
- **T:** *(the naive-model trap until practice gives yours)* overwriting an item's amount
  on revision; summing a parent item and its parts; counting an added item twice;
  `approved_by` on the budget; a copy of the budget per scenario; applying a scenario to a
  budget and to its items at once.
- **D:** **standard_time_period** → **period_type** (8.1) ← budget → budget_type; budget ←
  budget_item (↺ part of) → budget_item_type; budget ← budget_status → **status_type**
  (Ch 2); budget ← budget_role → **party** (Ch 2, rolling up through ORGANIZATION_ROLLUP),
  budget_role_type; budget ← budget_revision ← budget_revision_impact → budget_item;
  budget ← budget_review → **party**, budget_review_result_type; budget_scenario ←
  budget_scenario_rule → budget_item_type; budget_scenario ← budget_scenario_application →
  budget_item | budget. Checks: a status of another group; a budget with no items or for
  no one; parts that don't add up to their parent; a revision touching another budget's
  item; an item revised below zero; a review before submission; a scenario counted twice.
</details>

---

### Card 38 · V1 Ch 8 · Budget usage and the ledger (Figs 8.10–8.11)
- **Cue:** "Which requirements, orders and payments draw on each budget item, how much is left, and which GL accounts does each kind of budget item land in?"
- **Hook:** a budget line with three clips hanging off it (a requisition, a purchase order,
  a check torn in two halves for two lines) and a translation card pinned beside it:
  "marketing = 50% trade shows (525) + 50% advertising (520)"
- **Mantra:** Needs earmark, orders commit, checks spend, each against a budget item;
  item types map to ledger accounts by share.

<details><summary>Key</summary>

- **S:** `order_item.budget_item_id` (Ch 4's line, allocated to one item) ·
  `requirement_budget_allocation` (requirement × item, amount) ·
  `payment_budget_allocation` (payment × item, amount) · `gl_budget_xref` (item type ×
  GL account, from, thru, allocation %).
- **W:** a "spent so far" column on the budget item, bumped by hand, and a GL account
  column on each budget line: the total drifts on the first voided or split check, can't
  say which payments made it, and every department repeats the same mapping with no way
  to split it.
- **T:** *(the naive-model trap until practice gives yours)* storing what's spent instead
  of summing allocations; one budget item per payment, so a split check can't be told;
  mapping items instead of item types; shares that don't add up to 100.
- **D:** **requirement** (Ch 4) ← requirement_budget_allocation → budget_item;
  **order_item** (Ch 4) → budget_item; **payment** (Ch 7) ← payment_budget_allocation →
  budget_item → budget_item_type ← gl_budget_xref → **general_ledger_account** (8.1).
  Checks: a payment allocated beyond its amount; an order or payment outside its budget's
  period; an item type's shares not adding up to 100.
</details>

---

### Card 39 · V1 Ch 9 · Positions (Figs 9.3–9.4)
- **Cue:** "Which slots does the enterprise have, of which type and terms, funded and authorized by which budget item, doing what, classified how, and represented by which union?"
- **Hook:** an org chart of empty boxes, each with a price tag clipped to a budget line
  ("analysts, 2001: $120,000 — APPROVED" stamped on it), a job-description card pinned
  under each box with ticked duties from a master list, and colored stickers on the card
  (Computer, MIS) with dates on them
- **Mantra:** A position is a slot, not a person: typed, funded by a budget item, given
  valid duties, classed by dates.

<details><summary>Key</summary>

- **S:** `position` (type, budget item?, estimated from/thru, salary, exempt, full-time,
  temporary flags, actual from/thru) · `position_type` (Ch 6's, + title, benefit %, union
  role?) · `responsibility_type` · `valid_responsibility` (type × responsibility, dated) ·
  `position_responsibility` (slot × responsibility, dated) · `position_classification_type`
  · `position_type_class` (type × class, dated, standard hours/week) · UNION a Ch 2 role
  type under ORGANIZATION_ROLE.
- **W:** a `job_title` and `duties` text on the employee row: the job vanishes when its
  holder leaves, a vacancy or a planned slot can't exist, nothing ties headcount to the
  budget, and one `job_category` column can't hold two groupings or a change of one.
- **T:** *(the naive-model trap until practice gives yours)* putting the flags on the
  person; storing an `authorized_flag` instead of reading the budget's status; giving a
  slot a duty its type doesn't allow; one category column on the type.
- **D:** **budget_item** (Ch 8) ← position → position_type ← valid_responsibility →
  responsibility_type ← position_responsibility → position; position_type ←
  position_type_class → position_classification_type; position_type → **party_role**
  (Ch 2, UNION). Checks: a duty not valid for the slot's type on its start day; a slot
  opened before its budget's approval; overlapping classes; a "union" that isn't one.
</details>

---

### Card 40 · V1 Ch 9 · Employment, fulfillment and reporting (Figs 9.2, 9.5–9.6)
- **Cue:** "Who is employed by whom, who has filled each slot and when, which slots are vacant, and which slot reports to which on a given day?"
- **Hook:** Mike Johnson climbing a ladder of five boxes (mail clerk to CEO), each box
  staying on the wall after he steps off, with dotted lines from box to box above him and
  one line drawn thicker (the primary), while an employment badge on his lapel never
  changes
- **Mantra:** Employment is a relationship; people fill slots for a while; slots report
  to slots, one line primary.

<details><summary>Key</summary>

- **S:** EMPLOYMENT = Ch 2's `party_relationship` typed EMPLOYMENT (internal organization
  role → employee role, dated, status), read through the `employment_relationship` view ·
  `position` gains hiring `organization` and a current status (Ch 2 `status_type`, group
  POSITION_STATUS) · `position_fulfillment` (slot × person, from, thru, comment) ·
  `position_reporting_structure` (reporting slot, manager slot, from, thru, comment,
  primary flag).
- **W:** 9.1's EMP and DEPT: a title and a hire date on the person, `reports_to` between
  people: each promotion overwrites the last, a rehire loses the first stint, a vacancy
  cuts the chart, one boss only, and a reorganization rewrites every employee.
- **T:** *(the naive-model trap until practice gives yours)* putting the title on the
  employment; banning two people in one slot (job shares); reporting person to person;
  two primary lines at once.
- **D:** **party_role** (Ch 2: internal organization, employee) ← **party_relationship**
  (EMPLOYMENT); **organization** (Ch 2) ← position → **status_type**; position ←
  position_fulfillment → **person** (Ch 2); position ← position_reporting_structure →
  position (reporting, managed by). Checks: overlapping employments by one employer; a
  fulfillment outside its slot's dates; a hiring company never internal; two primary
  lines at once. Review: fulfillments with no employment.
</details>

---

### Card 41 · V1 Ch 9 · Pay and benefits (Figs 9.7–9.8)
- **Cue:** "What should each kind of job pay, by band or by grade step, what has each employee actually been paid, and which benefits does each employment carry, at what cost and share?"
- **Hook:** a ruler pinned to a job's door, marked lowest, average, highest, with a
  ladder of numbered steps beside it (the grade), and John Smith's own pay slips stacked
  on his badge, one per raise, next to a health card stamped "50%" crossed out to "60%"
  and a jar of 15 vacation beans
- **Mantra:** The job has a band, an amount or a grade step; the employment holds what was
  paid and the benefits.

<details><summary>Key</summary>

- **S:** `position_type_rate` (Ch 6's, + period, salary step?, rate optional: amount or
  step, never both) · `pay_grade` · `salary_step` (grade + seq, amount, date modified) ·
  `pay_history` (employment, period, step?, from, thru, amount) · `benefit_type`
  (standard employer %) · `party_benefit` (employment, type, period, from, thru, cost,
  actual employer %, available time) · Ch 8's `period_type` (+ HOUR, DAY).
- **W:** a `salary` column and a `vacation_days` column on the employee: each raise
  overwrites the last, nothing says what the job should pay, a new benefit is a new
  column, and the employer's share can't change without losing the old one.
- **T:** *(the naive-model trap until practice gives yours)* pay on the position or the
  person instead of the employment; an amount and a step on the same rate; keying rates
  without the rate type; a step amount assumed to keep its history.
- **D:** **position_type** (Ch 6) ← position_type_rate → **rate_type** (Ch 6),
  **period_type** (Ch 8), salary_step → pay_grade; **party_relationship** (Ch 2,
  EMPLOYMENT) ← pay_history → period_type, salary_step; **party_relationship** ←
  party_benefit → benefit_type, period_type. Checks: overlapping rates of one type, rate
  type and period; overlapping pay in one employment; a benefit twice at once or outside
  its employment.
</details>

---

### Card 42 · V1 Ch 9 · Payroll (Fig 9.9)
- **Cue:** "How does each employee want to be paid by each employer, what is withheld, and what did each paycheck come to, gross, deductions and net?"
- **Hook:** a paycheck torn into strips: four strips (federal, FICA, state, insurance)
  dropped in labelled bins, the rest cut in half and posted into two bank slots whose
  numbers come from a standing order card pinned to John Smith's badge and ABC's logo

- **Mantra:** Preferences plan the split and the withholding; a paycheck is a payment;
  deductions come off it.

<details><summary>Key</summary>

- **S:** `payroll_preference` (employee role, internal organization role, seq, from, thru,
  percentage, flat amount, routing, account, bank, period?, payment method?, deduction
  type?) · `deduction_type` · `paycheck` (subtype of Ch 7's `payment`, a DISBURSEMENT:
  issued for an employee role, from an internal organization role) · `deduction`
  (paycheck + seq, type, amount). The payment's amount is the gross; the net is derived.
- **W:** a `bank_account` column on the employee and a `net_pay` figure: one account, no
  split, no history of changes, and nothing records what was withheld or why.
- **T:** *(the naive-model trap until practice gives yours)* storing only the net; a
  paycheck table of its own outside PAYMENT, so it is never banked or posted; editing the
  account number in place; shares adding up to more than 100.
- **D:** **party_role** (Ch 2: employee, internal organization) ← payroll_preference →
  **period_type** (Ch 8), **payment_method_type** (Ch 7), deduction_type; **payment**
  (Ch 7) ← paycheck → **party_role** ×2; paycheck ← deduction → deduction_type. Checks:
  deposit shares above 100% on a day; a paycheck whose roles don't match its payment.
</details>

---

### Card 43 · V1 Ch 9 · Applications and qualifications (Figs 9.10–9.11)
- **Cue:** "Who applied for which slot, through which source, referred by whom, in what state, and what can each candidate show: skills, degrees, certifications, training, resumes?"
- **Hook:** a pile of envelopes in a tray labelled with slot 101's box from the org
  chart, one envelope with a sticky note "sent by Sue", each opened onto a resume, a
  diploma that never expires and a certificate with a red expiry stamp, and a framed ISO
  certificate on ABC's own wall
- **Mantra:** People apply, for a slot or any job; parties show skills and
  qualifications; persons train.

<details><summary>Key</summary>

- **S:** `employment_application` (date, slot?, status, source type, applicant person,
  referrer person?) · `employment_application_source_type` · `qualification_type` (DEGREE
  and CERTIFICATION as groups) · `party_qualification` (party, type, from, thru) ·
  `party_skill` (Ch 6's, + started using date; rating = skill level) ·
  `training_class_type` · `person_training` (person, class, from, thru) · `resume`
  (party, date, text).
- **W:** only hired people exist (EMP rows), with `degree` and `skills` text: applicants
  who were turned down vanish, no source or referrer to measure, one degree, no lapse
  dates, nothing an organization can hold.
- **T:** *(the naive-model trap until practice gives yours)* making the slot mandatory
  on an application; qualifications on PERSON only; one status column with no group
  check; a degree with an end date.
- **D:** **person** (Ch 2) ← employment_application → **position**, **status_type**
  (Ch 2), source type, **person** (referrer); **party** (Ch 2) ← party_qualification →
  qualification_type (↺ groups); **party** ← **party_skill** (Ch 6) → **skill_type**;
  **person** ← person_training → training_class_type; **party** ← resume. Checks: an
  application for a closed slot or with a wrong status; an expiring degree or a group
  held.
</details>

---

### Card 44 · V1 Ch 9 · Performance and termination (Figs 9.12a, 9.13)
- **Cue:** "How is each employee reviewed and by whom, scored how, what did each review lead to, which notes were logged, and how and why did each employment end?"
- **Hook:** a report card with three graded lines, three arrows out of it (to a bigger
  pay slip, a bonus check, a door with a new title), sticky notes on the employee's file
  between report cards, and at the end an exit door with two tags, "layoff" and
  "downsizing", and a claim form trailing behind
- **Mantra:** Managers review employees by items, leading to pay, bonus or slot;
  employment ends with a type, a reason and claims.

<details><summary>Key</summary>

- **S:** `performance_review` (employee role, manager role, from, thru, comments, pay
  history?, bonus paycheck?, position?) · `performance_review_item` (review + seq, item
  type, rating type, comment) · `performance_note` (employee, manager, note type, from,
  thru, communication date, comment) · `employment_termination` (on the employment's key:
  termination type?, reason?) · `unemployment_claim` (employment, date, description,
  status). Ch 3's `rating_type`; MANAGER a Ch 2 role type.
- **W:** a `last_review_score` and a `terminated` flag on the employee: no items, no
  reviewer, no history, no tie to the raise it justified; leaving deletes or flags the
  row, so the reason and the claims go with it.
- **T:** *(the naive-model trap until practice gives yours)* reviews on the person
  instead of the employee role; one termination column mixing how and why; a review
  setting another employee's pay; a termination on an open employment.
- **D:** **party_role** (Ch 2: employee, manager) ← performance_review → **pay_history**,
  **paycheck**, **position**; review ← item → perf_review_item_type, **rating_type**
  (Ch 3); **party_role** ×2 ← performance_note → note type; **party_relationship** (Ch 2,
  EMPLOYMENT) ← employment_termination → termination type, reason; ← unemployment_claim →
  **status_type**. Alternate 9.12b (reviews as communication event purposes) not built.
  Checks: wrong role types, another employee's pay or bonus; terminations of open
  employments, claims before the end.
</details>

---

## Deck: architecture

One card per chapter, from its architecture figure (the last, overall one): how the chapter's
submodels hang together. The Map warm-up chains the chapters; these test the inside of one.
Same drill, with the letters read as: **S** the hub entities · **W** how each submodel hands
over to the next · **T** the naive mistake · **D** the submodels as boxes, with the lines in
from earlier chapters marked. Five minutes, not three: a chapter is bigger than a submodel.

### Architecture · V1 Ch 2 · People and organizations (Fig 2.14)
- **Cue:** "Everything we know about whoever we deal with, in one picture."
- **Hook:** the bicycle wheel
- **Mantra:** One hub, the party: reached through mechanisms, found at facilities, heard in
  events that cases gather; it wears roles, and a relationship pairs two roles, never two
  parties.

<details><summary>Key</summary>

- **S:** `party` (the one hub: a person or an organization) · `party_role` (what it is to us:
  customer, supplier, employee; typed, dated) · `party_relationship` (joins two roles, from
  and to, dated) · `party_contact_mechanism` (a party's dated use of a shared address, phone
  or e-mail, with purposes) · `facility` (a physical place, nested; parties tie in through
  `facility_role`) · `communication_event` (what was said, with roles and purposes), gathered
  into a `communication_case`.
- **W:** every submodel answers one question about the same party. Who are they to us: a
  role. How are they related: a relationship between two roles. How do we reach them: a
  contact mechanism, through the dated link (facilities get mechanisms the same way). What did
  we say: an event, optionally within a relationship, gathered into a case and followed up
  with a work effort (Ch 6).
- **T:** *(the naive-model trap until practice gives yours)* a table per kind of party
  (customer, supplier, employee), each with its own address columns: a company that is both a
  customer and a supplier becomes two rows that drift apart.
- **D:** party → party_role ← party_relationship (from, to); party ← party_contact_mechanism →
  contact_mechanism (postal address ← postal_address_boundary → geographic_boundary); party ←
  facility_role → facility (part of) ← facility_contact_mechanism → contact_mechanism;
  communication_event → party_relationship and communication_case (both optional), ←
  communication_event_role → party. First chapter, so nothing comes in; Ch 3 borrows
  organization, party_type, facility and geographic_boundary.
</details>

### Architecture · V1 Ch 3 · Products (Fig 3.11)
- **Cue:** "Everything about what we sell, from the catalogue to the shelf to the price tag."
- **Hook:** the catalogue and the warehouse
- **Mantra:** Categories and features describe a product, suppliers offer it, associations
  link it to other products; a good is stocked as items at a facility; a price is built from
  components, never stored.

<details><summary>Key</summary>

- **S:** `product` (the catalogue entry: what we sell) · `good` (the tangible kind of product,
  split by `good_kind` into raw material, subassembly, finished good) · `inventory_item` (the
  physical stock of a good) · `product_category` and `product_feature` (describe the product)
  · `price_component` and `estimated_product_cost` (build its numbers).
- **W:** define → describe → source → stock → price → relate. A product sits in categories
  (rollup, classification) that party types show market interest in; features attach through
  applicability, and interaction says which go together or clash. Supplier product says which
  organization sells it to us. Only goods get identification codes, reorder guidelines and
  inventory items. Price components (for a product and/or a feature) and estimated costs (a
  product or a feature, never both) build the numbers. Product association links product to
  product, the bill of materials included.
- **T:** *(the naive-model trap until practice gives yours)* one product table with price,
  cost, quantity on hand and supplier columns: one price, one supplier, no history, and no
  way to tell the catalogue entry from the units on the shelf.
- **D:** product → good (subtype); product ← product_category_classification →
  product_category (rollup) ← market_interest → **party_type**; product ←
  product_feature_applicability → product_feature (interaction); product ← supplier_product →
  **organization**; good ← good_identification, reorder_guideline (→ **facility** or
  **geographic_boundary**), inventory_item (→ **facility** | container); product and/or
  feature ← price_component (→ **geographic_boundary**, **party_type**, **organization**,
  quantity break, order value); product | feature ← estimated_product_cost; product ←
  product_association → product. Bold = from Ch 2. Kept: 3.10a's good subtypes, not 3.10b's
  PART.
</details>

### Architecture · V1 Ch 4 · Ordering products (Fig 4.17)
- **Cue:** "Everything about what was needed, asked, offered, agreed and ordered, in one picture."
- **Hook:** a conveyor belt (need, ask, offer) feeding the orders drawer; the contracts drawer
  beside it, tied by a rulebook, not a string
- **Mantra:** Need, ask, offer, order: item to item. Orders and agreements, both header and
  items, meet by rule; the line keeps only which program priced it.

<details><summary>Key</summary>

- **S:** `order` + `order_item` (sales or purchase; each line a snapshot of product or
  feature and agreed price) · `agreement` + `agreement_item` (nested; roles, terms, pricing
  programs) · the chain `requirement` → `requirement_request` → `request_item` →
  `quote_item` → `order_item`, with `order_requirement_commitment` back to the need.
- **W:** a need is asked about (request), answered (quote) and accepted (order item), and
  the commitment says how much of it an order fills. Around the order, each on the order or
  one item: roles, contact mechanisms by purpose, statuses, terms, adjustments. Around the
  agreement: roles, the relationship it formalizes, terms, and prices on its pricing
  programs. An agreement governs an order line by rule (its dates, the other side in its
  roles, its items' applicability), with no key; the line stores the program that priced it,
  as history, and a check flags the two disagreeing.
- **T:** *(the naive-model trap until practice gives yours)* twin sales and purchase models
  (4.1), a column per order party, and an `agreement_id` on the order.
- **D:** requirement (part of) ← requirement_request → request_item → request; quote_item →
  request_item, → quote (← quote_term); order_item → quote_item (acceptance), → order, →
  **product** | **product_feature**; order ← order_role → **party**; order | order_item ←
  status, term, adjustment, contact mechanism (by **contact_mechanism_purpose_type**);
  order_requirement_commitment → order_item, requirement; agreement ← agreement_role →
  **party**, → **party_relationship**; agreement ← agreement_item (nested) ← agreement_term,
  ← **price_component**; order_item ⇢ agreement_item (derived); order_item →
  agreement_pricing_program (priced under, stored). Bold = from Ch 2 and Ch 3. Kept: 4.2's
  one ORDER over 4.1's twins, 4.5's generic parties over 4.3's columns (their shape back as
  views).
</details>

### Architecture · V1 Ch 5 · Shipments (Fig 5.8)
- **Cue:** "Everything about goods on the move, from order line to box, stock, paper and road, in one picture."
- **Hook:** a loading dock seen from above: order lines arriving on one side, boxes and stock
  shelves on the other, a truck backing up to the door
- **Mantra:** The shipment line in the middle: orders fill it, boxes hold it, stock feeds or
  takes it, papers and legs carry it.

<details><summary>Key</summary>

- **S:** `shipment` + `shipment_item` (typed by direction; a party and an address at each
  end; the plan on the header, a `shipment_status` history).
- **W:** order lines meet shipment lines through ORDER SHIPMENT, with a quantity, and the
  features that went out; lines go into packages through PACKAGING CONTENT; incoming
  packages turn into stock through SHIPMENT RECEIPT, and stock leaves for outgoing lines
  through ITEM ISSUANCE (by picklist), the quantity on hand checked against both; the
  shipment, a line or a box carry SHIPPING DOCUMENTs; the shipment travels in ROUTE
  SEGMENTs (carrier, method, vehicle, facility to facility).
- **T:** *(the naive-model trap until practice gives yours)* shipping as columns on the
  order (ship date, carrier, tracking number, quantity shipped), which breaks when a line
  ships in parts, a truck carries several orders, or goods move with no order at all.
- **D:** **order_item** ← order_shipment → shipment_item → shipment, → **good**;
  shipment_item ← shipment_item_feature → **product_feature**; shipment_item ←
  packaging_content → shipment_package ← shipment_receipt → **inventory_item**;
  **inventory_item** ← item_issuance → shipment_item; shipment | shipment_item |
  shipment_package ← shipping_document; shipment ← shipment_route_segment → **facility**,
  carrier (**party_role**), vehicle (**fixed_asset**); shipment → **party**,
  **contact_mechanism**. Bold = from Ch 2, 3 and 4 (and Ch 8's fixed asset, built early).
  Kept: every submodel; no line from a package to its shipment, none from an issuance to a
  package.
</details>

---

### Architecture · V1 Ch 6 · Work effort (Fig 6.13)
- **Cue:** "Everything about work, from the need or the sold line that starts it to the people, hours, stock and machines it takes and what it gives, in one picture."
- **Hook:** a job ticket on a clipboard: a "why" box at the top (a need or an order line),
  sub-tasks with arrows, a roster with rates, a punch-card pocket, a parts list, a machine
  booking, and a "what came out" box at the bottom
- **Mantra:** Need and work apart. Work is broken down, staffed and priced, timed, fed stock
  and machines; its kind holds the standards, and it records what came out.

<details><summary>Key</summary>

- **S:** `work_requirement` (Ch 4's requirement, work kind) and `work_effort` (a level and a
  purpose), with `work_effort_type` as the catalogue of kinds of work.
- **W:** needs reach work through WORK REQUIREMENT FULFILLMENT, sold WORK lines through WORK
  ORDER ITEM FULFILLMENT (6.3a kept); WORK EFFORT ASSOCIATION breaks work down and orders
  it, a STATUS history tracks it; PARTY ASSIGNMENTs staff it, rates price them, TIME ENTRYs
  on WORKER timesheets time it; INVENTORY and FIXED ASSET ASSIGNMENTs feed it; the type's
  standards plan it; the produced links and the repair line record its results.
- **T:** *(the naive-model trap until practice gives yours)* one `job` table with an
  assignee, an hours column, a materials text and an order number: it breaks when one need
  takes two runs, a person comes back after a holiday, or a machine is double-booked.
- **D:** **requirement** ← work_requirement_fulfillment → work_effort; **order_item** ←
  work_order_item_fulfillment → work_effort; work_effort ↔ work_effort_association;
  work_effort ← work_effort_status → **status_type**; work_effort ←
  work_effort_party_assignment → **party**, **facility** (← work_effort_assignment_rate);
  **party** ← party_rate, party_skill; position_type ← position_type_rate; timesheet →
  **party_role** (WORKER) ← time_entry → work_effort; work_effort ←
  work_effort_inventory_assignment → **inventory_item**; work_effort ←
  work_effort_fixed_asset_assignment → **fixed_asset** → **unit_of_measure**;
  work_effort_type ← skill, **good** and fixed asset type standards; work_effort ←
  inventory and deliverable produced. Bold = from Ch 2, 3, 4 and 5. Kept: every submodel;
  6.3b dropped.
</details>

---

### Architecture · V1 Ch 7 · Invoicing (Fig 7.10)
- **Cue:** "Everything about a bill, from what it charges for and who it goes to, to how it's paid and banked, in one picture."
- **Hook:** an invoice in the middle of a corkboard: strings out to the delivery notes,
  timesheets and orders behind its lines, an address label and an account card above, a
  status stamp and small print in the corner, and checks clipped below, heading for a bank
  slip
- **Mantra:** Typed lines point back at what caused them; parties and accounts are billed;
  status and terms ride along; payments apply, then bank.

<details><summary>Key</summary>

- **S:** `invoice` and `invoice_item` (typed, with adjusted-by and sold-with) as the hubs.
- **W:** lines bill products and features (Ch 3) and link back to order items (Ch 4),
  shipment items (Ch 5), work efforts and time entries (Ch 6); the invoice is billed from a
  party to a party or a BILLING ACCOUNT, addressed and sent through contact mechanisms (Ch
  2), with INVOICE ROLEs, a STATUS history and TERMs; PAYMENTs apply to invoices or on
  account, and are banked as FINANCIAL ACCOUNT TRANSACTIONs on FINANCIAL ACCOUNTs.
- **T:** *(the naive-model trap until practice gives yours)* one `invoice` with customer,
  address, tax, freight, status, terms and paid-amount columns and lines with one product
  each: it breaks on a second fee, an e-mailed bill, a household account, a partial payment
  or a deposit slip.
- **D:** invoice ← invoice_item → invoice_item_type, **product**, **product_feature**;
  invoice_item ← order, shipment, work effort and time entry billing → **order_item**,
  **shipment_item**, **work_effort**, **time_entry**; invoice → **party** (from, to) |
  billing_account (← billing_account_role → **party**), → **contact_mechanism**; invoice ←
  invoice_role, invoice_status (→ **status_type**), invoice_term (→ **term_type**); invoice |
  billing_account ← payment_application → payment → **party**, payment_method_type,
  financial_account_transaction → financial_account ← financial_account_role. Bold = from
  Ch 2 to 6. Kept: 7.1a, 7.3a, 7.8a; 7.1b, 7.3b, 7.8b dropped.
</details>

---

### Architecture · V1 Ch 8 · Accounting and budgeting (Fig 8.12)
- **Cue:** "Every business event in the books, and every plan for money, in one picture: how do they meet?"
- **Hook:** a ledger book open on the left, debits and credits in two columns that add up,
  a budget binder open on the right with stamped and red-pencilled lines, and a row of
  checks and purchase orders between them, each clipped to a budget line and stamped with
  an account number
- **Mantra:** Events post balanced to organization accounts; budgets plan by item;
  spending draws on items; item types map to accounts.

<details><summary>Key</summary>

- **S:** ACCOUNTING TRANSACTION (with TRANSACTION DETAIL) and BUDGET (with BUDGET ITEM) as
  the hubs; GENERAL LEDGER ACCOUNT between them.
- **W:** an internal organization switches chart accounts on through ORGANIZATION GL
  ACCOUNT (broken down by supplier, customer, product category) and cuts its time into
  ACCOUNTING PERIODs; every event (an invoice or payment from Ch 7, a variance, a
  DEPRECIATION of a FIXED ASSET) is an ACCOUNTING TRANSACTION, internal or external, posted
  as balanced details; a BUDGET for a party and a STANDARD TIME PERIOD carries STATUS,
  REVIEW, revisions and SCENARIO APPLICATIONs; requirements, order items and payments draw
  on BUDGET ITEMs; GL BUDGET XREF maps item types to GL accounts.
- **T:** *(the naive-model trap until practice gives yours)* a `ledger` table with date,
  account name and amount, and a budget spreadsheet with a "spent" column: no balancing,
  no shared chart, no tie from a check to the line it pays for or to the account it hits.
- **D:** **party** (internal organization) ← organization_gl_account (↺ subsidiary) →
  general_ledger_account → gl_account_type, → **party role** (supplier, bill-to customer),
  **product_category**; accounting_period (↺) → **party**, period_type;
  accounting_transaction (internal: depreciation → **fixed_asset**; external → **party** ×2)
  ← transaction_detail (↺ associated) → organization_gl_account; budget (↺ 8.7a's loop) →
  standard_time_period ← budget_item → budget_item_type ← gl_budget_xref →
  general_ledger_account; budget ← status, review, role (→ **party**), scenario
  application; budget_item ← **requirement** and **payment** allocations. Bold = from Ch 2
  to 7. Kept: 8.3a (no stored balance); 8.12 draws 8.7a where 8.7b is built (to settle).
</details>

---

### Architecture · V1 Ch 9 · Human resources (Fig 9.14)
- **Cue:** "From application to exit: how do the job, the person and the deal between them hang together?"
- **Hook:** an org chart of boxes on the left (each with a price ruler and a budget tag),
  a person on the right holding an envelope, a diploma and a badge, and between them a
  signed contract (the employment) with pay slips, a health card, report cards and, at
  the bottom, an exit door, while a rope (the fulfillment) ties the person into one box

- **Mantra:** Slots are typed and funded; persons apply and fill them; the employment
  carries pay, benefits and its end.

<details><summary>Key</summary>

- **S:** EMPLOYMENT (Ch 2's party relationship, internal organization → employee) and
  POSITION (a slot, typed by POSITION TYPE) as the hubs; the PERSON and the EMPLOYEE role
  around them.
- **W:** POSITION TYPE carries responsibilities, classes, union and pay band (rate or
  grade step); POSITION is funded by a Ch 8 budget item. A PERSON applies (backed by
  skills, qualifications, training, resumes); hiring opens an EMPLOYMENT and a POSITION
  FULFILLMENT; slots report to slots. PAY HISTORY and PARTY BENEFIT hang on the
  employment; PAYROLL PREFERENCEs and PAYCHECKs (Ch 7 payments, with deductions) on the
  employee role; REVIEWs and NOTES from a MANAGER feed pay, bonus or a new slot; the
  employment ends with a type, a reason and any claim.
- **T:** *(the naive-model trap until practice gives yours)* 9.1's EMP and DEPT: title,
  salary, manager and hire date as columns on the person, overwritten at every change, no
  slot without a holder, no applicant before hire, nothing left after exit.
- **D:** **party_role** (Ch 2: internal organization, employee, manager) ←
  **party_relationship** (EMPLOYMENT) ← pay_history, party_benefit,
  employment_termination, unemployment_claim; employee role ← payroll_preference,
  paycheck (→ **payment**, Ch 7) ← deduction, performance_review, performance_note;
  **position_type** (Ch 6) ← valid_responsibility, position_type_class,
  position_type_rate (→ salary_step → pay_grade); position → position_type,
  **budget_item** (Ch 8), **organization** (Ch 2) ← position_responsibility,
  position_reporting_structure ×2, position_fulfillment (→ **person**),
  employment_application (→ **person**); **party** ← party_skill (Ch 6),
  party_qualification, resume; **person** ← person_training. Bold = from Ch 2 to 8. Kept:
  9.12a over 9.12b.
</details>

---

## Deck: distinctions

Two-way choices where both sides are known and the wrong one gets picked (the user's call,
2026-10-31). Front: the choice and a cue. Say the **test** out loud, sort the cue's examples,
then flip. The back gives the test, then an **Answer** with one line per cue example, so
the sort can be checked (the user's call, 2026-11-11): every example on the front gets its
line. Each card's Trap is a real mistake from practice, with its date. Ids come from the
D number, so keep it stable. Add a card when practice shows a new mix-up between two known
options; one that misses a fact goes to its submodel card instead.

### Distinction D1 · Term or adjustment? (V1 Ch 4)
- **Cue:** "Net 30; no refunds on the fish; 5% off for loyalty; delivery within 5 days."
- **Test:** Does it change the order's price, now? Yes: an `order_adjustment`. No (or only
  if something happens later): an `order_term`.
- **Answer:**
  - Net 30: a term (PAYMENT_DUE_DAYS, 30) on the order.
  - No refunds on the fish: a term (NO_EXCHANGE_OR_REFUND) on the fish line.
  - 5% off for loyalty: an adjustment (DISCOUNT, 5%).
  - Delivery within 5 days: a term (DELIVERY_WITHIN_DAYS, 5).
- **Sides:** A term is an agreed condition, one bare value read through its type, or none
  (PAYMENT_DUE_DAYS 30, NO_EXCHANGE_OR_REFUND). An adjustment is money on the order or a line
  (DISCOUNT 5%, SHIPPING_AND_HANDLING). Both are agreed: "agreed" never decides it.
- **Mnemonic:** A condition for later is a term, money or not; a price change now is an
  adjustment.
- **Trap:** net 30 as a 30 discount (2026-10-30); 25% off for 1000 units as a term
  (2026-10-31); the 5% loyalty discount filed under "agreed" as a term (2026-10-31); a late-delivery
  penalty ("pays us 3%") as a surcharge (2026-11-02); sorting by unit, money or not, instead
  of the test: the 3% off is no currency yet an adjustment, a late penalty is money yet a term.

### Distinction D2 · Base or surcharge? (V1 Ch 3)
- **Cue:** "€25 sign-up; +€5 a month in Sierra Alta; seeds on the loaf for €0.50."
- **Test:** Is it the price of a thing, or an extra because of a circumstance?
- **Answer:**
  - €25 sign-up: a base, a ONE_TIME price of its own beside the monthly one.
  - +€5 a month in Sierra Alta: a surcharge, with the Sierra Alta boundary as its condition.
  - Seeds on the loaf for €0.50: a base on the seeds feature, added to the loaf's base.
- **Sides:** A base is what a product or a feature costs; bases for the same thing compete
  and the most specific wins (one per product, plus one per chosen feature). A surcharge adds
  to a base when its conditions match; every match stacks (a discount is the mirror).
- **Mnemonic:** A base is the price of a thing; a surcharge, the price of a circumstance.
- **Trap:** the gym sign-up as a surcharge (2026-10-30); the seeds' €0.50 "a surcharge?"
  (2026-10-31). A surcharge with no condition hits every customer (2026-10-31, Sierra Alta).

### Distinction D3 · Applicability or interaction? (V1 Ch 3)
- **Cue:** "Pick black or red; a frother can be added; a grinder comes with it; the
  touchscreen needs 16 GB; matte can't go with the touchscreen."
- **Test:** Product and feature, or feature and feature?
- **Answer:**
  - Black or red: applicability, SELECTABLE.
  - A frother can be added: applicability, OPTIONAL.
  - A grinder comes with it: applicability, STANDARD.
  - The touchscreen needs 16 GB: interaction, DEPENDENCY (one way).
  - Matte can't go with the touchscreen: interaction, INCOMPATIBILITY (both ways).
- **Sides:** `product_feature_applicability` says which features a product takes, and how:
  STANDARD, OPTIONAL, SELECTABLE. `product_feature_interaction` relates two features:
  DEPENDENCY (one way), INCOMPATIBILITY (both ways), with a product as context or none.
- **Mnemonic:** One feature on a product: applicability. Two features: interaction.
- **Trap:** the Brío 2 rows filed under interaction, and "comes with every machine" read
  as a dependency (2026-10-30).

### Distinction D4 · Product, feature or neither? (V1 Ch 3)
- **Cue:** "Loaves; a baking class; bags of bought-in flour; seeds on top; the wood oven."
- **Test:** Do we offer it? On its own: a product. Only as an option on a product: a
  feature. Not offered at all: not a product.
- **Answer:**
  - Loaves: a product (a good we make).
  - A baking class: a product (a service).
  - Bags of bought-in flour: a product (a good we buy in and sell).
  - Seeds on top: a feature of the loaf.
  - The wood oven: not a product (an asset we use, Ch 6).
- **Sides:** A product is what we offer, made or bought in (good or service). A feature is
  a characteristic picked for a product and not sold alone. What we use but never offer is
  an asset or a work effort (Ch 6), not a product.
- **Mnemonic:** Sold alone: product. Sold on something: feature. Not sold: not a product.
- **Trap:** the wood oven hedged ("if considered a product… I don't know", 2026-10-31);
  toner powder as a feature (2026-10-19); "something we build or count" given as the
  product test (2026-12-08): we count the key-cutting machine too, and a service is a
  product with nothing to count. Counting splits a good from a service; being offered
  decides product or not.

### Distinction D5 · Catalogue feature or description line? (V1 Ch 4)
- **Cue:** "Walnut at €40 on the Nórdica; a one-off fix of a wobbly leg, agreed by phone at €25."
- **Test:** Is it in the catalogue?
- **Answer:**
  - Walnut at €40: a catalogue feature, a line naming the walnut feature, ordered for the
    Nórdica's line.
  - The wobbly-leg fix at €25: a description line, no product and no feature, the agreed
    price on it.
- **Sides:** A catalogue feature gets a line naming the `product_feature`, ordered for its
  product's line. A one-off gets a line with no product and no feature: a description and
  the agreed price.
- **Mnemonic:** In the catalogue: name it. Not in it: describe it.
- **Trap:** the Nevada one-off engraving made a feature (2026-10-26).

### Distinction D6 · Status or item association? (V1 Ch 4)
- **Cue:** "No honey for line 1 of order 70; next day a purchase of 500 jars, 200 meant for it."
- **Test:** A state of one line, or a link between a sales line and a purchase line?
- **Answer:**
  - No honey for line 1: a status, ORDER_BACKORDERED on line 1.
  - The purchase of 500 jars, 200 for it: an item association from line 1 to the purchase
    line, made once the purchase exists (no quantity on the link).
- **Sides:** The backorder is an `order_status` (ORDER_BACKORDERED) on the waiting line. The
  `order_item_association` links that sales line to the purchase line that fills it, once
  the purchase exists; it carries no quantity.
- **Mnemonic:** Waiting is a state; filling is a link.
- **Trap:** the backorder as an association before any purchase existed (2026-10-30).

### Distinction D7 · On the order or on a line? (V1 Ch 4)
- **Cue:** "Only the honey line is backordered; net 30; the fish can't be returned; ship
  line 2 to the branch."
- **Test:** Does it hold for every line?
- **Answer:**
  - Only the honey backordered: a status on the honey line.
  - Net 30: a term on the order.
  - The fish can't be returned: a term on the fish line.
  - Line 2 to the branch: a SHIPPING address on line 2.
- **Sides:** Statuses, terms, adjustments, roles and contact mechanisms can each sit on the
  whole order or on one line, never both. Every line: the order. Some lines: each line.
- **Mnemonic:** All lines: the order. Some lines: the line.
- **Trap:** the backorder status put on order 70, not its honey line (2026-10-31); ship-to
  said "per product", not per line; the milk's 2-day delivery term on the order, not the
  milk line (2026-11-02); the item association pointed at the sales order, not its line
  (2026-11-02).

### Distinction D8 · Recurring or utilization? (V1 Ch 3)
- **Cue:** "€30 a month; €0.10 per GB; €1 per 10 pages; €50 to install."
- **Test:** Per period of time, per unit of use, or neither?
- **Answer:**
  - €30 a month: RECURRING, per time frequency MONTH.
  - €0.10 per GB: UTILIZATION, per unit GB (quantity empty, so 1).
  - €1 per 10 pages: UTILIZATION, per unit PAGE, quantity 10.
  - €50 to install: ONE_TIME.
- **Sides:** RECURRING: `per_time_frequency_id` (a month, a year). UTILIZATION:
  `per_uom_id` (a GB, an hour, a page) and `quantity` (per how many; empty = 1). ONE_TIME:
  no "per". The kind and its "per" are two columns.
- **Mnemonic:** Once, every (per time frequency), per use (per unit of measure, quantity).
- **Trap:** "monthly" given as the kind (2026-10-30); utilization recalled as "quantity
  based" and no "per" columns (2026-10-31).

### Distinction D9 · The stored status or its fact? (V1 Ch 4)
- **Cue:** "An 'invoiced' status dated 10 Nov, the invoice dated 12 Nov; a 'shipped' status
  with no shipment at all."
- **Test:** Is there a record of the event itself (a shipment, an invoice)?
- **Answer:**
  - "Invoiced" on 10 Nov, the invoice on 12 Nov: the invoice wins; re-date the status to
    12 Nov.
  - "Shipped" with no shipment: the missing shipment wins; remove the status, or record
    the true state as a new row.
- **Sides:** The fact is the event's own record, and it wins. A status row is a dated copy
  kept for a quick history; when the two disagree, fix the copy (re-date or remove it, and
  record the true state as a new row). A data-quality query compares them.
- **Mnemonic:** The fact wins; fix the copy.
- **Trap:** "both right, leave it as a snapshot of the invoice date" (2026-11-01).

### Distinction D10 · Who or where? (V1 Ch 4)
- **Cue:** "Ship to the school's annex; send the confirmation to compras@; call the
  caretaker on 600 111 222."
- **Test:** Is it a party that acts (receives, pays, uses), or an address, phone or e-mail?
- **Answer:**
  - The school's annex: where, the annex's address as SHIPPING on the line (a place of the
    school, not a party).
  - The confirmation to compras@: where, the e-mail on the order with a purpose.
  - The caretaker on 600 111 222: where, the phone as DELIVERY_CONTACT on the line.
- **Sides:** A party gets a role on the order or a line (`order_role`, `order_item_role`).
  A place or channel is a contact mechanism with a purpose on the order or a line
  (`order_contact_mechanism`, `order_item_contact_mechanism`). A branch or annex is a place
  of its organization, unless the organization's units are tracked as parties.
- **Mnemonic:** Roles say who; mechanisms say where.
- **Trap:** the annex made the ship-to party (2026-11-01); an e-mail hung off the role in an
  invented `order_role_contact` table (2026-11-01); the Laredo hotel made a requirement's
  party (a facility, needed at) and the customer a party column (a requirement role)
  (2026-11-13); Dr. Sanz and Residencia Olmo left off the needs, no requirement role rows,
  and the scanner's clinic missing (2026-11-14); the Granada bakery made the need's
  REQUESTER, a facility in a party's slot (2026-11-18).

### Distinction D11 · Payer or receiver? (V1 Ch 4)
- **Cue:** "The firm pays; the bookcase goes to Laura's home, and she uses it."
- **Test:** Who pays, and who gets it and uses it, line by line?
- **Answer:**
  - The firm: BILL_TO on the order.
  - Laura: SHIP_TO and END_USER on the bookcase line (her home, its SHIPPING address).
- **Sides:** BILL_TO is on the order: who pays. SHIP_TO (who receives) and END_USER (who
  uses it) are on each line, and can be another party, a person included.
- **Mnemonic:** Paying isn't receiving.
- **Trap:** line 2's SHIP_TO and END_USER given to the paying gestoría, not Laura
  (2026-11-02).

### Distinction D12 · Placer, taker, seller or keyer? (V1 Ch 4)
- **Cue:** "Laura phones in the order for her firm; our rep Tomás takes the call and earns
  the commission; a clerk types it in."
- **Test:** Whose side is the person on, and what did they do?
- **Answer:**
  - Laura's firm: PLACED_BY (Laura as its contact).
  - Us, our organization: TAKEN_BY.
  - Tomás: SALESPERSON, with his share.
  - The clerk: ENTERED_BY.
- **Sides:** The customer's side: PLACED_BY, the organization (its person as contact). Our
  side: TAKEN_BY, our organization, never the rep; SALESPERSON, the rep credited, with a
  share; ENTERED_BY, whoever keyed it in.
- **Mnemonic:** They place; we take; reps sell; clerks key.
- **Trap:** TAKEN_BY missed (2026-10-31, 2026-11-01); the placer's contact made ENTERED_BY
  (2026-11-02); SALESPERSON for the one who keyed it in (2026-10-24).

### Distinction D13 · On the subtype or a dated child? (V1 Ch 2)
- **Cue:** "An exchange partnership's yearly fee; an employee's salary; a partnership's
  signing city."
- **Test:** One value for the owner's whole life, or a value that changes over time?
- **Answer:**
  - The partnership's yearly fee: a dated child (it changes year by year).
  - The employee's salary: a dated child.
  - The partnership's signing city: on the subtype (one value for its whole life).
- **Sides:** A subtype shares its owner's key: one row, so it holds what doesn't change. A
  value that changes gets a dated child table (owner id, value, from, thru; many rows per
  owner). If the subtype has nothing else left, drop it and hang the child off the owner.
- **Mnemonic:** One row holds one value; history needs its own rows.
- **Trap:** the salary as one column on the subtype (2026-10-26); the yearly fee dated on
  the one-row subtype (2026-11-02).

### Distinction D14 · Party type or party role? (V1 Ch 2)
- **Cue:** "A Club member; a customer; a minority-owned business; a supplier."
- **Test:** Is it true of the party alone, or only toward someone else?
- **Answer:**
  - A Club member: a party type.
  - A customer: a role.
  - A minority-owned business: a party type.
  - A supplier: a role.
- **Sides:** A party type is a classification of the party itself, dated
  (`party_classification`: a Club member, MINORITY_OWNED). A role is a part it plays toward
  another party (`party_role`: CUSTOMER, SUPPLIER). Ch 3's price conditions use the type.
- **Mnemonic:** A type is what you are; a role is what you are to someone.
- **Trap:** the Club price condition written as the CUSTOMER role (2026-11-01). The roles
  sorted right, then labelled "party type": `party_type` is the classification list, roles
  come from `role_type`.

### Distinction D15 · Facility, boundary or internal organization? (V1 Ch 3)
- **Cue:** "Reorder rules for the cartridge: the Valencia shop; every shop in Murcia; our
  online division; the whole chain."
- **Test:** Is the rule for one place, an area, or one of our own organizations?
- **Answer:**
  - The Valencia shop: a facility.
  - Every shop in Murcia: a geographic boundary.
  - Our online division: an internal organization.
  - The whole chain: no scope.
- **Sides:** A `reorder_guideline` is always for one good, with three optional scopes: a
  facility (one shop or warehouse), a geographic boundary (every place in an area) and an
  internal organization (a division of ours, never a customer or supplier). No scope: the
  whole chain. The most specific matching row wins; a facility beats a boundary.
- **Mnemonic:** A place is a facility, an area a boundary, a part of us an organization.
- **Trap:** the Valencia shop scoped by the Valencia boundary, so a second shop there would
  inherit its rule (2026-11-03); the Burgos workshop's labour estimate scoped to a facility
  (an estimate takes only a boundary or one of our organizations: here the workshop as an
  organization) (2026-11-08).

### Distinction D16 · A new work effort or the same one? (V1 Ch 2)
- **Cue:** "5 Nov: from her e-mail we schedule a battery replacement. 12 Nov: she calls, the
  battery's replaced. 20 Nov: she calls, the new battery's charger is faulty."
- **Test:** Is it new work, or news about work already there?
- **Answer:**
  - 5 Nov: a new work effort, the battery replacement, linked to her e-mail.
  - 12 Nov: the same effort; the call links to it, and the job done is its progress.
  - 20 Nov: new work, a work effort of its own for the faulty charger, linked to that call.
- **Sides:** New work gets its own `work_effort`, linked to the event that triggered it. A
  later event about the same job links to the **existing** effort (the event to work effort
  link is many to many); doing or finishing the job is that effort's progress (Ch 6), not
  a new row. Name the effort for the job ("install the extender"), never for its booking.
- **Mnemonic:** An event creates an effort or reports on one; only a new job makes a new
  effort.
- **Trap:** a second work effort for the replacement, hung on the call that confirmed it
  (2026-11-03); the effort named "booking a Wi-Fi extender", then "a work effort row is
  created" for the install (2026-11-04); the link put on `work_effort` as an FK, which
  leaves the e-mail reporting on a job no place to point (2026-11-04).

### Distinction D17 · Supplier product or estimated cost? (V1 Ch 3)
- **Cue:** "Maderas Moncayo sells us oak, 5 days' lead time, our preferred source. The oak
  for a table costs us 120, carpentry 90, 60 at our Porto workshop."
- **Test:** Is it about who can sell us the thing, or what the thing costs us to make?
- **Answer:**
  - Moncayo sells us oak, 5 days, preferred: a supplier product row.
  - Oak 120 and carpentry 90 for a table: estimates on the table (MATERIALS 120, LABOR 90).
  - 60 at the Porto workshop: a LABOR estimate narrowed to the workshop as one of our
    organizations.
- **Sides:** A `supplier_product` row says a supplier can provide a product: from when, lead
  time, preference, rating, and no cost column. An `estimated_product_cost` row says what a
  product or a feature costs us, split by cost component type (materials, labour, other),
  dated, optionally narrowed to a place or one of our organizations, and no supplier on it.
- **Mnemonic:** Who sells it is a supplier product; what it costs us is an estimate. They
  never meet.
- **Trap:** "cost by supplier" as what an estimate adds (2026-10-19); every estimate for the
  oak table put on `supplier_product`, the oak "from a supplier" (2026-11-05).

### Distinction D18 · A feature or a cost component? (V1 Ch 3)
- **Cue:** "The oak table: oak wood 120, carpentry 90. The extension leaf, on either table:
  hinges and runners 40, fitting 25."
- **Test:** Can the customer pick it, or is it what making the thing costs us?
- **Answer:**
  - Oak wood 120: a cost component (MATERIALS) on the table's estimate.
  - Carpentry 90: a cost component (LABOR) on the table's estimate.
  - The extension leaf: a feature, with estimates of its own: hinges and runners 40
    (MATERIALS), fitting 25 (LABOR).
- **Sides:** A feature is an option the customer picks (the leaf); it gets its own estimate
  rows, pointing at the feature itself, so one leaf estimate serves every table that takes
  it. Wood, carpentry and fitting are cost component types (materials, labour) on the rows
  of whatever they're spent on: carpentry on the table is LABOR for the table; carpentry to
  fit the leaf is LABOR for the leaf. Each row hangs on exactly one: the product or the
  feature.
- **Mnemonic:** The customer picks a feature; the workshop spends a component.
- **Trap:** carpentry made a feature, and the leaf's rows hung off the oak table's row, so
  the walnut table's leaf had no cost (2026-11-05); the city bike's assembly and frame
  called features on the Júcar Norte row and the frame rise (2026-11-07); the laptop's
  32 GB upgrade called a feature "because some labour is needed" (2026-11-07).

### Distinction D19 · The hat or the standing role? (V1 Ch 4)
- **Cue:** "Marcos, a contractor who works for us, sells the order with Nuria, 50/50."
- **Test:** Is it the part a party plays on this one order, or what the party is to us
  regardless of any order?
- **Answer:**
  - Marcos sells the order: the hat, SALESPERSON on the order, 50%.
  - Marcos is a contractor: the standing role, CONTRACTOR, dated, apart from any order.
  - Nuria: SALESPERSON on the order, 50%.
- **Sides:** The hat is an `order_role_type` (SALESPERSON, BILL_TO) on an `order_role` row:
  this party, on this order. The standing role is a `party_role` (EMPLOYEE, CONTRACTOR,
  BILL_TO_CUSTOMER), dated and held apart from any order. An `order_role_rule` row joins the
  two (for this order kind, this hat needs that standing role, from, thru), and only the
  check walks from the fact to the party's standing roles.
- **Mnemonic:** The order says what he did; the party says what he is; the rule says
  which goes with which.
- **Trap:** Marcos written on order 520 "as a contractor" (his hat is SALESPERSON), and the
  rules written as `order_role_type` rows, the hat list (2026-11-07).

### Distinction D20 · A rule row or its own check? (V1 Ch 4)
- **Cue:** "On a sales order, the salesperson must be an employee; and an order has one
  bill-to, no more."
- **Test:** Does it say which hat goes with which standing role, or how many of something
  an order may hold?
- **Answer:**
  - The salesperson must be an employee: a rule row (sales order, SALESPERSON → EMPLOYEE,
    dated).
  - One bill-to, no more: its own check, a data-quality query that counts BILL_TO per order.
- **Sides:** An `order_role_rule` row pairs an order kind and a hat with the standing role
  it needs, dated; a hat can have several rows (SALESPERSON → EMPLOYEE, → CONTRACTOR). A
  count ("one BILL_TO per order") is a fact about the whole order, not about any one
  pairing: put it on the rows and each row carries its own count, and they can disagree,
  while the other hats leave the column empty. It becomes its own data-quality query, with
  a bad seed row that it catches.
- **Mnemonic:** The rule row pairs; the check counts.
- **Trap:** a max-per-order column on the rule rows, endorsed (2026-11-08), and back on
  the menu with no pick (2026-11-10); "one placing customer" placed in `order_role_rule`,
  though it holds no count, with no check named and no reason against the column
  (2026-11-11); why not a column not known, the salespeople's 2 placed in the check only
  after the reinforce (2026-11-13); a new standing role for BILL_TO added, and the old
  BILL_TO_CUSTOMER row redated from the new one's start, as if it were new too: the old row
  keeps its own from, untouched (2026-11-14).

### Distinction D21 · Tree or network? (V1 Ch 3)
- **Cue:** "Wood rolls up to materials; the Gift sets category sits under both Seasonal and
  Kitchen."
- **Test:** Must the parts add up to a total, or is it a view for finding and reporting?
- **Answer:**
  - Wood rolls up to materials: a tree (cost component types, one parent each).
  - Gift sets under Seasonal and Kitchen: a network (category rollup, a row per parent).
- **Sides:** A tree (one `parent_type_id` per row, as `cost_component_type`) splits a whole
  into buckets that don't overlap, so the subtotals add up to the total by construction.
  A network (a separate rollup table, a row per parent link, as category rollup) lets a
  thing sit under several parents, which suits overlapping views; nobody adds across them.
  A second way to split costs is a second tree, never a second parent.
- **Mnemonic:** Parts that add up get one parent; views that overlap get many.
- **Trap:** *(the naive-model trap until practice gives yours)* a cost type under two
  parents, so the rollup counts it twice (the 77 chair's buckets adding to 117).

### Distinction D22 · Agent or distributor? (V1 Ch 2)
- **Cue:** "Agencia Ola sells our trips on commission; Distribuciones Norte sells our gift
  cards without buying them; Mayorista Sur buys our books by the pallet and resells them."
- **Test:** Does the organization buy our goods before selling them on?
- **Answer:**
  - Agencia Ola, on commission: an agent.
  - Distribuciones Norte, sells without buying: an agent.
  - Mayorista Sur, buys and resells: a distributor, and a customer too.
- **Sides:** Both are DISTRIBUTION_CHANNEL roles, organizations selling for us, on a
  distribution channel relationship that points at us (CAPS's A). An AGENT sells on our
  behalf and earns a commission; the goods stay ours until the end customer buys. A
  DISTRIBUTOR buys from us and resells, so it is also our customer on its purchases.
  Neither is a CONTRACTOR (a person working for us) nor, for the agent, a customer.
- **Mnemonic:** The agent sells ours; the distributor sells its own.
- **Trap:** Agencia Ola a contractor (2026-10-23, 2026-11-07); Distribuciones Norte,
  on commission without buying, a distributor and a customer (2026-11-08); Viajes Duna
  turned distributor made a customer only, its distributor channel row not started
  (2026-11-10); Clara, a freelancer invoicing us, made an AGENT on a distribution channel,
  though she sells to us: a SUPPLIER (2026-11-13).

### Distinction D23 · Required, standard or optional? (V1 Ch 3)
- **Cue:** "Oak legs always; cushions come with it unless you ask to leave them out; a
  cup holder if you ask for one."
- **Test:** Without a word from the customer, is it in? And can they change that?
- **Answer:**
  - Oak legs always: REQUIRED.
  - Cushions unless you leave them out: STANDARD.
  - A cup holder if you ask: OPTIONAL.
- **Sides:** REQUIRED: always in, can't be taken out. STANDARD: in by default, can be
  left out. OPTIONAL: out by default, can be added. (SELECTABLE: one of a set must be
  picked.)
- **Mnemonic:** Standard is fitted and removable; optional is extra and addable.
- **Trap:** a STANDARD grinder called "required" (2026-10-31); cushions, in unless left
  out, typed OPTIONAL (2026-11-11).

### Distinction D24 · Change the link or the address? (V1 Ch 4)
- **Cue:** "The day before delivery, line 1 moves from Calle Sur 2 to Calle Sur 4."
- **Test:** Is it what this order line uses, or the place itself?
- **Answer:**
  - Line 1's SHIPPING link: changed, repointed (or replaced) to Calle Sur 4.
  - Calle Sur 2's address row: stays, since the party and other orders may use it.
  - Calle Sur 4: a new address row, also linked to the party.
- **Sides:** The `order_item_contact_mechanism` row is this line's use of an address, with
  no dates: a move replaces it (delete it or repoint it), or the line ships to both. The
  `contact_mechanism` row is the place: the old one stays, since the party and other orders
  may use it; the new place is a new row, also linked to the party.
- **Mnemonic:** Move the link, keep the place.
- **Trap:** the new shipping row added and the old one kept, so line 1 shipped to two
  kitchens (2026-11-11).

### Distinction D25 · Date the row or update it? (V1 Ch 3)
- **Cue:** "100 jars move from pallet P4 to the Zaragoza shelf; the Calle Mayor shop's
  reorder level goes from 40 to 60 on 1 Dec; Vinos Ruta stops being our agent and turns
  distributor on 1 Feb."
- **Test:** Does it hold for a period, so a question about a past date needs the old
  version? Or is it a running balance, true only now?
- **Answer:**
  - The 100 jars: a balance. P4's item goes 250 → 150 and Zaragoza's 150 → 250, on the
    same rows; the move itself is an issuance and a receipt (Ch 5).
  - Calle Mayor's level: dated. Its guideline row ends on 1 Dec and a new one at 60
    starts that day.
  - Vinos Ruta: dated. The AGENT role and its channel end on 1 Feb; the DISTRIBUTOR and
    CUSTOMER roles and their relationships start.
- **Sides:** Rules, prices, roles and relationships hold for a period: they carry from
  and thru dates, and a change ends one row and starts the next, so an as-of query still
  finds the old one. A balance (an inventory item's quantity on hand) holds only now: it
  is updated in place, and its history is the events that point at it (receipts,
  issuances, variances), whose balance it must equal. Versioning the balance row would
  leave those events pointing at a closed row.
- **Mnemonic:** Rules and ties get dates; balances get events.
- **Trap:** the honey items given from and thru dates, and the move from P4 ended one
  item and opened two (2026-11-11).

### Distinction D26 · Which level does the value live at? (V1 Ch 4)
- **Cue:** "At most 2 salespeople on any sales order; at most 1 of them an outside agent;
  the chair's agreed price on order 700's line 1."
- **Test:** What does the value vary by? One row of which table stands for exactly that?
- **Answer:**
  - At most 2 salespeople: per order kind + hat. Not on the rule rows (one per hat and
    standing role): the check, or a limit table with one row per kind + hat.
  - At most 1 agent: per order kind + hat + standing role, so it fits the rule row.
  - The agreed price: per order line, the line's snapshot, not the product.
- **Sides:** A table's grain is what one of its rows stands for. A value belongs at the
  grain it varies by. Put it on a finer grain and the copies can disagree (two SALESPERSON
  rows saying 2 and 3) or a total slips through (2 employees + 2 agents); put it on a
  coarser one and it can't vary as it should.
- **Mnemonic:** A value lives where it varies.
- **Trap:** a max on each pairing row to cap salespeople in total, so 2 employees and
  2 agents pass (2026-11-13).

### Distinction D27 · A row, a column or a value? (V1 Ch 4)
- **Cue:** "Every product need: `where requirement_kind = 'PRODUCT'`; their version:
  `where requirement_type in ('INTERNAL_PRODUCT', 'CUSTOMER_PRODUCT')`."
- **Test:** Is it one whole record, an attribute every record has, or what one record
  holds in one attribute?
- **Answer:**
  - A row: one requirement (the 40 mattresses), all its columns together.
  - A column: `requirement_kind`, the attribute every requirement has.
  - A value: `'PRODUCT'`, what one row holds in that column. Ours tests one value of one
    column; theirs tests a list of values of one column.
- **Sides:** A row is one record, one of what the table's grain stands for. A column is
  an attribute. A value is one cell: one row's answer for one column. A new kind of
  thing is a new value (no schema change); a new column is a schema change. A lookup
  table turns a column's allowed values into rows of their own.
- **Mnemonic:** A row is a thing, a column a question, a value its answer.
- **Trap:** the single column's four values pictured as four columns (2026-11-14); "we
  only reference one row" for one value (2026-11-15).

### Distinction D28 · What the product offers or what the customer insists on? (V1 Ch 4)
- **Cue:** "Gimnasio Atlas must have an incline; a heart-rate monitor would be nice. Our
  T5 treadmill comes with an incline; on the T7 it's an extra you can add."
- **Test:** Is it about one product, whoever buys it? Or about one need, whichever
  product fills it?
- **Answer:**
  - The incline as a must: `desired_feature` on Atlas's need, `optional_ind` false.
  - The monitor as nice: `desired_feature` on the same need, `optional_ind` true.
  - The T5's incline: `product_feature_applicability`, STANDARD. The T7's: OPTIONAL.
    Both can meet the must (the T7 once the incline is added on the quote or order).
- **Sides:** Applicability (Ch 3) is product ↔ feature: what a product offers, the same
  for every buyer (REQUIRED, STANDARD, OPTIONAL, SELECTABLE). A desired feature (Ch 4) is
  need ↔ feature: what this customer insists on, before any product is picked, and only
  two ways (must or nice). The scales don't line up: a must is met by any product that
  has the feature or lets it be added.
- **Mnemonic:** The product offers, the need insists.
- **Trap:** reading `optional_ind` true as the product's OPTIONAL, or pruning the T7
  because its incline is "only optional". Filing "which model" as a desired feature: the
  model is the product (`product_requirement.product_id`, empty until picked), a feature a
  quality any product may have.

### Distinction D29 · REQUESTER or ORIGINATOR? (V1 Ch 4)
- **Cue:** "Dr León logs that the ward needs 6 wheelchairs. Ana, our buyer, sends three
  shops a request for their prices."
- **Test:** Which document is the role on? The need (a requirement, before anyone is
  asked), or the request we send out to suppliers?
- **Answer:**
  - Dr León: REQUESTER (or RESPONSIBLE_FOR) on the requirement, a `requirement_role` row.
  - Ana: ORIGINATOR on the request, a `request_role` row.
- **Sides:** A requirement role says who raised or answers for a need (REQUESTER, RESPONSIBLE_FOR),
  dated. A request role says who sent the request out or handles it (ORIGINATOR,
  CONTACT). Two documents, two role sets; one person may hold both.
- **Mnemonic:** The need has a requester, the request has an originator.
- **Trap:** Ana as "requester" on the request (2026-11-22), "sender" the round before
  (2026-11-21).

### Distinction D30 · Request type or quote type? (V1 Ch 4)
- **Cue:** "RFI, RFQ, RFP, PROPOSAL, PRODUCT_QUOTE: which side is each, and what answers
  what?"
- **Test:** Is it what we *ask* for (a request type, three of them), or the *offer* that
  comes back (a quote type, two of them)? An offer needs a price, so information gets no
  quote.
- **Answer:**
  - RFI: a request type; we ask for information. Answered with information, no quote.
  - RFQ: a request type; we ask prices for items we describe. Answered by a PRODUCT_QUOTE.
  - RFP: a request type; we ask for an approach and its price. Answered by a PROPOSAL.
  - PROPOSAL: a quote type; the vendor chose what goes on the lines.
  - PRODUCT_QUOTE: a quote type; the customer chose the lines, the vendor prices them.
- **Sides:** The request type is what we ask for. The quote type is who chose the lines:
  the vendor (PROPOSAL) or the customer (PRODUCT_QUOTE). Same shapes on both sides.
- **Mnemonic:** Three ways to ask, two ways to offer; information gets no price.
- **Trap:** RFQ described as "they choose the approach" and RFP as "we describe the
  approach" (2026-11-22, Q2); a "quote for information" as a third quote type (2026-11-22,
  Q3); "the vendor picks the product" as what decides the request type (2026-11-20, 11-21);
  our own three-phase plan typed PRODUCT_QUOTE (it's a PROPOSAL: we chose the lines). A price question named "request for product" (it's an RFQ, a request for quote), and the request typed by who chose the lines (that test belongs to the quote).

### Distinction D31 · The clause's reach or the price's condition? (V1 Ch 4)
- **Cue:** "Clause 1.1: tins at €30, deliveries in Andalucía only. Another clause: 5% off
  all yoghurts. Which row says what the clause covers, and which says what the price is
  for?"
- **Test:** Does it limit the whole clause (which order lines it governs at all), or one
  price inside it?
- **Answer:**
  - The tins in Andalucía: applicability rows on the clause (product → the tin,
    geographic → Andalucía), and the €30 base component names the tin too.
  - 5% off yoghurts: one discount component, percent 5, with the yoghurt category as its
    condition. The clause needs no product rows (none = no limit): product applicability
    names products, never a category.
- **Sides:** Applicability (product, organization, region) is the clause's reach: the view
  matches it before any price is read. A price component's product and conditions (CROPS,
  quantity, order value; empty = any) say when that one price applies. A check catches a
  component priced for a product its clause doesn't cover.
- **Mnemonic:** The clause says how far it reaches; the price says what it's for.
- **Trap:** the tins' and bottles' products put only on the price components, with no
  product applicability rows (2026-12-03b, Q1).

### Distinction D32 · Who does the quote bind? (V1 Ch 4)
- **Cue:** "Alba quotes us 100 towels at €6, valid to 28 Feb. On 15 Feb the market price
  jumps. On 20 Feb we order 80. On 10 Mar we order 50 more and Alba asks €6.50."
- **Test:** Who has said yes? The vendor said yes by issuing the quote, until its valid
  thru. The buyer says yes only with an order line, and only to what that line says.
- **Answer:**
  - 15 Feb jump: Alba is still bound to €6 until 28 Feb.
  - 20 Feb, 80 at €6: an order line accepting quote 75 item 1, with its own quantity (80)
    and its own price (copied).
  - Ordering 80, not 100: allowed. We were never bound; we may order less or nothing.
  - 10 Mar at €6.50: a new price agreed after the quote lapsed, so no link to the quote.
- **Sides:** A quote is the vendor's offer: it binds the vendor alone, from valid from to
  valid thru. An order line's `quote_item_id` is the buyer's acceptance, of that line's
  quantity and price only. A late acceptance is flagged, not blocked: the vendor may honour it.
- **Mnemonic:** The quote ties the seller's hands; the order line is the buyer's yes.
- **Trap:** "the quote binds two parties", and ordering 80 of the 100 quoted left
  unexplained (2026-12-07b, Q3).
  A quote called "a mini agreement": an agreement binds both sides, a quote only its
  issuer.

### Distinction D33 · Product or work effort on the quote item? (V1 Ch 4)
- **Cue:** "Talleres Vega quotes Transportes Roca: 40 brake pad sets at €35; fitting them
  on Roca's 10 vans, €600 for the job; an oil change from our service list, €40 a van."
- **Test:** Is it in our catalogue, sold to anyone at a listed price (a product, good or
  service), or a one-off job for this customer, planned and priced as a whole (a work
  effort)?
- **Answer:**
  - Brake pad sets: a product (a good), 40 at €35.
  - Fitting on Roca's vans: a work effort, quantity 1, €600 for the whole job.
  - The oil change: a product (a service), from the catalogue, €40 each.
- **Sides:** A `quote_item` prices a product **or** a work effort (the arc). A service
  product is in the catalogue with its own price, the same for every customer; a work
  effort is this customer's job, planned for them, its price the whole job's. "It's
  labour" doesn't decide it: the oil change is labour and still a product.
- **Mnemonic:** The catalogue sells products; the job sheet prices work.
- **Trap:** the fitting named a work effort and the pads a product, with no why
  (2026-12-07b, Q2).
  "Human labour" as the reason; and the two swapped, a standard installation from the
  price list as a work effort and a one-off chandelier as a product (thing = product,
  action = work is the wrong test).

### Distinction D34 · Subtype table or type row? (V1 Ch 2)
- **Cue:** "A satellite phone, a drone drop point with latitude, longitude and a pad code, a
  CORPORATION under LEGAL. Which need a table of their own, and which are a row?"
- **Test:** Does the new kind have columns of its own?
- **Answer:**
  - Satellite phone: a type row. It's a number like any other, in the existing table.
  - Drone drop point: a subtype table, sharing the supertype's id. Its columns fit nowhere else.
  - CORPORATION, and LEGAL above it: two rows of the one `organization_type` table, joined by
    `parent_type_id`.
- **Sides:** A subtype table holds columns only that kind has. A type row only names a kind,
  and a hierarchy of types is still rows of one table. So a foreign key to the type table
  accepts LEGAL as happily as CORPORATION: it checks that the row exists, not that it's a
  leaf. A data-quality query finds types that are some other row's parent.
- **Mnemonic:** New columns, new table; new name, new row.
- **Trap:** LEGAL and CORPORATION read as subtype tables; a new type given a table with
  nothing to put in it.

### Distinction D35 · Current or just not expired? (V1 Ch 3)
- **Cue:** "Mailing to bakeries on 15 Sep. Three are classified: one until 14 Sep (the last
  day), one from 15 Sep, one from 1 Oct. Who gets it?"
- **Test:** Two questions on that date: has it started, and has it not ended?
- **Answer:**
  - Until 14 Sep: no. Stored thru 15 Sep, the first day out.
  - From 15 Sep: yes. The first day counts.
  - From 1 Oct: no. It hasn't ended, but it hasn't started either.
- **Sides:** Not expired is `thru_date is null or thru_date > d`, and lets future rows in.
  Current adds `from_date <= d`. Every dated table on the path needs both: the market
  interest and the party classification.
- **Mnemonic:** Started, and not ended.
- **Trap:** the classification not filtered by date at all; then filtered with "not expired"
  only, so a party that starts weeks later got the mailing.

### Distinction D36 · Feature line or feature tag? (V1 Ch 5)
- **Cue:** "10 towels ordered in white, shipped in grey. Where does white live, and where does
  grey?"
- **Test:** Which side are you on: what was asked for (the order), or what's on the truck
  (the shipment)?
- **Answer:**
  - White: an order line of its own, with the feature, ordered for the towel line.
  - Grey: a `shipment_item_feature` row on the shipment's towel line. No line, no quantity.
  - The pair in `order_shipment` joins the two towel lines, never white to grey.
- **Sides:** On an order a feature can be bought, with its own price and quantity, so it earns
  a line. On a shipment a line is something physical, and the feature only describes it. To
  compare: each side's set of features, through the pair; one missing counts as a difference.
- **Mnemonic:** You can order a colour; you can't load one.
- **Trap:** the shipped colour written as a second shipment line "for" the first, and the
  pair drawn from colour to colour; two colours in different amounts written as one shipment
  line with a quantity on each feature (a feature has no quantity: split the line).

### Distinction D37 · Shipped in full or fully allocated? (V1 Ch 5)
- **Cue:** "Order line A wants 50. Truck line X carries 30, all for A. Truck line Y carries
  40: 20 for A, 20 for order line B. Is A complete? Can Y take 5 more for order line C?"
- **Test:** Whose quantity are you adding up to: the order line's or the truck line's?
- **Answer:**
  - A is shipped in full: 30 + 20 = 50, what it ordered.
  - Y is fully allocated: 20 + 20 = 40, what it carries. 5 for C would make 45: overdrawn,
    even though C really wants them.
- **Sides:** Both are sums over `order_shipment`. Grouped by order line, the sum says how much
  has shipped. Grouped by shipment line, it says how much is spoken for, and must not pass
  what it carries. A foreign key sees one row and can't add, so a data-quality query does it.
- **Mnemonic:** The order line fills up; the truck line runs out.
- **Trap:** one order line called complete with another line's numbers; "one truck shipped in
  full". Only the order lines added up, so 20 + 15 out of a truck line of 30 passed as fine
  (round 2026-12-28 Q6); and 50 shipped for an order line of 25 called an overdraw, when each
  truck line gave only what it carried (round 2026-12-29 Q4): it's the order line that got too
  much.

### Distinction D38 · The good or the stock? (V1 Ch 5)
- **Cue:** "Iván takes 12 LED bulbs from the warehouse for our office. What does the issuance
  point at, and where does it learn they're bulbs?"
- **Test:** Are you naming what something is (the catalogue), or where a quantity of it sits
  (the shelf)?
- **Answer:**
  - The issuance points at the stock: `inventory_item` 31, the warehouse's LED bulbs. It's the
    one column it can't do without.
  - The good (LED bulb) comes through that stock. It isn't copied onto the issuance.
- **Sides:** A good is the catalogue's entry, with no place and no quantity. A stock is that
  good at one place, with a quantity on hand. Receipts fill a stock and issuances drain one.
  A row that points at a stock or a shipment line reads the good from there; a copy can
  disagree with it.
- **Mnemonic:** You take from a shelf, not from a catalogue.
- **Trap:** "it still needs the good" for what every issuance needs; the good copied onto
  issuance and packing rows; a packing row naming the crates instead of shipment line 12/1
  (round 2026-12-22b Q2).

### Distinction D39 · Replace the history or cache it? (V1 Ch 5)
- **Cue:** "A colleague adds a received quantity to the order line, updated at each receipt.
  Another stock is missing its opening count, and its movements still come out positive.
  What does each cost, and what catches the second?"
- **Test:** Do the movements (receipts, issuances, counts) still exist beside the total?
- **Answer:**
  - Total instead of the movements: the history is lost (which box, when, who, what was
    rejected).
  - Total beside the movements: a copy to keep in step on every new, corrected or deleted
    row, or it drifts. Allowed only as a cache, with a check.
  - The check is the stored total against the sum of its movements. Stored 2,170 against
    movements 170 flags the missing opening count, which a "never negative" check can't see.
- **Sides:** The movements are always the truth and the total is derived. Store it only when
  the sum is shown slow, and then check it.
- **Mnemonic:** A cache is a claim; the movements are the proof.
- **Trap:** the cost read only as lost history when the receipts stay; "nothing catches a
  missing opening count"; the
  opening count written with no date: it belongs on the day the system started, or every
  stock figure in between is wrong.

### Distinction D40 · Unknown or doesn't apply? (V1 Ch 5)
- **Cue:** "One leg has no to-facility; another has no vehicle, mileage or fuel. Which blank
  needs fixing?"
- **Test:** Could this row ever have a value here?
- **Answer:**
  - A blank facility is unknown: it could be filled, and until then a chain check reads it
    as "can't tell", not as a match.
  - A blank vehicle on a carrier's leg doesn't apply: the column is for our own trucks, so
    there's nothing to fill and the row is complete.
- **Sides:** Same blank column, opposite meanings. Ask whether a value could exist before
  calling it missing.
- **Mnemonic:** One blank waits for an answer; the other has no question.
- **Trap:** "optional, so maybe missing data" for the carrier's leg (round 2026-12-22 Q7);
  "a truck we don't know" for the same blank, though their truck would never go there
  (round 2026-12-22b Q5); "we
  can't know its mileage" for a train that isn't ours: even if they told us, the run is
  only for our own vehicles.

### Distinction D41 · Reuse a row or make a new one? (V1 Ch 5)
- **Cue:** "Two cases come back from a shop; jars move between our warehouses; a slip sits
  in box 4; two shipments share one truck. Which rows already there take each fact?"
- **Test:** Did this happen to that row, at that level, in that direction?
- **Answer:**
  - A return is its own incoming shipment, its line in response to the original line;
    the outgoing shipment's box never takes the receipt.
  - A transfer is an issuance from the stock it leaves and a receipt into the one it
    reaches: two rows, two stocks.
  - A paper ties to the level it covers: shipment, line or box, one of them.
  - A shared trip still gives each shipment its own leg; the trip's numbers live once,
    on the run.
- **Sides:** Reusing a row saves typing and loses the fact: its date, direction or reach.
- **Mnemonic:** A new fact gets a new row where it happened.
- **Trap:** the count on shipment 55's box, one issuance from Sevilla's stock, every paper
  on shipment 90, the shared leg read as a duplicate (round 2026-12-22 Q3, Q4, Q5, Q7); a
  return with its box and receipt but no shipment, line or packing row (round 2026-12-22b Q1);
  the old box called wrong for its contents, which fit: it's wrong because its shipment
  ended at the shop; the
  old box caught by "counted isn't equal to packed": 5 out of 12 is allowed, the direction
  isn't.

### Distinction D42 · Late leg or late shipment? (V1 Ch 5)
- **Cue:** "Leg 1 arrives an hour late; the shipment reaches the depot 20 minutes early.
  Was the shipment late?"
- **Test:** Whose plan is the actual compared against: the leg's or the shipment's?
- **Answer:**
  - A leg compares its own estimated and actual start and arrival.
  - The shipment compares its estimated arrival with its DELIVERED status date.
  - Slack between legs can absorb a leg's delay, and an early leg can't save a late
    delivery: read them apart, never infer one from the other.
- **Sides:** Leg times tell where it slipped; the shipment's tell whether the customer
  felt it.
- **Mnemonic:** A late leg is news for the carrier; a late shipment is news for the
  customer.
- **Trap:** leg 1's actuals left blank, so only the shipment's early arrival was seen
  (round 2026-12-22 Q6);
  the departed status given the planned date, which hides a late start; the shipment's
  estimate compared with the legs instead of its own statuses. Only the first leaving and the
  last arrival judged (round 2026-12-29 Q7): two legs have four verdicts, and the middle ones
  say who lost the time.

### Distinction D43 · Postal address or facility? (V1 Ch 5)
- **Cue:** "A shipment to a school leaves from our warehouse, facility 2. The school hasn't
  said where to deliver yet. What do the shipment's two ends say, and where does facility 2
  go?"
- **Test:** Are you naming where a truck can be sent, or a building we keep track of?
- **Answer:**
  - Each end of the shipment is a party and a postal address. From: us, at the warehouse's
    address. To: the school, address blank for now.
  - The address may stay blank while the shipment is only scheduled; past that, a
    data-quality query flags it.
  - Facility 2 is the from-facility of the leg (or it's found from the stock issued). The
    shipment has no facility column.
- **Sides:** An address is a contact mechanism of a party: the customer always needs one. A
  facility is a place with its own row, possibly with several addresses: we rarely record the
  customer's.
- **Mnemonic:** The shipment says who and what address; the leg says which building.
- **Trap:** "the to facility is required" once shipped, for the postal address (round
  2026-12-22b Q6); the ends right, but the known facility left with no place at all.

### Distinction D44 · A copy or a fact of its own? (V1 Ch 5)
- **Cue:** "One colleague writes the shipment on every paper, box slips included. Another
  deletes the shipment's statuses, since the legs have the times. Who is right?"
- **Test:** Can you always work it out from the other rows?
- **Answer:**
  - Neither. The shipment on a box's slip can always be worked out (box → contents → line →
    shipment), so writing it is a copy that can disagree.
  - The statuses can't: a scheduled or cancelled shipment has no leg that says so, and a
    carrier's leg may have no actual times. They're the shipment's own record.
- **Sides:** Drop the copy and join instead. Keep the fact, and where two facts should agree
  (shipped, and leg 1's start), check them against each other.
- **Mnemonic:** Always derivable, a copy; not always, a fact.
- **Trap:** the statuses kept as "a separate fact", but "the leg already says so", with no
  reason why they're separate (round 2026-12-22b Q4); two
  cases that were the same one (someone else moves the goods), with scheduled and cancelled
  left out; the statuses given a day but no time, so they can't be checked against the legs.

### Distinction D45 · Packed or counted? (V1 Ch 5)
- **Cue:** "A shop sends 3 boards back in one box. We open it: 2 are fine, 1 is cracked. Which
  row says 3, and which says 2 and 1?"
- **Test:** Is it what the sender put in the box, or what we found when we opened it?
- **Answer:**
  - 3: a `packaging_content` row, today's box and the return's shipment line.
  - 2 and 1: a `shipment_receipt` row on the same box, 2 accepted into a stock, 1 rejected
    with a reason.
- **Sides:** Packing ties a shipment line to a box and exists before anyone opens it. The
  receipt is our count, with a time and who signed. Two rows, so they can disagree: 4 counted
  against 3 packed is what the check looks for.
- **Mnemonic:** Packed is their word; counted is ours.
- **Trap:** accepted and rejected written on the packing row: nothing says how many were
  packed, and the check has nothing to compare with. Yours too: the
  box and its packing row dropped because the box had no number yet: a receipt can't exist
  without a box, so the new box comes first.

### Distinction D46 · Does this receipt settle an order line? (V1 Ch 5)
- **Cue:** "Three boxes are opened: zips we bought on order 35, boards a shop sends back, and
  crates from our other warehouse. Which receipts name an order line?"
- **Test:** Did we order these goods from a supplier?
- **Answer:**
  - The zips: yes, order 35's line. What's still owed is ordered less accepted, so the
    rejected ones are still owed.
  - The boards: blank. A return settles nothing.
  - The crates: blank. A transfer has no order behind it.
- **Sides:** The receipt's order line says what we accepted for our own purchase. A client's
  order never gets one: those goods go out, and `order_shipment` says what was sent for it.
- **Mnemonic:** We bought it, it settles; it came back or moved over, blank.
- **Trap:** the order line left blank for zips we had ordered, so what's still owed can't be
  worked out; a client's order expected on a receipt.

### Distinction D47 · Planned to leave or already gone? (V1 Ch 5)
- **Cue:** "80 helmets came in. A picklist says take 25. An issuance says 40. How many should
  be on the shelf?"
- **Test:** Did someone take them, or were they only told to?
- **Answer:**
  - The picklist's 25: a plan. The shelf doesn't change.
  - The issuance's 40: already gone. 80 - 40 = 40 on the shelf.
- **Sides:** A picklist line asks for goods and never moves stock. An issuance is the taking
  itself, whether or not the truck has left yet, so it always comes off the quantity on hand.
- **Mnemonic:** The sheet asks; the issuance has taken.
- **Trap:** 40 issued helmets added to the stock as "issued but not taken out yet".

### Distinction D48 · A return or its replacement? (V1 Ch 5)
- **Cue:** "A hotel sends a leaking aquarium back. We send a new one, and in the same truck
  the hotel's own pump. What type is each shipment, and what does each line answer?"
- **Test:** For the type: which way do the goods travel? For the line: which earlier line made
  this one necessary?
- **Answer:**
  - The leaking aquarium: CUSTOMER_RETURN, the hotel to us. Its line answers the original
    delivery's line.
  - The new aquarium: CUSTOMER_SHIPMENT, us to the hotel. Its line answers the return's line.
  - The pump: same shipment, a line of its own that answers nothing.
- **Sides:** The type is only the direction. The reason lives on the line, in response to one
  line or none, so one truck can carry a replacement and something unrelated.
- **Mnemonic:** The truck says which way; the line says why.
- **Trap:** the truck with the replacement typed CUSTOMER_RETURN; the pump also answering the
  aquarium's return.

### Distinction D49 · Customer return or purchase return? (V1 Ch 5)
- **Cue:** "A shop sends 5 pairs of clogs back to us. The same day we send damp wool back to
  our supplier. What type is each shipment, and which one can have a receipt of ours?"
- **Test:** Who bought the goods in the first place: the customer or us?
- **Answer:**
  - The clogs: CUSTOMER_RETURN, the shop to us. We open the box and count, so it can have a
    receipt.
  - The wool: PURCHASE_RETURN, us to the supplier. It ends at their door, so no receipt.
- **Sides:** The name says whose purchase is being undone, not who pays or who complains. A
  customer return answers a line of a customer shipment, a purchase return a line of a
  purchase shipment. The type's internal flags say whether the goods reach us, and a query
  uses them to flag a receipt on a shipment that ends somewhere else.
- **Mnemonic:** Their purchase comes back in; our purchase goes back out.
- **Trap:** a shop's return typed PURCHASE_RETURN: the check would then flag our own good
  receipt. Its line left without the line it answers.

### Distinction D50 · On the leg or on the run? (V1 Ch 5)
- **Cue:** "Our truck leaves with shipments A and B. B gets off at a shop halfway, A goes on
  to the terminal. How many legs, how many runs, and where do the places, the times, the
  truck and the miles go?"
- **Test:** Could this fact differ between two shipments on the same truck?
- **Answer:**
  - Two legs, one per shipment: from, to and times can differ, so they go on the leg.
  - One run: the truck, its start, its miles and its fuel are the same for both, so they go
    there once, and both legs point at it.
- **Sides:** A leg belongs to one shipment and is numbered within it; the run is what
  shipments share. When both ride the whole way the legs repeat each other, and that's
  accepted. One leg shared through a link table wins only when shipments always travel as
  one block. Carrier and method stay on the leg because another company's leg has no run.
- **Mnemonic:** The leg is the passenger's ticket; the run is the bus.
- **Trap:** one leg linked to two shipments; a run with miles and fuel but no truck and no
  start, so nothing adds up per truck; the actual times left off the legs. The run's start left off
  again (round 2026-12-28 Q7): without it the truck's runs have no order, and the odometer
  can't be checked.

### Distinction D51 · A paper, or a shipping paper? (V1 Ch 5)
- **Cue:** "We file a tariff paper for shipment 34, a packing slip in box 6 and the fire
  policy of our workshop. Which tables get a row for each?"
- **Test:** Does "which shipment, line or box is it about?" make sense for this paper?
- **Answer:**
  - All three: a `document` row, with a leaf type and a description.
  - The tariff paper and the slip: also a `shipping_document` row sharing the document's
    key, naming shipment 34 and box 6.
  - The policy: no second row. Nothing is missing.
- **Sides:** The first table says we have the paper; the second says what it covers in a
  shipment. Keeping them apart keeps the rule strict: a shipping paper names exactly one
  thing, never two and never none. In one table, a policy with three blanks looks just like
  a shipping paper someone forgot to finish.
- **Mnemonic:** Every paper gets filed; only shipping papers get a destination.
- **Trap:** one table for all of them, with the policy "on nothing"; "one thing or nothing"
  as the rule, which lets a broken shipping paper through.

### Distinction D52 · Not ours, or a customer? (V1 Ch 5)
- **Cue:** "We ship lamps to a shop on 10 May. It has been our customer for years, and we bought
  it on 1 May. A colleague types the shipment CUSTOMER_SHIPMENT, since the shop has a CUSTOMER
  role. Right or wrong? And if we had bought it on 1 June?"
- **Test:** Does this party hold the INTERNAL_ORGANIZATION role on the ship date? Yes or no, at
  each end.
- **Answer:**
  - Bought on 1 May: wrong. Our end is ours, and so is the shop on 10 May: TRANSFER.
  - Bought on 1 June: right. Our end is ours, the shop isn't yet: ours to theirs,
    CUSTOMER_SHIPMENT.
- **Sides:** The type's two flags ask one question per end: is it ours? "Not ours" is the
  missing INTERNAL_ORGANIZATION role, never the presence of another one. A party can be a
  customer and ours at once, so a CUSTOMER or SUPPLIER role settles nothing.
- **Mnemonic:** Don't ask what they are to us; ask if they are us.
- **Trap:** the check made to look for a CUSTOMER or SUPPLIER role (rounds 2026-12-28 Q4 and
  2026-12-29 Q3); only the other end judged, and our own left out; a shop's warehouse typed
  TRANSFER (round 2026-12-28 Q7).

---

## Deck: patterns

The cross-chapter patterns, one line each. The full list lives in the design reference doc's
Core patterns table; add a card here when a pattern gets its first row there. Same drill,
shorter: say the pattern, then give **two examples from different chapters** and **when not
to use it**.

- **P1 · Roles, not subtypes.** Cue: "The same thing plays several parts over time."
- **P2 · Attribute-less subtypes become type rows.** Cue: "A subtype with nothing of its own."
- **P3 · The link owns the fact.** Cue: "A fact that's true of the pair, not of either side."
- **P4 · Effectivity dates, bitemporal when corrections matter: valid time (when it held in the business) and recorded time (when the database believed it).** Cue: "It was true then, it isn't now."
- **P5 · Self-referencing link (from / to, rollup).** Cue: "A thing related to another of its own kind."
- **P6 · Rules as rows.** Cue: "Which combinations are allowed, without a code change."
- **P7 · Exclusive arc.** Cue: "Here or there, never both, never neither."
- **P8 · Catalogue vs physical instance.** Cue: "One description, many things you can count on the shelf."

---

## Log

| Date | Card | Grade | Box | Note |
|---|---|---|---|---|
| | | | | |
