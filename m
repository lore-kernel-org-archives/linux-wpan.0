Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070096;
	b=x1akjfc01gjSI9auTIfR5eJRh4kXEy2NWzZKr3rh//hRIen5/Ypsmc1dF6UUqUPod6Z/
	 roMoz6RD0seUdLNMgNUf3j6OjZAXjmE7JekoH/Yx5YiW5kIZ1Bx37gitOBU2tmbJ4DEtF
	 odxgtGUHX5Gf3VhlKPuDK+AK3RsmaNDp5I/iStKgW3gasPQXysE3H2hsxe7Q+dH/kZNJm
	 loQFuSAx90kgsvT6tWRtKxrRVTbLQps09c4qHsn7ASglhWDAg+928ivzB3qqtewWxjzOO
	 rKtqHtCBILgs9WDwbdNybtVRfV2qeQYKB/Pp7wdcbfuxWTigbV+HaQRhyu7/GuZFBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070096;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BWRV7ASkYIcPZ5DA60gT240oYHBPYf/yTd2BVwXkZyI=;
	b=aXTOFn9PDvLCvOJ2tLnnE7LaYrpJLw6SMgqv8ATIlKs+MuuP1KZuWmz28ce8igiqUpTZ
	 YXdNagBWyyUtfQRCVPKntRjfO3vxl5B7IjqVHds8n2ppVxeuLKUkHgG4eJiWR+FQMgStW
	 RQLaiHWYdgfO8tS27fJTm2avTRQZ9elY+R4G5VJ5so990NpqvHbOp7nX2l7T7NB0n0vBl
	 6/Ud+3Dxp1yfoOeTUn0YUOrCNXiSt80TOV6lxyMKlsZCT2VAnCob5+6SUboxUTb2ZiaPg
	 AH4Z8n6uyzSITVRQYW0EpvlSsbIp4u0i3EMrrgKdzZAhSNAPUNmNHLdZUeLNwyTwiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="K/lWLZPV";
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77A8606A31A;
	Wed, 23 Dec 2026 23:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=K/lWLZPV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798070092; x=1798329292;
	bh=BWRV7ASkYIcPZ5DA60gT240oYHBPYf/yTd2BVwXkZyI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=K/lWLZPV9WsRp+FYoYpsuhrQzGQbjoNydGRKc/2tpaOXUl01CX4SNpH1nA3ONgdYW
	 ZCMMfT35/MLiyhH92wszNYvgUXLD8rinW+v2kI2Ldbum/Uj1vWZ0jt0P9LtNAzoQ6x
	 ZIm5hVKq+MC7WWNRIg1FqqEMrj/DTMmxFB2yVqAZO9xb++fUsDNgpXwpJyFDQff8mk
	 meai4Xhff3r0hQO5x+3Sbdx8WXBHqtXafCTPcFt6dX14LqgCdYSyQ+2X7xA2zUxHIb
	 EyOQpn844/eok0gk0vnWTnU3URnmn4sCPi13tXdlTYqLptg+BQ2/6vNWqEDQ+UQiin
	 r28sLrP+wr+Nw==
Date: Wed, 23 Dec 2026 23:54:47 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v3] mac802154: free the skb when MLME TX is rejected
Message-ID: <179807008285.459885.511066386899176181@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 7e85e3cae70e5530415b947f7fdb74be176c34f5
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

ieee802154_mlme_tx_locked() returns -ENETDOWN without freeing the skb
if no interface is open or the netdev is not running. Its callers
expect it to consume the skb, resulting in a leak on both paths.

Free the skb before returning from either error path.

I found this during an LLM-assisted review of the MLME TX error paths.
An earlier review of beacon TX also identified the leak.

I reproduced both error paths on net/main using mac802154_hwsim
by bringing interfaces down during scans and association handling.
Tracing confirmed that the rejected skbs leaked before the fix
and were freed after it.

The patched kernel built successfully on x86_64. The in-tree
selftests were not run.

Link: https://lore.kernel.org/linux-wpan/179370015236.488856.90621354054915=
25675@kernel.org/
Fixes: ddd9ee7cda12 ("net: mac802154: Introduce a synchronous API for MLME =
commands")
Fixes: 4f790184139b ("net: mac802154: Add a warning in the slow path")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
v3:
- Submit the skb leak fix separately from the locking changes.
- Add error-path test results.
- No code changes.

v2: https://lore.kernel.org/linux-wpan/179595738440.2351517.690012207270016=
2037@proton.me/

 net/mac802154/tx.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
index 4d13f18f6f..af5003b931 100644
--- a/net/mac802154/tx.c
+++ b/net/mac802154/tx.c
@@ -147,14 +147,18 @@ int ieee802154_mlme_tx_locked(struct ieee802154_local=
 *local,
 =09ASSERT_RTNL();
=20
 =09/* Ensure the device was not stopped, otherwise error out */
-=09if (!local->open_count)
+=09if (!local->open_count) {
+=09=09kfree_skb(skb);
 =09=09return -ENETDOWN;
+=09}
=20
 =09/* Warn if the ieee802154 core thinks MLME frames can be sent while the
 =09 * net interface expects this cannot happen.
 =09 */
-=09if (WARN_ON_ONCE(!netif_running(sdata->dev)))
+=09if (WARN_ON_ONCE(!netif_running(sdata->dev))) {
+=09=09kfree_skb(skb);
 =09=09return -ENETDOWN;
+=09}
=20
 =09ieee802154_tx(local, skb);
 =09return ieee802154_sync_queue(local);
--=20
2.56.1


