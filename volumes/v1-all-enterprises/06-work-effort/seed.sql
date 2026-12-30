-- Vol 1, Chapter 6: Work Effort — seed data
-- Book tables with their ids where given; deliberate bad rows are marked DATA ERROR.

-- ============================================================
-- Fig 6.1 — Work requirement
-- ============================================================
-- ABC Manufacturing, Inc. makes the pens: the "created for" party of Table
-- 6.3, one of our internal organizations.
insert into party (party_id, party_kind) values
  (53, 'ORGANIZATION');

select setval(pg_get_serial_sequence('party', 'party_id'), (select max(party_id) from party));

insert into organization (party_id, organization_type_id, name) values
  (53, 'CORPORATION', 'ABC Manufacturing, Inc.');

insert into party_role (party_role_id, party_id, role_type_id, from_date, thru_date) values
  (80, 53, 'INTERNAL_ORGANIZATION', '1995-01-01', null);

select setval(pg_get_serial_sequence('party_role', 'party_role_id'), (select max(party_role_id) from party_role));

insert into requirement_type (requirement_type_id, parent_type_id, description) values
  ('PRODUCT_REQUIREMENT', null,               'Need for goods or services'),
  ('WORK_REQUIREMENT',    null,               'Need for work'),
  ('PRODUCTION_RUN',      'WORK_REQUIREMENT', 'Production run'),
  ('INTERNAL_PROJECT',    'WORK_REQUIREMENT', 'Internal project'),
  ('MAINTENANCE',         'WORK_REQUIREMENT', 'Maintenance'),   -- repairs too (NOTES, point 9)
  ('OTHER_WORK',          'WORK_REQUIREMENT', 'Other work');   -- ours: Ch 4's office cleaning fits none of the book's types

insert into deliverable_type (deliverable_type_id, description) values
  ('MANAGEMENT_REPORT', 'Management report'),
  ('ANALYSIS_DOCUMENT', 'Analysis document'),
  ('BUSINESS_METHOD',   'A new business method'),
  ('PLAN',              'Plan');

insert into deliverable (deliverable_id, deliverable_type_id, name, description) values
  (1, 'PLAN', '2002 Sales/Marketing Plan', null);   -- Table 6.2 prints 2001 (NOTES, point 3)

select setval(pg_get_serial_sequence('deliverable', 'deliverable_id'), (select max(deliverable_id) from deliverable));

insert into product (product_id, product_kind, name, introduction_date, uom_id) values
  (22, 'GOOD', 'Engraved black pen with gold trim', '1999-01-01', 'EA');

select setval(pg_get_serial_sequence('product', 'product_id'), (select max(product_id) from product));

insert into good (product_id) values (22);

-- Ch 5's assets get their acquisition dates; 5025 is Table 6.2's.
update fixed_asset set date_acquired = '1998-05-01' where fixed_asset_id = 1;
update fixed_asset set date_acquired = '1999-09-15' where fixed_asset_id = 2;
-- Fixed asset 3, the dock conveyor, is left undated: DATA ERROR (drawn mandatory, caught by a query).

insert into fixed_asset (fixed_asset_id, fixed_asset_type_id, name, date_acquired, date_last_serviced, date_next_service, production_capacity) values
  (5025, 'EQUIPMENT', 'Engraving machine #12', '1997-03-10', '2000-01-14', '2000-07-14', 400);   -- pens an hour

select setval(pg_get_serial_sequence('fixed_asset', 'fixed_asset_id'), (select max(fixed_asset_id) from fixed_asset));

-- Tables 6.1–6.2. 51245 and 51285 have no dates in the book: ours.
insert into requirement (requirement_id, requirement_origin, requirement_kind, requirement_type_id, description,
                         requirement_creation_date, required_by_date, quantity) values
  (50985, 'INTERNAL', 'WORK',    'PRODUCTION_RUN',   'Anticipated demand of 2,000 custom-engraved black pens with gold trim', '2000-07-05', '2000-08-05', 2000),
  (51245, 'INTERNAL', 'WORK',    'PRODUCTION_RUN',   'Anticipated demand of 1,500 custom-engraved black pens with gold trim', '2000-07-05', '2000-08-05', 1500),
  (51285, 'INTERNAL', 'WORK',    'PRODUCTION_RUN',   'Anticipated demand of 3,000 custom-engraved black pens with gold trim', '2000-11-20', '2000-12-20', 3000),
  (60102, 'INTERNAL', 'WORK',    'INTERNAL_PROJECT', 'Develop sales and marketing plan for 2002',                            '2000-10-15', '2000-12-15', null),
  (70485, 'INTERNAL', 'WORK',    'MAINTENANCE',      'Fix engraving machine',                                                '2000-06-16', '2000-06-18', null),
  -- ours, each with one mistake
  (70501, 'INTERNAL', 'WORK',    'MAINTENANCE',      'Service the packing line',                                             '2000-09-01', null,         null),   -- DATA ERROR: names no machine
  (70502, 'INTERNAL', 'WORK',    'PRODUCTION_RUN',   'Restock the pen display cases',                                        '2000-09-01', null,         200),    -- DATA ERROR: names no product
  (70503, 'INTERNAL', 'WORK',    'WORK_REQUIREMENT', 'Tidy the plant floor',                                                 '2000-09-01', null,         null),   -- DATA ERROR: typed with the grouping row
  (70504, 'INTERNAL', 'PRODUCT', 'PRODUCTION_RUN',   'Gold ink for the engraving line',                                      '2000-09-01', null,         20),     -- DATA ERROR: a product need typed as a production run
  (70505, 'INTERNAL', 'WORK',    null,               'Rewire the engraving bay',                                             '2000-09-01', null,         null),   -- DATA ERROR: a work need with no type
  (70506, 'INTERNAL', 'WORK',    'MAINTENANCE',      'Fix the gold-ink pump',                                                '2000-09-01', null,         null);   -- DATA ERROR: no work_requirement row below


-- Ch 4's work requirements get their type (NOTES, point 13: no one asset is 14 PCs).
update requirement set requirement_type_id = 'MAINTENANCE' where requirement_id in (24905, 34988, 50003);
update requirement set requirement_type_id = 'OTHER_WORK'  where requirement_id = 43005;

insert into work_requirement (requirement_id, product_id, fixed_asset_id, deliverable_id) values
  (50985, 22,   null, null),
  (51245, 22,   null, null),
  (51285, 22,   null, null),
  (60102, null, null, 1),
  (70485, null, 5025, null),
  (70501, null, null, null),
  (70502, null, null, null),
  (70503, null, null, null),
  (70505, null, null, null),
  (24905, null, null, null),   -- Ch 4's, now with their rows
  (34988, null, null, null),
  (43005, null, null, null),
  (50003, null, null, null);   -- Ch 4's dock door repair (its product row stays Ch 4's caught mistake)

insert into product_requirement (requirement_id, product_id) values
  (70504, null);

