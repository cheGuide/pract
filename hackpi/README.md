\### 1. Фаервол (iptables)

HackPi добавляет комплексные правила для управления трафиком. \*\*Полная конфигурация\*\*: \[iptables-rules-backup.txt](config/iptables-rules-backup.txt).



\*\*Основные добавленные правила:\*\*

\- \*\*PREROUTING\*\*: Перенаправление DNS-запросов (порт 53) на локальный сервер.

\- \*\*POSTROUTING\*\*: MASQUERADE для трафика с интерфейса `usb0`.

\- \*\*Пользовательские цепи\*\*: `HACKPI\_INPUT`, `HACKPI\_FORWARD` для фильтрации.



\### 2. Системные службы (systemd)

Были созданы и включены следующие службы (список: \[systemd-services-list.txt](config/systemd-services-list.txt)):

\- `hackpi-responder.service` — инструмент перехвата.

\- `hackpi-dnsmasq.service` — DHCP/DNS сервер.

\- `hackpi-rinetd.service` — проброс портов.

\- `hackpi-autorun.service` — главный сервис запуска.



\*\*Проверить статус всех служб можно скриптом:\*\*

```bash

sudo bash scripts/check-hackpi-services.sh

3\. Конфигурация загрузки и ядра

В файл /boot/config.txt добавлена критическая строка для активации режима USB Gadget:



text

dtoverlay=dwc2

Подробности изменений: boot-config-diff.txt



\### Процесс тестирования

Шаг 1: Подготовка и установка

bash

\# Клонирование и установка (базовые шаги)

git clone https://github.com/wismna/HackPi

cd HackPi

sudo ./install.sh

sudo reboot

Шаг 2: Проверка установки

После перезагрузки выполняется полный аудит:



``` bash

\# Запуск скрипта полного аудита (создает подробный лог)

sudo bash scripts/forensic-audit.sh

```

Этот скрипт проверяет службы, правила iptables, сетевые интерфейсы и модули ядра.



Шаг 3: Проведение атаки

Подключение: RPi Zero 2W → USB-порт целевой ВМ Windows.



Мониторинг: В отдельном терминале запускается мониторинг трафика:



``` bash

sudo bash scripts/monitor-traffic.sh

```

Инициация атаки: На целевой Windows выполняется попытка доступа к несуществующему сетевому ресурсу (\\\\FAKE\_SERVER).



Перехват данных: HackPi перехватывает NTLMv2 хэш.### 1. Фаервол (iptables)

HackPi добавляет комплексные правила для управления трафиком. \*\*Полная конфигурация\*\*: \[iptables-rules-backup.txt](config/iptables-rules-backup.txt).



\*\*Основные добавленные правила:\*\*

\- \*\*PREROUTING\*\*: Перенаправление DNS-запросов (порт 53) на локальный сервер.

\- \*\*POSTROUTING\*\*: MASQUERADE для трафика с интерфейса `usb0`.

\- \*\*Пользовательские цепи\*\*: `HACKPI\_INPUT`, `HACKPI\_FORWARD` для фильтрации.



\### 2. Системные службы (systemd)

Были созданы и включены следующие службы (список: \[systemd-services-list.txt](config/systemd-services-list.txt)):

\- `hackpi-responder.service` — инструмент перехвата.

\- `hackpi-dnsmasq.service` — DHCP/DNS сервер.

\- `hackpi-rinetd.service` — проброс портов.

\- `hackpi-autorun.service` — главный сервис запуска.



\*\*Проверить статус всех служб можно скриптом:\*\*

``` bash

sudo bash scripts/check-hackpi-services.sh

```

3\. Конфигурация загрузки и ядра

В файл /boot/config.txt добавлена критическая строка для активации режима USB Gadget:



``` text

dtoverlay=dwc2

```

Подробности изменений: boot-config-diff.txt



🧪 Процесс тестирования

Шаг 1: Подготовка и установка

``` bash

\# Клонирование и установка (базовые шаги)

git clone https://github.com/wismna/HackPi

cd HackPi

sudo ./install.sh

sudo reboot

```

Шаг 2: Проверка установки

После перезагрузки выполняется полный аудит:



``` bash

\# Запуск скрипта полного аудита (создает подробный лог)

sudo bash scripts/forensic-audit.sh

```

Этот скрипт проверяет службы, правила iptables, сетевые интерфейсы и модули ядра.



Шаг 3: Проведение атаки

Подключение: RPi Zero 2W → USB-порт целевой ВМ Windows.



Мониторинг: В отдельном терминале запускается мониторинг трафика:



``` bash

sudo bash scripts/monitor-traffic.sh

```

Инициация атаки: На целевой Windows выполняется попытка доступа к несуществующему сетевому ресурсу (\\\\FAKE\_SERVER).



Перехват данных: HackPi перехватывает NTLMv2 хэш.

