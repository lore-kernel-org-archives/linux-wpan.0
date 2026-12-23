Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064484;
	b=clMknmgdosn3mGQIE3aqfceABU/FRqK+esq6b0rV3VyevmV6zxkNDOPTEhXZJ9CYTOg6
	 p7rXPVzXd9RKVvI2lEADf1pw47VQyhmwi7k8dTXvnoQM0M56IElncgVf5pqnGQh+yBRk0
	 ShTxQM5IuikaoG9nF5XHvEXY4ss4yr1j7PUPXPwgDTf+IQG/yzrZR/li9tGywwvcNTCCQ
	 ybsPvl/o5w4hmmXtwapi4U+qkSHq9IvVvit7faVW3Vwih5MrV/zqvkzSZFQg80we7uQR3
	 julefSQwKuxdnh1vo4MvLcNfNXccN1XBauRTIVS61RX8n+CnHg9LLHIwAJCQsoxFWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064484;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qW1+SV113N01gNDwOKGr2r2vVj+6J7EvqxmM8IlcTgs=;
	b=gqabYvK/EOpGIRPwWNhcuYxtqF9NgTNby/wmr+yizCen4/pJsVJOC/jIqjE2eODUdNGC
	 PZ5WzCvWodEEHu4rabR8V1pIZwBn1hUiEvCNoEKPofu5n005vt20FvWBl5WbU8tGD9jCr
	 PMzBEXuNGBgJzGr5Yd2uGKKNF6vbn2RQcFXr7JVt200016evwooLXLK7r0/uSPJYNTSuK
	 ZT7fC7omurxRE+zV0hrfbY/OuqPXiXyrRyzUo2fly4Cz1j3JF/zRQGgVk6viMQWp8IrfB
	 7LjfkudDT8iMvbRks7bzyEjTQhXSbfpY4/fWQj6y7VFt5JuIX6XjqFhWVHe8GVJYIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FV2FsKQX;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41651606A31F
	for <linux-wpan@vger.kernel.org>; Wed, 23 Dec 2026 22:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41651606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FV2FsKQX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798064480; x=1798323680;
	bh=qW1+SV113N01gNDwOKGr2r2vVj+6J7EvqxmM8IlcTgs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FV2FsKQX2zTT29BThi5v9iOF2ofmgFd6goAibAsXzzR8YENeAcIvGs5rhlUH94CSr
	 MxiFSfYBg0qVYn6auMY8HQxXUQRtvtZZU+gmoNjiB2qJgjPLeFPcvfm+Ot/QCoY3OA
	 G9FPt7z2c0KxrsYICjobw1d8JrdbvdpGlNtTWn2/pOZExphacgIs0CopGTEZHmIkUt
	 m+dVTxSuK9/lFTZO9oAcpVgbpzCB6mJTrH7/Lkals/qb0ysg+gQCD8RzgK/3KmtZA9
	 2NoCL0rY+mU5jo0ZITah2WhTamAVPGbkp2tADLVdDn4Luw2JwAqbVKlzI1aj9Nq62i
	 wUXeCHcHtYyyg==
Date: Wed, 23 Dec 2026 22:21:16 +0000
To: netdev-bot+sashiko@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: miquel.raynal@bootlin.com, alex.aring@gmail.com, stefan@datenfreihafen.org, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH net v2 2/2] mac802154: fix locking for association response TX
Message-ID: <3JZgftUj9Mg4fV3FA3wq_n1OYVeVbPpVM19obstcotTku6wYXIfJDVy4DLD1Vj3ve3iMyYCSDndiRDOj42DEj5luQ_mXTf2hN51XsHdvej0=@proton.me>
In-Reply-To: <179604744132.3146.2594446005888432082@kernel.org>
References: <179595738440.2351517.4063708511885871057@proton.me> <179604744132.3146.2594446005888432082@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: c6704822e83fa7c2aa100a5d61e53d0505dbfc03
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

