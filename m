Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239822;
	b=irpYDOun8rcA2XzB1lBQW5zpV4m3O/xXUG1AEc4xmI6bLEhhAPG8Ks0AbWjk7mu5jGeY
	 L8xT/t5PTyvtauotp6cFrzLaVItPcs+Zx2QPnbjSouQgqOt2FKMX1aLyVuxtVbOCB8alH
	 Mi8HIHW/WBYRm95Vq5aXahbeWuQ/9HqjyeptzdmXSAIIg6IFMFM4c6qafaJKLdPtmFRcO
	 FNCk6SQHSVGUJO+eLddq5aM/HSmW9W5uwh473tlUiQ2ddPPJ/s7Xq1FdJaRqadas2TZCK
	 0DOwq+Yxq5SOhSuc5m5mX4fNVxK7sziCrsT6w4wDUjKnCgzytX00BZ+FlIEYgpgt4gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239822;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=s8JFhKPAOZcMLXQ9azaaAw/ruia1k1e3nqzybji+WSE=;
	b=XaaNxbFe+Wf6V9rx8OScQs38X3xTukXN1f/zvQ87nBrStvfiY0+E2dkI80NxBnmLRmzJ
	 uDHFgaFkSIgDUBtRsV72gOsRPQq0UYjimFztUBK8ukUUW7JzkiPHV8eOOMDFqitUbwqnN
	 J8YpNs3gjVP9hu8AWGigGi/CvBt1xudcPueF43ILSNvUwsLzi0Hgp9STsp3T664KVbt7/
	 xWx7iUWTB97oTtI3KoJNFq+YLen2T2cjQcysrR1RFg21wGNfRJMsLpPGjC5227tE4ewim
	 4aLz1v4ajMk0aJ50JOuMPgkPL36ULM7VlOSqOSUqmeqpcLL7hJXlVXZjyz8u4hTK16g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqYtmvkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E3F606B58A;
	Mon, 14 Dec 2026 09:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqYtmvkR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797239822;
	b=ou/3TylXxBOWiQ8s5uWtzonp61mxKqHg1eoRhMm4zl67xWgMCO1tfD4j+lucWpVBqG51
	 nnIUecEXA9pa0/VPTyrPkHjTQEu4CmTt9aUjwRF0tePR+NhNiL4sLyYlyaNZiwvwz+pbF
	 npPKeTU7FS5Nd2o7tEpV+iWzKP4oxX+rdaDMyrSW+R9hSTg7nLLZ4MRmLNZHFtn7hNjuj
	 oAgRS/TrmAPdl8kSjcZUJYGblWRacaAD+yBVQe6Fu3zAR4kQk3qOGBdxC9cn61NEtohGt
	 1FiDxnSNe2+hYgU1vJO5lQRLPpiT226Uc6vBJ4dNmG1pC7F2m36t/ZZJ7hXpR3AT9/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797239822;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=s8JFhKPAOZcMLXQ9azaaAw/ruia1k1e3nqzybji+WSE=;
	b=HzOGDlNMUwuUJ2jkO8jGgQtj2pkB10ErRcAayQqPPYkWpim6PUWRb5Y/Du3ABV6cZjXo
	 lib30hqRZiD/BHrRmNf+K5iIsAFpXmsen045y3yxg1JOtnfeRkhCUDttcaum3f0duLUD5
	 p9rhskSiDioilBvJGTIg8IMrZKL6szpmcKanFzllcJuxHBgbIjuId3LwpFmvS5eF6kvlI
	 fs6XzxLYJOZOftH2kM6X+zy9R2Ulw+wJ47gO82bCqeFMvvHVf/xr0mqrT0mAmaubIiZhY
	 m0qHM/jMjcCmvLT861pV9vlywP+KUhCzJddcwKlRAh/jm34Z2e7txMIY2IzYqBgpgpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 737DF1F00936;
	Mon, 14 Dec 2026 09:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239822;
	bh=s8JFhKPAOZcMLXQ9azaaAw/ruia1k1e3nqzybji+WSE=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=CqYtmvkRWZXPtGsGIbEYfLP2a65UiWslS0878wKVn4u3RTDrak/ArpkxZcr10UPa1
	 d6w6LnF9YLipbjapn+JXkEeT4FKXRSM0Wy+xzwVG2WS1fyU2UISOKO5ZHYcKH2GfdD
	 rqLQam4FPZaZUoHSbO0kd0WMBgwdJ+jjsqQGAU1TonHTbj0KQqJEKgIOzT5mMWGKgw
	 pqiz2QGNCXdAuA26bGAUbWZrq6HnJfUjJ0Cm47Wqojfn4eFKWxMrQeHExZ9wSlz5d7
	 iqAKWZyPBE7u+zZXQPY3Wk79IoJhudVHl2vOtmZndV5P/o/5ufnj8nuJHDM1Ur2lpS
	 gEe19APcqCjKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05F8153A9B;
	Mon, 14 Dec 2026 09:17:01 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alexander Aring <alex.aring@gmail.com>, 
 Stefan Schmidt <stefan@datenfreihafen.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, linux-wpan@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
