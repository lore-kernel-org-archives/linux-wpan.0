Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171795;
	b=NCtnaThpbmLvLmew+BnH1lAwzA7ci8AVvt58jSo4ofStxd4yMA+TcfHwlW/lB+tjybeT
	 NPH0za/iHgiNUkrl1sZBNzHrYJ0kHhCo/w6h+JkKQW7eZyatbg5cdBV1oF8bz52NC3pmG
	 jFIcnyutJ7GR0Ojmbq3lKRGwmIJv36VIQoeQOt65fYE/pQWiBxNStZgh6r9IERFu5ifCg
	 rwWOuFyocGgefeyUmD4EcstnPvVgg5Nllzy8huUeus0RBOV0I6FhlqIoPFSdJ5iJCMBI/
	 YsBXIiLx3kSGExAZ8ukTeThKebvza2BwzwTYNLMnz/pwpIlMxxTjGY6CY2En2kPmPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171795;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n2tUdcuNkPBcRiZ31BBXnB+faUoWzT90wKufu3UF4MI=;
	b=mDBKdnL3MHIt6dtVmxcXF5CUuX8yrjJozRb0jA4i6A/ZYXzeINQfWQ++cxS/tb4sgHWQ
	 BACbMB3YMEwg8TYV3Z1CIe7L1vv4c3QY0t2mSFYD5710teRMCjhHiUPNHfyFT/uzgIrJ5
	 9k79PkmBzckCGK+8w4npA1vbHY3QdyqN3Rzxr/MW1aqJxA+xx6sKsUHCFWb8i+RlYgnfW
	 xyA5eoDoxOjPQCpRT5Wiwx7rYvB1PpnG6V3ISh+WY9wK73EcKl2NuHaogkgQjsbV1w7z7
	 cCBa/Hqsl/F0A7JzpjRso2c0SmRx3IZxmuvrJnBfQ42l6j7LuRscFuixurjSX2BCuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNp4n35y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C80606A697;
	Sun, 13 Dec 2026 14:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNp4n35y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21801F00936;
	Sun, 13 Dec 2026 14:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171795;
	bh=n2tUdcuNkPBcRiZ31BBXnB+faUoWzT90wKufu3UF4MI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BNp4n35yoN4CK8FM92E4I5ng1qSPb32G2cGUDF7M0GiBmGU7tiLnzapxC5wMPiDxN
	 NT/kwOtPYRzIbhJjHaJhlqH+0YNHdkRJKa3r1qyXlnZUApQ3NKQMydscG8alm12Amu
	 qVv1J4fhYYYlXHg3DyzOx+TL4D3x7WgvFa35X1x0aiqvp2dByqMY3vwzIG1blZxQ+I
	 jCymPo8WTE4a+6oG5lrkh9cs2NQtTqMTApYgtLKr90wSSNMXp+E5FfOXYcxK0FJZ75
	 Pvz2Qg42Zu5IdjEeZw9t90X+BPxn6+VNSwqtdsHeZ0px7GX/ja9Ne/mLkq+ZuVU46q
	 91MCkyU5OkVXg==
Subject: Re: [PATCH wpan 2/2] ieee802154: mcr20a: Undo a failed start and skip
 stop when not started
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: alex.aring@gmail.com, michael.hennerich@analog.com,
 miquel.raynal@bootlin.com, edumazet@kernel.org, linux-kernel@vger.kernel.org,
 kuba@kernel.org, andrew+netdev@lunn.ch, linux-wpan@vger.kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, davem@davemloft.net
Date: Sun, 13 Dec 2026 14:23:14 +0000
Message-ID: <179717179437.3136.10071016747378533006@kernel.org>
In-Reply-To: <20261212-ieee802154-start-v1-2-ef74692a0b69@gmail.com>
References: <20261212-ieee802154-start-v1-2-ef74692a0b69@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new lp->started flag is a check-then-act gate with no lock.
- [Medium] The patch protects mcr20a_stop() against being called when the
  device is not started, but adds no matching check to mcr20a_start().
- [Medium] The new early return in mcr20a_stop() removes a register write
  that used to bring the regmap cache and the chip back into agreement…
