# Markdown_files

Backup- en versiebeheerrepo voor Ramon's **agent-skills** (de `.agent` bestanden).

## Inhoud

```
skills/              →  C:\Users\ramon\.agents\skills\
├── find-skills/
├── improve-codebase-architecture/
├── mql5-coderegels/
├── mql5-ea-bouwen/
├── mql5-ea-bouwen-workspace/
├── mql5-onboarding/
├── skill-creator/
└── update-skills/
```

De repo ligt **direct op `C:\Users\ramon\.agents`** — je skills-map is dus de
repo zelf. Er wordt niets gekopieerd; `skills\` staat live in versiebeheer.
`skills\_backups\` wordt genegeerd (gitignore) en nooit geüpload.

## Uploaden (de knop)

Dubbelklik **`upload-agents.bat`** (in `C:\Users\ramon\.agents`) om je skills
naar GitHub te uploaden:

1. Er volgt een veiligheidscheck: als er bestanden zouden worden *verwijderd*,
   stopt het script (typ `ja` om tóch door te gaan).
2. Optioneel commit-bericht invoeren (ENTER = automatische datum/tijd).
3. Alles wordt gecommit en gepusht naar `origin/main`.

## Terugzetten op een nieuwe PC

```bat
git clone https://github.com/MonBoe007/Markdown_files.git %USERPROFILE%\.agents
```