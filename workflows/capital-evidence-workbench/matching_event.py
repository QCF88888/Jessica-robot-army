"""Convert a private matching-event note into workbench rows. No network calls."""

def matching_event(event_id, date, title, *, attended=False, feedback=()):
    """Registration alone never counts as attendance, a pitch or an application."""
    notes = list(feedback)
    if notes and not attended:
        raise ValueError("Record meeting feedback only after attendance")
    for note in notes:
        if not all(str(note.get(k) or "").strip() for k in
                   ("project", "need", "response", "evidence", "next_step")):
            raise ValueError("Incomplete project feedback")
    row = dict(id=event_id, date=date, title=title, owner="004",
               status="Attended" if attended else "Registered",
               role="attendee", pitchApplied=False, formalSubmission=False,
               detail="Assess technical fit, commercialisation and pilot demand.",
               feedback=notes)
    return {"timeline": [row], "actions": [dict(row,
            title="Review feedback" if attended else "Assess partnership fit")]}


if __name__ == "__main__":
    args = ("example", "YYYY-MM-DD", "Co-founder matching")
    before = matching_event(*args)["timeline"][0]
    assert before["status"] == "Registered" and not before["formalSubmission"]
    assert not before["pitchApplied"] and not before["feedback"]
    after = matching_event(*args, attended=True)["timeline"][0]
    assert after["status"] == "Attended" and not after["formalSubmission"]
    try:
        matching_event(*args, feedback=[{}])
    except ValueError:
        pass
    else:
        raise AssertionError("Premature feedback accepted")
