# Release: handing a gate to Josef

## What to produce (in the project's shared files folder)
- `HDGL-Substrate-RF-gateN.zip`: `git archive` of HEAD + `build/`
  (image, gate logs, a sample wav). A ready-to-boot image he can `dd`.
- `HDGL-Substrate-RF-gateN.bundle`: `git bundle create X HEAD master`. One
  bundle holds the **whole history**: imports, gate 1 … gate N, one OS.
  Without `HEAD` a clone has no checkout.

`scripts/package.sh N /path/to/out` does both.

## The commands to give him (Windows PowerShell or any shell)

First time, a new folder (a bundle is cloned, not fetched):

    git clone -b master HDGL-Substrate-RF-gateN.bundle HDGL-Substrate-RF
    cd HDGL-Substrate-RF

To publish it to a new empty GitHub repo he created himself:

    git remote add github https://github.com/stealthmachines/HDGL-Substrate-RF.git
    git push github master

Later gates, inside the existing clone:

    git pull ..\HDGL-Substrate-RF-gateN+1.bundle master
    git push github master

Never `--force` on a branch he has published; never delete branches.

## Report shape
1. Outcome line: which gates pass, with counts.
2. What the new gate proves (bullets with numbers).
3. "Plainly": what is digital, what is approximate, what wasn't tested on
   real hardware.
4. Commit id, "authored and committed as you, not pushed", the commands.
