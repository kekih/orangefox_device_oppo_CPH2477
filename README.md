# OrangeFox Recovery (`fox_12.1`) для Oppo A17 (`CPH2477` / `MT6765G`)

Рабочее неофициальное дерево устройства и облачная сборка **OrangeFox Recovery (`fox_12.1`)** через GitHub Actions для **Oppo A17 (`CPH2477`, `MT6765G`, `aarch64`, Recovery-as-Boot A/B)**.

> **Важно (Recovery-as-Boot):** На Oppo A17 нет отдельного раздела `recovery` — образ рекавери хранится в `boot_a` / `boot_b` (`BOARD_USES_RECOVERY_AS_BOOT := true`, `vendor_boot` пуст). Перед любыми операциями обязательно сохраняйте бэкап `boot_a`, `boot_b`, `vbmeta_a` и `vbmeta_b`!

## Скачать готовую сборку
* **Актуальный релиз (`build-7`, проверено на устройстве):** https://github.com/kekih/orangefox_device_oppo_CPH2477/releases/tag/build-7
* **`OrangeFox-CPH2477-boot.img`** (`67 108 864` байт, `SHA256`: `14644fb3794e39f48ea71b838a6f37b71d70320b129859e7cf550ec91f3ab4ec`)
* **`OrangeFox-R12.0_A12_1-Unofficial-CPH2477.zip`** (`62 353 421` байт, `SHA256`: `505542a68d98628bc6f8e894e27b69c212efcdd042b53520e4236f5d1e0a6b91`)

## Технические особенности порта
* **Платформа и разметка:** `mt6765` (`aarch64`), динамические разделы `super` (`system`, `system_ext`, `vendor`, `product`, `odm`), `metadata` (`md_udc`), `userdata` (`f2fs` / `ext4`), `microSD`, `USB-OTG`.
* **Ядро и DTB:** пребилд-ядро `4.19.191+` (`#10`) и `mt6765.dtb` из [oppo-a17-droidian-halium12](https://github.com/kekih/oppo-a17-droidian-halium12) (фиксы `touchpanel_common_driver.c` и `primary_display.c`).
* **Параметры `boot.img` v2:** `--base 0x00000000 --pagesize 2048 --kernel_offset 0x40080000 --ramdisk_offset 0x51b00000 --tags_offset 0x47880000 --dtb_offset 0x47880000 --header_version 2 --os_version 12.0.0 --os_patch_level 2025-03`.
* **SELinux / LSM:** в cmdline передаётся `security=selinux selinux=1 enforcing=0 androidboot.selinux=permissive`, так как ядро `#10` собрано с `CONFIG_DEFAULT_SECURITY="apparmor"`.
* **USB / Экран / Флаги:** `720×1612` (`portrait_hdpi`), `OF_STATUS_H=110`, яркость `/sys/class/leds/lcd-backlight/brightness` (`2047`), ConfigFS USB для `musb-hdrc` (`recovery/root/init.recovery.mt6765.rc`), `OF_DEFAULT_KEYMASTER_VERSION := 4.1`.

---

## Инструкция по установке (через `fastboot` на слот `_a`)

Этот способ удобен тем, что сохраняет в слоте `_b` вашу основную систему (**Android** или **Droidian Linux**), а **OrangeFox** работает в слоте `_a`:

1. Переведите телефон в режим **fastboot** и отключите проверку AVB для слота `_a` *(на стоке у `vbmeta_a` стоит `flags = 0`, без этого загрузчик сбросит запуск `boot_a` в fastboot)*:
   ```powershell
   fastboot --disable-verity --disable-verification flash vbmeta_a <путь_к_стоковому>\vbmeta_a.img
   ```
2. Прошейте образ OrangeFox в `boot_a`, переключите слот и перезагрузитесь **в режим recovery**:
   ```powershell
   fastboot flash boot_a OrangeFox-CPH2477-boot.img
   fastboot set_active a
   fastboot reboot recovery
   ```
   > **Примечание:** На Recovery-as-Boot обычная команда `fastboot reboot` передаёт ядру флаг `androidboot.force_normal_boot=1` (попытка запуска Android вместо рекавери). Для входа в OrangeFox используйте именно `fastboot reboot recovery` (или зажимайте аппаратную кнопку Recovery при включении).

### Переключение между OrangeFox (`_a`) и Droidian / Android (`_b`)
* **Вернуться в Droidian / Android (слот `_b`):**
  ```powershell
  fastboot set_active b
  fastboot reboot
  ```
* **Снова открыть OrangeFox (слот `_a`):**
  ```powershell
  fastboot set_active a
  fastboot reboot recovery
  ```

---

## Сборка в облаке (GitHub Actions, 0 ГБ на ПК)
1. Сделайте Fork этого репозитория на свой аккаунт GitHub.
2. Откройте вкладку **Actions → Build OrangeFox R12.1 (Oppo A17 / CPH2477) → Run workflow** (ветка `fox_12.1`).
3. Сборка скачивает `OrangeFox fox_12.1` (~35–40 минут работы), компилирует `bootimage` и автоматически публикует `OrangeFox-CPH2477-boot.img`, `.zip` и `SHA256SUMS.txt` в **Artifacts** и **Releases**.
