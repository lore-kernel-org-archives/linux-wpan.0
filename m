Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505878;
	b=xF0uQ7O5duf4TspKUYyhYu7+7QkaESC+MGiN3DLyXdI6XttCUVmo20sgUQJtXGwMD6Eu
	 ETHmdL/6q+t9m5PdW1iB+CWScrJ2as6U/9oXVdBML5z/3E+nzO8Od/nBcUSv7P2cdpOlg
	 bdxT4Y6MYcbqCSaZVHVXCVPb8TRnsPQIS8Z9H1dL3rItU3mItB3KWBON1kJ9iD6lGhh6P
	 /ahPO6mQydPJvlGe7I3wWB2O9L2RaTi3ZF3LS7oGmEOSunldtnlBQdXQKVBVkIEsxixTr
	 1p9y7oxzvl/xEyL6Lj1Kxbs9Pq7jdDnMr0spaSWZYSDFiQE/XvquajC/PK4V2RIcPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505878;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X9FAi0vpTh3p2Uc4wXo7kFFiz3ptkZlNgxc6my9KI0I=;
	b=L/5Y7Jl7UMLdNl+G6O1IyIBbIZ7Cuej5Of6IchWM/G6YJYM0ypD9KoNmq1moqJ5sLNIN
	 vyEZfjZTz9d3hN0kHq10g0lgwlJAW7yDcwKf1MWx0h+btlSmdxrivUKbF72bSkt6cNElU
	 bCqKlhYdlZK84vsf3avYZSdtIaNW1qiP67sC5ZEePP6ZPsQ1lyqMp4mUKFoq1rolvI2zX
	 A8sBXJ38lbme8CigRYLj8x2vydstVkFprc8QZYkr34qqPRuPEDNgZFb6+FEYaYQTN/zRq
	 SfwZGhPQ3HkMmeNi+Q/DMSa39/+LTKE7CZTvyDk7xIO5vaJLTlp+CUG5IdaRUPpGWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iozyS5Nr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B1B606A31F;
	Tue, 29 Dec 2026 00:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iozyS5Nr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748641F000D9;
	Tue, 29 Dec 2026 00:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505877;
	bh=X9FAi0vpTh3p2Uc4wXo7kFFiz3ptkZlNgxc6my9KI0I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iozyS5NrhuttNPdTKe17uEq3rTnGovvCX+7Z2wcpCL761Zq3YFN14ohXEZoaezwng
	 DgoHJ6XJ2+Ou2rx0jvgOemOMw+r00InyjZL5B30HFogy7m/xwLVKESbyT9pgaXqgo3
	 HHSpqytC/3zZzQ++gbFgZjPZcinSc6cFcs28GwY9fzmQ5mPYgKfFOvXHwpiVaBcezJ
	 gi4h0EwFQyK4xbhtukuHIKTAtqNp3DIFrj+rSHL1jipHG2Kr7g18RAynOnA9x5Fz5n
	 JcaJAvAOqNH+fxsrqnq5hbZ7L3yn+5tSBrAs9Zwu8mLfy+kgVmri3LlRmgIk7qH8yg
	 7cHR9RikPXfHA==
Subject: Re: [PATCH net] mac802154: record TX failures in tx_result
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org, kuba@kernel.org
Date: Tue, 29 Dec 2026 00:57:57 +0000
Message-ID: <179850587700.2435140.17880711332621874050@kernel.org>
In-Reply-To: <YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI=@proton.me>
References: <YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI=@proton.me>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (2) · High: 1 (1) · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] After this patch, ieee802154_sync_queue() can still return
  another frame's result for a failed MLME transmission.
- [Low] The commit message says an skb expansion failure for the FCS can
  make ieee802154_sync_queue() return a stale result and stall…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but two
  drivers keep a dangling TX skb after ->xmit_async() returns an error,…
- [Critical] This problem wasn't introduced by this patch, but
  ieee802154_xmit_sync_worker() dereferences skb->dev after the blocking…
- [High] This problem wasn't introduced by this patch, but adf7242_xmit()
  leaves the transceiver interrupt disabled when TX setup fails.
- [Medium] This problem wasn't introduced by this patch, but
  ieee802154_sync_queue() reads local->tx_result with a plain load after…

--

mac802154: record TX failures in tx_result

This commit records driver TX failures and FCS skb expansion failures in
local->tx_result, so that ieee802154_sync_queue() does not return a stale
result from an earlier transmission. Driver failures now go through
ieee802154_xmit_error(), and a failed skb expansion sets tx_result to
-ENOMEM.

