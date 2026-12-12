Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797083407;
	b=WtKT/a72F6OtqOIw7fmFyKdJGv5ZUF53lnMBb4YZ+0QtiPR6h2y5Go5GGLIvX8eVxRlH
	 HY1W+/OzcWq7nV71cA8DXjsL3a/L6haakEzBDuhK+uW5Xn0mH1NVRi2ReveFhfDa+a3fg
	 z0qGCjsUNIfEVF8d0K7Pxzznrog+QGpd0I8YcuhguCztnXVggerpV+cI9ZNMOLmx/zNMR
	 f/RNCYXgwDXzAjgco5qE9hww6/wjHuai4wiBeabhf+nVd9bNbxa2NPUOeHlRQRQVJdDMy
	 XU/ms24MHe9pLxyzAHwuKvBqlwdRAv7Grf/PCOfcmpWQ7OK5QgJXwooZlkoF1owvZ5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iDzDd1smVY/6R6Tw6ZMJlC2eKDZHGAQdm02t4zR0TrM=;
	b=JHMJkwJeApK2zgOI/btgUQx8dURQID/Pdw2plnlHK7j7eG46jQliz7aSkdoX4ypwU3Vu
	 lOFfmgcZhY1JyiNtyXlDp5PJBBzr6fXVx8iTpGOtSEIVhhwvphQarDWbY4EUzxxwWpAS1
	 j1wrQAZeExV9yAkTyDJzs7Vk+tvH0xNu8bkOV9z+WMobEAEJwykPYmDf0ZEOxUr/5zgHH
	 GnEz5EL5YHnmyYivuN8U6C/gkN8xubYpt+qLG4lOaEQ+DtgWjixN745M8nGfhduY0wY3a
	 s5NnJVwmq0U86WN0zQGF1LTX4It9vIoPZTNwAJ01EpSYODp4vhVKGh4x4Fea+OAAS/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c9L7G/Mm";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30AF606A31D;
	Sat, 12 Dec 2026 13:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9L7G/Mm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083407;
	b=PPr9sCMiZN3hMQuKSwe3MuU4zR+R8rlHqyBlgK4+enFQe0gux+r/iX4eZafw0WbaxAo6
	 lFGprA1lU0DuUQBL3bZTmuJNsAm9uugZwRVrhggNstRWUAgdLJ8IRpqmNxRXH2v3IS54j
	 4QUuc36Ip0wjDBOxLPMAteQ+RBBODfw0WV03HbhDd52AIpk3HlYprY0w8Tk2ujuXPuK4U
	 q5b8HZc2LeHbx1D7Ymf4QZmAtqgQvz/p3JN7hXAONOR2PDlGvfaq2n+p7MkEz4DfEZjKu
	 ofFlNOYqMThntd1GICTY0E6tYmHdldgcB5eI33sr7C7qsdTKkHZPDgEus0i3FImKBQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iDzDd1smVY/6R6Tw6ZMJlC2eKDZHGAQdm02t4zR0TrM=;
	b=FMhPH/HMjAQeyll81nJQjl/fHYRorxonwsJ758gXEKDo0PlyCA+KLtqfduupgVDYgFzV
	 1HtpXzPTlo/4k3EkFPhQQrMi3+vSAfp8rqhYIeWiC8aNpJt0/aR4QUfwVX5CFK+MKWY2W
	 M38kIz0kGtpNtM6iD3tlfaKI7LDUzyuRdYtBO/24i4weKwAJ4yCilPfLa9Og58vpiCC2a
	 P0v2iHHaEkWSdCadn+wVCzFXlUNL2D17lx1gcAnaAQ/W4YGMAPq0x+QTBR06HTw1lWxiW
	 MqduyrVYoJzqW2nHAdfD8htn09WjkLnDh9PoV8EOmL1yGkyTsx+Pv3yHD+pbP0H+vZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7D691F01564;
	Sat, 12 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083407;
	bh=iDzDd1smVY/6R6Tw6ZMJlC2eKDZHGAQdm02t4zR0TrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c9L7G/MmAREMKPQ6maCKgIaOaQsdOFCs6V/2lE2A7ZcZZZf7C9CRwocM7PsFxGXqs
	 H80JK/bAYUNzITNzqcSWzweN+/Rdc8J1PGUV5sG8OyCIzoLl8zFubjfhLm3fImVj+h
	 jySTQ+4F9IjhoXOE+PjlUYx8rgDX4V8SHLmVLGz9om9WZYOA+OSvUZVExz3/txuXHc
	 0rUUEu5kOxNGCdN+J13s1SQRy81KcxNrqD996AyDqp1We9m0g32E6BB9g8pDp2pq+K
	 INa7B2rnrjsxdH3GU0znkyXvQ+Tz2FcgOUnXK9Xfyo+6ky+MPt+s56jG+PZGYbfGvm
	 CiAD9PolgOlHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43B3452EC7;
	Sat, 12 Dec 2026 13:50:06 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 13:50:04 +0000
