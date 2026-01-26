/**
 * Matches.js - Interaktivität für Spiele-Seite
 * ==============================================
 * 
 * Dieses Script steuert:
 * - Modal öffnen/schließen
 * - Ergebnis-Eingabe per AJAX
 * - Filter-Dropdown
 */

// ============================================
// Modal-Funktionen
// ============================================

function openModal(matchId, team1Name, team2Name) {
    const modal = document.getElementById('result-modal');
    const matchIdInput = document.getElementById('match-id');
    const team1Label = document.getElementById('team1-label');
    const team2Label = document.getElementById('team2-label');
    
    // Match-Daten setzen
    matchIdInput.value = matchId;
    if (team1Name) team1Label.textContent = team1Name;
    if (team2Name) team2Label.textContent = team2Name;
    
    // Modal anzeigen
    modal.classList.remove('hidden');
}

function closeModal() {
    const modal = document.getElementById('result-modal');
    modal.classList.add('hidden');
    
    // Formular zurücksetzen
    document.getElementById('result-form').reset();
}

// Modal schließen bei ESC-Taste
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
        closeModal();
    }
});


// ============================================
// Ergebnis-Eingabe (AJAX)
// ============================================

// TODO: Form-Submit Handler
// document.getElementById('result-form').addEventListener('submit', async (e) => {
//     e.preventDefault();
//     
//     const matchId = document.getElementById('match-id').value;
//     const team1Goals = document.getElementById('team1-goals').value;
//     const team2Goals = document.getElementById('team2-goals').value;
//     
//     try {
//         const response = await fetch(`/api/matches/${matchId}/result`, {
//             method: 'POST',
//             headers: {
//                 'Content-Type': 'application/json'
//             },
//             body: JSON.stringify({
//                 team1_goals: parseInt(team1Goals),
//                 team2_goals: parseInt(team2Goals)
//             })
//         });
//         
//         const data = await response.json();
//         
//         if (data.success) {
//             alert('Ergebnis gespeichert!');
//             closeModal();
//             // Seite neu laden um Ergebnis anzuzeigen
//             window.location.reload();
//         } else {
//             alert('Fehler: ' + data.error);
//         }
//     } catch (error) {
//         console.error('Fehler beim Speichern:', error);
//         alert('Fehler beim Speichern des Ergebnisses');
//     }
// });


// ============================================
// Filter-Dropdown
// ============================================

// TODO: Filter-Handler
// document.getElementById('round-filter')?.addEventListener('change', (e) => {
//     const round = e.target.value;
//     
//     if (round) {
//         // Mit Filter neu laden
//         window.location.href = `/matches?round=${round}`;
//     } else {
//         // Ohne Filter neu laden
//         window.location.href = '/matches';
//     }
// });


console.log('Matches.js geladen - Modal-Funktionen verfügbar');