Date: Mon, 14 Dec 2026 17:17:00 +0800
Message-ID: <20261214091700.500-1-luob87709@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797239820; l=3523;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=/wFL8XZP8MwzKUD1SnqxigOJfJYcnuzSGn+TBJazg7M=;
 b=SUtJtKTwnYUCPzJzKSxLbay/flpgodoEEnn/VXK+Z6KDLnJjKhCp+uBL6FLkFvQ47gvC4+wHP
 wqKCL6BeHyyB25CUBS/D1sSG5wsI2JHBN8MduUrLnpVIlQS0PHY/9E4
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

mac802154_stop_beacons_locked() uses cancel_delayed_work(), which does
not wait for a currently running mac802154_beacon_worker().  While
ieee802154_unregister_hw() holds RTNL in ieee802154_remove_interfaces(),
an in-flight mac802154_beacon_worker() can be blocked waiting on RTNL
inside mac802154_transmit_beacon().  Once ieee802154_unregister_hw()
releases RTNL, the worker resumes and unconditionally re-arms
local->beacon_work for local->beacon_interval.

Commit f89a03c1e1db ("mac802154: Cancel scan work synchronously during
hardware teardown") added cancel_delayed_work_sync(&local->scan_work) to
ieee802154_unregister_hw(), but missed local->beacon_work.  Because
destroy_workqueue(local->mac_wq) does not cancel pending delayed-work
timers, ieee802154_free_hw() then frees struct ieee802154_local while
local->beacon_work.timer is still active, triggering:

  ODEBUG: free active (active state 0) object: ... object type: timer_list
          hint: mac802154_beacon_worker+0x0/0x990
  WARNING: lib/debugobjects.c:629 at debug_print_object+0x189/0x2a0
  Call Trace:
   debug_check_no_obj_freed+0x4b7/0x600
   kfree+0x2db/0x530
   device_release+0xc8/0x240
   kobject_put+0x14d/0x280
   hwsim_del_radio_nl+0x136/0x1d0

Use disable_delayed_work_sync() for both local->scan_work and
local->beacon_work in ieee802154_unregister_hw() before destroying
local->mac_wq, so neither delayed work can remain armed or be re-queued
(including by a concurrently running mac802154_rx_mac_cmd_worker()).
Also check mac802154_is_beaconing(local) before re-queueing in
mac802154_beacon_worker() so stopping beacons does not schedule an extra
delayed tick.

Fixes: 3accf4762734 ("mac802154: Handle basic beaconing")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/mac802154/main.c | 3 ++-
 net/mac802154/scan.c | 8 +++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/mac802154/main.c b/net/mac802154/main.c
index ba6311e98c8b..4a065171aa96 100644
--- a/net/mac802154/main.c
+++ b/net/mac802154/main.c
@@ -285,7 +285,8 @@ void ieee802154_unregister_hw(struct ieee802154_hw *hw)
 
 	rtnl_unlock();
 
-	cancel_delayed_work_sync(&local->scan_work);
+	disable_delayed_work_sync(&local->scan_work);
+	disable_delayed_work_sync(&local->beacon_work);
 
 	destroy_workqueue(local->mac_wq);
 	destroy_workqueue(local->workqueue);
diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
index b590cfb70dac..63825abd19c4 100644
--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -434,8 +434,9 @@ void mac802154_beacon_worker(struct work_struct *work)
 	/* Wait an arbitrary amount of time in case we cannot use the device */
 	if (local->suspended || !ieee802154_sdata_running(sdata)) {
 		rcu_read_unlock();
-		queue_delayed_work(local->mac_wq, &local->beacon_work,
-				   msecs_to_jiffies(1000));
+		if (mac802154_is_beaconing(local))
+			queue_delayed_work(local->mac_wq, &local->beacon_work,
+					   msecs_to_jiffies(1000));
 		netdev_put(sdata->dev, &dev_tracker);
 		return;
 	}
@@ -451,7 +452,8 @@ void mac802154_beacon_worker(struct work_struct *work)
 		dev_err(&sdata->dev->dev,
 			"Beacon could not be transmitted (%d)\n", ret);
 
-	if (interval < IEEE802154_ACTIVE_SCAN_DURATION)
+	if (interval < IEEE802154_ACTIVE_SCAN_DURATION &&
+	    mac802154_is_beaconing(local))
 		queue_delayed_work(local->mac_wq, &local->beacon_work,
 				   local->beacon_interval);
 	netdev_put(sdata->dev, &dev_tracker);
-- 
2.43.0



