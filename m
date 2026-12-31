Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680802;
	b=xFg4Jq5hPsYz2V81kpQLM5zaEaI5aHW/BJejyVBq4csZftbAwAt6kpDQtIo46kVH0cF/
	 z7w1sjIwqEP4r9p81p2GlbF0N7e5HPkgcwfZKlQ6qRgIbZGme+oOtbiAeci5k3d7zI7Jn
	 euoDD14C3EHsO14iT3PN7R/zO8Za5N7d1CaKIvq0FSEaHMRu5NrnXNjG42tJ523yQ3Mjy
	 seCLUqLs/UXgsaJa0O88cZBYwoXgHwofvUaWYcCg9lb9mruWy2ZX9NHoSiCa05XItbsSR
	 sWq/j00b2u7fx73z62k6k0Zqmrm1pYoNbuLcx+R5p9kIb7oq2gXA0GQRRoXItSd18lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680802;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=//G8QZ6OydyWvjgWJTKQAH7Mvw/jr16pNlzgkKJfCOI=;
	b=lpFlpa6cquczW8XU3fREF7xJDNvg2ClxXNROPiiIPyqPb05I+QCMTctzo/gxaJT1+mdv
	 TBPieV52qmtxU3wg8lGIMoU/MEgudqLsPIg20VjvyBpVAMdC6bND63YBZclvQ7cDLJZYn
	 2jJYW9+XwGVBC+P5vEyx40UviLA1HpkjyMxNx2HA3JAOegp3x3CwmaQwnmrspmS7aZWcq
	 bCoicuBPG8p+ae1v5iu+2v1zgFs59dqhfN7aZyQJ1MkkNfRQxEzVCXY6sGbs3qOz0SqBN
	 zEMq81oHL67P7TbbL+aBXxRhNC4Z/fmsiBiHtLhI6PKCLlS1UT5LDFaNEPfadK7UurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D0D606A31F
	for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 01:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=5ph3anmdzneapfot2zm4opn5gm.protonmail2; t=1798680798;
	x=1798939998; bh=//G8QZ6OydyWvjgWJTKQAH7Mvw/jr16pNlzgkKJfCOI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mhV3UdHy/g1OzAAlrFLTwq03crB1dzc9GoNQmQm2TL8mgScc81ejBRYoNyooQKMkJ
	 syazPNo3o5twSc9r06GCa9TN9hNTDUGbG1as72IUO2HeDZ0owbI6TJDFba5pWyX9cI
	 FB4J8v8LSueQ09pLOnqu2545s2rBu3VsvRb4sPIZiNAGjmEXH/sKgd9x8ZFYHejEX8
	 BsAWVmk/krQNGKHzxzoobwLFwZ1a/3RXN372a3IxPqtGb1iaLo/NYSlNfobkUoXdom
	 0q9mdXKL0LcoK0KrdQvxBQqagY4hbG/DaIUnDyuSVBjEdYVzt8b8i0Vkp4+8dUaAYC
	 KgW9GEWS2LxHQ==
