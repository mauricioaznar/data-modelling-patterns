---
name: reading-doc
description: Builds a phone-readable Claude Doc for one submodel (one card) at the start of its overview, so the user tunes in to the chapter before the points are discussed. Problem, tables, a worked example on the seed's real rows, the bad rows the checks catch, the points to review with a dropdown per point, and what to send back; then exports it as a PDF in docs/reading/ for offline reading. Use at the start of each submodel's overview, or whenever the user asks for a reading doc or walk-through doc for a card.
argument-hint: card N (or vN/NN submodel N)
---

# /reading-doc: a reading doc for one submodel

Why (the user's call, 2026-12-05): reading the chapter's model on paper first lets the user
tune in, then contribute to the points instead of only answering them. Models: the Ch 4
Agreements walk-through (https://claude.ai/artifact/VRppfYKghVrmofqBgzQc9F) and the card 17
doc (https://claude.ai/artifact/WMusWkSUbhMNbTUMeUeCGz).

## 0. Gather (read in slices, never whole files)
- The card's heading in `docs/cards.md` gives the chapter, submodel and figures.
- NOTES.md: the chapter's "The problem this pattern solves", the figures' transcriptions and
  Discussion, their "Design decisions (book → SQL)" slice, and the "Points to discuss" that
  belong to these figures (plus any later point that touches them).
- `schema.sql`: the submodel's `create table` blocks (awk by name).
- Real rows: `npm run db:rebuild`, then `npm run -s sql -- "<select>"` for one book example
  that runs through every table, and for the bad rows the Design decisions name.
- Decisions taken in earlier chapters that settle a point (e.g. Ch 4's point 15, one shared
  table per kind of lookup): say so in that point's row.

## 1. Birth the doc first
- Docs connector: the birth `batch` is the first doc call, with one `pending` block per
  section below. Title `Ch N <Submodel> walk-through · card N`. Then fill one section per call,
  telling the user in a line what's next.

## 2. Sections, in this order
1. **How to read this:** the order, which figures the card covers (named, not numbered), that
   every reading is Claude's own, the date conventions that matter here. Nothing is graded.
2. **The problem:** what the naive model does and the cases that break it (bullets), then
   what the chapter does instead, in two or three sentences. Name which later card takes over.
3. **The tables:** grouped (header, body, history…), each group a `Table | One row is |
   Example` table, then 2–4 bold-led bullets for the design choices. A type hierarchy with
   flags gets its own small table. End with **Where it plugs in** (earlier chapters).
4. **Worked example:** one book example followed through every table with the seed's real
   rows, in numbered steps. Mark what's ours (invented) versus the book's. Show at least one
   plan-versus-actual comparison or derived fact the model makes possible.
5. **What the checks catch:** `Bad row | Rule it breaks`, every deliberate bad row of the
   submodel.
6. **Points to review:** `# | Point | My reading (built) | The alternative | Your call`, one
   row per point, the call a dropdown (one enum: Keep my reading / Change it / Not sure,
   discuss), no option pre-picked. Plain words, one or two sentences a cell.
7. **Your turn:** send back the calls and comments; 3–5 "Did it click?" bullets (the main
   ideas, Understand level, ungraded: a shaky one becomes a candidate trap); the type lists
   with a `Count?` column (CLAUDE.md's type-names rule).

## 3. Rules
- Our own words, no book prose, no reproduced figures; name figures, don't number them.
- No questions on passages the user hasn't read (memory: reading pace): the doc teaches, the
  questions only ask what it just showed.
- Short sentences, specifics (ids, quantities, dates), tables over prose.
- Record the doc's link in CHANGELOG (**Built**) and in TODO's chapter line.

## 4. The PDF for offline reading (the user's call, 2026-12-05)
- Once every section is filled, export the tab: docs connector `export` with
  `format: "pdf"`, `paper: "a4"`. The result is too big for context and gets saved to a
  tool-results file: decode its `data.bytes_b64` with node into
  `docs/reading/vN-chNN-cardN-<slug>.pdf` (e.g. `v1-ch05-card17-shipments-items-status.pdf`).
- Look at it before sending: open the file in the browser pane
  (`file:///E:/projects/design-modelling-patterns/docs/reading/<name>.pdf`), screenshot the
  first page and the points table.
- Send it with `SendUserFile` (display `attach`) and commit it with the doc's CHANGELOG line.
- In the PDF the dropdowns print as empty boxes: the user marks their calls on paper or
  in the doc, whichever is to hand.
- Re-export when the doc changes before the user has read it.

## 5. After the user sends it back
- Read the doc's dropdowns and comments (`read` the table, `query` the comments).
- Then `/overview` §1 goes on as usual, one point per message, starting from the user's calls:
  a "Keep" with no comment can be confirmed briefly, a "Change" or "Not sure" gets the full
  discussion. Record outcomes in NOTES as §1 says.
