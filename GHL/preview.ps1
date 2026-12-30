param(
    [switch]$NoBrowser,
    [switch]$Nonhome,
    [ValidateRange(1024, 65535)][int]$Port = 8766
)

$ErrorActionPreference = 'Stop'
$address = "http://localhost:$Port/"
$fontPath = '/fonts/Geist-Variable.woff2'
$visaPages = @{}
foreach ($visa in (Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Nonhome/Pages/visa-seo.csv'))) {
    $visaPages[$visa.Path] = $visa
}
$visaPath = '/visas/accredited-employer-work-visa'
$infoPath = '/resources'
$storyPath = '/customer-success-stories/mothers-new-zealand-visa-immigration-help'
$storyPages = @{}
foreach ($entry in (Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Previews/information-slugs.csv'))) {
    if ($entry.'GHL page path' -like '/customer-success-stories/*') {
        $storyPages[$entry.'GHL page path'] = $entry
    }
}
$ppiPath = '/resources-case-studies/how-to-respond-to-a-ppi-letter'
$webinarSeo = Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Nonhome/Pages/webinar-seo.csv')
$webinarPaths = @($webinarSeo.Path) + '/webinar-pages/employer-accreditation'
$teamPaths = @(
    '/team/aaron-martin',
    '/team/ganesh-kambli',
    '/team/simona-buono',
    '/team/elsa-bi',
    '/team/gayatri-kansara',
    '/team/sanchi-atwal',
    '/team/darryl-montgomery',
    '/team/trina-offenbaker'
)
$partnerFiles = @{
    '/our-partners' = 'our-partners'
    '/our-partners/baucher-consulting-limited' = 'baucher-consulting-limited'
    '/our-partners/crockers-property-management' = 'crockers-property-management'
    '/our-partners/davenports-law' = 'davenports-law'
    '/our-partners/helm-wealth-advisory' = 'helm-wealth-advisory'
    '/our-partners/mark-donovan-barrister' = 'mark-donovan-barrister'
    '/our-partners/parker-marmont' = 'parker-marmont'
    '/our-partners/spratt-financial-services' = 'spratt-financial-services'
    '/our-partners/william-buck' = 'william-buck'
 }
$servicePaths = @(
    '/employer-services/accreditation-guidance',
    '/employer-services/job-check-and-labour-market-testing-support',
    '/employer-services/work-visa-expertise'
)
$visaAddress = [Uri]::new([uri]$address, $visaPath).AbsoluteUri
$startAddress = if ($Nonhome) { $visaAddress } else { $address }

function Read-PreviewSnippet([string]$Name) {
    Get-Content -LiteralPath (Join-Path $PSScriptRoot $Name) -Raw -Encoding UTF8
}

function New-PreviewSection([string]$Name, [string]$Class) {
    # Reproduce the section, row, column and Custom Code wrappers used by GHL.
    @"
<div class="c-section $Class"><div class="inner">
  <div class="c-row"><div class="inner">
    <div class="c-column"><div class="inner">
      <div class="c-custom-code"><div class="inner">
$(Read-PreviewSnippet $Name)
      </div></div>
    </div></div>
  </div></div>
</div></div>
"@
}

function New-PreviewPage([bool]$ColdLoad, [string]$PagePath) {
    $pageMeta = ''
    $head = if (-not $ColdLoad) {
        # Resolve both the preload and @font-face to the local copy only in Preview.
        (Read-PreviewSnippet 'Shared/head tracking.html') -replace 'https://files\.leadconnectorhq\.com/file/[^/"]+/geist-variable\.woff2', $fontPath
    }
    if ($PagePath -ne '/') {
        $route = $PagePath.TrimEnd('/')
        if ($route -eq '/about') {
            $title = 'About NZIL'
            $css = Read-PreviewSnippet 'Nonhome/Pages/about.css'
            $content = New-PreviewSection 'Nonhome/Pages/about.html' 'nzil-about-page'
        } elseif ($route -eq $storyPath) {
            $title = "A New Zealand Visa for Sharon's Mother | NZIL"
            $css = Read-PreviewSnippet 'Nonhome/Pages/customer-success-stories.css'
            $content = New-PreviewSection 'Nonhome/Pages/mothers-new-zealand-visa-immigration-help.html' 'nzil-stories-page'
        } elseif ($storyPages.ContainsKey($route)) {
            $story = $storyPages[$route]
            $title = $story.'Page name'
            $css = Read-PreviewSnippet 'Nonhome/Pages/information-pages.css'
            $content = New-PreviewSection "Nonhome/Pages/$($story.'Slug only').html" 'nzil-resource-page'
        } elseif ($route -eq '/customer-success-stories') {
            $title = 'NZIL Customer Success Stories'
            $css = Read-PreviewSnippet 'Nonhome/Pages/customer-success-stories.css'
            $content = New-PreviewSection 'Nonhome/Pages/customer-success-stories.html' 'nzil-stories-page'
        } elseif ($route -in $teamPaths) {
            $slug = $route.Split('/')[-1]
            $title = "NZIL | $slug"
            $css = Read-PreviewSnippet 'Nonhome/Pages/profile.css'
            $content = New-PreviewSection "Nonhome/Pages/$slug.html" 'nzil-profile-page'
        } elseif ($partnerFiles.ContainsKey($route)) {
            $slug = $partnerFiles[$route]
            $title = 'Our Partners | NZIL'
            $seo = Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Nonhome/Pages/partner-seo.csv') |
                Where-Object { $_.Path -eq $route }
            if ($seo) {
                $title = [Net.WebUtility]::HtmlEncode($seo.Title)
                $pageMeta = '<meta name="description" content="' + [Net.WebUtility]::HtmlEncode($seo.Description) + '">'
            }
            $css = Read-PreviewSnippet 'Nonhome/Pages/partner.css'
            $content = New-PreviewSection "Nonhome/Pages/$slug.html" 'nzil-partner-page'
        } elseif ($PagePath.TrimEnd('/') -eq '/contact-us') {
            $title = 'NZIL Contact Us'
            $css = Read-PreviewSnippet 'Nonhome/Pages/contact.css'
            $content = New-PreviewSection 'Nonhome/Pages/contact.html' 'nzil-contact'
        } elseif ($PagePath.TrimEnd('/') -eq '/introductory-call') {
            $title = 'NZIL Book a Call'
            $css = Read-PreviewSnippet 'Nonhome/Pages/introductory-call.css'
            $content = New-PreviewSection 'Nonhome/Pages/introductory-call.html' 'nzil-call-page'
        } elseif ($PagePath.TrimEnd('/') -in $webinarPaths -or $PagePath.TrimEnd('/') -in $servicePaths) {
            $route = $PagePath.TrimEnd('/')
            $slug = $route.Split('/')[-1]
            if ($route -in $webinarPaths) {
                $css = Read-PreviewSnippet 'Nonhome/Pages/webinar.css'
                $content = New-PreviewSection "Nonhome/Pages/$slug-webinar.html" 'nzil-webinar-page'
                $seo = $webinarSeo | Where-Object { $_.Path -eq $route }
                $title = 'NZIL Employer Accreditation Webinar'
            } else {
                $css = Read-PreviewSnippet 'Nonhome/Pages/employer-services-pages.css'
                $content = New-PreviewSection "Nonhome/Pages/$slug.html" 'nzil-employer-detail-page'
                $seo = Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'Nonhome/Pages/employer-services-seo.csv') |
                    Where-Object { $_.Path -eq $route }
                $title = 'NZIL Accreditation Guidance'
            }
            if ($seo) {
                $title = [Net.WebUtility]::HtmlEncode($seo.Title)
                $pageMeta = @"
<meta name="description" content="$([Net.WebUtility]::HtmlEncode($seo.Description))">
<link rel="canonical" href="$($seo.Canonical)">
<meta property="og:image" content="$($seo.SocialImage)">
"@
            }
        } elseif ($PagePath.TrimEnd('/') -eq '/employer-services') {
            $title = 'NZIL Employer Services'
            $css = Read-PreviewSnippet 'Nonhome/Pages/employer-services.css'
            $content = New-PreviewSection 'Nonhome/Pages/employer-services.html' 'nzil-employer-page'
        } elseif ($PagePath.TrimEnd('/') -eq '/visas') {
            $title = 'NZIL Visa Directory'
            $css = Read-PreviewSnippet 'Nonhome/Pages/visa-directory.css'
            $content = New-PreviewSection 'Nonhome/Pages/visa-directory.html' 'nzil-visa-page'
        } elseif ($visaPages.ContainsKey($route)) {
            $visa = $visaPages[$route]
            $title = [Net.WebUtility]::HtmlEncode($visa.Title)
            $pageMeta = '<meta name="description" content="' + [Net.WebUtility]::HtmlEncode($visa.Description) + '">'
            $css = Read-PreviewSnippet 'Nonhome/1.css'
            $content = New-PreviewSection "Nonhome/Pages/$($visa.HTML)" 'nzil-visa-detail-page'
        } elseif ($PagePath.TrimEnd('/') -eq $ppiPath) {
            $title = 'How to respond to a PPI letter'
            $css = Read-PreviewSnippet 'Nonhome/Pages/information-pages.css'
            $content = New-PreviewSection 'Nonhome/Pages/how-to-respond-to-a-ppi-letter.html' 'nzil-resource-page'
        } elseif ($PagePath.TrimEnd('/') -eq $infoPath) {
            $title = 'NZIL Information'
            $css = Read-PreviewSnippet 'Nonhome/Pages/information.css'
            $content = New-PreviewSection 'Nonhome/Pages/information.html' 'nzil-resources-page'
        } else {
            $title = 'NZIL Accredited Employer Work Visa'
            $css = Read-PreviewSnippet 'Nonhome/1.css'
            $content = New-PreviewSection 'Nonhome/Pages/accredited-employer-work-visa.html' 'nzil-visa-detail-page'
        }
        $sections = @(
            New-PreviewSection 'Nonhome/0-animation.html' 'nzil-global-animation'
            New-PreviewSection 'Nonhome/1-header.html' 'nzil-global-header'
            $content
        )
    } else {
        $title = 'NZIL homepage'
        $css = Read-PreviewSnippet 'Home/1.css'
        $sections = @(
            New-PreviewSection 'Home/0.html' 'nzil-home-header'
            New-PreviewSection 'Home/1.html' 'nzil-home-hero'
            New-PreviewSection 'Home/2.html' 'nzil-home-campaigns'
        )
    }
    @"
<!doctype html>
<html lang="en-NZ">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title$(if (!$pageMeta) { ' | Local GHL preview' })</title>
$pageMeta
<style>
body { margin: 0 }
.bg-fixed { position: fixed; inset: 0; z-index: -1; background-color: white; }
</style>
$head
<style>
$css
</style>
</head>
<body>
<div id="__nuxt">
<div class="bgCover bg-fixed"></div>
<div id="preview-container" class="preview-container hl_page-preview--content">
$($sections -join [Environment]::NewLine)
$(New-PreviewSection 'Shared/3-footer.html' 'nzil-global-footer')
</div>
</div>
</body>
</html>
"@
}

$server = [System.Net.HttpListener]::new()
$server.Prefixes.Add($address)
try {
    try {
        $server.Start()
    } catch [System.Net.HttpListenerException] {
        # A second launch should reopen the existing preview.
        if ($_.Exception.NativeErrorCode -ne 183) { throw }
        $existing = Invoke-WebRequest -Uri $address -UseBasicParsing -TimeoutSec 3
        if (-not $existing.Content.Contains('<title>NZIL homepage | Local GHL preview</title>')) {
            throw "Port $Port is in use by another application."
        }
        Write-Host "The NZIL preview is already running at $address"
        if (-not $NoBrowser) { Start-Process -FilePath $startAddress }
        return
    }
    Write-Host "NZIL homepage preview at $address"
    Write-Host "NZIL visa page preview at $visaAddress"
    Write-Host "NZIL Information preview at ${address}resources"
    Write-Host "Delay the first section and animation script with ?slow=1 on either page."
    Write-Host "Test without head tracking and with delayed scripts at ${address}?cold=1"
    Write-Host 'Save changes and refresh the browser. Press Ctrl+C here to stop.'
    if (-not $NoBrowser) { Start-Process -FilePath $startAddress }

    while ($server.IsListening) {
        $next = $server.GetContextAsync()
        while (-not $next.IsCompleted) { Start-Sleep -Milliseconds 100 }
        $context = $next.GetAwaiter().GetResult()
        $response = $context.Response
        try {
            $response.ContentType = 'text/html; charset=utf-8'
            $response.Headers['Cache-Control'] = 'no-store'
            if (-not $context.Request.IsLocal) {
                $response.StatusCode = 403
                continue
            }
            $cold = $false
            $slow = $false
            $path = $context.Request.Url.AbsolutePath
            if ($visaPages.ContainsKey($path.TrimEnd('/')) -or $path.TrimEnd('/') -in $teamPaths -or $path.TrimEnd('/') -in @('/about','/customer-success-stories') -or $storyPages.ContainsKey($path.TrimEnd('/')) -or $partnerFiles.ContainsKey($path.TrimEnd('/')) -or $path.TrimEnd('/') -in $webinarPaths -or $path.TrimEnd('/') -in $servicePaths -or $path -in @('/', '/visas', '/visas/', '/employer-services', '/employer-services/', '/contact-us', '/contact-us/', '/introductory-call', '/introductory-call/', $visaPath, "$visaPath/", $infoPath, "$infoPath/", $ppiPath, "$ppiPath/")) {
                $cold = $context.Request.QueryString['cold'] -eq '1'
                $slow = $context.Request.QueryString['slow'] -eq '1' -and -not $cold
                $page = New-PreviewPage $cold $path
            } elseif ($path -in @('/auckland-mobile.webp', '/campaign-mobile.webp')) {
                $bytes = [IO.File]::ReadAllBytes((Join-Path $PSScriptRoot ('Home' + $path)))
                $response.ContentType = 'image/webp'
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                continue
            } elseif ($path -eq '/media/ppi-guide.mp4') {
                $bytes = [IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'Nonhome/Pages/ppi-guide.mp4'))
                $response.ContentType = 'video/mp4'
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                continue
            } elseif ($path -eq $fontPath) {
                $bytes = [IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'Shared/fonts/Geist-Variable.woff2'))
                $response.ContentType = 'font/woff2'
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                continue
            } elseif ($path -eq '/favicon.ico') {
                $response.StatusCode = 204
                continue
            } else {
                $response.StatusCode = 404
                $page = "<p>This page isn't in the local preview.</p><a href='/'>Home</a> | <a href='$visaPath'>Accredited Employer Work Visa</a>"
            }
            $bytes = [Text.Encoding]::UTF8.GetBytes($page)
            $response.ContentLength64 = $bytes.Length
            $offset = 0
            if ($cold -or $slow) {
                # Reproduce both gaps in a streamed GHL response, including the
                # white page shell that can arrive before the loader exists.
                $markers = if ($slow) { '<div class="c-section ', '<script>' } else { '<script>' }
                $pause = if ($slow) { 750 } else { 1500 }
                foreach ($marker in $markers) {
                    $index = $page.IndexOf($marker, [StringComparison]::Ordinal)
                    if ($index -lt 0) { continue }
                    $end = [Text.Encoding]::UTF8.GetByteCount($page.Substring(0, $index))
                    $response.OutputStream.Write($bytes, $offset, $end - $offset)
                    $offset = $end
                    $response.OutputStream.Flush()
                    Start-Sleep -Milliseconds $pause
                }
            }
            $response.OutputStream.Write($bytes, $offset, $bytes.Length - $offset)
        } catch {
            Write-Warning $_.Exception.Message
        } finally {
            $response.Close()
        }
    }
} finally {
    $server.Close()
}
