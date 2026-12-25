#!/bin/bash

sed -i '/^CONFIG_NET_ACT_SAMPLE=/d' config
sed -i '/^CONFIG_NET_ACT_IFE=/d' config
sed -i '/^CONFIG_MTD_RAW_NAND=/d' config

sed -i '/_AC97_/d' config
sed -i '/CONFIG_WLAN_VENDOR_SILABS/d' config
sed -i '/^CONFIG_INFINIBAND/d' config
sed -i '/^CONFIG_SND_SOC_FSL_/d' config
sed -i '/^CONFIG_SND_HDA/d' config
sed -i '/^CONFIG_SND_SOC_IMX_AUDMUX/d' config
sed -i '/^CONFIG_DRM_LONTIUM_LT8912B/d' config
sed -i '/^CONFIG_DRM_LONTIUM_LT9611/d' config
sed -i '/^CONFIG_DRM_LONTIUM_LT9611UXC/d' config
sed -i '/^CONFIG_DRM_TOSHIBA_TC358767/d' config
sed -i '/^CONFIG_DRM_TI_TFP410/d' config
# dont delete CONFIG_DRM_TI_SN65DSI86
#sed -i '/^CONFIG_DRM_TI_SN65DSI86/d' config
sed -i '/^CONFIG_DRM_I2C_ADV7511/d' config
sed -i '/^CONFIG_DRM_BOCHS/d' config
sed -i '/^CONFIG_DRM_CIRRUS_QEMU/d' config
sed -i '/^CONFIG_DRM_LIMA/d' config

sed -i '/^CONFIG_BROADCOM_PHY/d' config
sed -i '/^CONFIG_BCM54140_PHY/d' config
sed -i '/^CONFIG_BCM7XXX_PHY/d' config
sed -i '/^CONFIG_BCM87XX_PHY/d' config
sed -i '/^CONFIG_MICROCHIP_PHY/d' config

# 1. システムコール・リスト操作・デバッグ系の実行時オーバーヘッドを排除
#### Ubuntu need dont delete.
#### sed -i '/^CONFIG_AUDIT=/d' config
sed -i '/^CONFIG_DEBUG_LIST=/d' config
sed -i '/^CONFIG_DYNAMIC_DEBUG=/d' config
sed -i '/^CONFIG_DEBUG_MISC=/d' config
sed -i '/^CONFIG_PM_DEBUG=/d' config
sed -i '/^CONFIG_RCU_TORTURE_TEST=/d' config
sed -i '/^CONFIG_TORTURE_TEST=/d' config

# 2. プロファイリング・仮想化・ダンプ系の不要なフックを削除
sed -i '/^CONFIG_PROFILING=/d' config
sed -i '/^CONFIG_CHECKPOINT_RESTORE=/d' config
sed -i '/^CONFIG_KEXEC=/d' config
sed -i '/^CONFIG_PARAVIRT=/d' config
sed -i '/^CONFIG_CGROUP_HUGETLB=/d' config
sed -i '/^CONFIG_CGROUP_RDMA=/d' config

# 3. RK3588（Device Tree専用）で不要なACPI関連ドライバを一括削除
# edk2は使えない。
#   ./scripts/config --disable ACPI

# 4. RK3588（ARMv8.2）に物理搭載されていないARMv8.5+拡張機能をオフ
sed -i '/^CONFIG_ARM64_MTE=/d' config
sed -i '/^CONFIG_ARM64_SME=/d' config
sed -i '/^CONFIG_ARM64_GCS=/d' config

# 5. セキュリティ緩和策（Spectre/KPTI等）のオーバーヘッドをカーネルレベルで解除
# ※通常のセキュリティ保護を残したい場合は、この行だけ外してextlinux.conf側で調整
#してください
sed -i '/CONFIG_CPU_MITIGATIONS=/d' config

# 1. メモリ・プリエンプト・リストの重いデバッグ検査を完全停止（効果絶大）
sed -i '/CONFIG_DEBUG_VM=/d' config
sed -i '/CONFIG_DEBUG_VM_PGTABLE=/d' config
sed -i '/CONFIG_DEBUG_VM_IRQSOFF=/d' config
sed -i '/CONFIG_DEBUG_PREEMPT=/d' config
sed -i '/CONFIG_DEBUG_LIST=/d' config
sed -i '/CONFIG_LIST_HARDENED=/d' config
sed -i '/CONFIG_SLUB_DEBUG=/d' config
sed -i '/CONFIG_DYNAMIC_DEBUG=/d' config
sed -i '/CONFIG_DEBUG_MISC=/d' config
sed -i '/CONFIG_PM_DEBUG=/d' config
sed -i '/CONFIG_KGDB=/d' config
sed -i '/CONFIG_KPROBES=/d' config
sed -i '/CONFIG_UPROBES=/d' config
sed -i '/CONFIG_FTRACE=/d' config
sed -i '/CONFIG_TRACING=/d' config
sed -i '/CONFIG_RCU_TORTURE_TEST=/d' config
sed -i '/CONFIG_TORTURE_TEST=/d' config

# 2. システムコール監査・過剰な統計計測・プロファイリングのオーバーヘッドを排除
sed -i '/CONFIG_AUDIT=/d' config
sed -i '/CONFIG_PROFILING=/d' config
sed -i '/CONFIG_CHECKPOINT_RESTORE=/d' config
sed -i '/CONFIG_KEXEC=/d' config
sed -i '/CONFIG_SCHEDSTATS=/d' config
sed -i '/CONFIG_TASK_DELAY_ACCT=/d' config
sed -i '/CONFIG_TASK_XACCT=/d' config
sed -i '/CONFIG_TASK_IO_ACCOUNTING=/d' config
sed -i '/CONFIG_BSD_PROCESS_ACCT=/d' config
sed -i '/CONFIG_TASKSTATS=/d' config
sed -i '/CONFIG_PSI=/d' config
sed -i '/CONFIG_IRQ_TIME_ACCOUNTING=/d' config
sed -i '/CONFIG_PARAVIRT=/d' config
sed -i '/CONFIG_KVM=/d' config
sed -i '/CONFIG_HIBERNATION=/d' config
### sed -i '/CONFIG_ACPI=/d' config

# 3. Rockchip (RK3588) 以外の不要な他社SoCプラットフォームを一括オフ
sed -i '/CONFIG_ARCH_SUNXI=/d' config
sed -i '/CONFIG_ARCH_APPLE=/d' config
sed -i '/CONFIG_ARCH_BCM=/d' config
sed -i '/CONFIG_ARCH_BCM2835=/d' config
sed -i '/CONFIG_ARCH_BCMBCA=/d' config
sed -i '/CONFIG_ARCH_HISI=/d' config
sed -i '/CONFIG_ARCH_MEDIATEK=/d' config
sed -i '/CONFIG_ARCH_MESON=/d' config
sed -i '/CONFIG_ARCH_MVEBU=/d' config
sed -i '/CONFIG_ARCH_NXP=/d' config
sed -i '/CONFIG_ARCH_LAYERSCAPE=/d' config
sed -i '/CONFIG_ARCH_MXC=/d' config
sed -i '/CONFIG_ARCH_QCOM=/d' config
sed -i '/CONFIG_ARCH_SEATTLE=/d' config
sed -i '/CONFIG_ARCH_TEGRA=/d' config
sed -i '/CONFIG_ARCH_VEXPRESS=/d' config
sed -i '/CONFIG_ARCH_XGENE=/d' config

# 4. 黄金設定（16Kページ・低遅延プリエンプション・1000Hz・性能ガバナー）を適用
sed -i '/CONFIG_ARM64_4K_PAGES=/d' config
sed -i '/CONFIG_ARM64_64K_PAGES=/d' config
sed -i '/CONFIG_PREEMPT_DYNAMIC=/d' config

# 5. （任意）セキュリティ緩和策のオーバーヘッドも解除する場合
# ./scripts/config --file config -d CPU_MITIGATIONS

# ----------------------------------------------------------------
# Misc devices
#(※すでに is not set になっている HMC6352、DS1682、LATTICE_ECP3_CONFIG、DW_XDATA_PCIE もそのまま無効で問題ありません)

sed -i '/CONFIG_APDS9802ALS=/d' config
sed -i '/CONFIG_ISL29003=/d' config
sed -i '/CONFIG_ISL29020=/d' config
sed -i '/CONFIG_SENSORS_TSL2550=/d' config
sed -i '/CONFIG_SENSORS_BH1770=/d' config
sed -i '/CONFIG_PCI_ENDPOINT_TEST=/d' config

# EEPROM support
sed -i '/CONFIG_EEPROM_MAX6875=/d' config
sed -i '/CONFIG_EEPROM_93CX6=/d' config
sed -i '/CONFIG_CB710_CORE=/d' config
sed -i '/CONFIG_CB710_DEBUG_ASSUMPTIONS=/d' config
# -------------------------------------------------------------------

#不要な 4 項目とデバッグログを無効化する場合は以下を実行できます（光学ドライブも>不要なら --disable BLK_DEV_SR を追加してください）。
sed -i '/CONFIG_RAID_ATTRS=/d' config
sed -i '/CONFIG_sable CHR_DEV_ST=/d' config
sed -i '/CONFIG_CHR_DEV_SCH=/d' config
sed -i '/CONFIG_SCSI_ENCLOSURE=/d' config
sed -i '/CONFIG_SCSI_LOGGING=/d' config
sed -i '/CONFIG_SCSI_SPI_ATTRS=/d' config
sed -i '/CONFIG_SCSI_FC_ATTRS=/d' config
sed -i '/CONFIG_SCSI_SAS_ATTRS=/d' config
sed -i '/CONFIG_SCSI_SAS_LIBSAS=/d' config
sed -i '/CONFIG_SCSI_SAS_ATA=/d' config
sed -i '/CONFIG_SCSI_SAS_HOST_SMP=/d' config
sed -i '/CONFIG_SCSI_SRP_ATTRS=/d' config
#(※すでに is not set になっている CONFIG_SCSI_ISCSI_ATTRS もそのまま無効で問題あ>りません)


sed -i '/CONFIG_SCSI_LOWLEVEL=/d' config

# BT WiFi
sed -i '/CONFIG_CEPH_LIB=/d' config
sed -i '/CONFIG_NET_SELFTESTS=/d' config
sed -i '/CONFIG_CFG80211_DEBUGFS=/d' config
sed -i '/CONFIG_MAC80211_DEBUGFS=/d' config
sed -i '/CONFIG_MAC80211_MESH=/d' config
sed -i '/CONFIG_PSAMPLE=/d' config
sed -i '/CONFIG_NET_IFE=/d' config
sed -i '/CONFIG_FAILOVER=/d' config
sed -i '/CONFIG_PCIEAER_INJECT=/d' config
sed -i '/CONFIG_PCI_XGENE=/d' config
sed -i '/CONFIG_PCI_XGENE_MSI=/d' config
sed -i '/CONFIG_PCI_STUB=/d' config
sed -i '/CONFIG_PCI_IOV=/d' config
sed -i '/CONFIG_PCI_ATS=/d' config
sed -i '/CONFIG_PCI_PRI=/d' config
sed -i '/CONFIG_PCI_PASID=/d' config

sed -i '/CONFIG_PCI_MESON=/d' config
sed -i '/CONFIG_PCI_HISI=/d' config
sed -i '/CONFIG_PCI_PWRCTRL_TC9563=/d' config

#ZRAM の補強
# • CONFIG_ZRAM_BACKEND_ZSTD=y（高圧縮・現代の Linux ディストリの標準）
# • CONFIG_ZRAM_BACKEND_LZ4=y（超低遅延・高速）
sed -i '/CONFIG_ZRAM_BACKEND_ZSTD=/d' config
sed -i '/CONFIG_ZRAM_BACKEND_LZ4=/d' config
sed -i '/CONFIG_VEXPRESS_CONFIG=/d' config
sed -i '/CONFIG_MHI_BUS=/d' config
sed -i '/CONFIG_MHI_BUS_PCI_GENERIC=/d' config
sed -i '/CONFIG_GOOGLE_FIRMWARE=/d' config
sed -i '/CONFIG_GOOGLE_COREBOOT_TABLE=/d' config
sed -i '/CONFIG_GOOGLE_MEMCONSOLE=/d' config
sed -i '/CONFIG_GOOGLE_MEMCONSOLE_COREBOOT=/d' config
sed -i '/CONFIG_GOOGLE_VPD=/d' config
sed -i '/CONFIG_MTD_CFI=/d' config
sed -i '/CONFIG_MTD_GEN_PROBE=/d' config
sed -i '/CONFIG_MTD_CFI_INTELEXT=/d' config
sed -i '/CONFIG_MTD_CFI_AMDSTD=/d' config
sed -i '/CONFIG_MTD_CFI_STAA=/d' config
sed -i '/CONFIG_MTD_CFI_UTIL=/d' config
sed -i '/CONFIG_MTD_PHYSMAP=/d' config
sed -i '/CONFIG_MTD_RAW_NAND=/d' config
sed -i '/CONFIG_MTD_NAND_CORE=/d' config
sed -i '/CONFIG_MTD_UBI=/d' config
sed -i '/CONFIG_BLK_DEV_NULL_BLK=/d' config
sed -i '/CONFIG_BLK_DEV_DRBD=/d' config
sed -i '/CONFIG_ATA_OVER_ETH=/d' config
sed -i '/CONFIG_BLK_DEV_RBD=/d' config
sed -i '/CONFIG_VIRTIO_BLK=/d' config
sed -i '/CONFIG_DEBUG_DEVRES=/d' config

#NVMe / Serial ATA (libata)（JMB582 コントローラ周り）
sed -i '/CONFIG_ATA_SFF=/d' config
sed -i '/CONFIG_ATA_BMDMA=/d' config
sed -i '/CONFIG_ATA_GENERIC=/d' config
sed -i '/CONFIG_TARGET_CORE=/d' config

#Network device support（有線LAN・Wi-Fi ドライバ）
sed -i '/CONFIG_NET_VENDOR_ALIBABA=/d' config
sed -i '/CONFIG_ALTERA_TSE=/d' config
sed -i '/CONFIG_JME=/d' config
sed -i '/CONFIG_NET_VENDOR_MUCSE=/d' config
sed -i '/CONFIG_ETHOC=/d' config
sed -i '/CONFIG_8139CP=/d' config
sed -i '/CONFIG_8139TOO=/d' config
sed -i '/CONFIG_NET_VENDOR_SYNOPSYS=/d' config
sed -i '/CONFIG_NET_FC=/d' config
sed -i '/CONFIG_EQUALIZER=/d' config
sed -i '/CONFIG_VIRTIO_NET=/d' config
sed -i '/CONFIG_NETCONSOLE=/d' config
sed -i '/CONFIG_NLMON=/d' config

#PHY ドライバ（MOTORCOMM_PHY や REALTEK_PHY など）
sed -i '/CONFIG_VMXNET3=/d' config
sed -i '/CONFIG_NET_FAILOVER=/d' config
sed -i '/CONFIG_MAC80211_HWSIM=/d' config
sed -i '/CONFIG_SLIP=/d' config
sed -i '/CONFIG_RTLWIFI_DEBUG=/d' config
sed -i '/CONFIG_RTL8180=/d' config
sed -i '/CONFIG_RTL8187=/d' config
sed -i '/CONFIG_MDIO_BCM_UNIMAC=/d' config
sed -i '/CONFIG_IEEE802154_DRIVERS=/d' config
sed -i '/CONFIG_RTW89_8852CE=/d' config
sed -i '/CONFIG_RTW89_8852CU=/d' config
sed -i '/CONFIG_RTW88=/d' config
sed -i '/CONFIG_RTW88_8821CE=/d' config
sed -i '/CONFIG_RTW88_8822CE=/d' config
sed -i '/CONFIG_RTW88_8821CU=/d' config
sed -i '/CONFIG_RTW88_8822BU=/d' config
# AP6275P などの Broadcom カードを使わないなら親ごと無効化できます
sed -i '/CONFIG_VMXNET3=/d' config
sed -i '/CONFIG_NET_FAILOVER=/d' config
sed -i '/CONFIG_MAC80211_HWSIM=/d' config
sed -i '/CONFIG_SLIP=/d' config
sed -i '/CONFIG_RTLWIFI_DEBUG=/d' config
sed -i '/CONFIG_RTL8180=/d' config
sed -i '/CONFIG_RTL8187=/d' config
sed -i '/CONFIG_MDIO_BCM_UNIMAC=/d' config
sed -i '/CONFIG_IEEE802154_DRIVERS=/d' config
sed -i '/CONFIG_WLAN_VENDOR_BROADCOM=/d' config
sed -i '/CONFIG_RTL_CARDS=/d' config
sed -i '/CONFIG_RTL8XXXU=/d' config
sed -i '/CONFIG_RTW89_USB=/d' config
sed -i '/CONFIG_RTW89_8851B=/d' config
sed -i '/CONFIG_RTW89_8852A=/d' config
sed -i '/CONFIG_RTW89_8852BT=/d' config
sed -i '/CONFIG_RTW89_8922A=/d' config
sed -i '/CONFIG_RTW89_8922D=/d' config
#---------------------------------------------------------------------
# Input / Character / I2C / SPI / Misc の不要ドライバ削減
sed -i '/CONFIG_IPMI_HANDLER=/d' config
sed -i '/CONFIG_TCG_TPM=/d' config
sed -i '/CONFIG_MOUSE_PS2=/d' config
sed -i '/CONFIG_MOUSE_APPLETOUCH=/d' config
sed -i '/CONFIG_MOUSE_BCM5974=/d' config
sed -i '/CONFIG_MOUSE_CYAPA=/d' config
sed -i '/CONFIG_MOUSE_ELAN_I2C=/d' config
sed -i '/CONFIG_RMI4_CORE=/d' config
sed -i '/CONFIG_SERIAL_AMBA_PL011=/d' config
sed -i '/CONFIG_SERIAL_FSL_LPUART=/d' config
sed -i '/CONFIG_SERIAL_FSL_LINFLEXUART=/d' config
sed -i '/CONFIG_HW_RANDOM_CN10K=/d' config
sed -i '/CONFIG_VIRTIO_CONSOLE=/d' config
sed -i '/CONFIG_I2C_DESIGNWARE_PLATFORM=/d' config
sed -i '/CONFIG_I2C_DESIGNWARE_PCI=/d' config
sed -i '/CONFIG_SPI_PL022=/d' config
sed -i '/CONFIG_PTP_1588_CLOCK_KVM=/d' config
sed -i '/CONFIG_PTP_1588_CLOCK_VMCLOCK=/d' config

# Power / Watchdog / Regulator / BCMA の不要ドライバ削減
sed -i '/CONFIG_POWER_RESET_VEXPRESS=/d' config
sed -i '/CONFIG_POWER_RESET_XGENE=/d' config
sed -i '/CONFIG_REGULATOR_VEXPRESS=/d' config
sed -i '/CONFIG_BATTERY_CW2015=/d' config
sed -i '/CONFIG_CHARGER_SBS=/d' config
sed -i '/CONFIG_MANAGER_SBS=/d' config
sed -i '/CONFIG_CHARGER_RK817=/d' config
sed -i '/CONFIG_CHARGER_SMB347=/d' config
sed -i '/CONFIG_ARM_SP805_WATCHDOG=/d' config
sed -i '/CONFIG_ARM_SBSA_WATCHDOG=/d' config
sed -i '/CONFIG_PCIPCWATCHDOG=/d' config
sed -i '/CONFIG_WDTPCI=/d' config
sed -i '/CONFIG_BCMA=/d' config

