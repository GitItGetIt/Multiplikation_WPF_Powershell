# Multiplikationstabelle WPF per PS
Add-Type -AssemblyName PresentationFramework

# Hauptfenster erstellen
$window = New-Object System.Windows.Window
$window.Title = "Multiplikationstabelle"
$window.Width = 400
$window.Height = 600
$window.WindowStartupLocation = "CenterScreen"

# ScrollViewer, falls die Tabelle größer wird
$scroll = New-Object System.Windows.Controls.ScrollViewer
$scroll.VerticalScrollBarVisibility = "Auto"

# StackPanel für alle Blöcke
$stack = New-Object System.Windows.Controls.StackPanel
$stack.Margin = "10"

$scroll.Content = $stack
$window.Content = $scroll

# Multiplikationsblöcke erzeugen
foreach ($i in 1..3) {

    # Überschrift
    $header = New-Object System.Windows.Controls.TextBlock
    $header.Text = "Multiplikation mit $i"
    $header.FontSize = 22
    $header.FontWeight = "Bold"
    $header.Foreground = "Green"
    $header.Margin = "0,15,0,5"
    $stack.Children.Add($header)
    
    # Tabelle als Textblock
    $text = New-Object System.Windows.Controls.TextBlock
    $text.FontSize = 16
    #$text.FontWeight = "bold"
    $text.FontFamily = "Consolas"

    $lines = ""
    foreach ($j in 1..10) {
        $lines += "$i * $j = " + ($i * $j) + "`n"
    }

    $text.Text = $lines
    $stack.Children.Add($text)
} 

# Fenster anzeigen
$window.ShowDialog() | Out-Null
