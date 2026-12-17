Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539300;
	b=oDK8zr1I5T9O7UYxQrNobnjP3TT+PlGw9W/RkS+sBVZ3ZkR6HgH9hXGlYHBBp8yqK7Gv
	 7r+28E/FSCnYdqDj0lBWap9nM/C7VVKh3LONoTplWR7JDftDb6u44O3/inUTMq7E9A80E
	 BN31ayHDwzrM/Ug7q8owghl50VLsytl/822KH60M/aMi3cYFQNgISrpUolxZ3eIwmmG5C
	 JDHSqK6rQE2kiqhFpnBnlYjs3aSXaofO3LHonvaAJ3nKizTu96/8JNt4uFrBaano0e7t6
	 lQGfQaTQAV5zJIqLaoUBW7pCVLv2BPAE+wYJcI0/e9WZle0HVj0j3b+J6GOlbv4+M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539300;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZNTJKaKE+MOOTdP33u4N+tcBVTALCpMv5bMMsGqpQk8=;
	b=gvPv4qYjOIXmDNGML+RU9bTceRfjxsMHezFCL2F2LO97OuUhjj4cS8AN9oXELsu3Ds6n
	 /GLVObY2y6oZmnOpQ7elMNk3BFNeek9EBnyfz7YuJOHnQhOZZJ8nGBWRhuJBa17yoKZdY
	 0rdHD3QbagVDhD1Vp9VxTxFhXy4uljzazmBCHtoXjgZl+dBG442rD1Wi0h0zWw3JckG/k
	 a8F8i0kbJPfD1dNEbPAn/yGJZ/wy75GEqA1ApBZnkRmlRi29/fYHo7iH9LOmPownxJUs1
	 daYYJiKknYSkcF4QJKoWJF2JAqsA5IMpI3u5s2n2k4pOAlMDatYtSxDO6+SF7i5B3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kc0SzgtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7260606A31D;
	Thu, 17 Dec 2026 20:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kc0SzgtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE311F000DA;
	Thu, 17 Dec 2026 20:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539300;
	bh=ZNTJKaKE+MOOTdP33u4N+tcBVTALCpMv5bMMsGqpQk8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kc0SzgtUbu0l688a+oJlkKg3JRtBm1Tjt3/9fUcDTHTBieOGc1jQF1H08lDg1kEH2
	 79hpilhoqNr/XwvnWizipTHy12Um0CsAUGtuQBao/CuNi0Wnt4ct1JmBWIgLAb/26x
	 7+idUH1UewMF1QDDnXsOPCear4a028JUG5tI1+kPdnZksVnKtnxrbygRESMMGJwvHY
	 4q+kZJYLYvsV2GGkI+IEhwlG3xUqprL8zB4UNMoY06Upwj9ydoSy/rPSFnr6p40Xoo
	 xeOumvNg8grLwFr5uYap/gJYFYXcVnT0TraGW6kAfFtlPn9bUwCBzPzdqsQMX5MEqV
	 nq49cEYURsaDA==
Subject:
 Re: [PATCH wpan v2 2/3] mac802154: Fix the cleanup after a failed start
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org,
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 20:28:19 +0000
Message-ID: <179753929944.3147.13408884097473125631@kernel.org>
In-Reply-To: <20261214-wpan-v2-2-c4688fefa57a@gmail.com>
References: <20261214-wpan-v2-2-c4688fefa57a@gmail.com>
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

