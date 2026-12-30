Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657978;
	b=2j731Z014kpa59hXFfwme32L/BiQiLcV9UMGE0Kzr4abND5Bd6Be54js+EiNYv0lLgAO
	 t/IJ7yfwcpfcuNfzdUqKdBUb0E7hTSQJ7AzIKcrQ3Cugqg+MItVu73Cb3GBWV3zrQmiOd
	 QMbBCLc+T8Hwg4BWYeVl+M6IHMQ3vV8qWrxGsDUn3TfTk1Wz4SOotf8P2i2KHuIyJlaBo
	 OjLudP1G777FpTlBuVcqcb9SwMfS1pw6WzLyXszrj9FXArlVvZm+znrO1zFOLm2QqKOPu
	 wtq92K/PRYhvnK6XbXhbop5uAKSIMGCfJoEyoULWePgI7hbXuVuVN8afYbG36325MTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aq93FkHza8KAqxg70pEn/Q5KLeBGoK6GpFKiUHt/tRE=;
	b=ZX0xt2pPRYkLuFLgL9kpJsGTcpW/bcz03E7V7EZrBrW46hzevqyIeCbo851/gPq+j+6q
	 OVrRCmLNxZDv5eN7eesoLeDMAxbCHozKJuLKGmu532krCMfQRFi5eNn6cQaXsWRp74Y5e
	 cIYmk/DZ9ODUcoonaAZi3lPACzCmoBFhXZqjrfJd5RxyvjbIgOEYD1yc0VO1aEtryTXCX
	 21BdWSgwEcytQScpxrn+CevM9Sk0EtHM4/p9YXfkERPX9W5IokTLyIYaDKgcGSHXnqSBE
	 +rHrdXTPMgBylWvsfUHor4f0a4nB7VlvwTKmhSrBxJjoY/qJ0jsw1LGxF9TVEySgucg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPxFHxJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C803606A31F;
	Wed, 30 Dec 2026 19:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPxFHxJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFDC1F000DA;
	Wed, 30 Dec 2026 19:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657978;
	bh=aq93FkHza8KAqxg70pEn/Q5KLeBGoK6GpFKiUHt/tRE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZPxFHxJFBWsNrkG420J5t9KVKjmotZPXWqfBpZfSdI3hd1U3tk8Irk11kzLVmE2AX
	 pSebn7Psh1VVsMNEda8lzRphLrrR2ki9kZd3RZ19L2pnLQ/AKnnU9O5sOzuVuqBmSq
	 GQz8Q9t2AWa0JsfVfaUlAG6N58svVMMDTXLiV/LA6+ViqNTR2JNP0o65ahWBLPxp6A
	 Cy5kbATIvBOVHtZqLe0ZL4fN0N+Nf/OP6oxGWx66uNYO7XgFDJovTnq2AZFME0yrjP
	 Vqn8oyLgoQ6YotHiAuI/+rJvg1lL7vsS1gaQNavh5y+/ozUS7fEbKHHmsmJcwN9cQT
	 n4HTlmM48pAvA==
Date: Wed, 30 Dec 2026 11:12:57 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal
 <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] mac802154: enforce configured security levels on RX
Message-ID: <20261230111257.6a586338@kernel.org>
In-Reply-To: <20261224073538.1581722-1-shawnq1@163.com>
References: <20261224073538.1581722-1-shawnq1@163.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 07:35:38 +0000 Shawn Shao wrote:
> LLSEC rules must be checked before a received frame is accepted. When LLSEC
> is enabled, mac802154_llsec_decrypt() currently returns early for frames
> without the security-enabled bit. For protected frames, it also accepts
> security levels that are absent from the configured mask.

Based on sashiko's reply more work is needed to fix this properly?
Please respin and address the issues bot didn't mark as pre-existing
-- 
pw-bot: cr
