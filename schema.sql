-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: E. Fitness Tracker 
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

\c fitness_db

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS workouts_exercises;
DROP TABLE IF EXISTS workouts;
DROP TABLE IF EXISTS exercises;
DROP TABLE IF EXISTS users;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL
);

CREATE TABLE exercises (
    exercise_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL, 
    muscle TEXT NOT NULL,
    sets INT DEFAULT 1,
    reps INT DEFAULT 1
);

CREATE TABLE workouts (
    workout_id SERIAL PRIMARY KEY,
    completed BOOLEAN DEFAULT FALSE,
    user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE workouts_exercises (
    workouts_exercises_id SERIAL PRIMARY KEY,
    workout_id INTEGER REFERENCES workouts(workout_id),
    exercise_id INTEGER REFERENCES exercises(exercise_id),
    UNIQUE (workout_id, exercise_id)
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO users (username, email) 
VALUES 
('Chris', 'chrish@example.com'),
('Will', 'willj@example.com'),
('Gabe', 'gaben@example.com');

INSERT INTO exercises (name, muscle, sets, reps)
VALUES 
('Push Ups', 'Arms', 3, 10),
('Sit Ups', 'Abs', 5, 10),
('Squats', 'Legs', 2, 15),
('Dumbbell Curls', 'Arms', 5, 20),
('Mountain Climbers', 'Abs', 5, 8),
('Lunges', 'Legs', 5, 10);

INSERT INTO workouts (completed, user_id)
VALUES 
(TRUE, 1),
(TRUE, 2),
(FALSE, 2),
(TRUE, 3);

INSERT INTO workouts_exercises (workout_id, exercise_id)
VALUES 
(1, 1),
(1, 4),
(1, 6),
(2, 3),
(2, 5),
(3, 1),
(3, 2),
(4, 4);