-- Ours, no mistake: one need for two trucks, split into a child per truck
-- (NOTES, point 13). The parent names no machine on purpose.
insert into requirement (requirement_id, requirement_origin, requirement_kind, requirement_type_id, description,
                         requirement_creation_date, required_by_date, quantity, part_of_requirement_id) values
  (70507, 'INTERNAL', 'WORK', 'MAINTENANCE', 'Repair the two trucks', '2000-09-01', '2000-09-30', 2,    null),
  (70508, 'INTERNAL', 'WORK', 'MAINTENANCE', 'Repair Truck #1',       '2000-09-01', '2000-09-15', null, 70507),
  (70509, 'INTERNAL', 'WORK', 'MAINTENANCE', 'Repair Truck #25',      '2000-09-01', '2000-09-30', null, 70507);

insert into work_requirement (requirement_id, product_id, fixed_asset_id, deliverable_id) values
  (70507, null, null, null),
  (70508, null, 1,    null),
  (70509, null, 2,    null);

-- ============================================================
-- Fig 6.2 — Work requirement roles
-- ============================================================
-- John Smith, Sam Bossman and Dick Jones, at ABC Manufacturing.
insert into party (party_id, party_kind) values
  (54, 'PERSON'),
  (55, 'PERSON'),
  (56, 'PERSON');

select setval(pg_get_serial_sequence('party', 'party_id'), (select max(party_id) from party));

insert into person (party_id, gender_type_id) values
  (54, 'MALE'),
  (55, 'MALE'),
  (56, 'MALE');

insert into person_name (party_id, person_name_type_id, from_date, thru_date, name) values
  (54, 'FIRST', '1995-01-01', null, 'John'),
  (54, 'LAST',  '1995-01-01', null, 'Smith'),
  (55, 'FIRST', '1995-01-01', null, 'Sam'),
  (55, 'LAST',  '1995-01-01', null, 'Bossman'),
  (56, 'FIRST', '1995-01-01', null, 'Dick'),
  (56, 'LAST',  '1995-01-01', null, 'Jones');

-- Table 6.3's role types that Ch 4 doesn't have: its RESPONSIBLE_FOR and APPROVER
-- ("authorized by") are already there (NOTES, point 14).
insert into requirement_role_type (requirement_role_type_id, description) values
  ('CREATED_FOR',     'Created for: whose need it is'),
  ('CREATED_BY',      'Created by: who recorded it');

-- Table 6.3, thru dates +1 day (exclusive). Dick Jones's dates read as Dec 16,
-- 2000 and John Smith's return as Feb 21, 2001 (NOTES, point 4). 60102's
-- roles predate its creation as printed (point 5).
insert into requirement_role (requirement_id, party_id, requirement_role_type_id, from_date, thru_date, comment) values
  (50985, 53, 'CREATED_FOR',     '2000-07-05', null,         null),
  (50985, 54, 'CREATED_BY',      '2000-07-05', null,         null),
  (50985, 54, 'RESPONSIBLE_FOR', '2000-07-05', '2000-12-16', null),
  (50985, 55, 'APPROVER',        '2000-07-08', null,         null),
  (50985, 56, 'RESPONSIBLE_FOR', '2000-12-16', '2001-02-21', 'Covers while John Smith is on leave'),   -- the comment is ours
  (50985, 54, 'RESPONSIBLE_FOR', '2001-02-21', null,         null),
  (60102, 55, 'CREATED_FOR',     '2000-06-10', null,         null),
  (60102, 56, 'RESPONSIBLE_FOR', '2000-06-15', '2001-01-02', null),
  -- ours
  (50985, 55, 'RESPONSIBLE_FOR', '2001-01-15', '2001-02-01', null),   -- DATA ERROR: inside Dick Jones's period
  (50985, 53, 'CREATED_FOR',     '2000-07-05', null,         null);   -- DATA ERROR: Table 6.3's first row keyed in twice

-- ============================================================
-- Fig 6.3a — Work effort generation
-- ============================================================
insert into facility (facility_id, facility_type_id, part_of_facility_id, description, square_footage) values
  (15, 'PLANT',    null, 'ABC Manufacturing pen plant',   45000),
  (16, 'BUILDING', null, 'ABC Manufacturing head office', 20000);

select setval(pg_get_serial_sequence('facility', 'facility_id'), (select max(facility_id) from facility));

insert into work_effort_purpose_type (work_effort_purpose_type_id, description) values
  ('PRODUCTION_RUN', 'Production run'),
  ('MAINTENANCE',    'Maintenance'),
  ('WORK_FLOW',      'Work flow'),
  ('RESEARCH',       'Research');

-- Table 6.5's product: the customised pen a customer ordered.
insert into product (product_id, product_kind, name, introduction_date, uom_id) values
  (23, 'GOOD', 'Customized engraved pen with gold lettering', '2001-01-01', 'EA');

select setval(pg_get_serial_sequence('product', 'product_id'), (select max(product_id) from product));

insert into good (product_id) values (23);

-- Table 6.5's "need for customized pens": a customer's need, ours to number.
insert into requirement (requirement_id, requirement_origin, requirement_kind, requirement_type_id, description,
                         requirement_creation_date, required_by_date, quantity) values
  (52001, 'CUSTOMER', 'WORK', 'PRODUCTION_RUN', 'Need for customized pens', '2001-02-05', '2001-04-30', 2500);

insert into work_requirement (requirement_id, product_id) values
  (52001, 23);

-- The sales order behind Table 6.5 (ours): ACME (placing customer, party
-- role 60) orders 2,500 customised pens from ABC Manufacturing (80). A WORK line.
insert into "order" (order_id, order_kind, order_date, entry_date) values
  (23500, 'SALES', '2001-02-05', '2001-02-05');

insert into sales_order (order_id) values (23500);

-- Ch 4's generic rows: 16 ACME places it, 53 ABC Manufacturing takes it.
insert into order_role (order_id, party_id, order_role_type_id, percent_contribution) values
  (23500, 16, 'PLACED_BY', null), (23500, 53, 'TAKEN_BY', null);

insert into order_item (order_item_id, order_id, order_item_seq_id, product_id, quantity, unit_price, estimated_delivery_date, order_item_kind) values
  (49, 23500, 1, 23, 2500, 2.40, '2001-04-30', 'WORK'),
  (50, 23500, 2, 22, 500,  1.90, '2001-04-30', 'PRODUCT'),   -- plain pens from stock, made against the forecast 51285
  (54, 23500, 3, 23, 200,  2.60, '2001-06-30', 'WORK');      -- a second design, no job planned yet: on the review list (NOTES, point 12)

select setval(pg_get_serial_sequence('order_item', 'order_item_id'), (select max(order_item_id) from order_item));

insert into sales_order_item (order_item_id, corresponding_po_id) values
  (49, 'ACME-PO-7741'),
  (50, 'ACME-PO-7741'),
  (54, 'ACME-PO-7741');

insert into order_requirement_commitment (order_item_id, requirement_id, quantity) values
  (49, 52001, 2500),
  (50, 51285, 500);    -- the order uses up 500 of the 3,000 forecast: work reached through the need

