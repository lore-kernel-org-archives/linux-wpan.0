Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269165;
	b=jUDJuUL3DnmS/ABgrQL+jeN5Lri+24ccvX/eP4qi2QSlFcCN5zr1h2zNU2vmMScpPS8a
	 mTI46wVvOPd4Si7eOIMTkZSVwV9mCmBsOwtkhkR2ndwJZ2cklb+yoDpJ7p5apvafwIdaf
	 smFFfrUtrdWLDqpV9wuCU1txFgi91Imoy31K2My1jAVdben9dPR7C1Z5EdyWARi3cqd3L
	 PDrLLEKLeKOLYDPkbBmtOLOo9twAQHviOdvfsctLOWk2Nu1tsbstcpqXQrcf8/gnG+WpG
	 t+C2yraVKaZT59qPAo8CP12fWQvdpkP8v3blCoYpSITb2cFPM9YPPgSaZ3oyLcVfIQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+xiH2WWb0IpiGK8yl9NDOjjzdi88kElP6f++hpJbECU=;
	b=E1qwWMN9QPrmDdVcITooSufScPEiiLpirjjSvK6s00C/66sJFBd+7t0/U+nxbWLzIpQm
	 c72mYHMO96nXHYi/nS6D4uLQkIOfvx4SWATvTeSj8g9w8kFNLtCY6Udied7LUJ2ZF7hCB
	 ts7/8+Ox3B6+hAVIqO+Ik/rOitXcJ2gONLHPfuscscpPRwn9S6GcotazJE+bcXN9QTSqi
	 3ephyWEhMqjhfFCOYg6lTkl4XcPktEyCs5jN0KXGNzmnNSoj+gYQxlOMsOWJXpuzK/dq8
	 0q4JAVmr+K+IhYKhq757JHNzuZjmlrcxXP0euGBgxUtsDXIcn+xmWz+pVkIzL1xIEfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/2oXFrn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31810606A334;
	Mon, 14 Dec 2026 17:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/2oXFrn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269164;
	b=Z5CQWt/v+haXnuCOgzWsER08XkmAGZ51hJZV+8y8v5yfcYv1qQAplaxm/1qHe4h2NbYs
	 zk94lSJOWGVmvhTiqSavQpPmg7vL22jfxObElyZjCaWEU90t2bNDVSKCviXsVV06hrQYt
	 xqmCqFJAqwpHB1GymVARiIgzeXjShSnHLOapsxkZQsutvxlqX9zHx1P8Phhcxf30uhK/3
	 Ca6NlHA5Bb7nfYsvPxmZfl4f8v1mt+vA79/3YRDOprUyY47Rosr1sFHMQMx6uOytV9e56
	 mwM6US6rgoB/aGYqJx2FMBIX07dr2Y8biqzK3CaSRZZgFx37MGz6dUDUXZA3C1tAiAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269164;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+xiH2WWb0IpiGK8yl9NDOjjzdi88kElP6f++hpJbECU=;
	b=XsM4NHVz1hEhf485ElTZhVrlA/E51LrqqfgDH1RowqPU+bqGulznJWUHaIXY6sfiwL7t
	 Nu0djlUwirS70tcZw+qAuqcOLSSx1N2T+pl4DIE4zc0ds5/w5TgFG8F0i4bHAvHbNsLoH
	 xCuYFdPinjBSPtTstWMPpcmAAWll/B0KoTpLxLXj5s8/0NyjuhEenHn6OqH9yWd/JFidK
	 +nRxFN56gAR3/1K8Le2VuSeN4AVFqXu7P1s05cNv9NI53V2y9WqutPzrgBxJJilI10Led
	 TOFKSMmaQhPkFqCCmxwiGYL8k1apcuXBV7MXtekm6AK3/GX91aNYOVvyzkjqjvyZsaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15F151F0156E;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269164;
	bh=+xiH2WWb0IpiGK8yl9NDOjjzdi88kElP6f++hpJbECU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S/2oXFrnX1H9T4nDEHCuI5oVhxGyLO2MRcq+XHJ1x1KIMWSQJ0bPs1xMYhpUi0ZVI
	 sofd/LTiWKkQUNT5m/ln0oKG4SFukZrAYCW5XCZ1SgeI1ogMNXuyFPhFyI+IAD43nI
	 WYVIEwLGQAw1AyOw+x1FwSfYDEn7ntKBsWQEOuqji+2YHTDLP1MVISXilsUi0phv7I
	 keTEElfK9FsNCKsSjH88QAa85M0DOZ43q6f1xCl/jnMtd4WGQ9LNwX3ug3MYoC0Bze
	 u5zknbvM1MMS1fNkApbRc4yIjAgMNkvN2Jm3Lyh0a6wQ0r80gNM6I90phyWpMUZD+k
	 GKkaAqVao7V3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9458C53C91;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 17:26:02 +0000
