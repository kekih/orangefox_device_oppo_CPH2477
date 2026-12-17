# OrangeFox Recovery (`fox_12.1`) Device Tree for Oppo A17 (`CPH2477` / `MT6765G`)

Неофициальное дерево устройства и автоматическая облачная сборка **OrangeFox Recovery (`fox_12.1`)** через GitHub Actions для **Oppo A17 (`CPH2477`, `MT6765G`, A/B Recovery-as-Boot)**.

> **Внимание:** На Oppo A17 нет отдельного раздела `recovery` — рекавери вшивается в `boot` (`BOARD_USES_RECOVERY_AS_BOOT := true`).
> Перед прошивкой обязательно сделайте бэкап `boot_a` / `boot_b` и проверяйте новые сборки сначала через `fastboot boot` или на неактивном слоте!

## Что включено
* Пребилд-ядро `4.19.191+` (`#10`) и DTB с уже исправленным тачскрином (`touchpanel_common_driver.c`) и восстановлением подсветки после сна (`primary_display.c`) из [oppo-a17-droidian-halium12](https://github.com/kekih/oppo-a17-droidian-halium12).
* Разметка динамических разделов `super` (`system`, `system_ext`, `vendor`, `product`, `odm`), `metadata`, `userdata` (`f2fs` + `ext4`), `microSD`, `USB-OTG`.
* Экран `720×1612` (`portrait_hdpi`), параметры выреза (`OF_STATUS_H=110`), яркость (`lcd-backlight`, max `2047`).
* Сборка в облаке без затрат места на ПК: `.github/workflows/build-orangefox.yml` -> вкладка **Actions** и **Releases**.
