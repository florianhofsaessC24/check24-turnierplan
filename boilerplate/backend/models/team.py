"""
Team Model
==========

Datenmodell für Teams (Mannschaften).

Dieses Model kapselt die Datenbankzugriffe für Teams.
"""


class Team:
    """
    Repräsentiert ein Team im Turnier.
    
    Attributes:
        id (int): Eindeutige Team-ID
        name (str): Vollständiger Name (z.B. "Deutschland")
        code (str): FIFA-Ländercode (z.B. "GER")
        flag_url (str): Pfad zur Flagge
        group_id (int): Gruppen-ID (NULL im MVP)
    """
    
    def __init__(self, id, name, code, flag_url, group_id=None, created_at=None):
        self.id = id
        self.name = name
        self.code = code
        self.flag_url = flag_url
        self.group_id = group_id
        self.created_at = created_at
    
    @staticmethod
    def get_all(conn):
        """
        Lädt alle Teams aus der Datenbank.
        
        Args:
            conn: SQLite-Datenbankverbindung
        
        Returns:
            list[Team]: Liste aller Teams, sortiert nach Name
        """
        cursor = conn.execute('SELECT * FROM teams ORDER BY name')
        teams = cursor.fetchall()
        return [Team(**dict(team)) for team in teams]
    
    # TODO: Implementiere get_by_id
    # @staticmethod
    # def get_by_id(conn, team_id):
    #     """
    #     Lädt ein einzelnes Team anhand seiner ID.
    #     
    #     Args:
    #         conn: SQLite-Datenbankverbindung
    #         team_id: ID des gesuchten Teams
    #     
    #     Returns:
    #         Team: Das gefundene Team, oder None
    #     
    #     Beispiel:
    #         team = Team.get_by_id(conn, 1)
    #         if team:
    #             print(team.name)  # "Deutschland"
    #     """
    #     cursor = conn.execute('SELECT * FROM teams WHERE id = ?', (team_id,))
    #     team = cursor.fetchone()
    #     if team:
    #         return Team(**dict(team))
    #     return None
    
    def to_dict(self):
        """
        Konvertiert das Team zu einem Dictionary.
        
        Wird benötigt um das Team als JSON zurückzugeben.
        
        Returns:
            dict: Team als Dictionary
        
        Beispiel:
            team = Team.get_by_id(conn, 1)
            return jsonify(team.to_dict())
        """
        return {
            'id': self.id,
            'name': self.name,
            'code': self.code,
            'flag_url': self.flag_url,
            'group_id': self.group_id
        }
    
    def __repr__(self):
        """String-Repräsentation für Debugging."""
        return f"Team({self.id}, '{self.name}', '{self.code}')"


# TODO: Erstelle Match-Model in match.py
# class Match:
#     def __init__(self, id, team1_id, team2_id, round, match_number, ...):
#         ...
#     
#     @staticmethod
#     def get_all(conn):
#         ...
#     
#     @staticmethod
#     def get_by_round(conn, round_name):
#         ...
#     
#     def set_winner(self, conn, winner_id):
#         ...


# TODO: Erstelle Result-Model in result.py
# class Result:
#     def __init__(self, id, match_id, team1_goals, team2_goals, ...):
#         ...
#     
#     @staticmethod
#     def create(conn, match_id, team1_goals, team2_goals):
#         ...
