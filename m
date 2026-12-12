Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083408;
	b=dt9KhQ0simed1ZbOYCGWGbE2em79KjVISRNLUu/qaP3SZIi0JVMVeufYvTmqcvloBfUm
	 mhkGIrbDi0vSvkWkoC51J9fHJMPiN96jRaK9jdGHhRvCwXGjEV4N29gGqn14WgDIqNoZP
	 UjM7oYvcij86fM6uHMHNZjdRvroJnhjQRGhgCuBZOexouL1paBmE7Ie2l+thtZqJT3Cx0
	 QUny3SS37vmiX3C6uLIbuCLkn0GFFW885eOjY/aWoFok710PuzCAfveQsg5/IufNwsvXK
	 2tJFqTebJvJu8TW6utNStmtndFOhwADs0sgr38oJ5Zyx5t+/CPcUdoOygojmN9h40LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1Jjb6Yy61nSoiNvIQ7099GLexehR2AISo0vwmioy7Ak=;
	b=CLZJ3MFmAZVlOzThFhbL6Zrb1n4dTx9swLScbqisbQI23LpI/lKMAsNHhbxuQIJZdlcK
	 VWqWwN6pnvymsTRs9Ui18x0Hup5Dccvov5knAKC/Zvj018idBWLZ3/msWuRM1DvnjTV9/
	 dgrR1NinEzeUvez7/skOt3ZCTs65wYbSCpT+KDpw0G748o9LqfvTo73kbwgqywn+O07eh
	 jxzR77NWklIqlwAaJwKlL2JTXNCClt7G/cH4Lv/7mc0f1hBhGrKd94Y5dqdskbKBL0KXX
	 rSoQf1bCCKCxNLriHC22wHHRgJ45IZpO8VbXI0yvNU7Bi0sbsZqLvlbBGZ5TJyETXbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOyCDjv3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E075606A33B;
	Sat, 12 Dec 2026 13:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOyCDjv3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083408;
	b=e3RDqbbo6aKVX5qXFnHk2//4FFalSuo6B9GlxXRLyr+LbXY0MMy03QCmOWdojLqZIAMz
	 aeORZiz3QrdoU+8J8/Nhuez5HvApV1J/0uVKm65M15P1xUCUh48yRfKyCd7j4mJhLdihV
	 ZdpQ2t9y/NQ02ov/vclw/KOQwD/nuHPaKYTs8IM3lrVNjv49veWeXq4fYSXomkkksASLS
	 SdgMgIB+6B6xP6eq2pQ5hTggw5r3aVN9kbSFHX8M/58QbfWJR0si1fo9ZTrYoJWDFahfR
	 qsh9Q46xaBGyYpMvodlfwhxGBdYiGapzCe7FulLrI7o6SZ8ezKIwp+n3QKQpeYqOu4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1Jjb6Yy61nSoiNvIQ7099GLexehR2AISo0vwmioy7Ak=;
	b=pnutEALW+AP/iKsiBZLGwJk/nmRjiPhavh675INvWjXSJJ7q1NWomNDJocH0uCzRy3ww
	 LHaCEYL4VdWT7HDXN9CXEDYVDcUqaSBkfv+T0pI8RQdf8Sgp8xWyirY05HUmlckbNDan3
	 ObswJ6kVX0yIH5IZ2kQRPeWWj0274BuswdEY5S1vBNkQo2ehWoOjIfYC/edVThxdynD9r
	 DhHgGuINDgCgHVWp+OT8+qYTdwWUzUUp0/KsimqJe6fY9XzDCWkz2Y2ptnxJq9gpBQcVK
	 v3HtX3/BeEUA5oZu/WzHTo47ELOfrGZzF05cm1IiZurK8ji12+RX2YlA021R1nU9Dmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED4B51F01565;
	Sat, 12 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083408;
	bh=1Jjb6Yy61nSoiNvIQ7099GLexehR2AISo0vwmioy7Ak=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mOyCDjv3uSgRfqVK+QEPT02A0DT0Phtv/MUUXv2yf6e1+LlsbClTXRojGzY9v9LAT
	 35G/CW8ne7XsQI/D+qCkg40oUSP9+WZa8ChwTGtX2jtZt41wbxpaE3DYU7Py9KU4bS
	 kcunUT5a9lgvZ32YggwP6i467DPc0pYknzibYapV4AlrsJ5fYGHzItlEik8ksnwlFV
	 FBPBlO1p4eVtcY1dOLGbhpY4E42aipP9V+JJ3VvKEmxvumBC36pZWIvjHJsAAAAD/D
	 tA41d0MLpt7W1qSITJYoRbXZxVIqKdia4aJrLAaN7uuE5Y2XowJp03xSKu3dM6Jh5r
	 xSh1BQOwFZV3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B7EA52EC3;
	Sat, 12 Dec 2026 13:50:06 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 13:50:05 +0000