#--------------------------------------------------------
#（Multimedia / Media support
sed -i '/CONFIG_DRM_PANFROST=/d' config
sed -i '/CONFIG_DRM_HDLCD=/d' config
sed -i '/CONFIG_DRM_MALI_DISPLAY=/d' config
sed -i '/CONFIG_DRM_AST=/d' config
sed -i '/CONFIG_DRM_VIRTIO_GPU=/d' config
sed -i '/CONFIG_DRM_VMWGFX=/d' config
sed -i '/CONFIG_USB_PWC=/d' config
sed -i '/CONFIG_USB_S2255=/d' config
sed -i '/CONFIG_VIDEO_USBTV=/d' config

# Framebuffer / Sound の不要ドライバ削減（HDMI音声・ES8316・USBオーディオ・NPUは
#完全維持）
sed -i '/CONFIG_FB_VIRTUAL=/d' config
sed -i '/CONFIG_SND_MPU401=/d' config
sed -i '/CONFIG_SND_MTPAV=/d' config
sed -i '/CONFIG_SND_SERIAL_U16550=/d' config
sed -i '/CONFIG_SND_SOC_LPASS_MACRO_COMMON=/d' config
sed -i '/CONFIG_SND_SOC_DA7219=/d' config
sed -i '/CONFIG_SND_SOC_RT5514=/d' config
sed -i '/CONFIG_SND_SOC_MAX98357A=/d' config
sed -i '/CONFIG_SND_SOC_ES8328=/d' config

# USB / HID の不要ドライバ削減（DWC3, XHCI, EHCI, Type-C FUSB302, USBシリアルは>完全維持
sed -i '/CONFIG_USB_MUSB_HDRC=/d' config
sed -i '/CONFIG_USB_CHIPIDEA=/d' config
sed -i '/CONFIG_USB_ISP1760=/d' config
sed -i '/CONFIG_USB_MAX3421_HCD=/d' config
sed -i '/CONFIG_USB_SL811_HCD=/d' config
sed -i '/CONFIG_USB_UHCI_HCD=/d' config
sed -i '/CONFIG_USBIP_CORE=/d' config
sed -i '/CONFIG_USB_MDC800=/d' config
sed -i '/CONFIG_USB_MICROTEK=/d' config
sed -i '/CONFIG_USB_GADGET=/d' config
sed -i '/CONFIG_HID_NINTENDO=/d' config
sed -i '/CONFIG_HID_PLAYSTATION=/d' config
sed -i '/CONFIG_HID_SONY=/d' config
sed -i '/CONFIG_HID_STEAM=/d' config
sed -i '/CONFIG_HID_WACOM=/d' config

#------------------------------------------------------------
# MMC（SD / eMMC / SDIO）・LEDs・RTC・DMA / DMABUF・VFIO / Virtio セクション
sed -i '/CONFIG_MMC_ARMMMCI=/d' config
sed -i '/CONFIG_MMC_SDHCI_OF_ARASAN=/d' config
sed -i '/CONFIG_MMC_SDHCI_OF_AT91=/d' config
sed -i '/CONFIG_MMC_SDHCI_CADENCE=/d' config
sed -i '/CONFIG_MMC_SDHCI_F_SDH30=/d' config
sed -i '/CONFIG_MMC_SDHCI_XENON=/d' config
sed -i '/CONFIG_MMC_DW_EXYNOS=/d' config
sed -i '/CONFIG_MMC_DW_K3=/d' config
sed -i '/CONFIG_MMC_MTK=/d' config
sed -i '/CONFIG_SCSI_UFSHCD=/d' config
sed -i '/CONFIG_MEMSTICK=/d' config
sed -i '/CONFIG_ACCESSIBILITY=/d' config
sed -i '/CONFIG_EDAC=/d' config
sed -i '/CONFIG_RTC_DRV_EFI=/d' config
sed -i '/CONFIG_RTC_DRV_PL031=/d' config
sed -i '/CONFIG_FSL_EDMA=/d' config
sed -i '/CONFIG_MV_XOR_V2=/d' config
sed -i '/CONFIG_QCOM_HIDMA_MGMT=/d' config
sed -i '/CONFIG_QCOM_HIDMA=/d' config
sed -i '/CONFIG_VFIO=/d' config
sed -i '/CONFIG_VIRTIO_PCI=/d' config
sed -i '/CONFIG_VIRTIO_MMIO=/d' config
sed -i '/CONFIG_VHOST_NET=/d' config
sed -i '/CONFIG_VHOST_SCSI=/d' config
sed -i '/CONFIG_VHOST_VSOCK=/d' config

#Clock / Clock Source / Mailbox / IOMMU / SoC Drivers / PM Domains / DEVFREQ / IIO (Sensors) のセクション
sed -i '/CONFIG_CLK_SP810=/d' config
sed -i '/CONFIG_CLK_VEXPRESS_OSC=/d' config
sed -i '/CONFIG_COMMON_CLK_XGENE=/d' config
sed -i '/CONFIG_ARM_TIMER_SP804=/d' config
sed -i '/CONFIG_FSL_RCPM=/d' config
sed -i '/CONFIG_CLK_PX30=/d' config
sed -i '/CONFIG_CLK_RV1126B=/d' config
sed -i '/CONFIG_CLK_RK3308=/d' config
sed -i '/CONFIG_CLK_RK3328=/d' config
sed -i '/CONFIG_CLK_RK3368=/d' config
sed -i '/CONFIG_CLK_RK3399=/d' config
sed -i '/CONFIG_CLK_RK3528=/d' config
sed -i '/CONFIG_CLK_RK3562=/d' config
sed -i '/CONFIG_CLK_RK3568=/d' config
sed -i '/CONFIG_CLK_RK3576=/d' config
sed -i '/CONFIG_SOUNDWIRE=/d' config
sed -i '/CONFIG_REMOTEPROC=/d' config

# PHY / NVDIMM / FPGA / マイナーFS の不要ドライバ削減（Rockchip PHY群と主要FSは>完全維持）
sed -i '/CONFIG_LIBNVDIMM=/d' config
sed -i '/CONFIG_FPGA=/d' config
sed -i '/CONFIG_SLIMBUS=/d' config
sed -i '/CONFIG_HTE=/d' config
sed -i '/CONFIG_JFS_FS=/d' config
sed -i '/CONFIG_NILFS2_FS=/d' config
sed -i '/CONFIG_AFFS_FS=/d' config
sed -i '/CONFIG_HFS_FS=/d' config
sed -i '/CONFIG_HFSPLUS_FS=/d' config
sed -i '/CONFIG_BEFS_FS=/d' config
sed -i '/CONFIG_UFS_FS=/d' config
sed -i '/CONFIG_DLM=/d' config

#Security / Kernel hardening / Cryptographic API / Library routines
# 5. 他社暗号ハードウェア・古い暗号アルゴリズムの削除（Rockchip暗号とARM64 CEは>維持）
sed -i '/CONFIG_CRYPTO_DEV_CCP=/d' config
sed -i '/CONFIG_CRYPTO_DEV_AMLOGIC_GXL=/d' config
sed -i '/CONFIG_CRYPTO_DEV_SAFEXCEL=/d' config
sed -i '/CONFIG_CRYPTO_DEV_CCREE=/d' config
sed -i '/CONFIG_CRYPTO_DEV_VIRTIO=/d' config
sed -i '/CONFIG_CRYPTO_ANUBIS=/d' config
sed -i '/CONFIG_CRYPTO_BLOWFISH=/d' config
sed -i '/CONFIG_CRYPTO_CAMELLIA=/d' config
sed -i '/CONFIG_CRYPTO_CAST5=/d' config
sed -i '/CONFIG_CRYPTO_CAST6=/d' config
sed -i '/CONFIG_CRYPTO_KHAZAD=/d' config
sed -i '/CONFIG_CRYPTO_SEED=/d' config
sed -i '/CONFIG_CRYPTO_SERPENT=/d' config
sed -i '/CONFIG_CRYPTO_TEA=/d' config
sed -i '/CONFIG_CRYPTO_TWOFISH=/d' config


# -------------------------------------------------------------
# 不要分削除  KOKOKARA
# -------------------------------------------------------------

# config I want to try a new PART 3 2026 11 03 -----------------
sed -i '/^CONFIG_DEBUG_PREEMPT/d' config

# iotop コマンドなど、プロセスごとの詳細なI/O使用量をリアルタイム表示するツールが一部機能しなくなります。
sed -i '/^CONFIG_SCHEDSTATS=/d' config

sed -i '/^CONFIG_TASKSTATS=/d' config
sed -i '/^CONFIG_TASK_DELAY_ACCT=/d' config
sed -i '/^CONFIG_TASK_XACCT=/d' config
sed -i '/^CONFIG_TASK_IO_ACCOUNTING=/d' config

# システム全体の負荷を調べるのに必要かもしれない
sed -i '/^CONFIG_PSI=/d' config

sed -i '/^CONFIG_BSD_PROCESS_ACCT=/d' config
sed -i '/^CONFIG_BSD_PROCESS_ACCT_V3=/d' config
sed -i '/^CONFIG_IRQ_TIME_ACCOUNTING=/d' config
sed -i '/^CONFIG_STACKTRACE=/d' config
sed -i '/^CONFIG_LOCK_DEBUGGING_SUPPORT=/d' config
sed -i '/^CONFIG_SCHED_INFO=/d' config
sed -i '/^CONFIG_DEBUG_VM=/d' config
sed -i '/^CONFIG_DEBUG_VM_PGTABLE=/d' config
sed -i '/^CONFIG_DEBUG_VM_IRQSOFF=/d' config
sed -i '/^CONFIG_SLUB_DEBUG=/d' config
sed -i '/^CONFIG_KGDB=/d' config

# config I want to try a new PART 3 -----------------

# config I want to try a new PART 4 -----------------

sed -i '/^CONFIG_QCOM_PAS=/d' config
sed -i '/^CONFIG_QCOM_SCM=/d' config
sed -i '/^CONFIG_IMX_SCMI_BBM_EXT=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_ATH=/d' config
sed -i '/^CONFIG_ATH_COMMON=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_NXP=/d' config
sed -i '/^CONFIG_CW1200=/d' config
sed -i '/^CONFIG_BATMAN_ADV=/d' config
sed -i '/^CONFIG_NET_DSA=/d' config
sed -i '/^CONFIG_SENSORS_LIS3_I2C=/d' config
sed -i '/^CONFIG_ALTERA_STAPL=/d' config
sed -i '/^CONFIG_UACCE=/d' config

sed -i '/^CONFIG_MISC_RP1=/d' config
sed -i '/^CONFIG_FIREWIRE_NOSY=/d' config
sed -i '/^CONFIG_NET_TEAM=/d' config
sed -i '/^CONFIG_DP83848_PHY=/d' config
sed -i '/^CONFIG_DP83867_PHY=/d' config
sed -i '/^CONFIG_VITESSE_PHY=/d' config

sed -i '/^CONFIG_NET_FAILOVER=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_ST=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_RSI=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_ATMEL=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_ADMTEK=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_SILABS=/d' config

sed -i '/^CONFIG_GPIO_PL061=/d' config
sed -i '/^CONFIG_GPIO_DWAPB=/d' config
sed -i '/^CONFIG_GPIO_XGENE=/d' config
sed -i '/^CONFIG_GPIO_MAX732X=/d' config
sed -i '/^CONFIG_ALIM7101_WDT=/d' config
sed -i '/^CONFIG_I6300ESB_WDT=/d' config

sed -i '/^CONFIG_DRM_LONTIUM_LT8912B=/d' config
sed -i '/^CONFIG_DRM_LONTIUM_LT9611=/d' config
sed -i '/^CONFIG_DRM_LONTIUM_LT9611UXC=/d' config
sed -i '/^CONFIG_DRM_NXP_PTN3460=/d' config
sed -i '/^CONFIG_DRM_PARADE_PS8622=/d' config
sed -i '/^CONFIG_DRM_PARADE_PS8640=/d' config
sed -i '/^CONFIG_DRM_SIL_SII8620=/d' config
sed -i '/^CONFIG_DRM_SII902X=/d' config
sed -i '/^CONFIG_DRM_TOSHIBA_TC358767=/d' config
sed -i '/^CONFIG_DRM_TI_TFP410=/d' config

# Dont delete CONFIG_DRM_TI_SN65DSI86 build error occurs.
##########CONFIG_DRM_TI_SN65DSI86=

sed -i '/^CONFIG_DRM_I2C_ADV7511=/d' config
sed -i '/^CONFIG_DRM_BOCHS=/d' config
sed -i '/^CONFIG_DRM_CIRRUS_QEMU=/d' config
sed -i '/^CONFIG_FB_SSD1307=/d' config
sed -i '/^CONFIG_DRM_I2C_NXP_TDA998X=/d' config
sed -i '/^CONFIG_DRM_NWL_MIPI_DSI=/d' config
sed -i '/^CONFIG_DRM_ANALOGIX_ANX6345=/d' config
sed -i '/^CONFIG_DRM_ANALOGIX_ANX78XX=/d' config
sed -i '/^CONFIG_DRM_ANALOGIX_ANX7625=/d' config
sed -i '/^CONFIG_DRM_ETNAVIV=/d' config
sed -i '/^CONFIG_DRM_MGAG200=/d' config
sed -i '/^CONFIG_DRM_HISI_KIRIN=/d' config

sed -i '/^CONFIG_SND_AD1889=/d' config
sed -i '/^CONFIG_SND_ATIIXP=/d' config
sed -i '/^CONFIG_SND_ATIIXP_MODEM=/d' config
sed -i '/^CONFIG_SND_AU8810=/d' config
sed -i '/^CONFIG_SND_AU8820=/d' config
sed -i '/^CONFIG_SND_AU8830=/d' config
sed -i '/^CONFIG_SND_BT87X=/d' config
sed -i '/^CONFIG_SND_CA0106=/d' config
sed -i '/^CONFIG_SND_CMIPCI=/d' config
sed -i '/^CONFIG_SND_OXYGEN=/d' config
sed -i '/^CONFIG_SND_CS4281=/d' config
sed -i '/^CONFIG_SND_CS46XX=/d' config
sed -i '/^CONFIG_SND_CTXFI=/d' config
sed -i '/^CONFIG_SND_DARLA20=/d' config
sed -i '/^CONFIG_SND_GINA20=/d' config
sed -i '/^CONFIG_SND_LAYLA20=/d' config
sed -i '/^CONFIG_SND_DARLA24=/d' config
sed -i '/^CONFIG_SND_GINA24=/d' config
sed -i '/^CONFIG_SND_LAYLA24=/d' config
sed -i '/^CONFIG_SND_MONA=/d' config
sed -i '/^CONFIG_SND_MIA=/d' config
sed -i '/^CONFIG_SND_ECHO3G=/d' config
sed -i '/^CONFIG_SND_INDIGO=/d' config
sed -i '/^CONFIG_SND_INDIGOIO=/d' config
sed -i '/^CONFIG_SND_INDIGODJ=/d' config
sed -i '/^CONFIG_SND_INDIGOIOX=/d' config
sed -i '/^CONFIG_SND_INDIGODJX=/d' config
sed -i '/^CONFIG_SND_ENS1370=/d' config
sed -i '/^CONFIG_SND_ENS1371=/d' config
sed -i '/^CONFIG_SND_FM801=/d' config
sed -i '/^CONFIG_SND_HDSP=/d' config
sed -i '/^CONFIG_SND_HDSPM=/d' config
sed -i '/^CONFIG_SND_ICE1724=/d' config
sed -i '/^CONFIG_SND_INTEL8X0=/d' config
sed -i '/^CONFIG_SND_INTEL8X0M=/d' config
sed -i '/^CONFIG_SND_KORG1212=/d' config
sed -i '/^CONFIG_SND_LOLA=/d' config
sed -i '/^CONFIG_SND_LX6464ES=/d' config
sed -i '/^CONFIG_SND_MIXART=/d' config
sed -i '/^CONFIG_SND_NM256=/d' config
sed -i '/^CONFIG_SND_PCXHR=/d' config
sed -i '/^CONFIG_SND_RIPTIDE=/d' config
sed -i '/^CONFIG_SND_RME32=/d' config
sed -i '/^CONFIG_SND_RME96=/d' config
sed -i '/^CONFIG_SND_RME9652=/d' config
sed -i '/^CONFIG_SND_VIA82XX=/d' config
sed -i '/^CONFIG_SND_VIA82XX_MODEM=/d' config
sed -i '/^CONFIG_SND_VIRTUOSO=/d' config
sed -i '/^CONFIG_SND_VX222=/d' config
sed -i '/^CONFIG_SND_YMFPCI=/d' config
sed -i '/^CONFIG_SND_SOC_AMD_ACP=/d' config
sed -i '/^CONFIG_SND_SOC_ADAU7002=/d' config
sed -i '/^CONFIG_SND_SOC_BT_SCO=/d' config
sed -i '/^CONFIG_SND_SOC_GTM601=/d' config
sed -i '/^CONFIG_SND_SOC_MAX98090=/d' config
sed -i '/^CONFIG_SND_SOC_MAX98927=/d' config
sed -i '/^CONFIG_SND_SOC_MSM8916_WCD_ANALOG=/d' config
sed -i '/^CONFIG_SND_SOC_MSM8916_WCD_DIGITAL=/d' config
sed -i '/^CONFIG_SND_SOC_PCM3168A=/d' config
sed -i '/^CONFIG_SND_SOC_PCM3168A_I2C=/d' config
sed -i '/^CONFIG_SND_SOC_RT5645=/d' config
sed -i '/^CONFIG_SND_SOC_RT5677=/d' config
sed -i '/^CONFIG_SND_SOC_SGTL5000=/d' config
sed -i '/^CONFIG_SND_SOC_WM8962=/d' config
sed -i '/^CONFIG_SND_SOC_WM8978=/d' config

sed -i '/^CONFIG_INFINIBAND=/d' config
sed -i '/^CONFIG_AD74413R=/d' config
sed -i '/^CONFIG_IIO_RESCALE=/d' config
sed -i '/^CONFIG_AD8366=/d' config
sed -i '/^CONFIG_ADA4250=/d' config
sed -i '/^CONFIG_HMC425=/d' config
sed -i '/^CONFIG_AD7150=/d' config
sed -i '/^CONFIG_AD7746=/d' config
sed -i '/^CONFIG_ADMV8818=/d' config
sed -i '/^CONFIG_AD9523=/d' config

