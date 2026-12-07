# Appointments

```http
POST /appointments
Content-Type: application/json

{ "patient": "p-17", "start": "2026-12-08T09:30:00Z", "minutes": 20 }
```

A booked appointment goes through these states:

![States of an appointment](files/12/states.svg)

This is the API wiki's attachment 12; the handbook's [opening hours](page:handbook/opening-hours) show its own attachment 12.
