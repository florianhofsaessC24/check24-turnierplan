# Backend-Dokumentation (MVC-Pattern)

Diese Dokumentation beschreibt die Architektur und Endpoints des WM-Turnierbaum Backends.

**Basis-URL:** `http://localhost:8082`

---

## 🎯 Architektur: MVC-Pattern

Das Projekt nutzt das **Model-View-Controller (MVC)** Pattern:

- **Model (Datenbank)**: SQLite mit Teams, Matches, Results
- **View (Templates)**: Jinja2-Templates in `backend/templates/`
- **Controller (Routes)**: Flask-Routes in `backend/app.py`

### Datenfluss:

```
Browser Request → Flask Route (Controller) → Datenbank (Model) → Jinja2 Template (View) → HTML Response
```

---

## 📄 View-Routes (Server-Side Rendering)

Diese Routes rendern HTML-Seiten direkt auf dem Server.

| Methode | Route | Status | Beschreibung |
|---------|-------|--------|--------------|
| GET | `/` | ✅ Implementiert | Startseite mit allen Teams |
| GET | `/teams` | ✅ Implementiert | Team-Übersicht (wie `/`) |
| GET | `/groups` | 🔧 TODO | Gruppenphase anzeigen |
| GET | `/bracket` | 🔧 TODO | Turnierbaum anzeigen |
| GET | `/matches` | 🔧 TODO | Spiele-Liste anzeigen |

### GET /

**Beschreibung:** Startseite mit allen teilnehmenden Teams

**Template:** `templates/index.html`

**Daten:**
- `teams`: Liste aller Teams aus der Datenbank
- `team_count`: Anzahl der Teams
- `title`: Seitentitel

**Beispiel-Code:**
```python
@app.route('/')
def index():
    teams = get_all_teams()
    return render_template('index.html', 
                         title='WM-Turnierbaum 2026',
                         teams=teams,
                         team_count=len(teams))
```

**Template-Nutzung:**
```html
{% for team in teams %}
    <div class="team-card">
        <h3>{{ team.name }}</h3>
        <p>{{ team.code }}</p>
    </div>
{% endfor %}
```

---

### GET /groups

**Beschreibung:** Zeigt die Gruppenphase mit allen 12 Gruppen

**Template:** `templates/groups.html`

**Status:** 🔧 TODO - Von Schülern zu implementieren

**Aufgaben:**
1. Gruppen-Daten laden (DB oder Mock-Daten)
2. An Template übergeben
3. Template mit Jinja2-Loops füllen

**Beispiel-Datenstruktur:**
```python
groups_data = [
    {
        'name': 'Gruppe A',
        'teams': [
            {'name': 'Deutschland', 'points': 6, 'goals_for': 5, 'goals_against': 2},
            {'name': 'Spanien', 'points': 4, 'goals_for': 4, 'goals_against': 3},
            # ...
        ]
    },
    # ... weitere Gruppen
]
return render_template('groups.html', groups=groups_data)
```

---

### GET /bracket

**Beschreibung:** Zeigt den kompletten K.O.-Turnierbaum

**Template:** `templates/bracket.html`

**Status:** 🔧 TODO - Von Schülern zu implementieren

**Aufgaben:**
1. Alle Matches aus DB laden (mit JOINs für Teams und Results)
2. Nach Runden gruppieren
3. An Template übergeben

**Beispiel SQL-Query:**
```sql
SELECT 
    m.id, m.round, m.match_order,
    t1.name as team1_name, t1.code as team1_code,
    t2.name as team2_name, t2.code as team2_code,
    r.team1_goals, r.team2_goals,
    m.winner_id
FROM matches m
LEFT JOIN teams t1 ON m.team1_id = t1.id
LEFT JOIN teams t2 ON m.team2_id = t2.id
LEFT JOIN results r ON m.id = r.match_id
WHERE m.round IN ('sechzehntelfinale', 'achtelfinale', 'viertelfinale', 'halbfinale', 'finale')
ORDER BY m.match_order
```

