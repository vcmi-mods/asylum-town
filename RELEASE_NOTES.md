# Asylum Legacies 2.19 — RC2 / kandydat wydania

VCMI 1.8 | 2026-12-09

## English

Asylum Legacies combines the audited Modern 2.18 town and historical 1.08 variants under the original `asylum-town` mod and faction identifiers. Original author credits and contribution instructions are preserved in the manifest and README.

### Installation and variants

Extract the `asylum-town` directory into the VCMI Mods directory. Back up or move the previous installation first; do not merge two installations. Enable New Town Terrains / Stardust Terrain, then Asylum Legacies. The main mod is the Modern edition. No optional submod is required.

- **Classic Townscreen (1.08):** historical town-screen assets and animated water; Modern gameplay.
- **Legacy 1.08:** historical art and selected historical mechanics, including Swamp, 90 HP moat, Mental Shackles, Phantom Creator, Misfortune Pool and permanent Rise Apparitions at 50 HP per Shadowmare. Retains audited modern Stack Experience and compatibility fixes, including the 25% Soul Crusader damage reduction. Mutually exclusive with Classic Townscreen.
- **HotA Game Balance:** automatic compatibility balance; activates with HotA's Heroes balance module (`hota.gamebalance.heroes`). The internal Legacy/HotA bridge is automatic.

Select the desired gameplay variant before starting a new game. Keep the same active gameplay mods when loading a saved game. Legacy currently inherits the Modern boat and Stardust Terrain dependency. This is a restoration adapted to VCMI 1.8, not an exact executable reproduction of 1.08.

### Changes

- Migrated deprecated battle-event and spell bonuses; fixed hero specializations, building effects, dwelling masks, and a wrong T7 overview icon.
- Dancers gain up to 20% physical damage reduction through Stack Experience; repaired Shadow Dancer Poison filter. Removed rank-dependent FEARFUL pending VCMI #8402.
- Soul Crusader reduction lowered to 25%; revised Death Stare, Gift Delivery, Rise Apparitions and Death Ripple. Preserved historical double attack versus Modern double-damage chance.
- Misfortune Pool uses a Lua workaround for VCMI #5664.
- Automatic HotA hero specialization scaling; universal Advanced Forgetfulness for Margareta.
- Lossless BMP-to-PNG conversion; preserved existing language files, updated EN/PL texts. Fixed legacy town-hall frame basepath.

### QA scope

Headless regression on VCMI commit `964577d2965ee50ed26e06db5bb209c670377d3d`: QA10A completed 38 battles before final schema fixes. QA10B checked six save/load configurations, advancing from day 1 to day 2, and checked resource references. HotA and New Town Terrains were tested with extracted configuration fixtures, not a full client installation. Full GUI rendering, complete HotA integration and extended adventure play remain manual acceptance tasks. Some RMG diagnostics remain; see QA evidence. This is a private release candidate, not an official upstream release.

## Polski

Asylum Legacies łączy współczesny Azyl 2.18 po audycie z historyczną wersją 1.08. Zachowuje wspólny identyfikator frakcji oraz oryginalne autorstwo.

### Instalacja i warianty

Rozpakuj katalog `asylum-town` do folderu Mods VCMI. Wcześniejszą instalację przenieś lub zachowaj jako kopię poza folderem Mods — nie mieszaj plików dwóch wersji. Włącz New Town Terrains / Stardust Terrain oraz Asylum Legacies. Sam mod główny uruchamia Modern.

- **Klasyczny widok miasta:** historyczna oprawa z animowaną wodą, współczesna mechanika.
- **Legacy 1.08:** historyczne grafiki i wybrane mechaniki, w tym bagna, fosa 90 HP, Mental Shackles, Phantom Creator, Misfortune Pool oraz trwałe przywoływanie z limitem 50 HP na Shadowmare. Zachowane poprawione współczesne Stack Experience i redukcja Soul Crusadera 25%. Wzajemnie wyklucza się z klasycznym widokiem miasta.
- **Balans gry HotA:** automatyczne nadpisania specjalizacji bohaterów, aktywowane wraz z modułem `hota.gamebalance.heroes`. Łącznik Legacy/HotA aktywuje się automatycznie.

Wybierz wariant przed rozpoczęciem nowej rozgrywki. Nie przełączaj mechaniki w trwającym zapisie. Legacy dziedziczy obecnie łódź Modern i zależność od Stardust Terrain. Jest rekonstrukcją dostosowaną do VCMI 1.8, a nie dokładną kopią wszystkich dawnych błędów.

### Zmiany

- Migracja bonusów i zaklęć do 1.8, poprawki specjalizacji, budynków, masek siedlisk oraz ikony T7.
- Dancerzy uzyskują do 20% redukcji obrażeń fizycznych w SE; naprawiono filtr Poison. Wyłączono FEARFUL do czasu naprawy VCMI #8402.
- Soul Crusader: redukcja 25%; zmiany Death Stare, Gift Delivery, Rise Apparitions i Death Ripple. Zachowany historyczny podwójny atak zamiast współczesnej szansy podwójnych obrażeń.
- Misfortune Pool: obejście Lua błędu VCMI #5664.
- Automatyczny balans HotA, uniwersalna specjalizacja Advanced Forgetfulness Margarety.
- Bezstratna konwersja BMP do PNG, aktualizacja PL/EN bez usuwania innych języków, naprawa ścieżki historycznej ikony budynku.

### Zakres QA

Testy headless na VCMI `964577d2965ee50ed26e06db5bb209c670377d3d`. QA10A: 38 pełnych bitew przed końcowymi poprawkami schematów. QA10B: sześć konfiguracji zapisu/odczytu wraz z przejściem z dnia 1 do 2 i kontrolą zasobów. HotA i New Town Terrains testowano z wyodrębnionymi konfiguracjami. Pełne renderowanie klienta, kompletna instalacja HotA oraz dłuższa rozgrywka na mapie pozostają do odbioru ręcznego. Pozostałe komunikaty RMG opisano w dowodach QA. Jest to prywatny kandydat wydania RC2, nie oficjalna publikacja upstream.

## RC2 update / aktualizacja RC2

- In-game creature Wiki descriptions in EN/PL for all 16 creature IDs, including four historical overrides.
- Both HotA balance modules are automatic Compatibility modules.
- Opisy Wiki stworzeń PL/EN dla wszystkich 16 identyfikatorów, w tym cztery historyczne nadpisania.
- Oba submody balansu HotA są automatycznymi modułami Compatibility.

## Collection naming / Nazewnictwo kolekcji

The current launcher names are Asylum Legacy Collection, Asylum – Forgotten Dreams (former Legacy 1.08), and Asylum – Echoes of the Past (former Classic Townscreen). Modern Asylum remains the default. Historical notes above retain their original release terminology. See [English player guide](docs/Asylum_Player_Guide_EN.pdf) and [Polish player guide](docs/Asylum_Player_Guide_PL.pdf).

Aktualne nazwy to Asylum Legacy Collection, Azyl – Zapomniane sny oraz Azyl – Echa przeszłości. Modern pozostaje domyślną edycją. Powyższa historia wydania zachowuje pierwotne nazewnictwo.
