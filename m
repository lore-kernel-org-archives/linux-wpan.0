Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269165;
	b=Izl0WsKJPhawxIBvr2+ngDX46sJgMgyZMU5VGmrAkTuohijnAAi5S+2GXKMnN3LBt0IB
	 fo+hFCiez9nQ3WIVJbVg9i4BPCu9hVAMRn/eU++ZjphwUXff2JqjF+kwkofJ94tc4Vd4p
	 f8j1Z5LwLYv1MarPYqzNC4JazP7p/ixYO+K9dTqxlE+feSrHSTjT9oZvr3jjXivnCKbhi
	 gd4mDBseh8DIBytvcoiNe1CpiTWU7f0FlMy72Jj4bUlDjqWYqZBgVBxvnZgw4vhVEwyBr
	 hUFLMPjnbLxizIGkmYxLN+3J1dOMO9iTVxuMzpijbYtdDimAmdczSsr/WRsK8igTw3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R9+0vgWP5NwmC0xfClqmmyWrbr88V74e1rqCY1Lz6SY=;
	b=FZATmM1jyu0FuPZ/PhDWPuZGCq7fUuPS+VoT+GlGStPaYNHJM3042FfZLYBVkruBKOXu
	 FhKEKqiKqfHNhZwSYnB15qZEAZUUGKGfOBN16uUcYskn9n71Lwyz4s7+3MzEGA9fMhdOZ
	 mBvIsLEWSCC7iBY/eD1keE781h1CZumz3Zc6C3gKtH+wxV0OfeW7WVDYbMduTJgydLHIt
	 Dn1Hsv4MdTDy3jE4UHlBRIaewv5DzUL1JwrB3yI63W6XmnmOn8r1tCR1dYmvRmvbRo1wM
	 Lgso0LV9lZra4NzIEeqqmDqov49v+v8APkCP8a4N7dOo9bKofp6In8oARh46nuoI7Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKoqQ233;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3186F606A68E;
	Mon, 14 Dec 2026 17:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKoqQ233
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269165;
	b=rQkzg/UTGlY2zIF5zf6KfhqCLG6bNot+5foGJmz66PmlKNcVG063IyQxQEjArSuH/6oq
	 mOjl9HI6L7BlDEsvLrPa28QMntGsHX4wpj16/CwTW1BaEkvhWIpsnsGk+T/frjpyTuton
	 FgrS0GPL2ayFUeAZmUZleJ1AFJUvR/DDZ7dRab6oYmIspos9n5eeXvZnf6gpJX6+PXFHx
	 gLR7Iz+p7o2A6fP0OHmRIXV+p3UmSxpXLw02l++NrgHW0gx/vq3RUy/Y94keUAH6xeVcM
	 pJ6wNQqpd1iqIzKLMszqiVL5fXG/6+egLaYf7aOMLzRYo0mqwNPlyTyPMbGqDuMarEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269165;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R9+0vgWP5NwmC0xfClqmmyWrbr88V74e1rqCY1Lz6SY=;
	b=nrLYnFx0IxZNS3Kwws6UhuSLfPG3seSttpEb+EW3OWN9h7z8kD6NBu3vLp90f6he5noe
	 0HBfG0DJ4y4NulkruX5iDDSxSo1I24VOdRgJvG4cUWUP+hDQf0LXHuvwhS3ghohNBLqsQ
	 rM/XvYzjBMeuvdx6H5eGwjpgyC5iCx3wsnNMds6hTTBGBIt/PCSzgDaflu747eU+tPkgI
	 F1I3u5vsc495BWCmzuQSiXh0D+z+qPjf4WbQ5KKkqx5GA1s+YdvERfzmdBjhu09/X92JT
	 Eimn9fqxEb2xe1bxOVkUlwK9qQ6LTqGwJWJkjqXr8k3DCx04G1FVL00oGXIVybfq+8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4998A1F01567;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269164;
	bh=R9+0vgWP5NwmC0xfClqmmyWrbr88V74e1rqCY1Lz6SY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YKoqQ2332YL5p6SBROFPQpNw2919ANg7EYaZxZfSR/47PpjSQIYQl+3ALidPou+qt
	 Hs257bXELABjLmktPEOOIFIz/5KctyqdIn40K7WJpT/Bw7wPcg2e2KC5IuKoggNKSf
	 BrN83M5ONXE00EcUPuMEypNcWBWHgDs6DFLqgwJbzX23Yw8k6/V7m2AzJHZdPCXhCL
	 cqsx5mnUlm71J592jwQIPte6jWSRqt8H7bbV/dbIqJsrHbdbIMJmNk8orWctOmKqk3
	 hnONm4uZRPprFlrDRaFrfWHIsQvigGJ94b16XFwF8BMLkZTafftvpbR1rnQR0NdfYy
	 yclHBZjPIyEPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6DF253C95;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 17:26:03 +0000