Date: Thu, 31 Dec 2026 01:33:13 +0000
To: netdev-bot+sashiko@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH net] mac802154: record TX failures in tx_result
Message-ID: <2J9QthVMT4dkzxQjiJRWkFBIwhf5l5VtPaaWTm5kP2U9VClVnTz1k76ejqLA5hZwuX5DncUGBUsMay8ak6VPbl9MP5JXGUzZ6RtOtb6xv1k=@proton.me>
In-Reply-To: <179850587700.2435140.17880711332621874050@kernel.org>
References: <YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI=@proton.me> <179850587700.2435140.17880711332621874050@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 48578a3cbba3c430958fa2eb5c530c326c7bdf6b
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 29th, 2026 at 09:57, netdev-bot+sashiko@kernel.org <ne=
tdev-bot+sashiko@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 (2) =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] After this patch, ieee802154_sync_queue() can still return
>   another frame's result for a failed MLME transmission.
> - [Low] The commit message says an skb expansion failure for the FCS can
>   make ieee802154_sync_queue() return a stale result and stall=E2=80=
=A6
>=20
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but two
>   drivers keep a dangling TX skb after ->xmit_async() returns an error,=
=E2=80=A6
> - [Critical] This problem wasn't introduced by this patch, but
>   ieee802154_xmit_sync_worker() dereferences skb->dev after the blocking=
=E2=80=A6
> - [High] This problem wasn't introduced by this patch, but adf7242_xmit()
>   leaves the transceiver interrupt disabled when TX setup fails.
> - [Medium] This problem wasn't introduced by this patch, but
>   ieee802154_sync_queue() reads local->tx_result with a plain load after=
=E2=80=A6
>=20
> --
>=20
> mac802154: record TX failures in tx_result
>=20
> This commit records driver TX failures and FCS skb expansion failures in
> local->tx_result, so that ieee802154_sync_queue() does not return a stale
> result from an earlier transmission. Driver failures now go through
> ieee802154_xmit_error(), and a failed skb expansion sets tx_result to
> -ENOMEM.
>=20
> > When a driver TX callback fails or skb expansion for the FCS fails,
> > mac802154 drops the skb without updating local->tx_result.
> > ieee802154_sync_queue() can then return a stale result from an earlier
> > transmission. If that result is zero, association can wait 10 seconds
> > for a response despite the TX failure.
>=20
> [Severity: Low]
> Can the skb expansion failure described here actually be reached from the
> association path?
>=20
> ieee802154_tx() in net/mac802154/tx.c only expands the skb when the tailr=
oom
> is too small for the FCS:
>=20
> =09if (unlikely(skb_tailroom(skb) < IEEE802154_FCS_LEN)) {
>=20
> The MLME senders in net/mac802154/scan.c, including
> mac802154_perform_association(), use small alloc_skb(..., GFP_KERNEL)
> allocations. kmalloc_reserve() in net/core/skbuff.c rounds those up:
>=20
> =09*size =3D SKB_SMALL_HEAD_CACHE_SIZE;
>=20
> That appears to leave roughly 100 bytes or more of tailroom, so only data
> frames could take the expansion branch, and no caller consumes tx_result =
for
> those.
>=20
> The driver TX failure half looks like a real, reachable fix. Could the
> changelog describe the -ENOMEM assignment as hardening, or name an MLME p=
ath
> that reaches it?
>=20
> > diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
> > index 4d13f18f6f2ca..6360955ede8d0 100644
> > --- a/net/mac802154/tx.c
> > +++ b/net/mac802154/tx.c
> > @@ -42,12 +42,8 @@ void ieee802154_xmit_sync_worker(struct work_struct =
*work)
> >  =09return;
> >
> >  err_tx:
> > -=09/* Restart the netif queue on each sub_if_data object. */
> > -=09ieee802154_release_queue(local);
> > -=09if (atomic_dec_and_test(&local->phy->ongoing_txs))
> > -=09=09wake_up(&local->phy->sync_txq);
> > -=09kfree_skb(skb);
> >  =09netdev_dbg(dev, "transmission failed\n");
> > +=09ieee802154_xmit_error(&local->hw, skb, res);
>=20
> [Severity: Critical]
> This isn't a bug introduced by this patch, but can dev already be freed w=
hen
> ieee802154_xmit_sync_worker() in net/mac802154/tx.c uses it after
> drv_xmit_sync() returns?
>=20
> The worker takes dev from skb->dev, and ieee802154_tx() queues sync_tx_wo=
rk
> without taking a reference on the net_device. This applies to drivers tha=
t
> only provide xmit_sync, such as adf7242 and cc2520.
>=20
> If two interfaces are open on the same PHY and the transmitting one is
> deleted:
>=20
> ieee802154_if_remove()
>   synchronize_rcu()
>   mac802154_flush_queued_pkts()     <- only flushes RX work
>   unregister_netdevice()
>     mac802154_slave_close()
>       if (!local->open_count) {     <- not zero, so no TX drain or flush
>=20
> Nothing then waits for sync_tx_work, and the worker can still be inside
> drv_xmit_sync() when the net_device is freed. Afterwards it runs either:
>=20
> =09DEV_STATS_INC(dev, tx_packets);
> =09DEV_STATS_ADD(dev, tx_bytes, skb->len);
>=20
> or the netdev_dbg() in the error path.
>=20
> Would it make sense to hold a netdev reference from queue_work() until th=
e
> worker finishes, or to drain sync_tx_work whenever an interface is remove=
d?
>=20
> [Severity: High]
> This is a pre-existing issue, but does adf7242_xmit() in
> drivers/net/ieee802154/adf7242.c leave the transceiver interrupt disabled
> when TX setup fails and this error path is taken?
>=20
> =09disable_irq(lp->spi->irq);
> =09...
> =09ret =3D adf7242_write_fbuf(lp, skb->data, skb->len);
> =09if (ret)
> =09=09goto err;
>=20
> =09ret =3D adf7242_cmd(lp, CMD_RC_CSMACA);
> =09if (ret)
> =09=09goto err;
> =09enable_irq(lp->spi->irq);
>=20
> If adf7242_write_fbuf() or the CMD_RC_CSMACA command returns an error, th=
e
> goto skips the only matching enable_irq(). The err label puts the radio b=
ack
> into RX, but its interrupt stays masked.
>=20
> Received frames would then not be serviced, and each later transmission w=
ould
> time out after HZ / 10 with -ETIMEDOUT. The disable/enable pairs in
> adf7242_stop()/adf7242_start() and adf7242_soft_reset() are balanced, so =
they
> would not correct the extra disable depth.
>=20
> Should those two error paths re-enable the interrupt?
>=20
> >  }
> >
> >  static netdev_tx_t
> > @@ -67,6 +63,7 @@ ieee802154_tx(struct ieee802154_local *local, struct =
sk_buff *skb)
> >  =09=09=09=09consume_skb(skb);
> >  =09=09=09=09skb =3D nskb;
> >  =09=09=09} else {
> > +=09=09=09=09local->tx_result =3D -ENOMEM;
> >  =09=09=09=09goto err_free_skb;
> >  =09=09=09}
> >  =09=09}
> > @@ -87,8 +84,10 @@ ieee802154_tx(struct ieee802154_local *local, struct=
 sk_buff *skb)
