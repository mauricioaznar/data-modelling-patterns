# Warm-ups · card 3 · the map and the floor plan (started 2026-12-02)

Ungraded, outside the round of seven: no tracker rows move. Card open is allowed. One warm-up
at a time; answers in short bits, and feedback once you say you're done. Answers and feedback
go in the Ch 2 exercises log (`volumes/v1-all-enterprises/02-people-and-organizations/EXERCISES-log.md`)
as each warm-up finishes, so a half-done set picks up from the Status list.

## Status
- [x] Warm 1 · the map (Paquetería Colibrí)
- [x] Warm 2 · the floor plan (Hospital Ceiba)
- [x] Warm 3 · the two nestings, side by side (Colibrí and Ceiba again)
- [x] Warm 4 · both at once, from scratch (Festival Marea)

## Warm 1 · the map (Paquetería Colibrí)
Paquetería Colibrí, a parcel company, ships from a depot at Av. Juárez 120, postal code 44100,
Guadalajara, Jalisco, Mexico. Colibrí's sales team also has a territory called "Occidente",
which covers Jalisco and Colima.
- (a) **Apply:** write the rows that store the address and say which areas it lies in.
- (b) **Apply:** write the rows that put the areas inside each other.
- (c) **Understand:** a report wants "every address in Occidente". Which tables does it
  walk, and why does it find Av. Juárez 120 even though no row links that address to Occidente?

## Warm 2 · the floor plan (Hospital Ceiba)
Hospital Ceiba has a campus at Calle Roble 8 with two buildings, Torre A and Torre B. Floor 3 of
Torre A has room 305, the blood lab, with its own phone extension 305. The hospital owns the
campus. Laboratorios Nube rents floor 3 of Torre A from 2027-02-01 for two years, and runs
the lab.
- (a) **Apply:** write the facility rows, with what each one sits in.
- (b) **Apply:** write the rows for who owns, rents and uses what, with their dates.
- (c) **Apply:** write the rows that give the campus its address and room 305 its phone.

## Warm 3 · the two nestings, side by side
Postal code 44100 turns out to cross the line between Guadalajara and Zapopan. A colleague
says: "then let's give `geographic_boundary` a `part_of_boundary_id` column, the way
`facility` has `part_of_facility_id`."
- (a) **Analyze:** what does the colleague's column get wrong for 44100, and what rows does
  our model use instead?
- (b) **Analyze:** why is one parent column right for facilities? Use Ceiba's room 305.
- (c) **Evaluate:** the same colleague now wants `facility.postal_address_id` in place of
  `facility_contact_mechanism`. Name two Ceiba cases it can't store.

## Warm 4 · both at once, from scratch (Festival Marea)
Festival Marea runs each March on Playa Azul, in Mazatlán, Sinaloa. The beach has two stages,
Escenario Sol and Escenario Luna; the production office is a tent behind Sol with a satellite
phone. Festival Marea rents the beach from the city of Mazatlán, and Sonido Ola, a sound
company, uses both stages during the festival. The site's mailing address is the city's
tourism office, Av. del Mar 500.
- (a) **Create:** draw the tables you need and how they link (boxes and lines, no columns).
- (b) **Apply:** write the rows: places, areas, who does what where, and how to reach them.
- (c) **Evaluate:** which one fact here would a "facility is its address" model lose first?
