-- Run from this folder: sqlite3 hr.db
.mode csv
.import data/hr_attrition.csv hr
.mode column
.headers on