sed -i '/^CONFIG_ARM_CCI_PMU=/d' config
sed -i '/^CONFIG_ARM_CMN=/d' config
sed -i '/^CONFIG_ARM_PMU=/d' config
sed -i '/^CONFIG_ARM_SMMU_V3_PMU=/d' config
sed -i '/^CONFIG_ARM_DSU_PMU=/d' config
sed -i '/^CONFIG_ARM_SPE_PMU=/d' config
sed -i '/^CONFIG_ARM64_BRBE=/d' config
sed -i '/^CONFIG_ARM_DMC620_PMU=/d' config
sed -i '/^CONFIG_HISI_PMU=/d' config
#
# Android
#
sed -i '/^CONFIG_ANDROID_BINDER_IPC=/d' config
# end of Android

sed -i '/^CONFIG_QUOTA=/d' config

#
# Common SoC Audio options for Freescale CPUs:
#
# Not need
sed -i '/^CONFIG_SND_SOC_FSL_ASRC=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_SAI=/d' config
# CONFIG_SND_SOC_FSL_MQS is not set
sed -i '/^CONFIG_SND_SOC_FSL_AUDMIX=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_SSI=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_SPDIF=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_ESAI=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_MICFIL=/d' config
sed -i '/^CONFIG_SND_SOC_FSL_EASRC=/d' config
# CONFIG_SND_SOC_FSL_XCVR is not set
sed -i '/^CONFIG_SND_SOC_FSL_UTILS=/d' config
sed -i '/^CONFIG_SND_SOC_IMX_AUDMUX=/d' config
# end of Freescale

#
# Hisilicon
#
sed -i '/^CONFIG_SND_I2S_HI6210_I2S=/d' config
# end of Hisilicon


#
# CODEC drivers
#
sed -i '/^CONFIG_SND_SOC_AC97_CODEC=/d' config

sed -i '/^CONFIG_ADIS16203=/d' config
sed -i '/^CONFIG_AD7816=/d' config
sed -i '/^CONFIG_ADT7316=/d' config
sed -i '/^CONFIG_AD9832=/d' config
sed -i '/^CONFIG_AD9834=/d' config
sed -i '/^CONFIG_AD5933=/d' config
sed -i '/^CONFIG_LSI_ET1011C_PHY=/d' config
sed -i '/^CONFIG_MARVELL_PHY=/d' config
sed -i '/^CONFIG_MARVELL_10G_PHY=/d' config


#------
sed -i '/^CONFIG_PREEMPT_DYNAMIC=/d' config
sed -i '/^CONFIG_KVM=/d' config
sed -i '/^CONFIG_OCFS2_FS=/d' config
sed -i '/^CONFIG_GFS2_FS=/d' config
sed -i '/^CONFIG_DEBUG_KERNEL=/d' config
sed -i '/^CONFIG_CEPH_FS=/d' config
sed -i '/^CONFIG_MD=/d' config
sed -i '/^CONFIG_FTRACE=/d' config
sed -i '/^CONFIG_KPROBES=/d' config
sed -i '/^CONFIG_MAGIC_SYSRQ=/d' config

# config I want to try a new PART 4  -----------------


# config I want to try a new PART 5 SOKO -----------------
sed -i '/^CONFIG_ACPI=/d' config
sed -i '/^CONFIG_AUDIT=/d' config
sed -i '/^CONFIG_DEBUG_LIST=/d' config
sed -i '/^CONFIG_DYNAMIC_DEBUG=/d' config
sed -i '/^CONFIG_DYNAMIC_DEBUG_CORE=/d' config
sed -i '/^CONFIG_DEBUG_MISC=/d' config
sed -i '/^CONFIG_TORTURE_TEST=/d' config
sed -i '/^CONFIG_RCU_TORTURE_TEST=/d' config
sed -i '/^CONFIG_CHECKPOINT_RESTORE=/d' config
sed -i '/^CONFIG_PROFILING=/d' config
sed -i '/^CONFIG_PERF_EVENTS=/d' config
sed -i '/^CONFIG_CGROUP_HUGETLB=/d' config
sed -i '/^CONFIG_CGROUP_RDMA=/d' config
sed -i '/^CONFIG_RD_BZIP2=/d' config
sed -i '/^CONFIG_RD_LZMA=/d' config
sed -i '/^CONFIG_RD_XZ=/d' config
sed -i '/^CONFIG_RD_LZO=/d' config
sed -i '/^CONFIG_RD_LZ4=/d' config
sed -i '/^CONFIG_CPU_MITIGATIONS=/d' config
sed -i '/^CONFIG_PM_DEBUG=/d' config
sed -i '/^CONFIG_PM_TEST_SUSPEND=/d' config
sed -i '/^CONFIG_PM_SLEEP_DEBUG=/d' config
sed -i '/^CONFIG_PARAVIRT=/d' config
sed -i '/^CONFIG_PARAVIRT_TIME_ACCOUNTING=/d' config
sed -i '/^CONFIG_ARM64_MTE=/d' config
sed -i '/^CONFIG_ARM64_SME=/d' config
sed -i '/^CONFIG_ARM64_GCS=/d' config

# config I want to try a new PART 5 SOKO -----------------

sed -i '/^CONFIG_BCACHE=/d' config
sed -i '/^CONFIG_KASAN=/d' config
sed -i '/^CONFIG_UBSAN=/d' config
sed -i '/^CONFIG_COMPILE_TEST=/d' config
sed -i '/^CONFIG_B44=/d' config
sed -i '/^CONFIG_B43=/d' config
sed -i '/^CONFIG_B43LEGACY=/d' config
sed -i '/^CONFIG_TG3=/d' config
sed -i '/^CONFIG_FORCEDETH=/d' config


# ---- 7.3 --------
sed -i '/^CONFIG_NET_VENDOR_ZTE=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_MORSEMICRO=/d' config
sed -i '/^CONFIG_MFD_ROHM_PWRBUTTON=/d' config


#
# SATA SFF controllers with BMDMA
#
sed -i '/^CONFIG_ATA_PIIX=/d' config
sed -i '/^CONFIG_SATA_MV=/d' config
sed -i '/^CONFIG_SATA_NV=/d' config
sed -i '/^CONFIG_SATA_PROMISE=/d' config
sed -i '/^CONFIG_SATA_SIL=/d' config
sed -i '/^CONFIG_SATA_SIS=/d' config
sed -i '/^CONFIG_SATA_SVW=/d' config
sed -i '/^CONFIG_SATA_ULI=/d' config
sed -i '/^CONFIG_SATA_VIA=/d' config
sed -i '/^CONFIG_SATA_VITESSE=/d' config
#
# PATA SFF controllers with BMDMA
#
sed -i '/^CONFIG_PATA_ALI=/d' config
sed -i '/^CONFIG_PATA_AMD=/d' config
sed -i '/^CONFIG_PATA_ARTOP=/d' config
sed -i '/^CONFIG_PATA_ATIIXP=/d' config
sed -i '/^CONFIG_PATA_ATP867X=/d' config
sed -i '/^CONFIG_PATA_CMD64X=/d' config
sed -i '/^CONFIG_PATA_CYPRESS=/d' config
sed -i '/^CONFIG_PATA_EFAR=/d' config
sed -i '/^CONFIG_PATA_HPT366=/d' config
sed -i '/^CONFIG_PATA_HPT37X=/d' config
sed -i '/^CONFIG_PATA_HPT3X2N=/d' config
sed -i '/^CONFIG_PATA_HPT3X3=/d' config
sed -i '/^CONFIG_PATA_IT8213=/d' config
sed -i '/^CONFIG_PATA_IT821X=/d' config
sed -i '/^CONFIG_PATA_JMICRON=/d' config
sed -i '/^CONFIG_PATA_MARVELL=/d' config
sed -i '/^CONFIG_PATA_NETCELL=/d' config
sed -i '/^CONFIG_PATA_NINJA32=/d' config
sed -i '/^CONFIG_PATA_NS87415=/d' config
sed -i '/^CONFIG_PATA_OLDPIIX=/d' config
sed -i '/^CONFIG_PATA_OPTIDMA=/d' config
sed -i '/^CONFIG_PATA_PDC2027X=/d' config
sed -i '/^CONFIG_PATA_PDC_OLD=/d' config
sed -i '/^CONFIG_PATA_RDC=/d' config
sed -i '/^CONFIG_PATA_SCH=/d' config
sed -i '/^CONFIG_PATA_SERVERWORKS=/d' config
sed -i '/^CONFIG_PATA_SIL680=/d' config
sed -i '/^CONFIG_PATA_SIS=/d' config
sed -i '/^CONFIG_PATA_TOSHIBA=/d' config
sed -i '/^CONFIG_PATA_TRIFLEX=/d' config
sed -i '/^CONFIG_PATA_VIA=/d' config
sed -i '/^CONFIG_PATA_WINBOND=/d' config

#
# PIO-only SFF controllers
#
sed -i '/^CONFIG_PATA_CMD640_PCI=/d' config
sed -i '/^CONFIG_PATA_MPIIX=/d' config
sed -i '/^CONFIG_PATA_NS87410=/d' config
sed -i '/^CONFIG_PATA_OPTI=/d' config
sed -i '/^CONFIG_PATA_PLATFORM=/d' config
sed -i '/^CONFIG_PATA_OF_PLATFORM=/d' config

# iSCSI
sed -i '/^CONFIG_ISCSI_TCP=/d' config
sed -i '/^CONFIG_SCSI_ISCSI_ATTRS=/d' config
sed -i '/^CONFIG_ISCSI_BOOT_SYSFS=/d' config
sed -i '/^CONFIG_SCSI_BNX2_ISCSI=/d' config
sed -i '/^CONFIG_BE2ISCSI=/d' config
sed -i '/^CONFIG_SCSI_QLA_ISCSI=/d' config
sed -i '/^CONFIG_ISCSI_TARGET=/d' config


sed -i '/^CONFIG_PINCTRL_RP1=/d' config
sed -i '/^CONFIG_MEDIA_TUNER=/d' config
sed -i '/^CONFIG_CHROME_PLATFORMS=/d' config
sed -i '/^CONFIG_PHY_QCOM_USB_HS=/d' config
sed -i '/^CONFIG_PHY_QCOM_USB_HSIC=/d' config
sed -i '/^CONFIG_SOUNDWIRE_QCOM=/d' config
sed -i '/^CONFIG_RPMSG_QCOM_GLINK=/d' config
sed -i '/^CONFIG_RPMSG_QCOM_GLINK_RPM=/d' config
sed -i '/^CONFIG_LEDS_QCOM_LPG=/d' config
sed -i '/^CONFIG_POWER_SEQUENCING_QCOM_WCN=/d' config
sed -i '/^CONFIG_BATTERY_QCOM_BATTMGR=/d' config
sed -i '/^CONFIG_REGULATOR_QCOM_SPMI=/d' config
sed -i '/^CONFIG_QCOM_NET_PHYLIB=m/d' config

# 不要 DRM パネル
sed -i '/^CONFIG_DRM_AMDGPU=/d' config
sed -i '/^CONFIG_DRM_RADEON=/d' config
sed -i '/^CONFIG_DRM_I915=/d' config
sed -i '/^CONFIG_DRM_XE=/d' config
sed -i '/^CONFIG_DRM_KOMEDA=/d' config
sed -i '/^CONFIG_DRM_NOUVEAU=/d' config
sed -i '/^CONFIG_DRM_PANEL_BOE_TV101WUM_NL6=/d' config
sed -i '/^CONFIG_DRM_PANEL_ILITEK_ILI9882T=/d' config
sed -i '/^CONFIG_DRM_PANEL_KHADAS_TS050=/d' config
sed -i '/^CONFIG_DRM_PANEL_MANTIX_MLAF057WE51=/d' config
sed -i '/^CONFIG_DRM_PANEL_NOVATEK_NT36672E=/d' config
sed -i '/^CONFIG_DRM_PANEL_RAYDIUM_RM67191=/d' config
sed -i '/^CONFIG_DRM_PANEL_SAMSUNG_ATNA33XC20=/d' config
sed -i '/^CONFIG_DRM_PANEL_SITRONIX_ST7703=/d' config
sed -i '/^CONFIG_DRM_PANEL_TRULY_NT35597_WQXGA=/d' config
sed -i '/^CONFIG_DRM_PANEL_VISIONOX_VTDR6130=/d' config

# HD-Audio 不要（Rockchip は SoC内蔵 I2S/TDM で処理）
sed -i '/^CONFIG_SND_HDA=/d' config
sed -i '/^CONFIG_SND_HDA_INTEL=/d' config
sed -i '/^CONFIG_SND_HDA_CORE=/d' config

sed -i '/^CONFIG_PCS_XPCS=/d' config

sed -i '/^CONFIG_INPUT_TABLET=/d' config
sed -i '/^CONFIG_INPUT_TOUCHSCREEN=/d' config

sed -i '/^CONFIG_NETWORK_FILESYSTEMS=/d' config
sed -i '/^CONFIG_NFS_FS=/d' config
sed -i '/^CONFIG_ATM=/d' config

sed -i '/^CONFIG_BATTERY_MAX17042=/d' config
sed -i '/^CONFIG_BATTERY_SBS=/d' config
sed -i '/^CONFIG_CHARGER_MT6360=/d' config
sed -i '/^CONFIG_CHARGER_BQ25890=/d' config
sed -i '/^CONFIG_CHARGER_BQ25980=/d' config
sed -i '/^CONFIG_ACPI_BATTERY=/d' config

