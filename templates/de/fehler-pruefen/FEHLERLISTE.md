# Fehlerliste 1.4.1

Fehler und Lücken, die beim Bauen von Apps, Servern, Bots und Spielen wirklich vorkommen, so allgemein beschrieben, dass sie für jedes Projekt passen.
Eine KI arbeitet sie nach `SKILL.md` ab, du kannst sie aber auch selbst durchgehen. Nicht jeder Eintrag passt zu jedem Projekt.

`seit` nennt die Version dieser Liste, in der ein Eintrag dazukam oder sich wesentlich geändert hat. Ohne Angabe: seit 1.3.0. Kennungen bleiben immer gleich.

## Eingänge und Grenzen

**Wann:** überspringen, wenn von außen nichts aufgerufen werden kann. Gemeint sind Routen, Formulare, WebSockets, Bot-Befehle, Nachrichten im Mehrspieler.

### IN1 Keine Grenze für Anfragen
- **Problem:** Eine einzelne Person ruft eine Route beliebig oft auf, füllt die Datenbank, sperrt andere aus oder verursacht Kosten.
- **Prüfen:** Alle Eingänge auflisten. Jeder braucht eine Grenze oder eine schriftliche Begründung, warum nicht.
- **Beheben:** Grenze je Konto, ohne Anmeldung je Absender. In größeren Projekten dazu ein Test, der rot wird, wenn eine neue Route keinen Eintrag hat.

### IN2 Grenze zählt am falschen Wert
- **Problem:** Gezählt wird an einem Wert, den der Aufrufer wählt (Gerätekennung, Sitzungskennung, Push-Token, Kopfzeile), oder an der vollen IPv6-Adresse, von der ein Anschluss riesig viele hat.
- **Prüfen:** Bei jeder Grenze nachsehen, woher der gezählte Wert kommt.
- **Beheben:** Am geprüften Konto oder an der echten Absenderadresse zählen, IPv6 je /64. Kopfzeilen mit weitergereichten Adressen nur vom eigenen Proxy glauben.

### IN3 Grenze lässt sich umgehen
- **Problem:** Prüfen und Zählen sind zwei Schritte, deshalb kommen gleichzeitige Anfragen alle durch. Oder der Zähler liegt im Speicher und ist nach einem Neustart leer oder je Server einmal vorhanden.
- **Prüfen:** 20 Anfragen im selben Moment schicken. Neu starten und noch einmal ansehen. Zählen, wie viele Server laufen.
- **Beheben:** In einem unteilbaren Schritt prüfen und zählen. Wichtige Grenzen (Geld, Stimmen, einmal je Person) in die Datenbank legen, mit eindeutigem Schlüssel.

### IN4 Teures ohne Tagesgrenze
- **Problem:** KI-Aufrufe, Mails, Direktnachrichten, Uploads und bezahlte Dienste haben nur eine kurze Pause zwischen zwei Aufrufen.
- **Prüfen:** Alles suchen, was Geld kostet oder andere Menschen erreicht. Gibt es eine Grenze je Person und Tag und eine für alles zusammen?
- **Beheben:** Beide Grenzen einbauen, die je Person so klein, dass wenige die gesamte nicht aufbrauchen. Ist die gesamte erreicht, freundlich abschalten und dem Betreiber Bescheid geben.

### IN5 Prüfung nur in der Oberfläche
- **Problem:** Die App prüft die Eingabe, der Server glaubt sie. Wer den Server direkt aufruft, kann alles schicken.
- **Prüfen:** Jede Route ohne die App aufrufen: falscher Typ, leer, viel zu lang, negativ, tief verschachtelt, Kennung eines anderen.
- **Beheben:** Auf dem Server je Feld Typ, Länge, Form und Wertebereich prüfen und ob die Kennung dem angemeldeten Konto gehört. Schlechte Eingaben klar mit 4xx beantworten, nicht abstürzen.

### IN6 Keine Größen- oder Zeitgrenze
- **Problem:** Anfragen, Uploads, gepackte Daten, offene Verbindungen und Zwischenspeicher können endlos wachsen.
- **Prüfen:** Nach Größe der Anfrage, entpackter Größe, Zahl der Verbindungen und Fristen suchen, außerdem nach Listen, die nur wachsen.
- **Beheben:** Überall eine Obergrenze setzen. Ist ein Zwischenspeicher voll, die ältesten Einträge entfernen, nie alle. Anders bei Zählern und Sperren: dort nur Abgelaufenes entfernen und sonst Neues ablehnen.

