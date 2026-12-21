Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879458;
	b=yfpENyMuoS3vxziFDZ9yX/knQ9J4jvyqO0FZfbEwVsB5SQR8rJ9V+Rfx1pdDXGo+VRs1
	 iD7+dJhfpD1Eq+tohQ5agKxN9zgnzFdFcWA6wAK9zgHyISD4Exmo0FYLzmHq3Gb+XOnbe
	 hiRaTMhxzEmuCfx1kw6g1A692vWF0i1pstMMFUQcZjNr0qNMvMNeLwLr4nxtx0Qg9srNx
	 BiK59R/XYpGXzEdZwE61YTq3nqljIF5hgu6NzdviREu19gX/ZxXLgtkVncWdLWcnofdb8
	 tEl1w/8HhpAYVBAvQEgoOMaLblSRUr6Y3sqa1A7ZR0rGaWbc27lU2A/NKgiYtBcnqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879458;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JlPnv7+2tC1pRBDrrgC00doGp1r2Y0MYcMoi024Safw=;
	b=U1WLetJ1hFNlMG0CneTj8gjDiRd9IltKOC5vQhOyOjTwBWJ0rzqtXlEcthEMFz+VkVro
	 ms1MwxYnS8g04jE78VUi9MTVKRS0XGjAJ9GE1XfqEEbxHiWqbjD1imVED6SzZj+Cy7I4E
	 cqqoZ9S9/81huR8ns9bN+iIhGPpkeOHd5r3fwYtV0kTmVj7MalpeRRYAtVkAaQItDJ9gx
	 4TPEKZ9VqbVnp1XH1fvUHeCOPF4SBEfrfSio3mKYaFw7biuOp0Ztv8p7DjgT8H+OuCyla
	 reqR+/xzcTNykW9cLKNDbumUx27PTJIfH6NjGXP8gzLrIxKF1zkIsn/GCt/NzqAVZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiMhjX0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E42606AF0B;
	Mon, 21 Dec 2026 18:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiMhjX0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B3B1F000DB;
	Mon, 21 Dec 2026 18:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879458;
	bh=JlPnv7+2tC1pRBDrrgC00doGp1r2Y0MYcMoi024Safw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YiMhjX0ES7MyiSaknCWC04gSTXTVie8Uwzf31eQ63knw+2AVsf4oPr/mMX89a+7Zs
	 9kh20BjmpsICZVHLEp4oGWW40ySDHm+mAaQBxxvgOfSUHIfbZtvtv9Vp1Zx/Ryjpw/
	 Bqla+qcjMUEO+fuODW9ePTN5IG4M9+c2xZLFgyrXEon6st8wRP3TW+6G4Cq8B/aI/J
	 Yxl4bQeVS+FRXqvLfxeQOWJ/q6QOOrrca0Gk4vE5tdvUEl1x2kea3+KwNyj0Q4oi7U
	 Yvkwa+v/3Y5d+H1LNx4+3oQ6WRulbmn06UGNf2A7Fb5RpP8/uB+NxJQsC89awNw9J6
	 MEFR01IcpY20w==
Subject:
 Re: [PATCH wpan v3 2/2] mac802154: Fix the cleanup after a failed start
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: miquel.raynal@bootlin.com, alex.aring@gmail.com, davem@davemloft.net,
 linux-wpan@vger.kernel.org, michael.hennerich@analog.com,
 linux-kernel@vger.kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuba@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch
Date: Mon, 21 Dec 2026 18:57:37 +0000
Message-ID: <179787945727.3147.3707385663005606843@kernel.org>
In-Reply-To: <20261217-wpan-v3-2-dd4004475a78@gmail.com>
References: <20261217-wpan-v3-2-dd4004475a78@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch silently depends on the previous patch in the
  series, "mac802154: Do not stop a device that is already stopped", and…
- [Medium] at86rf230_start() does not undo its hardware state when it
  fails, even though the new kernel-doc contract in…
- [Medium] adf7242_start() does not put the radio controller back into
  IDLE when it fails.

--

mac802154: Fix the cleanup after a failed start

With this patch, the at86rf230, adf7242 and mcr20a start() callbacks
disable the interrupt on their error paths, and adf7242 also cancels its
calibration work. drv_start() now clears local->started when start()
fails, so a later drv_stop() returns early and stop() is not called after
a failed start.

> diff --git a/drivers/net/ieee802154/adf7242.c b/drivers/net/ieee802154/adf7242.c
> index cc7ddc40020fd..47e71788b1ed9 100644
> --- a/drivers/net/ieee802154/adf7242.c
> +++ b/drivers/net/ieee802154/adf7242.c
> @@ -697,13 +697,21 @@ static int adf7242_ed(struct ieee802154_hw *hw, u8 *level)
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

[Severity: Medium]
Should this error path also put the radio controller back into IDLE?