Subject: [PATCH wpan 2/2] ieee802154: mcr20a: Undo a failed start and skip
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
Message-Id: <20261212-ieee802154-start-v1-2-ef74692a0b69@gmail.com>
References: <20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com>
In-Reply-To: <20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com>
To: alex.aring@gmail.com, michael.hennerich@analog.com, 
 miquel.raynal@bootlin.com
Cc: edumazet@kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org, 
 andrew+netdev@lunn.ch, linux-wpan@vger.kernel.org, pabeni@redhat.com, 
 netdev@vger.kernel.org, davem@davemloft.net
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083404; l=2871;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Q6jx3fFt/cDhe65EroY1D5+DHxl+A9skCk8dn4+nuHw=;
 b=tzpMlzrfDdHJ4MrDTkY628a84G7kq6axThj4beiPMuOkWXEkr81eTllVeAQn5C/uXvq9fyp8j
 s3V2a6s5ExWAn5+S5P2iIhQssZhF3E15dy+7xrQaCZppV/uhcQ8u+mi
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

mcr20a_start() enables the interrupt and then does two more register
updates. If one of them fails, it returns the error with the interrupt
still enabled:

	enable_irq(lp->spi->irq);

	ret = regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL2,
				 DAR_PHY_CTRL2_SEQMSK, 0x0);
	if (ret < 0)
		return ret;

When this happens while opening the interface, mac802154 does not call
mcr20a_stop(), so the enable_irq() is never balanced. The next start
then enables an already enabled interrupt.

Disable the interrupt again on these error paths.

The scan code in mac802154 can also call stop() for a device that is
not started: the scan cleanup stops the device again after the scan
worker has already stopped it, or after a failed start. mcr20a_stop()
then disables the interrupt a second time, and it stays disabled after
the next start. Record a successful start and return early from
mcr20a_stop() if the device is not started.

Found with a static analysis tool and checked by hand.

Fixes: 22e8860cf8f7 ("net: ieee802154: fix missing checks for regmap_update_bits")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/net/ieee802154/mcr20a.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ieee802154/mcr20a.c b/drivers/net/ieee802154/mcr20a.c
index d7e076397550..adee96cb6ef3 100644
--- a/drivers/net/ieee802154/mcr20a.c
+++ b/drivers/net/ieee802154/mcr20a.c
@@ -403,6 +403,8 @@ struct mcr20a_local {
 	u8 *buf;
 
 	bool is_tx;
+	/* the interrupt was enabled by a successful start() */
+	bool started;
 
 	/* for writing tx buffer */
 	struct spi_message tx_buf_msg;
@@ -533,16 +535,21 @@ mcr20a_start(struct ieee802154_hw *hw)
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
 
+	lp->started = true;
 	return 0;
+
+err_disable_irq:
+	disable_irq(lp->spi->irq);
+	return ret;
 }
 
 static void
@@ -552,12 +559,17 @@ mcr20a_stop(struct ieee802154_hw *hw)
 
 	dev_dbg(printdev(lp), "%s\n", __func__);
 
+	/* Not started, or a failed start has already been undone */
+	if (!lp->started)
+		return;
+
 	/* stop all running sequence */
 	regmap_update_bits(lp->regmap_dar, DAR_PHY_CTRL1,
 			   DAR_PHY_CTRL1_XCVSEQ_MASK, MCR20A_XCVSEQ_IDLE);
 
 	/* disable irq */
 	disable_irq(lp->spi->irq);
+	lp->started = false;
 }
 
 static int

-- 
2.34.1