-- Tables 6.4–6.5, with their ids. No types in the book (NOTES, point 10):
-- runs and the plan typed PROJECT, the repair a TASK. The runs make
-- pens; Table 6.4 prints "pencils" (point 7). Places, completion dates and actuals ours.
insert into work_effort (work_effort_id, work_effort_type_id, work_effort_purpose_type_id, facility_id, name, description,
                         scheduled_start_date, scheduled_completion_date, actual_start_datetime, actual_completion_datetime, actual_hours) values
  (28045, 'PROJECT', 'PRODUCTION_RUN', 15, 'Production run',                       'Production run of 3,500 pens',
          '2000-06-01', '2000-06-09', '2000-06-01 08:00', '2000-06-08 17:00', 62),
  (51285, 'PROJECT', 'PRODUCTION_RUN', 15, 'Production run',                       'Production run of 1,500 pens',
          '2000-12-05', '2000-12-05', '2000-12-05 08:00', '2000-12-05 18:00', 10),
  (51298, 'PROJECT', 'PRODUCTION_RUN', 15, 'Production run',                       'Production run of 1,500 pens',
          '2000-12-06', '2000-12-06', '2000-12-06 08:00', '2000-12-06 17:30', 9.5),
  (32898, 'TASK',    'MAINTENANCE',    15, 'Fix engraving machine',                'Repair engraving machine #12 because it may not be powered up',
          '2000-12-12', '2000-12-12', '2000-12-12 09:00', '2000-12-12 13:30', 4.5),
  (39409, 'PROJECT', null,             16, 'Sales and marketing plan development', 'Develop a sales and marketing plan for 2002 including sales projections, channel distribution strategy, and competitive analysis',
          '2000-12-15', '2001-02-15', '2000-12-18 09:00', null,               null),
  (29534, 'PROJECT', 'PRODUCTION_RUN', 15, 'Production run #1 of pens',            'Production of 1,500 customized engraved pens with gold lettering',
          '2001-02-23', '2001-02-24', null,               null,               null),
  (29874, 'PROJECT', 'PRODUCTION_RUN', 15, 'Production run #2 of pens',            'Production of 1,000 customized engraved pens with gold lettering',
          '2001-03-23', '2001-03-23', null,               null,               null),
  -- ours
  (29900, 'TASK',    'RESEARCH',       15, 'Engrave sample pens',                  'Try the new gold lettering on 50 sample pens',
          '2001-01-10', '2001-01-10', '2001-01-10 10:00', '2001-01-10 12:00', 2);

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

insert into production_run (work_effort_id, quantity_to_produce, quantity_produced, quantity_rejected) values
  (28045, 3500, 3460, 40),
  (51285, 1500, 1490, 10),
  (51298, 1500, 1500, 0),
  (29534, 1500, null, null),
  (29874, 1000, null, null),
  (29900, 50,   50,   0);    -- DATA ERROR: a research job with a production-run row

-- Table 6.4. 51298's blank read as "same as above": it fills 51285 too (point 8).
insert into work_requirement_fulfillment (work_effort_id, requirement_id) values
  (28045, 50985),
  (28045, 51245),
  (51285, 51285),
  (51298, 51285),
  (32898, 70485),
  (39409, 60102),
  (28045, 50985);   -- DATA ERROR: the first link keyed in twice

-- Table 6.5: both runs fill the one sales line.
insert into work_order_item_fulfillment (work_effort_id, order_item_id) values
  (29534, 49),
  (29874, 49),
  (51298, 1);       -- DATA ERROR: Ch 4's line 1 is ACME's bond paper, a PRODUCT line

-- ============================================================
-- Fig 6.4 — Work effort breakdown
-- ============================================================
-- JOB, a sixth level (NOTES, point 15), and Table 6.6's kinds of work, each
-- under its level with its standard hours (point 16).
insert into work_effort_type (work_effort_type_id, parent_type_id, description, standard_work_hours) values
  ('JOB',                    null,       'Job',                                   null),
  ('SET_UP_PRODUCTION_LINE', 'ACTIVITY', 'Set up production line',                20),
  ('OPERATE_MACHINERY',      'ACTIVITY', 'Operate machinery',                     10),
  ('CLEAN_UP_MACHINERY',     'ACTIVITY', 'Clean up machinery',                    5),
  ('QUALITY_ASSURE_GOODS',   'ACTIVITY', 'Quality assure goods produced',         10),
  ('MOVE_MACHINERY',         'TASK',     'Move manufacturing machinery in place', 5),
  ('MOVE_RAW_MATERIALS',     'TASK',     'Move raw materials in place for a run', 8),
  ('SET_UP_ROLLERS',         'TASK',     'Set up assembly line rollers',          7);

-- Production runs are jobs (Tables 6.6 and 6.9); 28045's schedule as Table 6.6 prints it.
update work_effort set work_effort_type_id = 'JOB' where work_effort_id in (28045, 51285, 51298, 29534, 29874);
update work_effort set scheduled_completion_date = '2000-06-04' where work_effort_id = 28045;

insert into work_effort_association_type (work_effort_association_type_id, parent_type_id, description) values
  ('BREAKDOWN',   null,         'Breakdown: the "to" effort is part of the "from" effort'),
  ('DEPENDENCY',  null,         'Dependency'),
  ('PRECEDENCY',  'DEPENDENCY', 'Precedency: the "to" effort waits for the "from" effort to finish'),
  ('CONCURRENCY', 'DEPENDENCY', 'Concurrency: the two efforts run at the same time');

-- Table 6.6. 51245 is production run #2 (point 17); its dates and size are ours.
-- Activities and tasks name no place: they happen where their job does.
insert into work_effort (work_effort_id, work_effort_type_id, work_effort_purpose_type_id, facility_id, name, description,
                         scheduled_start_date, scheduled_completion_date, estimated_hours, version_of_work_effort_id) values
  (51245,   'JOB',                    'PRODUCTION_RUN', 15,   'Production run #2', 'Production run #2',                                 '2000-06-05', '2000-06-08', null, null),
  (120001,  'SET_UP_PRODUCTION_LINE', null,             null, 'Set up',            'Set up production line',                            '2000-06-01', '2000-06-02', 20,   null),
  (120002,  'OPERATE_MACHINERY',      null,             null, 'Operate',           'Operate machinery',                                 '2000-06-03', '2000-06-03', 10,   null),
  (120003,  'CLEAN_UP_MACHINERY',     null,             null, 'Clean up',          'Clean up machinery',                                '2000-06-04', '2000-06-04', 5,    null),
  (120004,  'QUALITY_ASSURE_GOODS',   null,             null, 'Quality assurance', 'Quality assure goods produced',                     '2000-06-03', '2000-06-04', 10,   null),
  (3454587, 'MOVE_MACHINERY',         null,             null, 'Move machinery',    'Move pen manufacturing machinery in place',         '2000-06-01', '2000-06-01', 4,    null),
  (3454588, 'MOVE_RAW_MATERIALS',     null,             null, 'Move materials',    'Move raw materials in place for production run',    '2000-06-01', '2000-06-01', 7,    null),
  (3454589, 'SET_UP_ROLLERS',         null,             null, 'Set up rollers',    'Set up assembly line rollers',                      '2000-06-01', '2000-06-01', 6,    null),
  -- ours: the clean-up done again
  (120005,  'CLEAN_UP_MACHINERY',     null,             null, 'Clean up again',    'Clean up machinery again: ink left on the rollers', '2000-06-05', '2000-06-05', 3,    120003);

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

