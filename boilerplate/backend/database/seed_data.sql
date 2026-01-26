-- ===================================
-- WM-Turnierbaum Seed-Daten (WM 2026)
-- ===================================
-- 
-- Dieses Skript fügt die initialen Daten ein:
--   - 42 qualifizierte Teams (Stand: Dezember 2025)
--   - 6 Platzhalter für Play-off-Gewinner
--   - 31 K.O.-Matches (16 Sechzehntelfinale + 8 Achtelfinale + 4 Viertelfinale + 2 Halbfinale + 1 Finale)
--
-- Quelle: https://de.wikipedia.org/wiki/Fußball-Weltmeisterschaft_2026
-- ===================================


-- ===================================
-- Teams (48 Mannschaften)
-- ===================================

-- AFC (Asien) - 8 Teams
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Australien', 'AUS', 'au', NULL),
    ('Iran', 'IRN', 'ir', NULL),
    ('Japan', 'JPN', 'jp', NULL),
    ('Jordanien', 'JOR', 'jo', NULL),
    ('Katar', 'QAT', 'qa', NULL),
    ('Saudi-Arabien', 'KSA', 'sa', NULL),
    ('Südkorea', 'KOR', 'kr', NULL),
    ('Usbekistan', 'UZB', 'uz', NULL);

-- CAF (Afrika) - 9 Teams
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Ägypten', 'EGY', 'eg', NULL),
    ('Algerien', 'ALG', 'dz', NULL),
    ('Elfenbeinküste', 'CIV', 'ci', NULL),
    ('Ghana', 'GHA', 'gh', NULL),
    ('Kap Verde', 'CPV', 'cv', NULL),
    ('Marokko', 'MAR', 'ma', NULL),
    ('Senegal', 'SEN', 'sn', NULL),
    ('Südafrika', 'RSA', 'za', NULL),
    ('Tunesien', 'TUN', 'tn', NULL);

-- CONCACAF (Nord-/Mittelamerika & Karibik) - 6 Teams
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Curaçao', 'CUW', 'cw', NULL),
    ('Haiti', 'HAI', 'ht', NULL),
    ('Kanada', 'CAN', 'ca', NULL),
    ('Mexiko', 'MEX', 'mx', NULL),
    ('Panama', 'PAN', 'pa', NULL),
    ('USA', 'USA', 'us', NULL);

-- CONMEBOL (Südamerika) - 6 Teams
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Argentinien', 'ARG', 'ar', NULL),
    ('Brasilien', 'BRA', 'br', NULL),
    ('Ecuador', 'ECU', 'ec', NULL),
    ('Kolumbien', 'COL', 'co', NULL),
    ('Paraguay', 'PAR', 'py', NULL),
    ('Uruguay', 'URU', 'uy', NULL);

-- OFC (Ozeanien) - 1 Team
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Neuseeland', 'NZL', 'nz', NULL);

-- UEFA (Europa) - 16 Teams
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('Belgien', 'BEL', 'be', NULL),
    ('Deutschland', 'GER', 'de', NULL),
    ('England', 'ENG', 'gb-eng', NULL),
    ('Frankreich', 'FRA', 'fr', NULL),
    ('Kroatien', 'CRO', 'hr', NULL),
    ('Niederlande', 'NED', 'nl', NULL),
    ('Norwegen', 'NOR', 'no', NULL),
    ('Österreich', 'AUT', 'at', NULL),
    ('Portugal', 'POR', 'pt', NULL),
    ('Schottland', 'SCO', 'gb-sct', NULL),
    ('Schweiz', 'SUI', 'ch', NULL),
    ('Spanien', 'ESP', 'es', NULL);

-- Play-off-Platzhalter (6 Teams - werden im März 2026 ermittelt)
INSERT INTO teams (name, code, flag_code, group_id) VALUES
    ('UEFA Play-off A Sieger', 'TBD1', '', NULL),
    ('UEFA Play-off B Sieger', 'TBD2', '', NULL),
    ('UEFA Play-off C Sieger', 'TBD3', '', NULL),
    ('UEFA Play-off D Sieger', 'TBD4', '', NULL),
    ('Interkont. Play-off A Sieger', 'TBD5', '', NULL),
    ('Interkont. Play-off B Sieger', 'TBD6', '', NULL);


-- ===================================
-- Matches - Sechzehntelfinale (16 Spiele)
-- ===================================
-- 
-- Die Teams sind noch nicht bekannt (Gruppenphase muss erst gespielt werden).
-- Diese Matches werden nach der Gruppenphase gefüllt.
-- ===================================

