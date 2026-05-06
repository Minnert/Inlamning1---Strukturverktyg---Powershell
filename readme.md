# Strukturverktyg i PowerShell

## Kort beskrivning

Detta PowerShell-script skapar en enkel mappstruktur för ett kundsystem eller en miljö.

Scriptet frågar användaren efter ett namn och skapar sedan en huvudmapp med det namnet.  
Inuti huvudmappen skapas tre undermappar:

- logs
- scripts
- temp

I mappen `logs` skapas även en loggfil med dagens datum i filnamnet.

Exempel på loggfil:

```text
log-2026-05-06.txt