insert into production_run (work_effort_id, quantity_to_produce) values
  (51245, 1500);

-- Table 6.6's breakdown ("1200" read as 120001, point 18); the dependencies and the from date are ours.
insert into work_effort_association (work_effort_association_type_id, from_work_effort_id, to_work_effort_id, from_date) values
  ('BREAKDOWN',   28045,   120001,  '2000-05-15'),
  ('BREAKDOWN',   51245,   120001,  '2000-05-15'),   -- one set-up serves two runs
  ('BREAKDOWN',   28045,   120002,  '2000-05-15'),
  ('BREAKDOWN',   28045,   120003,  '2000-05-15'),
  ('BREAKDOWN',   28045,   120004,  '2000-05-15'),
  ('BREAKDOWN',   120001,  3454587, '2000-05-15'),
  ('BREAKDOWN',   120001,  3454588, '2000-05-15'),
  ('BREAKDOWN',   120001,  3454589, '2000-05-15'),
  ('PRECEDENCY',  120001,  120002,  '2000-05-15'),   -- set up before operating
  ('PRECEDENCY',  120002,  120003,  '2000-05-15'),   -- operate before cleaning up
  ('PRECEDENCY',  3454587, 3454589, '2000-05-15'),   -- machinery in place before the rollers
  ('CONCURRENCY', 120002,  120004,  '2000-05-15'),   -- QA while the machines run
  -- ours, each with one mistake
  ('BREAKDOWN',   3454589, 28045,   '2000-05-20'),   -- DATA ERROR: a task drawn as its own job's parent (a cycle)
  ('DEPENDENCY',  120003,  120004,  '2000-05-20'),   -- DATA ERROR: typed with the grouping row
  ('PRECEDENCY',  120004,  120002,  '2000-05-20');   -- DATA ERROR: QA (to Jun 4) must finish before operating (Jun 3)

-- ============================================================
-- Fig 6.5 — Work effort party assignment
-- ============================================================
-- Bob Jenkins and Jane Smith at ABC Manufacturing; USA Consulting, the
-- outside firm. Gender isn't in the book.
insert into party (party_id, party_kind) values
  (57, 'PERSON'),
  (58, 'PERSON'),
  (59, 'ORGANIZATION');

select setval(pg_get_serial_sequence('party', 'party_id'), (select max(party_id) from party));

insert into person (party_id, gender_type_id) values
  (57, 'NOT_DISCLOSED'),
  (58, 'NOT_DISCLOSED');

insert into person_name (party_id, person_name_type_id, from_date, thru_date, name) values
  (57, 'FIRST', '1995-01-01', null, 'Bob'),
  (57, 'LAST',  '1995-01-01', null, 'Jenkins'),
  (58, 'FIRST', '1995-01-01', null, 'Jane'),
  (58, 'LAST',  '1995-01-01', null, 'Smith');

insert into organization (party_id, organization_type_id, name) values
  (59, 'CORPORATION', 'USA Consulting');

-- The plan's parts (Table 6.7); 29006 is Table 6.10's team-member work
-- (NOTES, point 23). The plan now runs the year, as its assignments do.
update work_effort set scheduled_completion_date = '2001-12-15' where work_effort_id = 39409;

insert into work_effort (work_effort_id, work_effort_type_id, facility_id, name, description,
                         scheduled_start_date, scheduled_completion_date) values
  (29000, 'TASK', null, 'Develop project plan',          'Develop project plan',                      '2001-01-02', '2001-01-04'),
  (29003, 'TASK', null, 'Conduct initial interviews',    'Conduct initial interviews',                '2001-01-05', '2001-03-01'),
  (29005, 'TASK', null, 'Conduct market research',       'Conduct market research',                   '2001-03-01', '2001-07-01'),
  (29006, 'TASK', null, 'Identify potential team',       'Identify potential team members for project', '2001-01-05', '2001-01-06');

insert into work_effort_association (work_effort_association_type_id, from_work_effort_id, to_work_effort_id, from_date) values
  ('BREAKDOWN', 39409, 29000, '2000-12-15'),
  ('BREAKDOWN', 39409, 29003, '2000-12-15'),
  ('BREAKDOWN', 39409, 29005, '2000-12-15'),
  ('BREAKDOWN', 39409, 29006, '2000-12-15');

insert into work_effort_role_type (work_effort_role_type_id, description) values
  ('PROJECT_MANAGER',       'Project manager'),
  ('PROJECT_ADMINISTRATOR', 'Project administrator'),
  ('TEAM_MEMBER',           'Team member'),
  ('CREATOR',               'Creator'),
  ('DATA_ENTRY',            'Data entry in system'),
  ('PERFORMER',             'Performer'),
  ('OUTSOURCING',           'Outsourcing responsibility');

-- Table 6.7, thru dates +1 day (exclusive). Bob Jenkins's from date is ours
-- (point 20); Jane Smith's year read as 2001 (point 21). The facility is ours.
insert into work_effort_party_assignment (work_effort_id, party_id, work_effort_role_type_id, facility_id, from_date, thru_date, comment) values
  (39409, 56, 'PROJECT_MANAGER',       null, '2001-01-02', '2001-09-16', null),
  (39409, 57, 'PROJECT_ADMINISTRATOR', null, '2001-01-02', null,         null),
  (39409, 54, 'TEAM_MEMBER',           null, '2001-03-05', '2001-08-07', 'Leaves on Aug 7, 2001 for three weeks of vacation'),
  (39409, 54, 'TEAM_MEMBER',           null, '2001-09-01', '2001-12-03', null),
  (39409, 58, 'TEAM_MEMBER',           null, '2001-08-06', '2001-09-16', 'Keen on the assignment'),
  (29000, 56, 'CREATOR',               null, '2001-01-02', '2001-01-05', null),
  (29000, 57, 'DATA_ENTRY',            null, '2001-01-04', '2001-01-05', null),
  (29003, 54, 'PERFORMER',             16,   '2001-01-05', '2001-02-06', null),
  (29005, 59, 'OUTSOURCING',           null, '2001-03-01', '2001-07-02', 'Contracted outside'),
  -- ours
  (39409, 54, 'TEAM_MEMBER',           null, '2001-07-01', '2001-10-01', null);   -- DATA ERROR: overlaps both of John Smith's periods

insert into skill_type (skill_type_id, description) values
  ('PROJECT_MANAGEMENT', 'Project management'),
  ('MARKETING',          'Marketing'),
  ('MARKET_RESEARCH',    'Market research'),
  ('SALES_ANALYSIS',     'Sales analysis'),
  ('DATA_WAREHOUSING',   'Data warehousing');

