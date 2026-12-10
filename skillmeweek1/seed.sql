
-- QUERY 1: Display all teams

SELECT * FROM teams;





-- QUERY 2: Display all players

SELECT * FROM players;





-- QUERY 3: Find all players from Kolkata Comets

SELECT *

FROM players

WHERE team_id = 1;





-- QUERY 4: Display matches played at Eden Gardens

SELECT *

FROM matches

WHERE venue = 'Eden Gardens';





-- QUERY 5: Display player names with their team names

SELECT players.player_name, teams.team_name

FROM players

JOIN teams

ON players.team_id = teams.team_id;





-- QUERY 6: Count the total number of players in each team

SELECT teams.team_name, COUNT(players.player_id) AS total_players

FROM teams

JOIN players

ON teams.team_id = players.team_id

GROUP BY teams.team_name;





-- QUERY 7: Count the number of matches at each venue

SELECT venue, COUNT(*) AS total_matches

FROM matches

GROUP BY venue;





-- QUERY 8: Find the maximum number of matches played at one venue

SELECT MAX(total_matches) AS maximum_matches

FROM (

    SELECT venue, COUNT(*) AS total_matches

    FROM matches

    GROUP BY venue

);



SELECT COUNT(*) AS total_matches

FROM matches;



SELECT MAX(age) AS maximum_age

FROM players;



SELECT COUNT(*) AS total_teams

FROM teams;



SELECT venue, COUNT(*) AS total_matches

FROM matches

GROUP BY venue

ORDER BY total_matches DESC

LIMIT 1;



SELECT COUNT(*) AS total_teams FROM teams;



SELECT COUNT(*) AS total_players FROM players;



SELECT COUNT(*) AS total_matches FROM matches;





</sql><sql name="SkillMe_Week1_Cricket_Project.zip" filename="C:/Users/debab/Downloads/SkillMe_Week1_Cricket_Project.zip">-- Reference to file &quot;C:/Users/debab/Downloads/SkillMe_Week1_Cricket_Project.zip&quot; (not supported by this version) --</sql><current_tab id="1"/></tab_sql></sqlb_project>