- [Medium] ieee802154: per-driver started flag in mcr20a_stop() masks
  mac802154 core bug

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the sibling
  driver at86rf230 still has both defects that this series fixes in…

--

ieee802154: mcr20a: Undo a failed start and skip stop when not started

This patch disables the interrupt again when one of the register updates
after enable_irq() in mcr20a_start() fails. It also adds a started flag to
struct mcr20a_local, so mcr20a_stop() returns early when the device was not
started successfully. This covers the repeated stop() calls made by the
mac802154 scan code.

> diff --git a/drivers/net/ieee802154/mcr20a.c b/drivers/net/ieee802154/mcr20a.c
> index d7e076397550b..adee96cb6ef3c 100644
> --- a/drivers/net/ieee802154/mcr20a.c
> +++ b/drivers/net/ieee802154/mcr20a.c

[ ... ]

> @@ -533,16 +535,21 @@ mcr20a_start(struct ieee802154_hw *hw)
>  	ret = regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL2,
>  				 DAR_PHY_CTRL2_SEQMSK, 0x0);
>  	if (ret < 0)
> -		return ret;
> +		goto err_disable_irq;
>  
>  	/* Start the RX sequence */
>  	dev_dbg(printdev(lp), "start the RX sequence\n");
>  	ret = regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL1,
>  				 DAR_PHY_CTRL1_XCVSEQ_MASK, MCR20A_XCVSEQ_RX);
>  	if (ret < 0)
> -		return ret;
> +		goto err_disable_irq;
>  
> +	lp->started = true;
>  	return 0;
> +
> +err_disable_irq:
> +	disable_irq(lp->spi->irq);
> +	return ret;
>  }

[Severity: Medium]
mcr20a_stop() now checks lp->started, but mcr20a_start() has no matching
check, and this error path doesn't clear lp->started. Can mac802154 call
mcr20a_start() on a device that is already started?

mac802154_scan_worker() calls drv_stop() without RTNL. It then calls
drv_set_channel() and drv_start() in two separate rtnl_lock() sections:

net/mac802154/scan.c:mac802154_scan_worker() {
    ...
	rtnl_lock();
	ret = drv_set_channel(local, page, channel);
	rtnl_unlock();
    ...
	rtnl_lock();
	ret = drv_start(local, IEEE802154_FILTERING_3_SCAN, &local->addr_filt);
	rtnl_unlock();
    ...
}

Between those two sections, nl802154 abort_scan or mac802154_slave_close()
can run mac802154_abort_scan_locked()->mac802154_scan_cleanup_locked().
The cancel_delayed_work() call there does not wait for the running worker,
so cleanup goes on to its own drv_stop() and drv_start():

worker                              cleanup (RTNL)
drv_stop()
  mcr20a_stop()
    disable_irq()  depth 0->1
    started = false
drv_set_channel()
                                    drv_stop()
                                      mcr20a_stop()  returns early
                                    drv_start()
                                      mcr20a_start()
                                        enable_irq()  depth 1->0
                                        started = true
drv_start()
  mcr20a_start()
    enable_irq()  depth 0, "Unbalanced enable for IRQ" warning

Before this patch, the same interleaving stayed balanced (worker stop 1,
cleanup stop 2, cleanup start 1, worker start 0). Does this warning only
appear once the patch is applied?

Suppose one of the regmap_update_bits() calls also fails in that second
mcr20a_start(). err_disable_irq brings the depth back to 1 but leaves
lp->started true from the cleanup start. The next mcr20a_stop() then passes
the guard and disables again (depth 2). The stop after that is skipped
because started is now false.

Does the interrupt then stay masked across later opens?

> @@ -552,12 +559,17 @@ mcr20a_stop(struct ieee802154_hw *hw)
>  
>  	dev_dbg(printdev(lp), "%s\n", __func__);
>  
> +	/* Not started, or a failed start has already been undone */
> +	if (!lp->started)
> +		return;
> +
>  	/* stop all running sequence */
>  	regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL1,
>  			   DAR_PHY_CTRL1_XCVSEQ_MASK, MCR20A_XCVSEQ_IDLE);

