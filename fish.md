# 🐬 Bruk av fish-shell

<img src="images/fish.png" class="centerpict">

## 🧺 Variabler

Alle variabler i fish er egentlig strenger, inklusive tall, stier og boole'ske verdier.

Variabler settes ved

```bash
set VAR value
```

og brukes ved

```bash
echo $VAR
```

Variable oppdateres også ved `set`:

```bash
set A Alice
set B Bob

set A $B
```

Om man ønsker å tolke f.eks. `"14"` som tallet 14, bruker man `math`.

Eksempel:

```bash
set A 14
set B (math $A\*2)
echo $B
```

```default
28
```

Gangetegnet her må prefikses med `\` for å unngå globbing. Alternativt kan man skrive:

```bash
set B (math "$A*2")
```

I fish er variabler lister, som f.eks.

```bash
set FRUITS apple banana orange
```

```bash
echo $FRUITS
```

```default
apple banana orange
```

```bash
echo $FRUITS[1]
```

```default
apple
```

👉 fish er altså 1-indeksert

Negative indekser telles bakfra, slik at indeks `-1` representerer siste element. Følgelig representer begge disse

```bash
echo $FRUITS[2]
echo $FRUITS[-2]
```

samme element i eksempelet, nemlig:

```default
banana
```

Man kan foreta append til en liste (legge inn et element på slutten av listen) ved konstruksjonen:

```bash
set LISTE $LISTE <nye elementer>
```

Eksempel:

```bash
set FRUITS $FRUITS papaya mango
echo $FRUITS
```

```default
apple banana orange papaya mango
```
Man kan slette variabler ved:

```bash
set -e VAR
```

og slette element `n` i ei liste ved:

```bash
set -e LISTE[n]
```

Ønsker man å slette elementer f.o.m `n`'te element t.o.m. `m`'te element, kan man si:

```bash
set -e LISTE[n..m]
```

Denne indeksangivelsen benyttes også ved såkalt slicing, som velger ut del-listen mellom to indekser:

```bash
$LISTE[<fra>..<til>]
```

Eksempler:

```bash
echo $FRUITS[2..4]
```

```default
banana orange papaya
```

```bash
echo $FRUITS[3..-1]
```

```default
orange papaya mango
```

For å sette inn et element i posisjon `n`, kan man altså splitte listen der, så append'e nytt element samt resten av listen til startdelen:

```bash
set LISTE $LISTE[1..n-1] <nytt element> $LISTE[n..-1]
```

Eksempel: Vi har følgende liste:

```bash
echo $FRUITS
```

```default
apple banana orange papaya mango
```

La oss legge til `"sitron"` i 4. posisjon, mellom `"orange"` og `"papaya"`:

```bash
set FRUITS $FRUITS[1..3] sitron $FRUITS[4..-1]
echo $FRUITS
```

```default
apple banana orange sitron papaya mango
```

Slicing kan dermed også benyttes (eksempelvis) til å slette første og siste element:

```bash
set LISTE $LISTE[1..-2]   # fjern siste
set LISTE $LISTE[2..-1]   # fjern første
set LISTE $LISTE[2..-2]   # fjern første og siste
```

Variabler har også scope.

```bash
set -l LOCAL_VAR verdi-1
set -g GLOBAL_VAR verdi-2
set -x EXPORTED_VAR verdi-3
```

👉 Ved `-g` blir en variabel lokal i *nåværende scope*. Deklareres den i en funksjon, blir den lokal der. Deklareres den i shell'et, blir den lokal i shell'et (og kan på sett og vis oppfattes som global).

👉 Ved `-x` eksporteres variabelen til child processes, og blir tilgjengelig for programmer man starter i shell'et (men ikke tilgjengelig for senere sesjoner/shells/terminaler).

Merk også følgende forskjell:

```bash
set FOO bar baz     # liste
set FOO "bar baz"   # én verdi
```

Kommando-substitusjon gjøres ved:

```bash
set files (ls)
```

👉 Altså bare parenteser, ikke `$()`

Man kan sjekke om en variabel finnes ved konstruksjonen:

```bash
set -q NAME; and echo "exists"
```

Opsjonen `-q` står for quiet og gir ingen synlig output. Men den returnerer exit status iht:

| Tilstand    | Exit status |
|:----------- |:----------- |
| finnes      | 0 (true)    |
| finnes ikke | 1 (false)   |

Videre betyr   `; and`: “kjør neste kommando kun hvis forrige lykkes”

👉 Fish bruker `and`,  `or` og `not` i stedet for `&&`, `||` og `!`.

## 🤔 If-setningen

Grunnsyntaksen er

```bash
if CONDITION
    command
