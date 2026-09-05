# Datenschutzerklärung für 21drive
Stand: 5. September 2026

21drive ist kostenlos und enthält keine In-App-Käufe. Die aktuelle App überträgt keine personenbezogenen Daten an den Entwickler. Dateien werden direkt an die von dir eingerichteten SMB-Server übertragen.

## Lokale Daten und Sicherheit
Serveradressen, Benutzernamen, Passwörter, Zielordner, Synchronisierungseinstellungen, Übertragungsverlauf und ausstehende Aufträge bleiben auf deinem Gerät. Die Einstellungsdatei wird mit AES-GCM verschlüsselt. Der Schlüssel liegt in Android Keystore. Vorhandene Einstellungen werden beim ersten Zugriff übernommen und verschlüsselt. Für Übertragungen im Hintergrund ist keine biometrische Freigabe erforderlich. App-Backups und Geräteübertragung dieser Daten sind deaktiviert.

## Vorübergehende Arbeitskopien
Wenn für eine geteilte Datei keine dauerhafte Android-Lesefreigabe vorliegt, speichert die App zunächst eine Arbeitskopie im privaten App-Speicher, damit ein angenommener Upload einen Neustart überstehen kann. Dafür wird zusätzlicher Gerätespeicher benötigt. Die Kopie wird gelöscht, wenn der Auftrag abgeschlossen oder entfernt wird. Nicht eingereihte Kopien aus einer unterbrochenen Vorbereitung werden nach 24 Stunden beim Vorbereiten eines weiteren Uploads bereinigt. Arbeitskopien sind durch den privaten Android-App-Speicher geschützt; die oben beschriebene AES-GCM-Verschlüsselung betrifft die Einstellungsdatei.

## Netzwerk und Dateien
Die App verbindet sich mit deinen SMB-Servern und kann im lokalen Netzwerk nach Servern suchen. Der Schutz der Netzwerkverbindung hängt auch von deinem Server und dessen SMB-Einstellungen ab. Die App verwendet Dateien und Ordner, die du über Android auswählst oder mit der App teilst.

## Berechtigungen
Standortzugriff dient dem Erkennen des WLAN-Namens. Benachrichtigungen zeigen Übertragungen und Unterbrechungen an. Vordergrunddienste und Wachhaltesperren ermöglichen Hintergrundübertragungen. Exakte Alarme dienen den von dir eingerichteten Zeitplänen. Netzwerkzugriff wird für SMB-Verbindungen benötigt.

## Diagnose
Lokale Protokolle können Serveradressen, Ordnerpfade, Dateinamen und technische Fehlermeldungen enthalten. Einige Betriebsprotokolle entstehen auch ohne erweiterte Diagnose. Sie werden nicht automatisch an den Entwickler übermittelt. Wenn du Protokolle weitergibst, prüfe ihren Inhalt vorher.

## Löschung
Du kannst gespeicherte Konfigurationen über die App verwalten. Durch Löschen der App-Daten in Android oder Deinstallation werden lokale App-Daten entfernt. Bereits auf deinen Server übertragene Dateien bleiben dort; du verwaltest und löschst sie auf deinem Server.

## Zukünftiger Cloud-Speicher
Ein optionaler kostenpflichtiger Cloud-Speicher ist geplant, aber noch nicht Bestandteil der App. Vor dessen Einführung wird diese Erklärung angepasst.

## Kinder
Die App erhebt nicht wissentlich personenbezogene Daten von Kindern.

## Kontakt
Bei Fragen: fabio.gstoehl@gmail.com