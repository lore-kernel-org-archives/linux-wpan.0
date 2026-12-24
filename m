Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099921;
	b=njpzQgpDE1tYzZ494syqOyFFzPN/2m8UNfCxBxPdED+ZNClEYXLDBB6POeAtf/sXXpKB
	 9bXOJ31JstJTPFGHf1iGjNCbFhWth38Tb2cNLuACOfLpWoDX33mDzjBmKao48xysR4Wae
	 ty63WNkI9S0DKCb+1WJT1bLtetkeijVuMqLWMhWAO9SVr2bRM8++iaFTJA+5uAyYjQd1h
	 zwxR6Dnq6uArAYRg9RnCY+DCKFLIfOHkBkx8nlRk4xWCGzBov09250CHUvVGRFRh9+dZ2
	 hoFm7JDbIplnESW/lLrlhKa90d85gP2IkygnbKM0N1UWCqKu+Tqg6XVLdRNb6KOFqow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099921;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=l9YZeFM5dQs732QIWSL51I0G+w4jpGjvG/V+pjg8L9U=;
	b=hibHJvNch1epMRtpuSpjc1QOd0vKsluF0PKe1dme4QJlvWhug6YBsH/oeMYk3roVDXhH
	 mimsoUE4gp+5q+N3WS00MPG9iwJ5UZV3oEXyFhy6fUFgnj242Y29YBSkC/q1qaUHxfzI7
	 6t4NQKXgpHAwJp/OHoCnGV+uFdsizqNST/IQMBfzqkqc+lPLqkCiqtONTDgFtIqk9Jzwo
	 N1RY1XKLdquVrwkiaxcUhzlQJPJOPc9/+tkYdGTfv86IlVdg8BVZoCMsFgs+2gdewCfJG
	 HoT8O+ax9Slnele7l/hnXPZgqWZ6sw8st9vZcotMxDu6mtGyiPfFF3quq4Pgh5Mlyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="FPZwTq/7";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC27606A31F
	for <linux-wpan@vger.kernel.org>; Thu, 24 Dec 2026 08:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FPZwTq/7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3A253C10B45
	for <linux-wpan@vger.kernel.org>; Thu, 24 Dec 2026 08:11:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 04873604ED;
	Thu, 24 Dec 2026 08:11:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 62783103C0F9C;
	Thu, 24 Dec 2026 09:11:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798099916; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l9YZeFM5dQs732QIWSL51I0G+w4jpGjvG/V+pjg8L9U=;
	b=FPZwTq/7wKpM6VLcCzIjrTgcOOoczQduFPIc0melnOSAFenLW8+wMLBUDKh+2zC1x5vaSc
	zxo46RwJkBUaFK8oNF0awhRxwR+99mEaelJY6Oj38k1YlsAwEQQhEqhVEtHIljYWdnn1T/
	XvXjGHS6km+kraqP/FpjWpnfQC+YzgNq6SQw+zeBiFySGDGeZ/AZZjFmt+K1YUlyzVmBLZ
	XycpvmpHQx0p2lTOqEPhRTOQINpRvhhEHX3g+Jc5vsf6rYlfpkAbBacS0+xyY0DvWrhV6S
	RHHIqpKU1hTjD/BfoJB90YrPe+zFCLlsP8geJmB4SIsBuGzGFSypZzb8cnX/xw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Shawn Shao <shawnq1@163.com>
Cc: Alexander Aring <alex.aring@gmail.com>,  linux-wpan@vger.kernel.org,
  netdev@vger.kernel.org
Subject: Re: [PATCH net] mac802154: enforce configured security levels on RX
In-Reply-To: <20261224073538.1581722-1-shawnq1@163.com> (Shawn Shao's message
	of "Thu, 24 Dec 2026 07:35:38 +0000")
References: <20261224073538.1581722-1-shawnq1@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 09:11:52 +0100
Message-ID: <87fqvn5c8n.fsf@bootlin.com>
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

On 24/12/2026 at 07:35:38 GMT, Shawn Shao <shawnq1@163.com> wrote:

> LLSEC rules must be checked before a received frame is accepted. When LLS=
EC
> is enabled, mac802154_llsec_decrypt() currently returns early for frames
> without the security-enabled bit. For protected frames, it also accepts
> security levels that are absent from the configured mask.
>
> Apply the configured level policy to unsecured frames as level zero, using
> the command identifier for MAC command frames. Preserve the explicit
> level-zero and exempt-device overrides, and reject protected frames whose
> level is not allowed.
>
> Review of the receive path identified both missing policy checks. A
> deterministic test was added as a temporary built-in initcall in the test
> kernel and called the production decrypt path. It confirmed the behavior =
on
> the base and patched trees. The affected object builds with W=3D1.
>
> Fixes: 4c14a2fb5d14 ("mac802154: add llsec decryption method")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

LGTM

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

Thanks,
Miqu=C3=A8l
