-- ============================================================
-- PART 1: CODE ONLY
-- ============================================================

--Connect with sys user please and execute the following commands:

create user myuser identified by test;

grant resource to myuser;

grant create session to myuser;

ALTER USER myuser QUOTA UNLIMITED ON users;

--Connect with myuser please and execute the following scripts:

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
Same sample schema as DDL-DML-SCRIPTS.sql, plus the steps to create the
course user MYUSER first (for SQL Developer).

  Step 1: connect as SYS (or SYSTEM) and create the user
  Step 2: connect as MYUSER and create + fill the tables

Detailed explanation of each CREATE TABLE / INSERT line is in DDL-DML-SCRIPTS.sql;
it is repeated here in short form.

MANDATORY = needed for this script / later examples to work
OPTIONAL  = the script still runs without it
*/


-- ---------- Step 1: run as SYS ----------

--Connect with sys user please and execute the following commands:

-- Creates a new database user (schema) named MYUSER with password "test".
-- In XE 21c, connect to the pluggable database (XEPDB1), not the root container,
-- otherwise Oracle requires the name to start with C##.
-- MANDATORY.
create user myuser identified by test;

-- RESOURCE role: lets the user create tables, sequences, procedures, triggers, types.
-- MANDATORY: needed for every CREATE in this course.
grant resource to myuser;

-- CREATE SESSION privilege: lets the user log in at all.
-- MANDATORY: without it the connection is refused.
grant create session to myuser;

-- Allows MYUSER to store unlimited data in the USERS tablespace.
-- MANDATORY: without a quota, INSERTs fail with ORA-01950.
ALTER USER myuser QUOTA UNLIMITED ON users;


-- ---------- Step 2: run as MYUSER ----------

--Connect with myuser please and execute the following scripts:

-- Runners table: one row per runner. MANDATORY.
CREATE TABLE Runners (
    -- Unique runner number (primary key). MANDATORY.
    runner_id   NUMBER PRIMARY KEY,
    -- First name, required. MANDATORY.
    first_name  VARCHAR2(50) NOT NULL,
    -- Last name, required. MANDATORY.
    last_name   VARCHAR2(50) NOT NULL,
    -- 'M' or 'F', may be NULL. MANDATORY (column).
    gender      VARCHAR2(1),
    -- Date of birth, required. MANDATORY.
    birth_date  DATE NOT NULL
-- MANDATORY.
);

-- Races table: one row per race. MANDATORY.
CREATE TABLE Races (
    -- Unique race number (primary key). MANDATORY.
    race_id      NUMBER PRIMARY KEY,
    -- Race name, required. MANDATORY.
    race_name    VARCHAR2(100) NOT NULL,
    -- City. MANDATORY (column).
    location     VARCHAR2(100),
    -- Race date, required. MANDATORY.
    race_date    DATE NOT NULL,
    -- Distance in km, 3 decimals allowed (42.195). MANDATORY (column).
    distance_km  NUMBER(6,3),
    -- 'Track', 'Road' or 'Trail'. MANDATORY (column).
    surface_type VARCHAR2(50),
    -- Prize money with 2 decimals. MANDATORY (column).
    prize_money  NUMBER(12,2)
-- MANDATORY.
);

-- Race_Results table: links runners to races. Created last because of its foreign keys. MANDATORY.
CREATE TABLE Race_Results (
    -- Unique result number. MANDATORY.
    result_id   NUMBER PRIMARY KEY,
    -- Race this result is for. MANDATORY.
    race_id     NUMBER NOT NULL,
    -- Runner this result is for. MANDATORY.
    runner_id   NUMBER NOT NULL,
    -- Time as text 'HH24:MI:SS'. MANDATORY.
    finish_time VARCHAR2(8) NOT NULL, -- HH24:MI:SS
    -- Finishing place. MANDATORY (column).
    position    NUMBER,
    -- race_id must exist in Races; deleting a race deletes its results. OPTIONAL.
    CONSTRAINT fk_rr_races
        FOREIGN KEY (race_id) REFERENCES Races(race_id) ON DELETE CASCADE,
    -- runner_id must exist in Runners; deleting a runner deletes their results. OPTIONAL.
    CONSTRAINT fk_rr_runners
        FOREIGN KEY (runner_id) REFERENCES Runners(runner_id) ON DELETE CASCADE
-- MANDATORY.
);

--Runners
-- Each INSERT adds one runner: (runner_id, first_name, last_name, gender, birth_date).
-- DATE 'YYYY-MM-DD' is a date literal. All five rows: MANDATORY.
INSERT INTO Runners VALUES (1, 'Liam',   'Carter',    'M', DATE '1995-04-12');
INSERT INTO Runners VALUES (2, 'Noah',   'Fernandez', 'M', DATE '1998-07-19');
INSERT INTO Runners VALUES (3, 'Sophia', 'Mitchell',  'F', DATE '1996-09-30');
INSERT INTO Runners VALUES (4, 'Ava',    'Robinson',  'F', DATE '1997-06-14');
INSERT INTO Runners VALUES (5, 'Albert', 'Smith',     'M', DATE '2000-02-25');

--Races
-- Each INSERT adds one race:
-- (race_id, race_name, location, race_date, distance_km, surface_type, prize_money).
-- All five rows: MANDATORY.
INSERT INTO Races VALUES (1, 'Spring 100m',      'New York',    DATE '2024-03-15', 0.10,   'Track', 75000);
INSERT INTO Races VALUES (2, 'Ocean 5K',         'Miami',       DATE '2024-07-18', 5.00,   'Road',  25000);
INSERT INTO Races VALUES (3, 'Marathon',         'Los Angeles', DATE '2024-04-10', 42.195, 'Road',  500000);
INSERT INTO Races VALUES (4, 'Golden Challende', 'Edinburgh',   DATE '2024-05-22', 10.00,  'Trail', 100000);
INSERT INTO Races VALUES (5, 'Desert Challenge', 'Dubai',       DATE '2024-06-05', 50.00,  'Trail', 200000);

--Race Results (simple time format)
-- Each INSERT records one result: (result_id, race_id, runner_id, finish_time, position).
-- Example: row 1 = race 1, runner 1 (Liam), time 00:08:45, 1st place.
-- Race 5 has no results on purpose. All nine rows: MANDATORY.
INSERT INTO Race_Results VALUES (1, 1, 1, '00:08:45', 1);
INSERT INTO Race_Results VALUES (2, 1, 4, '00:10:00', 2);
INSERT INTO Race_Results VALUES (3, 2, 2, '01:45:30', 1);
INSERT INTO Race_Results VALUES (4, 2, 3, '01:46:45', 2);
INSERT INTO Race_Results VALUES (5, 2, 5, '02:02:00', 3);
INSERT INTO Race_Results VALUES (6, 3, 5, '00:37:01', 1);
INSERT INTO Race_Results VALUES (7, 3, 3, '00:38:50', 2);
INSERT INTO Race_Results VALUES (8, 4, 4, '03:35:20', 1);
INSERT INTO Race_Results VALUES (9, 4, 2, '03:40:10', 2);

-- Makes all inserts permanent. MANDATORY.
COMMIT;