> When a driver TX callback fails or skb expansion for the FCS fails,
> mac802154 drops the skb without updating local->tx_result.
> ieee802154_sync_queue() can then return a stale result from an earlier
> transmission. If that result is zero, association can wait 10 seconds
> for a response despite the TX failure.

[Severity: Low]
Can the skb expansion failure described here actually be reached from the
association path?

ieee802154_tx() in net/mac802154/tx.c only expands the skb when the tailroom
is too small for the FCS:

	if (unlikely(skb_tailroom(skb) < IEEE802154_FCS_LEN)) {

The MLME senders in net/mac802154/scan.c, including
mac802154_perform_association(), use small alloc_skb(..., GFP_KERNEL)
allocations. kmalloc_reserve() in net/core/skbuff.c rounds those up:

	*size = SKB_SMALL_HEAD_CACHE_SIZE;

That appears to leave roughly 100 bytes or more of tailroom, so only data
frames could take the expansion branch, and no caller consumes tx_result for
those.

The driver TX failure half looks like a real, reachable fix. Could the
changelog describe the -ENOMEM assignment as hardening, or name an MLME path
that reaches it?

> diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
> index 4d13f18f6f2ca..6360955ede8d0 100644
> --- a/net/mac802154/tx.c
> +++ b/net/mac802154/tx.c
> @@ -42,12 +42,8 @@ void ieee802154_xmit_sync_worker(struct work_struct *work)
>  	return;
>  
>  err_tx:
> -	/* Restart the netif queue on each sub_if_data object. */
> -	ieee802154_release_queue(local);
> -	if (atomic_dec_and_test(&local->phy->ongoing_txs))
> -		wake_up(&local->phy->sync_txq);
> -	kfree_skb(skb);
>  	netdev_dbg(dev, "transmission failed\n");
> +	ieee802154_xmit_error(&local->hw, skb, res);

[Severity: Critical]
This isn't a bug introduced by this patch, but can dev already be freed when
ieee802154_xmit_sync_worker() in net/mac802154/tx.c uses it after
drv_xmit_sync() returns?

The worker takes dev from skb->dev, and ieee802154_tx() queues sync_tx_work
without taking a reference on the net_device. This applies to drivers that
only provide xmit_sync, such as adf7242 and cc2520.

If two interfaces are open on the same PHY and the transmitting one is
deleted:

ieee802154_if_remove()
  synchronize_rcu()
  mac802154_flush_queued_pkts()     <- only flushes RX work
  unregister_netdevice()
    mac802154_slave_close()
      if (!local->open_count) {     <- not zero, so no TX drain or flush

Nothing then waits for sync_tx_work, and the worker can still be inside
drv_xmit_sync() when the net_device is freed. Afterwards it runs either:

	DEV_STATS_INC(dev, tx_packets);
	DEV_STATS_ADD(dev, tx_bytes, skb->len);

or the netdev_dbg() in the error path.

Would it make sense to hold a netdev reference from queue_work() until the
worker finishes, or to drain sync_tx_work whenever an interface is removed?

[Severity: High]
This is a pre-existing issue, but does adf7242_xmit() in
drivers/net/ieee802154/adf7242.c leave the transceiver interrupt disabled
when TX setup fails and this error path is taken?

	disable_irq(lp->spi->irq);
	...
	ret = adf7242_write_fbuf(lp, skb->data, skb->len);
	if (ret)
		goto err;

	ret = adf7242_cmd(lp, CMD_RC_CSMACA);
	if (ret)
		goto err;
	enable_irq(lp->spi->irq);

If adf7242_write_fbuf() or the CMD_RC_CSMACA command returns an error, the
goto skips the only matching enable_irq(). The err label puts the radio back
into RX, but its interrupt stays masked.

Received frames would then not be serviced, and each later transmission would
time out after HZ / 10 with -ETIMEDOUT. The disable/enable pairs in
adf7242_stop()/adf7242_start() and adf7242_soft_reset() are balanced, so they
would not correct the extra disable depth.

Should those two error paths re-enable the interrupt?

>  }
>  
>  static netdev_tx_t
> @@ -67,6 +63,7 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_buff *skb)
>  				consume_skb(skb);
>  				skb = nskb;
>  			} else {
> +				local->tx_result = -ENOMEM;
>  				goto err_free_skb;
>  			}
>  		}
> @@ -87,8 +84,10 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_buff *skb)
>  		unsigned int len = skb->len;
>  
>  		ret = drv_xmit_async(local, skb);
> -		if (ret)
> -			goto err_wake_netif_queue;
> +		if (ret) {
> +			ieee802154_xmit_error(&local->hw, skb, ret);
> +			return NETDEV_TX_OK;
> +		}

