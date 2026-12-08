Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722009;
	b=sTtv/lllqT91A6llxh7d1ab/EPn51dUq348UT/+VPDsbzPcgsxiKTfZkJffJnAMv4zBI
	 YfKEPhd9/WhrHSj2YvvYUhRuQW/a3utT6h/1QOIszAmb/6or2JjRsH0pd3U8yi5uXevUc
	 +Iq2OmsvpVlSLVVhlP7ufaqbNVFwHW1oU167hBIEcmUoOETIGUwSTOyuXnzYbW1SyOubQ
	 ZN56LClP+saY1FttPmHwHPAgztrtxxLiQ9z6/tNt27gnaYUKVZkqMXbhTwYLSUouK6hvE
	 9+h619nF05+BKNst3hikzhHhLVTbysFXT7paySfy72aenSpcQ5upLZ8HYyACljGca1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722009;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=/hbRo2qC8HnkKapoWKJOVuFRUfabuYzvEjFmRA/k014=;
	b=gj9vpJR+RoFgjXwqZAg3XybJDBti/OldYJ19IyWgcm6ksX3epPetOiJc5LgDmapTrhiF
	 VdrCl0/vvnebHAZSpUsYegQ5DA7u5lPZhHqI7GwkmWKx+kvUNXrBvUXzq/JYbj+TKvDSA
	 TNVfdCi0uoHTL0GMErIgtlcHQL8yOIyCsOucny3bk7Ne8hqzZk8lz0bch9Ny6jPb7uco0
	 L8Ghq3xeZ34D5nB82MYr/Xmhh34aQxRKVhTHzNogEKg+n88bg3cHwoiKofVhFk4MAGbSv
	 nalosjCEQXhJLe1jG61kF+4zDmmjSwVcghwWmGqH6GuMzVYgNqE9VfKNpJc3NIHOfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fpgrxik9;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23782606A32D
	for <linux-wpan@vger.kernel.org>; Tue,  8 Dec 2026 09:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23782606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fpgrxik9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BC5281A1993;
	Tue,  8 Dec 2026 09:26:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8869960259;
	Tue,  8 Dec 2026 09:26:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 50A1311EA090A;
	Tue, 08 Dec 2026 10:26:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796722006; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/hbRo2qC8HnkKapoWKJOVuFRUfabuYzvEjFmRA/k014=;
	b=Fpgrxik9N/D/11CPFluEQssdjUdh54CynnmzTMm0SAJKGGZWTNiOWN/7zQB86YehHjFowD
	tBI/R/Wrp6XRaRJRBXX4sYYmrXrDQVeLYx1+iVwpbJDNBSvL7hrwlWtWOs9F6UeX5A8RfP
	stCZ4u2lAvEEL4iqCiVxqFpfKf9xfWzd8t/b9BLhwNLob/CD3mupt6doz+qM2w4Bc7g/jY
	b2yJ/Mo1PF+LdU5NjBauW8aPNQBV66WhtoBrFjU2RunDe436GmJFlXJR5PHDvWYGw7zPD9
	y1W4X+VBfQapxRNsAcY0qxJaKNLlrjOMPZIczfpqM3NnIY2LdgtUTC+fINOHBw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Roshan Kumar <roshaen09@gmail.com>
Cc: linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,  Alexander Aring
 <alex.aring@gmail.com>,  Stefan Schmidt <stefan@datenfreihafen.org>,
  Andrew Lunn <andrew+netdev@lunn.ch>,  "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,  Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>,  Yousef
 Alhouseen <alhouseenyousef@gmail.com>
Subject: Re: [PATCH net v2 0/2] ieee802154: hwsim: fix PIB lifetime during
 teardown and error unwind
In-Reply-To: <20261206080036.2769662-1-roshaen09@gmail.com> (Roshan Kumar's
	message of "Sun, 6 Dec 2026 13:30:34 +0530")
References: <20261206080036.2769662-1-roshaen09@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:26:41 +0100
Message-ID: <87ld6086ni.fsf@bootlin.com>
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

On 06/12/2026 at 13:30:34 +0530, Roshan Kumar <roshaen09@gmail.com> wrote:

> Miquel asked me to forward Yousef's teardown fix after no v2 was posted.
> Patch 1 preserves Yousef's authorship and existing Signed-off-by. It moves
> the final PIB lookup and free after unregistering the hardware, uses
> rcu_access_pointer() as requested, and corrects the Fixes tag after check=
ing
> the file history.

Thanks for the respin. Looks good to me.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

Cheers,
Miqu=C3=A8l
