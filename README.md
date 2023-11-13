## Nytt dbt prosjekt

### Utvikling
I mappen ```vscode-innstillinger``` er det jsonfiler som kan legge i en ```.vscode``` mappe slik at det detekteres av Vscode. I settings.json er det et oppsett for å formattere og konfigurere vscode til å fungere bra med dbt. Det er blant annet deaktivert syntaks highlightnig for filer i target-mappen slik at man får et hint om at man er i ferd med å redigere feil sql fil.

Det er også mulig å gjøre disse innstillingene generelle, slik at vi ikke trenger å ha disse filene for hvert dbt prosjekt. Dette er en pågående prosess og ligger under ```vscode-innstillinger/User/settings.json```

I tillegg starter skriptet [setup_dbt_env.ps1](https://github.com/navikt/dvh_template/blob/dbt_template/dbt/setup_python_env.ps1) hver gang man åpner en terminal. Det oppretter automatisk et virtuelt python miljø i dbt mappa med navn ```.dbtenv``` derom det ikke finnes fra før. Deretter oppdateres pip og nødvendige pakker på [requirements.txt](https://github.com/navikt/dvh_template/blob/dbt_template/dbt/requirements.txt) installeres. Oppdater ønsket versjon av dbt i denne filen før skriptet kjøres.

``dbt deps`` blir kjørt automatisk, slik at du har alle pakkene tilgjengelig ved kjøring av dbt kommandoer.

Skriptet setter også miljøvariabler for å koble opp mot øsnket database. Databasene er konfigurert i profiles.yml og du kan velge mellom U (dwhu1), R (dwhr), Q (dwhq0) eller P (dwh_ha) for å koble til ønsket miljø. Skriptet spør også om brukernavn og passord og setter det som miljøvarible slik at de ikke blir lagret i klartekst.

Til slutt slettes HTTPS_PROXY slik at vi kan får kontakt med Oracle, hvis ikke vil alle forspørsler mot https gå ut mot internett og der finner vi ikke Oracle. Dette er et hack for å kunne kjøre thin client fra utviklerimage.

### Oppsett
- Gi navn til prosjektet i dbt_project.yml
- Opprett en profil i profiles.yml og referer til profilen i dbt_project.yml


For å kjøre dbt prosjektet fra utviklerimage må dbt ha tilgang til secrets for:
- miljø
- komponentskjema
- personlig brukernavn
- personlig passord

Disse secretene settes opp med skriptet `setup_db_user.ps1`, som setter dem som miljøvariabler. Skriptet kjøres fra kommandolinjen og den må kjøres fra dbt folderen fordi skritet også setter pathen for profiles.yml filen.

Eksempel på kjøring:

 ```PS C:\datavarehus\dvh_arb_cv\dbt> ./setup_db_user.ps1```

### Schedulering

dbt_run.py er et skript for schedulere dbt prosjektet i Airflow. Denne filen må endres til å passe sammen med secrets håndteringen til teamet.

### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