####### DVB ########
sed -i '/^CONFIG_DVB_CORE=/d' config
sed -i '/^CONFIG_MEDIA_CONTROLLER_DVB=/d' config
# CONFIG_DVB_MMAP is not set
sed -i '/^CONFIG_DVB_NET= /d' config
sed -i '/^CONFIG_DVB_MAX_ADAPTERS=0/d' config
sed -i '/^CONFIG_DVB_DYNAMIC_MINORS=/d' config
# CONFIG_DVB_DEMUX_SECTION_LOSS_LOG is not set
# CONFIG_DVB_ULE_DEBUG is not set
sed -i '/^CONFIG_VIDEO_PVRUSB2_DVB=/d' config
sed -i '/^CONFIG_VIDEO_CX231XX_DVB=/d' config
sed -i '/^CONFIG_DVB_AS102=/d' config
sed -i '/^CONFIG_DVB_B2C2_FLEXCOP_USB=/d' config
# CONFIG_DVB_B2C2_FLEXCOP_USB_DEBUG is not set
sed -i '/^CONFIG_DVB_USB_V2=/d' config
sed -i '/^CONFIG_DVB_USB_AF9015=/d' config
sed -i '/^CONFIG_DVB_USB_AF9035=/d' config
sed -i '/^CONFIG_DVB_USB_ANYSEE=/d' config
sed -i '/^CONFIG_DVB_USB_AU6610=/d' config
sed -i '/^CONFIG_DVB_USB_AZ6007=/d' config
sed -i '/^CONFIG_DVB_USB_CE6230=/d' config
sed -i '/^CONFIG_DVB_USB_DVBSKY=/d' config
sed -i '/^CONFIG_DVB_USB_EC168=/d' config
sed -i '/^CONFIG_DVB_USB_GL861=/d' config
sed -i '/^CONFIG_DVB_USB_LME2510=/d' config
sed -i '/^CONFIG_DVB_USB_MXL111SF=/d' config
sed -i '/^CONFIG_DVB_USB_RTL28XXU=/d' config
sed -i '/^CONFIG_DVB_USB_ZD1301=/d' config
sed -i '/^CONFIG_DVB_USB=/d' config
# CONFIG_DVB_USB_DEBUG is not set
sed -i '/^CONFIG_DVB_USB_A800=/d' config
sed -i '/^CONFIG_DVB_USB_AF9005=/d' config
sed -i '/^CONFIG_DVB_USB_AF9005_REMOTE=/d' config
sed -i '/^CONFIG_DVB_USB_AZ6027=/d' config
sed -i '/^CONFIG_DVB_USB_CINERGY_T2=/d' config
sed -i '/^CONFIG_DVB_USB_CXUSB=/d' config
# CONFIG_DVB_USB_CXUSB_ANALOG is not set
sed -i '/^CONFIG_DVB_USB_DIB0700=/d' config
sed -i '/^CONFIG_DVB_USB_DIB3000MC=/d' config
sed -i '/^CONFIG_DVB_USB_DIBUSB_MB=/d' config
# CONFIG_DVB_USB_DIBUSB_MB_FAULTY is not set
sed -i '/^CONFIG_DVB_USB_DIBUSB_MC=/d' config
sed -i '/^CONFIG_DVB_USB_DIGITV=/d' config
sed -i '/^CONFIG_DVB_USB_DTT200U=/d' config
sed -i '/^CONFIG_DVB_USB_DTV5100=/d' config
sed -i '/^CONFIG_DVB_USB_DW2102=/d' config
sed -i '/^CONFIG_DVB_USB_GP8PSK=/d' config
sed -i '/^CONFIG_DVB_USB_M920X=/d' config
sed -i '/^CONFIG_DVB_USB_NOVA_T_USB2=/d' config
sed -i '/^CONFIG_DVB_USB_OPERA1=/d' config
sed -i '/^CONFIG_DVB_USB_PCTV452E=/d' config
sed -i '/^CONFIG_DVB_USB_TECHNISAT_USB2=/d' config
sed -i '/^CONFIG_DVB_USB_TTUSB2=/d' config
sed -i '/^CONFIG_DVB_USB_UMT_010=/d' config
sed -i '/^CONFIG_DVB_USB_VP702X=/d' config
sed -i '/^CONFIG_DVB_USB_VP7045=/d' config
sed -i '/^CONFIG_DVB_TTUSB_BUDGET=/d' config
sed -i '/^CONFIG_DVB_TTUSB_DEC=/d' config
sed -i '/^CONFIG_VIDEO_EM28XX_DVB=/d' config
sed -i '/^CONFIG_DVB_BT8XX=/d' config
sed -i '/^CONFIG_VIDEO_CX88_DVB=/d' config
sed -i '/^CONFIG_VIDEO_SAA7134_DVB=/d' config
sed -i '/^CONFIG_DVB_B2C2_FLEXCOP_PCI=/d' config
# CONFIG_DVB_B2C2_FLEXCOP_PCI_DEBUG is not set
sed -i '/^CONFIG_DVB_DDBRIDGE=/d' config
# CONFIG_DVB_DDBRIDGE_MSIENABLE is not set
sed -i '/^CONFIG_DVB_DM1105=/d' config
sed -i '/^CONFIG_DVB_MANTIS=/d' config
sed -i '/^CONFIG_DVB_HOPPER=/d' config
# CONFIG_DVB_NETUP_UNIDVB is not set
sed -i '/^CONFIG_DVB_NGENE=/d' config
sed -i '/^CONFIG_DVB_PLUTO2=/d' config
sed -i '/^CONFIG_DVB_PT1=/d' config
sed -i '/^CONFIG_DVB_PT3=/d' config
sed -i '/^CONFIG_DVB_SMIPCIE=/d' config
# CONFIG_DVB_BUDGET_CORE is not set
# CONFIG_DVB_PLATFORM_DRIVERS is not set
# MMC/SDIO DVB adapters
# CONFIG_DVB_TEST_DRIVERS is not set
sed -i '/^CONFIG_DVB_B2C2_FLEXCOP=/d' config
sed -i '/^CONFIG_VIDEOBUF2_DVB=/d' config
# Customise DVB Frontends
sed -i '/^CONFIG_DVB_M88DS3103=/d' config
sed -i '/^CONFIG_DVB_MXL5XX=/d' config
sed -i '/^CONFIG_DVB_STB0899=/d' config
sed -i '/^CONFIG_DVB_STB6100=/d' config
sed -i '/^CONFIG_DVB_STV090x=/d' config
sed -i '/^CONFIG_DVB_STV0910=/d' config
sed -i '/^CONFIG_DVB_STV6110x=/d' config
sed -i '/^CONFIG_DVB_STV6111=/d' config
sed -i '/^CONFIG_DVB_DRXK=/d' config
sed -i '/^CONFIG_DVB_MN88472=/d' config
sed -i '/^CONFIG_DVB_MN88473=/d' config
sed -i '/^CONFIG_DVB_SI2165=/d' config
sed -i '/^CONFIG_DVB_TDA18271C2DD=/d' config
# DVB-S (satellite) frontends
sed -i '/^CONFIG_DVB_CX24110=/d' config
sed -i '/^CONFIG_DVB_CX24116=/d' config
sed -i '/^CONFIG_DVB_CX24117=/d' config
sed -i '/^CONFIG_DVB_CX24120=/d' config
sed -i '/^CONFIG_DVB_CX24123=/d' config
sed -i '/^CONFIG_DVB_DS3000=/d' config
sed -i '/^CONFIG_DVB_MB86A16=/d' config
sed -i '/^CONFIG_DVB_MT312=/d' config
sed -i '/^CONFIG_DVB_S5H1420=/d' config
sed -i '/^CONFIG_DVB_SI21XX=/d' config
sed -i '/^CONFIG_DVB_STB6000=/d' config
sed -i '/^CONFIG_DVB_STV0288=/d' config
sed -i '/^CONFIG_DVB_STV0299=/d' config
sed -i '/^CONFIG_DVB_STV0900=/d' config
sed -i '/^CONFIG_DVB_STV6110=/d' config
sed -i '/^CONFIG_DVB_TDA10071=/d' config
sed -i '/^CONFIG_DVB_TDA10086=/d' config
sed -i '/^CONFIG_DVB_TDA8083=/d' config
sed -i '/^CONFIG_DVB_TDA8261=/d' config
sed -i '/^CONFIG_DVB_TDA826X=/d' config
sed -i '/^CONFIG_DVB_TS2020=/d' config
sed -i '/^CONFIG_DVB_TUA6100=/d' config
sed -i '/^CONFIG_DVB_TUNER_CX24113=/d' config
sed -i '/^CONFIG_DVB_TUNER_ITD1000=/d' config
sed -i '/^CONFIG_DVB_VES1X93=/d' config
sed -i '/^CONFIG_DVB_ZL10036=/d' config
sed -i '/^CONFIG_DVB_ZL10039=/d' config
# DVB-T (terrestrial) frontends
sed -i '/^CONFIG_DVB_AF9013=/d' config
sed -i '/^CONFIG_DVB_AS102_FE=/d' config
sed -i '/^CONFIG_DVB_CX22700=/d' config
sed -i '/^CONFIG_DVB_CX22702=/d' config
sed -i '/^CONFIG_DVB_CXD2820R=/d' config
sed -i '/^CONFIG_DVB_CXD2841ER=/d' config
sed -i '/^CONFIG_DVB_DIB3000MB=/d' config
sed -i '/^CONFIG_DVB_DIB3000MC=/d' config
sed -i '/^CONFIG_DVB_DIB7000M=/d' config
sed -i '/^CONFIG_DVB_DIB7000P=/d' config
# CONFIG_DVB_DIB9000 is not set
sed -i '/^CONFIG_DVB_DRXD=/d' config
sed -i '/^CONFIG_DVB_EC100=/d' config
sed -i '/^CONFIG_DVB_GP8PSK_FE=/d' config
sed -i '/^CONFIG_DVB_L64781=/d' config
sed -i '/^CONFIG_DVB_MT352=/d' config
sed -i '/^CONFIG_DVB_NXT6000=/d' config
sed -i '/^CONFIG_DVB_RTL2830=/d' config
sed -i '/^CONFIG_DVB_RTL2832=/d' config
sed -i '/^CONFIG_DVB_RTL2832_SDR=/d' config
# CONFIG_DVB_S5H1432 is not set
sed -i '/^CONFIG_DVB_SI2168=/d' config
sed -i '/^CONFIG_DVB_SP887X=/d' config
sed -i '/^CONFIG_DVB_STV0367=/d' config
sed -i '/^CONFIG_DVB_TDA10048=/d' config
sed -i '/^CONFIG_DVB_TDA1004X=/d' config
sed -i '/^CONFIG_DVB_ZD1301_DEMOD=/d' config
sed -i '/^CONFIG_DVB_ZL10353=/d' config
# CONFIG_DVB_CXD2880 is not set
# DVB-C (cable) frontends
sed -i '/^CONFIG_DVB_STV0297=/d' config
sed -i '/^CONFIG_DVB_TDA10021=/d' config
sed -i '/^CONFIG_DVB_TDA10023=/d' config
sed -i '/^CONFIG_DVB_VES1820=/d' config
sed -i '/^CONFIG_DVB_AU8522=/d' config
sed -i '/^CONFIG_DVB_AU8522_DTV=/d' config
sed -i '/^CONFIG_DVB_AU8522_V4L=/d' config
sed -i '/^CONFIG_DVB_BCM3510=/d' config
sed -i '/^CONFIG_DVB_LG2160=/d' config
sed -i '/^CONFIG_DVB_LGDT3305=/d' config
sed -i '/^CONFIG_DVB_LGDT3306A=/d' config
sed -i '/^CONFIG_DVB_LGDT330X=/d' config
sed -i '/^CONFIG_DVB_MXL692=/d' config
sed -i '/^CONFIG_DVB_NXT200X=/d' config
sed -i '/^CONFIG_DVB_OR51132=/d' config
sed -i '/^CONFIG_DVB_OR51211=/d' config
sed -i '/^CONFIG_DVB_S5H1409=/d' config
sed -i '/^CONFIG_DVB_S5H1411=/d' config
sed -i '/^CONFIG_DVB_DIB8000=/d' config
sed -i '/^CONFIG_DVB_MB86A20S=/d' config
sed -i '/^CONFIG_DVB_S921=/d' config
# CONFIG_DVB_MN88443X is not set
sed -i '/^CONFIG_DVB_TC90522=/d' config
sed -i '/^CONFIG_DVB_PLL=/d' config
sed -i '/^CONFIG_DVB_TUNER_DIB0070=/d' config
sed -i '/^CONFIG_DVB_TUNER_DIB0090=/d' config
# SEC control devices for DVB-S
sed -i '/^CONFIG_DVB_A8293=/d' config
sed -i '/^CONFIG_DVB_AF9033=/d' config
# CONFIG_DVB_ASCOT2E is not set
sed -i '/^CONFIG_DVB_ATBM8830=/d' config
# CONFIG_DVB_HELENE is not set
# CONFIG_DVB_HORUS3A is not set
sed -i '/^CONFIG_DVB_ISL6405=/d' config
sed -i '/^CONFIG_DVB_ISL6421=/d' config
sed -i '/^CONFIG_DVB_ISL6423=/d' config
sed -i '/^CONFIG_DVB_IX2505V=/d' config
# CONFIG_DVB_LGS8GL5 is not set
sed -i '/^CONFIG_DVB_LGS8GXX=/d' config
sed -i '/^CONFIG_DVB_LNBH25=/d' config
# CONFIG_DVB_LNBH29 is not set
sed -i '/^CONFIG_DVB_LNBP21=/d' config
sed -i '/^CONFIG_DVB_LNBP22=/d' config
sed -i '/^CONFIG_DVB_M88RS2000=/d' config
sed -i '/^CONFIG_DVB_TDA665x=/d' config
sed -i '/^CONFIG_DVB_DRX39XYJ=/d' config
sed -i '/^CONFIG_DVB_CXD2099=/d' config
sed -i '/^CONFIG_DVB_SP2=/d' config
# end of Customise DVB Frontends
sed -i '/^CONFIG_DVB_DUMMY_FE=/d' config
# CONFIG_DVB_AV7110 is not set



############### Net Vendor ####################
sed -i '/^CONFIG_NET_VENDOR_3COM=/d' config
sed -i '/^CONFIG_NET_VENDOR_ACTIONS=/d' config
sed -i '/^CONFIG_NET_VENDOR_ADAPTEC=/d' config
sed -i '/^CONFIG_NET_VENDOR_AGERE=/d' config
sed -i '/^CONFIG_NET_VENDOR_ALACRITECH=/d' config
sed -i '/^CONFIG_NET_VENDOR_AMAZON=/d' config
sed -i '/^CONFIG_NET_VENDOR_AMD=/d' config
sed -i '/^CONFIG_NET_VENDOR_AQUANTIA=/d' config
sed -i '/^CONFIG_NET_VENDOR_ATHEROS=/d' config
sed -i '/^CONFIG_NET_VENDOR_BROADCOM=/d' config
sed -i '/^CONFIG_NET_VENDOR_CADENCE=/d' config
sed -i '/^CONFIG_NET_VENDOR_CAVIUM=/d' config
sed -i '/^CONFIG_NET_VENDOR_CHELSIO=/d' config
sed -i '/^CONFIG_NET_VENDOR_CISCO=/d' config
sed -i '/^CONFIG_NET_VENDOR_GOOGLE=/d' config
sed -i '/^CONFIG_NET_VENDOR_HISILICON=/d' config
sed -i '/^CONFIG_NET_VENDOR_HUAWEI=/d' config
sed -i '/^CONFIG_NET_VENDOR_INTEL=/d' config
sed -i '/^CONFIG_NET_VENDOR_MARVELL=/d' config
sed -i '/^CONFIG_NET_VENDOR_MEDIATEK=/d' config
sed -i '/^CONFIG_NET_VENDOR_MELLANOX=/d' config
sed -i '/^CONFIG_NET_VENDOR_META=/d' config
sed -i '/^CONFIG_NET_VENDOR_MICREL=/d' config
sed -i '/^CONFIG_NET_VENDOR_MICROCHIP=/d' config
sed -i '/^CONFIG_NET_VENDOR_MICROSEMI=/d' config
sed -i '/^CONFIG_NET_VENDOR_MICROSOFT=/d' config
sed -i '/^CONFIG_NET_VENDOR_MYRI=/d' config
sed -i '/^CONFIG_NET_VENDOR_NVIDIA=/d' config
sed -i '/^CONFIG_NET_VENDOR_PENSANDO=/d' config
sed -i '/^CONFIG_NET_VENDOR_QLOGIC=/d' config
sed -i '/^CONFIG_NET_VENDOR_QUALCOMM=/d' config
sed -i '/^CONFIG_NET_VENDOR_RENESAS=/d' config
sed -i '/^CONFIG_NET_VENDOR_ROCKER=/d' config
sed -i '/^CONFIG_NET_VENDOR_SAMSUNG=/d' config
sed -i '/^CONFIG_NET_VENDOR_SOLARFLARE=/d' config
sed -i '/^CONFIG_NET_VENDOR_SOCIONEXT=/d' config
sed -i '/^CONFIG_NET_VENDOR_SUN=/d' config
sed -i '/^CONFIG_NET_VENDOR_TEHUTI=/d' config
sed -i '/^CONFIG_NET_VENDOR_WANGXUN=/d' config
sed -i '/^CONFIG_NET_VENDOR_WIZNET=/d' config
sed -i '/^CONFIG_NET_VENDOR_XILINX=/d' config
sed -i '/^CONFIG_NET_VENDOR_LITEX=/d' config
sed -i '/^CONFIG_NET_VENDOR_8390=/d' config
sed -i '/^CONFIG_NET_VENDOR_ADI=/d' config
sed -i '/^CONFIG_NET_VENDOR_NI=/d' config
sed -i '/^CONFIG_NET_VENDOR_NATSEMI=/d' config
sed -i '/^CONFIG_NET_VENDOR_NETERION=/d' config
sed -i '/^CONFIG_NET_VENDOR_NETRONOME=/d' config
sed -i '/^CONFIG_NET_VENDOR_OKI=/d' config
sed -i '/^CONFIG_NET_VENDOR_RDC=/d' config
sed -i '/^CONFIG_NET_VENDOR_VIA=/d' config
sed -i '/^CONFIG_NET_VENDOR_VERTEXCOM=/d' config
sed -i '/^CONFIG_NET_VENDOR_ARC=/d' config
sed -i '/^CONFIG_NET_VENDOR_ALLWINNER=/d' config
sed -i '/^CONFIG_NET_VENDOR_ALTEON=/d' config
sed -i '/^CONFIG_NET_VENDOR_DEC=/d' config
sed -i '/^CONFIG_NET_VENDOR_DLINK=/d' config
sed -i '/^CONFIG_NET_VENDOR_EMULEX=/d' config
sed -i '/^CONFIG_NET_VENDOR_ENGLEDER=/d' config
sed -i '/^CONFIG_NET_VENDOR_EZCHIP=/d' config
sed -i '/^CONFIG_NET_VENDOR_FREESCALE=/d' config
sed -i '/^CONFIG_NET_VENDOR_FUNGIBLE=/d' config
sed -i '/^CONFIG_NET_VENDOR_I825XX=/d' config
sed -i '/^CONFIG_NET_VENDOR_PACKET_ENGINES=/d' config
sed -i '/^CONFIG_NET_VENDOR_CORTINA=/d' config
sed -i '/^CONFIG_NET_VENDOR_DAVICOM=/d' config
sed -i '/^CONFIG_NET_VENDOR_SEEQ=/d' config
sed -i '/^CONFIG_NET_VENDOR_SILAN=/d' config
sed -i '/^CONFIG_NET_VENDOR_SIS=/d' config
sed -i '/^CONFIG_NET_VENDOR_SMSC=/d' config
sed -i '/^CONFIG_NET_VENDOR_BROCADE=/d' config
sed -i '/^CONFIG_NET_VENDOR_TI=/d' config
sed -i '/^CONFIG_AMD_XGBE=/d' config
sed -i '/^CONFIG_NET_XGENE=/d' config
sed -i '/^CONFIG_NET_VENDOR_ASIX=/d' config

sed -i '/^CONFIG_WLAN_VENDOR_INTEL=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_INTERSIL=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_MARVELL=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_MEDIATEK=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_RALINK=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_TI=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_ZYDAS=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_QUANTENNA=/d' config

#
# Partition Types
#
sed -i '/^CONFIG_AIX_PARTITION=/d' config
sed -i '/^CONFIG_OSF_PARTITION=/d' config
sed -i '/^CONFIG_AMIGA_PARTITION=/d' config
sed -i '/^CONFIG_MINIX_SUBPARTITION=/d' config
sed -i '/^CONFIG_SOLARIS_X86_PARTITION=/d' config
sed -i '/^CONFIG_UNIXWARE_DISKLABEL=/d' config
sed -i '/^CONFIG_SGI_PARTITION=/d' config
sed -i '/^CONFIG_SUN_PARTITION=/d' config
sed -i '/^CONFIG_KARMA_PARTITION=/d' config
# end of Partition Types

#
# SCSI DEVICE
#
sed -i '/^CONFIG_SCSI_BNX2X_FCOE=/d' config
sed -i '/^CONFIG_SCSI_HPSA=/d' config
sed -i '/^CONFIG_SCSI_MVSAS=/d' config
sed -i '/^CONFIG_SCSI_MVSAS_TASKLET=/d' config
sed -i '/^CONFIG_SCSI_MVUMI=/d' config
sed -i '/^CONFIG_SCSI_ARCMSR=/d' config
sed -i '/^CONFIG_SCSI_ESAS2R=/d' config
sed -i '/^CONFIG_MEGARAID_NEWGEN=/d' config
sed -i '/^CONFIG_MEGARAID_MM=/d' config
sed -i '/^CONFIG_MEGARAID_MAILBOX=/d' config
sed -i '/^CONFIG_MEGARAID_LEGACY=/d' config
sed -i '/^CONFIG_MEGARAID_SAS=/d' config
sed -i '/^CONFIG_SCSI_MPT3SAS=/d' config
sed -i '/^CONFIG_SCSI_MPT2SAS_MAX_SGE=16/d' config
sed -i '/^CONFIG_SCSI_MPT3SAS_MAX_SGE=16/d' config
sed -i '/^CONFIG_SCSI_HPTIOP=/d' config
sed -i '/^CONFIG_LIBFC=/d' config
sed -i '/^CONFIG_LIBFCOE=/d' config
sed -i '/^CONFIG_FCOE=/d' config
sed -i '/^CONFIG_SCSI_SNIC=/d' config
sed -i '/^CONFIG_SCSI_DMX3191D=/d' config
sed -i '/^CONFIG_SCSI_INITIO=/d' config
sed -i '/^CONFIG_SCSI_INIA100=/d' config
sed -i '/^CONFIG_SCSI_STEX=/d' config
sed -i '/^CONFIG_SCSI_SYM53C8XX_2=/d' config
sed -i '/^CONFIG_SCSI_IPR=/d' config
sed -i '/^CONFIG_SCSI_QLOGIC_1280=/d' config
sed -i '/^CONFIG_SCSI_QLA_FC=/d' config
sed -i '/^CONFIG_TCM_QLA2XXX=/d' config
sed -i '/^CONFIG_SCSI_DC395x=/d' config
sed -i '/^CONFIG_SCSI_AM53C974=/d' config
sed -i '/^CONFIG_SCSI_WD719X=/d' config
sed -i '/^CONFIG_SCSI_DEBUG=/d' config
sed -i '/^CONFIG_SCSI_PMCRAID=/d' config
sed -i '/^CONFIG_SCSI_VIRTIO=/d' config
sed -i '/^CONFIG_SCSI_CHELSIO_FCOE=/d' config
sed -i '/^CONFIG_SCSI_DH=/d' config
# end of SCSI device support

#
# Controllers with non-SFF native interface
#
sed -i '/^CONFIG_SATA_INIC162X=/d' config
sed -i '/^CONFIG_SATA_ACARD_AHCI=/d' config
sed -i '/^CONFIG_SATA_SIL24=/d' config
sed -i '/^CONFIG_PDC_ADMA=/d' config
sed -i '/^CONFIG_SATA_QSTOR=/d' config
sed -i '/^CONFIG_SATA_SX4=/d' config

