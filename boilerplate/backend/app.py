"""
WM-Turnierbaum Backend - Flask Server mit Template-Rendering (MVC)
===================================================================

Dieser Flask-Server nutzt das MVC-Pattern:
- Model: Datenbank-Zugriff (models/)
- View: Jinja2-Templates (templates/)
- Controller: Routes in dieser Datei

Bereits implementiert:
- GET / - Startseite mit allen Teams
- GET /teams - Teams-Übersicht

TODO (von euch zu implementieren):
- GET /groups - Gruppenphase anzeigen
- GET /bracket - Turnierbaum anzeigen
- GET /matches - Spiele-Übersicht
- POST /matches/<id>/result - Ergebnis eintragen (AJAX)
"""

from flask import Flask, render_template, jsonify, request, redirect, url_for
from flask_cors import CORS
import sqlite3
import os

app = Flask(__name__)
CORS(app)  # Für AJAX-Requests


# ============================================
# Datenbank-Hilfsfunktionen (Model-Layer)
# ============================================

def get_db_connection():
    """
    Stellt eine Verbindung zur SQLite-Datenbank her.
    
    Returns:
        sqlite3.Connection: Datenbankverbindung mit Row-Factory
    """
    db_path = os.path.join(os.path.dirname(__file__), 'database', 'wm_tournament.db')
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row  # Ermöglicht Zugriff per Spaltenname
    return conn


def get_all_teams():
    """
    Lädt alle Teams aus der Datenbank.
    
    Returns:
        list: Liste von Team-Dictionaries
    """
    conn = get_db_connection()
    teams = conn.execute('SELECT * FROM teams ORDER BY name').fetchall()
    conn.close()
    return [dict(team) for team in teams]


# ============================================
# View-Routes (Controller-Layer) - Bereits implementiert
# ============================================

@app.route('/')
def index():
    """
    Startseite: Zeigt alle teilnehmenden Teams.
    
    MVC-Pattern:
    - Model: get_all_teams() lädt Daten
    - View: templates/index.html rendert HTML
    - Controller: Diese Funktion verbindet beides
    """
    teams = get_all_teams()
    return render_template('index.html', 
                         title='WM-Turnierbaum 2026',
                         teams=teams,
                         team_count=len(teams))


@app.route('/teams')
def teams():
    """
    Teams-Übersicht (alternative Darstellung).
    Nutzt dasselbe Template wie die Startseite.
    """
    teams = get_all_teams()
    return render_template('index.html',
                         title='Alle Teams',
                         teams=teams,
                         team_count=len(teams))


# ============================================
# View-Routes - TODO (von euch zu implementieren)
# ============================================

@app.route('/groups')
def groups():
    """
    Zeigt die Gruppenphase mit allen 12 Gruppen.
    
    TODO: Implementierung von Schülern
    - Gruppen-Daten aus DB laden oder Mock-Daten erstellen
    - Daten an Template übergeben
    """
    # Aktuell nur Platzhalter - Template zeigt TODO-Hinweise
    return render_template('groups.html')


@app.route('/bracket')
def bracket():
    """
    Zeigt den kompletten K.O.-Turnierbaum.
    
    TODO: Implementierung von Schülern
    - Matches aus DB laden und nach Runden gruppieren
    - Daten an Template übergeben
    """
    # Aktuell nur Platzhalter - Template zeigt TODO-Hinweise
    return render_template('bracket.html')


@app.route('/matches')
def matches():
    """
    Zeigt alle Spiele mit Filter-Möglichkeit.
    
    TODO: Implementierung von Schülern
    - Matches aus DB laden
    - Optional nach Runde filtern
    - Daten an Template übergeben
    """
    # Aktuell nur Platzhalter - Template zeigt TODO-Hinweise
    round_filter = request.args.get('round')
    return render_template('matches.html', round_filter=round_filter)


# ============================================
# API-Endpoints für AJAX (JSON-Responses)
# ============================================

@app.route('/api/hello', methods=['GET'])
def api_hello():
    """
    Test-Endpoint um zu prüfen, ob der Server läuft.
    """
    return jsonify({
        'message': 'Hello, WM-Turnierbaum!',
        'status': 'running',
        'version': '2.0.0 (MVC)'
    })


# TODO: Ergebnis eintragen (AJAX)
# @app.route('/api/matches/<int:match_id>/result', methods=['POST'])
# def submit_result(match_id):
#     """
#     Trägt das Ergebnis eines Spiels ein (AJAX-Request).
#     
#     Request Body (JSON):
#         {
#             "team1_goals": 2,
#             "team2_goals": 1
#         }
#     
#     Response (JSON):
#         {
#             "success": true,
#             "winner_id": 1,
#             "message": "Ergebnis gespeichert"
#         }
#     
#     Aufgaben:
#     1. JSON-Daten validieren
#     2. Ergebnis in DB speichern
#     3. Gewinner berechnen
#     4. Gewinner in nächste Runde eintragen
#     5. JSON-Response zurückgeben
#     """
#     data = request.get_json()
#     
#     # TODO: Validierung
#     if not data or 'team1_goals' not in data or 'team2_goals' not in data:
#         return jsonify({'success': False, 'error': 'Ungültige Daten'}), 400
#     
#     # TODO: Implementierung
#     
#     return jsonify({'success': True, 'message': 'Ergebnis gespeichert'})


# ============================================
# Hilfsfunktionen
# ============================================

# TODO: Gewinner berechnen
# def calculate_winner(team1_goals, team2_goals, team1_id, team2_id):
#     """Berechnet den Gewinner eines Spiels."""
#     if team1_goals > team2_goals:
#         return team1_id
#     elif team2_goals > team1_goals:
#         return team2_id
#     else:
#         return None  # Unentschieden (K.O. nicht erlaubt!)


# TODO: Gewinner in nächste Runde eintragen
# def advance_to_next_round(match_id, winner_id):
#     """Trägt den Gewinner in das nächste Spiel ein."""
#     pass


# ============================================
# Server starten
# ============================================

if __name__ == '__main__':
    print("=" * 50)
    print("WM-Turnierbaum Backend Server (MVC)")
    print("=" * 50)
    print("Server startet auf: http://localhost:8082")
    print("Startseite: http://localhost:8082/")
    print("=" * 50)
    
    app.run(debug=True, port=8082)