end
```

👉 Altså ingen `then`, ingen parenteser og ingen `$(( ))`

Her ser vi eksempler, også med `else` og `else-if`:

```bash
set NAME Jan
if test "$NAME" = "Jan"
    echo "Hei Jan!"
end
```

```bash
if test "$NAME" = "Jan"
    echo "Hei Jan!"
else
    echo "Du er ikke Jan"
end
```

```bash
if test "$NAME" = "Jan"
    echo "Jan"
else if test "$NAME" = "Per"
    echo "Per"
else
    echo "Ukjent"
end
```

I fish er condition bare en kommando som returnerer exit status. Ut fra det vi sa over, kan man si:

```bash
if set -q NAME
    echo "Variabel finnes"
end
```

Fish bruker videre `test` eller `[ ... ]` for sammenlikning:

```bash
if test 5 -gt 3
    echo "ja"
end
```

eller

```bash
if [ 5 -gt 3 ]
    echo "ja"
end
```

Merk også:

```bash
if test "$a" = "b"
```

👉 Altså bruk `=` ved sammenlikning (ikke `==`)

**Mental modell:**

```bash
if <kommando som returnerer 0/1>
```
Ikke:

```bash
if (uttrykk)
```

Man har også en enlinjes-variant:

```bash
test "$NAME" = "Jan"; and echo "Hei"
```

## 🔁 For-løkker

Grunnsyntaksen er:

```bash
for var in liste
    kommando
end
```

👉 ingen parenteser, ingen `do`

Her har vi et enkelt eksempel:

```bash
for i in 1 2 3
    echo $i
end
```

```bash
set FRUITS apple banana orange

for f in $FRUITS
    echo $f
end
```

Man kan foreta gjennomløp på filer:

```bash
for f in *.adoc
    echo $f
end
```

eller gjennomløp basert på kommando-substitusjon:

```bash
for f in (ls *.adoc)
    echo $f
end
```

Man kan også gjennomløpe sekvenser (range):

```bash
for i in (seq 1 5)
    echo $i
end
```

Man har også mulighet til å benytte `break` og `continue`.

## 🧮 Math-konstruksjonen

Fish har ikke konstruksjoner som `i++`. Istedet benytter man

```bash
math EXPRESSION
```

som f.eks.

```bash
set i 5
math $i + 1
```

For å oppdatere en variabel gjør man:

```bash
set i 1
set i (math $i + 1)
```

👉 Viktig: bruk parenteser

For flere operasjoner, brukes quotes:
```bash
math "2 * (3 + 4)"
```

Floats er deafult:

```bash
math 5 / 2
```

```default
2.5
```

Vanlige funksjoner er:

```bash
math "floor(5 / 2)"
math "sqrt(9)"
math "sin(0)"
math "log(10)"
```

## 🛠️ Bruker-funksjoner

Fish-funksjoner kan ikke returnere verdier slik som funksjoner i f.eks. Python eller C. De har bare to utganger:

1. stdout (det de skriver ut)
2. exit status (success/fail)

Her ser vi eksempel på syntaks og output til stdout:

```bash
function get_name
    echo "Jan"
end
```

```bash
set NAME (get_name)
echo $NAME
```

Her ser vi bruk av exit status:

```bash
function ok_test
    return 0
end
```

```bash
ok_test; and echo "OK"
```

```default
OK
```

Fish bruker `$argv` som argument-input. Dette er da en liste `$argv[1]`, `$argv[2]` ...


```bash
function greet
    echo "Hei $argv[1]"
end
```

```bash
greet Jan Roger Sandbakken
```

```default
Hei Jan
```

## 🧩 Innebygde funksjoner

Fish har mange innebygde funksjoner. `set`, `if`, `for` og `math` er eksempler, men det er flere. Det følgende lister alle såkalte **builtin functions**:

```bash
builtin -n
```

I tillegg til builtin functions, defineres gjerne flere funksjoner ifm. installasjonen. Eksempler på slike er `dirs` og `dirh`  som hhv. returnerer katalog-stack'en (iht. `popd` og `pushd`, som også er slike definerte funksjoner) og katalog-historikken (som man kan bla i med `Alt + ←` og `Alt + →`). Man kan liste alle disse (inkludert alle egen-definerte) ved:

```bash
functions -n
```

La oss starte med å se på noen builtin functions.

En av disse er `count`, som teller antall elementer i en liste. Følgelig vil

```bash
builtin -n | count
```

```default
64
```
og

```bash
functions -n | count 
```

```default
107
```

hhv. vise antall innebygde og antall definerte funksjoner.

Man kan videre teste på forekomst i liste ved `contains`:

```bash
contains apple $ITEMS; and echo "yes"
```

Her har vi et annet eksempel, som tester eksistens av en bestemt fil innenfor en fil-familie:

```bash
set FILES *.md

