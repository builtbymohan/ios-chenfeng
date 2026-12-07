  INF MdeModulePkg/Core/Dxe/DxeMain.inf
  INF MdeModulePkg/Universal/PCD/Dxe/Pcd.inf

  INF Binaries/chenfeng/QcomPkg/Drivers/EnvDxe/EnvDxeEnhanced.inf

  INF MdeModulePkg/Universal/ReportStatusCodeRouter/RuntimeDxe/ReportStatusCodeRouterRuntimeDxe.inf
  INF MdeModulePkg/Universal/StatusCodeHandler/RuntimeDxe/StatusCodeHandlerRuntimeDxe.inf
  INF ArmPkg/Drivers/CpuDxe/CpuDxe.inf
  INF MdeModulePkg/Core/RuntimeDxe/RuntimeDxe.inf
  INF MdeModulePkg/Universal/SecurityStubDxe/SecurityStubDxe.inf

  INF Binaries/chenfeng/QcomPkg/Drivers/ShmBridgeDxe/ShmBridgeDxeLA.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/TzDxe/ScmDxeCompat.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/TzDxe/TzDxeLA.inf

  INF MdeModulePkg/Universal/WatchdogTimerDxe/WatchdogTimer.inf
  INF MdeModulePkg/Universal/CapsuleRuntimeDxe/CapsuleRuntimeDxe.inf
  INF MdeModulePkg/Universal/Variable/RuntimeDxe/VariableRuntimeDxe.inf
  INF EmbeddedPkg/EmbeddedMonotonicCounter/EmbeddedMonotonicCounter.inf
  INF MdeModulePkg/Universal/ResetSystemRuntimeDxe/ResetSystemRuntimeDxe.inf
  INF EmbeddedPkg/RealTimeClockRuntimeDxe/RealTimeClockRuntimeDxe.inf
  INF EmbeddedPkg/MetronomeDxe/MetronomeDxe.inf
  INF MdeModulePkg/Universal/HiiDatabaseDxe/HiiDatabaseDxe.inf
  INF ArmPkg/Drivers/ArmGicDxe/ArmGicDxe.inf
  INF ArmPkg/Drivers/TimerDxe/TimerDxe.inf

  INF Binaries/chenfeng/QcomPkg/Drivers/ChipInfoDxe/ChipInfoDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PlatformInfoDxe/PlatformInfoDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/ProjectInfoDxe/ProjectInfoDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/DALSYSDxe/DALSYSDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/HALIOMMUDxe/HALIOMMUDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/HWIODxe/HWIODxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/I2CDxe/I2CDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/TLMMDxe/TLMMDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PmicDxe/PmicDxeLa.inf

  INF MdeModulePkg/Universal/DevicePathDxe/DevicePathDxe.inf
  INF MdeModulePkg/Universal/Disk/DiskIoDxe/DiskIoDxe.inf
  INF MdeModulePkg/Universal/Disk/PartitionDxe/PartitionDxe.inf
  INF FatPkg/EnhancedFatDxe/Fat.inf
  INF MdeModulePkg/Universal/Disk/UnicodeCollation/EnglishDxe/EnglishDxe.inf

  INF Binaries/chenfeng/QcomPkg/Drivers/UFSDxe/UFSDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/CmdDbDxe/CmdDbDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PwrUtilsDxe/PwrUtilsDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/RpmhDxe/RpmhDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/NpaDxe/NpaDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/ULogDxe/ULogDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/VcsDxe/VcsDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/ClockDxe/ClockDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SPMIDxe/SPMIDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/ICBDxe/ICBDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SmemDxe/SmemDxe.inf
  INF MdeModulePkg/Universal/BdsDxe/BdsDxe.inf

  #INF Binaries/chenfeng/QcomPkg/Drivers/RscDxe/RscDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/BatterySecretDxe/ac_slg/OneWireDxe.inf

  INF EmbeddedPkg/SimpleTextInOutSerial/SimpleTextInOutSerial.inf
  INF MdeModulePkg/Universal/PrintDxe/PrintDxe.inf
  INF MdeModulePkg/Universal/Console/ConPlatformDxe/ConPlatformDxe.inf
  INF MdeModulePkg/Universal/Console/ConSplitterDxe/ConSplitterDxe.inf
  INF MdeModulePkg/Universal/Console/GraphicsConsoleDxe/GraphicsConsoleDxe.inf

!if $(USE_CUSTOM_DISPLAY_DRIVER) == 1
  INF Binaries/chenfeng/QcomPkg/Drivers/CPRDxe/CPRDxe.inf
!endif
  INF Binaries/chenfeng/QcomPkg/Drivers/GpiDxe/GpiDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SPIDxe/SPIDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SdccDxe/SdccDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/FeatureEnablerDxe/FeatureEnablerDxe.inf

!if $(USE_CUSTOM_DISPLAY_DRIVER) == 1
  INF Binaries/chenfeng/QcomPkg/Drivers/DisplayDxe/DisplayDxe.inf
!else
  INF SiliciumPkg/Drivers/SimpleFbDxe/SimpleFbDxe.inf
!endif

  INF Binaries/chenfeng/QcomPkg/Drivers/ButtonsDxe/ButtonsDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/ChargerExDxe/ChargerExDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/IPCCDxe/IPCCDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/Smp2pDxe/Smp2pDxe.inf
  #INF Binaries/chenfeng/QcomPkg/Drivers/GLinkDxe/GLinkDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PmicGlinkDxe/PmicGlinkDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/QcomChargerDxe/QcomChargerDxeLA.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UsbPwrCtrlDxe/UsbPwrCtrlDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/TsensDxe/TsensDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/LimitsDxe/LimitsDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/DDRInfoDxe/DDRInfoDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UsbfnDwc3Dxe/UsbfnDwc3Dxe.inf

  INF MdeModulePkg/Bus/Usb/UsbBusDxe/UsbBusDxe.inf
  INF MdeModulePkg/Bus/Usb/UsbKbDxe/UsbKbDxe.inf
  INF MdeModulePkg/Bus/Usb/UsbMassStorageDxe/UsbMassStorageDxe.inf

  INF Binaries/chenfeng/QcomPkg/Drivers/UsbMsdDxe/UsbMsdDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UsbDeviceDxe/UsbDeviceDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UsbConfigDxe/UsbConfigDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UsbInitDxe/UsbInitDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/UCDxe/UCDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/RNGDxe/RngDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PILDxe/PILDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/PILProxyDxe/PILProxyDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SPSSDxe/SPSSDxe.inf
  INF Binaries/chenfeng/QcomPkg/Drivers/SSRDxe/SSRDxe.inf

  # UniXNU boot manager (build 32)
  INF UniXNUPkg/Application/UniXNU/UniXNU.inf
  INF UniXNUPkg/Driver/UniXNUDxe/UniXNUDxe.inf
  INF UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.inf
  INF DarwinBootPkg/Driver/DarwinBoot.inf
