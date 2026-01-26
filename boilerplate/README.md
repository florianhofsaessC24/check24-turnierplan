# ⚽ WM-Turnierbaum Boilerplate (MVC-Pattern)

Starter-Projekt für das WM-Turnierbaum Schulprojekt mit **Flask Template-Rendering**.

## 🎯 Architektur: MVC-Pattern

Dieses Projekt nutzt das **Model-View-Controller (MVC)** Pattern:

- **Model** (Datenbank): SQLite mit Teams, Matches, Results
- **View** (Templates): Jinja2-Templates für HTML-Rendering
- **Controller** (Routes): Flask-Routes in `app.py`

**Vorteil:** Klare Trennung von Daten, Darstellung und Logik!

---

## 🚀 Quick Start

### 1. Repository klonen/herunterladen

Wenn du dies liest, hast du das vermutlich schon gemacht! 🎉

```bash
git clone [REPOSITORY-URL]
cd wm-turnierbaum-boilerplate
```

### 2. Virtual Environment & Dependencies

```bash
# Virtual Environment erstellen
python -m venv venv

# Aktivieren
source venv/bin/activate  # Mac/Linux
venv\Scripts\activate     # Windows

# Dependencies installieren
pip install -r requirements.txt
```

### 3. Datenbank initialisieren

```bash
python backend/database/init_db.py
```

**Erwartete Ausgabe:**
```
==================================================
WM-Turnierbaum - Datenbank-Initialisierung
==================================================
📁 Neue Datenbank erstellt: .../wm_tournament.db
✅ Schema erfolgreich erstellt
✅ Seed-Daten erfolgreich eingefügt

==================================================
✅ Datenbank erfolgreich initialisiert!
==================================================
   Pfad: .../backend/database/wm_tournament.db
   Teams: 48
   Matches gesamt: 31
     - Sechzehntelfinale: 16
     - Achtelfinale: 8
     - Viertelfinale: 4
     - Halbfinale: 2
     - Finale: 1
==================================================

Nächster Schritt:
  python backend/app.py
```

### 4. Server starten

```bash
cd backend
python app.py
```

**Erwartete Ausgabe:**
```
==================================================
WM-Turnierbaum Backend Server (MVC)
==================================================
Server startet auf: http://localhost:8082
Startseite: http://localhost:8082/
==================================================
 * Running on http://127.0.0.1:8082
```

### 5. Browser öffnen

Öffne **http://localhost:8082/** in deinem Browser.

Du solltest die Startseite mit allen 48 Teams sehen! 🎉

---

## ✅ Was ist vorbereitet?

| Komponente | Status | Beschreibung |
|------------|--------|--------------|
| Flask-Backend | ✅ Funktioniert | Server mit Template-Rendering |
| SQLite-Datenbank | ✅ Funktioniert | 48 Teams, 31 K.O.-Matches |
| Base-Template | ✅ Funktioniert | `base.html` mit Navigation |
| Team-Übersicht | ✅ Funktioniert | `index.html` zeigt alle Teams |
| Basis-CSS | ✅ Funktioniert | Modernes Styling |
| Gruppenphase | 🔧 TODO | Template vorhanden, Logik fehlt |
| Turnierbaum | 🔧 TODO | Template vorhanden, Logik fehlt |
| Spiele-Liste | 🔧 TODO | Template vorhanden, Logik fehlt |
| Ergebnis-Eingabe | 🔧 TODO | Modal vorhanden, Backend fehlt |

---

## 🔧 Was müsst ihr implementieren?

### Backend (app.py):

1. **Gruppenphase-Route** (`/groups`)
   - Gruppen-Daten laden (DB oder Mock-Daten)
   - An Template übergeben

2. **Turnierbaum-Route** (`/bracket`)
   - Alle K.O.-Matches laden
   - Nach Runden gruppieren
   - An Template übergeben

3. **Spiele-Route** (`/matches`)
   - Alle Matches laden
   - Optional nach Runde filtern
   - An Template übergeben

4. **Ergebnis-API** (`POST /api/matches/<id>/result`)
   - Ergebnis validieren und speichern
   - Gewinner berechnen
   - In nächste Runde eintragen

### Templates (Jinja2):

