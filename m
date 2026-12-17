Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532466;
	b=zXG2sxCqbVjKWn/TGRPALbmtXsusDaXQ3tu2DiNvGJV8Xzg0GL7BqmmsDMcJKqG9/kyq
	 nKcoHHugk21VJS1gFN6NKrjxSRauwAj9ZfA4qOugtZHzYnqwufCwItuHcbvHNIRkU6DXd
	 UeYJXwHcf0D+Zm5Jr7qpWA9OwSA2q7/R9kD3uqQ4bfUYNBpmbiDSxy5BjyLLIMsGz84UJ
	 pxDNrvmYnai5jGyU9y/+AyMXklBA+AfWTYFpOlaxIjYOhqgWdg82amQdxTzcjR04VDVkc
	 +lg23XCT2E4hNEQBlinFO4GsaanLDPBOKzMC+yxiCGFb8uaMFXFJC5v/oR6lPJ9X0Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zHHlv5JK0tQJweMbSenk8FN7eYq/3XukeR6dQPG86JQ=;
	b=EyrXY3Mx+nL0DumQ6h4eFVuY7RjMxijTA4C8EVjdECcfcFnMQgQETXcPOmitFvqsGews
	 bhnPeWp+r6jg0CzjDz1pvcurwp53KevCYB7Ee+jWiuGQ7//FMqXr8100Hk88Cr97i0D1y
	 b/cn00pQyO6Xe5zMC/CdDp12PxNbMfVp4DSN10eosrU1sesGF0f7xSU6wfjWSUD6QTVhn
	 C+6MfBv2kt2XeSDy1epPSN6A0tuV9vvbFV1HWGbduoQKkt3HZzNejohlsbyyahg22ZToJ
	 dL1b9NXvnkWgDjMVX0i7vnEjJFqoRzXqUYwZZAQB0NjG99fSaHgexBV2wzvN4skcHNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZEqQ9KN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3087606A323;
	Thu, 17 Dec 2026 18:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZEqQ9KN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797532466;
	b=VThl76hiy/NshxENY4TQEXwN+F5znDHQoD673O10XFv0BjtwYdL1x9kXk0/JjtgB2IMT
	 5Zp7no9JC63BQ/igFDvRflD3OXPQXPpPArvMWUawr9Tk+0ItPoVXLLzwo3XLUSnKcYD2d
	 VdbGk0XHBLSG0iS6O9OHdi7KVs5+odTeYUO2TpVtJ4y4PV2EueByvdh++74S49amCjK5D
	 DjcLAFGX81rwGLy4nfIhaGcHxotjT/NjhuDD85NCCIYzNKWNFeUWtuxOizmJoZeTvCz/p
	 jwI1AkE4ju2QUHgzL/2WpdXgO3yMMkzLTdqiuZ1Z7HRFETe+7TCR16StoYVBeRg5Lbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797532466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zHHlv5JK0tQJweMbSenk8FN7eYq/3XukeR6dQPG86JQ=;
	b=pIw/WS51l0xHo9mbVjwiRfvKTJ6IQRAuAEf4kciikyJirxbGCb5fjE96CmGZj+spBOlq
	 faYRjbjl+ibJCi8ZHinCqU94XvJqa1qzEIbJrv20TNaG1Vf3Gn1ctuUWZyMyRWQ6dCPw/
	 Fl/wBLo1DWauwNBncpOZUuIko/HrPsdRFOaRIZzamfifas5KmCwCz88j3Dwwqy9L4OxMw
	 8WQ+UZqXmT1BljlxWskxe+7zTIRq+Sv2RjAFgrerI2bNrytCFlP3KJYTDbPb7CUInHpaH
	 1Q+tFpfu5Lq0XaDBSxcaPjI51dRRbzDRBVlZ1JZKkdOmw2Tkxrv4shUjhElFJ0SyQfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0AF4D1F000DA;
	Thu, 17 Dec 2026 18:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532466;
	bh=zHHlv5JK0tQJweMbSenk8FN7eYq/3XukeR6dQPG86JQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DZEqQ9KNclC+idAmIwxs8ueVmLbqIFSUVGU/xgieQzPkGepM2lslpjvbs8aedg9Xa
	 G10Cksmo3C2TxUM+GG0PD+6weNtT0Se0cUkPhgMXdwtO/nlbRJN51TbKfRqXmjb75t
	 maKI1nLBGhwotPJ9FpC1Dx7qgxmK6xXHuZXNvxhEYf9/8/TjCInYIyPFSXkQewbAgk
	 KG4CM+4S2OL3wkGi7Ki7EDbhmgHkPoZ7g3YezlwltWjGR2gEWjNwWq2I8+srCDykeE
	 Rir7tZyLRqzyFtSdc1hxv9721hOrWBGa1loTqPQkPkNMEidf13BALeTNI1xSJVTkn2
	 GQZgaMxtBpBiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A7F241200;
	Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:34:24 +0000
Subject: [PATCH wpan v3 2/2] mac802154: Fix the cleanup after a failed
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
Message-Id: <20261217-wpan-v3-2-dd4004475a78@gmail.com>
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
In-Reply-To: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
To: miquel.raynal@bootlin.com, alex.aring@gmail.com
Cc: davem@davemloft.net, linux-wpan@vger.kernel.org, 
 michael.hennerich@analog.com, linux-kernel@vger.kernel.org, 
 pabeni@redhat.com, horms@kernel.org, kuba@kernel.org, edumazet@kernel.org, 
 netdev@vger.kernel.org, andrew+netdev@lunn.ch
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532463; l=5393;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=DIBTufzqTOIudut3QiiWuY9kB6gU4JnkCpbXktUCt+w=;
 b=MR4ymTZ6hmp5zq//8mMhuJauz1RpSqFaX6alm92C2AXRHJUhEDYmfl8YnkW3WSFVElrNNFzzG
 mw03EaXkfJ5ByN+8zwjPn4x8RSrgvSjV/js2jDSllB/4tO+6mVf2r3U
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
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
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


