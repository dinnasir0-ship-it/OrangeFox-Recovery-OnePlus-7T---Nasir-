# OrangeFox Recovery for OnePlus 7T (`hotdogb`) — Maintainer: Nasir

Ye project tumhari working TWRP `recovery.img` ke exact **kernel**, **DTB**, **DTBO**, **fstab**, aur **QTI decryption blobs** ko use karke **OrangeFox Recovery (Android 12.1 base, DerpFest 17 compatible)** build karne ke liye banaya gaya hai.

## Ismein kya-kya hai?
- `BoardConfig.mk`, `twrp_hotdogb.mk`, `device.mk`, `vendorsetup.sh` — `OF_MAINTAINER=Nasir` aur OnePlus 7T (`1080x2400`, A/B + dynamic partitions + dedicated `recovery` partition) ke saath configured.
- `prebuilt/` — Tumhari working TWRP image se nikala gaya compressed `kernel.gz`, `dtb.gz`, aur `recovery_dtbo`.
- `recovery/root/` — Working `recovery.fstab`, `twrp.flags`, `unified-script.sh`, `prepdecrypt.sh`, `init.recovery.qcom*.rc`, aur QTI Keymaster/Gatekeeper/QSEECom vendor blobs.
- `.github/workflows/build.yml` — Free GitHub Actions cloud build workflow.

---

## Build kaise karein (GitHub Actions - Free)

1. GitHub par ek **naya repository** banao (e.g. `orangefox-oneplus7t-nasir`).
2. Is folder (`C:\Users\nsr_d\.gemini\antigravity\scratch\orangefox-hotdogb`) ki saari files (`.github` folder samet) us repo mein upload / push karo.
3. GitHub repo mein **Actions** tab kholo -> **Build OrangeFox Recovery (OnePlus 7T - Nasir)** workflow auto-run hoga (ya **Run workflow** button dabao).
4. Build complete hone (~25–40 min) ke baad **Artifacts** section se `OrangeFox-Nasir-OnePlus7T-hotdogb` download aur extract karo. Usmein:
   - `OrangeFox-Nasir-hotdogb-recovery.img`
   - `OrangeFox-R11.1_1-Unofficial-hotdogb.zip`
   milenge.

---

## Phone par Safe Test aur Flash kaise karein

Phone ko **Fastboot / Bootloader mode** mein boot karke USB se PC ke `platform-tools` folder se connect karo:

### Step 1: Pehle Temporary Test (Zero Risk!)
```powershell
cd C:\Users\nsr_d\Downloads\platform-tools-latest-windows\platform-tools
fastboot boot OrangeFox-Nasir-hotdogb-recovery.img
```
Isse phone temporary OrangeFox mein boot hoga (purani TWRP safe rahegi):
- Check karo: **Touchscreen** kaam kar raha hai?
- Check karo: **PIN/Pattern daalne par Internal Storage decrypt** ho raha hai?
- Check karo: **About / Settings** mein maintainer naam **Nasir** dikh raha hai?

### Step 2: Agar sab sahi chale toh Permanent Flash
1. OrangeFox ke andar hi `OrangeFox-R11.1_1-Unofficial-hotdogb.zip` ko **Install** kar do (ya fastboot se `fastboot flash recovery OrangeFox-Nasir-hotdogb-recovery.img`).
2. Agar kuch issue aaye, bas reboot karo — purani TWRP wapas aa jayegi.
