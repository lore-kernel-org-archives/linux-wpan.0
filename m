Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842823;
	b=aPoPTHCkz/i+ui0qn+EgWg4j/lVO/t+gK/dqA7MHKHQM5nW5t38e2DZPyP8+T8Mt2FOs
	 LoSZKWjOOZ4ApWdtwH4uGwkJ5kXGl8UXC93J9oW9k9m2zowKCSkY+DIhecshK5QXZC2BD
	 D1yrNu9Z21hQrSWL/MVIgv8XfojSAJvyFvfOmYpfTDX2Cs3tpIXlNWONQfVW+3CnB0RQ6
	 IoCExv0xK9YNIv0Ajv1lb0qWMZ+UsMZcFl25BfDp5rKXg6hBhEYlJn2J+kUZvtavEouep
	 9esmzmczJyDKlyU9h8jTV6HDUCH5LlIjp5Fnrny43Flmd5AxD8D4WO40U4stIL6r3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842823;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=XeZ9mvWScZgERaqKTFgchA0zHi3bZgo6/2dYIB73o8o=;
	b=DGvffp+4eiaLkY7TCXpwq43VA/5eHBrMDbR2RVbjcTzCQ00zhawFBKbi5ArHTRspQjGR
	 W/s49sNkvpKS/uRxR2PsqPUhyfZkb2kbFXmSR/MPkNolbcUMLhQ+JgG1idg2Ya8ci/lvE
	 IWaFGylYe/6vybuw00Tizy9lbBJ3A5JtmBSo7T+CVdOi2Jzx6DK8+16+Xswye4Pq8BzbL
	 632TLKmuAJb3eeumv8CrP7hNMUcJTCrJdrgqVcb8EBeFW6rpm3FbTb4Z1qoS8OryR2g0e
	 sWFnIkLums7w0G1rf+3LarTBd17zTB2HnhaXbrLmRuW7PXMpBYL57n8Yyx4Ty9IzCaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S7kjOQ7A;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6F0606A337
	for <linux-wpan@vger.kernel.org>; Mon, 21 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6F0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S7kjOQ7A
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D0BB4C10B70
	for <linux-wpan@vger.kernel.org>; Mon, 21 Dec 2026 08:47:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 940F960360;
	Mon, 21 Dec 2026 08:47:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 298FD103C1E10;
	Mon, 21 Dec 2026 09:46:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797842819; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XeZ9mvWScZgERaqKTFgchA0zHi3bZgo6/2dYIB73o8o=;
	b=S7kjOQ7AZAqsJuI9ud7VLYoH9Bgc2HxvQdTD067Bc9XOSxXG2ir5MNqSlwGVmFmNO0BWBD
	k9pzTWR7ZZ+CJnphYLk6dCmyYi9oQ0DaTWAgLZRqQBel4W2m8CErCD21tvbAvRhDR7bQs+
	a+ciUVKY7Hk0euM9HGioWT9U+7cVmjX0FmQKUvkl8dHoZ6UuxQdbBr8yCVmq+X4Bw02Kyr
	RBeoxHsSo7SkFb+LWW4tTxZmuPmF+8+kyAY+2budFO99JDC+Ah9kQI3S02tKx6g40jL+aC
	TQu8T4s22UTEvUFdtabpUnYEGDoZ2caMGX5GPZGSD7unG6+XUYK5xJ+X+OfrEw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-wpan@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [BUG] ieee802154: mrf24j40: SPI DMA buffers share cachelines
 with spi_message/spi_transfer
In-Reply-To: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn>
	(wangyang's message of "Mon, 21 Dec 2026 07:21:39 -0000")
References: <179783769963.7822.17153675924899555920@otcaix.iscas.ac.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 09:46:58 +0100
Message-ID: <87ld5jaum5.fsf@bootlin.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 21/12/2026 at 07:21:39 GMT, wangyang <wangyang25@otcaix.iscas.ac.cn> wro=
te:

> Isolate each concurrent SPI DMA buffer from
> `spi_message`/`spi_transfer` fields and adjacent DMA buffers using
> `ARCH_DMA_MINALIGN` alignment in `struct mrf24j40`
> (`drivers/net/ieee802154/mrf24j40.c`).

Thanks for analyzing these drivers. Unfortunately, we won't be able to
process those, so please send a proper patch that we can review and
apply instead (same remark for the other 2).

Thanks!
Miqu=C3=A8l
