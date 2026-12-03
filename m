Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297865;
	b=MFart0tBtyOkZskiWw8grhyE1YlvCSF4tdmuYF1EdEokGQPhZIrmKp8DgMXJJOiT1kej
	 FC/t0f6gn+Rzw/do+nmyKfqW66A3QR78rVWYDlGoitM7+bJ4+LQl340vTh9al7n3Kx6je
	 MhZ5RAAj3qIJQ4r3BVwqnAHmKMjqvMKTkBJ368deq0lFOMp3DenQO74K9MjZlaY4KtsRl
	 slLqkSoORrZatwiiermNUUrP0ZuKlQvRmSv8THJNHG2qqCWrDokHKsMP0ZeETdE4Ax36Q
	 6h1t5Bi6XyHuhTONURgUUAGndEeANBYFVDXjdtQXsgVvFbC7qEFtMgYbuYC1q6JK6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297865;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=V6v8x6WkLtAai8dLOABKbwH/UjNAHHCTWQK4btgSVuc=;
	b=ka+/vrF9m2p3iNZmIfqVTnwO8LK9+v50PMGbdeVgnHqgTbHMCd2w3o0aAKKPj6ceg0Ko
	 +GJQA9vT/m0G+GFBdlMZ5sHh0y3iVXmuMeoWfqjYThDKsHJ/OxiMSPCJOW2+3Fw8m6ceS
	 0p3S/ztDjSgLJt5Hyr5mbmbMRc+Tcam8/hl7ohvC/q2sFSKG8fE65bcR48pj6zTGabtIn
	 na1/BckWg889VgjpwhRZb3am8FQh2eOliyMM4Ze5arG2p61AvOrdXx6C+vho4/1a3vUa4
	 WsGp+/9puwR1aLml0+IDs5Wo4l45nuQk1m0A8Y4kQlVaxJitIdjwtNYzlGjtEtBVSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rf5Rmm1L;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC997606A322;
	Thu,  3 Dec 2026 11:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC997606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rf5Rmm1L
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 85E054E41851;
	Thu,  3 Dec 2026 11:37:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5B590604ED;
	Thu,  3 Dec 2026 11:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 53D1F11EA1866;
	Thu, 03 Dec 2026 12:37:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796297862; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=V6v8x6WkLtAai8dLOABKbwH/UjNAHHCTWQK4btgSVuc=;
	b=Rf5Rmm1LVYqcSc2EzedQCYzOAzCk1Z3/NY/aKSgIgenh478/j2lsp2QAwMkd9/mp+qEsCx
	aFnadmKBJ0yQ7Bbw3NODcnkwMyd8+xwqFfC+ZuV9g1Hj/9bfQYhjtHQthP7nyu89rgF0+x
	1TFR4XN2geFz0UNVUKc0wrpetkFTU4ONRPZlADoYxzwSbXz3EUsXItBlE5OvVfxUOvq7LG
	TtpPC3eA663Ngenwl6eQKqMAPKdqnJEFS6UBexmD1J39ZIqoLrJegQJpwunyLItFyUJdrD
	nJ4v2FKXUMyQw8A3arZQRQXO8WvvcdJvacCSsj/LZb9/BXpCwsQIBIDk2o/G5Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Stefan Schmidt <stefan@datenfreihafen.org>
Cc: davem@davemloft.net,  kuba@kernel.org,  pabeni@redhat.com,
  linux-wpan@vger.kernel.org,  alex.aring@gmail.com,
  netdev@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Stepping down from ieee802154 core and
 drivers
In-Reply-To: <20261203112009.307728-1-stefan@datenfreihafen.org> (Stefan
	Schmidt's message of "Thu, 3 Dec 2026 12:20:09 +0100")
References: <20261203112009.307728-1-stefan@datenfreihafen.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 12:37:40 +0100
Message-ID: <87fqweiohn.fsf@bootlin.com>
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

On 03/12/2026 at 12:20:09 +01, Stefan Schmidt <stefan@datenfreihafen.org> w=
rote:

> It has been a long, interesting and rewarding journey. Time to hand
> over.
> ieee802254 will still be maintained by Miquel and Alex. Drivers will
> switch over to orphaned, but patches send for them should still be
> picked up from the mailing list.
>
> Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>

Thanks a lot Stefan. I'm sad to see you leave, it was a pleasure to
cooperate with you.

Acked-by: Miquel Raynal <miquel.raynal@bootlin.com>

Cheers,
Miqu=C3=A8l
