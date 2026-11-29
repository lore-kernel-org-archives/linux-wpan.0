Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957402;
	b=MdgFOJmd/Ibp82CYblg0Fd6APHSWdGdylB87aSsWIQtNhtKaSsah5/zqRtGvTncx/Wnn
	 zMVpbwYLzetBVgJMW/K9NO11i5CQkCk+cfABHFhRuQfKB9udaS4P5a1p/atqsySRnEJyX
	 Ls7OmeoTFTVxw6HXMKuqA6sXNVrlJ32QYS1STP6qupchWSGDwgM5nq5aXBVOr8KgloLCd
	 KYEHxibg4szX8VBbUI2io7EN5biBYCfUEQw3bur7bx+ou7QMk4wI6RSbNNCsEoUv0UM+d
	 yiVmwyxFUAmL09HnsXq3XQFq/vp8nLvG5rq+wt2ZjgoWVxBzMNQaGvX1RD8/J9z2iwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957402;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ph/jqRjD1Y3GkrBHXl2coI3UqWjCF0eXDWgkWA1ApTw=;
	b=W6dexxx1IoRI6ke+z25StNQAAqR+1Qvg2/VMPJFV/IuXjYXSpRcDVE1HhI0dsEoNG7yt
	 R5DWTKOgTKyYGB3ff/5t9hTPvus/7An32Bbvn7SVx7g9PppHJQsSSAwT0d3lRyOO1Fx0e
	 JXfsRvwfVgWJ6JQpwDHlnEVL3xKzZHstvR00CotrEEQinvRF4c9gnDVN1K8Uxnt+ENufs
	 Py9qvVMkvi5dCgaQCq3MoZewFMm/seHCd+j6dsUZg22cHsgpVlzsz1aynhMoKvD7P6lOp
	 TnLYsTsoJAGkx+RCJymMRBHF/GpQPNGPHG7XF8ST4WRXwWiFhIfPEUNBOzjTZjNMwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=27pvenxpvvhrlli5z7ies4ygli.protonmail2 header.b=eNdD4BN8;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA126606A31C
	for <linux-wpan@vger.kernel.org>; Sun, 29 Nov 2026 13:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA126606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=27pvenxpvvhrlli5z7ies4ygli.protonmail2 header.b=eNdD4BN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=27pvenxpvvhrlli5z7ies4ygli.protonmail2; t=1795957399;
	x=1796216599; bh=Ph/jqRjD1Y3GkrBHXl2coI3UqWjCF0eXDWgkWA1ApTw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=eNdD4BN8aiUXmYB2R3lzzp9JZu2gy3HvQ5hjai1V3VLI5JVkaZD+hy+YnEKfJMzqx
	 uW7x/WOlPnpm2vlIhlnUKY4HiQ7Y1uP6Y5TjPFcCf8Mq6EPZcEVsTGp3sSpzsHHSMI
	 6LLBPPCo0sHOx3ENCT+EnQnodLNZvKGY0qMRVcT2NzmeQSMEdE3w0dmqZ3lajQyuh9
	 L5CwW4ijEu5pKys7TZJv04BbnmwLaCCzIQmJNlTbmN4F1rpz/BAAKCyOQleH5aCSEv
	 XnOsk5Kk//XaTUrPFkOv36TWhmsTzngc4PSJ0Zh8wOVcrjWd42HRi9m4irCfOqUSer
	 7hJr/jDPolvzQ==
Date: Sun, 29 Nov 2026 13:03:15 +0000
To: miquel.raynal@bootlin.com, alex.aring@gmail.com, stefan@datenfreihafen.org
From: leegun25@proton.me
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v2 2/2] mac802154: fix locking for association response TX
Message-ID: <179595738440.2351517.4063708511885871057@proton.me>
In-Reply-To: <179595738440.2351517.6900122072700162037@proton.me>
References: <179595738440.2351517.6900122072700162037@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: a05fdc6152d79be81778e313daacec60abe2bc79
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

>From c5f32daa0f9e2322ad7ff5f098946d4364e8bb65 Mon Sep 17 00:00:00 2001
From: Lee Keon-Hyeong <leegun25@proton.me>
Date: Fri, 27 Nov 2026 11:42:51 +0900
Subject: [PATCH net v2 2/2] mac802154: fix locking for association response=
 TX

The association response worker calls ieee802154_mlme_tx_locked()
without holding RTNL. I found this during an LLM-assisted review
and confirmed the RTNL warning with mac802154_hwsim.

Taking RTNL in the worker causes association between two PHYs on the
same host to time out because the initiator holds RTNL while waiting
for the response.