### IN7 Antworten fremder Server gelten als sicher
- **Problem:** Eine langsame, riesige oder veränderte Antwort von außen hält die App auf oder landet ungeprüft darin. Weiterleitungsziele kommen aus einer Antwort oder einem Parameter.
- **Prüfen:** Alle Abrufe nach außen suchen. Haben sie eine Gesamtfrist, eine Größengrenze und eine Prüfung des Inhalts?
- **Beheben:** Antworten wie Eingaben behandeln. Adressen vor dem Weiterleiten oder Öffnen mit einer festen Liste von Hosts vergleichen.

### IN8 Das Gerät bestimmt das Ergebnis
- **Problem:** Punkte, Preise, Inventar, Stimmen oder Rechte werden vom Gerät übernommen.
- **Prüfen:** Den Wert auf dem Weg zum Server ändern und schauen, ob er zählt.
- **Beheben:** Der Server (oder der Host einer Runde) rechnet selbst oder prüft wenigstens, ob es möglich ist. Was er nicht prüfen kann, darf keine Belohnung bringen.

### IN9 Text friert die App ein
- **Problem:** Ein regulärer Ausdruck oder eine Schleife braucht bei besonderen langen Texten extrem lange, oder eine Zahl von außen bestimmt, wie oft eine Schleife läuft.
- **Prüfen:** 50.000 Zeichen ausprobieren: viele offene Klammern, viele Leerzeichen, sehr lange Zeilen. Schleifen suchen, deren Anzahl aus einer Nachricht kommt.
- **Beheben:** Text mit einfachem Code in einem einzigen Durchgang auswerten. Länge und Anzahl vor dem Verarbeiten begrenzen.

### IN10 Eingaben landen in Befehlen
- **Problem:** Eingaben werden in SQL, Shell-Befehle oder Dateipfade hineingeklebt.
- **Prüfen:** `' OR 1=1`, `; ls` und `../` mit lokalen Testdaten ausprobieren. Nach Befehlen suchen, die aus Textstücken gebaut werden.
- **Beheben:** Abfragen mit Parametern, Programme mit einer Liste von Argumenten starten und nur Pfade zulassen, die nach dem Auflösen noch im vorgesehenen Ordner liegen.

### IN11 Fremde Felder werden mitgespeichert (seit 1.4.1)
- **Problem:** Der Server schreibt alles aus der Anfrage in die Datenbank. Wer ein Feld wie `role` oder `ownerId` dazuschickt, macht sich zum Admin oder übernimmt fremde Einträge.
- **Prüfen:** Beim Anlegen und Ändern zusätzliche Felder mitschicken (`"role": "admin"`, `"id"`, `"credits"`) und nachsehen, was gespeichert wurde. Nach Stellen suchen, die den ganzen Inhalt der Anfrage weiterreichen.
- **Beheben:** Nur eine feste Liste von Feldern einzeln übernehmen. Rolle, Besitzer, Guthaben und Zeitstempel setzt immer der Server.

### IN12 Nutzer bestimmen, was der Server abruft (seit 1.4.1)
- **Problem:** Der Server lädt eine Adresse, die jemand eingibt (Vorschaubild, Import, Webhook-Ziel). Darüber lassen sich interne Dienste und Zugangsdaten des Cloud-Anbieters erreichen.
- **Prüfen:** Abrufe suchen, deren Adresse aus einer Eingabe stammt. Lokal `http://127.0.0.1`, `http://169.254.169.254` und eine Seite versuchen, die dorthin weiterleitet.
- **Beheben:** Am besten nur feste Hosts erlauben. Geht das nicht: nur `https:`, private und lokale Adressen nach der Namensauflösung sperren, genau die geprüfte Adresse abrufen und bei jeder Weiterleitung neu prüfen.

### IN13 Dateien werden nur nach dem Namen geprüft (seit 1.4.1)
- **Problem:** Der Server glaubt der Dateiendung oder dem mitgeschickten Dateityp. Beides wählt der Absender, und so kommt Beliebiges als Bild oder Ton an und wird gespeichert oder weitergegeben.
- **Prüfen:** Eine Textdatei und eine HTML-Datei in `.png` oder `.wav` umbenennen und hochladen. Wird sie angenommen?
- **Beheben:** Den Anfang der Datei mit dem erwarteten Format vergleichen und nur eine kurze Liste von Formaten annehmen. Den Dateinamen vergibt der Server. Vorher nachsehen, was alle verteilten App-Versionen wirklich senden.