Subject: [PATCH wpan 1/2] ieee802154: adf7242: Undo a failed start and skip
 stop when not started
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
Message-Id: <20261212-ieee802154-start-v1-1-ef74692a0b69@gmail.com>
References: <20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com>
In-Reply-To: <20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com>
To: alex.aring@gmail.com, michael.hennerich@analog.com, 
 miquel.raynal@bootlin.com
Cc: edumazet@kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org, 
 andrew+netdev@lunn.ch, linux-wpan@vger.kernel.org, pabeni@redhat.com, 
 netdev@vger.kernel.org, davem@davemloft.net
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083404; l=2600;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=AxbYoCCiNYKaBfhehVwS9dpdoi6MXtfpcEefK3A5Xxc=;
 b=IXHOVKntZphz4jsjBdgZohgrFGjdWDeNqDmEu/Rmbl6DriG2W1+pKgg0bhX5pFao9PoiMLro2
 lbz0a9rcltrBMu2FJtRZOYZl67cfVgpMI0+gOP9zowO16FnUTaJuGIk
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

adf7242_start() enables the interrupt and sets FLAG_START before it
puts the radio into RX mode:

	enable_irq(lp->spi->irq);
	set_bit(FLAG_START, &lp->flags);

	return adf7242_cmd_rx(lp);

adf7242_cmd_rx() also queues the 400 ms RX calibration work before it
sends CMD_RC_RX. If sending that command fails, start() returns the
error with the interrupt enabled, the work queued and FLAG_START set.
When this happens while opening the interface, mac802154 does not call
adf7242_stop(), so these steps are never undone, and the next start
does a second enable_irq() on an already enabled interrupt.

Undo these steps when adf7242_cmd_rx() fails, in the same order as
adf7242_stop() and adf7242_xmit() do.

The scan code in mac802154 can also call stop() for a device that is
not started: the scan cleanup stops the device again after the scan
worker has already stopped it, or after a failed start. adf7242_stop()
then disables the interrupt a second time, and it stays disabled after
the next start. Return early from adf7242_stop() if FLAG_START is not
set.

Found with a static analysis tool and checked by hand.

Fixes: 7302b9d90117 ("ieee802154/adf7242: Driver for ADF7242 MAC IEEE802154")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/net/ieee802154/adf7242.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ieee802154/adf7242.c b/drivers/net/ieee802154/adf7242.c
index cc7ddc40020f..8f4ee8110430 100644
--- a/drivers/net/ieee802154/adf7242.c
+++ b/drivers/net/ieee802154/adf7242.c
@@ -697,19 +697,31 @@ static int adf7242_ed(struct ieee802154_hw *hw, u8 *level)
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
 {
 	struct adf7242_local *lp = hw->priv;
 
+	/* Not started, or a failed start has already been undone */
+	if (!test_bit(FLAG_START, &lp->flags))
+		return;
+
 	disable_irq(lp->spi->irq);
 	cancel_delayed_work_sync(&lp->work);
 	adf7242_cmd(lp, CMD_RC_IDLE);

-- 
2.34.1


