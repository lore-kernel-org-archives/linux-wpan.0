Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285091;
	b=DwzkOoTdu8fYBdq9iW7SBMvXB4qAYOnPR5l4ozb2HJXfOz4+IDM5eeFIZcyjYZzrPTSl
	 RoLG5fJDEOt2J8jvmFvdv3XouegjPfCItCpWelIma3Chbsd6mR74Q+oty4gzwrnyzCTiL
	 /Lf2+kjSiAeuGuG4XPonZ3/EKqstMCZLZV+A1h2OiV6uyA1WT/5mxk9JBmudn/MaDoehm
	 haAvGnxI+I5/7vQbjP/K9EnyYCYdkrQG+4llFp6DvmpsnmwPYZgcCiACrDFL2cC0QmZts
	 hPucBO7NdvvTZ6lfOEjaUoaJ+MEFsNW9MP/i4/ldOVPrRF4tKECqh57zp3qH69sQvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285091;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4kRrPLzDrtj0oYgEz8oQGqDl2vmNwFZu+804102vfx8=;
	b=lr4xbpA1oHaKxdb1WRWocyIl+yEwEvmcrerWnteEBTo2oExV6xXvehW4DVpzNQkDhLwV
	 gSg7nGQtNqXVVhhJlyxPxGEF4+8yFInlDo9g+3HUutcGidFtCEuukXjdSOA2Hu+yG4FG0
	 pffEbzn1KWaAqLEOOc49nYJXTsuv4tmwlCv+NKtcoQSY9JKZDunYYZ+g55QnA8Ngg/wEz
	 lsgibVpKdWS3yekoe1TPvdZtDvthPrzG5cBMwwfZM1kHZyGoE/+QR1tj6EsGR+31uqM20
	 Nc1Au8AcgEizSSo5aOqRChMyuU76MSsFZd5/9VZaiGG2fmNB1IGqprEFHns20eI1M3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE8D606A322;
	Thu,  3 Dec 2026 08:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id D0C78C0A19;
	Thu,  3 Dec 2026 09:04:48 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: alex.aring@gmail.com,
	miquel.raynal@bootlin.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	Eric Dumazet <edumazet@kernel.org>,
	Hui Peng <benquike@gmail.com>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	horms@kernel.org,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ieee802154: socket: fix shared skb BUG_ON and double header subtraction in dgram_ioctl()
Date: Thu,  3 Dec 2026 09:04:42 +0100
Message-ID: <179628507733.223960.6667299266274351065.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260919212855.3241205-1-benquike@gmail.com>
References: <20260919212855.3241205-1-benquike@gmail.com>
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

Hello Hui Peng.

On Sat, 19 Sep 2026 21:28:55 +0000, Hui Peng wrote:
> In `dgram_ioctl()` (`SIOCINQ`), the queued skb at the head of
> `sk->sk_receive_queue` has already had its MAC header stripped by
> `ieee802154_subif_frame()` prior to `dgram_deliver()`, so `skb->len` is
> already the exact payload length that `dgram_recvmsg()` will return to
> userspace.
> 
> However, `dgram_ioctl()` computes `*karg = skb->len -
> ieee802154_hdr_length(skb)`. Calling `ieee802154_hdr_length(skb)`
> re-parses the payload bytes as an 802.15.4 MAC header and calls
> `pskb_may_pull(skb, ...)` while holding `sk->sk_receive_queue.lock`.
> When multiple `SOCK_DGRAM` sockets receive a cloned copy of the frame
> (`skb_shared(skb)` is true) and the payload is non-linear,
> `pskb_may_pull()` calls `pskb_expand_head()`, which triggers
> `BUG_ON(skb_shared(skb))`. Even on unshared linear skbs, subtracting
> `ieee802154_hdr_length(skb)` a second time underflows `*karg` to a
> negative value when the payload is shorter than the bogus parsed header
> length.
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/1] ieee802154: socket: fix shared skb BUG_ON and double header subtraction in dgram_ioctl()
      https://git.kernel.org/wpan/wpan/c/0c732cc420a8

regards,
Stefan Schmidt