#
# MII PHY device drivers
#
sed -i '/^CONFIG_AMD_PHY=/d' config
sed -i '/^CONFIG_CICADA_PHY=/d' config
sed -i '/^CONFIG_DAVICOM_PHY=/d' config
sed -i '/^CONFIG_ICPLUS_PHY=/d' config
sed -i '/^CONFIG_LXT_PHY=/d' config
sed -i '/^CONFIG_MICREL_PHY=/d' config
sed -i '/^CONFIG_NATIONAL_PHY=/d' config
sed -i '/^CONFIG_AT803X_PHY=/d' config
sed -i '/^CONFIG_QSEMI_PHY=/d' config
sed -i '/^CONFIG_SMSC_PHY=/d' config
sed -i '/^CONFIG_STE10XP=/d' config
sed -i '/^CONFIG_MOTORCOMM_PHY=m/d' config
#
# WLAN PHY device drivers
#
sed -i '/^CONFIG_WLAN_VENDOR_MICROCHIP=/d' config
sed -i '/^CONFIG_WLAN_VENDOR_PURELIFI=/d' config
sed -i '/^CONFIG_WWAN=/d' config
sed -i '/^CONFIG_INPUT_JOYSTICK=/d' config
sed -i '/^CONFIG_INPUT_E3X0_BUTTON=/d' config
sed -i '/^CONFIG_INPUT_MMA8450=/d' config
sed -i '/^CONFIG_INPUT_ATI_REMOTE2=/d' config
sed -i '/^CONFIG_INPUT_KEYSPAN_REMOTE=/d' config
sed -i '/^CONFIG_INPUT_KXTJ9=/d' config
sed -i '/^CONFIG_INPUT_POWERMATE=/d' config
sed -i '/^CONFIG_INPUT_YEALINK=/d' config
sed -i '/^CONFIG_INPUT_AXP20X_PEK=/d' config
sed -i '/^CONFIG_INPUT_CMA3000=/d' config

sed -i '/^CONFIG_W1=/d' config

#
# Native drivers
#
sed -i '/^CONFIG_SENSORS_AD7414=/d' config
sed -i '/^CONFIG_SENSORS_AD7418=/d' config
sed -i '/^CONFIG_SENSORS_ADM1025=/d' config
sed -i '/^CONFIG_SENSORS_ADM1026=/d' config
sed -i '/^CONFIG_SENSORS_ADM1029=/d' config
sed -i '/^CONFIG_SENSORS_ADM1031=/d' config
sed -i '/^CONFIG_SENSORS_ADM9240=/d' config
sed -i '/^CONFIG_SENSORS_ADT7X10=/d' config
sed -i '/^CONFIG_SENSORS_ADT7410=/d' config
sed -i '/^CONFIG_SENSORS_ADT7411=/d' config
sed -i '/^CONFIG_SENSORS_ADT7462=/d' config
sed -i '/^CONFIG_SENSORS_ADT7470=/d' config
sed -i '/^CONFIG_SENSORS_ADT7475=/d' config
sed -i '/^CONFIG_SENSORS_ASC7621=/d' config
sed -i '/^# CONFIG_SENSORS_ARM_SCMI=m/d' config
# CONFIG_SENSORS_ARM_SCPI=m/d' config
sed -i '/^CONFIG_SENSORS_ATXP1=/d' config
sed -i '/^CONFIG_SENSORS_DRIVETEMP=/d' config
sed -i '/^CONFIG_SENSORS_DS620=/d' config
sed -i '/^CONFIG_SENSORS_DS1621=/d' config
sed -i '/^CONFIG_SENSORS_F71805F=/d' config
sed -i '/^CONFIG_SENSORS_F71882FG=/d' config
sed -i '/^CONFIG_SENSORS_F75375S=/d' config
sed -i '/^CONFIG_SENSORS_GL518SM=/d' config
sed -i '/^CONFIG_SENSORS_GL520SM=/d' config
sed -i '/^CONFIG_SENSORS_G760A=/d' config
sed -i '/^CONFIG_SENSORS_G762=/d' config
# CONFIG_SENSORS_GPIO_FAN=m/d' config
sed -i '/^CONFIG_SENSORS_IBMAEM=/d' config
sed -i '/^CONFIG_SENSORS_IBMPEX=/d' config
# CONFIG_SENSORS_IIO_HWMON=m/d' config
sed -i '/^CONFIG_SENSORS_IT87=/d' config
sed -i '/^CONFIG_SENSORS_JC42=/d' config
sed -i '/^CONFIG_SENSORS_POWR1220=/d' config
sed -i '/^CONFIG_SENSORS_LINEAGE=/d' config
sed -i '/^CONFIG_SENSORS_LTC2945=/d' config
sed -i '/^CONFIG_SENSORS_LTC4151=/d' config
sed -i '/^CONFIG_SENSORS_LTC4215=/d' config
sed -i '/^CONFIG_SENSORS_LTC4222=/d' config
sed -i '/^CONFIG_SENSORS_LTC4245=/d' config
sed -i '/^CONFIG_SENSORS_LTC4260=/d' config
sed -i '/^CONFIG_SENSORS_LTC4261=/d' config
sed -i '/^CONFIG_SENSORS_MAX16065=/d' config
sed -i '/^CONFIG_SENSORS_MAX1619=/d' config
sed -i '/^CONFIG_SENSORS_MAX1668=/d' config
sed -i '/^CONFIG_SENSORS_MAX197=/d' config
sed -i '/^CONFIG_SENSORS_MAX6639=/d' config
sed -i '/^CONFIG_SENSORS_MAX6650=/d' config
sed -i '/^CONFIG_SENSORS_MAX6697=/d' config
sed -i '/^CONFIG_SENSORS_MCP3021=/d' config
sed -i '/^CONFIG_SENSORS_LM63=/d' config
sed -i '/^CONFIG_SENSORS_LM73=/d' config
sed -i '/^CONFIG_SENSORS_LM75=/d' config
sed -i '/^CONFIG_SENSORS_LM77=/d' config
sed -i '/^CONFIG_SENSORS_LM78=/d' config
sed -i '/^CONFIG_SENSORS_LM80=/d' config
sed -i '/^CONFIG_SENSORS_LM83=/d' config
sed -i '/^CONFIG_SENSORS_LM85=/d' config
sed -i '/^CONFIG_SENSORS_LM87=/d' config
sed -i '/^CONFIG_SENSORS_LM90=/d' config
sed -i '/^CONFIG_SENSORS_LM92=/d' config
sed -i '/^CONFIG_SENSORS_LM93=/d' config
sed -i '/^CONFIG_SENSORS_LM95234=/d' config
sed -i '/^CONFIG_SENSORS_LM95241=/d' config
sed -i '/^CONFIG_SENSORS_LM95245=/d' config
sed -i '/^CONFIG_SENSORS_PC87360=/d' config
sed -i '/^CONFIG_SENSORS_PC87427=/d' config
sed -i '/^CONFIG_SENSORS_NTC_THERMISTOR=/d' config
sed -i '/^CONFIG_SENSORS_NCT6683=/d' config
sed -i '/^CONFIG_SENSORS_NCT6775_CORE=/d' config
sed -i '/^CONFIG_SENSORS_NCT6775=/d' config
sed -i '/^CONFIG_SENSORS_NCT7802=/d' config
sed -i '/^CONFIG_SENSORS_NCT7904=/d' config
sed -i '/^CONFIG_SENSORS_PCF8591=/d' config
sed -i '/^CONFIG_PMBUS=/d' config
sed -i '/^CONFIG_SENSORS_PMBUS=/d' config
sed -i '/^CONFIG_SENSORS_ADM1275=/d' config
sed -i '/^CONFIG_SENSORS_LM25066=/d' config
sed -i '/^CONFIG_SENSORS_LTC2978=/d' config
sed -i '/^CONFIG_SENSORS_MAX16064=/d' config
sed -i '/^CONFIG_SENSORS_MAX34440=/d' config
sed -i '/^CONFIG_SENSORS_MAX8688=/d' config
sed -i '/^CONFIG_SENSORS_TPS40422=/d' config
sed -i '/^CONFIG_SENSORS_UCD9000=/d' config
sed -i '/^CONFIG_SENSORS_UCD9200=/d' config
sed -i '/^CONFIG_SENSORS_ZL6100=/d' config
sed -i '/^CONFIG_SENSORS_SHT15=/d' config
sed -i '/^CONFIG_SENSORS_SHT21=/d' config
sed -i '/^CONFIG_SENSORS_SHT3x=/d' config
sed -i '/^CONFIG_SENSORS_SHTC1=/d' config
sed -i '/^CONFIG_SENSORS_SIS5595=/d' config
sed -i '/^CONFIG_SENSORS_DME1737=/d' config
sed -i '/^CONFIG_SENSORS_EMC1403=/d' config
sed -i '/^CONFIG_SENSORS_EMC6W201=/d' config
sed -i '/^CONFIG_SENSORS_SMSC47M1=/d' config
sed -i '/^CONFIG_SENSORS_SMSC47M192=/d' config
sed -i '/^CONFIG_SENSORS_SMSC47B397=/d' config
sed -i '/^CONFIG_SENSORS_SCH56XX_COMMON=/d' config
sed -i '/^CONFIG_SENSORS_SCH5627=/d' config
sed -i '/^CONFIG_SENSORS_SCH5636=/d' config
sed -i '/^CONFIG_SENSORS_ADC128D818=/d' config
sed -i '/^CONFIG_SENSORS_ADS7828=/d' config
sed -i '/^CONFIG_SENSORS_AMC6821=/d' config
sed -i '/^CONFIG_SENSORS_INA209=/d' config
sed -i '/^CONFIG_SENSORS_INA2XX=/d' config
sed -i '/^CONFIG_SENSORS_INA3221=/d' config
sed -i '/^CONFIG_SENSORS_TC74=/d' config
sed -i '/^CONFIG_SENSORS_THMC50=/d' config
sed -i '/^CONFIG_SENSORS_TMP102=/d' config
sed -i '/^CONFIG_SENSORS_TMP103=/d' config
sed -i '/^CONFIG_SENSORS_TMP108=/d' config
sed -i '/^CONFIG_SENSORS_TMP401=/d' config
sed -i '/^CONFIG_SENSORS_TMP421=/d' config
sed -i '/^CONFIG_SENSORS_VEXPRESS=/d' config
sed -i '/^CONFIG_SENSORS_VIA686A=/d' config
sed -i '/^CONFIG_SENSORS_VT1211=/d' config
sed -i '/^CONFIG_SENSORS_VT8231=/d' config
sed -i '/^CONFIG_SENSORS_W83781D=/d' config
sed -i '/^CONFIG_SENSORS_W83791D=/d' config
sed -i '/^CONFIG_SENSORS_W83792D=/d' config
sed -i '/^CONFIG_SENSORS_W83793=/d' config
sed -i '/^CONFIG_SENSORS_W83795=/d' config
sed -i '/^CONFIG_SENSORS_W83L785TS=/d' config
sed -i '/^CONFIG_SENSORS_W83L786NG=/d' config
sed -i '/^CONFIG_SENSORS_W83627HF=/d' config
sed -i '/^CONFIG_SENSORS_W83627EHF=/d' config
sed -i '/^CONFIG_MAX77620_THERMAL=/d' config

#------------------------------------------

#
# USB-based Watchdog Cards
#
sed -i '/^CONFIG_USBPCWATCHDOG=/d' config
sed -i '/^CONFIG_SSB_POSSIBLE=/d' config
sed -i '/^CONFIG_SSB=/d' config
sed -i '/^CONFIG_SSB_SPROM=/d' config
sed -i '/^CONFIG_SSB_BLOCKIO=/d' config
sed -i '/^CONFIG_SSB_PCIHOST_POSSIBLE=/d' config
sed -i '/^CONFIG_SSB_PCIHOST=/d' config
sed -i '/^CONFIG_SSB_B43_PCI_BRIDGE=/d' config
sed -i '/^CONFIG_SSB_SDIOHOST_POSSIBLE=/d' config
sed -i '/^CONFIG_SSB_SDIOHOST=/d' config
sed -i '/^CONFIG_SSB_DRIVER_PCICORE_POSSIBLE=/d' config
sed -i '/^CONFIG_SSB_DRIVER_PCICORE=/d' config
sed -i '/^CONFIG_SSB_DRIVER_GPIO=/d' config
sed -i '/^CONFIG_BCMA_POSSIBLE=/d' config
sed -i '/^CONFIG_BCMA=/d' config
sed -i '/^CONFIG_BCMA_BLOCKIO=/d' config
sed -i '/^CONFIG_BCMA_HOST_PCI_POSSIBLE=/d' config
sed -i '/^CONFIG_BCMA_HOST_PCI=/d' config
sed -i '/^CONFIG_BCMA_HOST_SOC=/d' config
sed -i '/^CONFIG_BCMA_DRIVER_PCI=/d' config
sed -i '/^CONFIG_BCMA_DRIVER_GMAC_CMN=/d' config
sed -i '/^CONFIG_BCMA_DRIVER_GPIO=/d' config
sed -i '/^CONFIG_BCMA_DEBUG=/d' config

# 
# Multifunction device drivers
#
sed -i '/^CONFIG_MFD_AS3722=/d' config
sed -i '/^CONFIG_MFD_AXP20X=/d' config
sed -i '/^CONFIG_MFD_AXP20X_I2C=/d' config
sed -i '/^CONFIG_MFD_MAX77620=/d' config
sed -i '/^CONFIG_MFD_MT6360=/d' config
sed -i '/^CONFIG_MFD_MT6397=/d' config
sed -i '/^CONFIG_MFD_VIPERBOARD=/d' config
sed -i '/^CONFIG_MFD_SM501=/d' config
sed -i '/^CONFIG_MFD_SM501_GPIO=/d' config
sed -i '/^CONFIG_MFD_PALMAS=/d' config
sed -i '/^CONFIG_MFD_TPS65090=/d' config
sed -i '/^CONFIG_MFD_TPS6586X=/d' config
sed -i '/^CONFIG_MFD_VX855=/d' config
sed -i '/^CONFIG_MFD_WM8994=/d' config
sed -i '/^CONFIG_MFD_ROHM_BD718XX=/d' config
sed -i '/^CONFIG_MFD_WCD934X=/d' config
sed -i '/^CONFIG_MFD_VEXPRESS_SYSREG=/d' config

sed -i '/^CONFIG_REGULATOR_AS3722=/d' config
sed -i '/^CONFIG_REGULATOR_AXP20X=/d' config
sed -i '/^CONFIG_REGULATOR_BD718XX=/d' config
sed -i '/^CONFIG_REGULATOR_DA9211=/d' config
sed -i '/^CONFIG_REGULATOR_MAX77620=/d' config
sed -i '/^CONFIG_REGULATOR_MAX8973=/d' config
sed -i '/^CONFIG_REGULATOR_MP8859=/d' config
sed -i '/^CONFIG_REGULATOR_MT6311=/d' config
sed -i '/^CONFIG_REGULATOR_MT6315=/d' config
sed -i '/^CONFIG_REGULATOR_MT6358=/d' config
sed -i '/^CONFIG_REGULATOR_MT6359=/d' config
sed -i '/^CONFIG_REGULATOR_MT6360=/d' config
sed -i '/^CONFIG_REGULATOR_MT6397=/d' config
sed -i '/^CONFIG_REGULATOR_PALMAS=/d' config
sed -i '/^CONFIG_REGULATOR_PCA9450=/d' config
sed -i '/^CONFIG_REGULATOR_PF8X00=/d' config
sed -i '/^CONFIG_REGULATOR_PFUZE100=/d' config
sed -i '/^CONFIG_REGULATOR_ROHM=/d' config
sed -i '/^CONFIG_REGULATOR_TPS51632=/d' config
sed -i '/^CONFIG_REGULATOR_TPS62360=/d' config
sed -i '/^CONFIG_REGULATOR_TPS65132=/d' config
sed -i '/^CONFIG_REGULATOR_TPS6586X=/d' config

sed -i '/^CONFIG_RC_CORE=/d' config

sed -i '/^CONFIG_MEDIA_CEC_SUPPORT=/d' config
sed -i '/^CONFIG_MEDIA_SUBDRV_AUTOSELECT=/d' config

sed -i '/^CONFIG_MEDIA_ANALOG_TV_SUPPORT=/d' config
sed -i '/^CONFIG_MEDIA_DIGITAL_TV_SUPPORT=/d' config
sed -i '/^CONFIG_MEDIA_RADIO_SUPPORT=/d' config
sed -i '/^CONFIG_MEDIA_SDR_SUPPORT=/d' config
sed -i '/^CONFIG_MEDIA_TEST_SUPPORT=/d' config
sed -i '/^CONFIG_VIDEO_TUNER=/d' config
sed -i '/^CONFIG_USB_GSPCA=/d' config

sed -i '/^CONFIG_VIDEO_GO7007=/d' config
sed -i '/^CONFIG_VIDEO_HDPVR=/d' config
sed -i '/^CONFIG_VIDEO_CX231XX=/d' config
sed -i '/^CONFIG_VIDEO_STK1160=/d' config
sed -i '/^CONFIG_VIDEO_EM28XX=/d' config
sed -i '/^CONFIG_USB_AIRSPY=/d' config
sed -i '/^CONFIG_USB_HACKRF=/d' config
sed -i '/^CONFIG_MEDIA_PCI_SUPPORT=/d' config

sed -i '/^CONFIG_VIDEO_SOLO6X10=/d' config
sed -i '/^CONFIG_VIDEO_TW68=/d' config

sed -i '/^CONFIG_VIDEO_DT3155=/d' config
sed -i '/^CONFIG_VIDEO_IVTV=/d' config
sed -i '/^CONFIG_VIDEO_BT848=/d' config
sed -i '/^CONFIG_VIDEO_CX25821=/d' config
sed -i '/^CONFIG_VIDEO_CX88=/d' config
sed -i '/^CONFIG_VIDEO_SAA7134=/d' config

sed -i '/^CONFIG_IPU_BRIDGE=/d' config
sed -i '/^CONFIG_RADIO_ADAPTERS=/d' config

sed -i '/^CONFIG_VIDEO_MEM2MEM_DEINTERLACE=/d' config
sed -i '/^CONFIG_VIDEO_MUX=/d' config

sed -i '/^CONFIG_VIDEO_IR_I2C=/d' config

#  Raspberry Piの標準カメラ
sed -i '/^CONFIG_VIDEO_CAMERA_SENSOR=/d' config
# CONFIG_VIDEO_IMX219=m/d' config

sed -i '/^CONFIG_RADIO_MAXIRADIO=/d' config
sed -i '/^CONFIG_RADIO_SAA7706H=/d' config
sed -i '/^CONFIG_RADIO_SHARK=/d' config
sed -i '/^CONFIG_RADIO_SHARK2=/d' config
sed -i '/^CONFIG_RADIO_SI4713=/d' config
sed -i '/^CONFIG_RADIO_TEA575X=/d' config
sed -i '/^CONFIG_RADIO_TEA5764=/d' config
sed -i '/^CONFIG_RADIO_TEF6862=/d' config
sed -i '/^CONFIG_USB_DSBR=/d' config
sed -i '/^CONFIG_USB_KEENE=/d' config
sed -i '/^CONFIG_USB_MA901=/d' config
sed -i '/^CONFIG_USB_MR800=/d' config
sed -i '/^CONFIG_USB_RAREMONO=/d' config
sed -i '/^CONFIG_RADIO_SI470X=/d' config
sed -i '/^CONFIG_USB_SI470X=/d' config
sed -i '/^CONFIG_I2C_SI470X=/d' config
sed -i '/^CONFIG_USB_SI4713=/d' config
sed -i '/^CONFIG_PLATFORM_SI4713=/d' config
sed -i '/^CONFIG_I2C_SI4713=/d' config