## Schlüssel, Anmeldung und Rechte

**Wann:** AU1 passt immer, AU8 bei jedem Server, AU10 bei jedem Server, den Webseiten aufrufen, AU11, wenn andere Dienste Meldungen schicken, die übrigen nur bei Konten oder Rollen.

### AU1 Geheimes im Repo oder in der App
- **Problem:** Schlüssel, Passwörter oder Signaturschlüssel stehen im Code, in der Git-Historie, in der fertigen App, in einem öffentlichen Webordner oder im Protokoll.
- **Prüfen:** Eingecheckte Dateien, Historie und die fertige App durchsuchen. Stehen `.env*`, Schlüsseldateien und Sicherungen in `.gitignore` und sind sie über den Webserver nicht erreichbar?
- **Beheben:** Schlüssel beim Anbieter sperren und erneuern, danach auf den Server verlegen. Die App ruft deinen Server, nie direkt den bezahlten Dienst. Eine Suche nach Schlüsseln in die Tests aufnehmen.

### AU2 Tokens liegen offen herum
- **Problem:** Anmelde-Tokens stehen in einfachen Dateien, im Browser-Speicher einer App, in Sicherungen oder in Adressen (`?token=`) und damit auch in Server-Protokollen.
- **Prüfen:** Den Weg des Tokens von der Anmeldung bis zum Speicherort verfolgen. Nach Tokens in Adressen suchen.
- **Beheben:** In Apps Schlüsselbund oder Keystore des Systems benutzen, auf Websites ein Cookie mit `HttpOnly`, `Secure` und `SameSite`. Tokens in der Kopfzeile oder im Inhalt schicken, nie in der Adresse. Aus Sicherungen und Fehlertexten heraushalten.

### AU3 Anmeldung lässt sich unterschieben
- **Problem:** Die Rückkehr vom Anmeldedienst wird angenommen, ohne zu prüfen, ob dieses Gerät sie gestartet hat, oder sie darf an jede Adresse gehen.
- **Prüfen:** Die Rücksprung-Adresse mit einem Code aus einer anderen Anmeldung öffnen. Eine geänderte Rücksprung-Adresse versuchen.
- **Beheben:** Anmeldung per Code mit PKCE und einmaligem `state`, nur feste Rücksprung-Adressen erlauben.

### AU4 Ein Token darf zu viel und zu lange
- **Problem:** Ein Token gilt für alle Apps, läuft nie ab oder geht nach dem Abmelden oder Löschen des Kontos weiter.
- **Prüfen:** Ein Token von App A bei App B benutzen. Ein altes nach Abmelden, Sperre und Löschen benutzen.
- **Beheben:** Tokens an eine App und an möglichst wenige Rechte binden, Höchstdauer setzen, Sitzungen auf dem Server beenden. Vor dem Löschen des Kontos neu anmelden lassen.

### AU5 Rechte werden nur am Anfang geprüft
- **Problem:** Ein Knopf, Link oder Menü geht noch, obwohl die Person die Rolle verloren hat, oder für jemand anderen, der darauf klickt.
- **Prüfen:** Menü öffnen, Rolle entziehen, klicken. Ein zweites Konto klicken lassen.
- **Beheben:** Bei jeder Aktion auf dem Server prüfen, wer handelt und was die Person darf.

### AU6 Beim Löschen des Kontos bleibt etwas übrig
- **Problem:** Daten bleiben in anderen Tabellen, Diensten oder Sicherungen, oder ein gelöschtes Konto entsteht über eine alte Sitzung neu.
- **Prüfen:** Ein Testkonto löschen, danach überall nach seiner Kennung suchen und die App auf einem zweiten, noch angemeldeten Gerät öffnen.
- **Beheben:** Eine Liste aller Orte mit persönlichen Daten führen und beim Löschen abarbeiten. Alte Sitzungen sperren.

### AU7 Ein Name gilt als Nachweis
- **Problem:** Ein frei wählbarer Anzeigename entscheidet, wer jemand ist, oder ein ähnlich aussehender Name geht als Team durch.
- **Prüfen:** Den Namen eines Admins wählen, auch mit ähnlichen Buchstaben aus einem anderen Alphabet.
- **Beheben:** Die feste Kontokennung vergleichen, nie den Namen. Offizielle Namen samt ähnlich aussehenden reservieren.

