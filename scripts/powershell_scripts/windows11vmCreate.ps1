New-VM -Name "Windows 11 VM" -MemoryStartupBytes 4GB -Generation 2 -NewVHDPath "C:\Windows11VM\Windows11VM.vhdx" -NewVHDSizeBytes 60GB
Set-VM -Name "Windows 11 VM" -ProcessorCount 4
Add-VMDvdDrive -VMName "Windows 11 VM" -Path "D:\Downloads\Win11_22H2_English_x64v2.iso"
Get-VMDvdDrive -VMName "Windows 11 VM"
Set-VMFirmware -BootOrder "Windows 11 VM" -VMName "Windows 11 VM"
Set-VMKeyProtector -VMName "Windows 11 VM" -NewLocalKeyProtector
Enable-VMTPM -VMName "Windows 11 VM"