> >  =09=09unsigned int len =3D skb->len;
> >
> >  =09=09ret =3D drv_xmit_async(local, skb);
> > -=09=09if (ret)
> > -=09=09=09goto err_wake_netif_queue;
> > +=09=09if (ret) {
> > +=09=09=09ieee802154_xmit_error(&local->hw, skb, ret);
> > +=09=09=09return NETDEV_TX_OK;
> > +=09=09}
>=20
> [Severity: High]
> Can ieee802154_sync_queue() in net/mac802154/tx.c still return another
> frame's result for a failed MLME transmission after this change?
>=20
> ieee802154_mlme_tx_locked() ignores the submission result and reads the
> shared status later:
>=20
> =09ieee802154_tx(local, skb);
> =09return ieee802154_sync_queue(local);
>=20
> mac802154_send_association_resp_locked() and mac802154_transmit_beacon() =
in
> net/mac802154/scan.c call it without ieee802154_mlme_op_pre(), so data fr=
ames
> are not excluded. For an association response, could this happen?
>=20
> CPU1 (MLME)                          CPU2 (data)
> ieee802154_tx()
>   drv_xmit_async() fails
>   ieee802154_xmit_error()
>     local->tx_result =3D reason
>     ieee802154_release_queue()
>                                      ieee802154_tx()
>                                        atomic_inc(ongoing_txs)
> ieee802154_sync_queue()
>   wait_event(ongoing_txs =3D=3D 0)
>                                      ieee802154_xmit_complete()
>                                        tx_result =3D IEEE802154_SUCCESS
>   ret =3D local->tx_result
>=20
> mac802154_process_association_req() would then see 0 and add the child to
> wpan_dev->children, although the response was never sent. The sync worker
> error path appears to have the same window.
>=20
> Callers of ieee802154_mlme_tx_one_locked() hold and drain the queue first=
, so
> the association request scenario in the changelog does look fixed.
>=20
> There may also be a new race in the other direction. The added line
>=20
> =09local->tx_result =3D -ENOMEM;
>=20
> also runs for ordinary data frames, before ieee802154_hold_queue() and th=
e
> ongoing_txs increment. Can a data frame that fails skb expansion make a
> delivered, unheld MLME frame look failed?
>=20
> Returning the submission error from ieee802154_tx() to
> ieee802154_mlme_tx_locked() would cover async submission failures. Would =
the
> sync worker and async completion results also need a per-operation result=
, or
> a queue hold spanning both the transmission and the read?
>=20
> [Severity: Critical]
> This isn't a bug introduced by this patch, but do mcr20a and ca8210 keep =
a
> pointer to the skb that this error path frees?
>=20
> In drivers/net/ieee802154/mcr20a.c, mcr20a_xmit() sets its TX state and t=
hen
> returns the spi_async() error without clearing it:
>=20
> =09lp->tx_skb =3D skb;
> =09...
> =09lp->is_tx =3D 1;
> =09...
> =09return spi_async(lp->spi, &lp->reg_msg);
>=20
> The sequence-idle command was never sent in that case, so the radio keeps
> receiving. If a received frame then raises RXIRQ, TXIRQ and SEQIRQ before=
 the