**Beispiel-Code:**
```python
@app.route('/bracket')
def bracket():
    conn = get_db_connection()
    matches = conn.execute('...').fetchall()
    conn.close()
    
    # Nach Runden gruppieren
    rounds = {}
    for match in matches:
        round_name = match['round']
        if round_name not in rounds:
            rounds[round_name] = []
        rounds[round_name].append(dict(match))
    
    return render_template('bracket.html', rounds=rounds)
```

---

### GET /matches

**Beschreibung:** Zeigt alle Spiele mit Filter-Möglichkeit

**Template:** `templates/matches.html`

**Status:** 🔧 TODO - Von Schülern zu implementieren

**Query-Parameter:**
- `round` (optional): Filter nach Runde (z.B. `?round=achtelfinale`)

**Aufgaben:**
1. Alle Matches laden
2. Optional nach Runde filtern
3. An Template übergeben

**Beispiel-Code:**
```python
@app.route('/matches')
def matches():
    round_filter = request.args.get('round')
    conn = get_db_connection()
    
    if round_filter:
        matches = conn.execute('''
            SELECT ... WHERE round = ?
        ''', (round_filter,)).fetchall()
    else:
        matches = conn.execute('SELECT ...').fetchall()
    
    conn.close()
    return render_template('matches.html', matches=[dict(m) for m in matches])
```

---

## 🔌 API-Endpoints (AJAX)

Diese Endpoints geben JSON zurück und werden für interaktive Features genutzt.

| Methode | Endpoint | Status | Beschreibung |
|---------|----------|--------|--------------|
| GET | `/api/hello` | ✅ Implementiert | Test-Endpoint |
| POST | `/api/matches/<id>/result` | 🔧 TODO | Ergebnis eintragen |

### GET /api/hello

**Beschreibung:** Test-Endpoint um zu prüfen ob der Server läuft

**Request:**
```http
GET /api/hello
```

**Response:**
```json
{
  "message": "Hello, WM-Turnierbaum!",
  "status": "running",
  "version": "2.0.0 (MVC)"
}
```

---

### POST /api/matches/<id>/result

**Beschreibung:** Trägt das Ergebnis eines Spiels ein (AJAX-Request)

**Status:** 🔧 TODO - Von Schülern zu implementieren

**Request:**
```http
POST /api/matches/1/result
Content-Type: application/json

{
  "team1_goals": 2,
  "team2_goals": 1
}
```

**Request Body:**
| Feld | Typ | Erforderlich | Beschreibung |
|------|-----|--------------|--------------|
| team1_goals | integer | Ja | Tore von Team 1 (≥ 0) |
| team2_goals | integer | Ja | Tore von Team 2 (≥ 0) |

**Response (Erfolg):**
```json
{
  "success": true,
  "message": "Ergebnis gespeichert",
  "winner_id": 1
}
```

**Response (Fehler):**
```json
{
  "success": false,
  "error": "Ungültige Daten"
}
```
HTTP Status: 400

**Implementierungs-Aufgaben:**
1. JSON-Daten validieren
2. Ergebnis in `results`-Tabelle speichern
3. Gewinner berechnen
4. `winner_id` in `matches`-Tabelle eintragen
5. Gewinner in nächste Runde eintragen

**Beispiel-Code:**
```python
@app.route('/api/matches/<int:match_id>/result', methods=['POST'])
def submit_result(match_id):
    data = request.get_json()
    
    # Validierung
    if not data or 'team1_goals' not in data or 'team2_goals' not in data:
        return jsonify({'success': False, 'error': 'Ungültige Daten'}), 400
    
    team1_goals = data['team1_goals']
    team2_goals = data['team2_goals']
    
    # TODO: Ergebnis speichern, Gewinner berechnen, etc.
    
    return jsonify({'success': True, 'message': 'Ergebnis gespeichert'})
```

---

## 🗄️ Datenbank-Schema

### Tabelle: teams