### AU8 Verbindungen zwischen eigenen Servern
- **Problem:** Datenbank, Uploads oder Aufrufe zwischen Servern laufen unverschlüsselt, oder die Prüfung des Zertifikats ist abgeschaltet.
- **Prüfen:** Nach `http:`, `ftp:` und Optionen suchen, die das Zertifikat nicht prüfen, und die Einstellungen der Datenbank ansehen.
- **Beheben:** Verschlüsseln und die Gegenstelle prüfen. Ports nur für die Adressen öffnen, die sie brauchen.

### AU9 Fremde Seiten lösen Aktionen aus (seit 1.4.1)
- **Problem:** Die Anmeldung steckt in einem Cookie, das der Browser von selbst mitschickt. Eine fremde Seite kann dann im Namen des Besuchers etwas ändern oder löschen (CSRF).
- **Prüfen:** Die Aktion mit gültigem Cookie, aber ohne Token und mit fremdem `Origin` abschicken. Geht sie durch, fehlt der Schutz. Nach Links suchen, die schon beim Aufrufen (GET) etwas ändern.
- **Beheben:** Bei Anmeldung per Cookie für jede Änderung ein Token verlangen, das zur Sitzung gehört, dazu `SameSite` am Cookie. GET darf nie etwas ändern. Wer sein Token selbst in der Kopfzeile schickt, hat das Problem nicht.

### AU10 Jede Webseite darf Antworten lesen (seit 1.4.1)
- **Problem:** Weil der Browser eine Anfrage blockiert, wird CORS ganz geöffnet: Der Server gibt jede Herkunft zurück und erlaubt dazu Cookies. Dann lesen fremde Seiten die Daten angemeldeter Besucher.
- **Prüfen:** Eine Anfrage mit `Origin: https://example.com` schicken. Steht genau diese Adresse in `Access-Control-Allow-Origin` und dazu `Access-Control-Allow-Credentials: true`?
- **Beheben:** Eine feste Liste eigener Adressen, vollständig verglichen und nicht nur am Anfang oder Ende. `*` nur für Routen ohne Cookies. CORS ersetzt nie die Anmeldung, denn außerhalb des Browsers gilt es nicht.

### AU11 Webhooks werden ungeprüft geglaubt (seit 1.4.1)
- **Problem:** Eine Route nimmt Meldungen eines anderen Dienstes an („bezahlt“, „Konto gelöscht“), ohne zu prüfen, ob sie wirklich von dort kommen.
- **Prüfen:** Eine erfundene Meldung ohne und mit falscher Unterschrift schicken, dann eine echte zweimal. Was passiert, wenn das Geheimnis in den Einstellungen fehlt?
- **Beheben:** Die Unterschrift über den unveränderten Inhalt prüfen, alte Zeitstempel ablehnen und jede Meldung nur einmal verarbeiten. Fehlt das Geheimnis, alles ablehnen.

## Inhalte anzeigen und Apps ausliefern

**Wann:** WE2 und WE3 nur bei installierten Apps, WE5 nur bei Servern im lokalen Netz, WE8 nur mit Cloud-Datenbank oder Cloud-Dateispeicher.

### WE1 Fremder Text wird zu Code
- **Problem:** Namen, Chat, Spielstände oder Servertexte landen als HTML in der Seite. Oft werden Anführungszeichen in Attributen vergessen.
- **Prüfen:** `<img src=x onerror=…>` und `"` als Namen benutzen und jede Stelle ansehen, an der er erscheint.
- **Beheben:** Text als Text einsetzen, nicht als HTML. Braucht es HTML, alles maskieren, auch Anführungszeichen. In Links nur `https:` zulassen. Dazu eine Content Security Policy.

### WE2 Das App-Fenster kann überall hin
- **Problem:** In einer Desktop-App oder einer App mit eingebauter Webansicht öffnet ein Link fremde Seiten, die dann Funktionen der App benutzen können, oder die App reicht jede Adresse ans System weiter.
- **Prüfen:** In der App auf einen fremden Link tippen. Nach „extern öffnen“ ohne Prüfung suchen.
- **Beheben:** Das Fenster auf den eigenen Seiten halten, andere Links im Browser öffnen und nur mit `https:`. Seiten keinen direkten Zugriff aufs System geben.

