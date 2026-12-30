Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653113;
	b=gQ1skOFJ1cqHsfBOihXrFSsE31A57xgZg+UuqqSnl+2UWFVnrAezGyk/2RK6UWvWNakb
	 /o1WxDt1fA6nhS0t4UnoWqsS1ui+Qg+bsXByyrqV2zr3/P3fdNqXWiX2v/nyil3OMpMcJ
	 nyAa4IWW+17HGCuZantvTPRZAQOBXfKTn4qJUt/7ob3lS8B/DiJ295JHnjer4/jM6fcQR
	 aW/nkivO7fZb6mJG8VhY9K/Q9fAdMZPf53rQ+1UvQAUJ7wIkUbeynWNgwr7LVcxmnRk/c
	 zkxHFqeWtOOv5X3w4KZmkrUDsdduMPRs64CldBQW+h9r6KtVb7ZdV7W8Mtdq4FaIFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
	b=37nLKIMd0/dH1X/ppIye1JPQ8xKqpGVN8H9myp13/7yHQIXpTXvMRefNF0Y953meueH9
	 Rjd9Zc/Cct5BNCb3hiQ+SD+LTBzk7H3GsqOBaOToFNIrSewegrOvrYeisaJfMcZQAgjia
	 V5vlTn8ms8JhSlX7c7eG+fVgPaVu6QW2w89ciC8BdZKXrIUUs6/5jZiYI24Ra18kt6sb0
	 gX/u237RmrBxeXKyZ5KLtF+KsYAYQqm1Y2ASlV2MD5cXktZoJzmAcKBAi0llab7ubGmr7
	 aSTr0560KlGXf8u6WcUx4Fyz9w29p8lhKNwBjfQEe1RblJN7i78EzfJ8IPDAEna+USw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trP1vtyG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9D4606A684
	for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 17:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trP1vtyG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2746839a91.1
        for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 09:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653112; x=1799257912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
        b=trP1vtyGBxz2NWl2/3RjQwvLy0cnF8SSqryQ+gZxuc0vWgzTN1Mf1l8CvuSUYmn7/q
         1YTZxYFfhZIzG6WKzAjrC0te0fNeqjI8TXHK0RwLVoPZK6b8B2wsJ/Gcsl920u6CW8TF
         q9tgaAuYrVrncx7TC7B6ZIKG2F1Zyk9VHnrNqZbSvEdRkdSJ4uAxC1ctZrpN9xB9xsrL
         joQYbzWhbOCbUIcn3dsiO2JniMTjZLv/MxGZBKCrg+eKUmPGIHahCTZiNqX4R/SrQV0F
         SFL8UNYalkX5oyXxDDRiDxLlnW3fQCxJDgXiQxwNHACeHMXAS4agpflD3GuT3AD+Aw9z
         st9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653112; x=1799257912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
        b=b9EVJRuIoEWrDH0nGMXjK13UDGl6Hvul3EEW1LOic85npD7G02RFmAEbXBTvNrad//
         hJvrVXsxTju15ZfzK9qH8s2oTWNs7lTz+oQP+AlLevBg/ENMcS/3oVtIzX4BelO8aKEW
         HAbJftn/skJug5dD9NgeiI5aaaOkWWCUQPAIExvKqd9avsPmT5XIYqbwWI4AUsGnkhZ/
         oIlPZqnJTNlVuQ/jNq9s4vEDV4Emw8KdNo+Oxl1dnQpPvv4jyQAQOoReubFj33YENe3U
         88J4mDkPLhI4aSE19KUKhajUUFDSr2P8aZmNmUhrgnO1+xQNkLBN5sObXCoalDiuSIbx
         3oUw==
X-Forwarded-Encrypted: i=1; AL+hErFuj+xY2l4EbGrFN2pIGtpzaLYO6lrUmFyhEQHKAk7453xGyNJk2a6bMI+4aGw3GaSs9FN+6NOiZVbn@vger.kernel.org
X-Gm-Message-State: AB4q+uFrYj9wPeUtti82sj2m5RjzRwGxnwdH8darTQv3RgoPK/OjP3ob
	ZoQDn25JYNH0yTsrQudyH6Tml0nSeULrjPMOS3qTML7w7l0Zyfze+Bfp
