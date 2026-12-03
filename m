Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296501;
	b=ccDOB6QBZx/J2vacen4y5AIWhksgocW2gF9y3r0LMmIz0Acr36pEsABsXexXimjaFhDj
	 5sQ9F8Rrp5Ld2v5TwmXOMI/t27ZzlZdLYHs5lAzWYi3G0dZefKz8CDkqej4eoQobBQGra
	 PSfW3s35j5XyFhhulE5DLbuQTVw0HzBDVdoM0UOHhWVNfSSLCXDn8Jq1Z6Eb6UfQscUFD
	 yNwx+Cg9fRy1NMFTvEe5e+jiBof/TFfwtOQmGvdo7ufJSLi4srO4nn5sHLKUYIdmGL0oP
	 K/tpEI6D7suBC9TQvyCUwbQbrKIcl5/nr95wsHYzUdERsNzSph8reT8ztCwE8QBaIwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296501;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhfRVBts7Dl6y3UkVKho3l0G7BQu04mx2R4d5kWVMD4=;
	b=N3dua5cjlRn5mbsR4Q2N+v2mwXINLUedRxsKNM2T4KVyWVFCjOXUmx5RV2lpZsdWmch/
	 TqOooY2iGs6czTSe6UsR0ZK9ELhKVewLpn8YFyzectkYOtPsWvqsUNX0XqVxWdRvf8iPG
	 u86WL96ZX+SPp9F1+7MGY77f5kIv3MTM5ECrz/+lwSECvvJYGteQE7lc40sstJmW9OLW3
	 p2/GMDJw58WVDa3GOEGL3oM1XmgY6r89NnZEjpp89KcpzhUROPWd8v46F6ZFFb7Euk5BF
	 q+38Fg4xHEWCMH26merH4jBZVP6B21w3HFuNAvMBuE8QBwMKoulC3Iyg+LhPXvt/e1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B42606A32C;
	Thu,  3 Dec 2026 11:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B42606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 660FEC05C4;
	Thu,  3 Dec 2026 12:14:51 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux-wpan@vger.kernel.org,
	alex.aring@gmail.com,
	miquel.raynal@bootlin.com,
	netdev@vger.kernel.org
Subject: pull-request: ieee802154 for net 2026-12-03
Date: Thu,  3 Dec 2026 12:14:47 +0100
Message-ID: <20261203111447.305861-1-stefan@datenfreihafen.org>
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

Hello Jakub, Dave, Paolo.

An update from ieee802154 for your *net* tree:

Hui Peng fixed problems in the ca8210, cc2520 and mcr20a drivers.

Joas Antonio dos Santos ensured that frame submissions are handled correctly in
corner cases for the atusb driver.

Wentao Liang fixes a pending urb in atusb and ensures references are relased in
fakelb and phy.

This will be my last pull request for ieee802154, I am stepping down as
maintainer. Miquel and Alex will review/ack patches on the list directly.
It has been an interesting decade. So long, and thanks for all the fish.

regards
Stefan Schmidt


The following changes since commit 0d39bf81267861742b80d5f1c52e8a63e9ca0ca1:

  net: ethtool: do not call get_regs() for zero-length dumps (2026-12-01 22:58:10 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/wpan/wpan.git tags/ieee802154-for-net-2026-12-03

for you to fetch changes up to bc10f5da3e77499a7024d4c2d263d3ca04f8481d:

  ieee802154: atusb: complete each transmitted frame only once (2026-12-03 09:11:23 +0100)

----------------------------------------------------------------
Hui Peng (6):
      ieee802154: ca8210: prevent stack buffer overflow in ca8210_rx_done()
      ieee802154: cc2520: ensure tailroom before skb_put() in promiscuous TX
      ieee802154: cc2520: flush fifop_irqwork before destroying buffer_mutex in probe
      ieee802154: mcr20a: drop corrupted RX frames instead of reading 125 stale bytes
      ieee802154: mcr20a: fix 1-byte out-of-bounds read in mcr20a_handle_tx()
      ieee802154: socket: fix shared skb BUG_ON and double header subtraction in dgram_ioctl()

Joas Antonio dos Santos (1):
      ieee802154: atusb: complete each transmitted frame only once

Wentao Liang (3):
      ieee802154: drop the extra phy reference in del_iface
      ieee802154: fakelb: release platform device if driver registration fails
      ieee802154: atusb: drop the URB reference after a failed resubmit

 drivers/net/ieee802154/atusb.c  | 24 ++++++++++++++++--------
 drivers/net/ieee802154/ca8210.c |  2 +-
 drivers/net/ieee802154/cc2520.c | 10 ++++++++--
 drivers/net/ieee802154/fakelb.c | 10 +++++++++-
 drivers/net/ieee802154/mcr20a.c |  6 +++---
 net/ieee802154/nl-phy.c         |  2 ++
 net/ieee802154/socket.c         |  2 +-
 7 files changed, 40 insertions(+), 16 deletions(-)