[Severity: Medium]
The err_disable_irq unwind in mcr20a_start() is a driver-local fix.
The lp->started guard here is different: it works around a mac802154
core problem instead of fixing it. Should this part go into the core?

struct ieee802154_local already has a started field. drv_start() sets
local->started = true before it calls ops->start(), and does not clear
it when ops->start() fails. drv_stop() calls ops->stop() without
checking local->started.

mac802154_scan_worker() calls drv_stop() at entry, without RTNL.
mac802154_scan_cleanup_locked() then calls drv_stop() a second time
after a normal scan completion and after a failed drv_set_channel() or
drv_start(). The worker also repeats drv_stop() each time it requeues
itself while the device is suspended or not running.

The previous patch adds the same kind of private flag to adf7242. Every
other driver that does real work in ops->stop() still gets the double
stop.

at86rf230_stop() calls disable_irq() unconditionally, so its IRQ stays
masked after a scan. fakelb_hw_stop() calls list_del(&phy->list_ifup)
unconditionally. On the second stop the entry already holds the
LIST_POISON pointers, so list_del() faults, or CONFIG_DEBUG_LIST
catches it. fakelb sets IEEE802154_HW_PROMISCUOUS, so a scan on it can
reach this path.

The new flag also does not fully protect mcr20a, as noted above.
lp->started is checked and cleared with no lock held. The worker's
unlocked drv_stop() can therefore run at the same time as the
cleanup's drv_stop(), and both can call disable_irq().

Would three core changes cover mcr20a, adf7242, at86rf230 and fakelb
in one place?

- check local->started in drv_stop()
- clear local->started when ops->start() fails
- serialize the worker's drv_stop() against
  mac802154_scan_cleanup_locked(), for example with RTNL around it, or
  with cancel_delayed_work_sync() where the context allows

If the core is fixed that way, is lp->started still needed here? Or
could this patch be reduced to the err_disable_irq unwind? With Cc:
stable on this patch, I'd rather not backport a per-driver flag that
only partly covers a core bug.

[Severity: Medium]
After a failed start, does skipping this XCVSEQ_IDLE write leave the regmap
cache and the chip out of sync?

The DAR regmap uses REGCACHE_MAPLE. mcr20a_dar_volatile() marks only
DAR_IRQ_STS1..3 as volatile, so DAR_PHY_CTRL1 is served from the cache.

_regmap_write() updates the cache before it calls map->reg_write(). It does
not roll the cache back if the bus write fails. _regmap_update_bits() skips
the write when the new value matches the cached one.

Consider a failed start in the scan path:

mac802154_scan_worker()
  drv_start()
    mcr20a_start()
      regmap_update_bits(..., MCR20A_XCVSEQ_RX) fails
        cache now holds RX, chip still IDLE
      goto err_disable_irq
  goto end_scan
  mac802154_scan_cleanup_locked()
    drv_stop()
      mcr20a_stop()  returns early, no IDLE write
    drv_start()
      mcr20a_start()
        regmap_update_bits(..., MCR20A_XCVSEQ_RX)
          matches cache, no bus write
        lp->started = true, returns 0

Before this patch, the stop wrote XCVSEQ_IDLE. That value differed from the
cached RX, so it reached the chip, and the next start really wrote RX.

With the early return, does mcr20a_start() report success while the radio
is not in RX? It would stay that way until something else writes
DAR_PHY_CTRL1, such as the TX completion path or an ifdown/ifup. This
assumes the failed SPI transfer did not take effect on the chip.

DAR_PHY_CTRL2 already has a similar divergence. mcr20a_phy_init() writes
0xFF to it. If the SEQMSK clear in mcr20a_start() fails, the cache says
unmasked while the chip stays masked, and later starts never rewrite it.
That part predates this patch, but the new err_disable_irq unwind doesn't
resync it either.

>  
>  	/* disable irq */
>  	disable_irq(lp->spi->irq);
> +	lp->started = false;
>  }

[Severity: High]
Is lp->started safe to use without a lock here?

