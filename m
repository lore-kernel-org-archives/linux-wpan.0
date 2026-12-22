Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908274;
	b=QaqC9fsrZtMJF8RHUL5Ip2CaFQ4whRMME0BoL1OMdAsIr0ypH0Dw3fX0oilAKX1YrLVq
	 vdFvkM137Z91DgT/IDgB5qx86jaDf1n0EBBbwL9eEuIegZv0+B9ivLunOHWS9tYU2zhSm
	 Lu6mbDJr8WX58yWbQfaGRKBS4HVym0aaNdYNpZcTwdzUZ0ZEzMgDy5Youfwn4jU8vrnYC
	 d8oYGD1pUbNETzpD7hH2R0T2jgApHrt/qfSd+2P5W99fcnVANvj67o0vQtFa5CFD0tfBp
	 lIaoMLW1aL/8uC6ePgOCcUWUGEXa9K1olKFpvrywRIycXx1z+8eVPJOwo2BnQ6RndAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908274;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jaf4HesUhjUzgBWBkcYL2YCxXBtKhRya8Clk3Wejg0I=;
	b=GWriab2B9CWjuNJcUBxpfgDI4rBm63tpCLjKgHg7QcGHmVMakGCdbAXX+ju/rryDGOFE
	 HP31F0nfEjaDWKmJFwRipzhi3aDAlTWtVe1gCk3dQwCh1T5PZUx1qSNxD5mvL+PRHemby
	 doHgTD6/iEMlZ/capNFJZcD0Pdbwb0IndxzPt2GxORz8ZR8W6lNOhjxBNTXABhCa/G6Ck
	 sF8uxS+ysXMIQx+wbfCb5usqqqmnqijlEzGnsyOHNnTs71monEZ680oMVcpCIGrWhHtq+
	 U5RKItpKNRanGfvb9PXxAAjlrOBGliBIkMqPzeDvb0WMZqdfcVXUJA9mizPfaJODzzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA0E60A3829;
	Tue, 22 Dec 2026 02:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA0E60A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S22;
	Tue, 22 Dec 2026 10:57:50 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-wpan@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] ieee802154: mrf24j40: SPI DMA buffers share cachelines with spi_message/spi_transfer
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806015.1290947.2223436715332689710@otcaix.iscas.ac.cn>
In-Reply-To: <87ld5jaum5.fsf@bootlin.com>
References: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn> <87ld5jaum5.fsf@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S22
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOn7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2
	KfnxnUUI43ZEXa7IU8s0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Miquel,

Understood, thank you. I will send proper git format-patch patches for
the three ieee802154 drivers instead of plain bug reports once
build-checked.

Regards,
Yang Wang

