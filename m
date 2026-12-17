Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539302;
	b=AXnR1iJ+KCMeSP9JT63i9i2R0RQN9FLOba+UAdhcvDFgIfFZdADQkgCVzqpOiZrGamEe
	 cSlCFmZihP5OT6t/VwtiIhbrKYF0g9B7X3QN6MAJ69FHhwmJ+X88X/v5btN0xNoPuAAA2
	 Z7ntFT4JEBu0ZV26F/gQur08S6BxAeGhd7yy+hKNASAfGXNY9E0J4B00XQRs6u5YhZoHh
	 NEPBc6la8ooGfeis9RTTmrh5oABNimu0FVLVUtWDO3JbTPxQiUaV41H/rxhcuoESCOVeq
	 0GOej5WNowXsGlWhNqye3vMf+nnqdHKjobXlkWHwGKbV5CiQ785iUZLOM2Z2gcOcpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539302;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E/hS5cJSM5yuc96xnLb4A7+9xDahvC05tXIMVDgLjak=;
	b=Ku9O6qM68dR7DOVmMM8jvuxP1HN4ZItcv5HU7C4YPlPEcF8ytjg4psuJgirjJebi+jGC
	 CQEi8mK3FUhQKhLYFJWroHfleC/HayyEth40KwKS/G8kGVYJG9VRT/ZZPw4n1XI+UiuP8
	 b/b0u5hwBRQ9e5OfHL0v6QCUVhlp2pcf+W29fC60JGsESxjbtSH+wFUICsx4UFD9/cnnE
	 eex35yOGXw+abZAeVEey2c8w372nkuymUBaP9dkLZyzXxL/0buHQOmRmjYP9wTJ3nfBSC
	 lMZu8nHqKIacVqBLcEhom+vORk94SKb0EAP/YNsbMWOij+hSA8NOAXwBgc6VFYDQNnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGUpHjRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FBD606A334;
	Thu, 17 Dec 2026 20:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGUpHjRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FF91F000DB;
	Thu, 17 Dec 2026 20:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539301;
	bh=E/hS5cJSM5yuc96xnLb4A7+9xDahvC05tXIMVDgLjak=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lGUpHjRvUm0oMkujyRmVW+PSdJYJiFTOmURuLbKvtxr2VRdBAUkKcH3+wsm8ehnEZ
	 DDGRbOEPpiIlyol4RKhNeA6Ma8Yh9SCeeqzsaELcgBBDdGw4ajvztziBym+5+cKRRH
	 tUSsdmmbC/ModZ1UjX0TIljm0VI1v0hvoS/k3ZS3xSmF0Zm8HO37peVN9v83meezUH
	 u2EB56bDi5mRsHP5AcdhTTIGY+dj7e1JTVSIcz5wqbZ1IXVjzJwcdC2EkGBXns0/C2
	 rOcBUMcM2+/8jKV8qrKKT1nM7cMqaoElwbOxpcX6fNsNTBXqouud4SXrFKWKaZUuAK
	 gkFUVHd0dbZng==
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org,
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 20:28:20 +0000
Message-ID: <179753930077.3147.17570472238002352306@kernel.org>
In-Reply-To: <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
References: <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch serializes only the first part of each channel hop
  in mac802154_scan_worker() against the abort path.
- [Medium] mac802154: RTNL hold turns scan worker synchronize_net() into
  IPI storms

Pre-existing issues:
- [Medium] mac802154_scan_cleanup_locked() uses the non-sync
  cancel_delayed_work().
- [Low] The block comment above mac802154_scan_cleanup_locked()
  (scan.c:28-42) says completions are 'asynchronous, not locked by the…
- [Low] The header comment in scan.c (lines 39-41) says 'The sub-
  interface and device driver module get both their reference counters…

--

mac802154: Hold the RTNL while the scan worker restarts the device

This patch makes mac802154_scan_worker() take the RTNL before calling
drv_stop() and hold it until drv_start() returns. An abort running
mac802154_scan_cleanup_locked() can then no longer interleave with the
stop/set_channel/start sequence. The worker also returns early if the
scan was aborted before it got the RTNL.

> diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
> index b590cfb70dac3..12a2e96304e5a 100644
> --- a/net/mac802154/scan.c
> +++ b/net/mac802154/scan.c
> @@ -181,6 +181,17 @@ void mac802154_scan_worker(struct work_struct *work)
>  	u8 page, channel;
>  	int ret;
>  
> +	/* Keep the rtnl until the device is started again, so that aborting the
> +	 * scan cannot stop and start the device in between.
> +	 */
> +	rtnl_lock();

[Severity: Medium]
Does holding the RTNL from here change the cost of every channel hop?

synchronize_net() picks the RCU flavour depending on the RTNL:

	if (from_cleanup_net() || rtnl_is_locked())
		synchronize_rcu_expedited();
	else
		synchronize_rcu();

Before this patch, the drv_stop() and synchronize_net() at the top of
mac802154_scan_worker() ran without the RTNL, so they used a plain
synchronize_rcu(). Now rtnl_is_locked() is always true at that point,
so every channel hop does a synchronize_rcu_expedited(). That sends
IPIs to all non-idle CPUs and can disturb nohz_full or isolated CPUs.
A full scan of page 0 can do this up to 27 times.

The retry path is affected too. The local->suspended and
ieee802154_sdata_running() check only runs after drv_stop() and
synchronize_net(). While the device is suspended or the interface is
down, the worker takes the RTNL and runs an expedited grace period
every 1000 ms, even though drv_stop() returns early when
local->started is false.

The RTNL hold time per hop grows as well. It now covers the driver
stop() callback, the grace period, set_channel() and start(). For
atusb, atusb_stop() calls usb_kill_anchored_urbs() and then
usb_control_msg_send() with a 1000 ms timeout, and atusb_channel()
sleeps for up to 11 ms. adf7242_stop() calls
cancel_delayed_work_sync() and does SPI transfers. Unrelated rtnetlink
operations on the whole system wait behind all of this.

The commit message doesn't mention this cost. Could the suspended and
running check be done before drv_stop() and synchronize_net(), so the
retry path does not hit the expedited grace period? And is an
expedited grace period under the RTNL on every hop acceptable here, or
could the worker be serialized against mac802154_scan_cleanup_locked()
with something narrower than the RTNL?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch. The
block comment above mac802154_scan_cleanup_locked() in net/mac802154/scan.c
still says:

 * - Completions are asynchronous, not locked by the rtnl and decided by the
 *   scan worker.

With this change, mac802154_scan_worker() holds the RTNL from entry until
drv_start() returns. The end_scan path also runs
mac802154_scan_cleanup_locked() under the RTNL.

The baseline end_scan path already took the RTNL, so the comment was
already wrong before this patch.

Could the comment be updated now that the worker's locking is changing?

[Severity: Low]
This isn't a bug introduced by this patch either. The same header comment
says:

 * - The sub-interface and device driver module get both their reference
 *   counters incremented whenever we start a scan, so they cannot disappear
 *   during operation.

mac802154_trigger_scan_locked() doesn't appear to take any netdev or
module reference.

The only hold in the scan path is the per-invocation netdev_hold() in
mac802154_scan_worker(). The comment next to that netdev_hold() says
sdata->dev can be freed asynchronously by DEL_INTERFACE or PHY teardown,
so the two comments contradict each other.

Should this part of the header comment be corrected as well?

> +
> +	/* The scan was aborted and the device is already restarted */
> +	if (!mac802154_is_scanning(local)) {
> +		rtnl_unlock();
> +		return;
> +	}

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. Can a
stale worker instance still pick up a newer scan at this check?

mac802154_scan_cleanup_locked() uses the non-sync cancel_delayed_work().
A worker that is already blocked in rtnl_lock() keeps running after the
cancel. Suppose an abort and then a new trigger both get the RTNL before
that worker does:

