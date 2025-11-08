param(
  [Parameter(Mandatory=$true)][string]$File
)
Get-Content $File | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
