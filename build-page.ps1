$ErrorActionPreference = 'Stop'

function Convert-PolicyToHtml([string]$Path) {
    $lines = [IO.File]::ReadAllLines($Path)
    $output = [Collections.Generic.List[string]]::new()
    $inList = $false
    foreach ($line in $lines) {
        if ($line.StartsWith('- ')) {
            if (-not $inList) { $output.Add('<ul>'); $inList = $true }
            $output.Add('<li>' + [Net.WebUtility]::HtmlEncode($line.Substring(2)) + '</li>')
            continue
        }
        if ($inList) { $output.Add('</ul>'); $inList = $false }
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line.StartsWith('## ')) {
            $output.Add('<h3>' + [Net.WebUtility]::HtmlEncode($line.Substring(3)) + '</h3>')
        } elseif ($line.StartsWith('# ')) {
            $output.Add('<h2>' + [Net.WebUtility]::HtmlEncode($line.Substring(2)) + '</h2>')
        } else {
            $output.Add('<p>' + [Net.WebUtility]::HtmlEncode($line) + '</p>')
        }
    }
    if ($inList) { $output.Add('</ul>') }
    return $output -join "`n"
}

$german = Convert-PolicyToHtml (Join-Path $PSScriptRoot 'PRIVACY_DE.md')
$english = Convert-PolicyToHtml (Join-Path $PSScriptRoot 'PRIVACY.md')
$page = @"
<!doctype html>
<html lang="de">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Datenschutzerklärung / Privacy policy for the 21drive Android app.">
  <title>21drive — Datenschutz / Privacy policy</title>
  <style>
    :root { color-scheme: light; font-family: system-ui, -apple-system, sans-serif; color: #202536; background: #f5f6fa; }
    body { margin: 0; line-height: 1.7; }
    main { max-width: 760px; margin: 0 auto; padding: 36px 24px 64px; }
    header { border-bottom: 2px solid #cf315c; padding-bottom: 24px; }
    .brand { font-size: 1.15rem; font-weight: 750; color: #aa2047; }
    h1 { font-size: clamp(1.6rem, 5vw, 2.4rem); line-height: 1.2; margin: 12px 0 20px; }
    h2 { font-size: 1.55rem; line-height: 1.3; margin-top: 36px; }
    h3 { font-size: 1.1rem; margin-top: 28px; }
    a { color: #a61f46; text-underline-offset: 3px; overflow-wrap: anywhere; }
    a:focus-visible { outline: 3px solid #a61f46; outline-offset: 4px; }
    nav { display: flex; gap: 28px; }
    section { scroll-margin-top: 24px; }
    #english, footer { border-top: 1px solid #ccd0da; margin-top: 48px; padding-top: 12px; }
    footer { font-size: .9rem; color: #454d60; }
    @media print { body { background: white; } main { max-width: none; } nav { display: none; } }
  </style>
</head>
<body>
<main>
  <header><div class="brand">21drive</div><h1>Datenschutz / Privacy policy</h1>
    <nav aria-label="Sprache / Language"><a href="#deutsch" lang="de">Deutsch</a><a href="#english" lang="en">English</a></nav>
  </header>
  <section id="deutsch" lang="de">
$german
  </section>
  <section id="english" lang="en">
$english
  </section>
  <footer>
    <p lang="de">Diese Informationsseite wird von GitHub Pages bereitgestellt. Beim Besuch verarbeitet GitHub technische Zugriffsdaten, etwa deine IP-Adresse, nach seiner <a href="https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement">Datenschutzerklärung</a>. Diese Seite bindet keine Analysewerkzeuge, externen Schriftarten oder Werbedienste ein.</p>
    <p lang="en">This information page is hosted by GitHub Pages. When you visit, GitHub processes technical request data, such as your IP address, under its <a href="https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement">privacy statement</a>. This page embeds no analytics, external fonts or advertising services.</p>
  </footer>
</main>
</body>
</html>
"@
[IO.File]::WriteAllText((Join-Path $PSScriptRoot 'index.html'), $page, [Text.UTF8Encoding]::new($false))
