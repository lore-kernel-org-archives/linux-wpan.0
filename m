Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159630;
	b=shKuw7arwTPQa9MzEcn2I11lzufX6Z+rlw1f+OLEFeDHQZVafipmZLdiXZynhOBonkpL
	 aBwESYynjPDUwXsP9tfWPlJMCQFxbxE//SToErxT7Mp6ZPrmlO5LaNyOymFa5BQdmqhzh
	 czzovmsELJknaooymSZDWIp5G95wl4HeSXnjSzDnM1FsSqMLdRtFCDhXJaB2JRMdg6Ms7
	 KNJeXVVy/2zYKu1J973WJop5jhrlS8Yye6gQtgww4SDcsg585cnmTB4Z6tH1emoomm1m3
	 riL2tqe3ew/lNphJl+kmw0bC4SsJomoJUReWrd/VjSUES4LYNrsaNZEhnxe03vMFcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159630;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIjoMj0ni15mb8j8zkItUZ4RZVhO8vLvT+8AWwPgzCU=;
	b=MlbBRJWqOdWo9Xr4tKblH3F88911n/5xyIh0Dm3k1290D0N5qKCw5pmZ3iIYzP3RqATw
	 NIWp2KUaYB6aqLvzMx5O4G1ZRiAw8Z6LMIBQX2AoGzToMlMl+Iv+gbY5dwReQkj/7zBWi
	 pMcptRTY0MZ1IOFotf0nKGL814uGhh6IwXPrI0So42SlMgGIw2nuF0ug4YGSYJSHABNwS
	 5fmo0KwYv9Yh3a6y/97KQ0IcWfvN0gIufSUIi9lazxenAtVwtLHpzyhDvHqY+H9eAxmDs
	 54Nmv5BVeqL6dT+6f/3AZkKPRligYLarpv2ZKvwOLeFWXAmjM1DCYv7kJVSqeF1bVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=hj3rqwmliff23hwybkn22f6iyq.protonmail2 header.b="q86rNRO/";
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6048606A31F
	for <linux-wpan@vger.kernel.org>; Fri, 25 Dec 2026 00:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6048606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=hj3rqwmliff23hwybkn22f6iyq.protonmail2 header.b=q86rNRO/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=hj3rqwmliff23hwybkn22f6iyq.protonmail2; t=1798159627;
	x=1798418827; bh=QIjoMj0ni15mb8j8zkItUZ4RZVhO8vLvT+8AWwPgzCU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=q86rNRO/UP6dPGepA5g+Ji0DbEJjnHhxeJZ/Zd0ixbb1KiGg3ezo7N+yDLp2kVhO7
	 t67bsW0WYXAVkL64hnj3VTc2YMa3noVBx3zexOqMTVrYeuKH9dZa8UByRMy69VBU3l
	 vEtsZ8LS6aJIJvUm8MXYKnYuQh71bDLkwvWqx2Qr6sp7VDFRfH0kYe2rnSrr9qeEA+
	 DX8iG+QHgdZJZKZ12wcra1fxAKjgnF/TPwdf8JwzNDV59XgjO2kZB4MqG8iZUzhXNy
	 8q9Ujwtkrv53iDYnLDuBYjNPzQ4AUegaqEhvJem6SyeMcAc8af+kvK4CPVlj3v1awa
	 d1F8jmLdmSLTw==
Date: Fri, 25 Dec 2026 00:47:02 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] mac802154: record TX failures in tx_result
Message-ID: <YVrdzOuZQjjon2QjCwLUF1ZjZ0-ZrP3BSSx3BtEbUBfFMdy6V__lPvpFjrZ9BrDpcKOSLShg3C18MVyA1D230r2YCmOV6AmRslpvvJGY0lI=@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 8d361d7d19e2613a1dcc8473fa898f89ac41c7bd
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

When a driver TX callback fails or skb expansion for the FCS fails,
mac802154 drops the skb without updating local->tx_result.
ieee802154_sync_queue() can then return a stale result from an earlier
transmission. If that result is zero, association can wait 10 seconds
for a response despite the TX failure.

Use ieee802154_xmit_error() for driver TX failures and set tx_result
to -ENOMEM when skb expansion fails.

I found this during an LLM-assisted code review and reproduced it
using mac802154_hwsim with temporary fault-injection probes.

With failures injected in the async TX, sync TX and skb expansion
paths, association returned -ETIMEDOUT before the fix and the
expected errno after the fix. Subsequent associations succeeded,
with both TX counters and the queue state restored. I did not run
the in-tree selftests.

Fixes: f0feb3490473 ("net: mac802154: Introduce a tx queue flushing mechani=
sm")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 net/mac802154/tx.c | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
index 4d13f18f6f..6360955ede 100644
--- a/net/mac802154/tx.c
+++ b/net/mac802154/tx.c
@@ -42,12 +42,8 @@ void ieee802154_xmit_sync_worker(struct work_struct *wor=
k)
 =09return;
=20
 err_tx:
-=09/* Restart the netif queue on each sub_if_data object. */
-=09ieee802154_release_queue(local);
-=09if (atomic_dec_and_test(&local->phy->ongoing_txs))
-=09=09wake_up(&local->phy->sync_txq);
-=09kfree_skb(skb);
 =09netdev_dbg(dev, "transmission failed\n");
+=09ieee802154_xmit_error(&local->hw, skb, res);
 }
=20
 static netdev_tx_t
@@ -67,6 +63,7 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_b=
uff *skb)
 =09=09=09=09consume_skb(skb);
 =09=09=09=09skb =3D nskb;
 =09=09=09} else {
+=09=09=09=09local->tx_result =3D -ENOMEM;
 =09=09=09=09goto err_free_skb;
 =09=09=09}
 =09=09}
@@ -87,8 +84,10 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_=
buff *skb)
 =09=09unsigned int len =3D skb->len;
=20
 =09=09ret =3D drv_xmit_async(local, skb);
-=09=09if (ret)
-=09=09=09goto err_wake_netif_queue;
+=09=09if (ret) {
+=09=09=09ieee802154_xmit_error(&local->hw, skb, ret);
+=09=09=09return NETDEV_TX_OK;
+=09=09}
=20
 =09=09DEV_STATS_INC(dev, tx_packets);
 =09=09DEV_STATS_ADD(dev, tx_bytes, len);
@@ -99,10 +98,6 @@ ieee802154_tx(struct ieee802154_local *local, struct sk_=
buff *skb)
=20
 =09return NETDEV_TX_OK;
=20
-err_wake_netif_queue:
-=09ieee802154_release_queue(local);
-=09if (atomic_dec_and_test(&local->phy->ongoing_txs))
-=09=09wake_up(&local->phy->sync_txq);
 err_free_skb:
 =09kfree_skb(skb);
 =09return NETDEV_TX_OK;
--=20
2.56.1

