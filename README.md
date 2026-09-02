# Markdown_files

Backup- en versiebeheerrepo voor Ramon's **agent-skills** (de `.agent` bestanden).

## Inhoud

```
.agents/
└── skills/          →  C:\Users\ramon\.agents\skills\
    ├── find-skills/
    ├── improve-codebase-architecture/
    ├── mql5-coderegels/
    ├── mql5-ea-bouwen/
    ├── mql5-ea-bouwen-workspace/
    ├── mql5-onboarding/
    ├── skill-creator/
    └── update-skills/
```

De mapstructuur spiegelt de lokale locatie 1-op-1, zodat terugzetten op een
nieuwe PC een simpele kopie terug is.

## Uploaden (de knop)

Dubbelklik **`upload-agents.bat`** om de laatste versies van je skills naar
GitHub te uploaden:

1. De skills worden gekopieerd van `C:\Users\ramon\.agents\skills` naar deze repo.
2. Er volgt een veiligheidscheck: als er bestanden zouden worden *verwijderd*,
   stopt het script (typ `ja` om tóch door te gaan).
3. Optioneel commit-bericht invoeren (ENTER = automatische datum/tijd).
4. Alles wordt gecommit en gepusht naar `origin/main`.

## Terugzetten op een nieuwe PC

```bat
git clone https://github.com/MonBoe007/Markdown_files.git
xcopy /e /i /y Markdown_files\.agents\skills %USERPROFILE%\.agents\skills
```