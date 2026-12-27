# Laptop kept disconnecting from Wi-Fi

**Device:** my own Lenovo laptop, Windows 11 Home, Intel Wi-Fi 7 BE201 adapter

**Result:** fixed by updating the Wi-Fi driver, with no repeat of the problem since

## Problem

My laptop kept dropping its Wi-Fi connection at random.

## What I checked

| Check | Result | What it told me |
| --- | --- | --- |
| Were other devices losing Wi-Fi too? | No, they stayed connected | The router and internet service were probably fine |
| Did it happen on a different Wi-Fi network? | Yes, it kept dropping | The problem followed the laptop, not the network |

## Likely cause

Both checks pointed to the laptop itself, so I suspected the Wi-Fi driver. A driver is the software that lets Windows control a piece of hardware.

## Fix

In December 2026, I used Intel Driver & Support Assistant to install the updated Wi-Fi driver. The random disconnects stopped and have not come back.

## What I learned

Find out whether a problem affects one device or all of them before changing anything. Two quick checks kept me from changing router settings that weren't the cause.

## What I would add next time

- Write down the old and new driver versions, so the change can be undone if needed.
- Check the adapter's history in Device Manager for errors before updating.