1. **groups.html**
   - Loop über Gruppen-Daten
   - Teams mit Punkten/Toren anzeigen
   - Qualifizierte Teams hervorheben

2. **bracket.html**
   - Loop über Runden und Matches
   - Teams anzeigen (oder "TBD")
   - Ergebnisse anzeigen
   - Gewinner hervorheben

3. **matches.html**
   - Loop über alle Matches
   - Match-Karten mit Teams und Ergebnis
   - Button für Ergebnis-Eingabe

### CSS (style.css):

- **Gruppenphase-Styling**: Grid-Layout, Tabellen
- **Turnierbaum-Styling**: Horizontal angeordnete Runden
- **Match-Karten**: Styling für Spiele-Liste
- **Modal**: Overlay und Content-Box

### JavaScript (matches.js):

- Modal öffnen/schließen
- AJAX-Request für Ergebnis-Eingabe
- Filter-Dropdown
- Seite nach Submit neu laden

---

## 📁 Projekt-Struktur

```
wm-turnierbaum-boilerplate/
├── backend/
│   ├── app.py                 # ✅ Flask-Server (MVC-Controller)
│   ├── models/                # Datenmodelle
│   ├── controllers/           # (Optional für größere Projekte)
│   ├── database/              # ✅ DB-Setup
│   ├── templates/             # ✅ Jinja2-Templates (Views)
│   │   ├── base.html          # ✅ Basis-Template
│   │   ├── index.html         # ✅ Team-Übersicht
│   │   ├── groups.html        # 🔧 TODO: Gruppenphase
│   │   ├── bracket.html       # 🔧 TODO: Turnierbaum
│   │   └── matches.html       # 🔧 TODO: Spiele-Liste
│   └── static/                # CSS, JS, Bilder
│       ├── css/style.css      # ✅ Styling
│       └── js/matches.js      # 🔧 TODO: Interaktivität
├── docs/
│   └── API.md                 # API-Dokumentation
├── README.md                  # Diese Datei
├── STRUCTURE.md               # Struktur-Erklärung
└── TODO.md                    # Aufgabenliste
```

---

## 🎓 MVC-Pattern Erklärung

### Beispiel: Team-Übersicht

**1. Model (Daten laden):**
```python
def get_all_teams():
    conn = get_db_connection()
    teams = conn.execute('SELECT * FROM teams').fetchall()
    conn.close()
    return [dict(team) for team in teams]
```

**2. Controller (Route):**
```python
@app.route('/')
def index():
    teams = get_all_teams()  # Model
    return render_template('index.html', teams=teams)  # View
```

**3. View (Template):**
```html
{% for team in teams %}
    <div class="team-card">
        <h3>{{ team.name }}</h3>
    </div>
{% endfor %}
```

**Ergebnis:** Klare Trennung! Daten → Logik → Darstellung

---

## 📚 Hilfe & Ressourcen

### Dokumentation:
- **API-Dokumentation:** [`docs/API.md`](docs/API.md)
- **Struktur-Erklärung:** [`STRUCTURE.md`](STRUCTURE.md)
- **Aufgabenliste:** [`TODO.md`](TODO.md)

### Nützliche Links:
- [Flask Dokumentation](https://flask.palletsprojects.com/)
- [Jinja2 Template Guide](https://jinja.palletsprojects.com/en/3.1.x/templates/)
- [SQLite Tutorial](https://www.sqlitetutorial.net/)
- [CSS Grid Guide](https://css-tricks.com/snippets/css/complete-guide-grid/)

---

## 🆘 Troubleshooting

### Server startet nicht?
- Virtual Environment aktiviert? (`source venv/bin/activate`)
- Dependencies installiert? (`pip install -r requirements.txt`)
- Port 8082 belegt? → Ändere Port in `app.py`

### Teams werden nicht angezeigt?
- Datenbank initialisiert? (`python backend/database/init_db.py`)
- Server läuft? (Check http://localhost:8082/)

### Template-Fehler?
- Jinja2-Syntax korrekt? (`{% %}` für Logik, `{{ }}` für Variablen)
- Template-Name richtig? (Muss in `templates/` liegen)

---

**Viel Erfolg mit eurem MVC-Projekt! 🏆**