Subject: [PATCH wpan v2 2/3] mac802154: Fix the cleanup after a failed
 start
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
Message-Id: <20261214-wpan-v2-2-c4688fefa57a@gmail.com>
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
In-Reply-To: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
To: alex.aring@gmail.com, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
 kuba@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269161; l=5337;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=u3Llc0IA+RENhw3NogjyTgLgftmFtnlwI40UH2W1QcQ=;
 b=5C6LM3XLRTtWNeUtvcoZNUeS4ZpoVWhRH3S2UFnaEkxcV64T6n4Rrnpi8rdSu6ihaRdoWC2Tf
 yjvkju8XWE4Az2SnBgHhlCeymatq4Z//9gctBoVP1sessVOcA/oAsPv
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

at86rf230_start(), adf7242_start() and mcr20a_start() enable the
interrupt and then do more work that can fail. They return the error
with the interrupt still enabled. adf7242 also leaves its RX calibration
work queued.

mac802154 does not handle a failed start() the same way everywhere. When
the interface is opened, it returns the error and does not call stop().
The interrupt stays enabled, and the next start() enables it again. When
the scan worker restarts the device, the scan cleanup calls stop() after
the failed start().

Let start() clean up after itself when it fails, as atusb_start()
already does, and do not call stop() for it:

 - Clear local->started in drv_start() if start() fails, so that
   drv_stop() returns early.
 - Disable the interrupt on the error paths of the three drivers, and
   cancel the calibration work in adf7242.

Both parts are in one patch, because each of them alone would leave the
interrupt unbalanced when a restart fails during a scan.

Calling stop() from drv_start() instead would not be safe for at86rf230.
When its state change times out, at86rf230_start() returns while an
asynchronous recovery still uses lp->state, and at86rf230_stop() would
use the same object again right away.

Found with a static analysis tool and checked by hand.

Fixes: e6f7ed9dc116 ("at86rf230: add support for sleep state")
Fixes: 7302b9d90117 ("ieee802154/adf7242: Driver for ADF7242 MAC IEEE802154")
Fixes: 22e8860cf8f7 ("net: ieee802154: fix missing checks for regmap_update_bits")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/net/ieee802154/adf7242.c   | 10 +++++++++-
 drivers/net/ieee802154/at86rf230.c |  7 ++++++-
 drivers/net/ieee802154/mcr20a.c    |  8 ++++++--
 include/net/mac802154.h            |  2 ++
 net/mac802154/driver-ops.h         |  4 ++++
 5 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ieee802154/adf7242.c b/drivers/net/ieee802154/adf7242.c
