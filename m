Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213774;
	b=rDNLGbXwoTJMjWMDX83ZOMN7zZzjStoBxUjmZgASzH+tNYuUutWgmo4vPNQDitMsCUkb
	 gF31HpbTn6v+ZjA7UY6LQja8IRy8R3C1wIYXQH6t+JJg2yHHMmSHwBZrwzoH+oIPomhUS
	 wnoe1C552lCJ21vGXbGq/yzu08B0lVi6GYECC3MiRN+JdMR5Jq5BPBgw5uuKrdKMjGUds
	 Y8X8vhJRG/61+1omQ2jnCxA+uvrqoivusuAHy7QlKaLxye6kkwrYoGhFWlptAJ0FIi+MW
	 7qUsCxiBxOxDGREm0jTxpZ9+H4+I8iBI15RibPUPzYG7ZHLZXAnY2K7oAb7U1iWOsXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213774;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/+E0ayGvktuL+B4zoX61McPsEoIewdFKpfzUJ74/bM=;
	b=AJuj1LwTjVekP7aafVpmwTNT32WH/YhMrLK/KJSlWPoQszPQlgPlYfIjcOf1mEfsQCVn
	 L/Ku/PIEgxStYmzbr2I46nHTom7RlkRm7pkZKMajYHaoJzzeYhpxRgRxirpDEszmjs9sJ
	 l8ELNN2mbGWWJ+A0EnHVf07h6ybSp84YGb5AfXcrE6jxNzzQNEoEpRp7jVqkxjaUKY8e8
	 mROwyfsGsev7LFaCxUfDBb7EXbP4QgDg9VlfozJuq4KclQcMOMo0Bq6odIQW72eLk+rsY
	 GEZzxaYCq5VhynZXhHMxTtrFPGEUpKpYW15YbKV8trfYaeo53+iitxWWeLqu2ect6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24F8606A325;
	Wed,  2 Dec 2026 12:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 7DF50C0338;
	Wed,  2 Dec 2026 13:16:11 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Hui Peng <benquike@gmail.com>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 1/4] ieee802154: cc2520: ensure tailroom before skb_put() in promiscuous TX
Date: Wed,  2 Dec 2026 13:16:05 +0100
Message-ID: <179621376050.4008582.1804800093169027009.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260921074207.2289391-1-benquike@gmail.com>
References: <20260919213639.3316625-1-benquike@gmail.com> <20260921074207.2289391-1-benquike@gmail.com>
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

On Mon, 21 Sep 2026 07:42:04 +0000, Hui Peng wrote:
> In cc2520_tx(), when priv->promiscuous is enabled, skb_put(skb, 2) is
> called unconditionally to append the 2-byte software CRC without checking
> whether the skb has at least 2 bytes of tailroom, triggering
> skb_over_panic when skb_tailroom(skb) < 2:
> 
>   skbuff: skb_over_panic: text:ffffffffc080071a len:386 put:2
>   kernel BUG at net/core/skbuff.c:214!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
>   RIP: 0010:skb_panic+0x170/0x172
>   Call Trace:
>    <TASK>
>    skb_put.cold+0x23/0x23
>    cc2520_tx.constprop.0.isra.0+0x8a/0x1d0
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/4] ieee802154: cc2520: ensure tailroom before skb_put() in promiscuous TX
      https://git.kernel.org/wpan/wpan/c/07cea87df087
[2/4] ieee802154: cc2520: flush fifop_irqwork before destroying buffer_mutex in probe
      https://git.kernel.org/wpan/wpan/c/3b5b47d6c91c
[3/4] ieee802154: mcr20a: drop corrupted RX frames instead of reading 125 stale bytes
      https://git.kernel.org/wpan/wpan/c/7e81761c90c9
[4/4] ieee802154: mcr20a: fix 1-byte out-of-bounds read in mcr20a_handle_tx()
      https://git.kernel.org/wpan/wpan/c/3e55353ea9c7

regards,
Stefan Schmidt
