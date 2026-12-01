New-VM -Name "RHEL 10" -MemoryStartupBytes 4GB -Generation 2 -NewVHDPath "C:\RHEL110vm\RHEL10vm.vhdx" -NewVHDSizeBytes 60GB
Set-VM -Name "RHEL 10" -ProcessorCount 4
Set-VMFirmware -BootOrder "RHEL 10 VM" -VMName "RHEL 10 VM"
Set-VMKeyProtector -VMName "RHEL 101 VM" -NewLocalKeyProtector
Enable-VMTPM -VMName "RHEL 10 VM"
