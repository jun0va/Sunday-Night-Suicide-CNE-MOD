function onNoteCreation(e) {
    if (e.noteType != 'Hurt Note') return;
    e.note.splash = 'hurt';
    e.mustHit = false;
}

var triggered:Bool = false;
function onNoteHit(e){
    if (e.noteType != 'Hurt Note') return;
    e.misses = true;
    e.healthGain = -(e.note.isSustainNote ? 0.25 : 0.1);
    triggered = true;
    noteMiss(e.note.strumLine, e.note);
    boyfriend.playAnim('hurt', true);
    e.animCancelled = true;
}

function onPlayerMiss(e){
    if (e.noteType != 'Hurt Note') return;
    if (!triggered){
        e.cancel();
        if (e.strumLine != null && e.note != null)
            e.strumLine.deleteNote(e.note);
    }
    triggered = false;
}