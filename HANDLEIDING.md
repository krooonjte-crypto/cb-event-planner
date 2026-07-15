# Chained Brothers – Event Planner Setup

## Wat heb je nodig?
- Een gratis **Supabase** account (database)
- Een gratis **Netlify** account (hosting) — of gewoon lokaal openen

---

## Stap 1 – Supabase aanmaken (5 min)

1. Ga naar [supabase.com](https://supabase.com) → **Start your project** (gratis)
2. Maak een nieuw project aan, kies een naam en wachtwoord
3. Wacht ~2 minuten tot het project klaar is

### Database aanmaken
4. Ga naar **SQL Editor** (links in het menu)
5. Klik **New Query**
6. Kopieer de volledige inhoud van `setup.sql` en plak het in de editor
7. Klik **Run** (groene knop)
8. Je ziet "Success" — de database is klaar

### API sleutels ophalen
9. Ga naar **Settings → API** (links onderaan)
10. Kopieer de **Project URL** (bijv. `https://xxxxx.supabase.co`)
11. Kopieer de **anon/public** key (begint met `eyJ...`)

---

## Stap 2 – App openen en instellen

### Optie A: Lokaal openen (geen hosting nodig)
1. Dubbelklik op `index.html` — opent in je browser
2. Vul de Supabase URL en Key in
3. Klik **Verbinden & Opslaan**
4. Deel het bestand via WhatsApp/mail met je feest commissie
   *(iedereen ziet dezelfde data via Supabase)*

### Optie B: Online zetten via Netlify (iedereen kan er bij via link)
1. Ga naar [netlify.com](https://netlify.com) → gratis account
2. Sleep de map `chained-brothers` naar het Netlify dashboard
3. Je krijgt een link zoals `https://cb-planner.netlify.app`
4. Open de link, vul Supabase gegevens in → klaar!
5. Deel de link met je feest commissie

---

## Stap 3 – Eerste keer gebruiken

1. **Maak een evenement aan** (bijv. "Weekend Uitje 2025")
2. **Voeg leden toe** via Deelnemers → Lid toevoegen
3. **Voeg activiteiten toe** (puzzelrit, BBQ, kanoën...)
4. **Voeg taken toe** per activiteit met verantwoordelijke
5. **Voeg materialen toe** met wie ze meeneemt
6. **Markeer aanwezigheid** per lid (partner, kinderen)
7. **Voeg uitgaven toe** en zie de verrekening automatisch

---

## Functies overzicht

| Sectie | Wat kun je? |
|--------|-------------|
| Dashboard | Overzicht van alles in één oogopslag |
| Activiteiten | Lijst + visuele tijdlijn per dag |
| Taken | Taken per activiteit afvinken, filteren op persoon |
| Materialen | Wat moet mee, wie neemt het, klaar of niet |
| Deelnemers | Leden aanmelden, partner/kinderen toevoegen |
| Kosten | Uitgaven bijhouden, automatische verrekening |

---

## Tips
- Meerdere commissieleden kunnen tegelijk in de app werken
- Wijzigingen worden live gesynchroniseerd via Supabase
- De app werkt op telefoon, tablet en computer
- Supabase gratis tier: 500MB database, meer dan genoeg voor dit doel
