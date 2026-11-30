# RYUK Ransomware

Name: Enrico Weiser
Klasse: 4AHITS
Aufgabenstellung: www.franzmatejka.at/htl/doc/ITSI/lab/ransom_ryuk/01_ryuk.html

### 1. Argumentationskette aus Sicht des Angreifers

- **Warm AES-256-CBC**: 
	Weil AES schnell ist,  256 Bit als unknackbar gilt und CBC aus gleichen Klartext ungleichen Cyphertext macht.
- **Warum ein eigener Key für jede Datei**: 
	Damit man keinen single point of failure hat, falls eine Datei gerettet werden kann bleiben die anderen verschlüsselt.
- **Warum wird dieser AES Key dann RSA verschlüsselt**
	Damit die AES Keys auf dem System bleiben können. Durch die RSA Verschlüsselung muss nur ein Key gesichert werden für alle Dateien. 
- **Warum an die Datei angehängt**
	Damit der AES key zur dazugehörigen Datei immer mit der Datei mitgeht, egal ob sie auf einen USB Stick kopiert werden. Außerdem sorgt es dafür, dass man keine Zentrale Datenbank braucht in der man Keys mit Dateipfaden speichert, was zu Fehlern führen kann wenn man Dateien verschiebt.
- **Warum wird der Victim RSA Private Key dann AES-verschlüsselt**
	Damit der RSA Private Key vom Victim nicht unverschlüsselt herumliegt verschlüsselt man diesen mit AES-256. Dieser Schritt ist nötig weil ein RSA Private Key zu groß ist um mit einem anderen RSA Key verschlüsselt zu werden, ein AES-256 ist allerdings nur 32 Byte groß und kann verschlüsselt werden 
- **Warum wird ein globaler RSA key verwendet um den aes victim key zu verschlüsseln**
	Damit der Attacker mit seinem private Key alle Opfer AES Keys Entschlüsseln kann, der dann wiederum den Victim RSA private Key entschlüsselt, der dann die an an die Dateien angehängten AES Keys entschlüsselt, mit denen schlussendlich alle Dateien entschlüsselt werden . 

## 1.1 Ryuk Funktionsweise


### Verschlüsselung:
![[Drawing 2026-11-16 10.23.48.excalidraw]]

### Entschlüsselung (Lösegeldzahlung):
![[Drawing 2026-11-16 11.08.45.excalidraw]]
## 1.2 Ryuk Red-Team