Use a per-PHY mutex to serialize MLME TX with interface open and
close. Hold the mutex from the interface state check until TX
completes. This lets the worker send the response without taking
RTNL. The close path can still wait for TX to complete while
holding RTNL.

On v7.4-rc3 with CONFIG_PROVE_LOCKING=3Dy, two mac802154_hwsim PHYs
on the same host associated, disassociated and associated again
without an RTNL warning. With a one-second delay added to TX, I
brought the interface down during an MLME transmission. The
transmission completed before the device stopped. I did not run the
in-tree selftests.

Fixes: 601f160b61b2 ("mac802154: Handle association requests from peers")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
v2: Use a per-PHY mutex instead of taking RTNL in the response worker.
    Split the skb leak fix into a separate patch.
v1: https://lore.kernel.org/netdev/20261121150835.256812-1-leegun25@proton.=
me/

 net/mac802154/ieee802154_i.h |  9 ++++++---
 net/mac802154/iface.c        | 10 +++++++++-
 net/mac802154/main.c         |  2 ++
 net/mac802154/scan.c         |  2 +-
 net/mac802154/tx.c           | 37 +++++++++++++++++-------------------
 5 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/net/mac802154/ieee802154_i.h b/net/mac802154/ieee802154_i.h
index 992ce6698..ba3cb1388 100644
--- a/net/mac802154/ieee802154_i.h
+++ b/net/mac802154/ieee802154_i.h
@@ -39,6 +39,9 @@ struct ieee802154_local {
=20
 =09int open_count;
=20
+=09/* Serialize MLME TX with interface open and close. */
+=09struct mutex hw_mutex;
+
 =09/* As in mac80211 slaves list is modified:
 =09 * 1) under the RTNL
 =09 * 2) protected by slaves_mtx;
@@ -196,12 +199,12 @@ void ieee802154_rx(struct ieee802154_local *local, st=
ruct sk_buff *skb);
 void ieee802154_xmit_sync_worker(struct work_struct *work);
 int ieee802154_sync_and_hold_queue(struct ieee802154_local *local);
 int ieee802154_mlme_op_pre(struct ieee802154_local *local);
+int ieee802154_mlme_tx_hw(struct ieee802154_local *local,
+=09=09=09  struct ieee802154_sub_if_data *sdata,
+=09=09=09  struct sk_buff *skb);
 int ieee802154_mlme_tx(struct ieee802154_local *local,
 =09=09       struct ieee802154_sub_if_data *sdata,
 =09=09       struct sk_buff *skb);
-int ieee802154_mlme_tx_locked(struct ieee802154_local *local,
-=09=09=09      struct ieee802154_sub_if_data *sdata,
-=09=09=09      struct sk_buff *skb);
 void ieee802154_mlme_op_post(struct ieee802154_local *local);
 int ieee802154_mlme_tx_one_locked(struct ieee802154_local *local,
 =09=09=09=09  struct ieee802154_sub_if_data *sdata,
diff --git a/net/mac802154/iface.c b/net/mac802154/iface.c
index 31353795f..d84e7a99a 100644
--- a/net/mac802154/iface.c
+++ b/net/mac802154/iface.c
@@ -186,6 +186,8 @@ static int mac802154_slave_open(struct net_device *dev)
=20
 =09ASSERT_RTNL();
=20
+=09mutex_lock(&local->hw_mutex);
+
 =09set_bit(SDATA_STATE_RUNNING, &sdata->state);
=20
 =09if (!local->open_count) {
@@ -200,11 +202,13 @@ static int mac802154_slave_open(struct net_device *de=
v)
 =09}
=20
 =09local->open_count++;
+=09mutex_unlock(&local->hw_mutex);
 =09netif_start_queue(dev);
 =09return 0;
 err:
 =09/* might already be clear but that doesn't matter */
 =09clear_bit(SDATA_STATE_RUNNING, &sdata->state);
+=09mutex_unlock(&local->hw_mutex);
=20
 =09return res;
 }
@@ -309,13 +313,17 @@ static int mac802154_slave_close(struct net_device *d=
ev)
 =09=09mac802154_stop_beacons_locked(local, sdata);
=20
 =09netif_stop_queue(dev);
-=09local->open_count--;
=20
+=09mutex_lock(&local->hw_mutex);
+
+=09local->open_count--;
 =09clear_bit(SDATA_STATE_RUNNING, &sdata->state);
=20
 =09if (!local->open_count)
 =09=09ieee802154_stop_device(local);
=20
+=09mutex_unlock(&local->hw_mutex);
+
 =09return 0;
 }
