# Release: handing a gate to Josef

## What to produce (in the project's shared files folder)
- `HDGL-Substrate-RF-gateN.zip` (N = the version name, never reused): `git archive` of HEAD + `build/`
  (image, gate logs, a sample wav). A ready-to-boot image he can `dd`.
- `HDGL-Substrate-RF-gateN.bundle`: `git bundle create X HEAD master`. One
  bundle holds the **whole history**: imports, gate 1 … gate N, one OS.
  Without `HEAD` a clone has no checkout.

`scripts/package.sh N /path/to/out` does both.

## Versions never overwrite each other (Josef, 2026-12-18)
- Every delivery is a **new version name** (`gate1` … `gate4`, `gate4b`,
  `gate4c`, …; playbook `playbook-1`, `playbook-2`, …). Its files carry the
  name: `HDGL-Substrate-RF-gate4c.zip`, `HDGL-Substrate-RF-gate4c.bundle`.
  Never reuse a name, never replace a delivered file.
- On his machine: each version is cloned into **its own folder** named
  after the version. Nothing is ever pulled into an older folder.
- On GitHub: each version is pushed as **its own branch** (`gate4c`) plus a
  tag (`release-gate4c`). `master` is left as it is unless Josef decides to
  move it. Never force-push, never delete a branch.

## The commands to give him (Windows PowerShell)

Run in the folder holding the bundles (cloned folders get a `-git` suffix
so they don't collide with the unzipped release folders):

    cd "C:\Users\Owner\Downloads\Deploy World Computer"
    $v = "gate4c"
    git clone -b master "HDGL-Substrate-RF-$v.bundle" "HDGL-Substrate-RF-$v-git"
    git -C "HDGL-Substrate-RF-$v-git" push https://github.com/stealthmachines/HDGL-Substrate-RF.git "HEAD:refs/heads/$v" "HEAD:refs/tags/release-$v"

Same for the playbook with `HDGL-Substrate-RF-playbook-<n>.bundle` and the
playbook repo URL. `git fetch`/`git pull` only work inside a cloned folder:
a bundle on its own is always `git clone`d first.

## Report shape
1. Outcome line: which gates pass, with counts.
2. What the new gate proves (bullets with numbers).
3. "Plainly": what is digital, what is approximate, what wasn't tested on
   real hardware.
4. Commit id, "authored and committed as you, not pushed", the commands.
