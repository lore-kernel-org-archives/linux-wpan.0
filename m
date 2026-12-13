Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171794;
	b=WIzE5qQKl3PzajJqrt+leBPCyJMUZrFdObt7AvkB8v/DjeTHmiOX9bKE6Jg/j43EnSgY
	 ReoTQIRR7ArbhVB/uWFViNKiw/ujwd5H72eBS2VAvJvocf6Z2W2/ZtBTzfr5TWPp/G/Dc
	 +6/shY0Jp7neEpJr7RGjc/cb86zLz3gyoSMWya+Qor9l1f0uW7FXZ+MbyTVNtyDL0aNlq
	 f5barLv1li5ubXS+SrhRMwbUd702yFpmlVuP093T8u84o/DG30YFNGxolrCp1NfkjKUoG
	 8iFbq1MyzlUCTn1sf2Xka2Spq6kMOxPXKNWPCTeBNgaoZyI+6q/pOyDr3zRicNin+2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WuzlK/ZAvf/LnxhCO8YMrnldG+booqA50JE9PDnYcjA=;
	b=iaY5Ek9MyYXijWxyPNOkIochhdv/kZIMvM+zVKZce3AzU17yC7jdVojNY+0qLvRvLCx+
	 2V+NOvFNaPYvumVW8buzYLFBwkMHc5qdkEq90bZvjI8909Fh1uGMtwkzU/GfICNBut4S6
	 ECakYTwSM21l8TcC8oMUnaL7e5nXjcc5zZjPYazm8AhBnxHc/oRBzK7CTv6dYnqwqlhFf
	 Hbo3OTbpxOnMxUmCfEizDsBGBG1tvK3AObsXxP6m+z4Y+iAW0CPI8QNSlvrOYS8s5+TYh
	 GYlzzzoVXUc7mRemQ63ZqzOO3OkYnUnJsGDKVPyb3kw1h7/OVTma/1C1bzOjjOb03YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzkaBiif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AAF606A339;
	Sun, 13 Dec 2026 14:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzkaBiif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941951F00936;
	Sun, 13 Dec 2026 14:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171794;
	bh=WuzlK/ZAvf/LnxhCO8YMrnldG+booqA50JE9PDnYcjA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LzkaBiifgNP5aLJnXXh8K1CE3ZNln95d5hCMFZZAnjNDrtb8TSZqxCG7Jj02JEtKL
	 lE9u5O/aR79dtHBtc9gRwwr2Aw+XxEBM9ouM/EfsvEZF5OhKggS9v/tFtBWl4OSWng
	 GFdDzOSPah4hh+dsELHQbeyvSCz9gWk4H49O+Pv8tDjuLCHAEZ9YxcG0KExCBevILc
	 UJJrdcx8nej8lNdAbvv+eUNGGEntKHClbfBa5pxGmv2Q9MlYLnPVHj0KJvlY9T8+L8
	 WcRnhGUrI++BMzKPWn6zWvzMNDT0/07gMhsNUnqU+K3rKemngjTNHpPbvUzkIyneur
	 6kGBoz9AObWFQ==
Subject: Re: [PATCH wpan 1/2] ieee802154: adf7242: Undo a failed start and
 skip stop when not started
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: alex.aring@gmail.com, michael.hennerich@analog.com,
 miquel.raynal@bootlin.com, edumazet@kernel.org, linux-kernel@vger.kernel.org,
 kuba@kernel.org, andrew+netdev@lunn.ch, linux-wpan@vger.kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, davem@davemloft.net
Date: Sun, 13 Dec 2026 14:23:13 +0000
Message-ID: <179717179318.3136.10659723250545683734@kernel.org>
In-Reply-To: <20261212-ieee802154-start-v1-1-ef74692a0b69@gmail.com>
References: <20261212-ieee802154-start-v1-1-ef74692a0b69@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message puts the double stop() on mac802154.
- [Medium] The new early return in adf7242_stop() also skips
  cancel_delayed_work_sync(&lp->work) when FLAG_START is clear.
- [Medium] The new guard in adf7242_stop() is a plain
  test_bit(FLAG_START).
- [Low] The new error path in adf7242_start() (lines 708-711) undoes the
  IRQ enable, the queued RX-cal work and FLAG_START.

Pre-existing issues:
- [Medium] adf7242_xmit() calls disable_irq(lp->spi->irq) on entry
  (adf7242.c:848).

