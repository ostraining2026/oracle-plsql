-- ============================================================
-- PART 1: CODE ONLY
-- ============================================================

CREATE TABLE Runners (
    runner_id   NUMBER PRIMARY KEY,
    first_name  VARCHAR2(50) NOT NULL,
    last_name   VARCHAR2(50) NOT NULL,
    gender      VARCHAR2(1),
    birth_date  DATE NOT NULL
);

CREATE TABLE Races (
    race_id      NUMBER PRIMARY KEY,
    race_name    VARCHAR2(100) NOT NULL,
    location     VARCHAR2(100),
    race_date    DATE NOT NULL,
    distance_km  NUMBER(6,3),
    surface_type VARCHAR2(50),
    prize_money  NUMBER(12,2)
);

CREATE TABLE Race_Results (
    result_id   NUMBER PRIMARY KEY,
    race_id     NUMBER NOT NULL,
    runner_id   NUMBER NOT NULL,
    finish_time VARCHAR2(8) NOT NULL, -- HH24:MI:SS
    position    NUMBER,
    CONSTRAINT fk_rr_races
        FOREIGN KEY (race_id) REFERENCES Races(race_id) ON DELETE CASCADE,
    CONSTRAINT fk_rr_runners
        FOREIGN KEY (runner_id) REFERENCES Runners(runner_id) ON DELETE CASCADE
);

--Runners
INSERT INTO Runners VALUES (1, 'Liam',   'Carter',    'M', DATE '1995-04-12');
INSERT INTO Runners VALUES (2, 'Noah',   'Fernandez', 'M', DATE '1998-07-19');
INSERT INTO Runners VALUES (3, 'Sophia', 'Mitchell',  'F', DATE '1996-09-30');
INSERT INTO Runners VALUES (4, 'Ava',    'Robinson',  'F', DATE '1997-06-14');
INSERT INTO Runners VALUES (5, 'Albert', 'Smith',     'M', DATE '2000-02-25');

--Races
INSERT INTO Races VALUES (1, 'Spring 100m',      'New York',    DATE '2024-03-15', 0.10,   'Track', 75000);
INSERT INTO Races VALUES (2, 'Ocean 5K',         'Miami',       DATE '2024-07-18', 5.00,   'Road',  25000);
INSERT INTO Races VALUES (3, 'Marathon',         'Los Angeles', DATE '2024-04-10', 42.195, 'Road',  500000);
INSERT INTO Races VALUES (4, 'Golden Challende', 'Edinburgh',   DATE '2024-05-22', 10.00,  'Trail', 100000);
INSERT INTO Races VALUES (5, 'Desert Challenge', 'Dubai',       DATE '2024-06-05', 50.00,  'Trail', 200000);

--Race Results (simple time format)
INSERT INTO Race_Results VALUES (1, 1, 1, '00:08:45', 1);
INSERT INTO Race_Results VALUES (2, 1, 4, '00:10:00', 2);
INSERT INTO Race_Results VALUES (3, 2, 2, '01:45:30', 1);
INSERT INTO Race_Results VALUES (4, 2, 3, '01:46:45', 2);
INSERT INTO Race_Results VALUES (5, 2, 5, '02:02:00', 3);
INSERT INTO Race_Results VALUES (6, 3, 5, '00:37:01', 1);
INSERT INTO Race_Results VALUES (7, 3, 3, '00:38:50', 2);
INSERT INTO Race_Results VALUES (8, 4, 4, '03:35:20', 1);
INSERT INTO Race_Results VALUES (9, 4, 2, '03:40:10', 2);

COMMIT;


-- ============================================================
-- PART 2: CODE WITH EXPLANATION
-- ============================================================

/*
Course sample schema: a runner tracking system.

  Runners       one row per runner
  Races         one row per race
  Race_Results  who ran which race, their time and finishing position

Race_Results stores only runner_id and race_id (foreign keys) instead of
repeating runner or race details.
Example: runner_id = 1 (Liam) ran race_id = 1 (Spring 100m), finished 1st in '00:08:45'.

Run this script once, before the other course examples.

MANDATORY = needed for this script / later examples to work
OPTIONAL  = the script still runs without it
*/


-- ---------- Table: Runners ----------

