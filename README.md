# Multiplikationstabelle – WPF GUI mit PowerShell

Dieses Projekt demonstriert, wie man mit PowerShell ein einfaches WPF-Fenster dynamisch erzeugt.  
Die Anwendung generiert Multiplikationstabellen und zeigt sie formatiert in einem scrollbaren Layout an.  
Das Projekt dient als Beispiel für GUI-Entwicklung mit PowerShell und .NET WPF – ohne XAML.

## Screenshot
![screenshot_Multiplikation_WPF_PS](screenshot_Multiplikation_WPF_PS.png)

## Features
- WPF-Fenster vollständig aus PowerShell erzeugt
- Dynamische UI-Elemente (Textblöcke, Layout)
- ScrollViewer für längere Inhalte
- Monospace-Schrift für saubere Tabellen
- Kompakter, leicht verständlicher Code

## Ausführen

PowerShell öffnen und im Projektordner folgendes ausführen:

```powershell
.\Multiplikation.ps1
```

## Code-Auszug

```powershell
foreach ($i in 1..3) {
    $header = New-Object System.Windows.Controls.TextBlock
    $header.Text = "Multiplikation mit $i"
    $header.FontSize = 22
    $header.FontWeight = "Bold"
    $header.Foreground = "Green"
    $stack.Children.Add($header)

    $text = New-Object System.Windows.Controls.TextBlock
    $text.FontFamily = "Consolas"

    foreach ($j in 1..10) {
        $text.Text += "$i * $j = " + ($i * $j) + "`n"
    }

    $stack.Children.Add($text)
}
```

## Voraussetzungen
- Windows
- PowerShell 5 oder höher
- .NET Framework (PresentationFramework)

## Zweck des Projekts
Demonstration der GUI-Erstellung mit PowerShell und WPF sowie dynamischer UI-Generierung ohne XAML.
