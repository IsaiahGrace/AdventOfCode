DROP SCHEMA IF EXISTS day01 CASCADE;
CREATE SCHEMA day01;

CREATE TABLE day01.inputs (
    id    SERIAL,
    value INTEGER NOT NULL,

    CHECK (value > 0)
);

\COPY day01.inputs (value) FROM '../1/input' WITH (FORMAT 'text');

WITH lagdata AS (
    SELECT   value,
             lag(value) over (ORDER BY id) as prev
    FROM     day01.inputs
    ORDER BY id
    OFFSET   1
)

SELECT COUNT(*) FROM lagdata WHERE value > prev;