mcr20a_stop() checks the flag, then does an SPI write and disable_irq().
disable_irq() waits in synchronize_irq(). Only after that is the flag
cleared. Nothing serializes this against another mcr20a_stop() or
mcr20a_start().

mac802154_scan_worker() calls drv_stop() at entry without RTNL:

net/mac802154/scan.c:mac802154_scan_worker() {
    ...
	drv_stop(local);
	synchronize_net();
    ...
}

At the same time, an RTNL holder can run mac802154_abort_scan_locked().
This happens through nl802154 abort_scan, or through
mac802154_slave_close() when the interface is brought down during a scan.

mac802154_scan_cleanup_locked() uses cancel_delayed_work(), which does not
wait for a running worker. It then reaches its own drv_stop() and
drv_start():

net/mac802154/scan.c:mac802154_scan_cleanup_locked() {
    ...
	cancel_delayed_work(&local->scan_work);
	request = rcu_replace_pointer(local->scan_req, NULL, 1);
    ...
	drv_stop(local);
	synchronize_net();
	sdata->required_filtering = sdata->iface_default_filtering;
	drv_start(local, sdata->required_filtering, &local->addr_filt);
    ...
}

If both callers read lp->started == true before either clears it, both
call disable_irq():

worker                              cleanup (RTNL)
mcr20a_stop()                       mcr20a_stop()
  lp->started is true                 lp->started is true
  regmap_update_bits()                regmap_update_bits()
  disable_irq()  depth 1              disable_irq()  depth 2
  started = false                     started = false
                                    mcr20a_start()
                                      enable_irq()  depth 1
                                      started = true
scan_req is NULL, return

The interface is then left up with its IRQ masked. Later stop/start cycles
only move the depth between 1 and 2.

Isn't this the case the commit message describes, "disables the interrupt
a second time, and it stays disabled after the next start", reached
concurrently instead of sequentially?

In another interleaving, the worker's disable_irq() and started = false
land after the cleanup start. The device then runs with its IRQ masked and
lp->started false until an ifdown/ifup.

What would close this race? Options include a driver mutex around the
start/stop bodies, or holding RTNL around the worker's drv_stop() in the
core and using cancel_delayed_work_sync() where possible.

[Severity: High]
This isn't a bug introduced by this patch, but the sibling at86rf230 driver
appears to have both problems fixed here for mcr20a. They are also fixed
for adf7242 in "ieee802154: adf7242: Undo a failed start and skip stop when
not started". Nothing in the series touches at86rf230.

at86rf230_start() enables the IRQ and then returns the result of a state
change that can time out:

drivers/net/ieee802154/at86rf230.c:at86rf230_start() {
	at86rf230_awake(lp);
	enable_irq(lp->spi->irq);

	return at86rf230_sync_state_change(lp, STATE_RX_AACK_ON);
}

at86rf230_sync_state_change() can return -ETIMEDOUT after its 100 ms wait,
and mac802154_slave_open() never calls stop() after a failed start. Is the
enable_irq() left unbalanced in that case?

at86rf230_stop() also calls disable_irq(lp->spi->irq) unconditionally.
Every scan that runs to completion stops the device twice:

mac802154_scan_worker()
  drv_stop()                          depth 0->1
  mac802154_scan_find_next_chan() fails
  goto end_scan
  mac802154_scan_cleanup_locked()
    drv_stop()                        depth 1->2
    drv_start()                       depth 2->1

at86rf230 sets IEEE802154_HW_PROMISCUOUS, so it supports scanning. Does
its IRQ then stay masked after every completed scan? An ifdown/ifup would
only move the depth from 2 to 1.

The root cause seems to be in the core. drv_stop() calls ops->stop with no
local->started check. drv_start() sets local->started before ops->start
and does not clear it on failure:

net/mac802154/driver-ops.h:drv_start() {
    ...
	local->started = true;
	smp_mb();
	ret = local->ops->start(&local->hw);
    ...
}

Would a guard in drv_stop(), plus clearing local->started when ops->start
fails, cover every driver instead of fixing them one at a time? It would
also avoid the mcr20a lp->started flag disagreeing with local->started
after a failed start.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-ieee802154-start-v1-0-ef74692a0b69%40gmail.com
