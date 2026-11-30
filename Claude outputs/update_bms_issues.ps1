# Posts the BMS master 1.0.0 status comments and closes the finished issues.
# Run from any folder after "gh auth login":  powershell -ExecutionPolicy Bypass -File .\update_bms_issues.ps1
$ErrorActionPreference = "Stop"
$repo = "BDMPowertrain/bms_master"

# ---- #2 (close)
$body = @'
**Done in 1.0.0** (`063b7c7`).
- CHG_MODE input removed with R24, R25, C14 and U8. No `CHG_MODE` / `CHG_MODE_N` nets remain.
- J3-18 (TIM GPIO_5, PB1) now carries `OCD` from the current sensor (#1).
- The old 6-pin J5 harness was split into separate connectors: J5 is now the current sensor, BMS_OK moved to J7 and SDC sense to J8. So there is no J5-3 left to reassign.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 2 --repo $repo --body-file $f
gh issue close 2 --repo $repo --reason completed
Remove-Item $f
Write-Host "#2 done"

# ---- #3 (close)
$body = @'
**Done in 1.0.0** (`063b7c7`).
- WDT_KICK sheet pins and wire removed; no WDT_KICK anywhere. ERC: 0 errors, no `hier_label_mismatch`.
- BMS_OK & Indicators notes rewritten for the 2-input AND (U4 = NFAULT AND MCU_BMS_OK), the R17 pull-down and the STM32 IWDG in hardware mode (no external watchdog). The watchdog-latch caution box is deleted; the layout note no longer mentions TPS3430 or WDT_CRST.
- Also fixed in this release: the D4 LED (R16) and the R18 readback now sit on `BMS_OK_LOGIC` (U4.Y), ahead of R15, so they see a full 0 / 3.3 V instead of the ~1.6 V divided line.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 3 --repo $repo --body-file $f
gh issue close 3 --repo $repo --reason completed
Remove-Item $f
Write-Host "#3 done"

# ---- #4 (close)
$body = @'
**Resolved by design in 1.0.0** (`063b7c7`): no second sense input.
- The BMS lives in the pack, and the pack is only ever on the car or on the charging cart. J8 (1 = `SDC_SENSE_RTN`, 2 = `SDC_SENSE`) is the single sense input. The car harness wires it to the end of the Shutdown Circuit; the cart harness wires the same pins to the end of the Charging Shutdown Circuit.
- The two circuits are never connected at the same time, so no steering diodes are needed and neither can feed the other.
- U7 path unchanged: R23 10k (~1.1 mA from 12 V), R22 22k, `SDC_OK_N` → J3-20 (PC14). Firmware still balances only while `SDC_OK_N` is low.
- Item 2 (CHG_MODE) closed with #2.
- To do on the cart: wire its Charging Shutdown Circuit tap to the pack LV connector pins that carry SDC_SENSE / SDC_SENSE_RTN, using the same GLV return.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 4 --repo $repo --body-file $f
gh issue close 4 --repo $repo --reason completed
Remove-Item $f
Write-Host "#4 done"

# ---- #8 (close)
$body = @'
**Done in 1.0.0** (`063b7c7`).
- J3/J4: **TFM-115-32-S-D-A-K-TR** (lead style -32). TIM mate unchanged: **SFM-115-02-L-D-A-K-TR**.
- Samtec mated height, TFM -32 to SFM -02: **11.81 mm**.
- Standoffs: 5 × Harwin **R30-1611200** (12 mm M3 F-F nylon; 0.19 mm long so the connectors are never forced) with 10 × Essentra **50M030050P006** M3 × 6 screws (H6–H20 on the Mechanical sheet).
- Same pin count, pitch and footprint, so no nets changed.
- Not recorded here: the original clearance problem and the enclosure check.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 8 --repo $repo --body-file $f
gh issue close 8 --repo $repo --reason completed
Remove-Item $f
Write-Host "#8 done"

# ---- #1 (keep open)
$body = @'
**Status at 1.0.0** (`063b7c7`): mostly built; three gaps left for rev B.

Built:
- U10 OPA2333 unity-gain followers on UOUT and UREF, with 10k input series (R28, R29) and 1k / 1 µF filters (R30/C16, R31/C17, ~159 Hz).
- C19 100 nF on the sensor supply (UC = +3V3) at J5.
- OCD → R32 10k pull-up → R27 1k → J3-18 (PB1), with ESD.
- ESD9B5.0ST5G on OCD, UREF, UOUT at J5 and on UREF, UOUT at J6.
- Raw UOUT / UREF / GND pass-through to the BSPD on J6.

Gaps:
1. **J4 pin map differs from this issue and tim_firmware#29.** Built: `CURRENT_OUT` on J4-1/2 (ADC1_IN1, PA0), `CURRENT_REF` on J4-5/6 (ADC1_IN2, PA1), `BOARD_TEMP` on J4-9/10 (ADC1_IN3, PA2). The issue expected Vout on PA1, Vref on PA3 and PA2 unused. Either update the firmware pin map to the board, or move the nets in rev B. The NTC on PA2 is harmless electrically, but its 100 nF makes the UART bootloader unusable on this board (SWD is unaffected).
2. **1 MΩ pull-downs on raw UOUT / UREF are not fitted.** An unplugged sensor leaves the op-amp inputs floating instead of reading 0 V.
3. **The sensor header is Micro-Fit J5 (43650-0501), not JST.** J5 order is 1 OCD, 2 UREF, 3 UOUT, 4 GND, 5 UC; the sensor's is 1 UC, 2 GND, 3 Uout, 4 Uref, 5 OCD. The harness (PAP-05V-S at the sensor end) must cross over to match.

The optional 100 Ω BSPD series resistors were not fitted.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 1 --repo $repo --body-file $f
Remove-Item $f
Write-Host "#1 done"

# ---- #5 (keep open)
$body = @'
**Status at 1.0.0** (`063b7c7`): items 1, 2, 3 and 5 are done (daisy-chain notes, layout notes, BMS_OK notes, block-diagram specs).

Left (item 4, sheet titles):
- Connectors: "BMS Comminication Connectors" (×2) → "Communication".
- Connectors: "Current Sensor & Passthough" → "Passthrough".
- BMS_OK & Indicators: "Indcator Leds & Feedback" → "Indicator LEDs & Feedback".
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 5 --repo $repo --body-file $f
Remove-Item $f
Write-Host "#5 done"

# ---- #6 (keep open)
$body = @'
**Not done in 1.0.0** (`063b7c7`). Pin 5 is still `MISO/RX` in `RemoteLibrary/symbols/remote_bq79600pwrq1.kicad_sym` and in the schematic's cached copy. The net is correct (`SPI.MISO` → J3-22). Fix the library symbol, then run Update Symbols from Library.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 6 --repo $repo --body-file $f
Remove-Item $f
Write-Host "#6 done"

# ---- #7 (keep open)
$body = @'
**Not done in 1.0.0** (`063b7c7`). +5V is still on J3-3/4 and passed as `5V` to every sheet. Nothing on the board uses it: the netlist's +5V net is only J3-3 and J3-4. The Project Architecture note now says so. Rev B: add no-connect flags on J3-3/4 and remove the 5V labels and sheet pins.
'@
$f = New-TemporaryFile; Set-Content -Path $f -Value $body -Encoding utf8
gh issue comment 7 --repo $repo --body-file $f
Remove-Item $f
Write-Host "#7 done"