| Spalte | Typ | Beschreibung |
|--------|-----|--------------|
| id | INTEGER PRIMARY KEY | Team-ID |
| name | TEXT | Team-Name (z.B. "Deutschland") |
| code | TEXT | FIFA-Code (z.B. "GER") |
| flag_code | TEXT | Flaggen-Code für flagcdn.com |
| group_id | INTEGER | Gruppen-ID (NULL für K.O.-Runde) |
| created_at | TIMESTAMP | Erstellungsdatum |

### Tabelle: matches

| Spalte | Typ | Beschreibung |
|--------|-----|--------------|
| id | INTEGER PRIMARY KEY | Match-ID |
| team1_id | INTEGER | Team 1 (FK zu teams) |
| team2_id | INTEGER | Team 2 (FK zu teams) |
| round | TEXT | Runde (z.B. "achtelfinale") |
| match_order | INTEGER | Reihenfolge in der Runde |
| match_date | TIMESTAMP | Spieldatum (optional) |
| stadium | TEXT | Stadion (optional) |
| status | TEXT | Status (pending/finished) |
| winner_id | INTEGER | Gewinner (FK zu teams) |
| created_at | TIMESTAMP | Erstellungsdatum |

### Tabelle: results

| Spalte | Typ | Beschreibung |
|--------|-----|--------------|
| id | INTEGER PRIMARY KEY | Result-ID |
| match_id | INTEGER | Match (FK zu matches) |
| team1_goals | INTEGER | Tore Team 1 |
| team2_goals | INTEGER | Tore Team 2 |
| team1_penalties | INTEGER | Elfmeter Team 1 (optional) |
| team2_penalties | INTEGER | Elfmeter Team 2 (optional) |
| submitted_at | TIMESTAMP | Eingetragen am |

---

## 🛠️ Hilfsfunktionen

### get_db_connection()

Stellt eine Verbindung zur SQLite-Datenbank her.

```python
def get_db_connection():
    db_path = os.path.join(os.path.dirname(__file__), 'database', 'wm_tournament.db')
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row  # Ermöglicht Zugriff per Spaltenname
    return conn
```

### get_all_teams()

Lädt alle Teams aus der Datenbank.

```python
def get_all_teams():
    conn = get_db_connection()
    teams = conn.execute('SELECT * FROM teams ORDER BY name').fetchall()
    conn.close()
    return [dict(team) for team in teams]
```

---

## 📝 Jinja2-Template-Syntax

### Variablen ausgeben
```html
<h1>{{ title }}</h1>
<p>{{ team.name }}</p>
```

### Loops
```html
{% for team in teams %}
    <div>{{ team.name }}</div>
{% endfor %}
```

### Conditionals
```html
{% if team1_goals is not none %}
    <strong>{{ team1_goals }}</strong>
{% else %}
    <span>-</span>
{% endif %}
```

### Default-Werte
```html
{{ team1_name|default('TBD') }}
```

### Template-Vererbung
```html
<!-- base.html -->
{% block content %}{% endblock %}

<!-- index.html -->
{% extends "base.html" %}
{% block content %}
    <h1>Inhalt</h1>
{% endblock %}
```

---

## 🧪 Testen

### Server starten
```bash
cd backend
python app.py
```

### Im Browser testen
- Startseite: http://localhost:8082/
- Gruppenphase: http://localhost:8082/groups
- Turnierbaum: http://localhost:8082/bracket
- Spiele: http://localhost:8082/matches

### Mit curl testen
```bash
# Test-Endpoint
curl http://localhost:8082/api/hello

# Ergebnis eintragen (wenn implementiert)
curl -X POST http://localhost:8082/api/matches/1/result \
  -H "Content-Type: application/json" \
  -d '{"team1_goals": 2, "team2_goals": 1}'
```

---

## 📚 Weitere Ressourcen

- [Flask Dokumentation](https://flask.palletsprojects.com/)
- [Jinja2 Template Guide](https://jinja.palletsprojects.com/en/3.1.x/templates/)
- [SQLite Tutorial](https://www.sqlitetutorial.net/)