[Severity: High]
Can ieee802154_sync_queue() in net/mac802154/tx.c still return another
frame's result for a failed MLME transmission after this change?

ieee802154_mlme_tx_locked() ignores the submission result and reads the
shared status later:

	ieee802154_tx(local, skb);
	return ieee802154_sync_queue(local);

mac802154_send_association_resp_locked() and mac802154_transmit_beacon() in
net/mac802154/scan.c call it without ieee802154_mlme_op_pre(), so data frames
are not excluded. For an association response, could this happen?

CPU1 (MLME)                          CPU2 (data)
ieee802154_tx()
  drv_xmit_async() fails
  ieee802154_xmit_error()
    local->tx_result = reason
    ieee802154_release_queue()
                                     ieee802154_tx()
                                       atomic_inc(ongoing_txs)
ieee802154_sync_queue()
  wait_event(ongoing_txs == 0)
                                     ieee802154_xmit_complete()
                                       tx_result = IEEE802154_SUCCESS
  ret = local->tx_result

mac802154_process_association_req() would then see 0 and add the child to
wpan_dev->children, although the response was never sent. The sync worker
error path appears to have the same window.

Callers of ieee802154_mlme_tx_one_locked() hold and drain the queue first, so
the association request scenario in the changelog does look fixed.

There may also be a new race in the other direction. The added line

	local->tx_result = -ENOMEM;

also runs for ordinary data frames, before ieee802154_hold_queue() and the
ongoing_txs increment. Can a data frame that fails skb expansion make a
delivered, unheld MLME frame look failed?

Returning the submission error from ieee802154_tx() to
ieee802154_mlme_tx_locked() would cover async submission failures. Would the
sync worker and async completion results also need a per-operation result, or
a queue hold spanning both the transmission and the read?

[Severity: Critical]
This isn't a bug introduced by this patch, but do mcr20a and ca8210 keep a
pointer to the skb that this error path frees?

In drivers/net/ieee802154/mcr20a.c, mcr20a_xmit() sets its TX state and then
returns the spi_async() error without clearing it:

	lp->tx_skb = skb;
	...
	lp->is_tx = 1;
	...
	return spi_async(lp->spi, &lp->reg_msg);

The sequence-idle command was never sent in that case, so the radio keeps
receiving. If a received frame then raises RXIRQ, TXIRQ and SEQIRQ before the
next mcr20a_xmit(), mcr20a_irq_clean_complete() treats it as a TX completion:

mcr20a_irq_clean_complete()
  if (lp->is_tx)
    mcr20a_handle_tx_complete()
      ieee802154_xmit_complete(lp->hw, lp->tx_skb, false)

Would that use and free the already freed skb, and decrement ongoing_txs and
hold_txs a second time?

In drivers/net/ieee802154/ca8210.c, ca8210_xmit_async() similarly leaves
priv->tx_skb and priv->async_tx_pending set when ca8210_skb_tx() fails. A
later confirm with a handle matching priv->nextmsduhandle would make
ca8210_async_xmit_complete() complete the freed skb. The failed request never
reached the radio, so this one needs a spurious or malicious confirm from the
device.

Should both drivers clear their TX state before returning an error, as
atusb_xmit() does?

[Severity: Medium]
This is a pre-existing issue, but is there anything ordering the read of
tx_result against the read of ongoing_txs in ieee802154_sync_queue() in
net/mac802154/tx.c?

	wait_event(local->phy->sync_txq, !atomic_read(&local->phy->ongoing_txs));
	ret = local->tx_result;

When the condition is already true, wait_event() breaks out without a barrier,
and atomic_read() is relaxed. On a weakly ordered CPU, tx_result could be
loaded before ongoing_txs is seen as 0, returning the result of a previous
transmission.

The writer side looks correctly ordered, since ieee802154_xmit_error() and
ieee802154_xmit_complete() store tx_result before atomic_dec_and_test(). This
comes from reading the code against the memory model and has not been observed
at runtime.

Would atomic_read_acquire() in the wait condition, or smp_rmb() before reading
tx_result, be appropriate here?

>  
>  		DEV_STATS_INC(dev, tx_packets);
>  		DEV_STATS_ADD(dev, tx_bytes, len);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI%3D%40proton.me
