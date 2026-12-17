# Vol 1, Chapter 2 — Exercises log

History behind the tracker in `EXERCISES.md`: answers to section 0 items and the dated gaps
log. Append new entries; read only when a row's evidence is needed.

## Older tracker evidence (moved from EXERCISES.md, 2026-12-10)

Newest first under each concept; the tracker keeps only the latest entry.

- **Organization type**
  - 2026-12-12 round Q3, short (Cooperativa Lino): LEGAL as the type wrong, a legal one with no tax id fine, the club fine ✓ cold (the 12-10b misses fixed); (b) why the database took it: read the types as subtype tables, asked to be corrected ✗: stays 3. 2026-12-10 round b Q3, short (Red Alma): the LEGAL type missed ✗, a blank tax id called wrong ✗, why accepted not answered ✗.

- **Role vs classification**
  - 2026-12-07 round Q1, short (Imprenta Nube, Papelería Sol): the sort right ✓ cold (woman-owned and small classifications, supplier and distributor roles); the roles labelled "party type", the classification table's name ✗; no rows written, no dates ✗; (b) the test as "given relative to us" ~ (relative to another party, the relationship ends not named), a role carries rules (supplier, sales orders) that a classification would lose ✓: stays 3. Item 14: first answer right; "points to no one" in own words
- **PARTY ROLE + ROLE TYPE**
  - 2026-11-14 round Q1, short (Cafés Tueste, Granja Alta and Ana): our INTERNAL_ORGANIZATION role row ✓ (the 11-13 miss fixed), SUPPLIER and AGENT rows ✓; (b) the channel ends 2027-06-01, Ana's AGENT role stays open, two separate facts so the role outlives the deal ✓ cold: 3 → 4 (the FK point not asked). Ana's dates copied as 2026-03-01 for 2027-02-01 (slip).
  - 2026-11-13 round Q3, short (Academia Lumen, Clara Vidal): Clara's dated role rows beside the relationships ✓ cold (the 11-11 miss fixed), EMPLOYEE thru 2027-01-01 exclusive ✓; our school's INTERNAL_ORGANIZATION role not written ✗ (asked for); AGENT for SUPPLIER ✗ (logged on the relationship row); (b) "the relationship is what she is to us, the role the nature of what she does" ~, the FK point (from and to are role rows) and a role standing alone not named.
  - 2026-11-11 round Q1, short (Bodegas Cerro, Vinos Ruta): asked for role rows and relationship rows, wrote only the relationships; the AGENT role thru 2027-02-01 and the DISTRIBUTOR and CUSTOMER roles from it never written as rows ✗. Item 20 unprompted (one slip: roles set at party creation)
