# Local deviations from the UniXNU framework checkout (HEAD f383c9f)
#
# This file records every edit made to the framework checkout at
# ~/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/ that is NOT in the
# upstream UniXNU/UniXNU repository. The checkout is a local clone used to
# build the chenfeng device; if it is ever re-cloned or updated, these
# deviations must be re-applied (or, preferably, fixed upstream) or the
# chenfeng kernel build will fail the same way again.
#
# 1. patches/xnu/zzz-boot-progress.patch — ONE hunk removed (2026-12-05)
#    Removed hunk: @@ -773,7 +775,9 @@ for bsd/kern/bsd_init.c, which wraps
#    sheng_pmgr_run() with boot_progress_stage() calls.
#    Reason: the hunk's context (the XNU_SHENG_PMGR block) is added by the
#    DEVICE patch sheng-platform-power.patch, but the framework applies its
#    OS series (which contains zzz-boot-progress.patch, plan index 56)
#    BEFORE the device series (sheng-platform-power.patch, plan index 59).
#    The kernel build failed with:
#      error: patch failed: bsd/kern/bsd_init.c:773
#      error: bsd/kern/bsd_init.c: patch does not apply
#    The removed hunk was moved verbatim to the chenfeng device repo as
#    chenfeng/patches/xnu/chenfeng-boot-progress-sheng.patch, listed in the
#    device series immediately after sheng-platform-power.patch (and after
#    zzz-boot-progress.patch, so kern/boot_progress.h already exists).
#    Upstream fix would be: move the sheng hunk out of zzz-boot-progress
#    into a patch that applies after the device's sheng patch, or document
#    that device series patches must not be depended on by OS series
#    patches. Peridot last built 2026-11-15 against an older framework;
#    this hunk was presumably added to zzz-boot-progress.patch after that
#    (framework HEAD is merge PR #342, sheng-cpufreq work).
#    Original hunk kept at /tmp/zzz-boot-progress.orig (ephemeral; the
#    authoritative copy is the device patch above).
#
# 2. patches/xnu-12377/zzz-boot-progress.patch — ONE hunk removed (2026-12-10)
#    Same hunk, same reason, for the xnu-12377 copy of zzz-boot-progress.patch:
#    the @@ -778,7 +780,9 @@ hunk for bsd/kern/bsd_init.c wraps
#    sheng_pmgr_run() with boot_progress_stage() calls, but the XNU_SHENG_PMGR
#    block only exists after the DEVICE patch sheng-platform-power.patch, and
#    the framework applies its OS series BEFORE the device series. The kernel
#    build failed with:
#      error: patch failed: bsd/kern/bsd_init.c:778
#      error: bsd/kern/bsd_init.c: patch does not apply
#    NOTE: §6.162 misattributed this failure to sheng-platform-power.patch.
#    Reproduced 2026-12-10 in a scratch tree (pristine xnu-12377 + the 75
#    arch patches): the failing patch is the framework's zzz-boot-progress.patch
#    itself — sheng-platform-power.patch applies cleanly to the framework-patched
#    tree. The removed hunk was moved verbatim to the chenfeng device repo as
#    chenfeng/patches/xnu-12377/chenfeng-boot-progress-sheng.patch, listed in
#    the xnu-12377 device series immediately after sheng-platform-power.patch.
#    Repo-carried fix: unixnu/patches/zzz-boot-progress-xnu-12377.patch,
#    applied by setup.sh (apply_patch_once, so re-runs skip it).
#    Upstream fix would be the same as entry 1.