Critical: 0 · High: 1 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mac802154_scan_cleanup_locked() (net/mac802154/scan.c) still
  drops the return value of drv_start(local, sdata->required_filtering,…
- [Medium] The patch adds a rule to the ieee802154_ops kernel-doc
  (include/net/mac802154.h): a failed start() "must undo what it did,…
- [Medium] ieee802154: mcr20a: regmap cache desync leaves radio IDLE
  after failed start
- [Medium] mac802154: adf7242_rx_cal_work() keeps running after ifdown on
  start error

--

mac802154: Fix the cleanup after a failed start

With this patch, drv_start() clears local->started when the driver's
start() fails, so later drv_stop() calls return early. It also adds
disable_irq() to the error paths of at86rf230_start(), adf7242_start() and
mcr20a_start(), and makes adf7242 cancel its calibration work. The
ieee802154_ops kernel-doc now says that a failed start must undo its own
work.

> diff --git a/drivers/net/ieee802154/at86rf230.c b/drivers/net/ieee802154/at86rf230.c
> index f1adca942e3dc..416ed8e210d81 100644
> --- a/drivers/net/ieee802154/at86rf230.c
> +++ b/drivers/net/ieee802154/at86rf230.c
> @@ -913,11 +913,16 @@ static int
>  at86rf230_start(struct ieee802154_hw *hw)
>  {
>  	struct at86rf230_local *lp = hw->priv;
> +	int ret;
>  
>  	at86rf230_awake(lp);
>  	enable_irq(lp->spi->irq);
>  
> -	return at86rf230_sync_state_change(lp, STATE_RX_AACK_ON);
> +	ret = at86rf230_sync_state_change(lp, STATE_RX_AACK_ON);
> +	if (ret)
> +		disable_irq(lp->spi->irq);
> +
> +	return ret;
>  }

[Severity: Medium]
With this patch, can adf7242_rx_cal_work() keep running after the
interface is taken down?

The new error path cancels lp->work and clears FLAG_START, but the work
can be armed again afterwards. mac802154_scan_cleanup_locked() calls
ieee802154_mlme_op_post(), which wakes the TX queue, and then ignores
the return value of drv_start(). If adf7242_start() fails there, the
interface stays up with the queue running, and local->started is now
false.

Neither ieee802154_tx() nor adf7242_xmit() checks local->started or
FLAG_START, so the next frame still reaches adf7242_xmit(). With the
IRQ disabled, the wait on tx_complete times out. The err: label then
calls adf7242_cmd_rx() unconditionally, which does:

    mod_delayed_work(lp->wqueue, &lp->work, msecs_to_jiffies(400));

adf7242_rx_cal_work() only checks FLAG_XMIT, not FLAG_START. It calls
adf7242_cmd_rx() again, so it re-arms itself every 400ms and keeps
sending CMD_RC_PHY_RDY and CMD_RC_RX over SPI.

When the interface is closed, ieee802154_stop_device() calls
drv_stop(). drv_stop() now returns early because local->started is
false, so adf7242_stop() and its cancel_delayed_work_sync(&lp->work)
are never reached. The work keeps running with the interface down
until adf7242_remove() cancels it. Before this patch, ifdown always
reached adf7242_stop() in this case.

Should adf7242_rx_cal_work() and the adf7242_xmit() error path check
FLAG_START before re-arming the work? Or should mac802154 stop the TX
path when the restart in the scan cleanup fails?

[Severity: Medium]

The new kernel-doc for start says a failed start "must undo what it did,
because stop is not called after a failed start". Does this error path do
that?

Only enable_irq() is undone here. The SLP_TR change made by
at86rf230_awake() is left in place.

On a timeout, at86rf230_sync_state_change() starts an async recovery and
returns:

    if (!rc) {
        at86rf230_async_error(lp, &lp->state, -ETIMEDOUT);
        return -ETIMEDOUT;
    }

That recovery then reaches at86rf230_async_error_recover():

    at86rf230_async_state_change(lp, ctx, STATE_RX_AACK_ON,
                                 at86rf230_async_error_recover_complete);

So after start() has returned the error, the chip ends up awake in
RX_AACK_ON. It receives and auto-ACKs frames that match its address
filter, while the host IRQ is masked.

at86rf230_stop() does FORCE_TRX_OFF and then at86rf230_sleep(). It is the
only code that puts the chip back to sleep. Because drv_start() now clears
local->started, paths that used to reach at86rf230_stop() no longer do.

One example is a failed ieee802154_resume():

    ret = drv_start(local, local->phy->filtering, &local->addr_filt);
    if (ret)
        return ret;

When the interface is closed after that,
ieee802154_stop_device()->drv_stop() now returns early. The same happens
when a restart fails in mac802154_scan_cleanup_locked() and the interface
is closed later. Before this patch, both paths called at86rf230_stop().

Can this leave the transceiver powered and ACKing after the interface is
down? Can stale IRQ and frame buffer state then be serviced on the next
enable_irq()?

The commit message explains why stop() can't be called right away while
the recovery still uses lp->state. It doesn't explain why the radio is
left awake with no cleanup later.

The other two drivers also leave some state that their own stop()
callbacks would reset:

adf7242_start() doesn't send CMD_RC_IDLE or call adf7242_clear_irqstat()
on its error path.

mcr20a_start() leaves the SEQ interrupt unmasked in DAR_PHY_CTRL2 on its
error path, and it doesn't write MCR20A_XCVSEQ_IDLE.

[ ... ]

> diff --git a/net/mac802154/driver-ops.h b/net/mac802154/driver-ops.h
> index 1f5fe1df3e108..4e6c5c6d920e5 100644
> --- a/net/mac802154/driver-ops.h
> +++ b/net/mac802154/driver-ops.h
> @@ -209,6 +209,10 @@ static inline int drv_start(struct ieee802154_local *local,
>  	smp_mb();
>  	ret = local->ops->start(&local->hw);
>  	trace_802154_drv_return_int(local, ret);
> +	/* A failed start() cleans up after itself, do not call stop() for it */
> +	if (ret)
> +		local->started = false;
> +
>  	return ret;
>  }

[Severity: Medium]
If one of the regmap_update_bits() calls fails here, can the next
start() silently skip the register write it depends on?

mcr20a_dar_regmap uses REGCACHE_MAPLE, and mcr20a_dar_volatile() only
marks DAR_IRQ_STS1..3 as volatile. That means DAR_PHY_CTRL1 and
DAR_PHY_CTRL2 are cached. _regmap_write() updates the cache with
regcache_write() before calling map->reg_write(). It does not roll the
cache back when the SPI write fails. _regmap_update_bits() then
compares against the cached value and skips the bus write when nothing
would change.

So if the DAR_PHY_CTRL1 update to MCR20A_XCVSEQ_RX fails, the cache
holds RX while the chip is still in MCR20A_XCVSEQ_IDLE. The
err_disable_irq path only calls disable_irq().

Before this patch, the scan path happened to repair this. When the
worker's drv_start() failed, mac802154_scan_cleanup_locked() called
drv_stop(), and mcr20a_stop() wrote MCR20A_XCVSEQ_IDLE to
DAR_PHY_CTRL1. That value differs from the cached RX, so the write
reached the chip and the cache matched again.

Now drv_start() clears local->started, so that drv_stop() returns
early. The following drv_start() in mac802154_scan_cleanup_locked()
runs mcr20a_start() again. The DAR_PHY_CTRL1 update sees
MCR20A_XCVSEQ_RX in the cache, skips the SPI write and returns 0. The
driver reports success and local->started becomes true, but the
transceiver stays idle and receives nothing until something else
writes DAR_PHY_CTRL1.

The DAR_PHY_CTRL2_SEQMSK update has the same problem. If it fails, the
cache says the SEQ interrupt is unmasked, and a later start() won't
write it again.

The new kernel-doc says a failed start() must undo its own work.
Should this error path also resynchronize these registers? For
example, it could drop the cached entries with regcache_drop_region()
or mark the cache dirty. Writing MCR20A_XCVSEQ_IDLE back may not be
enough if the bus is still failing.

[Severity: High]

What happens when this path is hit from mac802154_scan_cleanup_locked()?
That caller still ignores the return value:

net/mac802154/scan.c:mac802154_scan_cleanup_locked() {
    ...
    /* Cleanup software stack */
    ieee802154_mlme_op_post(local);
    ...
    drv_stop(local);
    synchronize_net();
    sdata->required_filtering = sdata->iface_default_filtering;
    drv_start(local, sdata->required_filtering, &local->addr_filt);

    return 0;
}

Before this patch, a failed restart there left the driver IRQ enabled and
local->started set to true. For at86rf230, the async recovery put the chip
back into RX_AACK_ON, so the interface kept working.

With this patch, at86rf230_start() calls disable_irq() after -ETIMEDOUT,
mcr20a_start() calls disable_irq() at err_disable_irq, and local->started
is cleared. The interface is still up, though, and
ieee802154_mlme_op_post() has already released the TX queue.

Nothing on the TX path checks local->started:

ieee802154_subif_start_xmit()
  ieee802154_hot_tx()
    ieee802154_tx()
      ieee802154_hold_queue()
      atomic_inc(&local->phy->ongoing_txs)
      drv_xmit_async()

at86rf230 and mcr20a complete TX only from their IRQ handlers:

at86rf230_isr()->...->at86rf230_tx_complete()
mcr20a_irq_isr()->...->mcr20a_handle_tx_complete()

With the IRQ disabled, does the first frame ever complete? If it doesn't,
ongoing_txs stays non-zero and the queue stays held.

In that case, bringing the last interface down would hang while RTNL is
held:

mac802154_slave_close()
  ieee802154_sync_and_hold_queue()
    ieee802154_sync_queue()
      wait_event(local->phy->sync_txq,
                 !atomic_read(&local->phy->ongoing_txs));

This can happen when a scan is aborted or finishes, and the restart in the
cleanup then fails. That includes the end_scan path in
mac802154_scan_worker() after the worker's own drv_start() fails.

The later patch in the series, "mac802154: Hold the RTNL while the scan
worker restarts the device", only moves where RTNL is taken. The cleanup
still ignores the return value of drv_start(), so the problem remains at
the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-wpan-v2-0-c4688fefa57a%40gmail.com