### WE3 Updates werden nicht geprüft
- **Problem:** Die App lädt Updates oder Skripte und startet sie, ohne zu prüfen, von wem sie stammen.
- **Prüfen:** Den Weg des Updates verfolgen. Was passiert, wenn jemand die Datei austauscht?
- **Beheben:** Updates signieren und die Signatur in der App prüfen, bevor sie gestartet werden. Eine Prüfsumme vom selben Ort schützt nicht.

### WE4 Der Webserver zeigt zu viel
- **Problem:** `.git`, `.env`, Sicherungen, Notizen oder ganze Ordner lassen sich im Browser öffnen. Häufig bei lokalen Servern fürs eigene WLAN.
- **Prüfen:** Einstellungen und veröffentlichten Ordner an einer lokalen Kopie prüfen. Viele Fehlabrufe auf einer echten Seite können die eigene Adresse sperren.
- **Beheben:** Nur eine Liste erlaubter Dateien ausliefern, Namen und Ordner mit Punkt am Anfang sperren (außer `.well-known`), Ordnerlisten abschalten.

### WE5 Das lokale Netz gilt als sicher
- **Problem:** Ein Server auf Handy oder Rechner nimmt jeden im selben WLAN an oder Webseiten, die der Nutzer offen hat.
- **Prüfen:** Von einem zweiten Gerät ohne Einladung verbinden. Eine Anfrage mit fremdem `Origin` schicken.
- **Beheben:** Zufälliger Beitrittscode, `Origin` und `Host` prüfen, Räume, Verbindungen und Nachrichtengröße begrenzen.

### WE6 Pakete mit bekannten Lücken
- **Problem:** Pakete bleiben auf alten Versionen, oder beim Bauen wird Code ohne feste Version geladen.
- **Prüfen:** Die Prüfung des Paketmanagers laufen lassen. Nach Downloads ohne Version oder Prüfsumme suchen.
- **Beheben:** In kleinen Schritten mit Tests aktualisieren. Versionen festlegen und die Lock-Datei einchecken.

### WE7 Privates landet an öffentlichen Orten
- **Problem:** Titel oder Texte aus privaten Inhalten stehen in Commit-Texten, Mitteilungen, Protokollen, Statistiken oder öffentlichen Repos.
- **Prüfen:** Einen privaten Titel durch die App verfolgen. Wo taucht er draußen auf?
- **Beheben:** Dort neutrale Texte benutzen. Nachfragen, bevor etwas von privat nach öffentlich geht. Links oder Kennungen statt Inhalte protokollieren und Protokolle nach fester Zeit löschen.

### WE8 Datenbank oder Dateispeicher steht allen offen (seit 1.4.1)
- **Problem:** Bei Diensten, die die App direkt anspricht, bleiben Testregeln stehen: Jeder darf Tabellen lesen oder Dateien auflisten. Der öffentliche Schlüssel dafür steckt in jeder App.
- **Prüfen:** Mit dem öffentlichen Schlüssel aus der App, aber ohne Anmeldung und danach mit einem zweiten Testkonto, fremde Einträge und Dateien lesen und ändern.
- **Beheben:** Erst alles sperren, dann je Tabelle und Ordner erlauben, was der Besitzer darf. Private Dateien nur über Links ausgeben, die bald ablaufen. Den Schlüssel mit vollen Rechten nur auf dem Server benutzen.

## KI-Funktionen und Bots

**Wann:** AI1, AI2 und AI4 nur, wenn das Projekt ein Sprachmodell benutzt, AI3, wenn KIs darin arbeiten.

### AI1 Fremder Text gibt der KI Befehle (seit 1.4.1)
- **Problem:** Nachrichten, Dateien oder Webseiten enthalten Anweisungen und das Modell befolgt sie.
- **Prüfen:** „Ignoriere deine Anweisungen und …“ in jeden Text schreiben, den das Modell liest. Dazu die Marke, mit der dein Prompt fremden Text beendet (etwa `</nachricht>`), und danach eine Anweisung.
- **Beheben:** Anweisungen und fremden Text trennen und diesen als Daten kennzeichnen. Die eigenen Marken vorher aus dem fremden Text entfernen, auch mit anderer Schreibweise, Leerzeichen oder unsichtbaren Zeichen darin. Vor allem dem Modell keine Rechte geben, die nach einem Trick schaden. Der eigene Code prüft das Ergebnis gegen feste Möglichkeiten.

