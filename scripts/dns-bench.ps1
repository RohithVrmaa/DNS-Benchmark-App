<#
.SYNOPSIS
  DNS SpeedBench v2.0 - Lightweight PowerShell DNS Benchmark
  By Rohith Varma (https://rohithvarma.in)
#>
param(
    [string[]]$Domains = @("google.com", "cloudflare.com", "github.com", "microsoft.com"),
    [int]$Runs = 3
)

$Resolvers = @(
    @{ Name = "Cloudflare";      IP = "1.1.1.1" },
    @{ Name = "Cloudflare Sec";  IP = "1.1.1.2" },
    @{ Name = "Google DNS";      IP = "8.8.8.8" },
    @{ Name = "Quad9";           IP = "9.9.9.9" },
    @{ Name = "OpenDNS";         IP = "208.67.222.222" },
    @{ Name = "AdGuard DNS";     IP = "94.140.14.14" },
    @{ Name = "NextDNS";         IP = "45.90.28.0" },
    @{ Name = "Control D";       IP = "76.76.2.0" }
)

Write-Host "`nDNS SpeedBench v2.0 - PowerShell Edition (rohithvarma.in)" -ForegroundColor Cyan
Write-Host ("Testing {0} resolvers x {1} domains ({2} runs each)...`n" -f $Resolvers.Count, $Domains.Count, $Runs) -ForegroundColor DarkGray

$Results = foreach ($r in $Resolvers) {
    $times = @()
    $ok = 0
    $total = 0
    foreach ($d in $Domains) {
        for ($i = 0; $i -lt $Runs; $i++) {
            $total++
            $sw = [System.Diagnostics.Stopwatch]::StartNew()
            try {
                $null = Resolve-DnsName -Name $d -Server $r.IP -Type A -DnsOnly -NoHostsFile -ErrorAction Stop
                $sw.Stop()
                $times += $sw.Elapsed.TotalMilliseconds
                $ok++
            } catch {
                $sw.Stop()
            }
        }
    }
    if ($times.Count -gt 0) {
        $avg = [math]::Round(($times | Measure-Object -Average).Average, 1)
        $min = [math]::Round(($times | Measure-Object -Minimum).Minimum, 1)
        $max = [math]::Round(($times | Measure-Object -Maximum).Maximum, 1)
        $rel = [math]::Round(($ok / $total) * 100, 0)
    } else {
        $avg = 9999; $min = 0; $max = 0; $rel = 0
    }
    [PSCustomObject]@{
        Resolver    = $r.Name
        IP          = $r.IP
        AvgMs       = $avg
        MinMs       = $min
        MaxMs       = $max
        Reliability = "$rel%"
    }
}

$Results | Sort-Object AvgMs | Format-Table -AutoSize
