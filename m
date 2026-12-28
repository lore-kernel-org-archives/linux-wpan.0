Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423227;
	b=txmK1dqJvXwLuZiWZxmRMmkSFHLtkSNqtJmxO+/CVXz3DkDEYCupOEaIDrn7BqnaULnf
	 OKTTHUCRr7Wg2OToIgFnAruf7iBCJO9o24E2U3SfVO/TC9TnKsh+aPIM4b+Y/c9MvQ3qm
	 23JMdl3FBMIh4fxEg2ZcyS7uZ5IBEDF9DpVC6ZAvi2kJG91s9sCCq4CbV0QGwSIyYYC4+
	 v7Akqnf95dV5gH028hfKQFxxBvVG8uzovKMS0FSLlQs3tCAfbDRCYnE7u8yx+1LpG7gK9
	 YZ69NxD5aCZTTACGwG9pvb6ZOHJ6mjBe1PgKo8DfEv3x5GDrtKH79J6ejkzirVAntOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423227;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RQDK77aW9aEfZUGfXXcJXRV0Zg5jY/CjaUBz5vRZFJU=;
	b=PvZlV1gBTPwIjbE6m1WCSRlIKSFtmdehp9HAS3qTQ97rKATVsLP58mNCBA3NaMSEaJcg
	 k6QOWEhPqzy7wDXtRHYiksreJg7tXcW877FhghtfFnr1P8pXugt0nnbVbp5vIsOGEWUKz
	 JR9irFQVbOtvqCq6cMUa/ri7uuiqXaDLRYXkS8YX0SDZYUgH911AmBuJdu/amBww99cvR
	 S6pWZXWnv9YQ7KtKwwp+hFfd0tlgPkHbjNZ+cuDjYCk/kjzHaEA5Bi9XPEpWHLokDZ8QT
	 tcCklPPFK3VA7qgxvSA0EIR0m1vcm1zad1qg+CKGcvFVLpi+6rZtuUzz8n19XQuSuxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fP0Ejvu1;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A409606A32C
	for <linux-wpan@vger.kernel.org>; Mon, 28 Dec 2026 02:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A409606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fP0Ejvu1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798423222; x=1798682422;
	bh=RQDK77aW9aEfZUGfXXcJXRV0Zg5jY/CjaUBz5vRZFJU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fP0Ejvu1K5ASipoWODlEHF6ryg31eRZ9udCsIsdFF/rFI52TsMTe6UdgP8e05L6ZU
	 qWMzT1vdyNNwHFDQi9+dFX3FkTe7CYm6NJCXbwTmdrYuIFO+G31SpFB9dcuMcrCbrZ
	 AlO//d8huijRTjq6FyxhzPpUHDPF8cNSUvIHLPyyzRQ0WaWTgBt+N+2h5TPp2ItMs2
	 DI54zA3duIeiX1Kd7OuhYURzjppiZDs/mFmleqA7o0/M3LxEjIPgZcJqBDhb1lzVm3
	 lkiORe6Sx2RO88k3uCMlzUJH35bc+HnjcRe3zHME+ufFXUHUSnGVoC1nO6ncAtc16g
	 tttozm5+HzhrQ==
Date: Mon, 28 Dec 2026 02:00:17 +0000
To: netdev-bot+sinfo@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: hwsim: honor LQI when creating a new edge
Message-ID: <P86XhrKFLpAgV_ElqP4uUC8UO-42-DEJObelxNF97sJzJC0i4LtRg-iQ6LTqXZyqOHYJtB5pZcBwG4w0kNBIcYu1sLmDIxWrp5WJgKqeFDA=@proton.me>
In-Reply-To: <179842258512.3287.13618808579255629459@kernel.org>
References: <179842252700.2166497.4448128119785460760@proton.me> <179842258512.3287.13618808579255629459@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: bbc8c3c2b091cf3ed06476c6b42958acb71088f6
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

On Monday, December 28th, 2026 at 10:49, netdev-bot+sinfo@kernel.org <netde=
v-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20

I found this while working on improvements to link emulation in hwsim.

Thanks,
Lee
