Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520873;
	b=mILcT0nCY9QU/5a+37UJ/mAKniMZIqMJwgkElaWjyAEe6Wz/fX5+N5T7KhmCE7SA6+TY
	 hUre+s15FD4+E39ZUm5mzsPa/LyjEEnG5odS6NW05bh79qI0nhjZ4jj3KTJYiyQXyctX/
	 IoAk12VaGkGdfOnbB2xrzWASafshwxyphoXcz8MBH/+IW12uZE51NRwnf5ZHGXoH1ERKD
	 BQ6ymbQai58tpbsXZOEnXKS0Ec+RyHQkYDEWxn77IM5bMbs2zCH+jXA7icFpgSnECHU7r
	 AlkcEONB3CCW3h5HavteEeT6UgY16GbbrBqkN9iiJrtVMeWY/htuJy+OQeqGF+CUCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520873;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=h6nF5ru4MJnM4WROyCJPD25EFTFSZv1g1hp15jLcJtc=;
	b=B5KfGEJExQZpw0dgj3tNpIbNpA+LMdOywAMhA5a2Yc9qbabzS9YY786oH5gabPbZx6G4
	 gYoX4pqCrthn1X9HqpeuINVz1XIfesFD7g4hfuKSl3hzZHQFRB/GqhzDhfO6rHbjtNWiH
	 JPDBzalctco6DR0PwG1z9RC7li1brc764y4ztKcnVPj3CbVpwCmIkjGB0d8zmC1poheki
	 MhLzZVjZsNrKgFUMi4maV06RFai9gykr0Yg2L8WMrjvVCiffRcZx1fCf/36bTP2e/dJuC
	 vOp5mUBxx6LeFJHpe6ifBmnQKHiMcKMVK2aW9ucz0h63kF5AcirEDq59nRX8t5zEvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="S/EmkARL";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A6A606A31D
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 15:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S/EmkARL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 20AD1C072A4;
	Thu, 17 Dec 2026 15:21:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74D22604ED;
	Thu, 17 Dec 2026 15:21:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 739F1103C1F37;
	Thu, 17 Dec 2026 16:21:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520870; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=h6nF5ru4MJnM4WROyCJPD25EFTFSZv1g1hp15jLcJtc=;
	b=S/EmkARLQ5zZCSpQBU8gmjrGSUm1wmIBfltusSPD2MgRTb195lzLO0IbtKNd+9jtfTuF9w
	4EUpE+Ywwu6R1S7RhZG7Equn7h1S2EOnveJBk1vj4UWScTEadgKMwF8ggr7xW83IAjjFCZ
	dXBVHthrbPbvOziEjD3OTFKFGngTvkDW7yClyomqP8tc3+hFcWJPkZ+gGEdSRxNcEm0CFT
	o0CrzpTCH4aHrfbQDZAwPvakuLJoVWwfC7DgkuaGua2sjsW9Unb9ApNCZIP+EbDGXSJfR8
	Zdx1Fpc3hjcj30I1IfjxX3PYFpUBhh0ek7arqIsYLF2uiWtc8vFuWUztX+VIPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Wong Steve <shyckless@gmail.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>,
  alex.aring@gmail.com,  linux-wpan@vger.kernel.org,  pabeni@redhat.com,
  edumazet@kernel.org,  andrew+netdev@lunn.ch,  davem@davemloft.net,
  linux-kernel@vger.kernel.org,  michael.hennerich@analog.com,
  horms@kernel.org,  netdev@vger.kernel.org,  kuba@kernel.org
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
In-Reply-To: <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
	(Wong Steve's message of "Thu, 17 Dec 2026 20:45:10 +0800")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-3-c4688fefa57a@gmail.com>
	<87bj6l9tr1.fsf@bootlin.com>
	<CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:21:04 +0100
Message-ID: <874iccdjbz.fsf@bootlin.com>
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

On 17/12/2026 at 20:45:10 +08, Wong Steve <shyckless@gmail.com> wrote:

>  Hi Miqu=C3=A8l,
>
>   Thanks for the reviews.
>
>   On 3/3, I looked at waiting for the worker in the cleanup, but I don't
>   see how to do it there.
>
>   mac802154_scan_cleanup_locked() is reached from
>   mac802154_abort_scan_locked(), and both callers of that, the
>   nl802154 abort_scan op and mac802154_slave_close(), already hold the
>   RTNL when they get there. So the cleanup cannot wait for the worker
>   before the RTNL is taken. Waiting with the RTNL held, for example with
>   cancel_delayed_work_sync(), would deadlock, because the worker takes
>   the RTNL itself to set the channel and to start the device again. It
>   already did that before this patch.
>
>   The worker also calls mac802154_scan_cleanup_locked() itself when the
>   scan ends, so a wait in there would have to skip that case.
>
>   The patch does not hold the RTNL over the whole worker. It takes it
>   before drv_stop() and drops it after drv_start(), so it only covers
>   the stop, set_channel and start sequence, where the worker already
>   took it twice before. Sending the beacon request and waiting for the
>   next channel still run without it.
>
>   Did I miss a way to do the wait there?

It's a complex situation. I understand there are downsides to the
current situation, but I haven't invested time in searching for a
solution myself. LLMs help a lot but tend to paper over the bugs rather
than fixing them, and I believe here it is one of these cases where the
locking is not ideal, but this patch makes it worse.

Thanks,
Miqu=C3=A8l
