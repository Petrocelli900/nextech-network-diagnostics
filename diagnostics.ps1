param([string]$Target='github.com')
Write-Host 'NEXTECH | NETWORK DIAGNOSTICS' -ForegroundColor Cyan
Get-NetIPConfiguration | Format-List InterfaceAlias,IPv4Address,IPv4DefaultGateway,DNSServer
Resolve-DnsName $Target -ErrorAction Continue | Format-Table
Test-NetConnection -ComputerName $Target -Port 443 | Format-List ComputerName,RemoteAddress,TcpTestSucceeded