INSERT INTO matches (team1_id, team2_id, round, match_order, status) VALUES
    -- Sechzehntelfinale: 16 Spiele (Teams noch offen)
    (NULL, NULL, 'sechzehntelfinale', 1, 'pending'),   -- A2 vs B2
    (NULL, NULL, 'sechzehntelfinale', 2, 'pending'),   -- C1 vs F2
    (NULL, NULL, 'sechzehntelfinale', 3, 'pending'),   -- E1 vs Dritter ABCDF
    (NULL, NULL, 'sechzehntelfinale', 4, 'pending'),   -- F1 vs C2
    (NULL, NULL, 'sechzehntelfinale', 5, 'pending'),   -- E2 vs I2
    (NULL, NULL, 'sechzehntelfinale', 6, 'pending'),   -- I1 vs Dritter CDFGH
    (NULL, NULL, 'sechzehntelfinale', 7, 'pending'),   -- A1 vs Dritter CEFHI
    (NULL, NULL, 'sechzehntelfinale', 8, 'pending'),   -- L1 vs Dritter EHIJK
    (NULL, NULL, 'sechzehntelfinale', 9, 'pending'),   -- G1 vs Dritter AEHIJ
    (NULL, NULL, 'sechzehntelfinale', 10, 'pending'),  -- D1 vs Dritter BEFIJ
    (NULL, NULL, 'sechzehntelfinale', 11, 'pending'),  -- H1 vs J2
    (NULL, NULL, 'sechzehntelfinale', 12, 'pending'),  -- K2 vs L2
    (NULL, NULL, 'sechzehntelfinale', 13, 'pending'),  -- B1 vs Dritter EFGIJ
    (NULL, NULL, 'sechzehntelfinale', 14, 'pending'),  -- D2 vs G2
    (NULL, NULL, 'sechzehntelfinale', 15, 'pending'),  -- J1 vs H2
    (NULL, NULL, 'sechzehntelfinale', 16, 'pending');  -- K1 vs Dritter DEIJL


-- ===================================
-- Matches - Achtelfinale (8 Spiele)
-- ===================================

INSERT INTO matches (team1_id, team2_id, round, match_order, status) VALUES
    -- Achtelfinale: 8 Spiele (Teams noch offen)
    (NULL, NULL, 'achtelfinale', 1, 'pending'),  -- Sieger SF1 vs Sieger SF4
    (NULL, NULL, 'achtelfinale', 2, 'pending'),  -- Sieger SF3 vs Sieger SF6
    (NULL, NULL, 'achtelfinale', 3, 'pending'),  -- Sieger SF2 vs Sieger SF5
    (NULL, NULL, 'achtelfinale', 4, 'pending'),  -- Sieger SF7 vs Sieger SF8
    (NULL, NULL, 'achtelfinale', 5, 'pending'),  -- Sieger SF12 vs Sieger SF11
    (NULL, NULL, 'achtelfinale', 6, 'pending'),  -- Sieger SF10 vs Sieger SF9
    (NULL, NULL, 'achtelfinale', 7, 'pending'),  -- Sieger SF15 vs Sieger SF14
    (NULL, NULL, 'achtelfinale', 8, 'pending');  -- Sieger SF13 vs Sieger SF16


-- ===================================
-- Matches - Viertelfinale (4 Spiele)
-- ===================================

INSERT INTO matches (team1_id, team2_id, round, match_order, status) VALUES
    -- Viertelfinale: 4 Spiele (Teams noch offen)
    (NULL, NULL, 'viertelfinale', 1, 'pending'),  -- Sieger AF2 vs Sieger AF1
    (NULL, NULL, 'viertelfinale', 2, 'pending'),  -- Sieger AF5 vs Sieger AF6
    (NULL, NULL, 'viertelfinale', 3, 'pending'),  -- Sieger AF3 vs Sieger AF4
    (NULL, NULL, 'viertelfinale', 4, 'pending');  -- Sieger AF7 vs Sieger AF8


-- ===================================
-- Matches - Halbfinale (2 Spiele)
-- ===================================

INSERT INTO matches (team1_id, team2_id, round, match_order, status) VALUES
    -- Halbfinale: 2 Spiele (Teams noch offen)
    (NULL, NULL, 'halbfinale', 1, 'pending'),  -- Sieger VF1 vs Sieger VF2
    (NULL, NULL, 'halbfinale', 2, 'pending');  -- Sieger VF3 vs Sieger VF4


-- ===================================
-- Matches - Finale (1 Spiel)
-- ===================================

INSERT INTO matches (team1_id, team2_id, round, match_order, status) VALUES
    -- Finale: 1 Spiel (Teams noch offen)
    (NULL, NULL, 'finale', 1, 'pending');  -- Sieger HF1 vs Sieger HF2


-- ===================================
-- Zusammenfassung
-- ===================================
-- 
-- Teams: 48 (42 qualifiziert + 6 Play-off-Platzhalter)
-- Matches gesamt: 31 (nur K.O.-Runden)
--   - Sechzehntelfinale: 16 Spiele
--   - Achtelfinale: 8 Spiele
--   - Viertelfinale: 4 Spiele
--   - Halbfinale: 2 Spiele
--   - Finale: 1 Spiel
--
-- Hinweis: Die Gruppenphase (48 Spiele) ist nicht in der Datenbank!
-- Das ist eine TODO-Aufgabe für die Schüler.
-- ===================================