-- Creates the Runners table.
-- MANDATORY: almost every later example reads from this table.
CREATE TABLE Runners (

    -- Unique number for each runner. PRIMARY KEY = NOT NULL + UNIQUE + index.
    -- MANDATORY: Race_Results references this column.
    runner_id   NUMBER PRIMARY KEY,

    -- First name, up to 50 characters. NOT NULL means it must always have a value.
    -- MANDATORY (column); the NOT NULL rule itself is OPTIONAL.
    first_name  VARCHAR2(50) NOT NULL,

    -- Last name, up to 50 characters, required.
    -- MANDATORY (column); NOT NULL is OPTIONAL.
    last_name   VARCHAR2(50) NOT NULL,

    -- One character: 'M' or 'F'. Can be NULL.
    -- MANDATORY (column, used by later examples).
    gender      VARCHAR2(1),

    -- Date of birth, required. DATE stores date and time.
    -- MANDATORY (column); NOT NULL is OPTIONAL.
    birth_date  DATE NOT NULL

-- Closes the column list and ends the statement.
-- MANDATORY.
);


-- ---------- Table: Races ----------

-- Creates the Races table.
-- MANDATORY.
CREATE TABLE Races (

    -- Unique number for each race.
    -- MANDATORY: Race_Results references this column.
    race_id      NUMBER PRIMARY KEY,

    -- Race name, up to 100 characters, required.
    -- MANDATORY (column).
    race_name    VARCHAR2(100) NOT NULL,

    -- City where the race takes place. Can be NULL.
    -- MANDATORY (column).
    location     VARCHAR2(100),

    -- Date of the race, required.
    -- MANDATORY (column).
    race_date    DATE NOT NULL,

    -- Distance in km. NUMBER(6,3) = up to 6 digits, 3 after the decimal point (e.g. 42.195).
    -- MANDATORY (column).
    distance_km  NUMBER(6,3),

    -- Surface: 'Track', 'Road' or 'Trail'.
    -- MANDATORY (column, used in Section 3 examples).
    surface_type VARCHAR2(50),

    -- Prize money. NUMBER(12,2) = up to 12 digits, 2 decimals.
    -- MANDATORY (column, used in Section 3 examples).
    prize_money  NUMBER(12,2)

-- MANDATORY.
);


-- ---------- Table: Race_Results ----------

-- Creates the Race_Results table. Must be created AFTER Runners and Races,
-- because its foreign keys point to them.
-- MANDATORY.
CREATE TABLE Race_Results (

    -- Unique number for each result row.
    -- MANDATORY.
    result_id   NUMBER PRIMARY KEY,

    -- Which race this result belongs to (links to Races.race_id).
    -- MANDATORY.
    race_id     NUMBER NOT NULL,

    -- Which runner this result belongs to (links to Runners.runner_id).
    -- MANDATORY.
    runner_id   NUMBER NOT NULL,

    -- Finishing time stored as text in the format HH24:MI:SS, e.g. '01:45:30'.
    -- The "--" part is just a comment.
    -- MANDATORY.
    finish_time VARCHAR2(8) NOT NULL, -- HH24:MI:SS

    -- Finishing place: 1, 2, 3 ...
    -- MANDATORY (column).
    position    NUMBER,

    -- Names the first foreign key constraint "fk_rr_races".
    -- FOREIGN KEY (race_id) REFERENCES Races(race_id): race_id must exist in Races.
    -- ON DELETE CASCADE: deleting a race also deletes its results.
    -- OPTIONAL: the table works without it, but data integrity is lost.
    CONSTRAINT fk_rr_races
        FOREIGN KEY (race_id) REFERENCES Races(race_id) ON DELETE CASCADE,

    -- Same idea for runners: runner_id must exist in Runners;
    -- deleting a runner also deletes that runner's results.
    -- OPTIONAL, but used by the delete examples in Section 6.
    CONSTRAINT fk_rr_runners
        FOREIGN KEY (runner_id) REFERENCES Runners(runner_id) ON DELETE CASCADE

-- MANDATORY.
);


-- ---------- Data: Runners ----------

-- A line starting with "--" is a comment. OPTIONAL.
--Runners

