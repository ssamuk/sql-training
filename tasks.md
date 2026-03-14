# SQL-harjoitukset (30 tehtävää)

## Perusteet
1. Listaa kaikkien opiskelijoiden nimet ja sähköpostit.
2. Listaa kaikki kurssit aakkosjärjestyksessä kurssikoodin mukaan.
3. Listaa opiskelijat, jotka ovat aloittaneet vuonna 2024 tai myöhemmin.
4. Listaa opettajat, joiden asiantuntemus on "Analytics".
5. Listaa profiilit, joista `github_url` puuttuu (`NULL`).
6. Näytä kurssit, joiden opintopisteet ovat vähintään 4.

## JOIN-harjoitukset
7. Listaa kurssin nimi ja sitä opettavan opettajan nimi.
8. Listaa opiskelijan nimi ja hänen profiilinsa GitHub-osoite.
9. Listaa kaikki ilmoittautumiset: opiskelijan nimi, kurssikoodi ja arvosana.
10. Listaa opiskelijat, joilla ei ole yhtään ilmoittautumista.
11. Listaa kurssit, joilla ei ole yhtään opiskelijaa.
12. Listaa opettajat ja montako kurssia kukin opettaa.

## Suodatus ja lajittelu
13. Listaa kaikki arvosanat laskevassa järjestyksessä (vain ei-NULL arvosanat).
14. Listaa opiskelijat, joiden nimi alkaa merkkijonolla "Student 1".
15. Listaa kurssit, joiden taso on "advanced".
16. Listaa ilmoittautumiset viimeisen 30 päivän ajalta.
17. Listaa opiskelijat, joiden profiilin bio sisältää sanan "SQL".
18. Listaa opiskelijat, joiden GitHub-osoite on NULL ja järjestä nimi nousevasti.

## Ryhmittely ja aggregaatit
19. Laske opiskelijoiden kokonaismäärä.
20. Laske kurssien kokonaismäärä tasoittain (`beginner`, `intermediate`, `advanced`).
21. Laske montako opiskelijaa on per kurssi.
22. Laske keskiarvoarvosana per kurssi (ohita NULL-arvot).
23. Laske korkein ja matalin arvosana per kurssi.
24. Listaa opiskelijat, joilla on enemmän kuin 2 ilmoittautumista.

## Alikyselyt ja CTE:t
25. Hae kurssi(t), joilla on korkein keskiarvoarvosana.
26. Hae opiskelijat, joiden arvosanan keskiarvo on yli koko tietokannan keskiarvon.
27. Hae opettajat, joiden kursseille on ilmoittautunut yhteensä yli 20 opiskelijaa.
28. Hae kurssit, joilla on vähintään yksi NULL-arvosana.

## Muokkauslauseet (INSERT/UPDATE/DELETE)
29. Päivitä kaikkien NULL-arvosanojen tilalle arvo 0.
30. Poista yksi opiskelija ja tarkista, mitä tapahtuu hänen profiililleen ja ilmoittautumisilleen viiteavainten vuoksi.
