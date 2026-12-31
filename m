Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705081;
	b=PrXMB4qiUiOzBfvJbADJy9pq7eUGhsYhvAXcHHH0j2KejvNlj+xm/CdkDdk8uFig1v2q
	 YAxl9iimV0VqNRPqBw2naU/yKqGC7fYMDNzmHwJ1w0ex/jpGiaZP0XUrptr3Z7pSaewmz
	 +7eM++8Fl6ckCtexPXxdT/B4DLALfeELVNMoVlQgSR0mbXHj0SebEks1YWt5NgOV6gsB/
	 vyGSUTTpG9BmSDVrSGlXUEG4grAF7Mw7BN7EA4kMULC/x7IgegPDfVJC/yKwTMvNdjnbn
	 AcqXxo6P6S0wu0vhKp+p2OwhXS/0ovmNn64qlT5pxJ8mi3ZpXvyDgsFEBcqkJ8h/zrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705081;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=arQQIklGRdC8vEvaDWOtTGE/3ZE62Bw3lcTT9XAI5yE=;
	b=Iid2DE8XRo8MhcqBdVfjuA8DrebQ0mlJ3WENfVn65Xe70X4tGOvBrLDOD3rell1+xGMj
	 Ma4ixLOB03Zk0mY4XELHQUN4GaOiQfWiRRB5wlEdWvRKVsKSnGEWWlWC9yQ3eGUvSaSKA
	 kajK9IsbIC0uLtfXpWHcou+UH6hcmbLp44pjHwrIxlANUW6zFH0SRYxhswVKzKIMK7ilW
	 xqOnTV0e/ZOd473glVhNkgXw7xid0JX2XTFT6bVg4lawPkMjqyHcaUGWp6LdiQQyfTxWA
	 4hVTJ0jwfdbi3B3AApwXHDqQsVSURiZGqSbWIeD1cDqMk5x4aG7xRCkCA+18O6zTr5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CxYqtr36;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB6606A31F
	for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 08:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CxYqtr36
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798705078; x=1798964278;
	bh=arQQIklGRdC8vEvaDWOtTGE/3ZE62Bw3lcTT9XAI5yE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=CxYqtr362eIJ9dbh+vDxDXjrVe0ezQYj3JuQODB8GipIi0vsoKYhjjhVzNZqiK4oi
	 9jIT7dT4RAYsTlPl+toIEmlvvHMUVEmPqKim46tb99/kVxOMGSJMO9FnAFkEpHQgyi
	 i8oTCw6D//l2bj1ZwO++z2v5/wUL/P8T8m5Nl28mxhsaaSPoXcsP4lXwo3QgJ2bKl6
	 C2fnbQ3gGw+cH7Y9oispbi6pNdhlXN14HQtjMhHp/nSN4TpShc5bE1tIS7MuSlFrJH
	 hzew1e/Hy44YFawI1gTY5wK/nhg7XEZTRFZn2w6dtzJeBSoqkBUxOlmbPKbxuKMASm
	 Kw234HgK+n/Gg==
Date: Thu, 31 Dec 2026 08:17:51 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v2] mac802154: propagate async TX submission errors to MLME callers
Message-ID: <20261231171745.142778-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 394273a5a1fbbfcbc56cd0a59239c8a98db76f69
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

When ->xmit_async() fails, ieee802154_tx() frees the skb without
updating local->tx_result. ieee802154_sync_queue() can then return
a stale result. If that result is zero, association can wait 10
seconds for a response despite the transmission failure.

Propagate the submission error to ieee802154_mlme_tx_locked().
Keep returning NETDEV_TX_OK to netdev callers since the skb has
already been consumed.

Leave the sync worker and FCS expansion failure paths unchanged.
Concurrent TX completion races are outside the scope of this fix.

Found during an LLM-assisted code review and reproduced with
mac802154_hwsim using fault injection. Association returned
-ETIMEDOUT before the fix and -EIO afterwards. Subsequent
associations succeeded, with the TX counters and queue state
restored.

Fixes: f0feb3490473 ("net: mac802154: Introduce a tx queue flushing mechani=
sm")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v2:
- Propagate async submission errors directly instead of updating
  the shared tx_result.
- Leave the sync worker and FCS expansion failure paths unchanged.

v1: https://lore.kernel.org/linux-wpan/YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3=
BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI=3D@=
proton.me/

 net/mac802154/tx.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
index af5003b931..97c5f68aa1 100644
--- a/net/mac802154/tx.c
+++ b/net/mac802154/tx.c
@@ -50,11 +50,11 @@ void ieee802154_xmit_sync_worker(struct work_struct *wo=
rk)
 =09netdev_dbg(dev, "transmission failed\n");
 }
=20
-static netdev_tx_t
+static int
 ieee802154_tx(struct ieee802154_local *local, struct sk_buff *skb)
 {
 =09struct net_device *dev =3D skb->dev;
-=09int ret;
+=09int ret =3D 0;
=20
 =09if (!(local->hw.flags & IEEE802154_HW_TX_OMIT_CKSUM)) {
 =09=09struct sk_buff *nskb;
@@ -97,7 +97,7 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_b=
uff *skb)
 =09=09queue_work(local->workqueue, &local->sync_tx_work);
 =09}
=20
-=09return NETDEV_TX_OK;
+=09return 0;
=20
 err_wake_netif_queue:
 =09ieee802154_release_queue(local);
@@ -105,7 +105,7 @@ ieee802154_tx(struct ieee802154_local *local, struct sk=
_buff *skb)
 =09=09wake_up(&local->phy->sync_txq);
 err_free_skb:
 =09kfree_skb(skb);
-=09return NETDEV_TX_OK;
+=09return ret;
 }
=20
 static int ieee802154_sync_queue(struct ieee802154_local *local)
@@ -141,6 +141,8 @@ int ieee802154_mlme_tx_locked(struct ieee802154_local *=
local,
 =09=09=09      struct ieee802154_sub_if_data *sdata,
 =09=09=09      struct sk_buff *skb)
 {
+=09int ret;
+
 =09/* Avoid possible calls to ->ndo_stop() when we asynchronously perform
 =09 * MLME transmissions.
 =09 */
@@ -160,7 +162,10 @@ int ieee802154_mlme_tx_locked(struct ieee802154_local =
*local,
 =09=09return -ENETDOWN;
 =09}
=20
-=09ieee802154_tx(local, skb);
+=09ret =3D ieee802154_tx(local, skb);
+=09if (ret)
+=09=09return ret;
+
 =09return ieee802154_sync_queue(local);
 }
=20
@@ -208,7 +213,8 @@ ieee802154_hot_tx(struct ieee802154_local *local, struc=
t sk_buff *skb)
 =09 */
 =09WARN_ON_ONCE(ieee802154_queue_is_stopped(local));
=20
-=09return ieee802154_tx(local, skb);
+=09ieee802154_tx(local, skb);
+=09return NETDEV_TX_OK;
 }
=20
 netdev_tx_t
--=20
2.56.1