-- INSERT INTO <table> VALUES (...) adds one row. Values must be in column order:
-- (runner_id, first_name, last_name, gender, birth_date).
-- DATE 'YYYY-MM-DD' is an ANSI date literal, independent of NLS date settings.
-- MANDATORY: later examples expect these 5 runners.
INSERT INTO Runners VALUES (1, 'Liam',   'Carter',    'M', DATE '1995-04-12');

-- Runner 2: Noah Fernandez. MANDATORY.
INSERT INTO Runners VALUES (2, 'Noah',   'Fernandez', 'M', DATE '1998-07-19');

-- Runner 3: Sophia Mitchell. MANDATORY.
INSERT INTO Runners VALUES (3, 'Sophia', 'Mitchell',  'F', DATE '1996-09-30');

-- Runner 4: Ava Robinson. MANDATORY.
INSERT INTO Runners VALUES (4, 'Ava',    'Robinson',  'F', DATE '1997-06-14');

-- Runner 5: Albert Smith. Has no Race_Results until race 2/3. MANDATORY.
INSERT INTO Runners VALUES (5, 'Albert', 'Smith',     'M', DATE '2000-02-25');


-- ---------- Data: Races ----------

--Races

-- Columns: (race_id, race_name, location, race_date, distance_km, surface_type, prize_money)
-- Race 1: 100 m track race (0.10 km). MANDATORY.
INSERT INTO Races VALUES (1, 'Spring 100m',      'New York',    DATE '2024-03-15', 0.10,   'Track', 75000);

-- Race 2: 5 km road race. MANDATORY.
INSERT INTO Races VALUES (2, 'Ocean 5K',         'Miami',       DATE '2024-07-18', 5.00,   'Road',  25000);

-- Race 3: full marathon, 42.195 km. MANDATORY.
INSERT INTO Races VALUES (3, 'Marathon',         'Los Angeles', DATE '2024-04-10', 42.195, 'Road',  500000);

-- Race 4: 10 km trail race. ("Challende" is a typo in the course material, kept as-is.) MANDATORY.
INSERT INTO Races VALUES (4, 'Golden Challende', 'Edinburgh',   DATE '2024-05-22', 10.00,  'Trail', 100000);

-- Race 5: 50 km trail race. It has no results, which some examples rely on. MANDATORY.
INSERT INTO Races VALUES (5, 'Desert Challenge', 'Dubai',       DATE '2024-06-05', 50.00,  'Trail', 200000);


-- ---------- Data: Race_Results ----------

--Race Results (simple time format)

-- Columns: (result_id, race_id, runner_id, finish_time, position)
-- Race 1, runner 1 (Liam), 1st place. MANDATORY.
INSERT INTO Race_Results VALUES (1, 1, 1, '00:08:45', 1);

-- Race 1, runner 4 (Ava), 2nd place. MANDATORY.
INSERT INTO Race_Results VALUES (2, 1, 4, '00:10:00', 2);

-- Race 2, runner 2 (Noah), 1st place. MANDATORY.
INSERT INTO Race_Results VALUES (3, 2, 2, '01:45:30', 1);

-- Race 2, runner 3 (Sophia), 2nd place. MANDATORY.
INSERT INTO Race_Results VALUES (4, 2, 3, '01:46:45', 2);

-- Race 2, runner 5 (Albert), 3rd place. MANDATORY.
INSERT INTO Race_Results VALUES (5, 2, 5, '02:02:00', 3);

-- Race 3, runner 5 (Albert), 1st place. MANDATORY.
INSERT INTO Race_Results VALUES (6, 3, 5, '00:37:01', 1);

-- Race 3, runner 3 (Sophia), 2nd place. MANDATORY.
INSERT INTO Race_Results VALUES (7, 3, 3, '00:38:50', 2);

-- Race 4, runner 4 (Ava), 1st place. MANDATORY.
INSERT INTO Race_Results VALUES (8, 4, 4, '03:35:20', 1);

-- Race 4, runner 2 (Noah), 2nd place. MANDATORY.
INSERT INTO Race_Results VALUES (9, 4, 2, '03:40:10', 2);


-- Saves all inserted rows permanently. Until COMMIT, other sessions cannot see them
-- and a ROLLBACK or disconnect could undo them.
-- MANDATORY.
COMMIT;