-- Table 6.8: a firm has skills too.
insert into party_skill (party_id, skill_type_id, years_experience, rating) values
  (54, 'PROJECT_MANAGEMENT', 20, 10),
  (54, 'MARKETING',          5,  6),
  (56, 'PROJECT_MANAGEMENT', 12, 8),
  (59, 'MARKET_RESEARCH',    25, 10),
  (59, 'SALES_ANALYSIS',     15, 7),
  (59, 'DATA_WAREHOUSING',   5,  5),
  -- ours
  (56, 'PROJECT_MANAGEMENT', 15, 9);   -- DATA ERROR: Dick Jones's project management twice

insert into status_type (status_type_id, parent_type_id, description) values
  ('WORK_EFFORT_STATUS', null,                 'Work effort status'),
  ('WORK_PENDING',       'WORK_EFFORT_STATUS', 'Pending'),
  ('WORK_IN_PROGRESS',   'WORK_EFFORT_STATUS', 'In progress'),
  ('WORK_STARTED',       'WORK_EFFORT_STATUS', 'Started'),
  ('WORK_COMPLETED',     'WORK_EFFORT_STATUS', 'Completed');

-- Table 6.9. Run #1 is still in progress, so 6.3a's completion and yield
-- (ours) are taken back.
update work_effort set actual_completion_datetime = null, actual_hours = null where work_effort_id = 28045;
update production_run set quantity_produced = null, quantity_rejected = null where work_effort_id = 28045;

insert into work_effort_status (work_effort_id, status_type_id, status_datetime) values
  (28045,  'WORK_IN_PROGRESS', null),
  (120001, 'WORK_STARTED',     '2000-06-02 13:00'),
  (120001, 'WORK_COMPLETED',   '2000-06-02 14:00'),
  (120002, 'WORK_STARTED',     '2000-06-03 13:00'),
  (120002, 'WORK_COMPLETED',   '2000-06-03 16:00'),
  (120003, 'WORK_STARTED',     '2000-06-04 09:00'),
  (120003, 'WORK_COMPLETED',   '2000-06-04 10:00'),
  (120004, 'WORK_PENDING',     null),
  -- ours, each with one mistake
  (120005, 'WORK_STARTED',       '2000-06-05 15:00'),
  (120005, 'WORK_COMPLETED',     '2000-06-05 11:00'),   -- DATA ERROR: completed before it started
  (120005, 'WORK_STARTED',       '2000-06-05 14:00'),   -- DATA ERROR: started twice (the book keys a status by effort and type)
  (51245,  'WORK_EFFORT_STATUS', '2000-06-05 08:00');   -- DATA ERROR: the grouping row used as a status

-- ============================================================
-- Fig 6.6 — Work effort time tracking
-- ============================================================
-- WORKER groups Ch 2's EMPLOYEE and CONTRACTOR.
insert into role_type (role_type_id, parent_type_id, applies_to_kind, description) values
  ('WORKER', 'PERSON_ROLE', null, 'Worker');

update role_type set parent_type_id = 'WORKER' where role_type_id in ('EMPLOYEE', 'CONTRACTOR');

-- Dick Jones and John Smith work for ABC Manufacturing (dates ours).
insert into party_role (party_role_id, party_id, role_type_id, from_date, thru_date) values
  (81, 56, 'EMPLOYEE', '1990-01-01', null),
  (82, 54, 'EMPLOYEE', '1995-01-01', null);

select setval(pg_get_serial_sequence('party_role', 'party_role_id'), (select max(party_role_id) from party_role));

-- Table 6.10's goals session: not part of the plan.
insert into work_effort (work_effort_id, work_effort_type_id, name, description, scheduled_start_date, scheduled_completion_date) values
  (294395, 'ACTIVITY', 'Monthly goals session', 'Facilitate monthly goals session', '2001-02-06', '2001-02-06');

-- Table 6.10, thru dates +1 day (exclusive). Entries printed as days are
-- whole days: midnight to midnight.
insert into timesheet (timesheet_id, party_role_id, from_date, thru_date, comment) values
  (1390, 81, '2001-01-01', '2001-01-16', null),
  (1200, 82, '2001-02-01', '2001-02-16', null),
  (1450, 82, '2001-02-16', '2001-03-02', null),
  -- ours
  (1500, 60, '2001-02-01', '2001-02-16', 'Keyed against the wrong role');   -- DATA ERROR: ACME's placing-customer role, not a worker

select setval(pg_get_serial_sequence('timesheet', 'timesheet_id'), (select max(timesheet_id) from timesheet));

insert into time_entry (timesheet_id, work_effort_id, from_datetime, thru_datetime, hours, comment) values
  (1390, 29000,  '2001-01-02', '2001-01-05', 13, null),
  (1390, 29006,  '2001-01-05', '2001-01-07', 7,  null),   -- Table 6.10's "29005" (NOTES, point 23)
  (1200, 29003,  '2001-02-01', '2001-02-06', 30, null),
  (1200, 294395, '2001-02-06', '2001-02-07', 6,  null),
  (1450, 29003,  '2001-02-16', '2001-03-02', 45, null),
  -- ours, each with one mistake
  (1450, 29003,  '2001-03-05', '2001-03-06', 8,  null),   -- DATA ERROR: after the timesheet's period
  (1200, 294395, '2001-02-07', '2001-02-08', 30, null);   -- DATA ERROR: 30 hours in one day

insert into timesheet_role_type (timesheet_role_type_id, description) values
  ('APPROVER',   'Approved the timesheet'),
  ('ENTERED_BY', 'Keyed the timesheet in');

-- Ours: Sam Bossman approves Dick Jones's sheet, Dick Jones approves John Smith's.
insert into timesheet_role (timesheet_id, party_id, timesheet_role_type_id) values
  (1390, 55, 'APPROVER'),
  (1390, 57, 'ENTERED_BY'),
  (1200, 56, 'APPROVER'),
  (1450, 56, 'APPROVER'),
  (1390, 56, 'APPROVER');   -- DATA ERROR: Dick Jones approves his own timesheet

-- ============================================================
-- Fig 6.7 — Work effort rates
-- ============================================================
-- Gary Smith, a programmer at ABC Manufacturing, and the accounting
-- program he develops: all ours but his name and the task (NOTES, point 30).
insert into party (party_id, party_kind) values
  (60, 'PERSON');

select setval(pg_get_serial_sequence('party', 'party_id'), (select max(party_id) from party));

insert into person (party_id, gender_type_id) values
  (60, 'MALE');

insert into person_name (party_id, person_name_type_id, from_date, thru_date, name) values
  (60, 'FIRST', '1995-01-01', null, 'Gary'),
  (60, 'LAST',  '1995-01-01', null, 'Smith');

insert into party_role (party_role_id, party_id, role_type_id, from_date, thru_date) values
  (83, 60, 'EMPLOYEE', '1998-03-01', null);

select setval(pg_get_serial_sequence('party_role', 'party_role_id'), (select max(party_role_id) from party_role));

