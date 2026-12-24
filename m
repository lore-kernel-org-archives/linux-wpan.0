Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100026;
	b=znQTbTNcGpIhkOlp7KJnt0DlPlItt4DL+QncA4T6gZ7SUbC254lhb6xVbFFb/IxgBb7z
	 vqvOTCPOlcPvy0586Wc/nlOHC23m75woPTCKBJsCLbQU9KiSV5QnDg/oQDFZf9ockWxDX
	 0XOOTwVsQpvhoFtagqsuFFuW0o1AhakPhRbzow4eD3+lVXfa/hk4g9M4Ze7uMJu2l9n1S
	 owirIpYYBxNsag4X/GnCfhGSQ/nC1xFAoICjc2dLChzBz05VgBQJK9STtlnu8mlSRBIpP
	 3iW4o/inqs4NROK2EwHN5wtNzEmtt7OQBZv0aC7Q3lksb2Cru3XMCnExcJRqNdGlqeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100026;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=b6quQydCUnadQ9hrG05cbnjiQ2vEvZA2RH1eZqOjy7U=;
	b=OxmlAftslmYoPcOHnVgIkq2pEz4gsz1mM2lClM9pNWNcGkyTq0z14N5Uk5PRgViht+fF
	 YU9jQim3eOwjf7AkXkQKKkfDS4z5yxjSX02BlvbpjKdGn4FWS3PqL7WSRjHYMPZn7Dujf
	 aY/ma5XWjt6m6Gty/2dI/TodVu0TYG3GNJCCQ4LpNrj05mr6RbJaSQFbKytmY7lARPIv9
	 ybRCJfF0XWiIH+ZlkfCHQSTu7uivFxYeaPNJ7yfeFPno9fpfvETKuI7BrUuBPwPbTuRSu
	 OjBCp0xolEpgSQ8bNf81wI4ntJztQgj2FB7EfwOoZeQdHTYTWbgeiDgQLbp1hLSPOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sUKsBlag;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CA5606A31A;
	Thu, 24 Dec 2026 08:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sUKsBlag
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6D564C10B45;
	Thu, 24 Dec 2026 08:13:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1D843604ED;
	Thu, 24 Dec 2026 08:13:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BDAF8103C0F9C;
	Thu, 24 Dec 2026 09:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798100023; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=b6quQydCUnadQ9hrG05cbnjiQ2vEvZA2RH1eZqOjy7U=;
	b=sUKsBlaghivKhQgvM9CCc9/YfzsITF2QgkzowLmbwIvRNhqgrMltrgfZ1thA2rJepA7iEN
	GYRF65oVnzEnkzRLXMccDrNAWzmDGOkIqo+AcyDoG2RSSVqmNWX6bTJgC87fyHQgBVBINJ
	779cFicEUbYR7gf+PEw0p9k0vJVq7luwsyM/US4wz95gbKKMqVKAogM91Owb6adKrA03Zw
	1PqospRIMbIQcwz6iWeYIBgWrbGADFL1kpk8S+SgRXlEeQ07nmjCa5SVpDSW65d9JklPAX
	KV4Ym6gkjfzrjZE/DONLzLaV0qILdeOZ8ZzZWTg3v/yPhOvflIPAHUxSNfU3DA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>,  linux-wpan@vger.kernel.org,
  netdev@vger.kernel.org
Subject: Re: [PATCH net v3] mac802154: free the skb when MLME TX is rejected
In-Reply-To: <179807008285.459885.511066386899176181@proton.me> (Lee
	Keon-Hyeong's message of "Wed, 23 Dec 2026 23:54:47 +0000")
References: <179807008285.459885.511066386899176181@proton.me>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 09:13:42 +0100
Message-ID: <87a4lv5c5l.fsf@bootlin.com>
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

On 23/12/2026 at 23:54:47 GMT, Lee Keon-Hyeong <leegun25@proton.me> wrote:

> ieee802154_mlme_tx_locked() returns -ENETDOWN without freeing the skb
> if no interface is open or the netdev is not running. Its callers
> expect it to consume the skb, resulting in a leak on both paths.
>
> Free the skb before returning from either error path.
>
> I found this during an LLM-assisted review of the MLME TX error paths.
> An earlier review of beacon TX also identified the leak.
>
> I reproduced both error paths on net/main using mac802154_hwsim
> by bringing interfaces down during scans and association handling.
> Tracing confirmed that the rejected skbs leaked before the fix
> and were freed after it.
>
> The patched kernel built successfully on x86_64. The in-tree
> selftests were not run.
>
> Link: https://lore.kernel.org/linux-wpan/179370015236.488856.9062135405491525675@kernel.org/
> Fixes: ddd9ee7cda12 ("net: mac802154: Introduce a synchronous API for MLME commands")
> Fixes: 4f790184139b ("net: mac802154: Add a warning in the slow path")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
