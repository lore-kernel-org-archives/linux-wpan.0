Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756735;
	b=BZcr6tomFrxPoRos2KyDxyPRY2pfYSL+Logpofldz8Yzsd7inKqFO/NaPEt99WlSebx0
	 6Bp1+kG+4GbR8gXp5l04xGkpx8Asub29XDfUQmd7KmqL6mktmzNXZLO+A8j9U37DotCNB
	 Wi+dl7LO7iz2g8HW70am128ANoWwNky71ijq0q84acdEbdAcYvEw9JLd/eZR7IvVok6fN
	 x3vcsGHihxkwFqmqWPr+tgdXIvL3IImXVAZIYM3AB5h4cN2v7mBSemhE1H1q7+dXguuct
	 JFlCdA5QyDK5Kpf1KXQ68Nycuq+mtoY5+QwyWYlGu4tqy8NviRXR+rnjdvjbOfJTx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756735;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WpSwd22mIXUpdKEDXjk0ElKIV9kVSTrKcw4vs3JyvzU=;
	b=jecMdpbPp6ICoFtKF2pDK9u8stn4DHbSnWt75M47umRfV0joYNiJOTuHXOXp4Ijg/S27
	 6+57tzjEI7aoxWiKGnX67sYRg8mbvZhZbwTnuOO8Ol1fq+3TGIHILzW9AxYX2lIRNHY0q
	 pxjrd7jXiuJvFoDYBMLQrOuFM2OOn7HvSD1dhdeWhPHlLQHWqqkzS7L0MN3GDd/dK1ih4
	 7Y+w3yhR/reGhSDy4qJSKG977ux+nLQVXtHMwu0N0rFJixmxxvNvYXuk88VhzwyHqNnVG
	 eLXMgLMoadGsF+8x4tY1Os23+RR5E3OeIgw8x+hbxqFu4d3RBdTEZO7R4CEdixJmrrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="UwxKDj/Z";
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DF6606A31F
	for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 22:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UwxKDj/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798756732; x=1799015932;
	bh=WpSwd22mIXUpdKEDXjk0ElKIV9kVSTrKcw4vs3JyvzU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UwxKDj/ZgD9FrEYNXstKzQO/YqnAL6uSDVlVH06c4vNxlqmwcz9Et1uJkoCdo5qNj
	 HNy7oeQXAHAkf8H5bIrJO5DUcqqj1rtYzLm+oJLOjpW9QZYls5Hp0bQIGt5dOepDaV
	 VrqttDsN5xjEBIUUWd82tyxpQp0YjQj/heu2EnTQ2BoXIUGsKAN51//H80I6d8P8Up
	 tMPcvIy1urYe0SH4OcuiZdaRRg5k+i8zFlko9l0RdxELuS8OKA5N893r5bAIOgkiAR
	 w5tdY4BtxkoHgeiGRBi9tSOI8Q87NepsoJYQNrGWiFcwRcCO8zjqI4ViSDosvlv4sp
	 QQrURK/X3uPgw==
Date: Thu, 31 Dec 2026 22:38:46 +0000
To: Torra Sowmya <sowmyatorra@gmail.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] mac802154: Declare scan event template as an event class
Message-ID: <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
In-Reply-To: <20261231124716.5633-1-sowmyatorra@gmail.com>
References: <20261231124716.5633-1-sowmyatorra@gmail.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 79f0de198aa8398be627755164a797103d161dea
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

On Thursday, December 31st, 2026 at 21:48, Torra Sowmya <sowmyatorra@gmail.=
com> wrote:

> Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> added 802154_new_scan_event as a trace event and used it as a
> template for 802154_scan_event. No caller uses the template event
> directly. Declare it as an event class to avoid generating an unused
> tracepoint while retaining 802154_scan_event.
>=20
> With the tested x86-64 configuration, size reports a reduction of
> 588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.
>=20
> Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Lee Keon-Hyeong <leegun25@proton.me>
