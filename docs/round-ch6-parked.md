# Question round · Ch 6, parked (short)

Scope: work effort only (Ch 6), one question per submodel, no maintenance.
**Parked 2026-12-22** until the chapter's overview (the user meant Ch 5): Ch 6 has no tracker rows yet and
its points to discuss are open, so the questions stay on what those points don't touch.
This file holds the wording only. The keys are in `docs/keys/round-ch6-parked.md`, so don't
open it before grading. The order and the ticks are in TODO. Every scenario is our own
system. The headers name the submodel, not the concept.

The short versions (the default for now) are the WhatsApp text, between the two lines below
(`*bold*` is WhatsApp's bold). The full versions follow, for when the user asks for one.

---

*Round, Ch 6 · 7 questions, short*
Every scenario is our own system. Answer in bits, by number (1a, 1b…), and say when you're done with each question. Write type names as you remember them.

*Q1 · Ch 6 · work requirements and roles*
(a) Apply · (b) Evaluate
We are Cuchillos Filo, a knife maker. On 3 May 2027 Lucía records that our grinder (fixed asset 12) needs repairing by 20 May. Óscar has to see that it gets done. On 10 May he goes on leave and Irene takes over from that day. Nobody has planned the repair job yet.
a) Write the rows.
b) A colleague says "just create the repair job on 3 May, the need and the job are the same thing". Right or wrong, and why?

*Q2 · Ch 6 · work effort generation*
(a) Apply · (b) Analyze
We are Gorras Alisio, a cap maker. Two needs are already recorded: need 71, 300 caps for our shop, and need 72, 200 of the same caps for a fair. We make them all in one job, planned for 500: 490 come out good and 20 are scrapped. Separately, a customer's order line (order 90, line 1) asks us to make 50 custom caps. That job is planned straight from the order, with no need recorded, and hasn't started.
a) Write the rows for the two jobs and what ties them to the needs and the order. Don't write the needs or the order.
b) A report adds up the good caps per need: 490 for the shop, 490 for the fair. What went wrong, and can the model say how many each one really got?

*Q3 · Ch 6 · work effort breakdown*
(a) Apply · (b) Evaluate
We are Carpas Poniente, we put up event tents. These efforts already exist: job 10, the wedding tent; job 11, the concert tent on the same field; task 20, level the field, done once for both jobs; task 21, raise the wedding tent; task 22, lay the wedding's cables. Tasks 21 and 22 are already tied to job 10. Task 21 can't start until the field is level, and task 22 goes on while 21 does. All of this was planned on 1 June 2027.
a) Write the rows that are missing.
b) It rains and the field has to be levelled again. A colleague changes the dates on task 20. What do we lose, and what would you write instead?

*Q4 · Ch 6 · assignments and time*
(a) Apply · (b) Evaluate
We are Arquitectura Cimbra, an architecture firm. Our employee Nuria joins the team of effort 300, the school drawings, on 1 March 2027, with no end date. Her timesheet for 1 to 15 March shows 5 hours on effort 300 (5 March, 9:00 to 14:00) and 2 hours on effort 310, a client meeting she was never assigned to (8 March, 16:00 to 18:00).
a) Write the rows. The efforts already exist.
b) A colleague wants each time entry to point at the assignment instead, "so nobody books hours on work that isn't theirs". What do we lose, and how do we catch those hours without it?

*Q5 · Ch 6 · rates*
(a) Apply · (b) Analyze
We are Traducciones Babel, a translation agency. We normally bill Elena's regular hours at €60, since 1 January 2027. She joins effort 500 on 1 March (assignment 7), and for that job we bill her at €80 an hour and pay her €35. From 1 June her pay on that job goes up to €38; what we bill stays the same. All regular hours.
a) Write the rate rows. She works 4 hours on the job on 10 June: what do we bill, and what does it cost us?
b) A colleague sees two billing rates in force for Elena on 10 June and says one is bad data. Right or wrong? When would two rates really be a mistake?

*Q6 · Ch 6 · inventory and fixed assets*
(a) Apply · (b) Analyze
We are Reformas Yeso, a renovation company. Job 610, plastering a house, uses 12 sacks of plaster from our warehouse stock (inventory item 44) and has our mixer (fixed asset 9) booked from 7 June 2027 through 9 June. Apart from that, Hugo took our laser level (fixed asset 15) on 1 June, for no job in particular, and lost it on 4 June.
a) Write the rows.
b) A colleague books the same mixer on job 611 from 9 June to 11 June, and also puts Hugo on both jobs that week. Does anything in the tables stop either one? Which is a mistake, and why only that one?

*Q7 · Ch 6 · standards and results*
(a) Apply · (b) Evaluate
We are Chocolates Ámbar. A large batch of dark chocolate normally takes 20 kg of cocoa and one tempering machine for 6 hours. Today's job 700 is one of those large batches: it used 23 kg from our cocoa stock (inventory item 61), and its bars went into stock as inventory item 62.
a) Write the rows: what's normal, and what happened today. Job 700 already exists.
b) A colleague changes the 20 kg to 23 "so it matches what we really used". Right or wrong, and why?

---

## Full versions

Each full version is the short one plus a third part.

- **Q1 (c), Apply:** Óscar comes back on 24 May and takes the repair over again. What rows
  change or appear?
- **Q2 (c), Evaluate:** a colleague adds a product column to the production run, "so we know
  what it makes". Where does the model already say it, and when would it have nothing to say?
- **Q3 (c), Analyze:** a colleague looks for everything that runs alongside task 22 by
  searching the rows where 22 is the "from". What can they miss, and why is that search fine
  for "what waits for task 20"?
- **Q4 (c), Apply:** Nuria leaves effort 300 after 14 March and comes back on 29 March, in
  the same role. What rows?
- **Q5 (c), Evaluate:** a colleague records the raise by changing 35 to 38 on the pay row.
  What breaks?
- **Q6 (c), Evaluate:** a colleague writes the 12 sacks against the product plaster, not the
  stock item. What can't we answer?
- **Q7 (c), Evaluate:** we always use tempering machine no. 3, so a colleague puts that
  machine on the standard. Right or wrong?