By this point adf7242_start() has already sent CMD_RC_PHY_RDY, which turns
the PLL on. FLAG_START is also set before adf7242_cmd_rx() runs.
adf7242_cmd_rx() calls adf7242_wait_status() and ignores its result. If
that poll times out without STAT_RC_READY, adf7242_soft_reset() is called,
and it ends with:

adf7242_soft_reset() {
    ...
	if (test_bit(FLAG_START, &lp->flags)) {
		enable_irq(lp->spi->irq);
		return adf7242_cmd(lp, CMD_RC_RX);
	}
    ...
}

So the controller may already be in RX when the final CMD_RC_RX spi_write
returns an error.

adf7242_stop() quiesces the device with:

	adf7242_cmd(lp, CMD_RC_IDLE);
	clear_bit(FLAG_START, &lp->flags);
	adf7242_clear_irqstat(lp);

The new error path skips the CMD_RC_IDLE and adf7242_clear_irqstat()
steps. drv_start() now clears local->started, so a later drv_stop()
returns early.

Before this patch, two paths still ended in adf7242_stop():

  - a failed resume followed by ifdown
  - a failed final restart in mac802154_scan_cleanup_locked() followed
    by ifdown

CMD_RC_IDLE might not succeed after an SPI error, but the error path does
not try it.

Can the ADF7242 now stay in PHY_RDY or RX while the stack treats it as
stopped, until a later start/stop cycle succeeds? This also seems to fall
short of the new "must undo what it did" rule in include/net/mac802154.h.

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

[Severity: Medium]
Does this error path leave the transceiver awake and in RX_AACK_ON?

at86rf230_awake() drives SLP_TR low and takes the chip out of sleep.
at86rf230_sync_state_change() can only fail through its 100 ms timeout:

at86rf230_sync_state_change() {
    ...
	if (!rc) {
		at86rf230_async_error(lp, &lp->state, -ETIMEDOUT);
		return -ETIMEDOUT;
	}
    ...
}

at86rf230_async_error() queues STATE_FORCE_TRX_OFF, followed by
at86rf230_async_error_recover(), which does:

	at86rf230_async_state_change(lp, ctx, STATE_RX_AACK_ON,
				     at86rf230_async_error_recover_complete);

So after start() has returned -ETIMEDOUT, the recovery still moves the
chip into auto-ACK receive mode. The new error path only undoes
enable_irq().

drv_start() now clears local->started, so a later drv_stop() returns early
and at86rf230_stop() (STATE_FORCE_TRX_OFF plus at86rf230_sleep()) no longer
runs.

Before this patch, a failed resume followed by ifdown reached
at86rf230_stop() and put the chip back to sleep. So did a failed final
restart in mac802154_scan_cleanup_locked() followed by ifdown.
at86rf230_remove() does not put the chip to sleep either.

Could the radio keep receiving and auto-ACKing frames that match its
address filter while mac802154 treats it as stopped? If a later start()
calls enable_irq() while a TRX_END interrupt is still latched, could a
stale frame be delivered?

This also seems to conflict with the new kernel-doc text:

 *	  If it fails, it must undo what it did, because stop is
 *	  not called after a failed start.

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
Does this patch need a stable prerequisite on the previous patch in the
series, "mac802154: Do not stop a device that is already stopped"?

The commit message says clearing local->started here means "drv_stop()
returns early". That depends on this guard in drv_stop(), which the
previous patch added:

drv_stop() {
	...
	/* The scan code may stop a device that is already stopped */
	if (!local->started)
		return;
	...
}

The previous patch is tagged Fixes: 57588c71177f ("mac802154: Handle
passive scanning"), which went into v6.3.

This patch has much older Fixes tags (e6f7ed9dc116, 7302b9d90117,
22e8860cf8f7) and Cc: stable, but no prerequisite note. Its hunks do not
touch drv_stop(), so it would apply cleanly to 5.10, 5.15 and 6.1, which
do not have the guard.

In those trees, ieee802154_resume() returns the drv_start() error while
open_count stays above zero:

ieee802154_resume() {
    ...
	ret = drv_start(local, local->phy->filtering, &local->addr_filt);
	if (ret)
		return ret;
    ...
}

The IRQ depth would then go like this:

suspend -> ieee802154_stop_device() -> stop() -> disable_irq()   (depth 1)
resume  -> drv_start() -> start() -> enable_irq()                (depth 0)
           start() fails -> new error path -> disable_irq()      (depth 1)
ifdown  -> ieee802154_stop_device() -> drv_stop() -> stop()
           -> disable_irq()                                      (depth 2)
ifup    -> start() -> enable_irq()                               (depth 1)

Would the IRQ then stay disabled until the driver is reloaded? Without
this patch, the same path is balanced in those older trees.

Could the Cc: stable line name the previous patch as a prerequisite?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-wpan-v3-0-dd4004475a78%40gmail.com
