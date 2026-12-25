-- SQL PROJECT 2: LOK SABHA 2024 ELECTION RESULTS ANALYSIS

CREATE DATABASE sql_project_2_election;
USE sql_project_2_election;

--  01: OVERALL ELECTION DATA OVERVIEw
-- Purpose: To calculate total candidate entries and total votes recorded.

SELECT
    COUNT(*) AS total_candidate_entries,
    SUM(total_votes) AS total_votes_recorded
FROM Election_Results;

--  02: STATE-WISE CONSTITUENCY DISTRIBUTION
-- Purpose: To identify the number of Lok Sabha constituencies 
--   in each state and Union Territory.

SELECT state_name,
    COUNT(*) AS total_constituencies
FROM Constituencies
GROUP BY state_name
ORDER BY total_constituencies DESC;

--  03: STATE-WISE TOTAL VOTES
-- Purpose: To calculate the total votes recorded across each state and UT.

SELECT
    c.state_name,
    SUM(er.total_votes) AS total_votes_recorded
FROM Constituencies c
INNER JOIN Election_Results er
    ON c.constituency_id = er.constituency_id
GROUP BY
    c.state_name
ORDER BY
    total_votes_recorded DESC;
    
 -- 04: TOP 10 CONSTITUENCIES BY NUMBER OF ELECTORS
-- Purpose: To identify constituencies with the highest registered elector count.

SELECT
    state_name, constituency_name, total_electors
FROM Constituencies
ORDER BY total_electors DESC
LIMIT 10;   
    
-- QUERY 05: CONSTITUENCY-WISE VOTER TURNOUT ANALYSIS
-- Purpose: To calculate voter turnout percentage across constituencies.

SELECT state_name, constituency_name, total_electors,
    constituency_total_votes_polled,
    ROUND((constituency_total_votes_polled / total_electors) * 100,2) 
    AS voter_turnout_percentage
FROM Constituencies
ORDER BY voter_turnout_percentage DESC;

--  06: STATE-WISE AVERAGE VOTER TURNOUT
-- Purpose: To calculate the average voter turnout across constituencies 
--  in each state and Union Territory.

SELECT state_name,
    ROUND(AVG((constituency_total_votes_polled / total_electors) * 100), 2
    ) AS average_voter_turnout
FROM Constituencies
GROUP BY state_name
ORDER BY average_voter_turnout DESC;

--  07: CANDIDATE AGE ANALYSIS
-- Purpose: To analyse the age profile of candidates in the election.

SELECT
    COUNT(age) AS candidates_with_age,
    MIN(age) AS youngest_candidate_age,
    MAX(age) AS oldest_candidate_age,
    ROUND(AVG(age), 2) AS average_candidate_age
FROM Candidates;

-- 08: GENDER-WISE CANDIDATE DISTRIBUTION
-- Purpose: To analyse candidate records based on gender.

SELECT gender,
    COUNT(*) AS total_candidate_records
FROM Candidates
GROUP BY gender
ORDER BY total_candidate_records DESC;

--  09: CANDIDATE DISTRIBUTION BY AGE GROUP
-- Purpose: To analyse candidate representation across different age groups.

SELECT CASE
        WHEN age < 30 THEN 'Below 30'
        WHEN age BETWEEN 30 AND 40 THEN '30-40'
        WHEN age BETWEEN 41 AND 50 THEN '41-50'
        WHEN age BETWEEN 51 AND 60 THEN '51-60'
        WHEN age > 60 THEN 'Above 60'
        ELSE 'Age Not Available'
    END AS age_group,
    COUNT(*) AS total_candidate_records
FROM Candidates
GROUP BY age_group
ORDER BY total_candidate_records DESC;

--  10: CONSTITUENCIES WITH HIGHEST NON-VOTING ELECTORS
-- Purpose: To identify constituencies with the largest 
--  estimated number of non-voting electors.

SELECT
    state_name, constituency_name, total_electors,
    constituency_total_votes_polled,
    (total_electors - constituency_total_votes_polled)
        AS estimated_non_voting_electors
FROM Constituencies
ORDER BY estimated_non_voting_electors DESC
LIMIT 10;

-- Q11: Party-wise Total Votes Analysis
-- Purpose: Calculate the total votes received by each political party.