X-Gm-Gg: AZFdTZcjw03cKbWWmz2195o7sDzIXsPwsTVB1XYgWyFnGxo5WPExzdhbjy7xauVNazl
	5VQmaHldpOkHDlmA2gc9rIBQr9MCeySVNCa/speum5+T2mWqk1eRLMd4CS5f08wLKMxOjFxvuoJ
	Wq9fmEJJMKpZEdq72/IHgYSgSAK+uixyfOd/MQQc0NdgZ41vF36uoH+JNpoN/4WksUIkrYo4ZKV
	zG+FSSzD9cV3n1AzU0yiNdvXBvxvdpFKhQ+lHhxXi2huT4+GBxYnBTAZGw3SSUTX3gahlES0Mpu
	nV2DXrwN2Dc0+tmeNSmi3j4y9jYFJQOerjQ5ixSrSfgDFQ7NAkhKN1o5yaij1wrcF+MRcYPpJRR
	Hc3dvZrdbYplL7xZHF+r1KWc8m8pc7sE/kaPgCPS05DXg/gGaLpSvWpJLCswYdAdM1fWmINTcKA
	X6acOwdnlTAtH7USR44npiBdO/j1lI48K1OaqXzkTR6pySu4AYAyiy6KfKE23XIVuANxAmCEk7Q
	+gHIUCKdZ2B5E+1CfEO9UTkirbOTW2BK7un4Da3GVbs84hVfD2VxDkjfze6L34AdYgfjj2mrSjY
	Kz1POwTw/f1vMeR/92IcJZQSa+Dakf+kGn4=
X-Received: by 2002:a17:90b:3bc3:b0:3b9:b547:abc6 with SMTP id 98e67ed59e1d1-3bbbb486d1bmr21483320a91.13.1798653112065;
        Wed, 30 Dec 2026 09:51:52 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm13439551a91.3.2026.12.30.09.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:51:51 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Stefan Schmidt <stefan@datenfreihafen.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	Hui Peng <benquike@gmail.com>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ieee802154: cc2520: disable fifop_irqwork on probe failure
Date: Thu, 31 Dec 2026 01:51:45 +0800
Message-ID: <20261230175145.1826928-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cc2520_probe() registers the devm-managed cc2520_fifop_isr() handler
before requesting the SFD IRQ and calling cc2520_register(). On
failure, the err_hw_init path only calls flush_work(&priv->fifop_irqwork)
before mutex_destroy(&priv->buffer_mutex) and returning.

Because the devm-managed FIFOP IRQ remains active until
devres_release_all() runs after cc2520_probe() returns,
cc2520_fifop_isr() can fire after flush_work() returns and re-queue
priv->fifop_irqwork. The worker then runs after buffer_mutex is
destroyed and priv and priv->buf are freed by devres, causing a
use-after-free.

Use disable_work_sync(&priv->fifop_irqwork) in err_hw_init, matching
cc2520_remove(). priv->fifop_irqwork is initialized before any jump to
err_hw_init, so disabling it is safe on all error paths.

Fixes: 0da6bc8cc341 ("ieee802154: cc2520: adds driver for TI CC2520 radio")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_IEEE802154_CC2520=y/m,
  make W=1, 0 warnings). Reproduced pre-fix KASAN slab-use-after-free
  (assign_work / move_linked_works) and verified 10/10 clean iterations
  post-fix in QEMU with a mocked SPI/GPIO harness; not tested on
  physical hardware.

 drivers/net/ieee802154/cc2520.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ieee802154/cc2520.c b/drivers/net/ieee802154/cc2520.c
index 6d1e24b..49b7017 100644
--- a/drivers/net/ieee802154/cc2520.c
+++ b/drivers/net/ieee802154/cc2520.c
@@ -1153,7 +1153,7 @@ static int cc2520_probe(struct spi_device *spi)
 	return 0;
 
 err_hw_init:
-	flush_work(&priv->fifop_irqwork);
+	disable_work_sync(&priv->fifop_irqwork);
 	mutex_destroy(&priv->buffer_mutex);
 	return ret;
 }
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

