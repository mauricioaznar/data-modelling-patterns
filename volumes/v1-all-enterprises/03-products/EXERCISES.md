# Vol 1, Chapter 3 — Exercises

Figures 3.1–3.6 are built (the rest of Ch 3 isn't shared yet). Answers and the gaps log go in
`EXERCISES-log.md` (or the chapter's SQL files) and get reviewed; no answers are provided up
front. Process: `docs/practice.md`.

**Flow, per submodel (about 3 hours each):** exam (about 6 questions, one at a time, climbing
Bloom's levels) → reinforce each gap with a fresh question → practice scenario → doc entry.
Section 0 is the exam pool. Sections 1–7 are a menu of formats for reinforcing, not a list to
complete. A submodel is done when every row scores 3+ and its scenario holds up.

**Submodels**
1. **Product definition, categories and identification** (Figs 3.1–3.3). ~3 h
2. **Product features** (Fig 3.4). ~3 h
3. **Suppliers and inventory** (Figs 3.5–3.6). ~3 h
4. *(to come: the rest of Ch 3, e.g. pricing, costs, associations.)*

## Progress

### Comprehension (0–4 scale)
0 untested · 1 recognises · 2 explains with help · 3 explains unprompted · 4 applies cold.
Below 3 = gap: reinforce in a loop until the evidence reaches 3, the neighbourhood question
(which entities it connects to, and what each connection means) is answered, and we agree
it's understood.

#### 1. Product definition, categories and identification

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| PRODUCT (what we offer) + good/service | 3.1 | product | 4 | good/service | 2026-12-07b round Q7, short (Cerrajería Llave, maintenance): padlock a good, machine not a product flatly, brass finish a feature ✓ cold; the call-out a service after the word was explained (my wording), its why "billed" thin ~; (b) "we don't sell it" ✓, with "build, count" as extra tests ~ (holds 4). |
| Category classification (dated, primary) | 3.2 | product_category_type, product_category, product_category_classification | 4 | — | 2026-12-10 round b Q4, short (Papelería Sur, Nomad backpack): both rows, primary and the exclusive thru ✓ cold; a flag on the product can't say main in what ✓ cold: 3 → 4. 2026-12-08b round Q4, short (Menaje Kaito): two rows, primary on the link ✓ cold; thru 6 Jan as given ✗ (2027-01-07); (b) many categories ✓, then a detour ~. |
| Category rollup (network, not tree) | 3.2 | product_category_rollup, product_category_ancestor (view) | 4 | — | 2026-12-09 round Q7, short, maintenance (Jardinería Olmo, Tijera Pro 20): four rollup rows with two parents, classified on pruning shears only, primary ✓ cold; (b) a parent row double counts ✓, "a leaf" ~: holds 4. |
| Market interest | 3.2 | market_interest (→ Ch 2 party_type) | 3 | retest: the as-of filter on party_classification (the rows current on the mailing date) | 2026-12-12 round Q5, short (Viveros Acebo): the row with thru +1 ✓; market_interest → party_type → party_classification → party, the view for the names ✓ cold (12-10b slip fixed); the classification rows not filtered to the mailing date ✗: stays 3. 2026-12-10 round b Q5, short (Equipos Duna): the row, type to category with both dates ✓ cold; the sale leaves it alone, two separate facts ✓ cold; from the row to the names only "by the party type", party_classification not named ✗: stays 3. |
| Identification codes as rows | 3.3 | identification_type, good_identification | 4 | — | 2026-12-11 round Q4, short (Droguería Nube): the EAN row names its product ✓, the 13 as a pattern on the type, checked by a data-quality query, a pattern per type ✓ cold (both missed on 12-09b); the SKU row skipped ~ (two rows done cold on 12-09b): 3 → 4. 2026-12-09b round Q4, short (Ferretería Cobre): two typed rows ✓ cold, the table called barcode and no product on the rows ✗; (b) a data-quality query checks it ✓, but where the 13 lives not said ✗, and "no constraint can do it" wrong (a check can). |

#### 2. Product features

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| Feature + applicability | 3.4 | product_feature_type, product_feature_category, product_feature, product_feature_applicability_type, product_feature_applicability | 4 | — | 2026-12-03 round Q6, short (Patinetes Volt, Volt 3, maintenance): motor REQUIRED, bell STANDARD, phone holder OPTIONAL, black and white SELECTABLE, all from 2027-01-01 ✓ cold; (b) the OPTIONAL row closed thru 2028-01-01 and a STANDARD row from it ✓; why not edit: 2027's orders were made on it being optional, and the history itself is a fact ✓ (holds 4). |
| Feature interaction (rule as data) | 3.4 | product_feature_interaction_type, product_feature_interaction | 4 | neighbourhood | 2026-12-07 round Q6, short (Bicis Ribera, E2, maintenance): both DEPENDENCY rows the right way round, the battery and seat one row either way, the dynamo rule with no product = every product ✓ cold; (b) rules as rows, no programmer, like identification codes ✓; "the rules carry effectivity dates" ✗ (the table has none); INCOMPATIBILITY written "clashing" a third time, held at 4 because card 6 taught the synonym (the user's call; the card now uses the type names, which count from here). |
| Unit of measure + conversion | 3.4 | unit_of_measure, unit_of_measure_conversion, product.uom_id | 4 | — | 2026-12-11 round Q5, short (Especias Zafra): JAR and BAG on the products, 50 g and 1 kg as dimension features applied to each ✓ cold (all missed on 12-10); units sold × what is inside, grams converted by the one conversion ✓ cold; the 5 kg total left unadded ~ (slip): 2 → 4. 2026-12-10 round Q4, short (Semillas Vega, cold): only the kilo conversion kept ✓, a sachet unit per product seen as the cost ✓; the replacement two new sachets of 100 seeds, facts that are not true, still a unit per pack ✗, no dimension feature ✗; (b) the 2,300 not attempted ✗: 3 → 2. |

#### 3. Suppliers and inventory

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| Manufacturer vs supplier (supplier product) | 3.5 | product.manufacturer_party_id, supplier_product, preference_type, rating_type | 4 | — | 2026-12-09b round Q2, short (Hornos Lume, the maker also a supplier): two supplier rows with preference and lead time ✓, manufacturer on the product ✓, only the supplier row ended and the maker stays ✓, all cold: 3 → 4. 10-26 Nevada (Altura makes the Pico; Nieve preferred, 5 days; Montaña backup, 10): manufacturer on the product and two supplier rows with preference and lead time ✓ cold; rating called 'quality type'. |
| Reorder guideline (scoped rule) | 3.5 | reorder_guideline | 4 | — | 2026-11-18 round Q7, short, maintenance (Farmacias Olmo, SPF 50): the chain-wide row untouched, level 30, 100, from 1 Jan 2026; the Cádiz Playa facility row, 80, 200, from 1 Jun 2027 ✓ cold; Cádiz at 60 reorders 200 from its facility row, most specific wins, Sevilla at 35 over 30 doesn't, from the chain-wide row ✓ cold; "limit" for the reorder level ~: stays 4. |
| Inventory item (good vs physical stock, subtypes, status) | 3.6 | inventory_item, inventory_item_status_type | 4 | watch: say which row is updated and which is new | 2026-12-08 round Q2, short (Vivero Lirio, 15 of 60 compost bags to Huesca, 4 torn): Zaragoza 41 GOOD, Huesca 15 GOOD, Zaragoza 4 damaged, all NON_SERIALIZED, no dates, the arc (facility, no container) ✓ cold (the 12-07b move fixed); written as before and after, the update in place implied, not said ~; (b) one status column, a row describes one set alike, so two statuses mean two rows ✓ ("can describe" for "can't", a slip): 3 → 4. |
| Where stock is (facility XOR container) + lot | 3.6 | container, container_type, lot | 4 | retest: the arc in the rows (12-02: the shop-floor row given P7 and the store), the lot on every item from it, the kind and status | 2026-12-03 round Q5, short (Quesos Valle, lot Q-31): the lot ✓; 80 in container C4 with no facility, 40 at the shop with no container, lot Q-31 on both ✓ (12-02's copy slips gone), cold; (b) only C4's facility link changes, the stock follows its crate, both links could disagree ✓. The kind (NON_SERIALIZED) and status (GOOD) left off again ~; the counter as a room facility in the shop, fine. 3 → 4. |
| Variance (count adjustments) | 3.6 | inventory_item_variance, reason | 3 | retest: update the stock row to the count when the variance is written; before = qoh − variance | 2026-12-11 round Q6, short (Tornillos Duero): −3 broken and +2 typing, no row for the hinges ✓ cold (the 12-10b miss fixed); the stock rows left at 60 and 30, read as the before ✗ (the October convention, not ours; right on 12-10b); the locks' variance on the hinges row (slip): 2 → 3. 2026-12-10 round b Q6, short (Mercería Arco): one variance per stock row with 36 and 25, the counts ✗ (−4, blue only), both "stolen" ✗; the stock row updated to the count, and read alone afterwards ✓ cold. The October "variance = the count" slip back: 3 → 2. |

#### 4. Pricing and costing

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| Price built from components (no price on product) | 3.7 | price_component, price_component_type | 4 | — | 2026-11-17 round 11-16 Q5, short (Relojes Faro, order 820): base and dated discount ✓, 180 and 200 ✓, order_item.unit_price 180 in January ✓ cold; the snapshot also justified by the rule "still applying" ~ (stored, not re-read): 3 → 4. |
| Base prices compete, most specific wins | 3.7 | price_component (BASE_PRICE) | 4 | neighbourhood | 2026-12-07 round Q7, short (Patines Sur, Rueda 80, maintenance): Bahía 100, Lucía 110, Norte 105 ✓ cold; (b) the most specific base wins, only one picked ✓ (holds 4); why not a sum (each base a full price for its context) unsaid ~. |
| Conditions ("based on"), empty = any, activation | 3.7 | geographic_boundary, party_type, product_category, quantity_break, order_value, sale_type | 4 | — | 2026-12-10 round Q7, short, maintenance (Cafés Brezo): base 20, restaurants 18 by party type, the discount on Asturias and the quantity break together, thru 2028-01-01 exclusive ✓ cold; 17 and 20 with the rows that apply ✓ cold; the why unsaid ~: holds 4. |
| Feature prices add on top of the base | 3.7 | price_component.product_feature_id | 4 | — | 2026-12-09 round Q3, short (Ópticas Lince, Aura and its coating): four base rows, the student party type ✓ cold; 160 and 130 computed, most specific wins within each, then added ✓ cold (the 12-08 miss fixed): 3 → 4. |
| Charge kind (one-time, recurring, utilization) | 3.7 | price_component.charge_kind, per_uom_id, quantity | 4 | — | 2026-12-09b round Q6, short (Fibra Norte): three base rows, one-time, recurring per month and utilization per GB, all kinds and units ✓ cold (the 1 GB quantity not written); only the recurring one charges an unused month, read from its kind ✓: 3 → 4. |
| Estimated cost (product or feature arc) | 3.8 | estimated_product_cost, cost_component_type | 4 | watch: the from date on every row (left off 11-21, blank 11-07); "cost", not "price" | 2026-11-21 round Q7, short (Velas Luna, maintenance): four rows, the candle's on the product and the box's on the feature, typed MATERIALS and LABOR, no name column, Velas Luna Sur as the organization scope, not the workshop ✓ cold (11-08's facility slip fixed); 1.20 the most specific and the feature added ✓; slips: the sum given as 3 for 4.00, no from dates, "price" for cost (stays 4). |

#### 5. Product associations and parts

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| Product-to-product link (recursive, from/to, dated) | 3.9b | product_association | 4 | — | 2026-12-07b round Q1, short (Pinturas Alba, cold): OBSOLESCENCE Mate 15 L → Mate Plus 15 L, SUBSTITUTE Mate Plus 15 L → 7.5 L quantity 2, one INCOMPATIBILITY row, the from date on all three ✓ (the October date miss fixed): 3 → 4. |
| One typed table vs one entity per kind | 3.9a, 3.9b | product_association_type | 3 | retest: say what from / to means per type (obsolescence old → new, incompatibility no direction) as the reading cost of one table | 2026-12-11 round Q7(b), short (Barcos Nerea, gas → solar lamp): what the row says as OBSOLESCENCE and as INCOMPATIBILITY not answered ✗; the type-only columns null for the other types ✓ cold, a separate table for those types ~ (vague): stays 3. 2026-11-10 round Q3, short, live (Ferretería Pino): rows right (own type names, from date flagged as required) ✓; ours' costs: nullable type-only columns vs NOT NULL per kind ✓ cold, generic from/to names ~ (naming, not meaning per type): 2 → 3. |
| Type-only attributes on the link | 3.9b | product_association.quantity_used, quantity | 3 | retest: the substitute's quantity is how many replace one (two 10 m chains = 2) | 2026-12-11 round Q7(a), short (Barcos Nerea): COMPONENT with quantity_used 4 and SUBSTITUTE in its own quantity column, both from the right end ✓ cold; the substitute's quantity 1 for two chains ✗: stays 3. 10-24 Greenleaf compost: 2 on `quantity`, not `quantity_used`, unprompted (third in a row). |
| Direction per type (substitute one way, incompatibility both) | 3.9b | product_association | 4 | — | 2026-12-07b round Q1(b), short (Pinturas Alba, cold): reversed, a 500 ml request would get two 1 L (2 L) ✓, incompatibility symmetric so one row ✓; the why given through the quantity only, the one-way business rule not named apart ~: 3 → 4. |
| A kit is priced as its own product (the link carries no price) | 3.9b × 3.7 | price_component, product_association | 4 | — | 2026-12-10 round b Q7, short (Jabones Lino): soap, brush and the box each with its own base row, the soap's 6 closed thru 1 Sep and 7 opened, the box untouched ✓ cold; why: the box is its own product, the ingredients priced apart ✓ cold (the 12-08b miss gone); "jan26" for jan27, a slip: 3 → 4. |
| Components explode level by level (BOM, good_kind) | 3.10a | product_association (COMPONENT), good.good_kind | 4 | — | 2026-12-10 round Q5, short (Luces Nube): five COMPONENT rows, whole → part, quantities, build or package on each ✓; the part's kind decides (raw, subassembly or finished, by whether it's sold on its own), the bought-in bulb a package line ✓ (the 10-30 slip gone); 60 tubes multiplied down the levels ✓ (the 10-19 slip gone), all cold; "or counted" as a test ~: 3 → 4. |

#### Cross-cutting (carried over from Ch 2, tested inside the submodels)

| Concept | Fig | Tables | Level | Next | Evidence |
|---|---|---|---|---|---|
| Subtype vs type row | all | every `*_type` here (product_kind, product_feature_type…) | 2 (Ch 2) | in scenarios |  |
| Type / fact / rule layers | 3.2, 3.4 | market_interest, product_feature_interaction, identification_type.value_pattern | 3 (Ch 2) | in scenarios |  |
| Effectivity (as-of, exclusive thru) | all | every from/thru; product discontinuation dates | 3 (Ch 2) | in scenarios |  |

### Open threads
- Figs 3.2–3.4 checked against the book 2026-10-11: GOOD IDENTIFICATION links to GOOD (new
  `good` table, services carry no codes), and the unit of measure hangs off DIMENSION only.

## 0. To ponder (collected while reading)
Questions and ideas raised while the chapter was being built, tagged with their figure.
At most 5 per submodel. Answer in a sentence or three under each item.

### Submodel 1: product definition, categories and identification
1. **[3.1]** Price, supplier and quantity on hand are *not* attributes of PRODUCT. For each
   one, say what else it varies by, and what breaks if it's a column on `product`.
2. **[3.2 vs Ch 2 Fig 2.3]** PRODUCT CATEGORY CLASSIFICATION and PARTY CLASSIFICATION have the
   same shape. Describe the shape in one sentence, and name one more place in a business where
   you'd expect to find it.
3. **[3.2]** What goes wrong in a sales-by-category report without the primary flag? Should
   "primary" be one per product, or one per product per dimension (usage, industry, materials)?
4. **[3.2]** MARKET INTEREST links party types to product categories. Which layer (type, fact
   or rule; your Ch 2 item 54) does it belong to, and how do you get from it to a list of
   real customers to call?
5. **[3.3]** Two rules: "a product has one value per code type" and "a code identifies only
   one product". Which one is the book's identifier, which one does a cashier's scanner depend
   on, and why are both data-quality queries here rather than constraints?

### Submodel 2: product features
6. **[3.4]** Why does required / standard / optional / selectable sit on PRODUCT FEATURE
   APPLICABILITY and not on PRODUCT FEATURE?
7. **[3.4]** A pen in blue and black: one product with two selectable features, or two
   products? When is each answer right?
8. **[3.4]** PRODUCT FEATURE INTERACTION is a rule stored as data. What actually enforces it,
   and what do you gain and lose compared with a rule in code or a check constraint?
9. **[3.4]** "1 box = 10 each." Where does UNIT OF MEASURE CONVERSION break down, and how
   would you change the model to fix it?
9a. **[3.4]** (the user's question) A duplex unit built into one copier and sold as an add-on
    for another: when is it a feature, when a product of its own, and when both?

### Submodel 3: suppliers and inventory
10. **[3.5]** Johnson Paper Mills makes the paper *and* sells it to us. Which two places in the
    model record that, and why isn't one enough?
11. **[3.5]** SUPPLIER PRODUCT links to PRODUCT but REORDER GUIDELINE links to GOOD. Why the
    difference?
12. **[3.5]** A reorder guideline for paper at the Chatham warehouse and another for paper
    across Illinois are both current, and Chatham is in Illinois. Which one applies, and does the
    model say?
    *Answered 2026-10-14 (log: Submodel 3, helmets overlap).*
13. **[3.6]** Why is `quantity_on_hand` on NON SERIALIZED INVENTORY ITEM and not on PRODUCT
    (or GOOD)? What can't you answer if it lives on the product?
14. **[3.6]** A count finds 3 reams missing. Record it two ways: update `quantity_on_hand`, or
    add a variance. What does each lose?
    *Answered 2026-10-14 (log: Submodel 3, Valencia phone shop).*

### Submodel 4: pricing and costing
15. **[3.7]** The model never stores "the price of bond paper". What does a (product, price)
    table fail to say, and what do you pay for the component model in exchange?
16. **[3.7]** Two base prices apply to one order line (list 42.00, Midwest 40.00). What does
    the model say about which one wins, and who decides? Compare ponder 12.
17. **[3.7]** The "based on" links point at party types, categories and regions, never at one
    customer. How would you give ACME alone a special price without changing the model?
18. **[3.8]** ESTIMATED PRODUCT COST has subtypes (materials, labour, other) *and* a COST
    COMPONENT TYPE. What does each one give you that the other doesn't?
19. **[3.8 vs 3.7]** Cost has an arc (a product *or* a feature); price doesn't. Why does that
    difference make sense?

### Submodel 5: product associations and parts
20. **[3.9a vs 3.9b]** Five association entities, or one with a type? What does each make easy,
    and what does the generic one lose?
21. **[3.9b]** (once you've read that passage, no rush) PRODUCT COMPONENT becomes MARKETING
    PACKAGE in 3.9b. Why the new name, in the figure just before products and parts?
22. **[3.9b]** Substitution needs a row each way; incompatibility doesn't. Why?
23. **[3.10a vs 3.10b]** Our resin and toner powder now show "on sale" in the 3.1 catalogue
    query. What is 3.10a getting wrong there, how does 3.10b's PART fix it, and what does PART
    cost you?
24. **[3.9b × 3.7]** The starter kit has price components, and so do the products inside it.
    Should the kit's price be its own or derived from its parts? What goes wrong if you store
    both and expect them to match?

## 1. Redraw from memory
Without the book, NOTES or schema, write out one submodel in the transcription notation
(entities, key attributes, relationships and cardinality). Then diff it against `NOTES.md`
and list what you missed or got wrong.
- a. Submodel 1: PRODUCT, its categories (classification, rollup, market interest) and codes.
- b. Submodel 2: features, applicability, interactions and units of measure.

## 2. Explain why
Short answers, 2–3 sentences each.
1. **[3.2]** Why is PRODUCT CATEGORY ROLLUP a separate table rather than a `parent_id` column
   on PRODUCT CATEGORY?
2. **[3.3]** Why has GOOD IDENTIFICATION no from/thru dates, and when would you add them?
3. **[3.4]** Why is DIMENSION the only feature subtype with an attribute?

## 3. Spot the flaw
A model with a deliberate mistake. Find it, say what data it would corrupt or fail to hold,
and fix it.

a. Submodel 1:
```
PRODUCT
  # product_id
  * name
  * category_id      -> PRODUCT CATEGORY
  o upc
  o isbn
  o sku
```

b. Submodel 2:
```
PRODUCT FEATURE
  # product_feature_id
  * description
  * applicability     (REQUIRED / STANDARD / OPTIONAL / SELECTABLE)
  -> PRODUCT          (many features belong to 1 product)
```

## 4. Extend it
A new business requirement the model doesn't cover yet. Change the model (and the SQL if
needed) to support it.
- a. **[3.2]** Marketing wants a "primary category for the web shop" *and* a different
  "primary category for sales reports" for the same product.
- b. **[3.4]** A copier option costs extra only when added after purchase (a field upgrade), and
  the duplex unit is only compatible with copiers made after 2021.

## 5. Write the queries
Add each one to `queries.sql` under a `-- name:` header.
1. **[3.2]** Every category's full path(s) to the top, e.g. "Office supplies > Paper > Business
   forms" (Business forms has two).
2. **[3.4]** Extend the configuration check: a product with SELECTABLE features needs exactly
   one chosen per feature type.

## 6. Break the model
Try to insert data that *should* be invalid. For each attempt, note whether it got through,
and if it did, whether it deserves a constraint, a data-quality query, or just a note.
1. A product classified in a category that ends before it starts, or in the same category twice
   over overlapping periods.
2. A feature interaction where the two features are on different products than the context.
3. A unit conversion chain that contradicts itself (A→B, B→C, A→C).

## 7. Trade-offs
Two ways to model the same thing. Which would you choose, for which kind of system, and why?
- T-shirts in S/M/L × three colours: one PRODUCT with selectable features, or nine products
  (or a product + variant table)? Think about stock, price and barcodes.

## 8. Practice scenarios (one per submodel, the Create step)
Model from scratch, without the book, NOTES or schema. Give entities and a few sample rows,
then compare with the chapter.

**Submodel 1: a bookshop and café.** It sells books (ISBN and its own shelf code), board games
(UPC and the publisher's part number), coffee beans by the kilo, and a monthly book-club
subscription. The owner groups stock by genre (Fiction > Crime, Fiction > Fantasy), by age group
(Kids, Teens, Adults) and by occasion (Gifts). A crime novel for teens appears under several of
these. Last year "Graphic novels" moved from under Fiction to its own top-level group, and the
owner still wants last year's sales report by the old grouping. Schools tend to buy kids' books.

**Submodel 2: a bicycle shop.** A city bike comes in three frame sizes (pick one) and two
colours (pick one). Lights are standard, a basket and a child seat are optional, and the child
seat needs the rear rack. The basket can't go on the carbon handlebar upgrade. Frame size is
in centimetres, but US customers ask in inches. Tyres are sold singly, inner tubes in packs of 5.

**Submodel 3: a bike-parts distributor.** It buys brake pads from the manufacturer and from two
wholesalers, preferring the manufacturer, and rates each one. It also resells a repair service
that a local workshop performs. It keeps stock in two warehouses; in one, small parts sit in
labelled bins. E-bike batteries are tracked by serial number, brake pads by quantity, and
tyres by production batch because rubber ages. The big warehouse reorders pads at 200, the
small one at 20. Last month's count found 12 pads missing and one battery damaged.
