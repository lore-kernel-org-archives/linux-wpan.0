Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285658;
	b=s0QLVdhzFYE+YysUJ6Gcr11iUJDD5lAn8WCO4fS2YH5xgQEzPtEzbAXws6q8P3rgRCNh
	 uWmfFrau/zC3Rq5x89k9yIYzkyaqoOFSuS0sXDju9lU4GX6skrWDNaVHt/t5HR01pbysP
	 7HtTxUKl06chZqojjxFOdGOcuzKmfxQAEnXo8tT6z7MR+UcBwuTOsqJntFWUgve7qPgxK
	 repQgzWMTFPO3hV3Y1VyIuNjs0nO7XUbCquuxiIxBZ1qWJ3lnEt8QMvYwrxruwMaikihW
	 RkDyNDEF0pXD15A/kQz+fD92koBlx5DJrZryG6Onl0WNweJDDAZ6r3VTeTokfJocfWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285658;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5/Gpmt2cSPgM0lcha6qw7gHyZ+uMWAUaAesgD2i1PaE=;
	b=p0Zgrev9i2uwUg8qAHphVVbTibP0fxsDliSQQyRsz9D4pFh+JyKBjnP6efPKVME9DB1I
	 9sFzCjPcwENZpMuHIZWNJ3MK0ZbdazZshgkQiAz1WqIEavn/VE7JVxrhOuinUSmZoTGRS
	 x0Fm1e0Ib6IdwNRE9MKWSYcHnt71LEQKUbt8D/dxgTsyfkuFgu7C6wkupK7L6IoyVukQq
	 c++nlXl2YrbzIJJjoTh8e7o8RQBnyB928uYR9lb0w4E7MDNgTv5PPp+Er+xKyXCuNco4w
	 5nrn61kG3Sg96Ryz6Hb6caJR6gNhdebCo0wqTXoaKkIcK6GHBQI2DE9nhpHcEcrqbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4498D606A322;
	Thu,  3 Dec 2026 08:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4498D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 2070FC07F4;
	Thu,  3 Dec 2026 09:14:15 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: alex.aring@gmail.com,
	miquel.raynal@bootlin.com,
	Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH wpan] ieee802154: atusb: complete each transmitted frame only once
Date: Thu,  3 Dec 2026 09:14:10 +0100
Message-ID: <179628563627.233542.12025786720116701404.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-atusb-tx-once-v1-1-43e2b92f2072@gmail.com>
References: <20261110-atusb-tx-once-v1-1-43e2b92f2072@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello Joas Antonio dos Santos.

On Tue, 10 Nov 2026 09:03:25 +0000, Joas Antonio dos Santos wrote:
> atusb_xmit() stores the frame being transmitted in atusb->tx_skb and
> atusb_tx_done() hands it to ieee802154_xmit_complete() or
> ieee802154_xmit_error(), both of which free it.  tx_skb is never
> cleared, and atusb_in_good() calls atusb_tx_done() for every one or two
> byte bulk-in transfer it receives from the device.
> 
> A device that sends a second tx completion report after a transmit
> therefore makes the driver free the same skb again, and drop
> phy->ongoing_txs once more.  A report sent before the first transmit
> calls the completion helpers with a NULL skb, which frees nothing but
> still drops phy->ongoing_txs.  The stale pointer is also left behind when
> usb_submit_urb() fails in atusb_xmit() and mac802154 frees the skb.
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/1] ieee802154: atusb: complete each transmitted frame only once
      https://git.kernel.org/wpan/wpan/c/bc10f5da3e77

regards,
Stefan Schmidt
