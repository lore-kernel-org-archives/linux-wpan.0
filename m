Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296817;
	b=oIHlLL2tVlvh41TBFMvsF2cbfF84vE+ryh/kZwgHtBhuh6rYejclynkX791DUsQVg95r
	 9Q+dHJ+J4Z4MI/WGivH1f4kPsp/1qsKpTCDghIXzAJOHa2707BTyKwn9HMAMSwkYefDIT
	 dbTQbVuQ+O5ZNg1agzhJKfGQ8eDtBTYQ7pRz1J/XSYO+b2WgeMTJxREFg65nfQ5oXwReO
	 xPqfAgYF4u9wOMbXfMe0WjCTR3dlWC/TZX5he8o8FWPab+ZiM8bMSlOwHVuSgPviRnr79
	 +JnC/lhuIbj/r/x7U58u9vYBmXqEr86tQ5Ev+RDkAPfkxZJvIYm7WCKVSrTWPq9S+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296817;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U2ZMS9qino9Lds1styyVJdTFctG9hfLeNqRh8GwFHeM=;
	b=fz5F+YqqddBsi4UkGuEugl8mZTx9Qb4/MSdKNFc/QH+QHUe++oIuT93pO0xc7gINVOi3
	 WjFBQtcdsRHvkr3qiMhzCMuGQD1WpN4lhk8qjFldvJyBJBHylKeD7ZexzPMuZ2SaM8H5I
	 H6D9LZncHeVnfTppKI+5HIwKpaGOInlrnWaQhWqin+WkyuUkpJhAp8qo17e8vLlPYpVlQ
	 WZu4YZGpF0uNCxcbR6XuPAGCcY4BM6MtyMf7opOedXQh3ol5s3miUs20y1mbMoEMT7AN5
	 7FW1NuJEjLC7nM3yUteVcYn1p+5CruOMYWamU/mp8DsPv7Skt4vhMt/YYb4HrIsdLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D73606A322;
	Thu,  3 Dec 2026 11:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id CA7A1C05C4;
	Thu,  3 Dec 2026 12:20:14 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux-wpan@vger.kernel.org,
	alex.aring@gmail.com,
	miquel.raynal@bootlin.com,
	netdev@vger.kernel.org,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH] MAINTAINERS: Stepping down from ieee802154 core and drivers
Date: Thu,  3 Dec 2026 12:20:09 +0100
Message-ID: <20261203112009.307728-1-stefan@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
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

It has been a long, interesting and rewarding journey. Time to hand
over.
ieee802254 will still be maintained by Miquel and Alex. Drivers will
switch over to orphaned, but patches send for them should still be
picked up from the mailing list.

Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
---
 MAINTAINERS | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bde216003f42..ce22eaf93b16 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4441,9 +4441,8 @@ W:	http://www.attotech.com
 F:	drivers/scsi/esas2r
 
 ATUSB IEEE 802.15.4 RADIO DRIVER
-M:	Stefan Schmidt <stefan@datenfreihafen.org>
 L:	linux-wpan@vger.kernel.org
-S:	Maintained
+S:	Orphaned
 F:	drivers/net/ieee802154/at86rf230.h
 F:	drivers/net/ieee802154/atusb.c
 F:	drivers/net/ieee802154/atusb.h
@@ -6119,9 +6118,8 @@ F:	net/sched/sch_etf.c
 F:	net/sched/sch_taprio.c
 
 CC2520 IEEE-802.15.4 RADIO DRIVER
-M:	Stefan Schmidt <stefan@datenfreihafen.org>
 L:	linux-wpan@vger.kernel.org
-S:	Odd Fixes
+S:	Orphaned
 F:	Documentation/devicetree/bindings/net/ieee802154/cc2520.txt
 F:	drivers/net/ieee802154/cc2520.c
 
@@ -12883,7 +12881,6 @@ F:	drivers/clk/clk-versaclock5.c
 
 IEEE 802.15.4 SUBSYSTEM
 M:	Alexander Aring <alex.aring@gmail.com>
-M:	Stefan Schmidt <stefan@datenfreihafen.org>
 M:	Miquel Raynal <miquel.raynal@bootlin.com>
 L:	linux-wpan@vger.kernel.org
 S:	Maintained
@@ -16694,9 +16691,8 @@ F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp4821.yaml
 F:	drivers/iio/dac/mcp4821.c
 
 MCR20A IEEE-802.15.4 RADIO DRIVER
-M:	Stefan Schmidt <stefan@datenfreihafen.org>
 L:	linux-wpan@vger.kernel.org
-S:	Odd Fixes
+S:	Orphaned
 W:	https://github.com/xueliu/mcr20a-linux
 F:	Documentation/devicetree/bindings/net/ieee802154/mcr20a.txt
 F:	drivers/net/ieee802154/mcr20a.c
@@ -19062,9 +19058,8 @@ T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-mr800.c
 
 MRF24J40 IEEE 802.15.4 RADIO DRIVER
-M:	Stefan Schmidt <stefan@datenfreihafen.org>
 L:	linux-wpan@vger.kernel.org
-S:	Odd Fixes
+S:	Orphaned
 F:	Documentation/devicetree/bindings/net/ieee802154/mrf24j40.txt
 F:	drivers/net/ieee802154/mrf24j40.c
 
-- 
2.56.1