#
# Audio decoders, processors and mixers
#
sed -i '/^CONFIG_VIDEO_CS3308=/d' config
sed -i '/^CONFIG_VIDEO_CS5345=/d' config
sed -i '/^CONFIG_VIDEO_CS53L32A=/d' config
sed -i '/^CONFIG_VIDEO_MSP3400=/d' config
sed -i '/^CONFIG_VIDEO_SONY_BTF_MPX=/d' config
sed -i '/^CONFIG_VIDEO_TDA7432=/d' config
sed -i '/^CONFIG_VIDEO_TDA9840=/d' config
sed -i '/^CONFIG_VIDEO_TEA6415C=/d' config
sed -i '/^CONFIG_VIDEO_TEA6420=/d' config
sed -i '/^CONFIG_VIDEO_TVAUDIO=/d' config
sed -i '/^CONFIG_VIDEO_UDA1342=/d' config
sed -i '/^CONFIG_VIDEO_VP27SMPX=/d' config
sed -i '/^CONFIG_VIDEO_WM8739=/d' config
sed -i '/^CONFIG_VIDEO_WM8775=/d' config
# end of Audio decoders, processors and mixers


#
# RDS decoders
#
sed -i '/^CONFIG_VIDEO_SAA6588=/d' config
# end of RDS decoders

#
# Video decoders
#
sed -i '/^CONFIG_VIDEO_SAA711X=/d' config
sed -i '/^CONFIG_VIDEO_TVP5150=/d' config
sed -i '/^CONFIG_VIDEO_TW2804=/d' config
sed -i '/^CONFIG_VIDEO_TW9903=/d' config
sed -i '/^CONFIG_VIDEO_TW9906=/d' config

#
# Video and audio decoders
#
sed -i '/^CONFIG_VIDEO_SAA717X=/d' config
sed -i '/^CONFIG_VIDEO_CX25840=/d' config
# end of Video decoders


# Video encoders
#
sed -i '/^CONFIG_VIDEO_SAA7127=/d' config
# end of Video encoders

#
# Video improvement chips
#
sed -i '/^CONFIG_VIDEO_UPD64031A=/d' config
sed -i '/^CONFIG_VIDEO_UPD64083=/d' config
# end of Video improvement chips

#
# Audio/Video compression chips
#
sed -i '/^CONFIG_VIDEO_SAA6752HS=/d' config
# end of Audio/Video compression chips


# Miscellaneous helper chips
#
sed -i '/^CONFIG_VIDEO_M52790=/d' config
# end of Miscellaneous helper chips


# Customize TV tuners
#
sed -i '/^CONFIG_MEDIA_TUNER_E4000=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_FC0011=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_FC0012=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_FC0013=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_FC2580=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_IT913X=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_M88RS6000T=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MAX2165=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MC44S803=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MT2060=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MT2063=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MT20XX=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MT2131=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MT2266=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MXL301RF=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MXL5005S=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_MXL5007T=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_QM1D1B0004=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_QM1D1C0042=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_QT1010=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_R820T=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_SI2157=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_SIMPLE=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA18212=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA18218=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA18250=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA18271=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA827X=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA8290=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TDA9887=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TEA5761=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TEA5767=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_TUA9001=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_XC2028=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_XC4000=/d' config
sed -i '/^CONFIG_MEDIA_TUNER_XC5000=/d' config
# end of Customize TV tuners

sed -i '/^CONFIG_DRM_PANEL_INNOLUX_P079ZCA=/d' config
sed -i '/^CONFIG_DRM_PANEL_KINGDISPLAY_KD097D04=/d' config
sed -i '/^CONFIG_DRM_PANEL_RASPBERRYPI_TOUCHSCREEN=/d' config
sed -i '/^CONFIG_DRM_PANEL_VISIONOX_RM69299=/d' config
sed -i '/^CONFIG_DRM_PL111=/d' config
sed -i '/^CONFIG_DRM_QXL=/d' config

### ------------ OK -------------------


# OSS互換は不要
sed -i '/^CONFIG_SOUND_OSS_CORE=/d' config
sed -i '/^CONFIG_SND_OSSEMUL=/d' config

# 不要な古いPC用ドライバを親玉ごと一撃で無効化
sed -i '/^CONFIG_SND_AC97_CODEC=/d' config
# CONFIG_SND_SOC_AC97_BUS=/d' config
sed -i '/^CONFIG_AC97_BUS=/d' config
# CONFIG_SND_DRIVERS=/d' config
# CONFIG_SND_PCI=/d' config

#
# Special HID drivers
#
sed -i '/^CONFIG_HID_A4TECH=/d' config
sed -i '/^CONFIG_HID_ACCUTOUCH=/d' config
sed -i '/^CONFIG_HID_ACRUX=/d' config
sed -i '/^CONFIG_HID_ACRUX_FF=/d' config
sed -i '/^CONFIG_HID_APPLEIR=/d' config
# CONFIG_HID_ASUS is not set
sed -i '/^CONFIG_HID_AUREAL=/d' config
sed -i '/^CONFIG_HID_BELKIN=/d' config
sed -i '/^CONFIG_HID_BETOP_FF=/d' config
# CONFIG_HID_BIGBEN_FF is not set
sed -i '/^CONFIG_HID_CHICONY=/d' config
sed -i '/^CONFIG_HID_CORSAIR=/d' config
sed -i '/^CONFIG_HID_COUGAR=/d' config
sed -i '/^CONFIG_HID_MACALLY=/d' config
sed -i '/^CONFIG_HID_PRODIKEYS=/d' config
sed -i '/^CONFIG_HID_CMEDIA=/d' config
sed -i '/^CONFIG_HID_CP2112=/d' config
# CONFIG_HID_CREATIVE_SB0540 is not set
sed -i '/^CONFIG_HID_CYPRESS=/d' config
sed -i '/^CONFIG_HID_DRAGONRISE=/d' config
sed -i '/^CONFIG_DRAGONRISE_FF=/d' config
sed -i '/^CONFIG_HID_EMS_FF=/d' config
# CONFIG_HID_ELAN is not set
sed -i '/^CONFIG_HID_ELO=/d' config
# CONFIG_HID_EVISION is not set
sed -i '/^CONFIG_HID_EZKEY=/d' config
sed -i '/^CONFIG_HID_FT260=/d' config
sed -i '/^CONFIG_HID_GEMBIRD=/d' config
sed -i '/^CONFIG_HID_GFRM=/d' config
sed -i '/^CONFIG_HID_GLORIOUS=/d' config
sed -i '/^CONFIG_HID_HOLTEK=/d' config
sed -i '/^CONFIG_HID_GT683R=/d' config
sed -i '/^CONFIG_HID_KEYTOUCH=/d' config
sed -i '/^CONFIG_HID_KYE=/d' config
# CONFIG_HID_KYSONA is not set
sed -i '/^CONFIG_HID_UCLOGIC=/d' config
sed -i '/^CONFIG_HID_WALTOP=/d' config
sed -i '/^CONFIG_HID_VIEWSONIC=/d' config
sed -i '/^CONFIG_HID_VRC2=/d' config
sed -i '/^CONFIG_HID_XIAOMI=/d' config
sed -i '/^CONFIG_HID_GYRATION=/d' config
sed -i '/^CONFIG_HID_ICADE=/d' config
sed -i '/^CONFIG_HID_ITE=/d' config
sed -i '/^CONFIG_HID_JABRA=/d' config
sed -i '/^CONFIG_HID_TWINHAN=/d' config
sed -i '/^CONFIG_HID_KENSINGTON=/d' config
sed -i '/^CONFIG_HID_LCPOWER=/d' config
sed -i '/^CONFIG_HID_LED=/d' config
sed -i '/^CONFIG_HID_LENOVO=/d' config
sed -i '/^CONFIG_HID_LENOVO_GO=/d' config
sed -i '/^CONFIG_HID_LENOVO_GO_S=/d' config
sed -i '/^CONFIG_HID_LETSKETCH=/d' config
sed -i '/^CONFIG_LOGIRUMBLEPAD2_FF=/d' config
sed -i '/^CONFIG_LOGIG940_FF=/d' config
sed -i '/^CONFIG_LOGIWHEELS_FF=/d' config
sed -i '/^CONFIG_HID_MAGICMOUSE=/d' config
sed -i '/^CONFIG_HID_MALTRON=/d' config
sed -i '/^CONFIG_HID_MAYFLASH=/d' config
sed -i '/^CONFIG_HID_MEGAWORLD_FF=/d' config
sed -i '/^CONFIG_HID_REDRAGON=/d' config
sed -i '/^CONFIG_HID_MONTEREY=/d' config
sed -i '/^CONFIG_HID_NTI=/d' config
sed -i '/^CONFIG_HID_NTRIG=/d' config
sed -i '/^CONFIG_HID_NVIDIA_SHIELD=/d' config
sed -i '/^CONFIG_HID_ORTEK=/d' config
sed -i '/^CONFIG_HID_PANTHERLORD=/d' config
sed -i '/^CONFIG_PANTHERLORD_FF=/d' config
sed -i '/^CONFIG_HID_PENMOUNT=/d' config
sed -i '/^CONFIG_HID_PETALYNX=/d' config
sed -i '/^CONFIG_HID_PICOLCD=/d' config
sed -i '/^CONFIG_HID_PICOLCD_FB=/d' config
sed -i '/^CONFIG_HID_PICOLCD_BACKLIGHT=/d' config
sed -i '/^CONFIG_HID_PICOLCD_LCD=/d' config
sed -i '/^CONFIG_HID_PICOLCD_LEDS=/d' config
sed -i '/^CONFIG_HID_PLANTRONICS=/d' config
sed -i '/^CONFIG_HID_PXRC=/d' config
sed -i '/^CONFIG_HID_RAPOO=/d' config
sed -i '/^CONFIG_HID_RAZER=/d' config
sed -i '/^CONFIG_HID_PRIMAX=/d' config
sed -i '/^CONFIG_HID_RETRODE=/d' config
sed -i '/^CONFIG_HID_ROCCAT=/d' config
sed -i '/^CONFIG_HID_SAITEK=/d' config
sed -i '/^CONFIG_HID_SAMSUNG=/d' config
sed -i '/^CONFIG_HID_SEMITEK=/d' config
sed -i '/^CONFIG_HID_SIGMAMICRO=/d' config
sed -i '/^CONFIG_HID_SPEEDLINK=/d' config
sed -i '/^CONFIG_STEAM_FF=/d' config
sed -i '/^CONFIG_HID_STEELSERIES=/d' config
sed -i '/^CONFIG_HID_SUNPLUS=/d' config
sed -i '/^CONFIG_HID_RMI=/d' config
sed -i '/^CONFIG_HID_GREENASIA=/d' config
sed -i '/^CONFIG_GREENASIA_FF=/d' config
sed -i '/^CONFIG_HID_SMARTJOYPLUS=/d' config
sed -i '/^CONFIG_SMARTJOYPLUS_FF=/d' config
sed -i '/^CONFIG_HID_TIVO=/d' config
sed -i '/^CONFIG_HID_TOPSEED=/d' config
sed -i '/^CONFIG_HID_TOPRE=/d' config
sed -i '/^CONFIG_HID_THINGM=/d' config
sed -i '/^CONFIG_HID_THRUSTMASTER=/d' config
sed -i '/^CONFIG_THRUSTMASTER_FF=/d' config
sed -i '/^CONFIG_HID_UDRAW_PS3=/d' config
sed -i '/^CONFIG_HID_U2FZERO=/d' config
sed -i '/^CONFIG_HID_UNIVERSAL_PIDFF=/d' config
sed -i '/^CONFIG_HID_WIIMOTE=/d' config
sed -i '/^CONFIG_HID_WINWING=/d' config
sed -i '/^CONFIG_HID_XINMO=/d' config
sed -i '/^CONFIG_HID_ZEROPLUS=/d' config
sed -i '/^CONFIG_ZEROPLUS_FF=/d' config
sed -i '/^CONFIG_HID_ZYDACRON=/d' config
sed -i '/^CONFIG_HID_SENSOR_HUB=/d' config
sed -i '/^CONFIG_HID_ALPS=/d' config
sed -i '/^CONFIG_HID_MCP2200=/d' config
sed -i '/^CONFIG_HID_MCP2221=/d' config
sed -i '/^CONFIG_HID_HUAWEI=/d' config
# end of Special HID drivers

# --- 以下、古代のPDA用やマニアックなチップはすべて削除、または n ---
#
# USB port drivers
#
sed -i '/^CONFIG_USB_SERIAL_SIMPLE=/d' config
sed -i '/^CONFIG_USB_SERIAL_AIRCABLE=/d' config
sed -i '/^CONFIG_USB_SERIAL_ARK3116=/d' config
sed -i '/^CONFIG_USB_SERIAL_BELKIN=/d' config
sed -i '/^CONFIG_USB_SERIAL_WHITEHEAT=/d' config
sed -i '/^CONFIG_USB_SERIAL_DIGI_ACCELEPORT=/d' config
sed -i '/^CONFIG_USB_SERIAL_CYPRESS_M8=/d' config
sed -i '/^CONFIG_USB_SERIAL_EMPEG=/d' config
sed -i '/^CONFIG_USB_SERIAL_VISOR=/d' config
sed -i '/^CONFIG_USB_SERIAL_IPAQ=/d' config
sed -i '/^CONFIG_USB_SERIAL_IR=/d' config
sed -i '/^CONFIG_USB_SERIAL_EDGEPORT=/d' config
sed -i '/^CONFIG_USB_SERIAL_EDGEPORT_TI=/d' config
sed -i '/^CONFIG_USB_SERIAL_F81232=/d' config
sed -i '/^CONFIG_USB_SERIAL_F8153X=/d' config
sed -i '/^CONFIG_USB_SERIAL_GARMIN=/d' config
sed -i '/^CONFIG_USB_SERIAL_IPW=/d' config
sed -i '/^CONFIG_USB_SERIAL_IUU=/d' config
sed -i '/^CONFIG_USB_SERIAL_KEYSPAN_PDA=/d' config
sed -i '/^CONFIG_USB_SERIAL_KEYSPAN=/d' config
sed -i '/^CONFIG_USB_SERIAL_KLSI=/d' config
sed -i '/^CONFIG_USB_SERIAL_KOBIL_SCT=/d' config
sed -i '/^CONFIG_USB_SERIAL_MCT_U232=/d' config
sed -i '/^CONFIG_USB_SERIAL_METRO=/d' config
sed -i '/^CONFIG_USB_SERIAL_MOS7720=/d' config
sed -i '/^CONFIG_USB_SERIAL_MOS7840=/d' config
sed -i '/^CONFIG_USB_SERIAL_MXUPORT=/d' config
sed -i '/^CONFIG_USB_SERIAL_NAVMAN=/d' config
sed -i '/^CONFIG_USB_SERIAL_OTI6858=/d' config
sed -i '/^CONFIG_USB_SERIAL_QCAUX=/d' config
sed -i '/^CONFIG_USB_SERIAL_QUALCOMM=/d' config
sed -i '/^CONFIG_USB_SERIAL_SPCP8X5=/d' config
sed -i '/^CONFIG_USB_SERIAL_SAFE=/d' config
sed -i '/^CONFIG_USB_SERIAL_SAFE_PADDED=/d' config
sed -i '/^CONFIG_USB_SERIAL_SIERRAWIRELESS=/d' config
sed -i '/^CONFIG_USB_SERIAL_SYMBOL=/d' config
sed -i '/^CONFIG_USB_SERIAL_TI=/d' config
sed -i '/^CONFIG_USB_SERIAL_CYBERJACK=/d' config
sed -i '/^CONFIG_USB_SERIAL_WWAN=/d' config
sed -i '/^CONFIG_USB_SERIAL_OPTION=/d' config
sed -i '/^CONFIG_USB_SERIAL_OMNINET=/d' config
sed -i '/^CONFIG_USB_SERIAL_OPTICON=/d' config
sed -i '/^CONFIG_USB_SERIAL_XSENS_MT=/d' config
sed -i '/^CONFIG_USB_SERIAL_WISHBONE=/d' config
sed -i '/^CONFIG_USB_SERIAL_SSU100=/d' config
sed -i '/^CONFIG_USB_SERIAL_QT2=/d' config
sed -i '/^CONFIG_USB_SERIAL_UPD78F0730=/d' config
sed -i '/^CONFIG_USB_SERIAL_XR=/d' config
sed -i '/^CONFIG_USB_SERIAL_DEBUG=/d' config
sed -i '/^CONFIG_USB_EMI62=/d' config
sed -i '/^CONFIG_USB_EMI26=/d' config
sed -i '/^CONFIG_USB_ADUTUX=/d' config
sed -i '/^CONFIG_USB_SEVSEG=/d' config
sed -i '/^CONFIG_USB_LEGOTOWER=/d' config
sed -i '/^CONFIG_USB_LCD=/d' config
sed -i '/^CONFIG_USB_CYPRESS_CY7C63=/d' config
sed -i '/^CONFIG_USB_CYTHERM=/d' config
sed -i '/^CONFIG_USB_IDMOUSE=/d' config
sed -i '/^CONFIG_USB_APPLEDISPLAY=/d' config
sed -i '/^CONFIG_USB_LJCA=/d' config
sed -i '/^CONFIG_USB_SISUSBVGA=/d' config
sed -i '/^CONFIG_USB_LD=/d' config
sed -i '/^CONFIG_USB_TRANCEVIBRATOR=/d' config
sed -i '/^CONFIG_USB_IOWARRIOR=/d' config
sed -i '/^CONFIG_USB_TEST=/d' config
sed -i '/^CONFIG_USB_EHSET_TEST_FIXTURE=/d' config
sed -i '/^CONFIG_USB_ISIGHTFW=/d' config
sed -i '/^CONFIG_USB_YUREX=/d' config
sed -i '/^CONFIG_USB_EZUSB_FX2=/d' config
sed -i '/^CONFIG_USB_HUB_USB251XB=/d' config
sed -i '/^CONFIG_USB_HSIC_USB3503=/d' config
sed -i '/^CONFIG_USB_HSIC_USB4604=/d' config
sed -i '/^CONFIG_USB_LINK_LAYER_TEST=/d' config
sed -i '/^CONFIG_USB_CHAOSKEY=/d' config

### ------------------------------------------------2