Subject: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan worker
 restarts the device
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
In-Reply-To: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
To: alex.aring@gmail.com, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
 kuba@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269161; l=3834;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=deo33XrQwZSzMc+mjbvspEBBsgGxoG2lU4H7QSxfQxg=;
 b=XCRs+R6pGjoTvvYhy8IfWvucnigktcAoKAP8kcW+aNsxnItkhcPsKrRatT/tkg0HkdS2tdvQL
 /R6MGnPmdM5C4SKue0WaHnnmOSdBqQbSMTEINEbY8Z0FuK+c/GaBzll
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

mac802154_scan_worker() stops the device without the RTNL, and then
takes the RTNL separately to set the channel and to start the device.
Aborting a scan runs mac802154_scan_cleanup_locked() under the RTNL.
That function does not wait for a running worker, and it also stops and
starts the device. The two can mix in several ways:

 - Both call drv_stop() at the same time, so a driver that disables its
   interrupt in stop() disables it twice.

 - The cleanup starts the device after the worker has stopped it, and
   the worker then starts it again.

 - The worker runs once more after the cleanup has started the device.
   It stops the device, finds that there is no scan request and
   returns. The interface is up, but the device stays stopped.

Take the RTNL before stopping the device and release it after starting
it again. Return before drv_stop() if the scan was aborted in the
meantime.

The only place that waits for this work is ieee802154_unregister_hw(),
which does not hold the RTNL at that point.

Fixes: 57588c71177f ("mac802154: Handle passive scanning")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 net/mac802154/scan.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
index b590cfb70dac..12a2e96304e5 100644
--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -181,6 +181,17 @@ void mac802154_scan_worker(struct work_struct *work)
 	u8 page, channel;
 	int ret;
 
+	/* Keep the rtnl until the device is started again, so that aborting the
+	 * scan cannot stop and start the device in between.
+	 */
+	rtnl_lock();
+
+	/* The scan was aborted and the device is already restarted */
+	if (!mac802154_is_scanning(local)) {
+		rtnl_unlock();
+		return;
+	}
+
 	/* Ensure the device receiver is turned off when changing channels
 	 * because there is no atomic way to change the channel and know on
 	 * which one a beacon might have been received.
@@ -193,6 +204,7 @@ void mac802154_scan_worker(struct work_struct *work)
 	scan_req = rcu_dereference(local->scan_req);
 	if (unlikely(!scan_req)) {
 		rcu_read_unlock();
+		rtnl_unlock();
 		return;
 	}
 
@@ -201,6 +213,7 @@ void mac802154_scan_worker(struct work_struct *work)
 	/* Wait an arbitrary amount of time in case we cannot use the device */
 	if (local->suspended || !ieee802154_sdata_running(sdata)) {
 		rcu_read_unlock();
+		rtnl_unlock();
 		queue_delayed_work(local->mac_wq, &local->scan_work,
 				   msecs_to_jiffies(1000));
 		return;
@@ -232,9 +245,7 @@ void mac802154_scan_worker(struct work_struct *work)
 	rcu_read_unlock();
 
 	/* Bypass the stack on purpose when changing the channel */
-	rtnl_lock();
 	ret = drv_set_channel(local, page, channel);
-	rtnl_unlock();
 	if (ret) {
 		dev_err(&sdata->dev->dev,
 			"Channel change failure during scan, aborting (%d)\n", ret);
@@ -244,14 +255,13 @@ void mac802154_scan_worker(struct work_struct *work)
 	local->scan_page = page;
 	local->scan_channel = channel;
 
-	rtnl_lock();
 	ret = drv_start(local, IEEE802154_FILTERING_3_SCAN, &local->addr_filt);
-	rtnl_unlock();
 	if (ret) {
 		dev_err(&sdata->dev->dev,
 			"Restarting failure after channel change, aborting (%d)\n", ret);
 		goto end_scan;
 	}
+	rtnl_unlock();
 
 	if (scan_req_type == NL802154_SCAN_ACTIVE) {
 		ret = mac802154_transmit_beacon_req(local, sdata);
@@ -271,7 +281,6 @@ void mac802154_scan_worker(struct work_struct *work)
 	return;
 
 end_scan:
-	rtnl_lock();
 	mac802154_scan_cleanup_locked(local, sdata, false);
 	rtnl_unlock();
 	netdev_put(sdata->dev, &dev_tracker);

-- 
2.34.1