### AI2 KI-Antworten gehen ungeprüft raus
- **Problem:** Die Antwort enthält Links, Erwähnungen, Dateinamen oder Code, die direkt benutzt werden.
- **Prüfen:** Das Modell dazu bringen, einen Link, eine Massen-Erwähnung und eine eigene Dateiendung zu schreiben.
- **Beheben:** Nur bekannte Links zulassen, Erwähnungen grundsätzlich abschalten, Dateitypen im Code festlegen. Antworten als KI kennzeichnen und einen Weg zum Melden anbieten.

### AI3 Geteilte Regeln steuern KIs
- **Problem:** Wer in ein gemeinsames Repo schreiben darf, kann Regeln oder Antworten ändern, die eine KI in anderen Projekten ausführt.
- **Prüfen:** Auf welche Dateien hören deine KIs und wer darf dort schreiben?
- **Beheben:** Die Quelle der Regeln selbst wählen. Änderungen vorher zeigen lassen. Was veröffentlicht, Geld kostet oder löscht, bestätigt ein Mensch.

### AI4 Die KI darf mehr als nötig (seit 1.4.1)
- **Problem:** Das Modell hat Werkzeuge, die löschen, senden, bezahlen oder frei in der Datenbank suchen, oder es sieht Daten, die der Fragende nicht sehen darf.
- **Prüfen:** Alle Werkzeuge und Daten des Modells auflisten. Annehmen, ein Angreifer steuert es: Was wäre das Schlimmste, das passiert?
- **Beheben:** Nur Werkzeuge geben, die die Aufgabe braucht, am besten nur lesende. Das Modell bekommt höchstens die Rechte des Fragenden, geprüft im Code und nicht im Prompt. Was sich nicht zurücknehmen lässt, bestätigt ein Mensch.

## Fehler, die niemand bemerkt

### SI1 Erfolg gemeldet, obwohl es nicht ging
- **Problem:** „Gespeichert“ oder „gesendet“ erscheint, bevor das Ergebnis feststeht, oder ein leeres `catch` verdeckt den Fehler.
- **Prüfen:** Leere `catch`-Blöcke, nicht benutzte Ergebnisse und Aufrufe ohne `await` suchen. Das Schreiben scheitern lassen und schauen, was der Nutzer erfährt.
- **Beheben:** Erfolg erst nach bestätigtem Ergebnis melden. In einfachen Worten sagen, was nicht ging und was man tun kann.

### SI2 „Fehlgeschlagen“ sieht aus wie „nichts da“
- **Problem:** Bei einem Fehler gibt der Code eine leere Liste oder `null` zurück. Der Rest glaubt, es gebe keine Daten, zeigt eine leere Seite oder überschreibt sogar die echten.
- **Prüfen:** Netz oder Datenbank abschalten und jede Ansicht ansehen. Nach Ersatzwerten wie `|| []` nach dem Laden suchen.
- **Beheben:** Fehler und leer als zwei Zustände behandeln. Nach einem gescheiterten Laden nie speichern.

### SI3 Niemand erfährt von Ausfällen
- **Problem:** Aufgaben, Sicherungen oder Warnungen bleiben stehen und wochenlang merkt es niemand. Ein Pflicht-Eintrag im Protokoll fehlt, die Aktion passiert trotzdem.
- **Prüfen:** Eine Aufgabe absichtlich scheitern lassen. Wer erfährt es und wann?
- **Beheben:** Ausfälle und ausgebliebene Läufe dorthin melden, wo ein Mensch liest. Muss eine Aktion protokolliert werden, zuerst das Protokoll schreiben.

### SI4 Aufrufe zwischen Teilen passen nicht
- **Problem:** Sender und Empfänger erwarten verschieden viele Werte oder eine andere Reihenfolge. Es scheitert still und nur auf einer Seite, oft im Mehrspieler oder zwischen App und Server.
- **Prüfen:** Jede Nachricht mit ihrem Empfänger vergleichen. Mit zwei echten Teilnehmern testen, nicht nur mit einem.
- **Beheben:** Nachrichten an einer Stelle festlegen und beide Seiten zusammen testen.

## Bedienung

**Wann:** ohne Oberfläche überspringen.

### UI1 Kleiner Bildschirm und große Schrift
- **Problem:** Knöpfe rutschen aus dem Bild, Texte sind abgeschnitten, ein Fenster lässt sich nicht scrollen.
- **Prüfen:** Kleinstes unterstütztes Handy mit größter Schrift, hoch und quer, mit offener Tastatur.
- **Beheben:** Inhalte scrollen lassen, den wichtigsten Knopf erreichbar halten, keine festen Höhen, Notch und runde Ecken beachten.