On Monday, November 30th, 2026 at 11:04 PM, netdev-bot+sashiko@kernel.org <=
netdev-bot+sashiko@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 2
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] mac802154: unsynchronized TX and stop paths in
>   ieee802154_mlme_tx_hw()
> - [Medium] The new local->hw_mutex replaces the RTNL requirement that
>   ieee802154_mlme_tx_locked() used to assert.
> - [Low] The patch makes several behaviour and naming changes that the
>   commit message does not mention: - In ieee802154_mlme_tx_hw() it drops=
=E2=80=A6
> - [Low] The commit was created from a mangled mbox.
>=20
> --
>=20
> mac802154: fix locking for association response TX
>=20
> This patch adds a per-PHY hw_mutex that serializes MLME TX with interface
> open and close, so the association response worker no longer needs RTNL.
> ieee802154_mlme_tx_locked() is renamed to ieee802154_mlme_tx_hw(). The ne=
w
> function holds hw_mutex from the interface state check until TX completes=
.
>=20
> > mac802154: fix locking for association response TX
> >
> > >>From c5f32daa0f9e2322ad7ff5f098946d4364e8bb65 Mon Sep 17 00:00:00 200=
1
> > From: Lee Keon-Hyeong <leegun25@proton.me>
> > Date: Fri, 27 Nov 2026 11:42:51 +0900
> > Subject: [PATCH net v2 2/2] mac802154: fix locking for association resp=
onse TX
>=20
> [Severity: Low]
> This isn't a bug, but it looks like the patch was applied from a mangled
> mbox. The format-patch headers ended up in the commit message body. Becau=
se
> the ">>From" line comes first, the in-body From: was not picked up.
>=20
> As a result, the git author is "leegun25@proton.me <leegun25@proton.me>"
> with no real name, which doesn't match the Signed-off-by name "Lee
> Keon-Hyeong". The author date is also the apply time rather than the date
> of the patch.
>=20
> The sibling commit "mac802154: free the skb when MLME TX is rejected" see=
ms
> to have the same problem. Could these be resubmitted with git send-email,
> or fixed up when applied?
>=20
> > diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
> > index af5003b931bb0..baff40bac4427 100644
> > --- a/net/mac802154/tx.c
> > +++ b/net/mac802154/tx.c
> > @@ -137,31 +137,26 @@ int ieee802154_mlme_op_pre(struct ieee802154_loca=
l *local)
> >  =09return ieee802154_sync_and_hold_queue(local);
> >  }
> >
> > -int ieee802154_mlme_tx_locked(struct ieee802154_local *local,
> > -=09=09=09      struct ieee802154_sub_if_data *sdata,
> > -=09=09=09      struct sk_buff *skb)
> > +int ieee802154_mlme_tx_hw(struct ieee802154_local *local,
> > +=09=09=09  struct ieee802154_sub_if_data *sdata,
> > +=09=09=09  struct sk_buff *skb)
> >  {
> > -=09/* Avoid possible calls to ->ndo_stop() when we asynchronously perf=
orm
> > -=09 * MLME transmissions.
> > -=09 */
> > -=09ASSERT_RTNL();
> > +=09int ret;
> >
> > -=09/* Ensure the device was not stopped, otherwise error out */
> > -=09if (!local->open_count) {
> > -=09=09kfree_skb(skb);
> > -=09=09return -ENETDOWN;
> > -=09}
> > +=09mutex_lock(&local->hw_mutex);
> >
> > -=09/* Warn if the ieee802154 core thinks MLME frames can be sent while=
 the
> > -=09 * net interface expects this cannot happen.
> > -=09 */
> > -=09if (WARN_ON_ONCE(!netif_running(sdata->dev))) {
> > +=09if (!local->open_count || !ieee802154_sdata_running(sdata)) {
>=20
> [Severity: High]
> Does hw_mutex serialize this transmission against normal data TX?
>=20
> mac802154_send_association_resp_locked() calls ieee802154_mlme_tx_hw()
> directly. It does not use the ieee802154_mlme_op_pre() and
> ieee802154_mlme_op_post() pair that ieee802154_mlme_tx_one_locked()
> uses. Inside ieee802154_mlme_tx_hw(), ieee802154_tx() runs first.
> ieee802154_sync_queue() only waits for ongoing_txs afterwards.
>=20
> Data frames reach the driver without taking hw_mutex:
>=20
> ieee802154_subif_start_xmit()
>   ieee802154_hot_tx()
>     ieee802154_tx()
>=20
> ieee802154_tx() stops the netdev queues while a frame is in flight.
> The MLME path calls ieee802154_tx() directly and ignores the queue
> state. If a data frame is still in flight when an ASSOC REQ arrives,
> the rx_mac_cmd worker hands a second frame to the driver. The core and
> the transceiver drivers only expect one in-flight frame per PHY.
>=20
> With xmit_sync drivers such as adf7242 or cc2520, the second call
> overwrites local->tx_skb and leaks the first skb. It also raises
> phy->ongoing_txs to 2. If sync_tx_work is still pending, queue_work()
> is a no-op and only one completion follows. With xmit_async drivers
> such as atusb, drv_xmit_async() overwrites atusb->tx_skb and resubmits
> tx_urb while it is still active.
>=20
> Once ongoing_txs is stuck above zero, the worker sleeps forever in the
> wait_event() in ieee802154_sync_queue(). It does so while holding
> hw_mutex and wpan_dev->association_lock. The next
> mac802154_slave_close() would then block on hw_mutex with RTNL held.
>=20
> The direct call without op_pre predates this patch. However, the
> commit message says hw_mutex serializes MLME TX, and this path now
> runs without RTNL by design. Should the response path also drain and
> hold the queue? One option is to call ieee802154_mlme_op_pre() and
> ieee802154_mlme_op_post() from mac802154_send_association_resp_locked().
> Another is to do it inside ieee802154_mlme_tx_hw() under hw_mutex.
>=20
> ieee802154_mlme_tx_one_locked() and mac802154_trigger_scan_locked()
> also run ieee802154_mlme_op_pre() outside hw_mutex. The suspend and
> scan cleanup paths also stop the device without taking it. Given that,
> it isn't clear which TX and device state hw_mutex is meant to protect.
> Could the commit message spell that out?
>=20
> [Severity: Low]
> This isn't a bug, but the commit message doesn't mention several of the
> changes here:
>=20
> - the WARN_ON_ONCE(!netif_running(sdata->dev)) diagnostic is dropped, so
>   the function now returns -ENETDOWN silently
> - the netif_running() check is replaced with SDATA_STATE_RUNNING
> - ieee802154_mlme_tx_locked() is renamed to ieee802154_mlme_tx_hw()
> - ieee802154_mlme_tx_one_locked() gains a new ASSERT_RTNL()
>=20
> Dropping the WARN looks justified. __dev_close_many() clears
> __LINK_STATE_START before ndo_stop, and the worker can now race with clos=
e.
> Could the commit message say so?
>=20
> Also, mac802154_send_association_resp_locked() keeps its _locked suffix. =
In
> scan.c and tx.c that suffix means RTNL is held, but this function now run=
s
> without RTNL by design. Would renaming it avoid misleading future readers=
?
>=20
> >  =09=09kfree_skb(skb);
> > -=09=09return -ENETDOWN;
> > +=09=09ret =3D -ENETDOWN;
> > +=09=09goto out;
> >  =09}
> >
> >  =09ieee802154_tx(local, skb);
> > -=09return ieee802154_sync_queue(local);
> > +=09ret =3D ieee802154_sync_queue(local);
>=20
> [Severity: Medium]
> Does hw_mutex cover every path that ASSERT_RTNL() used to exclude here?
>=20
> Only mac802154_slave_open() and mac802154_slave_close() take hw_mutex.
> Other paths stop and restart the transceiver with only RTNL held.
> wpan_phy_suspend() takes rtnl_lock() and then calls ieee802154_suspend():
>=20
> net/mac802154/cfg.c:ieee802154_suspend() {
>     ...
> =09ieee802154_sync_and_hold_queue(local);
> =09synchronize_net();
>=20
> =09/* stop hardware - this must stop RX */
> =09ieee802154_stop_device(local);
>=20
> suspend:
> =09local->suspended =3D true;
>     ...
> }
>=20
> ieee802154_resume() also calls drv_start() with only RTNL held. So does
> mac802154_scan_cleanup_locked(), which is reached from
> mac802154_abort_scan_locked() via the abort-scan op or via slave_close:
>=20
> net/mac802154/scan.c:mac802154_scan_cleanup_locked() {
>     ...
> =09drv_stop(local);
> =09synchronize_net();
> =09sdata->required_filtering =3D sdata->iface_default_filtering;
> =09drv_start(local, sdata->required_filtering, &local->addr_filt);
>     ...
> }
>=20
> Suspend leaves open_count and SDATA_STATE_RUNNING unchanged. The new chec=
k
> also doesn't look at local->suspended, although mac802154_beacon_worker()
> and mac802154_scan_worker() both check it. local->mac_wq is not freezable=
.
>=20
> Could an ASSOC REQ from a remote peer, handled by the rx_mac_cmd worker,
> then reach the driver while the transceiver is stopped?
>=20
> mac802154_rx_mac_cmd_worker()
>   mac802154_process_association_req()
>     mac802154_send_association_resp_locked()
>       ieee802154_mlme_tx_hw()
>         ieee802154_tx()
>           drv_xmit_async()
>=20
> On mac802154_hwsim this would hit WARN_ON(current_phy->suspended) in
> hwsim_hw_xmit(), because hwsim_hw_stop() sets suspended to true.
>=20
> Some drivers drop the completion once stopped. With those, ongoing_txs
> never returns to zero. The worker would then sleep forever in the
> wait_event() in ieee802154_sync_queue() while holding hw_mutex and
> wpan_dev->association_lock.
>=20
> Would the next mac802154_slave_close() then block in
> mutex_lock(&local->hw_mutex) with RTNL held?
>=20
> The header comment above mac802154_scan_cleanup_locked() states:
>=20
>     Concurrent modifications to the PHY, the interfaces or the hardware i=
s in
>     general prevented by the rtnl.
>=20
> The commit message doesn't mention suspend/resume or scan abort. RTNL
> excluded the scan cleanup window and a suspend in progress. Sending after=
 a
> completed suspend without checking local->suspended was already possible
> before this patch.
>=20
> > +
> > +out:
> > +=09mutex_unlock(&local->hw_mutex);
> > +=09return ret;
> >  }
>=20
> [ ... ]
>=20
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/179595738440.2351517.6900122072700162037%40proton.me
>=20

The locking changes need further work to address TX serialization and hardw=
are state transitions. I'll address the skb leak separately and defer the l=
ocking changes for now.

I'll also correct the patch formatting.

Thanks,
Lee

pw-bot: cr
