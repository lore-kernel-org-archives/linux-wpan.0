Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837729;
	b=H5Ogi1r/u9kdZtWcAGF655B/Mbe6ynC/10ebJZONR0EZCUxqPCbWPgHGk2qsYRcXbJ1p
	 G5KdbbCmDct6dDhbiRTcZlSHc+iVHeKUCz8cT8bjnvKU6lNWhUI7cj9OEJLpBJOOeoTxG
	 s8jyMP/kloTh/K+lWL9gNGDdBP0IuYe5xcz8NXOr0kzrr08BWSwaOhud/uHkGpP7Wctex
	 cUuokL/ZbgVXBsLea72RhzJZ9QpSx4KppR5dW1Lhp5dhLbmdJ/fthjJRA/JQ2XLrMlC17
	 +H1HAsKpbo+mXg73DnKL/9gq1LvXxd4S8Z/00mRhLBNewTZ1EiLjS0Mmb+K7g+nQTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837729;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Ww0VW+hMeW6CweqwBfgeS9gaQWBjL7mSn2YSMEpRLJM=;
	b=Wx8vt+vHAokM/g1SQX9FoE7SA8JYpw2mVWfeooivAaiQbfp3uYjCbhMeBsFVkqsqojEz
	 XOYQQ70vr1zcwHvrMIWwcfjH+lR0yWI+DKq1Maf/zwiP3oWri4st7jwQ1+eBr8nbR3mYW
	 uQxRK3+1/fS1HErWkV++OvEFknKyUsvDMNMLbvErk0yQcCLLbdj2sujPu/vXZ9VGoFdmo
	 fAPxrsRyHr8XY0uC94HwckPrIHjzkF3vJZvO1Kps6YZyKhRuPherhrU0frBHgnsity4dS
	 KfZm1/T/FdsjDyDJCDzPXCBh0WdPfGHspnTr7CeyUbg44ymK0qB/+qrtEtBk06F4qCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C891606A33C;
	Mon, 21 Dec 2026 07:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C891606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S12;
	Mon, 21 Dec 2026 15:22:05 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: linux-wpan@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [BUG] ieee802154: mrf24j40: SPI DMA buffers share cachelines with
 spi_message/spi_transfer
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S12
X-Coremail-Antispam: 1UD129KBjvJXoW7WFWkKF45Xr18GF4fZFyftFb_yoW8XF48pF
	sxKF4vkFZ7Jw1kuayUKr409ryYg3Z5W34xK3y8twn0vr4vvryfZF90kF15Za98Gr1S9a9r
	uF42qr48Cwn8A37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5d9NDUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Isolate each concurrent SPI DMA buffer from `spi_message`/`spi_transfer` fields and adjacent DMA buffers using `ARCH_DMA_MINALIGN` alignment in `struct mrf24j40` (`drivers/net/ieee802154/mrf24j40.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ieee802154/mrf24j40.c:205`

```c

	struct regmap *regmap_short;
	struct regmap *regmap_long;

	/* for writing txfifo */
	struct spi_message tx_msg;
	u8 tx_hdr_buf[2];
	struct spi_transfer tx_hdr_trx;
	u8 tx_len_buf[2];
	struct spi_transfer tx_len_trx;
	struct spi_transfer tx_buf_trx;
	struct sk_buff *tx_skb;

```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/net/ieee802154/mrf24j40.c:205` (`struct mrf24j40`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