#
# I2C RTC drivers #### KOKO
#
# CONFIG_RTC_DRV_ABB5ZES3 is not set
# CONFIG_RTC_DRV_ABEOZ9 is not set
sed -i '/^CONFIG_RTC_DRV_ABX80X=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1307=/d' config
# CONFIG_RTC_DRV_DS1307_CENTURY is not set
sed -i '/^CONFIG_RTC_DRV_DS1374=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1374_WDT=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1672=/d' config
sed -i '/^CONFIG_RTC_DRV_MAX6900=/d' config
# CONFIG_RTC_DRV_MAX31335 is not set
# CONFIG_RTC_DRV_NCT3018Y is not set
sed -i '/^CONFIG_RTC_DRV_RS5C372=/d' config
sed -i '/^CONFIG_RTC_DRV_ISL1208=/d' config
sed -i '/^CONFIG_RTC_DRV_ISL12022=/d' config
# CONFIG_RTC_DRV_ISL12026 is not set
sed -i '/^CONFIG_RTC_DRV_X1205=/d' config
sed -i '/^CONFIG_RTC_DRV_PCF8523=/d' config
sed -i '/^CONFIG_RTC_DRV_PCF85363=/d' config
sed -i '/^CONFIG_RTC_DRV_PCF8583=/d' config
sed -i '/^CONFIG_RTC_DRV_M41T80=/d' config
sed -i '/^CONFIG_RTC_DRV_M41T80_WDT=/d' config
sed -i '/^CONFIG_RTC_DRV_BQ32K=/d' config
# CONFIG_RTC_DRV_S35390A is not set
sed -i '/^CONFIG_RTC_DRV_FM3130=/d' config
# CONFIG_RTC_DRV_RX8010 is not set
# CONFIG_RTC_DRV_RX8111 is not set
sed -i '/^CONFIG_RTC_DRV_RX8581=/d' config
sed -i '/^CONFIG_RTC_DRV_RX8025=/d' config
sed -i '/^CONFIG_RTC_DRV_EM3027=/d' config
sed -i '/^CONFIG_RTC_DRV_RV3028=/d' config
# CONFIG_RTC_DRV_RV3032 is not set
sed -i '/^CONFIG_RTC_DRV_RV8803=/d' config
# CONFIG_RTC_DRV_SD2405AL is not set
# CONFIG_RTC_DRV_SD3078 is not set

# 
# SPI RTC drivers                                                          
#                                                                          

#
# SPI and I2C RTC drivers
#
sed -i '/^CONFIG_RTC_DRV_DS3232=/d' config
sed -i '/^CONFIG_RTC_DRV_DS3232_HWMON=/d' config
sed -i '/^CONFIG_RTC_DRV_PCF2127=/d' config
sed -i '/^CONFIG_RTC_DRV_PCF85063=/d' config
sed -i '/^CONFIG_RTC_DRV_RV3029C2=/d' config
sed -i '/^CONFIG_RTC_DRV_RV3029_HWMON=/d' config

#
# Platform RTC drivers
#
sed -i '/^CONFIG_RTC_DRV_DS1286=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1511=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1553=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1685_FAMILY=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1685=/d' config
sed -i '/^CONFIG_RTC_DRV_DS1742=/d' config
sed -i '/^CONFIG_RTC_DRV_DS2404=/d' config
sed -i '/^CONFIG_RTC_DRV_STK17TA8=/d' config
sed -i '/^CONFIG_RTC_DRV_M48T35=/d' config
sed -i '/^CONFIG_RTC_DRV_M48T59=/d' config
sed -i '/^CONFIG_RTC_DRV_MSM6242=/d' config
sed -i '/^CONFIG_RTC_DRV_RP5C01=/d' config

#
# on-CPU RTC drivers
#

#
# HID Sensor RTC drivers
#
# ミニ液晶機能そのものを一撃でオフ（下の型番もすべて連動して消えます）
sed -i '/^CONFIG_FB_TFT=/d' config

#
# Accelerometers
# not need
#
sed -i '/^CONFIG_ADIS16201=/d' config
sed -i '/^CONFIG_ADIS16209=/d' config
sed -i '/^CONFIG_ADXL313=/d' config
sed -i '/^CONFIG_ADXL313_I2C=/d' config
sed -i '/^CONFIG_ADXL313_SPI=/d' config
sed -i '/^CONFIG_ADXL345=/d' config
sed -i '/^CONFIG_ADXL345_I2C=/d' config
sed -i '/^CONFIG_ADXL345_SPI=/d' config
sed -i '/^CONFIG_ADXL355=/d' config
sed -i '/^CONFIG_ADXL355_I2C=/d' config
sed -i '/^CONFIG_ADXL355_SPI=/d' config
sed -i '/^CONFIG_ADXL367=/d' config
sed -i '/^CONFIG_ADXL367_SPI=/d' config
sed -i '/^CONFIG_ADXL367_I2C=/d' config
sed -i '/^CONFIG_ADXL372=/d' config
sed -i '/^CONFIG_ADXL372_SPI=/d' config
sed -i '/^CONFIG_ADXL372_I2C=/d' config
# CONFIG_ADXL380_SPI is not set
# CONFIG_ADXL380_I2C is not set
sed -i '/^CONFIG_BMA180=/d' config
sed -i '/^CONFIG_BMA220=/d' config
sed -i '/^CONFIG_BMA220_I2C=/d' config
sed -i '/^CONFIG_BMA220_SPI=/d' config
sed -i '/^CONFIG_BMA400=/d' config
sed -i '/^CONFIG_BMA400_I2C=/d' config
sed -i '/^CONFIG_BMA400_SPI=/d' config
sed -i '/^CONFIG_BMC150_ACCEL=/d' config
sed -i '/^CONFIG_BMC150_ACCEL_I2C=/d' config
sed -i '/^CONFIG_BMC150_ACCEL_SPI=/d' config
sed -i '/^CONFIG_BMI088_ACCEL=/d' config
sed -i '/^CONFIG_BMI088_ACCEL_I2C=/d' config
sed -i '/^CONFIG_BMI088_ACCEL_SPI=/d' config
sed -i '/^CONFIG_DA280=/d' config
sed -i '/^CONFIG_DA311=/d' config
sed -i '/^CONFIG_DMARD06=/d' config
sed -i '/^CONFIG_DMARD09=/d' config
sed -i '/^CONFIG_DMARD10=/d' config
sed -i '/^CONFIG_FXLS8962AF=/d' config
sed -i '/^CONFIG_FXLS8962AF_I2C=/d' config
sed -i '/^CONFIG_FXLS8962AF_SPI=/d' config
sed -i '/^CONFIG_IIO_ST_ACCEL_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_ACCEL_I2C_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_ACCEL_SPI_3AXIS=/d' config
sed -i '/^CONFIG_IIO_KX022A=/d' config
sed -i '/^CONFIG_IIO_KX022A_SPI=/d' config
sed -i '/^CONFIG_IIO_KX022A_I2C=/d' config
sed -i '/^CONFIG_KXSD9=/d' config
sed -i '/^CONFIG_KXSD9_SPI=/d' config
sed -i '/^CONFIG_KXSD9_I2C=/d' config
sed -i '/^CONFIG_KXCJK1013=/d' config
sed -i '/^CONFIG_MC3230=/d' config
sed -i '/^CONFIG_MMA7455=/d' config
sed -i '/^CONFIG_MMA7455_I2C=/d' config
sed -i '/^CONFIG_MMA7455_SPI=/d' config
sed -i '/^CONFIG_MMA7660=/d' config
sed -i '/^CONFIG_MMA8452=/d' config
sed -i '/^CONFIG_MMA9551_CORE=/d' config
sed -i '/^CONFIG_MMA9551=/d' config
sed -i '/^CONFIG_MMA9553=/d' config
sed -i '/^CONFIG_MSA311=/d' config
sed -i '/^CONFIG_MXC4005=/d' config
sed -i '/^CONFIG_MXC6255=/d' config
sed -i '/^CONFIG_SCA3000=/d' config
sed -i '/^CONFIG_SCA3300=/d' config
sed -i '/^CONFIG_STK8312=/d' config
sed -i '/^CONFIG_STK8BA50=/d' config
# end of Accelerometers

#
# Analog to digital converters
# not need
#
sed -i '/^CONFIG_AD_SIGMA_DELTA=/d' config
# CONFIG_AD4000 is not set
# CONFIG_AD4030 is not set
# CONFIG_AD4080 is not set
# CONFIG_AD4130 is not set
# CONFIG_AD4134 is not set
# CONFIG_AD4170_4 is not set
# CONFIG_AD4695 is not set
# CONFIG_AD4851 is not set
sed -i '/^CONFIG_AD7091R=/d' config
sed -i '/^CONFIG_AD7091R5=/d' config
# CONFIG_AD7091R8 is not set
sed -i '/^CONFIG_AD7124=/d' config
# CONFIG_AD7173 is not set
# CONFIG_AD7191 is not set
sed -i '/^CONFIG_AD7192=/d' config
sed -i '/^CONFIG_AD7266=/d' config
sed -i '/^CONFIG_AD7280=/d' config
sed -i '/^CONFIG_AD7291=/d' config
sed -i '/^CONFIG_AD7292=/d' config
sed -i '/^CONFIG_AD7298=/d' config
# CONFIG_AD7380 is not set
# CONFIG_AD7405 is not set
sed -i '/^CONFIG_AD7476=/d' config
sed -i '/^CONFIG_AD7606=/d' config
sed -i '/^CONFIG_AD7606_IFACE_PARALLEL=/d' config
sed -i '/^CONFIG_AD7606_IFACE_SPI=/d' config
# CONFIG_AD7625 is not set
sed -i '/^CONFIG_AD7766=/d' config
sed -i '/^CONFIG_AD7768_1=/d' config
# CONFIG_AD7779 is not set
sed -i '/^CONFIG_AD7780=/d' config
sed -i '/^CONFIG_AD7791=/d' config
sed -i '/^CONFIG_AD7793=/d' config
sed -i '/^CONFIG_AD7887=/d' config
sed -i '/^CONFIG_AD7923=/d' config
# CONFIG_AD7944 is not set
sed -i '/^CONFIG_AD7949=/d' config
sed -i '/^CONFIG_AD799X=/d' config
sed -i '/^CONFIG_AD9467=/d' config
# CONFIG_ADE9000 is not set
sed -i '/^CONFIG_CC10001_ADC=/d' config
sed -i '/^CONFIG_ENVELOPE_DETECTOR=/d' config
# CONFIG_GEHC_PMC_ADC is not set
sed -i '/^CONFIG_HI8435=/d' config
sed -i '/^CONFIG_HX711=/d' config
sed -i '/^CONFIG_INA2XX_ADC=/d' config
# CONFIG_LTC2309 is not set
sed -i '/^CONFIG_LTC2471=/d' config
sed -i '/^CONFIG_LTC2485=/d' config
sed -i '/^CONFIG_LTC2496=/d' config
sed -i '/^CONFIG_LTC2497=/d' config
sed -i '/^CONFIG_MAX1027=/d' config
sed -i '/^CONFIG_MAX11100=/d' config
sed -i '/^CONFIG_MAX1118=/d' config
sed -i '/^CONFIG_MAX11205=/d' config
sed -i '/^CONFIG_MAX11410=/d' config
sed -i '/^CONFIG_MAX1241=/d' config
sed -i '/^CONFIG_MAX1363=/d' config
# CONFIG_MAX14001 is not set
# CONFIG_MAX34408 is not set
sed -i '/^CONFIG_MAX9611=/d' config
sed -i '/^CONFIG_MCP320X=/d' config
sed -i '/^CONFIG_MCP3422=/d' config
# CONFIG_MCP3564 is not set
sed -i '/^CONFIG_MCP3911=/d' config
sed -i '/^CONFIG_NAU7802=/d' config
# CONFIG_NCT7201 is not set
# CONFIG_PAC1921 is not set
# CONFIG_PAC1934 is not set
sed -i '/^CONFIG_QCOM_VADC_COMMON=/d' config
sed -i '/^CONFIG_QCOM_SPMI_IADC=/d' config
sed -i '/^CONFIG_QCOM_SPMI_VADC=/d' config
sed -i '/^CONFIG_QCOM_SPMI_ADC5=/d' config
# CONFIG_QCOM_SPMI_ADC5_GEN3 is not set
# CONFIG_ROHM_BD79112 is not set
# CONFIG_ROHM_BD79124 is not set
sed -i '/^CONFIG_RICHTEK_RTQ6056=/d' config
sed -i '/^CONFIG_SD_ADC_MODULATOR=/d' config
sed -i '/^CONFIG_TI_ADC081C=/d' config
sed -i '/^CONFIG_TI_ADC0832=/d' config
sed -i '/^CONFIG_TI_ADC084S021=/d' config
sed -i '/^CONFIG_TI_ADC108S102=/d' config
sed -i '/^CONFIG_TI_ADC12138=/d' config
sed -i '/^CONFIG_TI_ADC128S052=/d' config
sed -i '/^CONFIG_TI_ADC161S626=/d' config
sed -i '/^CONFIG_TI_ADS1015=/d' config
# CONFIG_TI_ADS1018 is not set
# CONFIG_TI_ADS1100 is not set
# CONFIG_TI_ADS1119 is not set
sed -i '/^CONFIG_TI_ADS124S08=/d' config
# CONFIG_TI_ADS1298 is not set
sed -i '/^CONFIG_TI_ADS131E08=/d' config
# CONFIG_TI_ADS131M02 is not set
# CONFIG_TI_ADS7138 is not set
# CONFIG_TI_ADS7924 is not set
sed -i '/^CONFIG_TI_ADS7950=/d' config
sed -i '/^CONFIG_TI_ADS8344=/d' config
sed -i '/^CONFIG_TI_ADS8688=/d' config
# CONFIG_TI_LMP92064 is not set
sed -i '/^CONFIG_TI_TLC4541=/d' config
sed -i '/^CONFIG_TI_TSC2046=/d' config
sed -i '/^CONFIG_VF610_ADC=/d' config
# CONFIG_XILINX_XADC is not set
# end of Analog to digital converters


#
# Digital to analog converters
# not need
#
# CONFIG_AD3530R is not set
# CONFIG_AD3552R_HS is not set
sed -i '/^CONFIG_AD3552R_LIB=/d' config
sed -i '/^CONFIG_AD3552R=/d' config
sed -i '/^CONFIG_AD5064=/d' config
sed -i '/^CONFIG_AD5360=/d' config
sed -i '/^CONFIG_AD5380=/d' config
sed -i '/^CONFIG_AD5421=/d' config
# CONFIG_AD5446_SPI is not set
# CONFIG_AD5446_I2C is not set
sed -i '/^CONFIG_AD5449=/d' config
sed -i '/^CONFIG_AD5592R_BASE=/d' config
sed -i '/^CONFIG_AD5592R=/d' config
sed -i '/^CONFIG_AD5593R=/d' config
sed -i '/^CONFIG_AD5504=/d' config
sed -i '/^CONFIG_AD5624R_SPI=/d' config
# CONFIG_AD9739A is not set
sed -i '/^CONFIG_LTC2688=/d' config
sed -i '/^CONFIG_AD5686=/d' config
sed -i '/^CONFIG_AD5686_SPI=/d' config
sed -i '/^CONFIG_AD5696_I2C=/d' config
sed -i '/^CONFIG_AD5755=/d' config
sed -i '/^CONFIG_AD5758=/d' config
sed -i '/^CONFIG_AD5761=/d' config
sed -i '/^CONFIG_AD5764=/d' config
sed -i '/^CONFIG_AD5766=/d' config
sed -i '/^CONFIG_AD5770R=/d' config
sed -i '/^CONFIG_AD5791=/d' config
sed -i '/^CONFIG_AD7293=/d' config
sed -i '/^CONFIG_AD7303=/d' config
# CONFIG_AD8460 is not set
sed -i '/^CONFIG_AD8801=/d' config
# CONFIG_BD79703 is not set
sed -i '/^CONFIG_DPOT_DAC=/d' config
sed -i '/^CONFIG_DS4424=/d' config
sed -i '/^CONFIG_LTC1660=/d' config
sed -i '/^CONFIG_LTC2632=/d' config
# CONFIG_LTC2664 is not set
sed -i '/^CONFIG_M62332=/d' config
sed -i '/^CONFIG_MAX517=/d' config
# CONFIG_MAX22007 is not set
# CONFIG_MAX5522 is not set
sed -i '/^CONFIG_MAX5821=/d' config
sed -i '/^CONFIG_MCP4725=/d' config
# CONFIG_MCP4728 is not set
# CONFIG_MCP47FEB02 is not set
# CONFIG_MCP4821 is not set
sed -i '/^CONFIG_MCP4922=/d' config
sed -i '/^CONFIG_TI_DAC082S085=/d' config
sed -i '/^CONFIG_TI_DAC5571=/d' config
sed -i '/^CONFIG_TI_DAC7311=/d' config
sed -i '/^CONFIG_TI_DAC7612=/d' config
sed -i '/^CONFIG_VF610_DAC=/d' config
# end of Digital to analog converters

#
# Digital gyroscope sensors
# not need
#
sed -i '/^CONFIG_ADIS16080=/d' config
sed -i '/^CONFIG_ADIS16130=/d' config
sed -i '/^CONFIG_ADIS16136=/d' config
sed -i '/^CONFIG_ADIS16260=/d' config
sed -i '/^CONFIG_ADXRS290=/d' config
sed -i '/^CONFIG_ADXRS450=/d' config
sed -i '/^CONFIG_BMG160=/d' config
sed -i '/^CONFIG_BMG160_I2C=/d' config
sed -i '/^CONFIG_BMG160_SPI=/d' config
sed -i '/^CONFIG_FXAS21002C=/d' config
sed -i '/^CONFIG_FXAS21002C_I2C=/d' config
sed -i '/^CONFIG_FXAS21002C_SPI=/d' config
sed -i '/^CONFIG_MPU3050=/d' config
sed -i '/^CONFIG_MPU3050_I2C=/d' config
sed -i '/^CONFIG_IIO_ST_GYRO_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_GYRO_I2C_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_GYRO_SPI_3AXIS=/d' config
sed -i '/^CONFIG_ITG3200=/d' config
# end of Digital gyroscope sensors

#
# Inertial measurement units
# not need
#
sed -i '/^CONFIG_ADIS16400=/d' config
sed -i '/^CONFIG_ADIS16460=/d' config
sed -i '/^CONFIG_ADIS16475=/d' config
sed -i '/^CONFIG_ADIS16480=/d' config
# CONFIG_ADIS16550 is not set
sed -i '/^CONFIG_BMI160=/d' config
sed -i '/^CONFIG_BMI160_I2C=/d' config
sed -i '/^CONFIG_BMI160_SPI=/d' config
# CONFIG_BMI270_I2C is not set
# CONFIG_BMI270_SPI is not set
# CONFIG_BMI323_I2C is not set
# CONFIG_BMI323_SPI is not set
sed -i '/^CONFIG_BOSCH_BNO055=/d' config
sed -i '/^CONFIG_BOSCH_BNO055_SERIAL=/d' config
sed -i '/^CONFIG_BOSCH_BNO055_I2C=/d' config
sed -i '/^CONFIG_FXOS8700=/d' config
sed -i '/^CONFIG_FXOS8700_I2C=/d' config
sed -i '/^CONFIG_FXOS8700_SPI=/d' config
sed -i '/^CONFIG_KMX61=/d' config
sed -i '/^CONFIG_INV_ICM42600=/d' config
sed -i '/^CONFIG_INV_ICM42600_I2C=/d' config
sed -i '/^CONFIG_INV_ICM42600_SPI=/d' config
# CONFIG_INV_ICM45600_I2C is not set
# CONFIG_INV_ICM45600_SPI is not set
sed -i '/^CONFIG_INV_MPU6050_IIO=/d' config
sed -i '/^CONFIG_INV_MPU6050_I2C=/d' config
sed -i '/^CONFIG_INV_MPU6050_SPI=/d' config
# CONFIG_SMI240 is not set
# CONFIG_SMI330_I2C is not set
# CONFIG_SMI330_SPI is not set
sed -i '/^CONFIG_IIO_ST_LSM6DSX=/d' config
sed -i '/^CONFIG_IIO_ST_LSM6DSX_I2C=/d' config
sed -i '/^CONFIG_IIO_ST_LSM6DSX_SPI=/d' config
sed -i '/^CONFIG_IIO_ST_LSM9DS0=/d' config
# end of Inertial measurement units