insert into work_effort (work_effort_id, work_effort_type_id, facility_id, name, description, scheduled_start_date, scheduled_completion_date) values
  (40100, 'PROJECT', 16, 'Develop accounting program', 'Develop the in-house accounting program', '2000-05-15', '2001-12-31');

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

insert into work_effort_party_assignment (work_effort_party_assignment_id, work_effort_id, party_id, work_effort_role_type_id, from_date, thru_date) values
  (100, 40100, 60, 'PERFORMER', '2000-05-15', null);

select setval(pg_get_serial_sequence('work_effort_party_assignment', 'work_effort_party_assignment_id'),
              (select max(work_effort_party_assignment_id) from work_effort_party_assignment));

insert into rate_type (rate_type_id, description) values
  ('REGULAR_BILLING',  'Regular billing'),
  ('OVERTIME_BILLING', 'Overtime billing'),
  ('REGULAR_PAY',      'Regular pay'),
  ('OVERTIME_PAY',     'Overtime pay');

-- Table 6.11, thru dates +1 day (exclusive).
insert into work_effort_assignment_rate (work_effort_party_assignment_id, rate_type_id, from_date, thru_date, rate) values
  (100, 'REGULAR_BILLING',  '2000-05-15', '2001-05-15', 65.00),
  (100, 'OVERTIME_BILLING', '2000-05-15', '2001-05-15', 70.00),
  (100, 'REGULAR_PAY',      '2000-05-15', '2001-05-15', 40.00),
  (100, 'OVERTIME_PAY',     '2000-05-15', '2001-05-15', 43.00),
  (100, 'REGULAR_PAY',      '2001-05-15', null,         45.00),
  (100, 'OVERTIME_PAY',     '2001-05-15', null,         45.00),   -- overtime no dearer than regular: payroll unchanged
  -- ours, each with one mistake
  (100, 'OVERTIME_PAY',     '2001-05-01', '2001-06-01', 44.00),   -- DATA ERROR: overlaps both overtime pay rates
  (100, 'REGULAR_BILLING',  '2000-04-01', '2000-05-15', 60.00);   -- DATA ERROR: before the assignment starts

-- Ours: standard rates for kinds of position, and party rates that hold
-- wherever the party works.
insert into position_type (position_type_id, description) values
  ('PROGRAMMER',        'Programmer'),
  ('SENIOR_PROGRAMMER', 'Senior programmer'),
  ('PROJECT_MANAGER',   'Project manager');

insert into position_type_rate (position_type_id, rate_type_id, from_date, thru_date, rate) values
  ('PROGRAMMER',        'REGULAR_PAY',     '2000-01-01', null, 35.00),
  ('PROGRAMMER',        'REGULAR_BILLING', '2000-01-01', null, 55.00),
  ('SENIOR_PROGRAMMER', 'REGULAR_PAY',     '2000-01-01', null, 42.00),
  ('PROJECT_MANAGER',   'REGULAR_BILLING', '2000-01-01', null, 90.00);

insert into party_rate (party_id, rate_type_id, from_date, thru_date, rate) values
  (60, 'REGULAR_BILLING', '2000-01-01', null, 60.00),    -- Gary Smith on any job
  (59, 'REGULAR_BILLING', '2001-01-01', null, 150.00);   -- USA Consulting's fee

-- Gary Smith's May 2001 time, across the raise (ours).
insert into timesheet (timesheet_id, party_role_id, from_date, thru_date) values
  (1600, 83, '2001-05-01', '2001-06-01');

insert into time_entry (timesheet_id, work_effort_id, from_datetime, thru_datetime, hours) values
  (1600, 40100, '2001-05-07', '2001-05-08', 8),
  (1600, 40100, '2001-05-14', '2001-05-15', 10),
  (1600, 40100, '2001-05-21', '2001-05-22', 8);

-- ============================================================
-- Fig 6.8 — Inventory assignments
-- ============================================================
-- Table 6.12's components: pencil cartridges and labels are new raw
-- materials; erasers are Ch 5's standard eraser (21). Stock at the pen
-- plant is ours (NOTES, point 37).
insert into product (product_id, product_kind, name, introduction_date, uom_id) values
  (24, 'GOOD', 'Pencil cartridge', '1995-01-01', 'EA'),
  (25, 'GOOD', 'Pencil label',     '1995-01-01', 'EA');

select setval(pg_get_serial_sequence('product', 'product_id'), (select max(product_id) from product));

insert into good (product_id, good_kind) values
  (24, 'RAW_MATERIAL'),
  (25, 'RAW_MATERIAL');

insert into inventory_item (inventory_item_id, inventory_item_kind, product_id, inventory_item_status_type_id, facility_id, quantity_on_hand) values
  (30, 'NON_SERIALIZED', 24, 'GOOD', 15, 5000),   -- pencil cartridges at the pen plant
  (31, 'NON_SERIALIZED', 21, 'GOOD', 15, 800),    -- erasers
  (32, 'NON_SERIALIZED', 25, 'GOOD', 15, 900);    -- labels

select setval(pg_get_serial_sequence('inventory_item', 'inventory_item_id'), (select max(inventory_item_id) from inventory_item));

-- The pencil job (ours) and its two parts from Tables 6.12 and 6.15. Fig
-- 6.11 gives the job its kind of work.
insert into work_effort (work_effort_id, work_effort_type_id, work_effort_purpose_type_id, facility_id, name, description,
                         scheduled_start_date, scheduled_completion_date) values
  (41000, 'JOB',  'PRODUCTION_RUN', 15,   'Pencil production run',      'Large production run of 1,000 pencils', '2000-06-12', '2000-06-20'),
  (41001, 'TASK', null,             null, 'Assemble pencil components', 'Assemble pencil components',            '2000-06-13', '2000-06-14'),
  (41002, 'TASK', null,             null, 'Label pencils',              'Label pencils',                         '2000-06-12', '2000-06-15');

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

insert into production_run (work_effort_id, quantity_to_produce) values
  (41000, 1000);

insert into work_effort_association (work_effort_association_type_id, from_work_effort_id, to_work_effort_id, from_date) values
  ('BREAKDOWN', 41000, 41001, '2000-06-01'),
  ('BREAKDOWN', 41000, 41002, '2000-06-01');

-- Table 6.12.
insert into work_effort_inventory_assignment (work_effort_id, inventory_item_id, quantity) values
  (41001, 30, 100),
  (41001, 31, 100),
  (41001, 32, 100),
  -- ours, each with one mistake
  (41001, 31, 50),    -- DATA ERROR: erasers twice on one task (the key is item and effort)
  (29900, 5,  3);     -- DATA ERROR: Ch 3's serialized copier used three times over

