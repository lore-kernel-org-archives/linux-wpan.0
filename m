Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429637;
	b=L7AZpZ7PFy3jqzGyY6WCLPjLeP7WF38XARjZ8Ma5v5yruQt2TvSOCG8Dwt8t6PAaTBH0
	 R0455F31b8vAYybOSTl3jyaBTNauDxAQQr/KhjqlnDWhZ2FYuF6XRqbkA3m7JhCmhktWz
	 OUOFy4RM7NffMOJTN4G2nOgxUMkEO36Q97fyh38zYPE+WxCbSXmJMLxiyyhRfbskwcRw1
	 kqNy9qVn+cXyxxl9su7WM91MIcDe31vprmCsYRdfE536L1Pmc1Ux6OPN23U+wlb3TYhe1
	 1W+PURyaq1uB1x8FeaJrGDmZfFAMOjfExc85sT9v4wXsr5HCJV0BCO5f/ceBN0axq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429637;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=nBOs8CQP2WAjNYRfl95zrvcqYBNYZv7B5Asp5QnoizQ=;
	b=o0Rh9OlZE1u8lJgia3UkubXFWLus3bqJD6PlLc8LpwoOcNyj5BbgsLBwjH28AdIuUFF7
	 +xquOByq/bfNV978dQ4AcB+Gy1aQ/JVShqsHPLcwmFcGdT4GHmX4DYGBBYfrqJ63c+/sb
	 NHAIs4AiOLnWoMrmIJGtPDAxQ7VCPZioPsCTEybe3ft1IvNe5Xotz/zgEpDd4nX39Dy/y
	 bToSXGjGTFemXfiWzpxJ+72YE7tn1EFyvwt3vZIzOdX4s2AtYHF/8Ng7kCfS8C8e+NGIw
	 aWlxrtrAm1h/d+7DcsbxcT34511ixvth4I0d7cXHWvn55g6tbg9s3KkTfS2pXyC1m2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+tPrRcD;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C925606A32E
	for <linux-wpan@vger.kernel.org>; Wed, 16 Dec 2026 14:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C925606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+tPrRcD
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D45B34E419E1;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FCC060887;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DD34103C1D46;
	Wed, 16 Dec 2026 15:00:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429629; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=nBOs8CQP2WAjNYRfl95zrvcqYBNYZv7B5Asp5QnoizQ=;
	b=J+tPrRcDziQHEa9XPqBfomiOEnrX1N5HfZV2GwptyLZ2q5W+qjnJysb15DTWVLAzLWGsYc
	UhkGpbCIqyAMSVFpV72kaumgya1q344NIVpy4J71Ie1n4ngSyf/lUWCIkNz+ns0FrImR4m
	MLJrrQs6Sl1On7vP65MfJx7pNSwCKI8/gYFXP4mQdBcRT1TKJpfcpWz1X6PIYCk2QCQrXD
	01vWbH9n9hrmvXtwMbn5F2QV7+fTt4sBSj4Fu4YLMUTuZzPlUpyuwIvKR3V8SEbUSONVZd
	UPqRjkwaVm01cj8PJUuTht0ksb/UnSc+xOv137kyM8CmglTloQ3+fDkKmNNTEA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: alex.aring@gmail.com,  shyckless@gmail.com,  linux-wpan@vger.kernel.org,
  pabeni@redhat.com,  edumazet@kernel.org,  andrew+netdev@lunn.ch,
  davem@davemloft.net,  linux-kernel@vger.kernel.org,
  michael.hennerich@analog.com,  horms@kernel.org,  netdev@vger.kernel.org,
  kuba@kernel.org
Subject: Re: [PATCH wpan v2 1/3] mac802154: Do not stop a device that is
 already stopped
In-Reply-To: <20261214-wpan-v2-1-c4688fefa57a@gmail.com> (Suyuan Wang via's
	message of "Mon, 14 Dec 2026 17:26:01 +0000")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-1-c4688fefa57a@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:00:24 +0100
Message-ID: <87cxr1ba13.fsf@bootlin.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 17:26:01 GMT, Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:

> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> mac802154_scan_worker() calls drv_stop() before it looks for the next
> channel. When there is no channel left, it calls
> mac802154_scan_cleanup_locked(), which calls drv_stop() again and then
> drv_start() once. So every scan that runs to its end stops the device
> twice and starts it once.
>
> This matters for drivers whose stop() and start() must be balanced. The
> at86rf230, adf7242 and mcr20a drivers call disable_irq() in stop() and
> enable_irq() in start(), so their interrupt stays disabled after the
> scan. fakelb calls list_del() twice on the same entry.
>
> local->started already records whether the device is started, but
> nothing reads it. Return early from drv_stop() if the device is not
> started.
>
> Found by reading the code.
>
> Fixes: 57588c71177f ("mac802154: Handle passive scanning")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