--

ieee802154: adf7242: Undo a failed start and skip stop when not started

When adf7242_cmd_rx() fails, adf7242_start() now undoes the IRQ enable,
the queued RX calibration work and FLAG_START. adf7242_stop() now returns
early when FLAG_START is not set. This avoids a second disable_irq() when
the mac802154 scan code stops a device that is not started.

> diff --git a/drivers/net/ieee802154/adf7242.c b/drivers/net/ieee802154/adf7242.c
> index cc7ddc40020fd..8f4ee8110430e 100644
> --- a/drivers/net/ieee802154/adf7242.c
> +++ b/drivers/net/ieee802154/adf7242.c
> @@ -697,19 +697,31 @@ static int adf7242_ed(struct ieee802154_hw *hw, u8 *level)
>  static int adf7242_start(struct ieee802154_hw *hw)
>  {
>  	struct adf7242_local *lp = hw->priv;
> +	int ret;
>  
>  	adf7242_cmd(lp, CMD_RC_PHY_RDY);
>  	adf7242_clear_irqstat(lp);
>  	enable_irq(lp->spi->irq);
>  	set_bit(FLAG_START, &lp->flags);
>  
> -	return adf7242_cmd_rx(lp);
> +	ret = adf7242_cmd_rx(lp);
> +	if (ret) {
> +		disable_irq(lp->spi->irq);
> +		cancel_delayed_work_sync(&lp->work);
> +		clear_bit(FLAG_START, &lp->flags);
> +	}

[Severity: Low]

This undo path drops the IRQ enable, the RX calibration work and
FLAG_START. Unlike adf7242_stop(), it doesn't send CMD_RC_IDLE or call
adf7242_clear_irqstat().

After a failed start, the radio controller can stay in PHY_RDY. It can
also stay in RX, if adf7242_soft_reset() reissued CMD_RC_RX while
FLAG_START was set.

With the new early return in adf7242_stop(), a later stop() won't send
CMD_RC_IDLE either. For example, drv_start() can fail in
mac802154_scan_cleanup_locked(), which ignores its return value. If the
interface is then brought down, the chip is left in PHY_RDY or RX instead
of IDLE.

The impact looks small. The next adf7242_start() clears irqstat before
enable_irq(), and adf7242_channel() already uses PHY_RDY with FLAG_START
clear.

Would it make sense to send CMD_RC_IDLE in this undo path as well?

> +
> +	return ret;
>  }
>  
>  static void adf7242_stop(struct ieee802154_hw *hw)
>  {
>  	struct adf7242_local *lp = hw->priv;
>  
> +	/* Not started, or a failed start has already been undone */
> +	if (!test_bit(FLAG_START, &lp->flags))
> +		return;
> +

[Severity: Medium]

Is test_bit() enough to prevent the double disable when two stop() calls
overlap? FLAG_START is only cleared at the end of adf7242_stop(). That
happens after disable_irq(), cancel_delayed_work_sync() and CMD_RC_IDLE,
and all three can sleep.

mac802154_scan_worker() calls drv_stop() without holding rtnl:

	drv_stop(local);
	synchronize_net();
	mac802154_flush_queued_beacons(local);

mac802154_scan_cleanup_locked() runs under rtnl when called from
mac802154_abort_scan_locked(), or from mac802154_slave_close() during a
scan. It uses the non-sync cancel_delayed_work(&local->scan_work), so it
doesn't wait for a running worker before its own drv_stop() and
drv_start().

If both stop() calls see FLAG_START set, both call disable_irq() and the
depth ends at 2. The next start() only brings it back to 1, so the IRQ
stays masked. That is the symptom the commit message describes.

The guard also allows a new interleaving with start(). The worker's
stop() can run between set_bit(FLAG_START) in adf7242_start() and the
mod_delayed_work() inside adf7242_cmd_rx(). In that case FLAG_START ends
up clear while the RX calibration work is queued. Every later stop() then
returns early without cancelling the work. Before this patch, the work
would have been cancelled.

test_and_clear_bit() alone wouldn't fix this, because
adf7242_soft_reset() reads FLAG_START to balance disable_irq_nosync() and
enable_irq().

Is real serialization needed here? That could be a driver mutex, or
serializing the scan worker's drv_stop() with cleanup in the core.

[Severity: Medium]

The commit message says:

    The scan code in mac802154 can also call stop() for a device that is
    not started: the scan cleanup stops the device again after the scan
    worker has already stopped it, or after a failed start.

Since the double stop comes from mac802154, could it be fixed in the
core instead of in each driver?

When a scan finishes normally, mac802154_scan_worker() calls drv_stop()
on entry, finds no next channel and jumps to end_scan.
mac802154_scan_cleanup_locked() then calls drv_stop() again before
drv_start(), with no start in between. The struct ieee802154_ops
kernel-doc in include/net/mac802154.h describes stop() as the cleanup
that pairs with start().

This patch covers adf7242, and the follow-up "ieee802154: mcr20a: Undo a
failed start and skip stop when not started" covers mcr20a. at86rf230
still has the same pattern.

at86rf230_start() calls enable_irq() once, and at86rf230_stop() calls
disable_irq() unconditionally. After every completed scan, its IRQ depth
goes 1 -> 2 -> 1 and the interrupt stays masked.

at86rf230_start() also returns at86rf230_sync_state_change() errors after
enable_irq() without undoing it. That is the same failed-start leak this
patch fixes for adf7242.

Could drv_stop() skip ->stop() when the device is already stopped? Could
drv_start() clear local->started when ->start() fails? With that, the
per-driver stop() guards would no longer be needed. Only the driver-side
undo of a failed start would remain.

>  	disable_irq(lp->spi->irq);

[Severity: Medium]

This is a pre-existing issue and was not introduced by this patch. The
commit message cites adf7242_xmit() as the model for the undo order, but
its error path leaves the IRQ disabled.

adf7242_xmit() calls disable_irq() on entry. The only enable_irq() comes
after both SPI operations succeed:

	ret = adf7242_write_fbuf(lp, skb->data, skb->len);
	if (ret)
		goto err;

	ret = adf7242_cmd(lp, CMD_RC_CSMACA);
	if (ret)
		goto err;
	enable_irq(lp->spi->irq);

The err label only clears FLAG_XMIT and calls adf7242_cmd_rx(). After an
SPI failure, the IRQ stays at depth 1 with FLAG_START still set.

adf7242_stop() then passes the new guard and disables the IRQ again,
which brings the depth to 2. The next adf7242_start() only brings it back
to 1, so the radio stays deaf and every xmit times out.

The disable_irq_nosync() and enable_irq() calls in adf7242_soft_reset()
are balanced, so they don't absorb the extra disable.

Should the early goto err paths in adf7242_xmit() re-enable the IRQ?

>  	cancel_delayed_work_sync(&lp->work);

[Severity: Medium]

The new early return also skips cancel_delayed_work_sync(&lp->work). Can
lp->work still be queued while FLAG_START is clear?

One path starts in mac802154_scan_cleanup_locked(). It releases the TX
queue in ieee802154_mlme_op_post(), then calls drv_stop() and
drv_start(), and ignores the return value of drv_start():

net/mac802154/scan.c:mac802154_scan_cleanup_locked() {
    ...
	ieee802154_mlme_op_post(local);
    ...
	drv_stop(local);
	synchronize_net();
	sdata->required_filtering = sdata->iface_default_filtering;
	drv_start(local, sdata->required_filtering, &local->addr_filt);
    ...
}

If adf7242_start() fails there, FLAG_START is cleared but the interface
stays up. The next frame reaches adf7242_xmit() and times out because the
IRQ is masked. The err label then requeues the work regardless of
FLAG_START:

err:
	clear_bit(FLAG_XMIT, &lp->flags);
	adf7242_cmd_rx(lp);

adf7242_rx_cal_work() only checks FLAG_XMIT before it calls
adf7242_cmd_rx() again, so the work rearms itself every 400ms.

On ifdown, the call chain is
mac802154_slave_close()->ieee802154_stop_device()->drv_stop()->adf7242_stop().
adf7242_stop() now returns early without cancelling the work. The work
keeps sending CMD_RC_PHY_RDY and CMD_RC_RX over SPI while the interface
is down. Before this patch, stop() always cancelled it.

adf7242_remove() still cancels the work before destroy_workqueue(), so
this does not lead to a use-after-free.

Would it be better to gate only disable_irq() on FLAG_START, and keep
cancel_delayed_work_sync() unconditional?

>  	adf7242_cmd(lp, CMD_RC_IDLE);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-ieee802154-start-v1-0-ef74692a0b69%40gmail.com