#
# Chemical Sensors
# not need
#
# CONFIG_AOSONG_AGS02MA is not set
sed -i '/^CONFIG_ATLAS_PH_SENSOR=/d' config
sed -i '/^CONFIG_ATLAS_EZO_SENSOR=/d' config
sed -i '/^CONFIG_BME680=/d' config
sed -i '/^CONFIG_BME680_I2C=/d' config
sed -i '/^CONFIG_BME680_SPI=/d' config
sed -i '/^CONFIG_CCS811=/d' config
# CONFIG_ENS160 is not set
sed -i '/^CONFIG_IAQCORE=/d' config
# CONFIG_MHZ19B is not set
sed -i '/^CONFIG_PMS7003=/d' config
sed -i '/^CONFIG_SCD30_CORE=/d' config
sed -i '/^CONFIG_SCD30_I2C=/d' config
sed -i '/^CONFIG_SCD30_SERIAL=/d' config
sed -i '/^CONFIG_SCD4X=/d' config
# CONFIG_SEN0322 is not set
sed -i '/^CONFIG_SENSIRION_SGP30=/d' config
sed -i '/^CONFIG_SENSIRION_SGP40=/d' config
sed -i '/^CONFIG_SPS30=/d' config
sed -i '/^CONFIG_SPS30_I2C=/d' config
sed -i '/^CONFIG_SPS30_SERIAL=/d' config
sed -i '/^CONFIG_SENSEAIR_SUNRISE_CO2=/d' config
sed -i '/^CONFIG_VZ89X=/d' config
# end of Chemical Sensors


#
# Phase-Locked Loop (PLL) frequency synthesizers
# not need
#
sed -i '/^CONFIG_ADF4350=/d' config
sed -i '/^CONFIG_ADF4371=/d' config
sed -i '/^CONFIG_ADF4377=/d' config
# CONFIG_ADMFM2000 is not set
sed -i '/^CONFIG_ADMV1013=/d' config
sed -i '/^CONFIG_ADMV1014=/d' config
sed -i '/^CONFIG_ADMV4420=/d' config
sed -i '/^CONFIG_ADRF6780=/d' config
# end of Phase-Locked Loop (PLL) frequency synthesizers

#
# Heart Rate Monitors
# not need
#
sed -i '/^CONFIG_AFE4403=/d' config
sed -i '/^CONFIG_AFE4404=/d' config
sed -i '/^CONFIG_MAX30100=/d' config
sed -i '/^CONFIG_MAX30102=/d' config
# end of Heart Rate Monitors

#
# Humidity sensors
# not need
#
sed -i '/^CONFIG_AM2315=/d' config
sed -i '/^CONFIG_DHT11=/d' config
# CONFIG_ENS210 is not set
sed -i '/^CONFIG_HDC100X=/d' config
sed -i '/^CONFIG_HDC2010=/d' config
# CONFIG_HDC3020 is not set
sed -i '/^CONFIG_HTS221=/d' config
sed -i '/^CONFIG_HTS221_I2C=/d' config
sed -i '/^CONFIG_HTS221_SPI=/d' config
sed -i '/^CONFIG_HTU21=/d' config
sed -i '/^CONFIG_SI7005=/d' config
sed -i '/^CONFIG_SI7020=/d' config
# end of Humidity sensors

#
# Light sensors
# not need
#
sed -i '/^CONFIG_ACPI_ALS=/d' config
sed -i '/^CONFIG_ADJD_S311=/d' config
sed -i '/^CONFIG_ADUX1020=/d' config
# CONFIG_AL3000A is not set
sed -i '/^CONFIG_AL3010=/d' config
sed -i '/^CONFIG_AL3320A=/d' config
# CONFIG_APDS9160 is not set
sed -i '/^CONFIG_APDS9300=/d' config
# CONFIG_APDS9306 is not set
sed -i '/^CONFIG_APDS9960=/d' config
sed -i '/^CONFIG_AS73211=/d' config
# CONFIG_BH1745 is not set
sed -i '/^CONFIG_BH1750=/d' config
sed -i '/^CONFIG_BH1780=/d' config
sed -i '/^CONFIG_CM32181=/d' config
sed -i '/^CONFIG_CM3232=/d' config
sed -i '/^CONFIG_CM3323=/d' config
sed -i '/^CONFIG_CM3605=/d' config
sed -i '/^CONFIG_CM36651=/d' config
sed -i '/^CONFIG_GP2AP002=/d' config
sed -i '/^CONFIG_GP2AP020A00F=/d' config
sed -i '/^CONFIG_SENSORS_ISL29018=/d' config
sed -i '/^CONFIG_SENSORS_ISL29028=/d' config
sed -i '/^CONFIG_ISL29125=/d' config
# CONFIG_ISL76682 is not set
sed -i '/^CONFIG_JSA1212=/d' config
# CONFIG_ROHM_BU27034 is not set
sed -i '/^CONFIG_RPR0521=/d' config
# CONFIG_LTR390 is not set
sed -i '/^CONFIG_LTR501=/d' config
sed -i '/^CONFIG_LTRF216A=/d' config
sed -i '/^CONFIG_LV0104CS=/d' config
sed -i '/^CONFIG_MAX44000=/d' config
sed -i '/^CONFIG_MAX44009=/d' config
sed -i '/^CONFIG_NOA1305=/d' config
sed -i '/^CONFIG_OPT3001=/d' config
# CONFIG_OPT4001 is not set
# CONFIG_OPT4060 is not set
sed -i '/^CONFIG_PA12203001=/d' config
sed -i '/^CONFIG_SI1133=/d' config
sed -i '/^CONFIG_SI1145=/d' config
sed -i '/^CONFIG_STK3310=/d' config
sed -i '/^CONFIG_ST_UVIS25=/d' config
sed -i '/^CONFIG_ST_UVIS25_I2C=/d' config
sed -i '/^CONFIG_ST_UVIS25_SPI=/d' config
sed -i '/^CONFIG_TCS3414=/d' config
sed -i '/^CONFIG_TCS3472=/d' config
sed -i '/^CONFIG_SENSORS_TSL2563=/d' config
sed -i '/^CONFIG_TSL2583=/d' config
sed -i '/^CONFIG_TSL2591=/d' config
sed -i '/^CONFIG_TSL2772=/d' config
sed -i '/^CONFIG_TSL4531=/d' config
sed -i '/^CONFIG_US5182D=/d' config
sed -i '/^CONFIG_VCNL4000=/d' config
sed -i '/^CONFIG_VCNL4035=/d' config
# CONFIG_VEML3235 is not set
sed -i '/^CONFIG_VEML6030=/d' config
# CONFIG_VEML6040 is not set
# CONFIG_VEML6046X00 is not set
sed -i '/^CONFIG_VEML6070=/d' config
# CONFIG_VEML6075 is not set
sed -i '/^CONFIG_VL6180=/d' config
sed -i '/^CONFIG_ZOPT2201=/d' config
# end of Light sensors


#
# Magnetometer sensors
# not need
#
# CONFIG_AF8133J is not set
sed -i '/^CONFIG_AK8974=/d' config
sed -i '/^CONFIG_AK8975=/d' config
sed -i '/^CONFIG_AK09911=/d' config
# CONFIG_ALS31300 is not set
sed -i '/^CONFIG_BMC150_MAGN=/d' config
sed -i '/^CONFIG_BMC150_MAGN_I2C=/d' config
sed -i '/^CONFIG_BMC150_MAGN_SPI=/d' config
sed -i '/^CONFIG_MAG3110=/d' config
sed -i '/^CONFIG_MMC35240=/d' config
# CONFIG_MMC5633 is not set
sed -i '/^CONFIG_IIO_ST_MAGN_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_MAGN_I2C_3AXIS=/d' config
sed -i '/^CONFIG_IIO_ST_MAGN_SPI_3AXIS=/d' config
# CONFIG_INFINEON_TLV493D is not set
sed -i '/^CONFIG_SENSORS_HMC5843=/d' config
sed -i '/^CONFIG_SENSORS_HMC5843_I2C=/d' config
sed -i '/^CONFIG_SENSORS_HMC5843_SPI=/d' config
sed -i '/^CONFIG_SENSORS_RM3100=/d' config
sed -i '/^CONFIG_SENSORS_RM3100_I2C=/d' config
sed -i '/^CONFIG_SENSORS_RM3100_SPI=/d' config
# CONFIG_SI7210 is not set
# CONFIG_TI_TMAG5273 is not set
sed -i '/^CONFIG_YAMAHA_YAS530=/d' config
# end of Magnetometer sensors

#
# Triggers - standalone
# not need
#
sed -i '/^CONFIG_IIO_HRTIMER_TRIGGER=/d' config
sed -i '/^CONFIG_IIO_INTERRUPT_TRIGGER=/d' config
sed -i '/^CONFIG_IIO_TIGHTLOOP_TRIGGER=/d' config
sed -i '/^CONFIG_IIO_SYSFS_TRIGGER=/d' config
# end of Triggers - standalone


#
# Digital potentiometers
# not need
#
sed -i '/^CONFIG_AD5110=/d' config
sed -i '/^CONFIG_AD5272=/d' config
sed -i '/^CONFIG_DS1803=/d' config
sed -i '/^CONFIG_MAX5432=/d' config
sed -i '/^CONFIG_MAX5481=/d' config
sed -i '/^CONFIG_MAX5487=/d' config
sed -i '/^CONFIG_MCP4018=/d' config
sed -i '/^CONFIG_MCP4131=/d' config
sed -i '/^CONFIG_MCP4531=/d' config
sed -i '/^CONFIG_MCP41010=/d' config
sed -i '/^CONFIG_TPL0102=/d' config
# CONFIG_X9250 is not set
# end of Digital potentiometers


#
# Digital potentiostats
#
sed -i '/^CONFIG_LMP91000=/d' config
# end of Digital potentiostats
#
# Pressure sensors
# not need
#
sed -i '/^CONFIG_ABP060MG=/d' config
# CONFIG_ABP2030PA_I2C is not set
# CONFIG_ABP2030PA_SPI is not set
# CONFIG_ROHM_BM1390 is not set
sed -i '/^CONFIG_BMP280=/d' config
sed -i '/^CONFIG_BMP280_I2C=/d' config
sed -i '/^CONFIG_BMP280_SPI=/d' config
sed -i '/^CONFIG_DLHL60D=/d' config
sed -i '/^CONFIG_DPS310=/d' config
sed -i '/^CONFIG_HP03=/d' config
# CONFIG_HSC030PA is not set
sed -i '/^CONFIG_ICP10100=/d' config
sed -i '/^CONFIG_MPL115=/d' config
sed -i '/^CONFIG_MPL115_I2C=/d' config
sed -i '/^CONFIG_MPL115_SPI=/d' config
sed -i '/^CONFIG_MPL3115=/d' config
# CONFIG_MPRLS0025PA_I2C is not set
# CONFIG_MPRLS0025PA_SPI is not set
sed -i '/^CONFIG_MS5611=/d' config
sed -i '/^CONFIG_MS5611_I2C=/d' config
sed -i '/^CONFIG_MS5611_SPI=/d' config
sed -i '/^CONFIG_MS5637=/d' config
# CONFIG_SDP500 is not set
sed -i '/^CONFIG_IIO_ST_PRESS=/d' config
sed -i '/^CONFIG_IIO_ST_PRESS_I2C=/d' config
sed -i '/^CONFIG_IIO_ST_PRESS_SPI=/d' config
sed -i '/^CONFIG_T5403=/d' config
sed -i '/^CONFIG_HP206C=/d' config
sed -i '/^CONFIG_ZPA2326=/d' config
sed -i '/^CONFIG_ZPA2326_I2C=/d' config
sed -i '/^CONFIG_ZPA2326_SPI=/d' config
# CONFIG_ADP810 is not set
# end of Pressure sensors


#
# Lightning sensors
#
sed -i '/^CONFIG_AS3935=/d' config
# end of Lightning sensors

#
# Proximity and distance sensors
# not need
#
# CONFIG_D3323AA is not set
# CONFIG_HX9023S is not set
# CONFIG_IRSD200 is not set
sed -i '/^CONFIG_ISL29501=/d' config
sed -i '/^CONFIG_LIDAR_LITE_V2=/d' config
sed -i '/^CONFIG_MB1232=/d' config
sed -i '/^CONFIG_PING=/d' config
sed -i '/^CONFIG_RFD77402=/d' config
sed -i '/^CONFIG_SRF04=/d' config
sed -i '/^CONFIG_SX_COMMON=/d' config
sed -i '/^CONFIG_SX9310=/d' config
sed -i '/^CONFIG_SX9324=/d' config
sed -i '/^CONFIG_SX9360=/d' config
sed -i '/^CONFIG_SX9500=/d' config
sed -i '/^CONFIG_SRF08=/d' config
sed -i '/^CONFIG_VCNL3020=/d' config
sed -i '/^CONFIG_VL53L0X_I2C=/d' config
# CONFIG_VL53L1X_I2C is not set
# CONFIG_AW96103 is not set
# end of Proximity and distance sensors


#
# Resolver to digital converters
# not need
#
sed -i '/^CONFIG_AD2S90=/d' config
sed -i '/^CONFIG_AD2S1200=/d' config
sed -i '/^CONFIG_AD2S1210=/d' config
# end of Resolver to digital converters

#
# Temperature sensors
# not need
#
sed -i '/^CONFIG_LTC2983=/d' config
sed -i '/^CONFIG_MAXIM_THERMOCOUPLE=/d' config
sed -i '/^CONFIG_MLX90614=/d' config
sed -i '/^CONFIG_MLX90632=/d' config
# CONFIG_MLX90635 is not set
sed -i '/^CONFIG_TMP006=/d' config
sed -i '/^CONFIG_TMP007=/d' config
sed -i '/^CONFIG_TMP117=/d' config
sed -i '/^CONFIG_TSYS01=/d' config
sed -i '/^CONFIG_TSYS02D=/d' config
sed -i '/^CONFIG_MAX30208=/d' config
sed -i '/^CONFIG_MAX31856=/d' config
sed -i '/^CONFIG_MAX31865=/d' config
# CONFIG_MCP9600 is not set
# end of Temperature sensors

#
# USB NET
#
# --- [ 完全に削除して良い古い規格 ] ---
sed -i '/^CONFIG_USB_CATC=/d' config
sed -i '/^CONFIG_USB_KAWETH=/d' config
sed -i '/^CONFIG_USB_PEGASUS=/d' config
sed -i '/^CONFIG_USB_RTL8150=/d' config
sed -i '/^CONFIG_USB_NET_ZAURUS=/d' config
sed -i '/^CONFIG_USB_NET_GL620A=/d' config
sed -i '/^CONFIG_USB_NET_NET1080=/d' config
sed -i '/^CONFIG_USB_NET_PLUSB=/d' config/d' config

# --- [ サブセット機能：丸ごと無効化でOK ] ---
sed -i '/^CONFIG_USB_NET_CDC_SUBSET=/d' config
# （これに伴い、以下の=yになっていた項目も自動的に消えます）/d' config
sed -i '/^CONFIG_USB_ALI_M5632=/d' config
sed -i '/^CONFIG_USB_AN2720=/d' config
sed -i '/^CONFIG_USB_BELKIN=/d' config
sed -i '/^CONFIG_USB_ARMLINUX=/d' config
sed -i '/^CONFIG_USB_EPSON2888=/d' config
sed -i '/^CONFIG_USB_KC2190=/d' config

##### ----------- PART2 --------------#######
# ニッチな通信の削除
sed -i '/^CONFIG_HAMRADIO=/d' config
sed -i '/^CONFIG_CAN=/d' config
sed -i '/^CONFIG_PHONET=/d' config
sed -i '/^CONFIG_ROCKCHIP_RK3066_HDMI=/d' config
sed -i '/^CONFIG_SND_SOC_ROCKCHIP_MAX98090=/d' config
sed -i '/^CONFIG_SND_SOC_ROCKCHIP_RT5645=/d' config
sed -i '/^CONFIG_OPENVSWITCH=/d' config
sed -i '/^CONFIG_NET_9P=/d' config
sed -i '/^CONFIG_NFC=/d' config
sed -i '/^CONFIG_SND_SOC_RK3308=/d' config
sed -i '/^CONFIG_SND_SOC_RK3328=/d' config
sed -i '/^CONFIG_SND_SOC_RT5514=/d' config
sed -i '/^CONFIG_SND_SOC_RT5514_SPI=/d' config
sed -i '/^CONFIG_SND_SOC_RT5640=/d' config
sed -i '/^CONFIG_SND_SOC_RT5659=/d' config
sed -i '/^CONFIG_SND_SOC_SSM4567=/d' config
sed -i '/^CONFIG_SND_SOC_TAS2552=/d' config
sed -i '/^CONFIG_SND_SOC_TLV320AIC31XX=/d' config
sed -i '/^CONFIG_SND_SOC_TLV320AIC32X4=/d' config
sed -i '/^CONFIG_SND_SOC_TLV320AIC32X4_I2C=/d' config
sed -i '/^CONFIG_SND_SOC_TS3A227E=/d' config
sed -i '/^CONFIG_SND_SOC_WCD_CLASSH=/d' config
sed -i '/^CONFIG_SND_SOC_WCD_COMMON=/d' config
sed -i '/^CONFIG_SND_SOC_WCD9335=/d' config
sed -i '/^CONFIG_SND_SOC_WCD_MBHC=/d' config
sed -i '/^CONFIG_SND_SOC_WCD938X=/d' config
sed -i '/^CONFIG_SND_SOC_WCD938X_SDW=/d' config
sed -i '/^CONFIG_SND_SOC_WM8524=/d' config
sed -i '/^CONFIG_SND_SOC_WM8904=/d' config
sed -i '/^CONFIG_SND_SOC_WM8960=/d' config
sed -i '/^CONFIG_SND_SOC_WSA881X=/d' config
sed -i '/^CONFIG_SND_SOC_WSA883X=/d' config
sed -i '/^CONFIG_SND_SOC_WSA884X=/d' config
sed -i '/^CONFIG_SND_SOC_MT6358=/d' config
sed -i '/^CONFIG_SND_SOC_NAU8822=/d' config

