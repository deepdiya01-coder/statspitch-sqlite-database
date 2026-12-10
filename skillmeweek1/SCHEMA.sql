<?xml version="1.0" encoding="UTF-8"?><sqlb_project><db path="statspitchh.db" readonly="0" foreign_keys="0" case_sensitive_like="0" temp_store="0" wal_autocheckpoint="1000" synchronous="2"/><attached/><window><main_tabs open="structure browser pragmas query" current="3"/></window><tab_structure><column_width id="0" width="300"/><column_width id="1" width="0"/><column_width id="2" width="100"/><column_width id="3" width="2736"/><column_width id="4" width="0"/><expanded_item id="0" parent="1"/><expanded_item id="1" parent="1"/><expanded_item id="2" parent="1"/><expanded_item id="3" parent="1"/></tab_structure><tab_browse><table title="matches" custom_title="0" dock_id="2" table="4,7:mainmatches"/><dock_state state="000000ff00000000fd0000000100000002000002480000020bfc0100000002fb000000160064006f0063006b00420072006f00770073006500310100000000000002480000000000000000fb000000160064006f0063006b00420072006f00770073006500320100000000ffffffff0000011800ffffff000002480000000000000004000000040000000800000008fc00000000"/><default_encoding codec=""/><browse_table_settings/></tab_browse><tab_sql><sql name="statspitch.db">PRAGMA foreign_keys = ON;



-- Create Teams Table

CREATE TABLE teams (

    team_id INTEGER PRIMARY KEY,

    team_name TEXT NOT NULL UNIQUE,

    city TEXT NOT NULL,

    home_ground TEXT NOT NULL,

    founded_year INTEGER

);



-- Create Players Table

CREATE TABLE players (

    player_id INTEGER PRIMARY KEY,

    team_id INTEGER NOT NULL,

    player_name TEXT NOT NULL,

    role TEXT NOT NULL,

    jersey_number INTEGER,

    age INTEGER,

    FOREIGN KEY (team_id) REFERENCES teams(team_id)

);



-- Create Matches Table

CREATE TABLE matches (

    match_id INTEGER PRIMARY KEY,

    home_team_id INTEGER NOT NULL,

    away_team_id INTEGER NOT NULL,

    match_date TEXT NOT NULL,

    venue TEXT NOT NULL,

    winner_team_id INTEGER,

    runs_margin INTEGER,

    FOREIGN KEY (home_team_id) REFERENCES teams(team_id),

    FOREIGN KEY (away_team_id) REFERENCES teams(team_id),

    FOREIGN KEY (winner_team_id) REFERENCES teams(team_id),

    CHECK (home_team_id &lt;&gt; away_team_id)

);

INSERT INTO teams VALUES

(1, 'Kolkata Comets', 'Kolkata', 'Eden Gardens', 2008),

(2, 'Mumbai Mariners', 'Mumbai', 'Wankhede Stadium', 2008),

(3, 'Chennai Chargers', 'Chennai', 'Chepauk Stadium', 2010),

(4, 'Delhi Dynamos', 'Delhi', 'Arun Jaitley Stadium', 2009),

(5, 'Bengaluru Blazers', 'Bengaluru', 'Chinnaswamy Stadium', 2011);



INSERT INTO players VALUES

(1,1,'Aarav Sen','Batter',7,25),

(2,1,'Ishaan Roy','Bowler',18,27),

(3,1,'Ritwik Das','All-rounder',33,24),

(4,1,'Kabir Bose','Wicketkeeper',5,26),

(5,1,'Neel Mukherjee','Batter',21,23),

(6,1,'Sayan Dutta','Bowler',44,29),

(7,2,'Vihaan Mehta','Batter',10,26),

(8,2,'Arjun Nair','Bowler',19,28),

(9,2,'Reyansh Shah','All-rounder',32,25),

(10,2,'Dev Malhotra','Wicketkeeper',6,27),

(11,2,'Kiaan Patel','Batter',22,24),

(12,2,'Rohan Iyer','Bowler',41,30),

(13,3,'Aditya Kumar','Batter',8,27),

(14,3,'Dhruv Raman','Bowler',16,29),

(15,3,'Siddharth Rao','All-rounder',30,26),

(16,3,'Pranav Menon','Wicketkeeper',4,25),

(17,3,'Manav Krishnan','Batter',23,22),

(18,3,'Harish Balan','Bowler',47,31),

(19,4,'Yash Khanna','Batter',11,24),

(20,4,'Ayaan Sethi','Bowler',17,28),

(21,4,'Rudra Bhatia','All-rounder',35,26),

(22,4,'Lakshya Jain','Wicketkeeper',2,27),

(23,4,'Parth Arora','Batter',20,23),

(24,4,'Nikhil Verma','Bowler',45,30),

(25,5,'Vivaan Rao','Batter',9,25),

(26,5,'Atharv Gowda','Bowler',14,29),

(27,5,'Om Prakash','All-rounder',31,24),

(28,5,'Samar Shetty','Wicketkeeper',3,26),

(29,5,'Karthik Hegde','Batter',25,22),

(30,5,'Rishi Naidu','Bowler',42,30);



INSERT INTO matches VALUES

(1,1,2,'2026-03-01','Eden Gardens',1,18),

(2,3,4,'2026-03-03','Chepauk Stadium',4,6),

(3,5,1,'2026-03-05','Chinnaswamy Stadium',5,24),

(4,2,3,'2026-03-07','Wankhede Stadium',2,12),

(5,4,5,'2026-03-09','Arun Jaitley Stadium',5,5),

(6,1,3,'2026-03-11','Eden Gardens',3,9),

(7,2,4,'2026-03-13','Wankhede Stadium',2,31),

(8,3,5,'2026-03-15','Chepauk Stadium',3,14),

(9,4,1,'2026-03-17','Arun Jaitley Stadium',1,3),

(10,5,2,'2026-03-19','Chinnaswamy Stadium',5,20);