if contains fish.md $FILES
    echo "finnes"
end
```

Man kan lese fra skjerm ved `read`. Resultatet blir en streng.

```bash
read NAME
```

```default
read> Jan R Sandbakken
```

Ønsker man å gi en forklarende tekst, gjøres det ved opsjonen `-P`:

```bash
read -P "Gi ditt navn: " NAME
```

```default
Gi ditt navn: Jan R Sandbakken
```

👉 Ønsker man å lese en hel linje, kan det i noen sære tilfeller være tryggere å benytte `read -l`

### 🧵 Built inn function: string

En særlig nyttig built in function er `string`. Den brukes til:

- splitting
- matching (regex / glob)
- trimming
- replace
- upper/lower case
- lengde
- substrings
  
mm. Grunnsyntaksen er:

```bash
string SUBCOMMAND ...
```

Den følgende splitter en streng utfra oppgitt skilletegn, her punktum:

```bash
string split "." "Jan.Roger.Sandbakken"
```

```default
Jan
Roger
Sandbakken
```

Motsatt kan man slå sammen strenger:

```bash
 string join ":" "Jan" "Roger" "Sandbakken"
```

```default
Jan:Roger:Sandbakken
```

👉 Merk at skilletegn må oppgis, evt. bare `""`. Hvis ikke ville `"Jan"` her ha blitt tolket som skilletegn

Man kan erstatte strenger:

```bash
string replace "cat" "dog" "cat food"
```

```default
dog food
```

Denne erstatter bare første forekomst, hvilket vi kan se ved

```bash
string replace "a" "X" "banana"
```

```default
bXnana
```
Ønsker man å erstatte alle, benyttes opsjonen `-a`: 

```bash
string replace -a "a" "X" "banana"
```

```default
bXnXnX  
```

Det er også nyttig å undersøke match ift. glob-mønstre:

```bash
string match "*.txt" fil.txt name-txt word.doc tmp.txt
```

```default
fil.txt
tmp.txt
```

Tilsvarende kan man søke match ut fra **regex**:

```bash
string match -r "a.*e" "apples" "happiest"
```

```default
apple
appie
```

Man kan videre finne strenglengder:

```bash
string length "hello"
```

Man kan gjøre om til små eller store bokstaver:

```bash
string upper hello
string lower HELLO
```

Man kan konkatenere strenger ved:

```bash
set streng1 "$streng1$streng2"
```

Man kan trimme strenger for unødvendige blanke tegn:

```bash
string trim "   hello   "
```

Man kan dessuten aksessere sub-strenger ved:

```bash
string sub -s 2 -l 3 "abcdef"
```

der

- start = 2
- length = 3

slik at output her ville vært:

```default
bcd
```

Droppes lengde-angivelsen, tar man fra angitt startindeks og ut strengen. Med negativ indeks teller man indeks fra slutten, men lengden regnes likevel derfra som i det positive tilfellet.

## ⏳ While-løkke

Grunnsyntaksen er

```bash
while CONDITION
    kommando
end
```

Enkelt eksempel:

```bash
set i 1

while test $i -le 5
    echo $i
    set i (math $i + 1)
end
```

```default
1
2
3
4
5
```

Man kan loop'e så lenge noe finnes, f.eks:

```bash
while set -q ITEMS[1]
    echo $ITEMS[1]
    set -e ITEMS[1]
end
```

```default
apple
banana
orange
```

Her poppes altså elementer hele tiden fra starten av en liste, til listen er tom.

Her leses flere linjer fra stdin:

```bash
while read -l LINJE
    echo "Linje: $LINJE"
end
```

Innlesingen avsluttes med `Ctrl+D`.

Man kunne alternativt lest inn linjer fra en fil `file.txt` ved:

```bash
while read -l LINJE
    echo "Linje: $LINJE"
end < file.txt
```

I dette tilfellet blir ikke input tatt vare på (`LINJE` er lokal til `while` og overskrives dessuten i hvert gjennomløp).

For å ta vare på inputen, kan man bare append'e hvert svar til en liste:

```bash
while read -l LINJE
    set SVAR $SVAR $LINJE
end;
echo $SVAR
```

## 🚦 Switch

Fish har en `switch`-funksjon. Den bruker glob patterns (`*`, `?`) og stopper etter første match (ingen break er nødvendig). `case '*'` fungerer som default.

```bash
read FIL

switch $FIL
    case "*.txt"
        echo "Tekstfil"
    case "*.md"
        echo "Markdown"
    case '*.adoc'
        echo "Asciidoc"
    case '*'
        echo "Annet"
end
```

## 📚 Andre hefter i serien

For andre hefter i serien:

📘 [Min startside på GitHub](https://mailjaro.github.io/)
