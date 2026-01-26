#!/usr/bin/env python3
"""
Datenbank-Initialisierung
=========================

Dieses Skript initialisiert die SQLite-Datenbank für den WM-Turnierbaum.

Verwendung:
    python backend/database/init_db.py

Was passiert:
    1. Bestehende Datenbank wird gelöscht (falls vorhanden)
    2. Neue Datenbank wird erstellt
    3. Schema wird geladen (schema.sql)
    4. Seed-Daten werden eingefügt (seed_data.sql)

Nach Ausführung habt ihr:
    - 48 Teams (42 qualifiziert + 6 Play-off-Platzhalter)
    - 31 K.O.-Matches (Sechzehntelfinale bis Finale)
    - Leere Results-Tabelle
"""

import sqlite3
import os
import sys


def init_database():
    """
    Initialisiert die Datenbank mit Schema und Seed-Daten.
    """
    # Pfade relativ zu diesem Skript
    script_dir = os.path.dirname(os.path.abspath(__file__))
    db_path = os.path.join(script_dir, 'wm_tournament.db')
    schema_path = os.path.join(script_dir, 'schema.sql')
    seed_path = os.path.join(script_dir, 'seed_data.sql')
    
    print("=" * 50)
    print("WM-Turnierbaum - Datenbank-Initialisierung")
    print("=" * 50)
    
    # Prüfen ob SQL-Dateien existieren
    if not os.path.exists(schema_path):
        print(f"❌ FEHLER: schema.sql nicht gefunden!")
        print(f"   Erwartet in: {schema_path}")
        sys.exit(1)
    
    if not os.path.exists(seed_path):
        print(f"❌ FEHLER: seed_data.sql nicht gefunden!")
        print(f"   Erwartet in: {seed_path}")
        sys.exit(1)
    
    # Alte Datenbank löschen
    if os.path.exists(db_path):
        os.remove(db_path)
        print(f"🗑️  Alte Datenbank gelöscht: {db_path}")
    
    # Neue Datenbank erstellen
    conn = sqlite3.connect(db_path)
    cursor = conn.cursor()
    print(f"📁 Neue Datenbank erstellt: {db_path}")
    
    # Schema laden
    try:
        with open(schema_path, 'r', encoding='utf-8') as f:
            schema_sql = f.read()
            cursor.executescript(schema_sql)
            print("✅ Schema erfolgreich erstellt")
    except Exception as e:
        print(f"❌ FEHLER beim Schema: {e}")
        conn.close()
        sys.exit(1)
    
    # Seed-Daten laden
    try:
        with open(seed_path, 'r', encoding='utf-8') as f:
            seed_sql = f.read()
            cursor.executescript(seed_sql)
            print("✅ Seed-Daten erfolgreich eingefügt")
    except Exception as e:
        print(f"❌ FEHLER bei Seed-Daten: {e}")
        conn.close()
        sys.exit(1)
    
    # Commit und schließen
    conn.commit()
    
    # Statistiken ausgeben
    cursor.execute("SELECT COUNT(*) FROM teams")
    teams_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches")
    matches_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches WHERE round = 'sechzehntelfinale'")
    sf_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches WHERE round = 'achtelfinale'")
    af_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches WHERE round = 'viertelfinale'")
    vf_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches WHERE round = 'halbfinale'")
    hf_count = cursor.fetchone()[0]
    
    cursor.execute("SELECT COUNT(*) FROM matches WHERE round = 'finale'")
    finale_count = cursor.fetchone()[0]
    
    conn.close()
    
    print("")
    print("=" * 50)
    print("✅ Datenbank erfolgreich initialisiert!")
    print("=" * 50)
    print(f"   Pfad: {db_path}")
    print(f"   Teams: {teams_count}")
    print(f"   Matches gesamt: {matches_count}")
    print(f"     - Sechzehntelfinale: {sf_count}")
    print(f"     - Achtelfinale: {af_count}")
    print(f"     - Viertelfinale: {vf_count}")
    print(f"     - Halbfinale: {hf_count}")
    print(f"     - Finale: {finale_count}")
    print("=" * 50)
    print("")
    print("Nächster Schritt:")
    print("  python backend/app.py")
    print("")


if __name__ == '__main__':
    init_database()