abort
mac802154_scan_cleanup_locked()
    clear_bit(IEEE802154_IS_SCANNING, &local->ongoing);
    cancel_delayed_work(&local->scan_work);   /* running, so no-op */

NL802154_CMD_TRIGGER_SCAN
mac802154_trigger_scan_locked()
    local->scan_channel = -1;
    set_bit(IEEE802154_IS_SCANNING, &local->ongoing);
    queue_delayed_work(local->mac_wq, &local->scan_work, 0);

stale worker
mac802154_scan_worker()
    rtnl_lock();
    if (!mac802154_is_scanning(local))   /* bit is set again */

The stale worker then scans the first channel of the new request. Its
queue_delayed_work(..., scan_duration) fails because an instance is
already pending.

The pending instance runs right away on the ordered mac_wq. It calls
drv_stop() and flushes rx_beacon_list, so the first channel gets almost
no dwell time and its beacons are dropped.

This check only tests the bit, so it can't tell a scan that was aborted
and re-triggered from the scan this worker was queued for. The baseline
worker behaved the same way, because it read the new scan_req under RCU.

[ ... ]

> @@ -244,14 +255,13 @@ void mac802154_scan_worker(struct work_struct *work)
>  	local->scan_page = page;
>  	local->scan_channel = channel;
>  
> -	rtnl_lock();
>  	ret = drv_start(local, IEEE802154_FILTERING_3_SCAN, &local->addr_filt);
> -	rtnl_unlock();
>  	if (ret) {
>  		dev_err(&sdata->dev->dev,
>  			"Restarting failure after channel change, aborting (%d)\n", ret);
>  		goto end_scan;
>  	}
> +	rtnl_unlock();
>  
>  	if (scan_req_type == NL802154_SCAN_ACTIVE) {
>  		ret = mac802154_transmit_beacon_req(local, sdata);

[Severity: Medium]
Once the RTNL is dropped here, can an abort still have its PHY restore
undone by the worker?

The rest of the hop in mac802154_scan_worker() runs without the RTNL and
without checking mac802154_is_scanning() again:

mac802154_scan_worker()
    rtnl_unlock();
    mac802154_transmit_beacon_req(local, sdata);   /* active scans only */
    ieee802154_configure_durations(wpan_phy, page, channel);
    queue_delayed_work(local->mac_wq, &local->scan_work, scan_duration);

An abort can land in this window, either from NL802154_CMD_ABORT_SCAN
via mac802154_abort_scan() or from mac802154_slave_close() during
ndo_stop. mac802154_scan_cleanup_locked() then clears
IEEE802154_IS_SCANNING. Its cancel_delayed_work() does nothing because the
work is running. It also restores the operating channel and durations:

	drv_set_channel(local, wpan_phy->current_page,
			wpan_phy->current_channel);
	ieee802154_configure_durations(wpan_phy, wpan_phy->current_page,
				       wpan_phy->current_channel);

When the worker resumes, three things can go wrong.

First, an active scan sends a Beacon Request on the restored operating
channel after the scan has ended. Suppose the scanning interface was
closed while a monitor interface keeps open_count > 0. Does the late
Beacon Request then trigger this check in ieee802154_mlme_tx_locked()?

	if (WARN_ON_ONCE(!netif_running(sdata->dev)))
		return -ENETDOWN;

Second, ieee802154_configure_durations(wpan_phy, page, channel)
overwrites the symbol_duration, lifs_period and sifs_period values that
the cleanup just restored. It replaces them with the scan channel's
values, for example 50 us per symbol for page 0 channel 0 instead of
16 us for channels 11-26.

Third, the re-queued worker takes the new !mac802154_is_scanning() early
return, so nothing fixes the durations. The wrong IFS timings stay in
use until the next channel change.

The commit message says the worker and the abort cleanup "can mix in
several ways". Would it close this window to move
ieee802154_configure_durations() before rtnl_unlock(), and to check the
scan state again before sending the beacon request?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-wpan-v2-0-c4688fefa57a%40gmail.com