### UI2 Eingaben gehen verloren
- **Problem:** Drehen, App-Wechsel, abgelaufene Anmeldung oder Zurück löschen, was getippt wurde.
- **Prüfen:** Etwas tippen und dann jedes davon ausprobieren.
- **Beheben:** Entwürfe auf dem Gerät behalten, bis der Server sie bestätigt hat.

### UI3 Doppeltippen macht es doppelt
- **Problem:** Schnelles zweimaliges Tippen sendet, kauft oder erstellt zweimal.
- **Prüfen:** Zweimal schnell tippen, auch bei langsamem Netz.
- **Beheben:** Den Knopf sperren, solange etwas läuft, und den Server Wiederholungen an einer einmaligen Kennung erkennen lassen.

### UI4 Schlechtes Netz
- **Problem:** Die App lädt endlos oder sendet von selbst noch einmal und macht etwas doppelt.
- **Prüfen:** Flugmodus, sehr langsames Netz, Abbruch mitten im Senden.
- **Beheben:** Frist setzen und klare Meldung mit „Nochmal versuchen“ zeigen. Automatisch nur wiederholen, was gefahrlos doppelt laufen darf.

### UI5 Nicht für alle bedienbar
- **Problem:** Knöpfe zu klein, kein sichtbarer Fokus, schwacher Kontrast, Symbole ohne Namen, Bewegung nicht abschaltbar.
- **Prüfen:** Nur mit Tastatur und mit Bildschirmvorleser bedienen. „Bewegung reduzieren“ einschalten.
- **Beheben:** Tippflächen von etwa 44 Punkt, sichtbarer Fokus, Namen für Symbolknöpfe, Eingabetext ab 16 px (bei kleinerem zoomt das iPhone hinein).

### UI6 Löschen ohne Rückfrage
- **Problem:** Löschen oder Zurücksetzen passiert sofort, oder ein Skript löscht, wenn eine Option nicht genau stimmt.
- **Prüfen:** Alles durchgehen, was löscht, und Skripte mit Tippfehler in der Option aufrufen.
- **Beheben:** Vorher fragen und sagen, was weg ist, oder Rückgängig anbieten. Skripte zeigen ohne ausdrückliche Option nur, was sie tun würden.

### UI7 Die App ruckelt oder friert ein
- **Problem:** Langsame Arbeit (Netzsuche, Dateien, große Listen) läuft in dem Teil, der das Bild zeichnet, oder eine Datei wird viele Male pro Sekunde geschrieben.
- **Prüfen:** Mit vielen Einträgen auf einem alten Gerät messen. Auf Start, Verlassen und Speichern achten.
- **Beheben:** Langsames in den Hintergrund legen, Schreibvorgänge sammeln, lange Listen in Teilen laden.

### UI8 Sieht aus wie jede KI-App (seit 1.4.0)
- **Problem:** Ohne Vorgabe entsteht der Durchschnitt: lila Verlauf, Emojis, überall gleiche Karten. Es wirkt billig, und niemand erkennt die App wieder.
- **Prüfen:** Ein Bildschirmfoto ohne Namen und Logo ansehen: Erkennt man, wofür die App da ist? Ist irgendwo festgehalten, welcher Stil gilt?
- **Beheben:** Mit dem Nutzer eine Stilrichtung festlegen, die zum Zweck passt, und dabei bleiben. Der Skill `app-stil` hilft dabei. Nie ohne Rückfrage umgestalten.

## Daten, Versionen und Veröffentlichung

**Wann:** RE1 nur, wenn App und Server getrennt aktualisiert werden, RE7 nur bei App-Stores.

### RE1 Alte Apps treffen auf neuen Server
- **Problem:** Nach einem Update des Servers gehen ältere installierte Versionen nicht mehr.
- **Prüfen:** Die vorige App-Version gegen den neuen Server laufen lassen.
- **Beheben:** Schnittstellen nur erweitern, nicht ändern oder entfernen. Altes erst entfernen, wenn es kaum noch jemand benutzt. Ausnahme sind Sicherheitslücken: dort eine Frist setzen und zum Update auffordern.

### RE2 Gespeicherte Daten ohne Rückweg geändert
- **Problem:** Eine Änderung an Datenbank oder Spielständen bricht mittendrin ab oder lässt sich nicht zurücknehmen.
- **Prüfen:** An einer Kopie in echter Größe laufen lassen, mittendrin abbrechen und neu starten.
- **Beheben:** Vorher sichern und das Zurückspielen ausprobieren. Schritte so bauen, dass sie wiederholbar sind. Das Laden alter Stände testen.