SELECT p.party_name,
    SUM(er.total_votes) AS total_votes_received
FROM Election_Results er
INNER JOIN Parties p
    ON er.party_id = p.party_id
GROUP BY p.party_name
ORDER BY total_votes_received DESC;

--  12: State-wise Party Performance Analysis
-- Purpose: Calculate the total votes received by each party in every state.

SELECT
    c.state_name, p.party_name,
    SUM(er.total_votes) AS total_votes_received
FROM Election_Results er
INNER JOIN Parties p
    ON er.party_id = p.party_id
INNER JOIN Constituencies c
    ON er.constituency_id = c.constituency_id
GROUP BY c.state_name, p.party_name
ORDER BY c.state_name, total_votes_received DESC;

-- 13: Constituency-wise Candidate and Party Vote Analysis
-- Purpose: Retrieve candidate-wise votes along with 
-- constituency and party details.

SELECT
    c.state_name, c.constituency_name, ca.candidate_name,
    p.party_name, er.total_votes
FROM Election_Results er
INNER JOIN Candidates ca
    ON er.candidate_id = ca.candidate_id
INNER JOIN Parties p
    ON er.party_id = p.party_id
INNER JOIN Constituencies c
    ON er.constituency_id = c.constituency_id
ORDER BY
    er.total_votes DESC;

-- 14: Constituency-wise Party Participation Analysis
-- Purpose: Count the number of different parties contesting in each constituency.

SELECT
 c.state_name, c.constituency_name,
    COUNT(DISTINCT er.party_id) AS total_parties_contested
FROM Election_Results er
INNER JOIN Constituencies c
    ON er.constituency_id = c.constituency_id
GROUP BY c.state_name, c.constituency_name
ORDER BY total_parties_contested DESC;

--  15: Candidates Receiving Above-Average Votes
-- Purpose: Identify candidates whose total votes exceed the overall average.

SELECT ca.candidate_name, c.state_name, c.constituency_name, er.total_votes
FROM Election_Results er
INNER JOIN Candidates ca
    ON er.candidate_id = ca.candidate_id
INNER JOIN Constituencies c
    ON er.constituency_id = c.constituency_id
WHERE er.total_votes > 
   ( SELECT AVG(total_votes)
    FROM Election_Results)
ORDER BY er.total_votes DESC;

-- 16: Candidate Ranking Within Each State
-- Purpose: Rank candidates according to their total votes within each state.

SELECT
    c.state_name, c.constituency_name, ca.candidate_name, er.total_votes,
    RANK() OVER (
        PARTITION BY c.state_name
        ORDER BY er.total_votes DESC
    ) AS candidate_rank
FROM Election_Results er
INNER JOIN Candidates ca
    ON er.candidate_id = ca.candidate_id
INNER JOIN Constituencies c
    ON er.constituency_id = c.constituency_id
ORDER BY c.state_name, candidate_rank;

-- 17: Top 3 Candidates in Each State
-- Purpose: Identify the top three candidates by votes within each state.

SELECT
    state_name, constituency_name, candidate_name,
    total_votes, candidate_rank
FROM (SELECT
        c.state_name, c.constituency_name,
        ca.candidate_name, er.total_votes,
        ROW_NUMBER() OVER (
            PARTITION BY c.state_name
            ORDER BY er.total_votes DESC
        ) AS candidate_rank
    FROM Election_Results er
    INNER JOIN Candidates ca
        ON er.candidate_id = ca.candidate_id
    INNER JOIN Constituencies c
        ON er.constituency_id = c.constituency_id)
 AS Ranked_Candidates
WHERE candidate_rank <= 3
ORDER BY state_name,candidate_rank;

-- 18: State-wise Election Vote Summary Using CTE
-- Purpose: Summarise total votes and constituencies across states.

WITH State_Analysis AS (
    SELECT c.state_name,
        COUNT(DISTINCT c.constituency_id) AS total_constituencies,
        SUM(er.total_votes) AS total_votes_recorded
    FROM Election_Results er
    INNER JOIN Constituencies c
        ON er.constituency_id = c.constituency_id
    GROUP BY c.state_name  )
SELECT
    state_name, total_constituencies, total_votes_recorded
FROM State_Analysis
ORDER BY total_votes_recorded DESC;
































































































