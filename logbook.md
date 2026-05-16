# Logbook — Björklunda kommun Del 1

**Namn:** Ali Cay  
**E-post:** alicay700416@student.jenseneducation.se  
**Inlämning:** Del 1 — Grundmiljön

---

# Arbetslogg

## 2026-05-15

**Arbetat med:**  
Skapat Git-repo och grundstruktur.

**Vad jag gjorde:**  
Installerade och konfigurerade Git samt skapade mappstrukturen för uppgiften.

**Problem och lösningar:**  
Inga större problem uppstod.

**Beslut jag fattade:**  
Valde att använda VSCode för dokumentation och Git-hantering.

**Källor jag använde:**  
- Git dokumentation
- Uppgiftsbeskrivningen

---

# Del 1 — Förberedelse och sätta upp repo

# Del 2 — Planering

# Del 3 — Linux-serverinstallation

# Del 4 — Windows Server och Active Directory

# Del 5 — Kontohantering med script

# Del 6 — Delade mappar och rättigheter

# Del 7 — Utskriftssystem

# Del 8 — Virtualisering

# Del 9 — Lagar och säkerhet

# Del 10 — Råd och stöd

# Del 11 — Reflektera över din miljö
# Del 3 – Linuxinstallation och grundkonfiguration

## Genomförda moment
- Installerade Red Hat Enterprise Linux 9 i VMware Workstation
- Skapade manuell partitionering:
  - /boot/efi
  - /boot
  - /
  - /home
  - swap
- Konfigurerade hostname:
  srv-linux01.bjorklunda.lokal
- Konfigurerade nätverk och SSH
- Verifierade systeminformation och lagring

# Logbook – Nätverksadministration 1

## Björklunda kommun

### Studentinformation

* Namn: Ali Cay
* Kurs: Nätverksadministration 1
* Skola: Jensen Education

---

# Del 1 – Installation av Linuxserver

Jag installerade Red Hat Enterprise Linux 9 i VMware Workstation.
Under installationen konfigurerade jag:

* hostname
* nätverksinställningar
* lokalt användarkonto
* SSH-anslutning

Linuxservern fick hostnamnet:

```text
srv-linux01.bjorklunda.local
```

Jag aktiverade även SSH och testade fjärranslutning från en annan terminal.

---

# Del 2 – Nätverkskonfiguration

Jag konfigurerade nätverksinställningarna för Linuxservern och verifierade nätverksanslutningen.

Kommandon som användes:

```bash
hostname
ip a
ip route
ping
```

Servern fick korrekt IP-adress och nätverkskommunikationen fungerade utan problem.

Jag testade även:

* SSH-anslutning
* brandväggsinställningar
* fjärrinloggning

Felsökning behövdes eftersom SSH först inte fungerade korrekt.
Problemet löstes genom att:

* kontrollera brandväggen
* starta om sshd-tjänsten
* verifiera rätt IP-adress

---

# Del 3 – Installation av Windows Server 2022

Jag installerade Windows Server 2022 Standard i VMware Workstation.

Följande konfiguration genomfördes:

* statisk IP-adress
* hostname
* domänkonfiguration
* installation av VMware Tools

Servernamn:

```text
SRV-DC01
```

IP-adress:

```text
192.168.91.10
```

---

# Del 4 – Active Directory Domain Services (AD DS)

Jag installerade rollen AD DS och konfigurerade servern som Domain Controller.

Domän som skapades:

```text
bjorklunda.local
```

Jag verifierade:

* installationen av Active Directory
* funktionaliteten hos Domain Controller
* DNS-funktionalitet

---

# Del 5 – Organisatoriska enheter och användare

Jag skapade flera organisatoriska enheter (OU):

* IT-Department
* Technicians
* Support
* Management

Jag skapade även användarkontot:

```text
acay
```

Användaren placerades i rätt OU-struktur.

---

# Del 6 – Grupper och behörigheter

Jag skapade säkerhetsgrupper:

* IT-Admins
* GRP_ReadOnly
* GRP_FullControl

Användarkontot lades till i rätt säkerhetsgrupper.

Detta visade:

* användaradministration
* behörighetshantering
* grupphantering i Active Directory

---

# Del 7 – Delade mappar (SMB)

Jag skapade SMB-delningar på Windows Server:

* IT-Common
* IT-Admin

Sökvägar:

```text
C:\shares\it-common
C:\shares\it-admin
```

Jag konfigurerade Full Access-behörigheter för administratörsgruppen.

---

# Del 8 – DNS och nätverkstest

Jag testade:

* ping
* nslookup
* DNS-upplösning

Resultatet visade att:

* domänen fungerade korrekt
* Domain Controller svarade korrekt
* nätverkskommunikationen fungerade

Exempel:

```text
bjorklunda.local → 192.168.91.10
```

---

# Del 9 – Group Policy (GPO)

Jag skapade och verifierade Group Policy Objects.

Skapad GPO:

```text
Disable-CMD
```

Jag konfigurerade även domänens lösenordspolicy:

* minimilängd på lösenord
* lösenordskomplexitet
* lockout threshold
* maximal lösenordsålder

---

# Del 10 – Felsökning och reflektion

Under uppgiften uppstod flera tekniska problem:

* timeout vid SSH-anslutning
* felaktig IP-adress
* problem med repository/subscription i RHEL
* problem vid installation av VMware Tools
* syntaxfel i PowerShell-kommandon

Jag löste problemen steg för steg genom felsökning och verifiering.

Den här uppgiften hjälpte mig att utveckla mina kunskaper inom:

* Linuxadministration
* Windows Server-administration
* Active Directory
* nätverk
* felsökning
* virtualisering
* PowerShell
* serverhantering

Jag lärde mig också vikten av dokumentation och strukturerad felsökning i IT-miljöer.