- **PARTY supertype**
  - 2026-12-09b round Q3, short (Escuela Compás, Noa student and teacher): the phone in two tables drifting ✓ cold; the second flaw was lost history, true but not from the split ~; (b) roles and relationships right, but no PARTY or PERSON row ✗ (question loosely worded); Item 1: "avoid duplication", needed a nudge to name the anomalies;
  - 10-09 Q8 (vet clinic, naive client/employee/supplier tables): fix right, first diagnosis vague ("unreliable"), then two concrete anomalies unprompted (new role = new table; two answers for Ruiz's phone)
- **PARTY RELATIONSHIP + TYPE**
  - 2026-12-09b round Q3, short (Escuela Compás): customer → us and employment us → employee ✓ cold, both directions unprompted (the contact not tested); dated 1-1-26 for 1-9-26 (slip).
  - 2026-12-09 round Q6, short (Editorial Brújula, Librerías Nogal, maintenance): distribution channel DISTRIBUTOR → us and the customer relationship beside it ✓ cold; the contact reversed, Nogal → Marta ✗; (b) retyping loses the old fact, close the row ✓, but a new row for a relationship (a) already had ✗ (shared: the question implied one): 4 → 3.
  - 2026-11-14 round Q1, short (Cafés Tueste): SUPPLIER_RELATIONSHIP Granja's SUPPLIER → us and DISTRIBUTION_CHANNEL Ana's AGENT → us ✓ cold, picked by who sells to whom (the 11-13 agent-for-supplier slip fixed): 3 → 4; the channel dated 2026-03-01 for 2027-02-01 (slip).
  - 2026-11-13 round Q3, short (Academia Lumen): EMPLOYMENT us → Clara, dated ✓; her freelance teaching, invoiced to us, as DISTRIBUTION_CHANNEL from AGENT ✗ (a SUPPLIER_RELATIONSHIP, SUPPLIER → us): 4 → 3.
  - 2026-11-11 round Q1, short (Bodegas Cerro, Vinos Ruta): the agent channel AGENT → us ended 2027-02-01 (exclusive) ✓, a new channel DISTRIBUTOR → us and a customer relationship CUSTOMER → us from it ✓ cold (the 11-08 and 11-10 miss fixed); (b) overwriting loses the agent period and forces a false from date ✓: 3 → 4.
  - 2026-11-10 round Q1, short, live (Hostal Roca): Viajes Duna AGENT → us ✓ cold (fourth try), Carla CONTACT → Duna ✓ (the arrow fixed), dates ✓; (b) the channel ended and a customer relationship started ✓, but no DISTRIBUTOR role or new channel row ✗: 2 → 3.
  - 2026-11-08 round Q1, short (Librería Faro): Norte a "distributor" and a customer ✗ (an agent, third miss), the contact's far end right ✓ (fixed) but the arrow reversed ✗, dates and → us ✓; (b) contractor as "employment-like" ~, the person role and the lost channel not said: stays 2.
  - 2026-11-07 round Q4 (a) only (Viajes Brisa): employment, customer and the later supplier relationship ✓ cold with directions, dates ✓; Agencia Ola a "contractor" ✗ (agent, again), Pedro's contact aimed at us ✗ (→ Agencia Ola): 3 → 2. Item 20 strong; item 17 flipped direction, invented EMPLOYER;
  - 10-09 Q3 cold: direction right (Huellitas → Ruiz), but called EMPLOYMENT a role and the clinic's side EMPLOYER again (should be INTERNAL_ORGANIZATION); relationship type as type + rule in one row understood;
  - 10-23 travel agency: contact vs employment right, two directions reversed, the agent missed
- **Specific vs generic relationships**
  - 2026-11-03 round Q5 (Coworking Faro, Lucía's membership): generic for kinds that keep coming, a subtype table only for kinds with attributes of their own ✓; the plan and fee as a dated child of the membership, one row per change, the latest current, the relationship keeping how long she's a member ✓ (the 11-02 one-row subtype slip fixed, cold); chopping the relationship misstates how many memberships ✓: 3 → 4.
  - 2026-11-02 round Q6 (Academia Brillo): repeated dates and FKs ✓, an FK per kind from every model that points at a relationship (the communication event) ✓ unprompted; the generic table misnamed "relationship type"; the yearly fee dated on the one-row subtype, not a dated child ✗ (4 → 3).
  - 10-27 Colmena: generic for kinds that keep coming, the view over the relationship through its roles, the fee as a dated child, all cold (3 → 4).
  - 10-26 Clínica Sol: the view ✓ cold, salary on a subtype sharing the key ✓ with the why, the view's source not given, the salary history missed (one column, one value: Ch 9's pay history).
  - 10-25 Q5: two costs cold (the FK per end → a check query ✓; readable columns → "documentation" ~, a view per kind is the fix). Item 26: misread as one wide table; salary subtype after questions;
  - 10-09 Q9 not answered: user asked to study the pattern instead (shared-key subtype of party_relationship, salary needs a dated child);
  - 10-23 travel agency: general structure with the why cold, costs of generic not weighed
- **Person details (name, marital status, physical characteristic, citizenship/passport)**
  - 2026-12-13 round Q1, short (Lavandería Brote, Ahmed): two citizenships, Morocco thru 2027-03-01 ✓, passports with printed dates ✓, cold; the passport rows with no citizenship ✗; (b) read as the citizenship table dropped (wording shared), "a passport can't live without its citizenship" ✓, the country in two places and a passport from a non-citizen country not said ~: stays 3. 2026-12-11 round Q2 (Moda Cierzo): all rows ✓, the why read as a country on the person ~: stays 3.
  - 2026-12-09 round Q1, short (Clínica Rivera): name and status rows dated, old closed thru 2027-01-15 ✓ cold (the 12-08b overwrite fixed); one combined personal-details table ~, Claire typed surname ~; (b) passports on the person with a country attribute ✗ again, no citizenship rows, the why about nulls ✗: 1 → 2.
  - 2026-12-08b round Q1, short (Academia Norte, first test): surname and marital status overwritten as values on the person ✗; passport its own row with issue/expiry ✓ but on the person ✗; (b) answered why a row, not why the citizenship ✗
- **Non-solicitation on the link**
  - Earlier: right table in warm-up; reasons came via the switchboard scenario;
  - 10-09 Q4 (Ana's mobile): opted out by ending a PROMOTIONAL purpose instead of the flag, and gave a purpose she never asked for
- **Purpose (dated, within link)**
  - 2026-11-04 round Q6 (Gestoría Prado): a purpose on each party's own link, Elena's ended with her link on the move, cold ✓.
  - 10-28 Lumen: SALES on Lumen's link, WORK on Carmen's, both dated, cold ✓.
  - 10-27 Bodega Sierra: purpose rows for invoices and deliveries ✓, which link not said.
  - 10-07: many purposes per link → own table; own dates because a purpose can end before its link but never outlive it (unprompted)
- **Move vs typo; shared mechanism**
  - 2026-11-04 round Q6 (Gestoría Prado, maintenance): one shared Calle Mayor row, a link and a purpose per party; Elena's move as thru on her link and purpose plus a new mechanism, link and purpose, the company untouched; the shared row's edit moves the company; the typo fixed in place, the same fact, cold ✓: stays 4.
  - 10-28 Lumen: one shared address, a link per party, the typo fixed in place with its why (a wrongly stored fact, never true; the dates were right) cold ✓.
  - 10-27 Bodega Sierra: the shared move cold (one row, old links ended, new from 1 Mar) ✓; the typo fixed in place ✓, the why not given ✗.
  - 10-07: Contoso/Fabrikam unprompted; in-place update "returns a false time frame" and loses the old number
- **CONTACT MECHANISM + subtypes**
  - 10-09 Q4: contact_mechanism of kind PHONE with the value in the subtype row, unprompted.
  - Earlier: Fax as subtype; telecom number needed the "tele…" hint;
  - 10-07: pager inserts (kind → subtype table holds the value, PCM links the party) after three angles
- **Facility vs postal address**
  - 2026-12-03b round Q6, short (Logística Cumbre): nesting by containment and the facility contact links ✓ cold; the owner and lessee rows without their facility or the lease's dates ✗; the why half-made.
  - Earlier: needed the definition; "legal boundary", "nesting by size"
- **Geographic boundary**
  - 2026-12-03b round Q7, short (Seguros Brisa, cold): typed boundaries, 28230 in two towns, the towns in both the state and the territory, the recursive walk ✓; the address linked to the code only, the why of the direct town link not given ✗
- **Communication event + roles**
  - 2026-12-02 round Q4, short (Clínica Lirio, cold): start, end, medium PHONE as a column ✓, Eva CALLER and Jorge CALLEE ✓ (the 11-22 medium-as-role fixed), purpose a typed row (reminder) ✓; no status ✗; (b) medium EMAIL and SENDER, RECIPIENT ✓, a new event row with its own date and purpose row unsaid ~ (stays 3).
  - 2026-11-22 round Q5, short (Agencia Viento, cold): start, end, medium in person ✓ and status completed ✓ (both fixed); purpose "planning" ~ (a label, not a named type); roles typed "in person meeting" ✗ (unasked); (b) the medium ✓, the purpose and roles unsaid (stays 3).
  - 2026-11-21 round Q6, short (Seguros Delta, maintenance): start and end, the relationship as context, Nuria CALLER and Pedro CALLEE (people) ✓ cold; (b) many participants and the roles per medium ✓; the medium left off the event ✗, no status, the purpose as free text, not SALES_FOLLOW_UP ~ (4 → 3).
  - 2026-11-08 round Q7, short (Gestoría Llano, maintenance): medium, Teresa CALLER and Raúl CALLEE, a purpose row cold, (b) who spoke lost and the bakery reached through the contact ✓ (holds 4); the status and the purpose type not given.
  - 2026-10-30 round Q6 (Clínica Sol, Medisur): call and e-mail roles, purposes, media and persons-not-orgs cold (4 kept); the relationship context only as optional, the e-mail left off the case.
  - 10-25 FitZone: caller/callee and sender/recipient ✓ cold.
  - 10-21: event role tied to a party role, self-caught (2), then 4 cold in a later session (Q12).
  - 10-09 Q1 cold (vet call): caller/callee/attendee right; put a per-event row in valid_contact_mechanism_role, then fixed (Q2 right). Q7: role types right again (missed in Q6).
  - Earlier 10-09 cold: all participants given one role type (read event role type as "type of event"); fixed after explanation, Tom/Maria/Lucy meeting right.
  - Earlier: Item 51 with hints;
  - 10-08 dental call: role + purpose rows right after the role pattern was explained; first put participants in party relationship;
  - 10-08 Q4 (VIDEO): reuse-a-kind reasoning and valid-role inserts right, but kind name and event → type (not mechanism) needed showing;
  - 10-08 own-words definition: what/who/how/why with role, role type, purpose, medium and the role rule (said "party role types" for the rule; context and status left out)
- **Case and work effort**
  - 2026-12-02 round Q5, short (Seguros Olmo, cold): the case by a column on the event, one case at most ✓ (the 11-22 junction fixed), efforts through the junction ✓; described as rules, no rows for the two events and three links ~; the case status answered with the event's ✗; (b) one case per event ✓, the efforts shared across events only (the call booking two jobs unsaid) ~ (stays 3).
  - 2026-11-22 round Q6, short (Telecom Ría, maintenance): the case, OWNER Marta and Bar Puerto the interested party ✓, the effort linked to the call through communication_event_work_effort ✓ cold; events joined to the case by a junction ✗, no case status ~; (b) the junction justified by many efforts per event only ~ (4 → 3).
  - 2026-11-08 round Q7 (Gestoría Llano): a case and its roles unprompted (owner, interested party); the event linked through "its own table" for the FK.
  - 2026-11-04 round Q3 (Informática Pinar and Hostal Mirlo: router replacement booked on a call, reported by e-mail; a terrace extender asked on a later call, installed 12 Nov): three events with medium, roles and purpose on the case ✓; one effort per job, the e-mail pointing at the router effort, the install folded into the extender effort (two efforts, not four) ✓ after a wording clash ("a work effort row is created", read literally first; Claude had read the router twin generously, 50/50); case roles both "interest party" (OWNER, CUSTOMER) ~; two cases defended, convenience overruled ✓; the link first put as an FK on work_effort ✗ (after grading): 3 → 4.
  - 2026-11-03 round Q7 (Taller Ruedas, maintenance): three events with medium, roles and purpose, each on the case ✓; Marta CUSTOMER on the case ✓; the job hung on the 5 Nov e-mail ✓; the case ends with a status, no thru ✓; but a second work effort hung on the 12 Nov confirmation call ✗ (the same replacement twice): 4 → 3.
  - 10-27 round Q2 (Óptica Clara, Marta's loose frame): the 5 Nov e-mail onto the open case, the screw as a work effort off that e-mail, the end as CLOSED status, all cold (3 → 4).
  - 10-26 Hostal Lumbre (Marta, noise, reopened): the end as status cold ✓, reopen the same case ✓, a dated status history invented cold (Ch 4's ORDER STATUS) ✓; the 12 Mar e-mail not put on the case.
  - 10-25 FitZone (Iker's double charge): one case over three events, work efforts on the 5 Mar e-mail ✓ cold, Lola as owner and Iker as customer ✓; Sara (one call) made a case participant ~; how the case ends not given.
  - 10-21 Acme pens: case 3, a work effort off the last call with the case as bait ✓ cold (4 for that part).
  - 10-12 Lucía leak: work efforts on events, not the case (fixed); missed a work effort and Omar as OWNER again; medium mistaken for trigger, then right.
  - 10-09 Q5–Q7 (vet clinic, medication issue): grouping and case roles (stakeholders differ from event participants) right; said a case "allows follow-ups" (that's work effort, from events); Q6 left out the work efforts Ruiz decided on, Q7 the check-up exam; case end as status right in Q7 (Q6 still said thru date).
  - Earlier 10-09: case 0 → 1 (claim scenario)
- **Type / fact / rule layers**
  - Earlier: Spotted unprompted, but "type enforces a rule" needed correcting;
  - 10-08: said rule rows "enforce at creation time" (they only feed a DQ query)
- **Subtype vs type row**
  - 10-08 cold, new domain (payment methods): sorted all nine names into three shapes, test "a grouping of types that share the same shape" (first wording still called the kinds "types")
- **Effectivity (as-of, exclusive thru)**
  - 2026-12-09b round Q7 (Viveros Prado, last day 31 Dec): thru stored as 31 Dec ✗, an hour after Q2 had it right;
  - 2026-12-09b round Q2 (Hornos Lume, last day 30 Nov): thru 1 Dec ✓ cold, the row kept and closed;
  - 10-24 round Q2 (Paula's work mobile, last day 31 Aug): thru 1 Sep, cold, first time without the inclusive slip;
  - 10-12 Q1: split the link to date the opt-out (unprompted), but new from = old thru + 1 and the old purpose left open, fixed after one question each;
  - 10-07: Contoso rows right except inclusive thru (fixed after one guiding question); asked why exclusive;
  - 10-09 Q4: "thru = 2026-06-01 minus a day" again

## Section 0 answers

### Item 1
**Answered 2026-10-06 ✓** (with prompting) The same company gets stored once per role.
Updates then miss a copy (cheque sent to the old address), and nothing ties the copies
together, so "everything about Contoso" means matching by name. One PARTY with many
PARTY ROLE rows fixes both. Started at "avoids duplication"; needed a nudge to name the
consequences.

### Item 13
**Answered 2026-10-06 (partial)** Built a ladder: `customers` → `account` with
`is_client`/`is_supplier` flags → PARTY + PARTY ROLE. Saw that flags lose role dates
and need a new column per role. Didn't name what PARTY *costs* a tiny shop (more joins,
more complex forms, more to learn) without being asked twice.

### Item 14
**Answered 2026-10-06 ✓** A role takes part in relationships; a classification only
labels. Industry can't be a role because it "points to no one" (no *of/to whom*). A role
can do a classification's grouping job (count CUSTOMER roles), but a classification
can't say *whose* customer: only PARTY RELATIONSHIP (from/to roles, checked against
its type) can.

### Item 17
**Answered 2026-10-06 ✓** (with corrections) A role has one end and can't name the
counterparty; that lives in PARTY RELATIONSHIP. First draft flipped the direction and
invented an EMPLOYER role. Fixed: EMPLOYMENT goes from INTERNAL_ORGANIZATION to EMPLOYEE.
INTERNAL_ORGANIZATION marks "our" parties and is the shared anchor for every
relationship type.

### Item 20
**Answered 2026-10-06 ✓** Without roles, the type's rule has nothing to check against.
Putting the role on PARTY allows only one role per party. Dropping it means deriving
roles from relationships, so a role can't exist without a relationship and an ended
relationship leaves the role ambiguous. (In review, Claude claimed 2.10 links contact
mechanisms to PARTY ROLE. The user challenged it, and it was wrong: 2.10 has an optional
ROLE TYPE on the party link, which overlaps a lot with purpose.)

### Item 26
**Answered 2026-10-06 ✓** (after correction) First read 2.6a as single-table inheritance.
Corrected: the generic table has no per-kind columns, and a new kind is an *insert*.
Salary goes in an `employment` subtype table sharing the relationship's PK, so the
specific design is used only where a kind has attributes. Specific tables show the
business in the *schema*; generic ones move that meaning into the *data* (type rows).

### Item 27
**Discussed 2026-10-06:** The user assumed direction is always us → them. The seed shows
it isn't: CUSTOMER and SUPPLIER relationships point *to* INTERNAL_ORGANIZATION. A
working rule is to read the type as a sentence, subject → object ("Acme *employs* Ana",
"Contoso *buys from* Acme"). Still open: is that Silverston's rule, or just ours?

### Item 38
**Answered 2026-10-06 ✓** (with multiple-choice scaffolding) Move: insert a new mechanism
and a new link, and end the old link, to keep history. Typo: update the mechanism in
place, leaving the link untouched. A move changes a *fact about the party* (the link);
a typo fixes a *fact about the place* (the mechanism). Needed help turning the principle
into concrete row changes.

### Item 43
**Answered 2026-10-06 ✓** On the mechanism: one opt-out on a shared number (Northwind
switchboard) blocks everyone linked to it. On the party: Ana opting out of one channel
blocks all her channels. Only the party-mechanism link gets both cases right.

### Item 44
**Answered 2026-10-06 ✓** "A subtype earns its own table once it has attributes the
generic entity doesn't share." TELECOMMUNICATIONS NUMBER has country/area code, while FAX
has nothing of its own, so it's a type row. Closes the warm-up "fax is a subtype" gap.
(Review addition: its own *relationships* can also earn a subtype a table.)

### Item 46
**Answered 2026-10-06 ✓** A link can have several purposes, and each one can end sooner
than the link but never outlive it, so purposes need their own rows and dates. With a
single column, a second purpose means a duplicate link. At first thought the mechanism
itself had dates; corrected: only the link and the purposes do.

### Item 49
**Answered 2026-10-06 ✓** (after scaffolding) Facilities are physical spaces that nest,
have a size and have parties playing roles in them. Addresses are official "where to
deliver" locations. First attempts gave party↔address queries, and read a corner
warehouse's two addresses as a legal-boundary question. Corrected: nesting is by
*containment*, not size.

### Item 51
**Answered 2026-10-06 ✓** (after a recap of 2.7) A cold call: no relationship exists yet
to hang it on. A meeting with more than two people: one relationship has only two ends.
2.12 makes the relationship optional context and adds COMMUNICATION EVENT ROLE for
any number of participants.

## Gaps log
Misunderstandings and reinforce attempts, oldest first.

- **2026-10-06, warm-up: subtype vs type row.** Listed "fax" as a CONTACT MECHANISM subtype.
  The subtypes are POSTAL ADDRESS, TELECOMMUNICATIONS NUMBER and ELECTRONIC ADDRESS. Fax, mobile
  and e-mail are CONTACT MECHANISM TYPE rows. Revisit with section 0 item 44 and section 2.3.
  *Item 44 (same day): stated the rule correctly. Still check it in section 2.3 and the capstone.*
- **2026-10-06, warm-up: effectivity convention.** Couldn't recall the as-of condition or the
  exclusive `thru_date` rule. Revisit in section 5 queries (every as-of query uses it).
  Worked through a concrete timeline: got `<=` / `>` right, but at first missed that a null
  `thru_date` makes `thru_date > d` null, which drops current rows. Check that the null case is
  handled in every as-of query the user writes.
- **2026-10-06, item 13: argues for the generic model without weighing its cost.** When asked
  "when *not* to use PARTY", the user argued for PARTY ("they'll undoubtedly need it"). Revisit
  in section 7 trade-offs: every answer should name what the generic design costs, not only
  what it buys.
- **2026-10-06, item 17: relationship ends.** Put the person at the "from" end of EMPLOYMENT
  and invented an EMPLOYER role. Revisit: relationship types fix both direction and the role
  type at each end, and "our side" is always INTERNAL_ORGANIZATION.
- **2026-10-06, item 26: generic ≠ single-table inheritance.** Read 2.6a's generic PARTY
  RELATIONSHIP as one wide table with a column group per relationship kind. In fact the
  subtypes have no columns and are *rows* in PARTY RELATIONSHIP TYPE, so a new kind is an
  insert, not a schema change. Revisit: "attribute-less subtype → type row" (same root as the
  subtype vs type row gap).
- **2026-10-07, reinforce: move vs typo (new setting).** Contoso's mistyped switchboard vs
  Fabrikam's new number. Unprompted: typo → update `contact_mechanism`; "party contact
  mechanism holds the lifecycle of a party's link to a mechanism"; new number → insert a
  mechanism and a link (thru null), and end the old link with last valid day + 1. Then: an
  in-place update gives March the new number (false time frame) and loses the old one. 1 → 3.
  **Not closed:** the neighbourhood question (what connects to `contact_mechanism`, directly or
  through `party_contact_mechanism`, and what each connection means) is parked for later.
- **2026-10-07, purpose (not a gap).** Said "a contact mechanism can have multiple purposes";
  on asking, meant `party_contact_mechanism` (shorthand). Unprompted: a party's link can have
  many purposes, so purpose needs its own table; a single purpose would be one column.
  Then, on dates: "a purpose cannot outlive the link; it can have a shorter lifespan", so
  SHIPPING ends with its own thru date. Purpose 2 → 3. Neighbourhood folded into the parked
  contact-mechanism one. Asked whether purpose type carries rules: it doesn't (plain list;
  only the "purpose within its link's period" query). The rule question stays on section 6
  exercise 4.
- **2026-10-07, reinforce: contact mechanism subtypes (WhatsApp, pager, X handle, GPS).**
  Applied the attribute rule unprompted: GPS gets a subtype table, the others become type rows.
  Missed two things: a type row's value still lives in an existing subtype table, and the third
  option ("not a contact mechanism at all", for GPS: what is a contact mechanism *for*?).
  Follow-up questions asked. Answers: (1) "each would have its own table": **the subtype vs
  type row gap reappeared**, contradicting the first answer. (2) "postal address is a kind of
  contact mechanism": true but didn't decide GPS. Re-explained with the seed (7 types, 3
  subtype tables; a subtype = a *shape* of value, a type = *what kind*), and asked again.
  Second try: (1) "contact mechanism type": still mixes up *naming the kind* with *storing the
  value* (the type table has only id + description). (2) "place": right (GPS → FACILITY, not a
  contact mechanism). Next angle: list the inserts to store Ben's pager number. Got there after
  seeing `contact_mechanism`'s columns (kind vs type): "for each kind a subtable holds the
  specific attributes; the telecom table holds the number"; PCM links Ben. Didn't remember
  where the number is stored. Asked how to query subtypes ("a union?"): a join on the shared
  PK; a union only to list every kind at once; a view hides it. CONTACT MECHANISM 1 → 2.
  Retest subtype vs type row cold next session.
- **2026-10-07, subtype vs type row: TELEX / SOCIAL_MEDIA_PROFILE.** After asking how
  `applies_to_kind` is built and how to know a kind has a subtype table (answer: every kind
  *is* a subtype table; types are what didn't need one). SOCIAL_MEDIA: new kind + CHECK value
  (table and query branch not named). TELEX: new type row, right, but `applies_to_kind`
  null "like FACE_TO_FACE": **confuses "no attributes of its own" with "no value"**. A
  type borrows an existing kind's shape (PAGER → TELECOMMUNICATIONS_NUMBER). Guiding question
  asked. Then: TELEX → telecommunications_number, right, but "I still don't get it". Own
  summary: mechanism = facts, type = "rules" (corrected: type = category; only
  `applies_to_kind` is a rule), DQ queries check after the fact; new kind = table + CHECK value
  + query branch (asked what the branch means: the union line that registers the table).
  Then, table by table: mechanism = "a way to reach a party that can be shared"; type =
  "categories, with a rule naming the domain (kind) they belong to, possibly none". Then the
  click: "the type points to a subtype the mechanism should enforce; creating a mechanism =
  pick a category, which fixes the subtype table". Subtype vs type row 1 → 2. Retest cold.
- **2026-10-08, subtype vs type row: cold retest (payment methods).** New domain, explorer
  closed. Mapped it onto CONTACT MECHANISM unprompted (facts / types / `applies_to` rule).
  First wording: "the payment method *types* that need a subtype table are card, wallet, bank
  account", so kinds were still called types (one guiding question: which column decides that
  a `card` table exists?). Then sorted all nine names correctly (Visa, Mastercard, Amex, debit,
  corporate → card; PayPal, Apple Pay → wallet; savings, checking → bank account) and gave the
  test in their own words: "a subtype is a grouping of types that share the same shape". 
  `visa_card` table: "duplicates the card logic". Right, but didn't name the cost (each new
  brand becomes a schema change). 2 → 3. Not closed: neighbourhood question and agreement.
  Follow-up, same day: Discover → `visa_card` "adds another kind" (schema change each brand)
  vs one type row. Neighbourhood: type → payment method ("each method is of one type, a type
  can be of many"); `applies_to_kind` → subtype tables "loosely, by text we must maintain, not
  a FK"; the DQ query catches "a mismatch between a payment method's kind and its type's
  applies_to_kind". Raised unprompted: changing or removing a used type rewrites history.
  Settled: retire or add a type, never edit its meaning; the FK blocks deleting a used type.
  User agreed. **Row closed at 3.**
- **2026-10-08, communication event (dental clinic video call: Ana, Tom, Rita; reschedule +
  billing).** Naive `call_log`: named both limits unprompted (one purpose, one receiver);
  damage: "they look like two separate events" (right). Tables: said the participants live in
  **party relationship** ("event → party relationship stores the recipients"), and invented a
  "communication event type (video call)". **Gap: confuses the event's context (one
  relationship, two ends) with its participants (COMMUNICATION EVENT ROLE rows).** Purposes not
  placed. Guiding questions asked.
  Asked how a role type relates to an event; explained COMMUNICATION EVENT ROLE as PARTY ROLE
  scoped to one event (event, party, role type), separate from the relationship (context).
  User noticed unprompted that participants aren't tied to the relationship's ends (right, and
  deliberate: Rita, interpreters, cold calls). Then: one event row; Ana ORGANIZER, Tom and Rita
  ATTENDEE (3 role rows); 2 purpose rows. Right. Called it a "phone call" (it was video);
  channel still open. 1 → 2.
- **2026-10-08, communication event: Q4 (VIDEO channel, valid roles).** Reasoning for VIDEO
  right unprompted: a Zoom/Teams call has a URL, so reuse the kind that holds a URL and add a
  VIDEO type row; a new subtype table only if no kind fits the shape. Two slips, both guesses:
  named the kind "website", then "link" (it's ELECTRONIC_ADDRESS; WEB_ADDRESS is a type row),
  and said the event points to `contact_mechanism` (it's `contact_mechanism_type`, "occurs
  via"). Shown the seed and the column. Then, own words: the type "establishes a medium
  without pointing to a specific fact that is impossible to know in some cases"
  (FACE_TO_FACE). Valid roles: the check flags the call's roles; insert (VIDEO, ORGANIZER) and
  (VIDEO, ATTENDEE). Right. Rule as rows: con right (every new medium needs its pairs or valid
  data gets flagged); pro said the rows "enforce pairings at creation time". **Same root as
  the type / fact / rule gap: the rule rows enforce nothing on insert; only the data-quality
  query catches a bad pair, after the fact.** Guiding question asked. Stays at 2: event → type
  needed showing. Too many stacked questions confused the user; ask one at a time.
  Restated the pro: "users are in control of their own ruling instead of a developer having
  to hardcode rules". Right (a rule change is an insert, no deploy). The insert-time question
  (does Rita's row fail without the pair?) is still unanswered.
  Answered "fail" (wrong: no FK reads the medium; the insert succeeds and only the DQ query
  flags it). Walked through the three FKs; user asked to stop questions and switch to
  explanation. Explained the submodel as a whole instead. Row stays at 2.
- **2026-10-08, communication event: own-words definition (end of session).** "Something
  that happens in a timeframe"; participants (role) with a function (role type); multipurpose
  (purpose rows, free description + type); happens through a channel, "not a particular fact
  like a cellphone number"; the channel has rules for which roles apply; what → event,
  who → participant, how → channel, why → purpose. Right and complete on the core. Slips:
  called the rule's other side "party role types" (it's `communication_event_role_type`, not
  2.4's `role_type`); left out the optional relationship context and the status. 2 → 3, but
  given right after an explanation in the same session: **retest cold next session** before
  closing. Neighbourhood mostly covered by the definition.
- **2026-10-09, communication event: cold retest (submodel 3), property management email.**
  Maria emails Tom, cc Lucy, about a wrong heating charge. Right unprompted: the event is the
  glue; participants through `communication_event_role` (not party relationship, last
  session's gap closed); EMAIL as the event's `contact_mechanism_type`. Slips: gave all three
  participants **the same role type**, reading `communication_event_role_type` as "the type of
  event"; said a `valid_contact_mechanism_role` row is added per event; left out purpose and
  status. After guiding questions: purpose right (own table, predefined type + description);
  rule table = set up once, valid pairs of channel × participant role type (first said
  "channel × type of event"); asked where the party's role for the event comes from →
  explained `communication_event_role` is (event, party, role type), pointing at PARTY, a
  per-event role vs 2.4's enterprise-wide `party_role`. Fresh question (Tom organizes a
  face-to-face meeting): ORGANIZER for Tom, ATTENDEE for Maria and Lucy (first answer said
  only "attendee", corrected straight away); "Maria is a tenant" → `party_role`, "attended" →
  `communication_event_role`. Right. **The gap reappeared cold: 3 → 2.** Status not yet
  answered. Retest event roles inside the submodel 3 practice scenario.
- **2026-10-09, case and work effort: first questions (submodel 3).** Q3 (no CASE: what can't
  you answer?): "which follow-up events belong to the problem, how are they related". Grouping
  only; missed that the issue has facts of its own (status, responsible party). 0 → 1. User
  asked event vs case and whether the case comes first → explained: event = one interaction,
  case = the issue, with its own status and roles; `communication_case_id` is optional and
  usually set after the first event. Q4 (insurance claim, sort four questions): a) adjuster
  visit → event + event roles, face-to-face channel. Right. b) "is the claim settled?" → case,
  but "with thru-date set" (wrong: the case has no thru date; it's the case's
  `status_type`). c) who handles it → case, hedged between "issuer", a property or a role
  (it's `communication_case_role`: party + case role type). d) every interaction with the
  customer about anything → "event". Right entity, but not how to find them: through the
  customer's `communication_event_role` rows (the party relationship is optional since 2.12,
  so it can't be the grouping; first graded wrong on that basis, corrected the same day). **Right entity for b and c,
  wrong mechanism, right after the explanation: case stays at 1.** Paused for a project
  discussion at the user's request.
- **2026-10-09, mixed recall across submodels 1–3 (vet clinic "Huellitas Vet", 9 questions).**
  From now on, each question names its submodel only, with no concept or table hints (the
  user's request). Q1 (event, cold): three role types (caller, callee, attendee) right; said
  the call adds a row to `valid_contact_mechanism_role` (it's a rule table, set up once); the
  medium is `communication_event.contact_mechanism_type_id` (the kind, not the number). Q2
  (Tom as ATTENDEE, PHONE allows only caller/callee): insert succeeds, the DQ query reports
  it. Right. **Event roles 2 → 3, type/fact/rule 2 → 3.** Q3 (Ruiz employed since 2024-03-01):
  direction right; called EMPLOYMENT a role and the clinic EMPLOYER (book: INTERNAL_ORGANIZATION,
  a reusable "us" role); dates off by a month. Discussed: the relationship type row is lookup
  + rule (one from, one to), so no separate rule table, unlike contact mechanisms (many roles
  per medium); a new pair of roles is a new type; specialised roles use the role type
  hierarchy. **Relationship 2 → 3.** Q4 (Ana's mobile, no promotional calls from 2026-06-01):
  mechanism + subtype right unprompted (**subtypes 2 → 3**); gave a PROMOTIONAL purpose she
  never asked for and opted out by ending it, not with `non_solicitation_ind` (her instruction
  vs our usage); thru date "minus a day" (exclusive convention missed again). **Non-solicitation
  stays 2, effectivity stays 2.** Q5 (what a case solves): grouping + stakeholders separate
  from participants right; "a case allows follow-ups" wrong (work efforts hang off events).
  Q6 (medication issue, three events, Tom in charge): events, case link and case roles right;
  missed the two work efforts Ruiz decided on; role types left out; email logged as "mailing
  address"; case given a thru date. Q7 (closing the issue): role types back, two purposes on
  one event, case closed by status; didn't link the event to the case or treat the check-up
  exam as a work effort. **Case 1 → 2.** Q8/8b (naive client/employee/supplier tables): fix
  right; diagnosis first vague, then two concrete anomalies. **Party supertype 2 → 3.** Q9
  (salary, payment terms) not answered: the user asked to study the relationship subtype
  pattern instead (shared key on `party_relationship`; salary needs a dated child; payment
  terms belong to an agreement later), then the considerations for supertypes and subtypes
  in general.
- **2026-10-12, submodel 3 reinforce: case and work effort (Lucía's leak, building manager
  Omar, FixFast Plumbing, owner Propiedades Sol).** Explained first through the seed (case 2
  groups events 2, 3, 7; work effort 1 triggered by events 2 and 3). First attempt: four
  events right; work efforts linked to the 6 Mar event, not the case (**the 10-09 "case allows
  follow-ups" slip did not come back**); missed "check Pedro's flat" again; case status
  "unresolved" though the story closes it; only Propiedades Sol as a case role; skipped the
  visit question. Revision: found the inspection work effort; status completed; asked why
  status has no date (ponder 56); Lucía as REPORTER ("issuer"); stated unprompted that a case
  role type is the party's function for the case, not the kind of party; event → case FK on
  `communication_event`, one case per event, right. Still missing: Omar as OWNER; Propiedades
  Sol given "stakeholder" (every case role is one; WATCHER fits). Visit question: "both", but
  reasoned from what the visit *triggered* rather than what it *is*; missed that the 4 Mar
  call triggered the visit as work. Ordering the part: argued it isn't work (defensible; the
  order document itself is Ch 4). **Case stays at 2** (right after review).
  Follow-up: pushed back that the 4 Mar call was "only a call" (medium mistaken for the
  trigger); after the "does someone now have work to schedule and track?" test, linked the
  inspection to 4 Mar and placed the check of Pedro's flat on 6 Mar because Omar decided it
  there (right). Summed up as "one work effort for 4 Mar, one for 6 Mar", dropping "fit part",
  which 6 Mar also triggered. Four-event sweep: answer given on request (no score credit). Open for next session: none from this round; (a) case role
  types for Omar (OWNER) and Propiedades Sol (WATCHER): answer given on request, no score credit.
- **2026-10-12, contact mechanisms reinforce: Q1 (gym, Diego and Carla share an inbox; Diego
  opts out of offers from 2026-11-01).** Explained first through seed rows 9/10, 1/3, 6, and
  "purpose = usage, flag = the party's instruction". Answer: one EMAIL mechanism with its
  `electronic_address` row, two links (Diego 2024-02-10, Carla 2025-05-01), one BILLING
  purpose each, flag set true on Diego's link only, Carla untouched. Right unprompted
  (**non-solicitation 2 → 3**, neighbourhood pending). Purpose from dates left out. Asked
  whether a PROMOTIONAL purpose equals flag = false: no, marketing is never a purpose.
  Follow-up (prove which newsletter broke the request): saw that an in-place update loses the
  date, and split the link unprompted. Slips fixed after one guiding question each: new
  row's flag first written false; new from = old thru + 1 day (gap on 11-01; exclusive
  convention missed again); old BILLING purpose not ended (ended on 2026-11-01, new one on
  the new link). **Effectivity stays 2.**
  Q2 (neighbourhood of `party_contact_mechanism`): party, mechanism, purpose right; one step
  away: mechanism type, subtypes, purpose type. Missed the optional `role_type_id` (guessed
  "subtypes", then party_type); `contact_mechanism_link` and `facility_contact_mechanism`
  named for them. **Non-solicitation closed at 3** (user agreed).
- **2026-10-21, random recall across Chs 2–3 (the Ch 2 questions; Ch 3's are in its log).**
  An Acme story (three calls about a batch of broken pens).
  Q1 (what ties the three calls together?): communication case ✓ unprompted (**case 3**).
  Added "us" as an internal organization in the CALLEE role, then said it had linked the
  event role to a party role, not the party: **the 10-09 gap came back, self-caught; event
  roles 2**. Claude had first called it right without asking which table (Claude's slip).
  Q4 (a small HR app with only employment, with a salary on it: generic or specific?):
  framed it as a subtype table vs one fat table, salary as the reason ✓; no pick, and the
  main driver missed (how many kinds of relationship: generic pays off when kinds keep
  coming, or for "everything tied to party X"). **Specific vs generic stays 2.** Side
  question, "kind" or "subtype": Claude first said `_kind` means subtype tables behind it,
  then corrected itself (`inventory_item_kind` keeps one table, `order_kind` has no columns):
  `_kind` is a fixed exclusive split, `_type` an open lookup the business extends.
  Q7 (a technician sent to inspect the batch): a work effort off the last call through
  `communication_event_work_effort`, not off the case ✓ cold, with the case sitting there as
  bait from Q1 (**case vs work effort 4**). Claude added that the link is many-to-many.
  Q8 (Acme's one number, for billing and general calls): one link, two purposes on it, the
  digits in the telecom subtype ✓; purpose dates left out. Follow-up (where the flag lives):
  on the link ✓, true = don't solicit ✓. Why there came only after pushback ("me through this
  mechanism, but it's still my mechanism"; the second half, the link lives on for billing, is
  the user's own point). Ending the link for a new row to keep the flag's history called
  "bitemporal" ✗: it's valid time; bitemporal adds when we recorded it. Claude added the cost
  of the new row: the purposes must move to the new link. **Contact mechanisms 3.**
  Q10 (Acme is minority-owned and a customer): classification, role, and the relationship
  CUSTOMER → INTERNAL_ORGANIZATION ✓; why it matters thin ("tags vs behaviour"). Claude tied
  it to Ch 3, where market interest and price components condition on the party type.
  "Categories" for party classifications (vocabulary). **Role vs classification 3.**
  Process: the user found Claude "extra cold" in the read-backs, and a second "done?" made
  them hesitate; from now on a yes to the read-back counts as done.
- **2026-10-21 (later session), recall: event roles and specific vs generic.**
  Q12 (Tom, Acme's buyer, phones us: how do you record that Tom was the caller?): Acme and
  Tom as the parties, event roles CALLER for Tom and CALLEE for us, PHONE's valid roles
  checked by a data-quality query, the optional context Acme → us (the customer
  relationship) ✓ cold, with Tom's CONTACT role there as bait. Claude first gave 3 because
  the answer didn't say the row points at the party; the user pushed back ("Acme and Tom are
  the parties", then the roles for them) and was right: the doubt came from the Q1 history,
  not the text. **Event roles 2 → 4** (check it holds next time). Side point, not graded: Tom
  ↔ Acme guessed as employment, "no relationship without an internal organization" ✗; it's
  ORGANIZATION CONTACT (CONTACT → ORGANIZATION_ROLE), and employment runs from our internal
  organization only. Clarified: `communication_event_role` holds event, party and role
  type, no `party_role_id`; party roles reach the event only through the relationship context.
  Q13 (a CRM with customers, suppliers, partners, agents and contacts: which relationship
  model, and why?) asked, unanswered: the user stopped here. Opens the next session.
- **2026-10-23, recall (Q13 reworded as a travel agency CRM).** Part 1: one general structure,
  because everything that hangs off a relationship (roles at each end, contact mechanisms and
  communication events in its context) would otherwise repeat per kind ✓ cold; the other
  side not weighed (specific tables give readable columns and an FK per end, and a kind
  earns a subtype when it has attributes of its own, e.g. an agent's commission). Part 2:
  Marta as ORGANIZATION CONTACT ✓ (the Tom and Priya miss fixed), Luis as EMPLOYMENT ✓, Hotel
  Sol as both SUPPLIER and CUSTOMER, the second dated from March ✓. Directions 2 of 5:
  customer and contact drawn reversed (seed: CUSTOMER → INTERNAL_ORGANIZATION, CONTACT →
  ORGANIZATION_ROLE). **Rafa missed**: DISTRIBUTION CHANNEL, AGENT → INTERNAL_ORGANIZATION.
  People moving between companies: only Hotel Sol dated (an ended contact relationship and a
  new one is the history). **Specific vs generic 2 → 3.**
- **2026-10-24, question round Q2 (effectivity).** Paula's work mobile from 1 March 2026,
  last day 31 August: from 2026-03-01, thru 2026-09-01 ✓ cold, the first answer without the
  inclusive or "minus a day" slip (10-07, 10-09, 10-12). No why asked. **Effectivity 2 → 3.**
- **2026-10-25, question round Q3 (case and work effort).** FitZone: Iker phones about a
  double charge (Sara takes it), e-mails a statement (Lola takes charge, asks Ana to refund),
  Lola calls back and it's settled. One case over the three events ✓; event roles (caller /
  callee, sender / recipient) ✓ cold; two work efforts off the 5 March e-mail, not the case ✓
  cold (Lola's review counted as one, fine); Lola as owner and Iker as customer ✓ (names
  loose, the user's question "how specific?": the part played counts, not the type name).
  Sara, who only took one call, filed as a case participant ~: case roles are stakeholders
  in the issue, event roles who took part in one event. **How the case ends not given**
  (asked): its status moves to CLOSED or RESOLVED, no thru date (10-09 Q6's slip). The
  user's follow-up "a finishing date and a status change?" corrected to the status only; then
  asked whether events or cases carry effectivity: neither (a fact holds from/thru; an event
  happens, with start/end timestamps; a case is a process with a status). Tracker fix: the
  case row still said 2 from 10-12, though 10-21 had it at 3 (work effort at 4); now 3, the
  ending to retest. Event roles row 3 → 4 (10-21's later 4 held).
- **2026-10-25, question round Q5, sent as text (answered offline, later session).** The
  travel agency CRM used one generic party relationship table: name two things lost against
  a specific `employment` table, and what to do about each. Key: an FK per end that says who
  may stand there (→ a check query against the type's role rules); its own attributes, e.g.
  salary (→ a subtype sharing the key, or a dated child); readable columns, from/to meaning
  per type and a type filter in every query (→ a view per kind).
- **2026-10-25, Q5 answered the same day (pasted in this session).** Two losses named cold:
  the single-purpose FK per end ✓ (fix: a data-quality query flags non-compliant rows ✓;
  against what not said: the relationship type's valid from/to role types) and readable
  columns ✓ (fix: "proper documentation?" ~; the stronger fix is a view per kind, e.g.
  `employment` over `party_relationship` filtered by type, with employer / employee columns).
  Not needed (two asked), not named: the kind's own attributes (salary → a subtype sharing
  the key, or a dated child). Score: 3. Specific vs generic stays 3; the costs now weighed
  cold (the 10-23 gap), the view to retest.
- **2026-10-26, question round Q2 (case and work effort).** Hostal Lumbre: Marta's noise
  complaint (call 3 Mar, e-mail 4 Mar, desk meeting 5 Mar with a room move; Pablo owns it),
  sorted, then back on 12 Mar by e-mail. Asked: what changes when it's sorted; the 12 Mar
  return; can the model say when it was first sorted. Key: the case's status moves to
  RESOLVED, no thru; the 12 Mar e-mail is a new event on the same case and the status goes
  back to open; no, one status FK keeps only the present: add a dated status row per change
  (as Ch 4's ORDER STATUS).
  Answer: (1) status on the case row ✓ cold (the 10-09 / 10-25 gap closed). (2) the same
  case reopened ✓, a new case weighed and rejected for continuity ✓; the 12 Mar e-mail not
  put on the case ✗ (it's why the case reopens). (3) a status-change table with a date, the
  latest row current, older rows history ✓ cold: Ch 4's ORDER STATUS reinvented. Score: 3.
  Case row stays 3; the ending closed, the new event on the open case to watch.
- **2026-10-26, question round Q5 (specific vs generic).** Clínica Sol: employments, patient
  ↔ GP and suppliers all in `party_relationship`. Asked: what to give the HR analyst who wants
  employment(employer, employee, from, thru) without changing the model, and built from
  what; where each doctor's salary goes, with history. Key: a view over
  `party_relationship` filtered to EMPLOYMENT, joined through its two party roles to the
  parties (names via `party_display_name`); salary not on the generic row (meaningless for
  the other kinds) but in a dated child of the employment (one row per salary, from/thru),
  hung on an `employment` subtype sharing the key: Ch 9's EMPLOYMENT and PAY HISTORY.
  Answer: (1) a view ✓ cold (needed a reworded question: Claude's blame); built from what
  not given. (2) a subtype table ✓ and the why ✓ (salary means nothing on a supplier
  relationship); "with its history" missed: one column holds one value. Score: 3. Row stays
  3: the view closed; the source and the dated child to retest.
  Follow-ups: the complete answer restated by the user; the view's joins through the roles
  added. The dated salary first put on the `employment` subtype itself ✗ (it shares the key:
  one row per employment); the user saw why: a second row reads as fired and rehired. The
  child `pay_history` (own key, FK to employment, amount, from/thru) taken.

### 2026-10-27: round Q2, Submodel 3 (Óptica Clara: Marta's loose frame, case 40 open with the 3 Nov call; her 5 Nov e-mail; the 12 Nov screw and call)
- Key: (1) a new communication event, via EMAIL, 5 Nov, `communication_case_id` 40 (plus its
  roles: Marta sender, the shop recipient). (2) a work effort (replace the screw) followed up
  from the 5 Nov e-mail through `communication_event_work_effort`; a new event, via PHONE,
  12 Nov, on case 40; the case's status changes OPEN → CLOSED, no thru date.
- Answer: (1) the new event on case 40, the medium as its type (EMAIL, name half-remembered),
  cold ✓, the retest from Hostal Lumbre passed. (2) the work effort off the 5 Nov e-mail, with
  the reason (the call came after the work; a work effort looks ahead, not back) ✓ cold; the
  12 Nov call ✓ (its case link not said, read as covered by "everything is tied together");
  the case ended by its status, no thru date ✓ cold. Event roles not mentioned (not asked
  outright). Score: 4. Case and work effort 3 → 4.
- Follow-up, unprompted: Marta a stakeholder on the case, the technician not ✓ (the work
  reaches him through the work effort; a case OWNER is about responsibility, not doing the
  work). Three different "who"s kept apart: case roles, event roles, work effort assignments.
- **2026-10-27, question round Q5 (specific vs generic).** Colmena (coworking): members,
  staff, mentors, new kinds every few months. Asked: one table per kind or generic, and what
  decides; membership(member, from, thru) for the accountant, built from what; a fee per
  membership that changes (€150, €180 from 1 March), with history. Key: generic, because the
  kinds keep coming; a view over `party_relationship` filtered to MEMBERSHIP, joined through
  its party roles to the parties (`party_display_name`); the fee in a dated child of the
  membership (amount, from/thru), its dates inside the membership's, a check query.
  Answer: (1) generic ✓, "scales without code changes" (the kinds keep coming, said
  loosely), attributes → a subtype table ✓. (2) the view, filtered by type, from/thru, joined
  through the roles ✓ cold (the source, missed on 10-26). (3) a dated child with amount and
  from/thru, linked to the relationship ✓ cold (missed on 10-26); its dates inside the
  relationship's, "nothing enforces it" (a check query would). Part 3 needed one
  clarification (the per-membership fee, not a plan's list price: a fair ambiguity).
  Score: 4. Specific vs generic 3 → 4.
- **2026-10-27, question round Q7 (contact mechanisms).** Bodega Sierra: Pablo and Inés share
  Calle Luna 5, move to Calle Sol 8 on 1 Mar; a typo (Sol 9) found on 3 Mar; Pablo's invoices
  and Inés's deliveries to Sol 8. Key: (1) one new contact mechanism + postal address row,
  shared; two new links from 1 Mar; the two Luna links ended thru 1 Mar; the Luna row
  untouched. (2) fix the address row in place: a typo was never true, so there is no history
  to keep; a move was true until 1 Mar, so the old link is ended, not overwritten.
  (3) purpose rows on each party's own link: BILLING on Pablo's, SHIPPING on Inés's, dated
  inside the link.
  Answer: (1) all right, one shared address row, the subtype, the four link dates, cold ✓.
  (2) update in place ✓; the why not given ✗ (asked outright). (3) purpose rows ✓, invoices
  and deliveries guessed as purpose types ✓ (BILLING, SHIPPING), "wine deliveries" put in a
  description ~ (the type says it); which link each purpose sits on not said ~. Score: 3.
  Move vs typo stays 3 (the why to say cold); purpose stays 3 (per party's link).
- **2026-10-28, round Q6 (contact mechanisms).** Lumen SL and Carmen, its owner, both use
  hola@lumen.es from 1 Feb: Lumen for sales enquiries, Carmen as her work address; on 5 Feb
  it's found keyed as hola@lumne.es. Key: (1) one contact mechanism (electronic address)
  row, shared; a `party_contact_mechanism` link per party from 1 Feb, thru null; a purpose
  row on each party's own link: SALES on Lumen's, WORK on Carmen's, dated from 1 Feb.
  (2) fix the address in place: a typo was never true, so there's no history to keep; the
  links and their dates were right all along.
  Answer: (1) all of it cold ✓: the mechanism once, a dated link per party, the purpose table
  named, each purpose on its own party's link with its dates (yesterday's gap). (2) the row
  corrected in place, "not a fact update: the original fact was stored wrong; the dates were
  right" ✓ cold (yesterday's missing why). Score: 4. Purpose 3 → 4, move vs typo 3 → 4.

### 2026-10-30: question round, pending (asked 10-29, answered in a later session; order in TODO)
- **Q6 · Communication events and case · Apply (maintenance: event + roles, last 4 on
  10-25).** Clínica Sol buys from Medisur. Inés (Clínica Sol's purchasing manager) phones
  Tomás (Medisur's account rep) to renegotiate the contract and to chase a late delivery;
  Pablo, Inés's colleague, joins the call. Next day Tomás e-mails a summary to Inés, copying
  Pablo. Write the rows. Key: two `communication_event` rows (the call, the e-mail), each
  under the Clínica Sol – Medisur relationship, with its contact mechanism type and dates;
  `communication_event_role` per party per event: call Inés CALLER, Tomás CALLEE, Pablo
  ATTENDEE (or a callee: say which and why); e-mail Tomás SENDER, Inés RECIPIENT, Pablo CC;
  two `communication_event_purpose` rows on the call (renegotiation, delivery follow-up), a
  summary purpose on the e-mail. Persons, not their organizations, hold the event roles.

### 2026-10-30: round Q6 answered, communication events and case (Clínica Sol and Medisur; key above; Medisur's system)
- Answer: two events, phone and e-mail as their media ✓; call Inés CALLER, Tomás CALLEE,
  Pablo an attendee-like role ✓ (no why for attendee over callee); e-mail Tomás SENDER, Inés
  RECIPIENT, Pablo CC ✓; two purposes on the call, a summary purpose on the e-mail ✓;
  persons, not organizations, hold the event roles ✓, said unprompted. The relationship
  first said to play no part, then "can be added as context": optional since Fig 2.12, but
  here a customer relationship exists, so the events hang on it (half). Extra: a case
  grouping the call ✓ (a fair choice), the e-mail left off it. Warm-up, unasked: the
  role-for-medium rule (`valid_contact_mechanism_role`) used for data-quality checks ✓, the
  tables misnamed as contact mechanism roles (they are `communication_event_role` and its
  type).
- Score: 4 kept. Roles, purposes and media cold on a later day; the relationship context
  half.

### 2026-11-02: question round, pending (written for the phone; wording in `docs/round-2026-11-02.md`; order in TODO)
- **Q6 · Maintenance · specific vs generic relationships (last 4 on 10-27) · (a) Evaluate,
  (b) Apply.** Academia Brillo: teachers employed, families as customers, partner schools
  for exchanges, publishers as suppliers; a table per kind proposed. Key: (a) costs: a new
  table (and code) for every new kind; "all of the school's relationships with X" becomes a
  union over every table; nothing ties each end to the right role. Instead: one typed
  `party_relationship` (type + from/to `party_role`, dated), with a view per kind for
  readable queries; a kind gets its own subtype table (sharing the key) only when it has
  attributes of its own, like employment's salary. (b) The fee as a dated child of the
  exchange relationship (one row per year with from/thru), not a column on the relationship:
  one column holds one value and loses last year's.

### 2026-11-02: round Q6, maintenance (specific vs generic relationships; Academia Brillo; key above)
- Answer: (a) each table repeats the dates and the two party FKs ✓; and every model that
  points at a relationship would need an FK per kind: a communication event in the context
  of a relationship would link to four tables instead of one ✓ (a cost the key didn't list,
  unprompted). What to build instead only implied in (b), and misnamed: "relationship type is
  the supertype" (it's `party_relationship`; the type is its lookup). Not said: a view per
  kind for readable queries; the union to list all of a party's relationships.
- (b) the fee on an `exchange_partnership` subtype ✓ (a kind's own attribute), "with
  effectivity dates on that subtype table, current fee thru null" ✗: a subtype shares its
  relationship's key, one row per relationship, so it can't hold a fee per year. The history
  needs a dated child table (relationship id, fee, from, thru; many rows per relationship).
  The 10-26 Clínica Sol slip again (salary history: one column, one value).
- Blame: the user's; "changes every year" asked for the history.
- Score: specific vs generic 4 → 3 (the costs strong and partly new; the alternative misnamed
  and the fee's history on a one-row subtype). Next: an attribute that changes over time on a
  subtype: where the history goes.

### 2026-11-03: question round, pending (written for the phone; wording in `docs/round-2026-11-03.md`; order in TODO)
- **Q5 · Retest · specific vs generic relationships (11-02 Q6: a changing attribute on the
  one-row subtype) · Analyze, Apply, Evaluate.** Coworking Faro, Lucía's membership. Key:
  (a) generic: `party_relationship` + its type, because the kinds are many and keep
  coming (a new kind is a type row, not a table); a specific table only pays off for a
  few stable kinds with attributes of their own. (b) the plan and the fee are dated
  children of the one membership relationship row (from/thru each): plan rows hot desk
  from Mar 2023, fixed desk from its 2024 date (the hot desk row's thru set to that day);
  fee rows likewise, the old one ending on 1 Jan 2025. Not columns on a subtype, which
  keep one value and lose the history. (c) the relationship's dates say when Lucía is a
  member, not when an attribute changed: chopping it makes one continuous membership look
  like several (member since March 2023 lost, member counts inflated, gaps or overlaps at
  each cut), and anything pointing at the relationship has to pick a piece.
- **Q7 · Maintenance · case and work effort (last 4 on 10-27) · Apply, Understand.** Taller
  Ruedas, Marta's battery. Key: (a) `communication_case` "Marta's e-bike battery",
  start 3 Nov, CASE_OPEN; case roles Marta CUSTOMER (or REPORTER), Andrés OWNER. Three
  communication events, each with the case FK: the 3 Nov phone call, the 5 Nov e-mail,
  the 12 Nov call; each with event roles (Marta and Andrés, on the event, to the party).
  The job is a `work_effort` (battery replacement), linked to the 5 Nov e-mail through
  `communication_event_work_effort`, not to the case. (b) the case's status moves to
  CASE_RESOLVED or CASE_CLOSED; the case has no thru date and nothing is deleted; the
  events and the job stay as history (the job's own completion is the work effort's
  business, Ch 6).

### 2026-11-03: round Q5, retest (specific vs generic relationships; Coworking Faro; key above)
- Answer: (a) generic: with separate tables every shared column and every mechanism that
  hangs on a relationship is built once per kind; with `party_relationship` they hang
  once, kinds are rows, and a kind gets a subtype table only for attributes of its own;
  generic because of four kinds and more coming ✓. (b) a `membership_fee` child of the
  membership, a row per change holding the plan (and the fee) with its date; the
  relationship keeps the fact and the span of the membership; either from/thru or a
  status-style dated row, the latest current ✓. (c) ending and restarting says a
  membership ended and a new one began, so it misstates how many times she has been a
  member; plan changes belong on the child ✓.
- Notes: the fee value wasn't named in the row (implied by the table's name); one row for
  both attributes repeats the plan when only the fee changes (fine, a snapshot per change;
  two children if they change often and apart). The status-style row (from only, latest
  current) works while there are no gaps; from/thru also covers a gap or a future-dated
  change, so it stays the convention. "Maria" for Lucía.
- Score: specific vs generic 3 → 4 (the 11-02 slip, the fee's history on the one-row
  subtype, fixed cold).

### 2026-11-03: round Q7, maintenance (case and work effort; Taller Ruedas; key above)
- Answer: (a) the 3 Nov phone call (Marta caller, Andrés receiver, purpose the dying
  battery) ✓, joined to the case once it exists ✓; the case "e-bike repair" with Marta in
  a customer case role ✓, Andrés as owner offered then dropped ("not stated") ~; the 5 Nov
  e-mail on the case, Marta sender, Andrés recipient, purpose evidence ✓; the replacement
  job a work effort linked to the 5 Nov e-mail ✓; the 12 Nov call on the case ✓, but a
  second work effort linked to it for the replacement itself ✗: it's the same job, already
  scheduled on 5 Nov; doing it is that effort's progress (Ch 6), and the call only reports
  it. "Stakeholders (roles for the event)" under the case: case roles and event roles
  blurred in the wording, kept apart in the rows. (b) the case's status set to closed, no
  thru date ✓; the close date not stored, read from the last event ~ (true of our model:
  the case keeps one status column); the events and the job stay (implied).
- Blame: the user's; "the job" was singular in the question.
- Score: case and work effort 4 → 3. Next: one job, one work effort, whatever events
  mention it.

### 2026-11-04: round Q3, retest (case and work effort; Informática Pinar and Hostal Mirlo)
- Asked live. We are Informática Pinar; Raúl our technician, Elena owns Hostal Mirlo. 4 Nov
  call: room Wi-Fi drops, a case opened, a router replacement booked for 6 Nov. 6 Nov
  e-mail: router replaced. 9 Nov call: rooms fine; a terrace extender asked, booked for
  12 Nov. 12 Nov: installed, case ended. (a) events, case, efforts; (b) where "replaced on
  6 Nov" lives; (c) the extender on the same case or a new one.
- Answer: (a) the three events with medium, caller/callee or sender/recipient, purpose,
  each on the case ✓; the router effort on the 4 Nov call, the 6 Nov e-mail pointing at it
  ✓; the extender effort on the 9 Nov call ✓; the 12 Nov install written "a work effort row
  is created linked to the previous", read as a second effort ✗, then shown to mean the
  same effort (two efforts, not four) ✓. Claude had read the near-identical router sentence
  generously and this one literally: blame 50/50. Case roles both "interest party", Pinar
  as owner (OWNER Raúl, CUSTOMER Elena or the hostal) ~; case closed by status ✓. (b) "on a
  work effort linked to the event" ~ (the job lives on the effort itself; its completion
  needs Ch 6's actual dates and status rows); the e-mail adds the communication ✓. (c) two
  cases, one issue each, the "re-add the roles" convenience overruled ✓. Taught: an event
  sits on at most one case, so the 9 Nov call goes on the extender case.
- After grading: the event to work effort link proposed as an FK on `work_effort` ✗; it's
  its own many-to-many table (Fig 2.13), else the 6 Nov e-mail can't point at the router
  effort. D16's mnemonic, sides and trap updated.
- Score: case and work effort 3 → 4 (the case role types to recall).

### 2026-11-04: round Q6, Submodel 2 maintenance (move vs typo; Gestoría Prado, Hermanos Vidal SL and Elena Vidal)
- Asked live. Since Mar 2024 the company (invoices) and its manager Elena (personal mail)
  both use Calle Mayor 12, Huesca; on 1 Dec 2026 Elena's personal mail moves to Avenida
  Pirineos 7; on 4 Dec it's found keyed as "Avenida Pireneos 7". (a) rows before 1 Dec and
  what 1 Dec adds, ends, leaves (Apply), (b) "just change Calle Mayor 12" (Analyze), (c) the
  4 Dec fix and why not as on 1 Dec (Understand).
- Answer: (a) one Calle Mayor mechanism, a link per party from Mar 2024, a purpose on each
  link (invoicing on the company's, personal mail on Elena's) ✓ cold; 1 Dec ends Elena's
  link and purpose at thru 1 Dec (exclusive, right), adds a new mechanism, link and purpose
  from 1 Dec, the company's rows and the shared mechanism untouched ✓ cold. (b) the shared
  row moves the company too, and the history is lost ✓. (c) fix the text in place: the
  address never was "Pireneos", same fact, the dates and purpose were right ✓ cold.
- Score: move vs typo stays 4.

### 2026-11-07: round Q4, Submodel 1 retest (party relationship + type; Viajes Brisa)
- Written for the phone, asked in chat; scored on (a) only (the user's call: (b) Pedro to
  Lucía and (c) what the type's role ends let us check were not asked). Since 1 Mar 2025
  Carla works for us, Hotel Duna buys its staff travel from us, Agencia Ola sells our trips
  on commission with Pedro Soler as our contact there; from 1 Feb 2027 Hotel Duna also
  supplies us rooms. (a) the roles and relationships (Apply).
- Answer: EMPLOYMENT, Viajes Brisa (internal organization) → Carla (employee) ✓ cold;
  the customer relationship, Hotel Duna (client) → Viajes Brisa ✓; the supplier
  relationship from 2027-02-01, Hotel Duna (supplier) → Viajes Brisa, a second role and
  relationship beside the customer one ✓; all from 2025-03-01, thru null ✓; roles in
  `party_role`, used at both ends ✓. Agencia Ola made a "contractor" on a "contract"
  relationship ✗ (an AGENT, a distribution channel: an organization role; CONTRACTOR is a
  person's; the agent missed again, as on 10-23); Pedro's contact relationship aimed at
  Viajes Brisa ✗ (he speaks for Agencia Ola: Pedro (CONTACT) → Agencia Ola); the roles not
  listed on their own and two ends unnamed ~. Type names in Spanish-English not counted.
- Discussion: the seed's direction rule (outside party → us; employment the exception, us →
  the employee; a contact → the organization they speak for; four of the seven directions
  are ours by analogy). The user asked for cards for names and directions: proposed D19
  (agent or contractor) and the direction rule in Card 1's Trap, not a card of type names.
- Score: party relationship + type 3 → 2 (the agent missed again; a reappearing gap lowers
  the row). Next: the agent cold (an organization selling for us), the contact's far end,
  the direction rule (CAPS / REC on Card 1). (b) and (c) dropped, not carried over (the
  user's call, 2026-11-07).

### 2026-11-08: round Q1, Submodel 1 gap (party relationship + type; Librería Faro)
- Short, asked in chat one part at a time: since 1 Sep 2026 Distribuciones Norte sells our
  gift cards in other shops on commission, without buying them; Inés Vidal our contact
  there. (a) the two relationships, type, ends, dates (Apply); (b) "Norte is just a
  contractor": what's wrong (Evaluate).
- Answer: (a) row 1 "Distributor", Customer → Internal Organization, from 2026-09-01: the
  direction → us and the date ✓; Norte made a CUSTOMER ✗ (it buys nothing from us) and a
  DISTRIBUTOR ✗ (a distributor buys and resells; on commission without buying is an
  AGENT); the type should be DISTRIBUTION_CHANNEL_RELATIONSHIP, AGENT → INTERNAL_
  ORGANIZATION. Row 2 ORGANIZATION_CONTACT ✓, the far end Distribuciones Norte, not us ✓
  (the 11-07 slip fixed); written Org → Contact ✗ (from is the person: Inés CONTACT →
  Norte); date ✓. (b) (the agent named in (a)'s feedback, not counted) "a contractor is an
  employment-like agreement; there's no employment obligation here" ~: the work-for-us
  sense right, but CONTRACTOR is a person's role and Norte an organization; what the
  label loses (the distribution channel: who sells our goods, on what commission, its own
  type) not said.
- Score: party relationship + type stays 2 (the agent missed a third time, now as a
  distributor and a customer; the contact's arrow reversed). Next: the agent cold (sells
  for us without buying = AGENT; buys and resells = DISTRIBUTOR), the contact person →
  organization. Distinction to suggest at the round's end: agent or distributor.

### 2026-11-08: round Q7, Submodel 3 maintenance (communication event + roles; Gestoría Llano)
- Short, both parts in one go: Teresa Gil, owner of our customer Panadería Trigo and our
  contact there, phones our accountant Raúl on 9 Nov 2026 at 10:00 about a late tax
  return. (a) the event and everything on it (Apply), (b) "put Panadería Trigo on the
  call, not Teresa" (Evaluate).
- Answer (in bits): (a) the event, medium phone, started 2026-11-09 10:00 ✓; a purpose row
  ("late tax") ✓, its type not named ~; Teresa CALLER and Raúl CALLEE, persons ✓ cold; the
  event's status not given ~ (not null: completed); no context relationship (optional, fine).
  A case unprompted ✓, with roles: Gestoría Llano "responsible" (OWNER; a person such as
  Raúl is the usual owner) and Teresa "interested party" (CUSTOMER or WATCHER) ✓; the event
  linked to the case "through its own table" ~ (a plain FK on the event: one case, many
  events). (b) the detail of who spoke is lost ✓, and the bakery is still reached through
  Teresa's contact relationship ✓; the medium check (CALLER and CALLEE are people on a
  phone) not said.
- Score: communication event + roles stays 4 (maintenance passed: medium, persons and
  purpose cold, the why right). Case and work effort: the case and its roles unprompted.

### 2026-11-10: round Q1, Submodel 1 gap (party relationship + type; Hostal Roca)
- Short, both parts in one go: since 1 Oct 2026 Viajes Duna sends us guests on 10%
  commission, never buying the rooms; Carla Soto our contact there. (a) the two
  relationships, types, ends and dates (Apply); (b) from 1 Jan 2027 Duna buys room nights
  in bulk and resells them: which rows end, which start (Analyze). Asked live, after Card
  1's key gained the CAPS / REC types with their roles (same session).
- Answer: (a) distribution channel, AGENT → INTERNAL_ORGANIZATION (us) ✓ cold (the agent,
  missed three times before); organization contact, CONTACT → Viajes Duna ✓ (the arrow,
  reversed on 11-08, now right; Duna's role on that end not named ~); both from 2026-10-01
  ✓. (b) the channel row ended thru 2027-01-01 ✓ (exclusive thru right); a new customer
  relationship Duna → us from 2027-01-01 ✓. Missed ✗: Duna is still a channel, now a
  DISTRIBUTOR: a DISTRIBUTOR role and a new distribution channel row from it (D22: a
  distributor is also our customer, so both rows start). Not said: the AGENT role ended
  (roles are dated), Carla's contact re-pointed (optional).
- Score: party relationship + type 2 → 3 (the agent and the contact's arrow cold, the two
  named gaps; the switch to distributor dropped the channel). Next: agent → distributor
  keeps the channel, the role rows dated.

### 2026-11-11: round 2026-11-11 Q1, Submodel 1 retest (party relationship + type; Bodegas Cerro, Vinos Ruta)
- Short, both parts in one go: Vinos Ruta sells our wine on 8% commission from
  2026-03-01, never buying; from 2027-02-01 it buys by the pallet and resells. (a) the
  role and relationship rows before and after (Apply), (b) "just change the role on the
  existing rows": what's lost (Analyze).
- Answer: (a) distribution channel AGENT → INTERNAL_ORGANIZATION from 2026-03-01, thru
  2027-02-01 ✓; distribution channel DISTRIBUTOR → us from 2027-02-01, open ✓ cold (the
  row missed on 11-08 and 11-10); customer CUSTOMER → us from 2027-02-01 ✓. The role rows
  themselves (party_role AGENT thru 2027-02-01, DISTRIBUTOR and CUSTOMER from it) not
  written ✗, though asked: logged on the party role row, not this one. (b) the agent
  period is lost, and the from date would have to move to 2027-02-01, so the facts are
  wrong either way ✓ (saves minutes, loses facts).
- Aside, not graded (the user's flag): the 8% put on a "distribution channel subtype
  table". There is no such table: the type is a row in party_relationship_type. The rate is
  an agreed condition read when each sale happens, so a term on an agreement with Vinos
  Ruta (Ch 4's agreements), not a column on the relationship (Claude's reading, fairly
  confident; D1's test).
- Score: party relationship + type 3 → 4. Party role + role type stays 3 (the dated role
  rows, cold).


### 2026-11-13: question round, pending (wording in `docs/round-2026-11-13.md`; order in TODO)
- **Q3 key (party role + role type, inside relationships; Academia Lumen, Clara Vidal).**
  (a) Roles: Lumen INTERNAL_ORGANIZATION from its start (one row, open); Clara EMPLOYEE
  from 2025-09-01 thru 2027-01-01 (exclusive); Clara SUPPLIER from 2027-01-01, open.
  Relationships: EMPLOYMENT, from Lumen's INTERNAL_ORGANIZATION role → Clara's EMPLOYEE
  role, 2025-09-01 thru 2027-01-01; SUPPLIER_RELATIONSHIP, from Clara's SUPPLIER role →
  Lumen's INTERNAL_ORGANIZATION role, from 2027-01-01. CONTRACTOR for SUPPLIER is ~ (the
  relationship type wants SUPPLIER). (b) The relationship's from and to are role rows (FKs
  to party_role), so the roles must exist; and a role stands on its own (a supplier with no
  open deal, a prospect), so its dates can differ from any one relationship's.

### 2026-11-13: round 2026-11-13 Q3, Submodel 1 retest (party role + role type; Academia Lumen, Clara Vidal)
- (a) Apply: Clara EMPLOYEE 2025-09-01 thru 2027-01-01 ✓, then a second role from
  2027-01-01 ✓: the dated role rows written cold (the 11-11 miss). Our school's
  INTERNAL_ORGANIZATION role row ✗ (asked for). The after rows as AGENT and
  DISTRIBUTION_CHANNEL (AGENT → us) ✗: she sells her teaching to us, so SUPPLIER and
  SUPPLIER_RELATIONSHIP (SUPPLIER → us). EMPLOYMENT us → Clara ✓.
- (b) Understand: "the relationship is what she is to us, the role the nature of what she
  does" ~. Not named: the relationship's from and to are FKs to role rows, so they must
  exist; a role stands on its own (a supplier between contracts), so its dates can differ.
- Score: party role + role type stays 3 (the rows cold, ours missing, (b) loose); party
  relationship + type 4 → 3 (agent for supplier).

### 2026-11-14: question round, pending (wording in `docs/round-2026-11-14.md`; order in TODO)
- **Q1 key (party relationship + type, party role; Cafés Tueste).** (a) Roles: Tueste
  INTERNAL_ORGANIZATION, open; Granja Alta SUPPLIER from 2026-03-01, open; Ana AGENT from
  2027-02-01. Relationships: SUPPLIER_RELATIONSHIP, Granja's SUPPLIER role → our
  INTERNAL_ORGANIZATION role, from 2026-03-01 (she sells to us); DISTRIBUTION_CHANNEL, Ana's
  AGENT role → ours, from 2027-02-01 (she sells our goods to others). The type is picked by
  who sells what to whom. (b) The channel gets thru 2027-06-01 (exclusive); Ana's AGENT role
  stays open. The relationship's from and to are FKs to role rows, and a role stands on its
  own (an agent between deals), so its dates can differ from any one relationship's; the
  relationship alone would lose that she's still an agent.

### 2026-11-15: extra Q7, pending (wording in `docs/round-2026-11-14.md`, Extra Q7)
- **Key (specific vs generic relationships; Escuela de Danza Brisa).** (a) Only the
  employment needs more: it has an attribute of its own (the rate) that changes, so the
  relationship stays in `party_relationship` (EMPLOYMENT, our INTERNAL_ORGANIZATION role →
  Iván's EMPLOYEE role, as the seed's type has it, from 2027-02-01, open), EMPLOYMENT itself is a type row (the book's subtype has no
  attributes; a subtype table sharing the key only if a fixed attribute appears), and the
  rate is a dated child of the relationship: 18 from 2027-02-01 thru 2027-06-01 (exclusive), 20 from
  2027-06-01, open; the latest current. A rate column on the subtype would hold one value
  and lose the history. The PARTNERSHIP (Teatro Sur) and SUPPLIER_RELATIONSHIP (Calzados
  Punta) are rows in the shared table only: no attributes of their own. (b) Gain: readable
  tables and columns or FKs specific to each kind. Cost: the from/thru dates and role FKs
  repeated per table, a new table for every new kind, and every model that points at a
  relationship (a communication event, Ch 2) needs an FK per kind; "all of Iván's
  relationships" becomes a union. The fix for readability is a view per kind.

### 2026-11-15: extra Q7, Submodel 1 maintenance (specific vs generic; Escuela de Danza Brisa)
- (a) EMPLOYMENT from our INTERNAL_ORGANIZATION role to Iván's EMPLOYEE role ✓; PARTNERSHIP
  (Teatro Sur) and SUPPLIER_RELATIONSHIP (Calzados Punta) in the shared table only, their
  missing dates flagged ✓ cold. Only employment needs more, because the rate is its own and
  changes ✓. The rate as two dated rows hanging off the relationship by FK, 18 thru
  2027-06-01 (exclusive), 20 from 2027-06-01 ✓; but the table called the employment
  *subtype* ~ (a subtype shares the relationship's key, so one row; two dated rows make it
  a dated child; the 11-02 naming again, the rows right this time). "1feb18" a typo.
- (b) Gain: readable, single-purpose columns ✓. Cost: every model that hangs off a
  relationship needs a query or FK per table, and a new kind means updating the union for
  "all of a party's relationships" ✓ cold. Holds 4.

### 2026-11-14: round 2026-11-14 Q1, Submodel 1 retest (party relationship + role; Cafés Tueste)
- Short, both parts in one go. (a) Apply: our INTERNAL_ORGANIZATION role ✓ (the 11-13
  miss), Granja Alta SUPPLIER from 2026-03-01 ✓, Ana AGENT ✓; SUPPLIER_RELATIONSHIP
  SUPPLIER → us ✓, DISTRIBUTION_CHANNEL AGENT → us ✓, both cold (the 11-13 agent-for-supplier
  slip fixed). Ana's role and channel dated 2026-03-01, not 2027-02-01: a copied date (slip,
  not counted). Our role dated from the first deal ~ (it runs from our own start).
- (b) Understand: the channel gets thru 2027-06-01, the AGENT role stays open, untouched ✓;
  role and relationship are two separate facts, so she stays an agent with no deal ✓ cold.
  "Still an agent, just not to us" ~ (the role is on our books, so she is ours to sign
  again). Not asked, not named: the relationship's from and to are FKs to role rows.
- Score: party relationship + type 3 → 4; party role + role type 3 → 4.

### 2026-11-16: question round, pending (wording in `docs/round-2026-11-16.md`; order in TODO)
- **Q7 key (purpose, maintenance; Ferretería Norte, last 4 on 11-04).** (a) Postal address
  Calle Mar 5 (a contact mechanism); `party_contact_mechanism` Bar Ola → Calle Mar 5 from
  2026-03-01, open; purposes on that link: BILLING 2026-03-01 thru 2027-06-01, SHIPPING from
  2027-01-01, open. Calle Sol 9; `party_contact_mechanism` Bar Ola → Calle Sol 9 from
  2027-06-01; purpose BILLING from 2027-06-01. The Calle Mar link stays open. (b) One link
  serves several purposes at once, each starting and ending on its own date; a column holds
  one value and no history, and ending billing would mean ending (or overwriting) the link.
  Full (c): the typo edits the address row in place (no new rows, every party sharing it
  fixed at once); the move adds a link and closes a purpose, keeping history.
- **Q7 graded 2026-11-17 (short, maintenance): purpose stays 4.** (a) both postal
  addresses, a link per address (Calle Sol 9 from 1 Jun, the date assumed and said), the
  Calle Mar link open; BILLING on it thru 2027-06-01, SHIPPING from 2027-01-01, BILLING on
  the Calle Sol link from 2027-06-01 ✓ cold. (b) purposes change while the link lives, one
  link holds several, a column holds one date for all ✓ cold; closing the link closes its
  purposes ✓ unprompted.

### 2026-11-18: question round, pending (wording in `docs/round-2026-11-18.md`; order in TODO)
- **Q6 key (move vs typo; shared mechanism, maintenance; Seguros Faro, last 4 on 11-04).**
  (a) One postal address row, Calle Luna 7 (as keyed: "Calle Luna 1"), shared;
  `party_contact_mechanism` Tomás → it from 2026-01-01, Gil Reformas → it from 2026-01-01.
  The move: Tomás's link thru 2027-05-01; a new postal address Calle Río 2; Tomás → Calle
  Río 2 from 2027-05-01. The company's link untouched. (b) The typo edits the one address
  row in place (no new rows, no dates change; both parties fixed at once, since they share
  it): it was never true, a wrongly stored fact. The move is a real change in time, so the
  old link is ended and a new one added, keeping history. Full: purposes on the links,
  Gil Reformas BILLING, Tomás's post GENERAL (or HOME) on his old link thru 2027-05-01 and on the new link from 2027-05-01;
  (c) the move ends Tomás's purpose with his link and starts it on the new one; the
  company's BILLING untouched; the typo touches no purpose.
- **Q6 graded 2026-11-18 (short, maintenance): move vs typo stays 4.** (a) two contact
  mechanisms, Calle Luna (shared) and Calle Río 2; Tomás → Calle Luna from 2026-01-01 thru
  2027-05-01, Gil Reformas → Calle Luna from 2026-01-01, open, Tomás → Calle Río 2 from
  2027-05-01 ✓ cold. The postal address subtype unnamed ~. (b) the typo edits the address
  row in place, a wrongly stored fact; the move ends the old link and adds a new mechanism
  and link ✓ cold. Unsaid ~: since the row is shared, the one edit fixes it for Tomás's old
  link and the company at once, with no dates touched.

### 2026-11-21: question round, pending (wording in `docs/round-2026-11-21.md`; order in TODO)
- **Q6 key (communication event + roles, maintenance; Seguros Delta, last 4 on 11-08).**
  (a) `communication_event`: started 2027-03-03 10:00, ended 10:15, medium PHONE
  (`contact_mechanism_type_id`), status EVENT_COMPLETED, the relationship (Seguros Delta's
  customer relationship with Panadería Trigo) optional, a note. `communication_event_role`:
  Nuria CALLER, Pedro CALLEE (the people, not their companies). `communication_event_purpose`:
  SALES_FOLLOW_UP. (b) Any two: events of other media need other roles (sender, recipient,
  cc; organizer, attendees), so more columns per medium; a meeting has any number of
  attendees; one party may hold two roles; the rule of which roles fit which medium
  (`valid_contact_mechanism_role`) becomes data, not columns. Full: (c) a second event,
  EMAIL, 2027-03-03 11:00, SALES_FOLLOW_UP (or a quote purpose), roles Nuria SENDER, Pedro
  RECIPIENT, Ana CC.

### 2026-11-21: round 2026-11-21 Q6, communication event maintenance (Seguros Delta; key above)
- (a) Started 10:00, ended 10:15 ✓; the customer relationship Panadería Trigo → Seguros
  Delta as context ✓. Roles: Nuria CALLER, Pedro CALLEE, the people, not their companies ✓.
  Purpose row ✓, written as free text "follow up on the quote" ~ (the type is
  SALES_FOLLOW_UP; free text goes in its description). ✗ No medium on the event: PHONE,
  `contact_mechanism_type_id`, the event's "occurs via". ~ No status (EVENT_COMPLETED); the
  status and the purpose type were also left off on 11-08.
- (b) Many callees, any number of participants ✓; other media need other roles, and the
  roles valid per medium are rows ✓ (named the medium here, missed it in (a)).
- Row: communication event + roles 4 → 3 (maintenance slip; ~65%: the roles, the core, are
  cold; three of the event's own columns are not). Back in the gap pool.

### 2026-11-22: question round, pending (wording in `docs/round-2026-11-22.md`; order in TODO)
- **Q5 key (communication event retest: the event's own columns; Agencia Viento).** (a)
  `communication_event`: started 2027-04-09 16:00, ended 16:40, **medium FACE_TO_FACE**
  (`contact_mechanism_type_id`), **status EVENT_COMPLETED**, the relationship (Agencia
  Viento's customer relationship with Hotel Brisa) optional, a note.
  `communication_event_purpose`: **MEETING** (a type row; "plan the summer campaign" its
  description). (b) The call: medium PHONE, its own start and end on 04-10, its purpose
  type (not MEETING; a follow-up or thanks), and its roles CALLER and CALLEE where the
  meeting has ORGANIZER and ATTENDEE. Status (completed) and the relationship can stay the
  same. Full: (c) meeting: Carla ORGANIZER, Luis ATTENDEE; call: Carla CALLER, Luis CALLEE
  (the people, not their companies).
- **Q6 key (case and work effort, maintenance; Telecom Ría; last 4 on 11-08).** (a)
  `communication_case`: description "internet down at Bar Puerto", start 2027-02-02, a
  status (open, then closed). `communication_case_role`: Marta OWNER, Bar Puerto (or the
  person who called) CUSTOMER / interested party. The call and the e-mail are events, each
  with its `communication_case_id` (an optional FK on the event: "part of"). (b) A
  `work_effort` for the router replacement, joined to the call through
  `communication_event_work_effort` (call → effort), not an FK on the work effort (the
  11-04 miss). One event can lead to several efforts, one effort answer several events.
  Full: (c) the effort answers events, not a case: several events (call, e-mail) can link
  to it, and an effort can come from an event that belongs to no case.

### 2026-11-22: round 2026-11-22 Q5, communication event retest (Agencia Viento; key above)
- Cold: no talk on events this round.
- (a) Started 04-09 16:00, ended 16:40 ✓; **medium "in person"** ✓ (FACE_TO_FACE, 11-21's miss
  fixed); **status complete** ✓ (EVENT_COMPLETED, first time given). Purpose "planning" ~:
  a bare label, not clearly a type row (MEETING in our seed; PLANNING would pass as a type
  the business adds, if named as one). Unasked: roles typed "in person meeting" for both ✗
  (that's the medium; the roles are ORGANIZER and ATTENDEE), not graded.
- (b) The medium ✓, a separate event ✓; the purpose and the roles (CALLER, CALLEE for
  ORGANIZER, ATTENDEE) differ too, unsaid ~. The user raised grouping both events in a case:
  feedback held, Q6 tests the case.
- Row: communication event + roles stays 3 (~55%: medium and status cold ✓; the purpose type
  missed for the third round, the roles confused with the medium, (b) half).

### 2026-11-22: round 2026-11-22 Q6, case and work effort maintenance (Telecom Ría; key above)
- Not fully cold: the user raised grouping events in a case in Q5 (b); the feedback was held,
  so nothing was taught. Graded as cold.
- (a) The case: description, start 02-02 ✓; no status ~ (open, then closed once fixed). Roles:
  Marta OWNER ✓, Bar Puerto the interested party ("to whom the problem belongs") ✓. The call
  and the e-mail joined through a "communication-case-event" table ✗: an event is part of at
  most one case, so it's an optional FK on the event (`communication_case_id`); a junction
  lets one event sit in two cases. "All events get linked to the case" ✓.
  `communication_event_work_effort` linking the replacement to the call ✓ (the 11-04 FK on
  the work effort not repeated); the work effort itself not written as a row ~.
- (b) The replacement is a work effort joined to the call ✓. The why half: "many work efforts
  per event" is one-to-many and an FK on the effort would do; the junction is there because
  it's many to many: one effort can also answer several events (the call and the e-mail).
  "Work effort carries the link" ~ (the junction row carries it).
- Row: case and work effort 4 → 3 (maintenance slip; ~55%: the case, its roles and the
  effort through the junction cold; the event-to-case cardinality and the junction's why
  wrong). Back in the gap pool.

### 2026-12-02: question round, pending (wording in `docs/round-2026-12-02.md`; order in TODO)
- **Q4 key (the communication event retest: the purpose a row on a type, the medium apart
  from the roles, what differs; Clínica Lirio).** (a) `communication_event`: started
  2027-05-06 10:00, ended 10:10, medium **PHONE** (a column, `contact_mechanism_type_id`),
  status EVENT_COMPLETED, the patient relationship as context (optional). Roles: Eva
  **CALLER**, Jorge **CALLEE**. Purpose: a `communication_event_purpose` row pointing at a
  purpose type (a reminder type; the name isn't graded, the shape is: no free text). A role
  typed as the medium ✗ (11-22). (b) A new event row: its own start (no end needed), medium
  EMAIL; the roles change with the medium: Eva SENDER, Jorge RECIPIENT; a new purpose row on
  the new event, the same type. Same people, same context.
- **Q5 key (the case retest: the event's FK to its case, the event-to-effort junction and
  its why, the case status; Seguros Olmo).** (a) Both events carry
  **`communication_case_id`** → the case (a column on the event, no junction). Case status
  **CASE_OPEN** today. `communication_event_work_effort`: call → adjuster's visit, call →
  plumber's report, e-mail → adjuster's visit (three rows). (b) An event belongs to one case
  at most, so the FK sits on the event; events and efforts are **many to many** (one call
  booked two jobs, the visit is fed by two events), so they need a junction. Full: (a) also
  case roles: Iván OWNER, Panadería Trigo CUSTOMER; (c) the case's status becomes
  CASE_CLOSED (no thru date); the payment's events, if any, join the case.

### 2026-12-02: round 2026-12-02 Q4, communication event retest (Clínica Lirio; key above)
- Cold. (a) Started 2027-05-06 10:00, ended 10:10 ✓; medium PHONE on the event, apart from
  the roles ✓ (11-22's medium-as-role fixed); Eva CALLER, Jorge CALLEE ✓; the purpose a row
  typed "reminder" with a description ✓ (shape graded, not the name). No status ✗:
  EVENT_COMPLETED ("the call is done"); 11-22 had it, 11-21 didn't. (b) Medium EMAIL ✓,
  roles SENDER and RECIPIENT ✓; that the e-mail is a new event row (its own 7 May start, its
  own status) with its own purpose row of the same type, unsaid ~. Stays 3.

### 2026-12-02: round 2026-12-02 Q5, case and work effort retest (Seguros Olmo; key above)
- Cold. (a) The case reached by a column on the event, one case at most ✓ (11-22's junction
  fixed); efforts through a junction ✓. But written as rules, not the scenario's rows: both
  events with the case's id, and three junction rows (call → visit, call → report, e-mail →
  visit) ~. The case's status asked, the event's given ("a column on the event") ✗: the
  case's is CASE_OPEN, a column on the case. (b) One case per event ✓; "a work effort is
  shared" gives one side only: the call also booked two jobs. With only one side a column
  would do; both sides make it many to many (11-22 gave the other side only) ~. Stays 3.

### 2026-12-02: card 3 warm-ups (`docs/warmup-2026-12-02-card3.md`; ungraded, rows don't move)
- Warm 1 (the map; Paquetería Colibrí), cold (card closed). (a) The address row and its links to Guadalajara,
  Jalisco and Mexico ✓. The postal code put on the address ✗: 44100 is a POSTAL_CODE
  boundary, linked like the city. The address keeps only the street part. (b) The
  within rows right ✓ (Guadalajara in Jalisco, Jalisco in Mexico and in Occidente, Colima in
  Occidente); 44100 in Guadalajara missing. (c) The idea ✓ (Occidente holds Jalisco, so
  everything under Jalisco is found), but walked through "the facility association": it's
  `geographic_boundary_association`, climbed at any depth by the `geographic_boundary_ancestor`
  view, then `postal_address_boundary` to the address. Facility vs boundary: the card's split.
- Warm 2 (the floor plan; Hospital Ceiba), cold. (a) The tree ✓ (campus, building, floor 3,
  room 305, each with its one parent); Torre B written as a second Torre A (a slip). "Ancestor"
  for the parent column: it holds the direct parent only. (b) Nube LESSEE of floor 3, from
  2027-02-01 thru the exclusive 2029-02-01 ✓, MANAGER of room 305 ✓ (USER also fair). The
  hospital's OWNER row given Nube's start date: its own start isn't stated, and it predates
  the lease ~. (c) Room 305's phone through `facility_contact_mechanism` ✓. The address put in
  a "postal-address-facility" table ✗: a postal address is a contact mechanism (Fig 2.10), so
  the campus reaches it through the same `facility_contact_mechanism` as the phone.
- Warm 3 (the two nestings), cold. (a) One column = one parent, the association gives many ✓;
  the rows not written ~ (44100 within Guadalajara, 44100 within Zapopan: two association
  rows). (b) One parent ✓, but "not necessarily physical, logically" ✗: it is physical
  containment (room 305 sits in one floor, in one building); room 305 not used. (c) One case ✓
  (a building facing four streets: several addresses, one column). The second missed: room
  305's phone, a mechanism that isn't a postal address, has no place in an address column.
- Warm 4 (both at once; Festival Marea), cold. (a) No drawing; the tables only implied by the
  rows ~. (b) Mazatlán within Sinaloa ✓; the stages under the site ✓; the city OWNER and
  Festival Marea LESSEE of the site ✓; the site's mailing address through
  `facility_contact_mechanism` ✓ (Warm 2's miss fixed). Playa Azul made a boundary ✗: the
  beach is the place, so it's the site facility (named "music festival": the festival is a
  party, not a place). Nothing then ties the site to Mazatlán but its address, and
  Av. del Mar 500 has no `postal_address_boundary` row ✗. The tent's parent Escenario Sol ✗:
  "behind" isn't "inside", so its parent is the site. The satellite phone missing ✗. Sonido
  Ola MANAGER where the text says uses (USER) ~; no dates on any role, though the lease and
  the use are each March ~. (c) The nesting lost ✓ (stages and tent have no address); the
  first fact lost, the beach being somewhere else than its mailing address, not named ~.
- Warm-ups overall: cold and solid on the boundary climb, facility trees, owner and lessee
  rows, and (by Warm 4) the address as a facility's contact mechanism. Watch: the postal
  code put on the address; containment read as nearness or logic (Warm 3's "not physical",
  Warm 4's tent behind the stage); a place made a boundary; facility roles undated; the
  phone forgotten twice in four. Candidate traps for card 3: a place named as a boundary; a
  parent by nearness, not containment.

### 2026-12-03: question round, pending (wording in `docs/round-2026-12-03.md`; order in TODO)
- **Q3 key (the communication event retest: the status, the medium, roles by medium;
  Gimnasio Roble).** (a) `communication_event`: started 2027-09-08 18:00, ended 18:20, medium
  **FACE_TO_FACE** (a medium with no contact mechanism), status **EVENT_COMPLETED** (any
  sensible name, but a status must be there), the member relationship as context
  (optional). Roles: Marta **ORGANIZER**, Pablo **ATTENDEE** (CALLER/CALLEE ✗: roles follow
  the medium). Purpose: a `communication_event_purpose` row on a type (training review; the
  shape is graded, not the name). (b) The same row, booked: on 1 Sep its status was
  **EVENT_SCHEDULED**, start 18:00 planned, no end; on 8 Sep the status became COMPLETED and
  the end was filled. One event, not two: the booking isn't a second conversation. The
  status a column on the event (card 4), not a dated status row.
- **Q4 key (the case retest: rows not rules, the case's own status, the junction from
  both sides; Inmobiliaria Faro).** (a) Three events, each with **`communication_case_id`**
  → the leak case: the 12 Apr e-mail, the 13 Apr call, the 15 Apr e-mail. Case status
  **CASE_OPEN** (a column on the case, not the event's status). `communication_event_work_effort`:
  call → repair, call → painting, 15 Apr e-mail → painting (three rows); the 12 Apr e-mail
  joins no job. (b) An event belongs to one case at most, so a column on the event will do.
  Event to job is many to many, **both sides** from this scenario: the call booked two jobs,
  and the painting is fed by two events; a column on either side would hold only one. Full:
  (a) case roles: Luis OWNER, Ana CUSTOMER (or REPORTER); (c) a new PHONE event 22 Apr, case
  id set, Ana CALLER, Luis CALLEE (or whoever answered), status COMPLETED; the case's status
  becomes CASE_CLOSED; the painting's own status is the work effort's (Ch 6).

### 2026-12-03: round 2026-12-03 Q3, communication event retest (Gimnasio Roble; key above)
- Cold. (a) Started 2027-09-08 18:00, ended 18:20 ✓; medium FACE_TO_FACE ✓; status
  completed ✓ (missing 11-21 and 12-02, now there unprompted). Roles ORGANIZER and ATTENDEE,
  the in-person pair, not CALLER/CALLEE ✓; but Pablo ORGANIZER, Marta ATTENDEE ~: Marta
  booked and runs the meeting. Blame about 60/40 the user's: (a) only said she "meets" him,
  (b) said she booked it. Purpose a row on a type (review) ✓. (b) The status moved from
  booked to completed ✓ (one event, implied by "the status changed"); the end time filled
  on 8 Sep unsaid ~. 3 → 4, with a watch on who wears which role.

### 2026-12-03: round 2026-12-03 Q4, case and work effort retest (Inmobiliaria Faro; key above)
- Cold. (a) Rows, not rules ✓ (12-02's miss): the three events each with case id 1 ✓
  (statuses and media right, unasked); `communication_event_work_effort`: call → repair,
  call → painting, 15 Apr e-mail → painting ✓, the 12 Apr e-mail on no job ✓. Case row: its
  own status, "incomplete" (open; status names aren't graded) ✓, start 12 Apr ✓.
  (b) Both sides ✓ (12-02 gave one): an event can book several efforts and an effort can be
  fed by several events, so a junction; an event sits in one case at most, so a column ✓.
  Not tied back to this scenario's rows ~ (the call's two jobs, the painting's two events).
  3 → 4.

### 2026-12-03: second round, pending (wording in `docs/round-2026-12-03b.md`; order in TODO; Q1–Q5 in the Ch 4 log)
- **Q6 key (facility vs postal address, at 1; Logística Cumbre).** (a) `facility` rows: the
  Monterrey centre (a site, no parent; WAREHOUSE or a new SITE type ~), Nave 1 and Nave 2
  **BUILDING** part of the centre, C-1 **ROOM** part of **Nave 2** (one parent each, by
  containment). `facility_role`: Logística Cumbre **OWNER** of the centre, from a date;
  Frutas Norte **LESSEE** (renter) of **C-1**, from 2027-04-01, thru **2028-04-01**
  (exclusive). (b) Two `postal_address` rows (Av. Industrial 400, Calle 5 No. 12), each a
  `facility_contact_mechanism` row on the **centre**, dated; extension 204 a phone
  `contact_mechanism` on **C-1** through `facility_contact_mechanism`. A column holds one
  address, so the dock gate has nowhere to go, and C-1 has a phone but no address: places
  and addresses are many to many. A purpose on `facility_contact_mechanism` isn't in the
  model (mail vs dock in the text ~). Full: (c) containment, not size: a place sits in
  the place it's physically inside.
- **Q7 key (geographic boundary, at 0; Seguros Brisa).** (a) `postal_address` (Calle Real 10,
  the street part only, a contact mechanism). `geographic_boundary` rows typed: 28230
  **POSTAL_CODE**, Las Rozas and Majadahonda **CITY**, Comunidad de Madrid **STATE** (or
  PROVINCE ~), Spain **COUNTRY**, Noroeste **SALES_TERRITORY**. `postal_address_boundary`:
  the address → 28230 and → Las Rozas (→ Comunidad and Spain too ✓, direct links allowed).
  `geographic_boundary_association` (within → in): 28230 → Las Rozas, 28230 → Majadahonda,
  Las Rozas → Comunidad, Majadahonda → Comunidad, Comunidad → Spain, Las Rozas → Noroeste,
  Majadahonda → Noroeste. City, code or country as columns on the address ✗. (b) It walks up
  from the address's boundaries through the associations at any depth (the
  `geographic_boundary_ancestor` view): Las Rozas → Noroeste. Because 28230 sits in two
  towns, going up from the code alone says "Las Rozas or Majadahonda": the direct link to
  Las Rozas is the only row that says which town. (Here both reach Noroeste, so the report
  works either way; a per-town report wouldn't.) Full: (c) one parent column can't put
  28230 in two towns, nor Las Rozas in both Comunidad de Madrid and Noroeste.

### 2026-12-04: round 2026-12-03b Q6, facility vs postal address (Logística Cumbre; key above)
- (a) Facilities: the centre, Nave 1 and Nave 2 inside it, C-1 inside Nave 2 ✓ cold, by
  containment (the old "nesting by size" trap gone); "ancestor" for the parent ~; no facility
  types (BUILDING, ROOM) ~. Roles: Cumbre owner, Frutas Norte lessee ("renter", the word
  forgotten ~), but neither says which facility (the centre, C-1) and no dates on the lease
  ✗ (from 2027-04-01, thru 2028-04-01, exclusive; asked for).
- (b) Two postal addresses ("calle 15" for 5, slip) and the phone, each on its facility
  through `facility_contact_mechanism` ✓: the centre twice, C-1 once. Purposes added
  (shipping, entrance, calling) ~: the link has no purpose in the model, and the mail
  address isn't shipping. No dates on the links ~. Why no column: "an address isn't a
  place" and "one address on several facilities" ✓ in part; the scenario's own case missed:
  the site has two addresses (one column holds one) and C-1 has a phone but no address ~;
  the "mechanisms hanging from the address" argument muddled. Facility vs postal address
  1 → 3.

### 2026-12-04: round 2026-12-03b Q7, geographic boundary, cold (Seguros Brisa; key above)
- (a) The address row, the boundaries typed (postal code, town, state, country, territory ✓;
  town for CITY, territory for SALES_TERRITORY ~). Associations: 28230 in Las Rozas **and**
  Majadahonda ✓, Las Rozas in Madrid and in Noroeste, Majadahonda in Noroeste, Madrid in
  Spain ✓ cold: many parents used right ("28220" for 28230, slip; Majadahonda in Comunidad
  de Madrid missing ~). The address linked to 28230 only ✗: no direct link to Las Rozas.
- (b) A recursive view walks the associations at any depth, from the territory down to the
  addresses ✓ cold. Why link the address to Las Rozas too: not answered ✗ (28230 sits in
  two towns, so going up from the code says "Las Rozas or Majadahonda"; only the direct
  link says which), consistent with (a). Geographic boundary 0 → 3.

### 2026-12-07: question round, pending (wording in `docs/round-2026-12-07.md`; order in TODO)
- **Q1 key (role vs classification, at 3; Imprenta Nube, Papelería Sol).** (a)
  Classifications: woman-owned and small. Roles: supplier and distributor. One
  `party_classification` row, e.g. Sol → `WOMAN_OWNED` (a `party_type` row, under
  MINORITY), from 2019-01-01 (any start in 2019 passes), thru null; or `SIZE_SMALL`. One
  `party_role` row, e.g. Sol → `SUPPLIER` from 2027-03-01, or `DISTRIBUTOR` from
  2027-09-01 (thru null). A role written as a classification, or the reverse ✗; free text
  where the type row belongs ✗. Bonus ✓: the relationship rows (a supplier relationship
  from Sol's SUPPLIER role to our INTERNAL_ORGANIZATION role, a distribution channel one
  from DISTRIBUTOR), not asked. (b) The test: a role is something the party does **toward
  another party** (it supplies *us*, distributes *for us*), so it can be one end of a party
  relationship and take part in transactions; a classification describes the party on its
  own and **points to no one** (woman-owned is true whoever deals with Sol). What breaks:
  SUPPLIER as a classification can't be an end of a relationship (from and to are role
  rows), so "who supplies whom, since when, at what priority" has nowhere to live, and the
  rules that need a standing role (a purchase order needs a SUPPLIER) can't find it;
  WOMAN_OWNED as a role would need a counterparty it doesn't have. Any one concrete break
  with the reason ✓. Full: (c) Sol's DISTRIBUTOR role, our INTERNAL_ORGANIZATION role and a
  `party_relationship` (DISTRIBUTION_CHANNEL type) from 2027-09-01 between the two role
  rows; the relationship is the row that points at another party (Galicia, if kept, a
  geographic note or a later concern, not a role).

### 2026-12-07: round 2026-12-07 Q1, role vs classification retest (Imprenta Nube; key above)
- (a) Sorted right: woman-owned and small business classifications, supplier and
  distributor the other kind ✓ cold. The other kind called "party type": in the model
  `party_type` is the classification list and `role_type` the roles ✗ (said the opposite
  of what was meant). No rows written (party, type, dates; the dates were given) ✗.
- (b) Test: "independent of our business or given with respect to what we do" ~, close to
  the key (a role faces another party) but tied to us, not to any counterparty; the
  relationship ends (from and to are role rows) not named. What breaks: rules hang on the
  role (supplier, sales orders), so moving SUPPLIER to a classification breaks them ✓; the
  woman-owned-as-role half muddled ~.
- Stays 3.

### 2026-12-07b: question round, pending (wording in `docs/round-2026-12-07b.md`; order in TODO)
- **Q5 key (geographic boundary, at 3; Mensajería Rayo, Clínica Pinar).** (a) Boundary rows,
  typed: **29630** (POSTAL_CODE), **Villanueva** and **Robledo** (CITY), **Málaga**
  (PROVINCE). Associations: each town inside Málaga; 29630 inside both towns (or inside
  Málaga). Address links (`postal_address_boundary`): Calle Olmo 4 → **29630** AND Calle
  Olmo 4 → **Robledo** directly. Linked to the code only ✗ (the 12-03b miss). Free-text
  town on the address ✗. (b) Walking up from 29630 gives two towns: we can't tell which
  one the clinic is in, so anything by town (delivery zones, a town's tax or price, "all
  customers in Robledo") is wrong or double-counted. Full: (c) every address with a
  boundary whose ancestors (the recursive view) include Málaga, one row per address
  (distinct, since it reaches Málaga by two paths).

### 2026-12-07: round 2026-12-07b Q5, geographic boundary retest (Mensajería Rayo; key above)
- (a) Four boundaries typed (29630 postal code, Villanueva and Robledo towns, Málaga
  province) ✓; the address linked to 29630 and directly to Robledo ✓ cold (the 12-03b
  miss fixed). The `geographic_boundary_association` rows (towns inside Málaga, 29630
  inside both towns) not written ~, only implied in (b); the question said "boundary rows",
  which could read as the boundaries only, so the blame is shared.
- (b) From the code alone, the walk can't tell which town the address is in; the direct
  link settles it ✓. The harm stated as "can't tell", not as a concrete consequence (a
  town's delivery zone, tax or customer count wrong or doubled) ~.
- 3 → 4.


### 2026-12-08: question round, pending (wording in `docs/round-2026-12-08.md`; order in TODO)
- **Q4 key (role vs classification; Editorial Pino, Gráficas Ola, Librería Sur).** (a) Four
  rows, each naming its table: `party_role` (Ola, **SUPPLIER**, from 2025-01-01, thru
  null); `party_classification` (Ola, **SIZE_MEDIUM** under SIZE, from a date: when it was
  classified, any sensible date passes); `party_role` (Sur, **DISTRIBUTOR**, from
  2026-03-01); `party_classification` (Sur, **WOMAN_OWNED**, from a date). The
  classification list is `party_type`, the roles' list `role_type`: a role labelled
  "party type" ✗ (the 12-07 miss). Our own roles and a `party_relationship` (Pino as
  customer, Ola as supplier) pass as a bonus, not required. No from date on a row ~.
  (b) Medium-sized and woman-owned stay true: they describe the party alone, relative to
  no one (classifications). Supplier and distributor end: they exist only facing another
  party (us), so their thru dates (and the relationship's) close. Full: (c) a new
  `party_role` (Ola, DISTRIBUTOR, from 2027-09-01) beside the SUPPLIER row, untouched;
  the classification unchanged.

### 2026-12-08: round 2026-12-08 Q4, role vs classification retest (Editorial Pino; key above)
- Answer: publisher a party type, linked through party_classification (us, a bonus);
  printing = role type SUPPLIER, the link in party_role, from 1 Jan 25, thru null;
  medium-sized a party type through party_classification, from 1 Jan 25; distributing =
  role type DISTRIBUTOR in party_role, from 1 Mar 26, thru null; woman-owned a party type
  through party_classification, from 1 Mar 26. (b) A role means nothing without its
  counterpart (a supplier to whom); party types hold independent of a who and take no
  part in a relationship, so woman-owned and medium-sized outlive the relationship with us.
- Grade: rows and tables ✓ cold, party_type the list and party_classification the link,
  role_type and party_role ✓ (12-07: "party type" for roles, no rows); dates ✓; (b) ✓.
  ~: no row names its party (Ola, Sur), the sentence carries it. **3 → 4.**

### 2026-12-08b: question round, pending (wording in `docs/round-2026-12-08b.md`; order in TODO)
- **Q1 key (person details; Academia Norte, Emma Clarke → Hale; untested row).** (a)
  `person_name` rows, each typed (`person_name_type`) and dated: LAST "Clarke" from her
  first record thru **2026-07-12** (exclusive); LAST "Hale" from 2026-07-12, thru null;
  FIRST "Emma" (a row too; optional to write). `marital_status`: SINGLE thru 2026-07-12
  (any earlier status passes; a sensible start date), MARRIED from 2026-07-12. A surname
  overwritten in a column, or no thru on the old name ✗. `citizenship` (Emma → the
  United Kingdom boundary, a COUNTRY, from a date); `passport` → that citizenship, number,
  issue 2022-03-03, expiration 2032-03-03 (the passport's own dates, not from/thru).
  (b) A passport is issued by a country to its citizen: it belongs to the citizenship,
  so a person with two citizenships holds a passport under each, and the country is
  read through the citizenship. Full: (c) a new citizenship (Ireland, from 2027-09-01)
  with its passport; the British rows untouched (dual citizenship, both current).
- **Q2 key (organization type; Asesoría Vela's clients; untested row).** (a)
  `organization.organization_type_id`, a leaf: Panadería Trigo **CORPORATION** (under
  LEGAL); Teruel council **GOVERNMENT_AGENCY** (LEGAL); the Gómez family **FAMILY**
  (INFORMAL); the supporters' club **OTHER_INFORMAL** (INFORMAL). A grouping row (LEGAL,
  INFORMAL) as a type ✗ (point at a leaf). (b) The subtypes have no attributes of their
  own, so a table each would hold nothing but a key; rows in a parent-typed hierarchy
  add a kind without a schema change. Cost: what differs by kind can't be enforced by the
  schema: `federal_tax_id_num` sits on `organization`, so an informal one can carry one
  (a data-quality query catches it); and a leaf type isn't enforced either. Full: (c) the
  data-quality query flags it; flag, not block (the book allows it, and a trigger or a
  legal subtype table would be the price).
- **Q3 key (priority and status types; Seguros Alba; untested row).** (a) Both on the
  `party_relationship` row (Alba's insurer role → the broker's role): Faro's relationship
  `priority_type_id` → **HIGH**; Prado's `status_type_id` → an on-hold status under the
  relationship status group (any sensible name passes: statuses are graded by shape). Not
  on the party (Faro may be low priority in another relationship) ✗ if put there. (b) The
  status says active/on hold while the thru date (2027-04-01 exclusive) says ended: the
  status is a current-value column that copies what the dates show. Believe the dates
  (the fact); the status is a convenience that goes stale. Full: (c) no: priority and
  status are current-value FKs with no history; "when and how long" needs a dated status
  table (as later chapters do).
### 2026-12-08: round 2026-12-08b Q1, person details, short, first test (Academia Norte; key above)
- (a) Surname "Emma Hale" and marital status "Married" written as current values on the
  person ✗: no typed, dated `person_name` rows (LAST Clarke thru 2026-07-12 exclusive,
  LAST Hale from it), no dated `marital_status` rows (SINGLE then MARRIED from
  2026-07-12). First and last name merged into one value. The passport as its own row
  with number, issue 2022-03-03 and expiry 2032-03-03 ✓ (its own dates), but linked to
  the person ✗ (it hangs off the citizenship; no citizenship row written).
- (b) ✗ Answered "why a separate dated row" (a new passport when the old expires), not
  "why under the citizenship" (a country issues it to its citizen; two citizenships, a
  passport under each; the country read through the citizenship). Said marital status
  can be overwritten because nobody tracks it ✗: the model keeps it dated.
- Person details **0 → 1** (the passport as a dated row of its own; the rest explained
  in feedback).

### 2026-12-08: round 2026-12-08b Q2, organization type, short, first test (Asesoría Vela; key above)
- (a) Company, government agency, family, social club: each a leaf ✓, none a grouping.
  Names shape-only for organization types (the user's call, today, on my recommendation):
  "social club" passes as a sensible INFORMAL leaf (the model's is OTHER_INFORMAL).
- (b) No attributes of their own, so a table per kind would hold only a key ✓ unprompted.
  ~ The cost given as nulls on a shared column, not the loss of enforcement (nothing stops
  an informal one carrying a tax id, or a grouping as the type; data-quality queries
  catch them). The gain (a new kind is a row, no schema change) not said.
- Follow-up: seven types (LEGAL over CORPORATION, GOVERNMENT_AGENCY; INFORMAL over TEAM,
  FAMILY, OTHER_INFORMAL); organization types added to card 1 (the user's call).
- Organization type **0 → 3**.

### 2026-12-08: round 2026-12-08b Q3, priority and status types, short, first test (Seguros Alba; key above)
- First "I don't know", then a guess. The user said the wording leaned on the answer: "our
  relationship with" points at the relationship. Fair: blame mostly the question's (~70/30).
- (a) Priority on the relationship, from a lookup of priorities (a number considered,
  dropped) ✓; Faro's relationship top priority ✓; a status on the relationship, Prado's on
  hold ✓. Faro seen as a distribution channel ✓ (unasked). Rows not written out ~ (roles
  at each end not named).
- (b) The thru date says ended, the status says on hold; believe the dates, the status
  went stale because someone forgot it ✓. ~ Said "believe the party_relationship table":
  the status is a column of that same row, so it's the thru date over the status column.
  Not said: the status is a current value with no history.
- Priority / status types **0 → 3** (right cold, but the wording leaned; a fresh scenario
  that doesn't say "relationship" for a 4).


### 2026-12-09: question round, pending (wording in `docs/round-2026-12-09.md`; order in TODO)
- **Q1 key (person details; Clínica Rivera, Claire Martin → Dubois; retest from 1).** (a)
  `person_name` rows, typed and dated: LAST "Martin" closed, thru **2027-01-15**
  (exclusive); LAST "Dubois" from 2027-01-15, thru null (her earlier Dubois period, before
  the marriage, may also be written as its own closed row; optional). `marital_status`:
  MARRIED thru 2027-01-15, DIVORCED from 2027-01-15. A value overwritten in place, a
  column on the person, or the old row left open ✗ (the 12-08b miss). (b) Two
  `citizenship` rows (Claire → France, Claire → Spain, each a COUNTRY boundary, from a
  date), and each `passport` → **its citizenship**: 19AB12345, issued 2019-06-10, expires
  2029-06-10 under the French one; PAA123456, 2024-02-02 to 2034-02-02 under the Spanish
  one. Why: a country issues a passport to its citizen, so the passport belongs to the
  citizenship; with two citizenships each passport is read with its own country, which a
  passport on the person can't say. A passport on the person ✗ (12-08b). Full: (c) the
  history (Martin before 15 Jan, Dubois after) and the name type; one column keeps only
  today's value and can't answer "what was she called when we billed her in 2026?".
- **Q6 key (party relationships; Editorial Brújula, Librerías Nogal; maintenance).** (a)
  Role rows: us INTERNAL_ORGANIZATION; Nogal **DISTRIBUTOR** from 2027-02-01 (under
  DISTRIBUTION_CHANNEL; AGENT ✗: Nogal buys and resells, it doesn't sell for us on
  commission); Marta CONTACT; Nogal as the organization she represents. Relationships:
  **DISTRIBUTION_CHANNEL_RELATIONSHIP** Nogal's DISTRIBUTOR → us, from 2027-02-01;
  **ORGANIZATION_CONTACT** Marta's CONTACT → Nogal (not → us), from 2027-02-01 or any
  sensible date. (b) The channel row gets thru **2027-08-01** (exclusive), the DISTRIBUTOR
  role closed the same day; a new CUSTOMER role for Nogal and a **CUSTOMER_RELATIONSHIP**
  Nogal's CUSTOMER → us from 2027-08-01. Why not retype: the row would say Nogal was a
  customer since February, losing the six months as a distributor and giving a false
  from date. Full: (c) her contact row gets thru 2027-10-01; Marta gets a CUSTOMER role and
  a CUSTOMER_RELATIONSHIP → us from 2027-09-30 or 10-01 (any sensible date).

### 2026-12-09: round 2026-12-09 Q1, person details, short (Clínica Rivera; key above)
- (a) Dated rows, old ones closed thru 2027-01-15 (exclusive) and new ones opened ✓ cold:
  the 12-08b overwrite fixed. Dubois and DIVORCED from "15 Jan 26" (typo for 27, not
  counted); Claire typed "surname" for FIRST ~. Names and marital status in one
  "personal-details" table, marital status as a type ~: two tables, `person_name` and
  `marital_status`, each with its own type list.
- (b) Each passport on the person with a citizenship/country attribute ✗ (second time):
  no citizenship rows, the passport not under its citizenship. The why argued a table of
  its own (nulls on other types), not why the citizenship ✗. Issue/expiry stored as
  from/thru with +1 day ~ (the passport's own dates, as printed).
- Person details **1 → 2** (the name/status half cold; the citizenship half missed twice).

### 2026-12-09: round 2026-12-09 Q6, party relationships, short (Editorial Brújula; maintenance)
- **Key corrected:** a distributor buys from us, so the CUSTOMER_RELATIONSHIP starts on
  2027-02-01 beside the channel (D22). In (b) only the channel ends (thru 2027-08-01); the
  customer row stays and nothing new is written. The key and the question both missed this.
- (a) Distribution channel DISTRIBUTOR → us ✓, and the customer relationship beside it,
  unasked ✓ cold. The contact written from Nogal's distributor role to Marta's CONTACT ✗:
  the arrow reversed (again, as on 11-08).
- (b) Changing the type loses the old fact; close the old row ✓. "A new row with the new
  relationship" ✗: their own (a) already had it (shared: the question implied a new row).
  Neither row nor date named ~.
- Party relationship **4 → 3** (the reversed contact).
- Follow-up in chat, the REC part of card 1 recalled: rollup unit → parent ✓; employment as
  employee → us ✗ (us → employee); contact → us ✗ (→ the organization they represent).

### 2026-12-10: question round, pending (wording in `docs/round-2026-12-10.md`; order in TODO)
- **Q1 key (party supertype; Hotel Balcón, Raúl Soto; retest from 3).** (a) One `party`
  (kind PERSON), one `person` on the same id, his name (a `person_name` row or rows), and
  two `party_role` rows **on that one party**: CUSTOMER (guest) from 2026-01-10, EMPLOYEE
  from 2027-03-01, both thru null (still a guest: CUSTOMER stays open). No party or person
  row ✗ (the 12-09b miss). The role name GUEST passes. (b) Any two that differ: the phone or
  name changed in one table and not the other (two answers); **nothing says the two rows are
  one person**, so counts and questions across them ("which employees are also guests?")
  fail; each new role needs a new table, its details copied again. Lost history alone ~
  (true, but not caused by the split). Full: (c) one person, no drift; still a schema change
  per role, no dates on a role, no organizations.
- **Q2 key (person details; Viajes Norte, Nadia Rossi; retest from 2).** (a)
  `marital_status`: SINGLE thru **2027-06-04** (exclusive; any start date), MARRIED from
  2027-06-04. Two `citizenship` rows: Nadia → Italy from 1990-08-20, Nadia → Argentina from
  2027-05-12. Two `passport` rows, **each → its citizenship**, number, issue and expiry as
  printed (not from/thru, no +1). A passport on the person, or one combined details table,
  ✗ (the 12-08b and 12-09 misses). (b) A country issues a passport to its citizen: no
  citizenship, no passport. Through the citizenship we get both the person and the country;
  a country column on the passport would repeat the fact and could contradict it. "To
  avoid nulls" ✗. Full: (c) the Argentina citizenship gets thru 2029-01-01; the row stays.
  The passport's printed dates don't change.
- **Q3 key (party relationship; Bodega Alcor; retest from 3).** (a) EMPLOYMENT **our
  INTERNAL_ORGANIZATION → Lucía's EMPLOYEE**, 2026-06-01; SUPPLIER_RELATIONSHIP Duero's
  SUPPLIER → our INTERNAL_ORGANIZATION, 2027-03-01; ORGANIZATION_CONTACT **Iker's CONTACT →
  Duero** (its SUPPLIER role), 2027-03-01 or any sensible date. The contact → us, or
  reversed, ✗ (the 12-09 miss). (b) Changes: Iker's contact row, thru **2027-09-01**
  (exclusive). New: ORGANIZATION_CONTACT Sofía's CONTACT → Duero from 2027-09-01. Stay: the
  supplier relationship and Lucía's employment. Editing Iker's row to Sofía ✗ (the history).
  Full: (c) his EMPLOYEE role and an EMPLOYMENT us → Iker from 2027-09-01; his party is
  reused, no relationship row is.
- **Q6 key (party role + role type; Estudio Palma, Cristales Roa; maintenance).** (a) Us:
  INTERNAL_ORGANIZATION from 2020-01-01. Roa: SUPPLIER from 2027-02-01 thru **2027-10-01**
  (exclusive); CUSTOMER from 2027-06-01, thru null. (b) The relationship's two ends **point
  at role rows** (foreign keys), so it can't exist without them; and a role says what a
  party is on its own, with its own dates, and can stand with no relationship or outlive
  one. Either half with a clear reason passes; the first alone ~. Full: (c) one value at a
  time, so supplier and customer can't both hold, and no dates.

### 2026-12-10: round 2026-12-10 Q1, party supertype, short (Hotel Balcón; key above)
- (a) One party, the person on the same primary key, FIRST and LAST name rows, CUSTOMER from
  10 Jan 2026 and EMPLOYEE from 1 Mar 2027, both open, on that one party ✓ cold (the 12-09b
  miss fixed). The party's kind (PERSON) and the names' from dates not written ~ (the dates
  weren't given).
- (b) Nothing links the rows that stand for one real Raúl ✓ cold; the phone in two places
  can disagree ✓ cold. A third, the old phone lost when changed ✓: a phone
  column keeps no history, and dated contact mechanism rows fix it. Claude first marked it
  wrong as not caused by the split; corrected by the user: the question asked what's wrong
  with the two tables, not with splitting.
- Party supertype **3 → 4**.

### 2026-12-10: round 2026-12-10 Q2, person details, short (Viajes Norte; key above)
- (a) Two citizenship rows, each dated, and each passport under its own citizenship, issued
  and expires as printed ✓ cold: the 12-08b and 12-09 miss fixed. Marital status in its own
  table ✓ (no combined details table this time). Only MARRIED written: SINGLE, closed thru
  2027-06-04, missing ✗. Slips, not counted: Argentina from 12 Aug for 12 May, the second
  passport expiring 2027 for 2037.
- (b) A citizenship is a fact of its own: it can exist with no passport, and one can have
  several passports over time ✓. Why under it and not on the person ~: the dependency (no
  citizenship, no passport) and the country read through it, unsaid.
- Person details **2 → 3**.

### 2026-12-10: round 2026-12-10 Q3, party relationships, short (Bodega Alcor; key above)
- (a) Employment us → Lucía's EMPLOYEE, supplier relationship Duero's SUPPLIER → us, both
  contacts CONTACT → Duero ✓ cold: the reversed contact of 12-09 fixed, and employment too.
- (b) Answered on the rows: Iker's contact closed thru 2027-09-01 (exclusive), Sofía's new
  from 2027-09-01, the other two left open ✓ cold. Not said in words, by choice.
- Party relationship **3 → 4**.

### 2026-12-10: round 2026-12-10 Q6, party role + role type, short (Estudio Palma; maintenance)
- (a) Our INTERNAL_ORGANIZATION from 2020-01-01, Roa's SUPPLIER and CUSTOMER on the one
  party, the customer open ✓ cold. The supplier's thru stored as 30 Sep, inclusive ✗ (1 Oct;
  Q3 had it right): logged on effectivity, as on 12-09b, not on this row.
- (b) The role says what a party is, the relationship what it is to us, so Roa could be a
  supplier without being ours ✓ cold; leaving the trade ends the role and the relationship
  both ✓ (unasked). The relationship's ends being foreign keys to the roles, unsaid ~.
- Party role + role type **holds 4**; effectivity stays 3.

### 2026-12-10: round 2026-12-10b Q1, priority and status types, short (Náutica Bruma; key above)
- (a) Two relationships, supplier and customer, Mistral's role → us, both dated ✓ cold. The
  engines' first place as a HIGH preference on the supplier product ~: a fair reading, since
  "for engines, before anyone else" also describes Ch 3's preference (Claude's wording). The
  berth's low priority and its hold written nowhere ✗: both are columns on the customer
  relationship.
- (b) "No" ✓, the reason ✗: "we have no client product table". The hold has a home (the
  relationship's status); it's a current value with no dates, so it keeps no history.
- Priority / status types **3 → 2**.

### 2026-12-10: round 2026-12-10b Q2, type / fact / rule layers, short (Teatro Luna; key above)
- (a) The rule table as allowed role + medium pairs ✓, the role types apart from the roles ✓
  (called "communication event types" ~), the event role as a row per contact ✓. Example rows
  not written ✗: the book's e-mail, phone and face-to-face roles recited, the text message
  absent. The communication event left out of what grows ✗. The medium read off the contact
  mechanism ✗ (the event points at the type itself), and the event said to hold the rule ✗
  (nothing links them; only the query does).
- (b) Not stopped; a data-quality query compares the event's role + medium with the rule
  pairs ✓ cold (the 10-08 slip gone). Why the insert passes (ATTENDEE exists) unsaid ~.
- Type / fact / rule layers **stays 3**.
- The user read "log a contact" as adding a phone contact, not contacting someone: a fair
  ambiguity (Claude's wording), so the event left out doesn't count. The score stays 3 on
  the missing rows and the medium. "The event has a rule table" read too strictly by Claude:
  the user put the rule in `valid_contact_mechanism_role`, right; also dropped.

### 2026-12-10: round 2026-12-10b Q3, organization type, short (Red Alma; key above)
- (a) The choir's tax id ✓ cold. The tax office's missing one called wrong ✗ (optional: not
  captured yet). Hilos Alba's LEGAL, a grouping and not a leaf, missed ✗. Why the database
  accepted them, not answered ✗.
- (b) Gain: columns of each kind's own that can be required ✓ (the enforcement, missed on
  12-08b). Lose: flexibility ✓ (a new kind as a new table, unsaid ~), and whatever points at
  organizations must point at every kind ✓ (beyond the key). Supertype + subtype tables as
  the hybrid ✓ unasked: NOTES' own alternative.
- Organization type **stays 3**.

### 2026-12-11: round Q1, priority and status types, short (Alarmas Tajo; key in docs/keys/round-2026-12-11.md)
- (a) Two relationships, supplier and customer, priority and status as columns on each ✓
  cold (the 12-10 miss fixed); the hold on the supplier row, no thru date ✓. The supplier's
  from date 2026 instead of 2025 (slip). The first draft had the rows swapped; the user
  fixed it alone after Claude explained two unclear sentences (Claude's wording).
- (b) Changing the status column loses the old value, with no way back ✓. First graded 3 for
  not saying why, or the 20 Nov step; the user pushed back, rightly: the why wasn't asked, and
  the lifting is the same change.
- Priority / status types **2 → 4**.

### 2026-12-11: round Q2, person details, short (Moda Cierzo, Vera Kim; key in docs/keys/round-2026-12-11.md)
- (a) SINGLE closed on 10 Jan 2026 and MARRIED from that day, two dated citizenships, XY12 on
  the Spanish one with its printed dates ✓ cold. The 12-10 miss (SINGLE unwritten) fixed.
- (b) Answered as if the country went on the person row (two countries, the person repeated,
  keys that must choose): good reasoning for that design, but the colleague's column was on the
  passport, where the person isn't repeated. The real risks (a passport with no such
  citizenship, the country kept twice) unsaid ~. "with a country column" was ambiguous
  (Claude's wording), so not counted against it.
- Person details **stays 3**.

### 2026-12-11: round Q3, subtype vs type row, short (Refugio Alud; key in docs/keys/round-2026-12-11.md)
- (a) A type row for each ✓, the satellite phone under the phone number kind ✓, the radio's own
  table with frequency and call sign ✓ cold. A subtype table for the satellite phone too ✗ (it
  has no column of its own), by a stated rule: "a new type earns a subtype table" ✗. The radio
  as a phone number kind ✗ (it's a new kind).
- (b) "No" ✓, though (a) did the same for both. Read as one shared table, its nulls as the
  cost ✓ (a fair reading); the rule that tells the two apart unsaid.
- Subtype vs type row **3 → 2** (the October gap back).

### 2026-12-12: round Q1, subtype vs type row, short (Paquetería Garza; key in docs/keys/round-2026-12-12.md)
- (a) WhatsApp: the existing telecommunications number table, a new type row, the number as a new row ✓ ("a new type for the mobile number": loose wording for a WHATSAPP type). Drone drop point: a new kind, its own subtype table with latitude, longitude and pad code ✓ cold. Party links with dates, purposes and the do-not-call flag added unasked ✓.
- (b) Own attributes earn a new kind and a subtype table; same attributes earn a type row on the existing table ✓ cold (the 12-11 slip fixed).
- Watch, not graded: the WhatsApp number is often the same digits as the mobile already on file; a second row with the same number is a duplicate to think about.
- Subtype vs type row **2 → 4**.

### 2026-12-12: round Q2, non-solicitation on the link, short (Clínica Rosal, Bombas Cauce; key in docs/keys/round-2026-12-12.md)
- (a) The e-mail as an electronic address, a dated party_contact_mechanism link each for Paula and Iván, non_solicitation_ind true on Iván's link only ✓ cold.
- (b) On Iván it would cover all his links; on the address it would silence Paula and anyone else on it ✓ cold, both halves (the 12-09b gap closed).
- Non-solicitation on the link **3 → 4**.

### 2026-12-12: round Q3, organization type, short (Cooperativa Lino; key in docs/keys/round-2026-12-12.md)
- (a) Row 1 wrong, LEGAL is the parent of the leaves and an organization points at a leaf ✓; row 3 fine, the tax id is optional ✓; rows 2 and 3 on leaves ✓, all cold.
- (b) Read the organization types as subtype tables sharing the id, "points to both?"; the user said they didn't know ✗. Taught: the types are rows of one organization_type table, LEGAL included (parent_type_id makes the hierarchy); the FK only checks the value exists there, so it can't tell a grouping from a leaf; keys kept simple, a data-quality query catches a type that has children.
- Organization type **stays 3** (the why to retest).

### 2026-12-13: round 2026-12-12 Q4, type / fact / rule layers, short (Fisioterapia Nácar; key in docs/keys/round-2026-12-12.md)
- (a) Rule layer: valid_contact_mechanism_role VIDEO_CALL + two role types ✓; fact layer: the communication_event row with the medium as its contact_mechanism_type_id ✓ and two communication_event_role rows ✓ cold. The event row written and the medium on the event, not on a mechanism (both 12-10b misses fixed). The VIDEO_CALL contact_mechanism_type row not listed as a set-up step, only used (~); its kind given as TELECOMMUNICATIONS_NUMBER (~: a video link is closer to an electronic address, or null like FACE_TO_FACE). CALLER / CALLEE where the scenario says organizes / attends: ORGANIZER / ATTENDEE exist (name; asked the user whether event role type names count). Status left null (~: not null in the schema, the event needs one). A case suggested unasked, worded as for Marta; the user meant the customer (Lucía) and said so: wording, not understanding. Event role type names graded from now on (the user's call); this one kept at 4.
- (b) The facts grow (events, roles, purposes), types and rules only for a new need ✓; the rule table guards through a data-quality query ✓ cold.
- Type / fact / rule layers **3 → 4**.

### 2026-12-13: round 2026-12-12 Q5, effectivity, short (Viveros Acebo; graded in Ch 3's log)
- Last day 31 May 2027 stored as thru 2027-06-01 ✓ cold (the 12-10 Cristales Roa slip fixed). Effectivity **3 → 4**.

### 2026-12-13: round 2026-12-13 Q1, person details, short, cold (Lavandería Brote, Ahmed; key in docs/keys/round-2026-12-13.md)
- (a) Two citizenship rows, Morocco from 1988-06-03 thru 2027-03-01 (the change on 1 Mar is that thru), France from 2020-09-01 open ✓ cold. Passports M77 and F12 with the printed dates ✓, but written with no citizenship: which citizenship each hangs on not shown ✗ (the row's core; said in general in (b)).
- (b) Read the colleague's design as dropping the citizenship table (the question said only "point at Ahmed directly, with a country column": blame shared, the wording didn't say the citizenship stays). Under that reading: citizenship dates lost ✓, the country repeated per passport ✓. Our design: a passport belongs to an existing citizenship and can't live without one ✓. Not said: with the citizenship kept, a passport from a country he isn't a citizen of goes in, and the country sits in two places that can disagree (M77 still "Morocco" after the citizenship ends).
- Person details **stays 3**.

### 2026-12-15: round Q1, person details, short, cold (Escuela de Vela Garbí, Leila; key in docs/keys/round-2026-12-15.md)
- (a) Both citizenships, each passport on its own one ✓; I58's issue date copied as 10 Mar ✗ (slip). Expiry read as the first day out: it's a printed fact, good on that day (taught).
- (b) The country in two places, no citizenship behind a passport, a country she isn't a citizen of ✓ cold. Person details **3 → 4**.

### 2026-12-15: round Q3, organization type, short, cold (Persianas Levante; key in docs/keys/round-2026-12-15.md)
- (a) LEGAL accepted since the key exists, COOPERATIVE rejected, only the leaf right ✓. (b) A data-quality query afterwards for rows pointing at a parent ✓; how it knows a parent (some row's parent_type_id) not said ~, taught. Organization type **3 → 4**.