> next mcr20a_xmit(), mcr20a_irq_clean_complete() treats it as a TX complet=
ion:
>=20
> mcr20a_irq_clean_complete()
>   if (lp->is_tx)
>     mcr20a_handle_tx_complete()
>       ieee802154_xmit_complete(lp->hw, lp->tx_skb, false)
>=20
> Would that use and free the already freed skb, and decrement ongoing_txs =
and
> hold_txs a second time?
>=20
> In drivers/net/ieee802154/ca8210.c, ca8210_xmit_async() similarly leaves
> priv->tx_skb and priv->async_tx_pending set when ca8210_skb_tx() fails. A
> later confirm with a handle matching priv->nextmsduhandle would make
> ca8210_async_xmit_complete() complete the freed skb. The failed request n=
ever
> reached the radio, so this one needs a spurious or malicious confirm from=
 the
> device.
>=20
> Should both drivers clear their TX state before returning an error, as
> atusb_xmit() does?
>=20
> [Severity: Medium]
> This is a pre-existing issue, but is there anything ordering the read of
> tx_result against the read of ongoing_txs in ieee802154_sync_queue() in
> net/mac802154/tx.c?
>=20
> =09wait_event(local->phy->sync_txq, !atomic_read(&local->phy->ongoing_txs=
));
> =09ret =3D local->tx_result;
>=20
> When the condition is already true, wait_event() breaks out without a bar=
rier,
> and atomic_read() is relaxed. On a weakly ordered CPU, tx_result could be
> loaded before ongoing_txs is seen as 0, returning the result of a previou=
s
> transmission.
>=20
> The writer side looks correctly ordered, since ieee802154_xmit_error() an=
d
> ieee802154_xmit_complete() store tx_result before atomic_dec_and_test(). =
This
> comes from reading the code against the memory model and has not been obs=
erved
> at runtime.
>=20
> Would atomic_read_acquire() in the wait condition, or smp_rmb() before re=
ading
> tx_result, be appropriate here?
>=20
> >
> >  =09=09DEV_STATS_INC(dev, tx_packets);
> >  =09=09DEV_STATS_ADD(dev, tx_bytes, len);
>=20
> [ ... ]
>=20
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLSh=
g3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI%3D%40proton.me
>=20

Confirmed both findings.

The shared tx_result race predates this patch. I'll clarify that v2 only ad=
dresses sequential TX failures and handle concurrent TX separately.

The MLME allocations have sufficient FCS tailroom. I'll drop the -ENOMEM as=
signment in v2.

The other pre-existing issues will be addressed separately.

pw-bot: cr