index cc7ddc40020f..47e71788b1ed 100644
--- a/drivers/net/ieee802154/adf7242.c
+++ b/drivers/net/ieee802154/adf7242.c
@@ -697,13 +697,21 @@ static int adf7242_ed(struct ieee802154_hw *hw, u8 *level)
 static int adf7242_start(struct ieee802154_hw *hw)
 {
 	struct adf7242_local *lp = hw->priv;
+	int ret;
 
 	adf7242_cmd(lp, CMD_RC_PHY_RDY);
 	adf7242_clear_irqstat(lp);
 	enable_irq(lp->spi->irq);
 	set_bit(FLAG_START, &lp->flags);
 
-	return adf7242_cmd_rx(lp);
+	ret = adf7242_cmd_rx(lp);
+	if (ret) {
+		disable_irq(lp->spi->irq);
+		cancel_delayed_work_sync(&lp->work);
+		clear_bit(FLAG_START, &lp->flags);
+	}
+
+	return ret;
 }
 
 static void adf7242_stop(struct ieee802154_hw *hw)
diff --git a/drivers/net/ieee802154/at86rf230.c b/drivers/net/ieee802154/at86rf230.c
index f1adca942e3d..416ed8e210d8 100644
--- a/drivers/net/ieee802154/at86rf230.c
+++ b/drivers/net/ieee802154/at86rf230.c
@@ -913,11 +913,16 @@ static int
 at86rf230_start(struct ieee802154_hw *hw)
 {
 	struct at86rf230_local *lp = hw->priv;
+	int ret;
 
 	at86rf230_awake(lp);
 	enable_irq(lp->spi->irq);
 
-	return at86rf230_sync_state_change(lp, STATE_RX_AACK_ON);
+	ret = at86rf230_sync_state_change(lp, STATE_RX_AACK_ON);
+	if (ret)
+		disable_irq(lp->spi->irq);
+
+	return ret;
 }
 
 static void
diff --git a/drivers/net/ieee802154/mcr20a.c b/drivers/net/ieee802154/mcr20a.c
index d7e076397550..7d4a7f8f6e07 100644
--- a/drivers/net/ieee802154/mcr20a.c
+++ b/drivers/net/ieee802154/mcr20a.c
@@ -533,16 +533,20 @@ mcr20a_start(struct ieee802154_hw *hw)
 	ret = regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL2,
 				 DAR_PHY_CTRL2_SEQMSK, 0x0);
 	if (ret < 0)
-		return ret;
+		goto err_disable_irq;
 
 	/* Start the RX sequence */
 	dev_dbg(printdev(lp), "start the RX sequence\n");
 	ret = regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL1,
 				 DAR_PHY_CTRL1_XCVSEQ_MASK, MCR20A_XCVSEQ_RX);
 	if (ret < 0)
-		return ret;
+		goto err_disable_irq;
 
 	return 0;
+
+err_disable_irq:
+	disable_irq(lp->spi->irq);
+	return ret;
 }
 
 static void
diff --git a/include/net/mac802154.h b/include/net/mac802154.h
index d72006a85f02..5aa5de396ebc 100644
--- a/include/net/mac802154.h
+++ b/include/net/mac802154.h
@@ -134,6 +134,8 @@ enum ieee802154_hw_flags {
  *
  * start: Handler that 802.15.4 module calls for device initialization.
  *	  This function is called before the first interface is attached.
+ *	  If it fails, it must undo what it did, because stop is
+ *	  not called after a failed start.
  *
  * stop:  Handler that 802.15.4 module calls for device cleanup.
  *	  This function is called after the last interface is removed.
diff --git a/net/mac802154/driver-ops.h b/net/mac802154/driver-ops.h
index 1f5fe1df3e10..4e6c5c6d920e 100644
--- a/net/mac802154/driver-ops.h
+++ b/net/mac802154/driver-ops.h
@@ -209,6 +209,10 @@ static inline int drv_start(struct ieee802154_local *local,
 	smp_mb();
 	ret = local->ops->start(&local->hw);
 	trace_802154_drv_return_int(local, ret);
+	/* A failed start() cleans up after itself, do not call stop() for it */
+	if (ret)
+		local->started = false;
+
 	return ret;
 }
 

-- 
2.34.1