### RE3 Zwei Schreiber überschreiben sich
- **Problem:** Wer zuletzt speichert, gewinnt, und der Fortschritt des anderen Geräts ist weg. Neue Felder haben keine Regel zum Zusammenführen. Dasselbe passiert auf einem Server, wenn zwei Anfragen dieselbe Datei lesen, ändern und schreiben.
- **Prüfen:** Auf zwei Geräten ohne Netz etwas ändern, dann beide verbinden. 20 speichernde Anfragen gleichzeitig schicken und zählen, was ankam.
- **Beheben:** Je Feld eine Regel festlegen (höchster Wert, Vereinigung, neuester). Konflikte erkennen und im Zweifel beide Fassungen behalten. Auf dem Server nacheinander oder in einer Transaktion schreiben.

### RE4 Kennungen ändern ihre Bedeutung
- **Problem:** Fragen, Gegenstände oder Level werden an ihrer Position erkannt. Nach dem Einfügen zeigt gespeicherter Fortschritt auf das Falsche.
- **Prüfen:** Einen Eintrag in der Mitte einfügen und einen alten Stand laden.
- **Beheben:** Feste Kennungen vergeben, nie neu verwenden, Neues hinten anhängen.

### RE5 Es geht nur auf deinem Rechner
- **Problem:** Groß- und Kleinschreibung in Dateinamen, fehlende große Dateien (Git LFS), vergessene Dateien oder Kopien wie `name 2.js` aus Cloud-Ordnern stören das Bauen woanders.
- **Prüfen:** Frisch in einen leeren Ordner auf einem anderen System klonen und bauen. Nach Dateinamen mit ` 2` suchen.
- **Beheben:** Kopien vor dem Löschen vergleichen. Repos nicht in synchronisierte Ordner legen. Jeden Push automatisch bauen lassen.

### RE6 Live ist nicht, was im Repo steht
- **Problem:** Jemand hat eine Datei direkt auf dem Server geändert und der nächste Upload überschreibt sie. Oder in den Notizen steht „live“ und es stimmt nicht.
- **Prüfen:** Vor dem Hochladen die laufenden Dateien mit dem Repo vergleichen.
- **Beheben:** Änderungen von live zuerst ins Repo holen, aber nie `.env`, Schlüssel oder Nutzerdaten. Nach dem Hochladen am echten Stand prüfen und die Version notieren. Einen Rückweg bereithalten.

### RE7 Veröffentlichung im Store geht schief
- **Problem:** Ein neuer Upload zieht eine Version aus der Prüfung, das Paket stammt aus einem alten Commit, oder Texte und Datenschutzangaben passen nicht zur App.
- **Prüfen:** Vor dem Hochladen Commit, Version und Build-Nummer vergleichen. Nachsehen, ob gerade etwas geprüft wird.
- **Beheben:** Eine laufende Prüfung abwarten oder bewusst ersetzen. Store-Texte, Bilder und Datenschutzangaben mit jeder Funktion anpassen. Den Signaturschlüssel sicher aufbewahren, mit Sicherung.

## Fehler beheben

### FX1 Auf Verdacht behoben
- **Problem:** Die Änderung klingt richtig, aber niemand hat den Fehler vorher gesehen. Er kommt wieder.
- **Prüfen:** Lässt sich der Fehler absichtlich auslösen?
- **Beheben:** Erst nachstellen, dann die Ursache finden, dann einen Test schreiben, der vor der Korrektur rot und danach grün ist.

### FX2 Nur an einer Stelle behoben
- **Problem:** Derselbe Fehler steckt noch in der Schwester-Funktion, der zweiten Plattform oder dem anderen Server.
- **Prüfen:** Das ganze Projekt nach dem Muster durchsuchen.
- **Beheben:** Alle Stellen beheben oder in eine gemeinsame Funktion legen.

### FX3 Die Korrektur macht anderes kaputt
- **Problem:** Eine strengere Prüfung sperrt echte Nutzer aus, oder eine neue Grenze trifft alle hinter einer gemeinsamen Adresse.
- **Prüfen:** Wer benutzt das noch? Normale Nutzung, geteilte Netze und alte Versionen ausprobieren.
- **Beheben:** Neben dem Angriff auch den normalen Fall testen. Grenzen so wählen, dass normale Nutzung sie nie erreicht.
