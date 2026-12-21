Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837726;
	b=lt3DXEHvFRNsuhavGkfFBLdVEa+CCGcaLP+LlxXbey0lXVISMebIUy9szWi+GEb9Lga+
	 IkYCHAXbrV7AymkIAEISn01iVrEkvPkneprTdQdYzDXqGUvsnw4gYA7SUwl6CdFnGEHHN
	 N30tWq8SvEqjsgW+c2b0CdNbkn9JApOYxrvTbIiwVFuCNRx/fRu1FZfzLk/CSRWt5muE7
	 M/X9DG8K2nNVWPBGc0SNU3uL+f/SDG4wPop/w8jQsJqcxxYmbzzg3g/PfHMpXfo0dyKFW
	 OTI6wFs14G1b9CEhoBeKOdWX+0MYrD02TUY4bRrSA4j3sNPhca9k06BF4aC7hpKBLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837726;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Js5FxaYDQwoUqdkQQSkPmLzoNmpaJI8R1tO+slqOcgg=;
	b=XePFEs/2Zsg+o8CF5tzKPHnqkoL55x32P0kSfPxCEdoLd2M0x9E+Laj4j8fyHRAGq/OQ
	 PS8QAJai9hSME6JJeTCVLZ7QUMLRVZbdxa1BnPZiA2KgkgmQnxRQcAGjQ2eF8pzxAOz6Q
	 i0qGhEuw3vNXZ7PTpnF/019bwCX55hJeitCsTbM1qCKGs2iud5NHajnwuZH62aF9StA8Z
	 xEOSvNyljFmnj7RHwQLm4MUMqC2BBrtj9EqlpgAdTe/6op1kx34TdfNrSqmWTU00SEngh
	 XX7qkMG88MWO6iEtRTpPrb0QxC3GvGIKBqIz3Q80PeOTrNjFhgW5hXnkyFKI1Koy5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9370B606A31A;
	Mon, 21 Dec 2026 07:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9370B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S11;
	Mon, 21 Dec 2026 15:22:02 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: linux-wpan@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [BUG] ieee802154: mcr20a: SPI DMA buffers share cachelines with
 spi_transfer metadata
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769963.7822.16536480335890057531@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S11
X-Coremail-Antispam: 1UD129KBjvJXoW7trykuryUuF4kXFy8Kw15urg_yoW8WF4UpF
	Wqga1UAF48Jr1ku3WUGr4jvrW5tws5W3y8K348J39YqF9YvryfAF12kF17JF15JFyI9a9r
	Zr1jqr17u3WkCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5d9NDUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Separate DMA-mapped byte arrays (`tx_header`, `tx_len`, `reg_cmd`, `reg_data`, `rx_header`, `rx_lqi`, `rx_buf`, `irq_header`, `irq_data`) from CPU-accessed `spi_message`/`spi_transfer` structs using `ARCH_DMA_MINALIGN` alignment in `drivers/net/ieee802154/mcr20a.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ieee802154/mcr20a.c:421`

```c
	/* data of tx packet */
	struct spi_transfer tx_xfer_buf;
	struct sk_buff *tx_skb;

	/* for read length rxfifo */
	struct spi_message reg_msg;
	u8 reg_cmd[1];
	u8 reg_data[MCR20A_IRQSTS_NUM];
	struct spi_transfer reg_xfer_cmd;
	struct spi_transfer reg_xfer_data;

	/* receive handling */
	struct spi_message rx_buf_msg;
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/net/ieee802154/mcr20a.c:421` (`struct mcr20a_local`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