=20
diff --git a/net/mac802154/main.c b/net/mac802154/main.c
index 8ed6de111..61d075922 100644
--- a/net/mac802154/main.c
+++ b/net/mac802154/main.c
@@ -93,6 +93,7 @@ ieee802154_alloc_hw(size_t priv_data_len, const struct ie=
ee802154_ops *ops)
 =09INIT_LIST_HEAD(&local->rx_mac_cmd_list);
 =09spin_lock_init(&local->rx_lock);
 =09mutex_init(&local->iflist_mtx);
+=09mutex_init(&local->hw_mutex);
=20
 =09tasklet_setup(&local->tasklet, ieee802154_tasklet_handler);
=20
@@ -177,6 +178,7 @@ void ieee802154_free_hw(struct ieee802154_hw *hw)
 =09BUG_ON(!list_empty(&local->interfaces));
=20
 =09mutex_destroy(&local->iflist_mtx);
+=09mutex_destroy(&local->hw_mutex);
=20
 =09wpan_phy_free(local->phy);
 }
diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
index d393b1f4e..d15ba5d96 100644
--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -779,7 +779,7 @@ mac802154_send_association_resp_locked(struct ieee80215=
4_sub_if_data *sdata,
 =09=09return ret;
 =09}
=20
-=09ret =3D ieee802154_mlme_tx_locked(local, sdata, skb);
+=09ret =3D ieee802154_mlme_tx_hw(local, sdata, skb);
 =09if (ret) {
 =09=09dev_warn(&sdata->dev->dev,
 =09=09=09 "No ASSOC RESP ACK received from %8phC\n", &teaddr);
diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
index af5003b93..baff40bac 100644
--- a/net/mac802154/tx.c
+++ b/net/mac802154/tx.c
@@ -137,31 +137,26 @@ int ieee802154_mlme_op_pre(struct ieee802154_local *l=
ocal)
 =09return ieee802154_sync_and_hold_queue(local);
 }
=20
-int ieee802154_mlme_tx_locked(struct ieee802154_local *local,
-=09=09=09      struct ieee802154_sub_if_data *sdata,
-=09=09=09      struct sk_buff *skb)
+int ieee802154_mlme_tx_hw(struct ieee802154_local *local,
+=09=09=09  struct ieee802154_sub_if_data *sdata,
+=09=09=09  struct sk_buff *skb)
 {
-=09/* Avoid possible calls to ->ndo_stop() when we asynchronously perform
-=09 * MLME transmissions.
-=09 */
-=09ASSERT_RTNL();
+=09int ret;
=20
-=09/* Ensure the device was not stopped, otherwise error out */
-=09if (!local->open_count) {
-=09=09kfree_skb(skb);
-=09=09return -ENETDOWN;
-=09}
+=09mutex_lock(&local->hw_mutex);
=20
-=09/* Warn if the ieee802154 core thinks MLME frames can be sent while the
-=09 * net interface expects this cannot happen.
-=09 */
-=09if (WARN_ON_ONCE(!netif_running(sdata->dev))) {
+=09if (!local->open_count || !ieee802154_sdata_running(sdata)) {
 =09=09kfree_skb(skb);
-=09=09return -ENETDOWN;
+=09=09ret =3D -ENETDOWN;
+=09=09goto out;
 =09}
=20
 =09ieee802154_tx(local, skb);
-=09return ieee802154_sync_queue(local);
+=09ret =3D ieee802154_sync_queue(local);
+
+out:
+=09mutex_unlock(&local->hw_mutex);
+=09return ret;
 }
=20
 int ieee802154_mlme_tx(struct ieee802154_local *local,
@@ -171,7 +166,7 @@ int ieee802154_mlme_tx(struct ieee802154_local *local,
 =09int ret;
=20
 =09rtnl_lock();
-=09ret =3D ieee802154_mlme_tx_locked(local, sdata, skb);
+=09ret =3D ieee802154_mlme_tx_hw(local, sdata, skb);
 =09rtnl_unlock();
=20
 =09return ret;
@@ -188,8 +183,10 @@ int ieee802154_mlme_tx_one_locked(struct ieee802154_lo=
cal *local,
 {
 =09int ret;
=20
+=09ASSERT_RTNL();
+
 =09ieee802154_mlme_op_pre(local);
-=09ret =3D ieee802154_mlme_tx_locked(local, sdata, skb);
+=09ret =3D ieee802154_mlme_tx_hw(local, sdata, skb);
 =09ieee802154_mlme_op_post(local);
=20
 =09return ret;
--=20
2.56.0


