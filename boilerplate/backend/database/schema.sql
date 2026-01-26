-- ===================================
-- WM-Turnierbaum Datenbank-Schema
-- ===================================
-- 
-- Dieses Schema enthält alle Tabellen für den WM-Turnierbaum.
-- Für das MVP (Minimum Viable Product) braucht ihr nur:
--   - teams
--   - matches
--   - results
--
-- Die Tabellen "groups" und "group_standings" sind für die
-- optionale Gruppenphase (Ausbaustufe 1).
-- ===================================


-- ===================================
-- MVP Tabellen
-- ===================================

-- Teams (Mannschaften)
-- Speichert alle 48 Teams des Turniers
CREATE TABLE IF NOT EXISTS teams (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,      -- z.B. "Deutschland"
    code VARCHAR(3) NOT NULL UNIQUE,        -- z.B. "GER" (FIFA-Code)
    flag_code VARCHAR(10),                  -- z.B. "de" für flagcdn.com
    group_id INTEGER,                       -- NULL im MVP, später Gruppen-ID
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (group_id) REFERENCES groups(id)
);

-- Matches (Spiele)
-- Speichert alle Spiele des Turniers
CREATE TABLE IF NOT EXISTS matches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    team1_id INTEGER,                       -- Kann NULL sein (noch nicht bekannt)
    team2_id INTEGER,                       -- Kann NULL sein (noch nicht bekannt)
    round VARCHAR(50) NOT NULL,             -- "sechzehntelfinale", "achtelfinale", "viertelfinale", etc.
    match_order INTEGER,                    -- Reihenfolge innerhalb der Runde (1-16)
    match_date DATETIME,                    -- Anpfiff-Zeitpunkt (optional)
    stadium VARCHAR(100),                   -- Stadion-Name (optional)
    status VARCHAR(20) DEFAULT 'pending',   -- "pending", "in_progress", "finished"
    winner_id INTEGER,                      -- Gewinner (NULL bis Ergebnis da)
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (team1_id) REFERENCES teams(id),
    FOREIGN KEY (team2_id) REFERENCES teams(id),
    FOREIGN KEY (winner_id) REFERENCES teams(id)
);

-- Results (Ergebnisse)
-- Speichert die Spielergebnisse
CREATE TABLE IF NOT EXISTS results (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    match_id INTEGER NOT NULL UNIQUE,                           -- Pro Spiel nur ein Ergebnis
    team1_goals INTEGER NOT NULL CHECK(team1_goals >= 0),       -- Keine negativen Tore
    team2_goals INTEGER NOT NULL CHECK(team2_goals >= 0),       -- Keine negativen Tore
    team1_penalties INTEGER CHECK(team1_penalties >= 0),        -- Elfmeter (optional)
    team2_penalties INTEGER CHECK(team2_penalties >= 0),        -- Elfmeter (optional)
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
);


-- ===================================
-- Ausbaustufe 1: Gruppenphase
-- ===================================

-- Groups (Gruppen)
-- Für die optionale Gruppenphase
CREATE TABLE IF NOT EXISTS groups (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(10) NOT NULL UNIQUE,       -- "A", "B", "C", ...
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Group Standings (Gruppentabellen)
-- Wird nach jedem Gruppenspiel aktualisiert
CREATE TABLE IF NOT EXISTS group_standings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    group_id INTEGER NOT NULL,
    team_id INTEGER NOT NULL,
    played INTEGER DEFAULT 0,               -- Anzahl gespielte Spiele
    won INTEGER DEFAULT 0,                  -- Anzahl Siege
    drawn INTEGER DEFAULT 0,                -- Anzahl Unentschieden
    lost INTEGER DEFAULT 0,                 -- Anzahl Niederlagen
    goals_for INTEGER DEFAULT 0,            -- Erzielte Tore
    goals_against INTEGER DEFAULT 0,        -- Kassierte Tore
    goal_difference INTEGER DEFAULT 0,      -- Tordifferenz
    points INTEGER DEFAULT 0,               -- Punkte (3/1/0)
    
    FOREIGN KEY (group_id) REFERENCES groups(id),
    FOREIGN KEY (team_id) REFERENCES teams(id),
    UNIQUE(group_id, team_id)
);


-- ===================================
-- Indizes für bessere Performance
-- ===================================

CREATE INDEX IF NOT EXISTS idx_matches_round ON matches(round);
CREATE INDEX IF NOT EXISTS idx_matches_status ON matches(status);
CREATE INDEX IF NOT EXISTS idx_teams_group ON teams(group_id);