-- ============================================================
-- Fig 6.9 — Fixed asset assignments
-- ============================================================
-- Table 6.14 (the book's numeric ids in the comments). Ch 5's VEHICLE and
-- EQUIPMENT are 2000 and 1000; PROPERTY and OTHER complete the subtypes.
insert into fixed_asset_type (fixed_asset_type_id, parent_type_id, description) values
  ('PROPERTY',              null,                    'Property'),
  ('OTHER_FIXED_ASSET',     null,                    'Other fixed asset'),
  ('PENCIL_MAKING_MACHINE', 'EQUIPMENT',             'Pencil-making machine'),   -- 1390
  ('PEN_MAKING_MACHINE',    'EQUIPMENT',             'Pen-making machine'),      -- 1458
  ('PAPER_MAKING_MACHINE',  'EQUIPMENT',             'Paper-making machine'),    -- 1532
  ('TRUCK',                 'VEHICLE',               'Truck'),                   -- 2019
  ('MAC_TRUCK_18_WHEELS',   'TRUCK',                 'Mac truck, 18 wheels'),    -- 2188
  ('FORK_LIFT',             'VEHICLE',               'Fork lift'),               -- 2266
  ('JET_AIRPLANE',          'VEHICLE',               'Jet airplane'),            -- 2356
  ('CAR',                   'VEHICLE',               'Car');                     -- 2567

-- The engraving machine makes pens. Ch 5's trucks stay VEHICLE: Ch 5's
-- queries test that type by name.
update fixed_asset set fixed_asset_type_id = 'PEN_MAKING_MACHINE' where fixed_asset_id = 5025;

-- Table 6.13's units, as printed (NOTES, point 32).
insert into unit_of_measure (uom_id, abbreviation, description) values
  ('PENS_PER_DAY',  'pens/day', 'Pens per day'),
  ('PENS_PER_HOUR', 'pens/hr',  'Pens per hour'),
  ('PEOPLE',        'people',   'People');

update fixed_asset set capacity_uom_id = 'PENS_PER_HOUR' where fixed_asset_id = 5025;

-- Table 6.13 with its ids, then ours.
insert into fixed_asset (fixed_asset_id, fixed_asset_type_id, name, date_acquired, date_last_serviced, date_next_service,
                         production_capacity, capacity_uom_id, description) values
  (1000, 'PENCIL_MAKING_MACHINE', 'Pencil labeler #1', '2000-06-12', '2000-06-12', '2001-06-12', 1000000, 'PENS_PER_DAY', null),
  (2266, 'FORK_LIFT',             'Fork lift #25',     '1999-03-01', '2001-03-15', '2001-08-01', 5,       'PEOPLE',       null),
  (3002, 'EQUIPMENT',             'Office laptop #2',  '2000-06-01', null,         null,         null,    null,           'Laptop at the head office'),
  -- ours, each with one mistake
  (3003, 'FORK_LIFT',             'Fork lift #26',     '2000-01-10', null,         null,         5,       null,           null);   -- DATA ERROR: a capacity with no unit

select setval(pg_get_serial_sequence('fixed_asset', 'fixed_asset_id'), (select max(fixed_asset_id) from fixed_asset));

insert into status_type (status_type_id, parent_type_id, description) values
  ('WORK_EFFORT_ASSET_ASSIGN_STATUS', null,                              'Work effort asset assignment status'),
  ('ASSET_REQUESTED',                 'WORK_EFFORT_ASSET_ASSIGN_STATUS', 'Requested'),
  ('ASSET_ASSIGNED',                  'WORK_EFFORT_ASSET_ASSIGN_STATUS', 'Assigned');

-- Table 6.15's database test (ours to type and date).
insert into work_effort (work_effort_id, work_effort_type_id, work_effort_purpose_type_id, facility_id, name, description, scheduled_start_date) values
  (41100, 'ACTIVITY', 'RESEARCH', 16, 'Test database tool', 'Test a new database tool', '2000-07-01');

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

-- Table 6.15, thru dates +1 day (exclusive). Moving raw materials is Table
-- 6.6's 3454588 (point 34). Statuses and costs ours.
insert into work_effort_fixed_asset_assignment (work_effort_id, fixed_asset_id, status_type_id, from_date, thru_date, allocated_cost, comment) values
  (41002,   1000, 'ASSET_ASSIGNED',  '2000-06-12', '2000-06-16', 1200.00, null),
  (3454588, 2266, 'ASSET_ASSIGNED',  '2000-04-15', '2000-05-16', 800.00,  'May need for longer time'),
  (41100,   3002, 'ASSET_ASSIGNED',  '2000-07-01', null,         null,    'Ongoing effort'),
  -- ours, each with one mistake
  (41001,   1000, 'ASSET_REQUESTED', '2000-06-14', '2000-06-15', null,    null),   -- DATA ERROR: the labeler is booked on 41002 then
  (120002,  5025, 'WORK_STARTED',    '2000-06-03', '2000-06-04', null,    null);   -- DATA ERROR: a work effort status on an asset booking

-- ============================================================
-- Fig 6.10 — Party fixed asset assignments
-- ============================================================
-- Car #25 is a car of its own, not Ch 5's Truck #25 (NOTES, point 33).
insert into fixed_asset (fixed_asset_id, fixed_asset_type_id, name, date_acquired) values
  (3004, 'CAR',       'Car #25',     '1999-06-01'),
  (3005, 'EQUIPMENT', 'Tool set #5', '1998-02-01');

select setval(pg_get_serial_sequence('fixed_asset', 'fixed_asset_id'), (select max(fixed_asset_id) from fixed_asset));

insert into status_type (status_type_id, parent_type_id, description) values
  ('PARTY_ASSET_ASSIGN_STATUS', null,                        'Party asset assignment status'),
  ('ASSET_ACTIVE',              'PARTY_ASSET_ASSIGN_STATUS', 'Active'),
  ('ASSET_LOST',                'PARTY_ASSET_ASSIGN_STATUS', 'Lost');

-- Table 6.16, end dates +1 day (exclusive): Dick Jones had the tool set
-- for one day.
insert into party_fixed_asset_assignment (party_id, fixed_asset_id, status_type_id, from_date, thru_date, comment) values
  (54, 3004, 'ASSET_ACTIVE',    '2000-01-01', '2001-01-02', null),
  (56, 3005, 'ASSET_LOST',      '2000-03-15', '2000-03-16', null),
  -- ours, each with one mistake
  (58, 3004, 'ASSET_ACTIVE',    '2000-06-01', '2000-07-01', 'Borrowed for a sales trip'),   -- DATA ERROR: John Smith has the car then
  (57, 3003, 'ASSET_REQUESTED', '2001-02-01', null,         null);                         -- DATA ERROR: a work effort booking status on a checkout

-- Ours: the lost tool set booked on the December repair.
insert into work_effort_fixed_asset_assignment (work_effort_id, fixed_asset_id, status_type_id, from_date, thru_date) values
  (32898, 3005, 'ASSET_ASSIGNED', '2000-12-12', '2000-12-13');   -- DATA ERROR: lost in March

-- ============================================================
-- Fig 6.11 — Work effort type standards
-- ============================================================
-- Table 6.18's pencil labeler as a type, and labeler #1 typed with it
-- (NOTES, point 35).
insert into fixed_asset_type (fixed_asset_type_id, parent_type_id, description) values
  ('PENCIL_LABELER', 'PENCIL_MAKING_MACHINE', 'Pencil labeler');

update fixed_asset set fixed_asset_type_id = 'PENCIL_LABELER' where fixed_asset_id = 1000;

-- Table 6.17's ink cartridges, a new raw material.
insert into product (product_id, product_kind, name, introduction_date, uom_id) values
  (26, 'GOOD', 'Ink cartridge', '1995-01-01', 'EA');

select setval(pg_get_serial_sequence('product', 'product_id'), (select max(product_id) from product));

insert into good (product_id, good_kind) values
  (26, 'RAW_MATERIAL');

-- Kinds of work with what each is for: Tables 6.17–6.18's two runs, and
-- ours for the other two arms of the arc.
insert into work_effort_type (work_effort_type_id, parent_type_id, description, standard_work_hours,
                              fixed_asset_type_id, deliverable_type_id, product_id) values
  ('LARGE_PENCIL_RUN',     'JOB',     'Large production run of pencils', 80,   null,                 null,   20),
  ('LARGE_PEN_RUN',        'JOB',     'Large production run of pens',    100,  null,                 null,   22),
  ('REPAIR_PEN_MACHINE',   'TASK',    'Repair a pen-making machine',     4,    'PEN_MAKING_MACHINE', null,   null),
  ('WRITE_MARKETING_PLAN', 'PROJECT', 'Write a sales and marketing plan', 400, null,                 'PLAN', null);

-- The pencil job, the repair and the plan get their kind of work.
update work_effort set work_effort_type_id = 'LARGE_PENCIL_RUN'     where work_effort_id = 41000;
update work_effort set work_effort_type_id = 'REPAIR_PEN_MACHINE'   where work_effort_id = 32898;
update work_effort set work_effort_type_id = 'WRITE_MARKETING_PLAN' where work_effort_id = 39409;

-- The standard plan of a large pencil run (ours, after Table 6.6).
insert into work_effort_type_association (work_effort_association_type_id, from_work_effort_type_id, to_work_effort_type_id) values
  ('BREAKDOWN',   'LARGE_PENCIL_RUN',       'SET_UP_PRODUCTION_LINE'),
  ('BREAKDOWN',   'LARGE_PENCIL_RUN',       'OPERATE_MACHINERY'),
  ('BREAKDOWN',   'LARGE_PENCIL_RUN',       'CLEAN_UP_MACHINERY'),
  ('BREAKDOWN',   'LARGE_PENCIL_RUN',       'QUALITY_ASSURE_GOODS'),
  ('BREAKDOWN',   'SET_UP_PRODUCTION_LINE', 'MOVE_RAW_MATERIALS'),
  ('PRECEDENCY',  'SET_UP_PRODUCTION_LINE', 'OPERATE_MACHINERY'),
  ('PRECEDENCY',  'OPERATE_MACHINERY',      'CLEAN_UP_MACHINERY'),
  ('CONCURRENCY', 'OPERATE_MACHINERY',      'QUALITY_ASSURE_GOODS'),
  -- ours, with one mistake
  ('DEPENDENCY',  'MOVE_RAW_MATERIALS',     'SET_UP_ROLLERS');   -- DATA ERROR: typed with the grouping row

insert into skill_type (skill_type_id, description) values
  ('MACHINE_OPERATION', 'Machine operation'),
  ('QUALITY_ASSURANCE', 'Quality assurance');

-- No sample data in the book: ours.
insert into work_effort_skill_standard (work_effort_type_id, skill_type_id, estimated_num_people, estimated_duration, estimated_cost) values
  ('LARGE_PENCIL_RUN',     'MACHINE_OPERATION',  3, '10 days', 6000.00),
  ('LARGE_PENCIL_RUN',     'QUALITY_ASSURANCE',  1, '3 days',  null),
  ('WRITE_MARKETING_PLAN', 'MARKET_RESEARCH',    1, '60 days', null),
  ('WRITE_MARKETING_PLAN', 'PROJECT_MANAGEMENT', 1, '90 days', null);

-- Table 6.17, then ours.
insert into work_effort_good_standard (work_effort_type_id, product_id, estimated_quantity, estimated_cost) values
  ('LARGE_PENCIL_RUN', 21, 1000, 2500.00),
  ('LARGE_PENCIL_RUN', 25, 1000, 2000.00),
  ('LARGE_PEN_RUN',    26, 2000, 3000.00),
  ('LARGE_PENCIL_RUN', 24, 1000, null),
  -- ours, with one mistake
  ('LARGE_PENCIL_RUN', 21, 500,  null);   -- DATA ERROR: erasers twice on one kind of work

-- Table 6.18.
insert into work_effort_fixed_asset_standard (work_effort_type_id, fixed_asset_type_id, estimated_quantity, estimated_duration) values
  ('LARGE_PENCIL_RUN', 'PENCIL_LABELER', 1, '10 days'),
  ('LARGE_PENCIL_RUN', 'FORK_LIFT',      2, '5 days');

-- ============================================================
-- Fig 6.12 — Work effort results
-- ============================================================
-- No sample data in the book: all ours. December's two pen runs fill one
-- stock pile at the plant (point 38).
insert into inventory_item (inventory_item_id, inventory_item_kind, product_id, inventory_item_status_type_id, facility_id, quantity_on_hand) values
  (33, 'NON_SERIALIZED', 22, 'GOOD', 15, 2990);   -- 1,490 + 1,500 engraved pens

select setval(pg_get_serial_sequence('inventory_item', 'inventory_item_id'), (select max(inventory_item_id) from inventory_item));

insert into work_effort_inventory_produced (work_effort_id, inventory_item_id) values
  (51285, 33),
  (51298, 33);

-- The plan's results, hung on the efforts that made them.
insert into deliverable (deliverable_id, deliverable_type_id, name, description) values
  (2, 'PLAN',              'Project plan for the sales and marketing plan', null),
  (3, 'ANALYSIS_DOCUMENT', 'Market research report',                        'USA Consulting''s findings');

select setval(pg_get_serial_sequence('deliverable', 'deliverable_id'), (select max(deliverable_id) from deliverable));

insert into work_effort_deliverable_produced (work_effort_id, deliverable_id) values
  (39409, 1),
  (29000, 2),
  (29005, 3);

-- Table 6.4's repair fixed the engraving machine 70485 asked about.
update work_effort set repaired_fixed_asset_id = 5025 where work_effort_id = 32898;

-- Ours, with one mistake: a second visit for the same need, logged against
-- the wrong machine.
insert into work_effort (work_effort_id, work_effort_type_id, work_effort_purpose_type_id, facility_id, name, description,
                         scheduled_start_date, scheduled_completion_date, repaired_fixed_asset_id) values
  (32899, 'REPAIR_PEN_MACHINE', 'MAINTENANCE', 15, 'Fix engraving machine, second visit', 'Replace the engraving head',
          '2000-12-19', '2000-12-19', 3);   -- DATA ERROR: repairs the dock conveyor; 70485 named machine 5025

select setval(pg_get_serial_sequence('work_effort', 'work_effort_id'), (select max(work_effort_id) from work_effort));

insert into work_requirement_fulfillment (work_effort_id, requirement_id) values
  (32899, 70485);
