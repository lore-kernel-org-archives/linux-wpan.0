Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786268;
	b=ifuWMvwBUqiZbnOzPwLthQOZvdWlkbC/iQpz89eW5Jc061W8tlofH6TLgZF38tm3UsqE
	 TwnrX4wIy0wWDb6HqR/91ZXWtupWY8NUiM88bLHoK84SWTOAIUBWB3burs3Y6hoskjB9N
	 OMrtW6wijjuEavDS82mK9cjclipUynCGO/En+/AQEctLExct+OeiH+Oi7CuUd/HHUVV6k
	 xbslO6gAf3YYqd0dhLeVxLwzsxEjNK/obyg45hnIFYDBaKQXYDUzH3I5injK1UrTJi49C
	 IEGJNObS4X5e2g8jE1q0pBTJn4UTTqkRxMB5C/Lz+Whh88DFh/7hZlUjikieJuRPrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786268;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uhg/hs7gTq1YExRXGnJV/uFXg8UXjTs8Yt42y6bPE9w=;
	b=XBSBsUxF92uR9UC5HJ49SeejgExYIszG3Npksw3GIw0DbXN2KewsNdfpsEobiAqRxX8J
	 z08VOh8meYB5SVnm0l8V6U2FUoeLG8U4+hVwzOzC5Tp5CRQ9RIeZMdhVptQbrWmxpmXd8
	 u7Aop1xZUBXpjM78OMXXnUzccSxEFXlTHs4gC440LXc98qYEIIDJpST6iqoHnJVsKymyH
	 jkIHz7JFuizeJNr8qA1InaFrX6FLJZHKz8eIzKQK9KilTqYySKkXldueMU89kDYK8Sblo
	 lyTPhJNjfVw+zlilZaTNRWunabNffopIOjgJA95qggcNjtOzZg6vEM7J1dSuQWm8iXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E186D606A31F;
	Fri,  1 Jan 2027 06:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E186D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=xkifyj5u3jaurkndlicech67hm.protonmail2; t=1798786260;
	x=1799045460; bh=Uhg/hs7gTq1YExRXGnJV/uFXg8UXjTs8Yt42y6bPE9w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=V+gZuszH58OJS4MgPhYUyLtZ4TRw38/pT3zbjOMEXGR3hSpBm9Uc6O8A1j86xqRxX
	 8zQgkjWM7q3umBFt2UVKJNVuu2ReLvnDdT6bqI3Q4pdPhIOE2q5Hsy5U38OIQDo9n8
	 Kqw2P5L5q4AbHEIT8Z97+WfKrAKuktym6j0R6hGu7/dll0jQODJfQI45jdgKKzv0PI
	 D8ZsQBKuBP8JWXTCjAacGDJuznvQOnOMUpnbr07GDp6ow/PnQn7Pdf20y9A7ik6cMV
	 y/P24AoynnWq6vKidmMsVkbV86z1QTA+G/B5xD4/33vY1yI881H+1Jh0QiIpAIl3yG
	 SMiiTgZff06Aw==
Date: Fri, 01 Jan 2027 06:50:54 +0000
To: Torra Sowmya <sowmyatorra@gmail.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] mac802154: Declare scan event template as an event class
Message-ID: <Vv_nKB8UhOsi8l5TiGrig_HZmxS5Kqb10Q7fwIHwfu1wq47C8aZCexWKUcEdMQswZtgoT0tCfGNijdhfL0KsuQXdiHT7PFw4cDiFs9VFDbc=@proton.me>
In-Reply-To: <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
References: <20261231124716.5633-1-sowmyatorra@gmail.com> <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 3208fe8da7829778a77dd1cb6c0c377d2215759b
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

On Friday, January 1st, 2027 at 07:38, Lee Keon-Hyeong <leegun25@proton.me>=
 wrote:

> On Thursday, December 31st, 2026 at 21:48, Torra Sowmya <sowmyatorra@gmai=
l.com> wrote:
>=20
> > Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> > added 802154_new_scan_event as a trace event and used it as a
> > template for 802154_scan_event. No caller uses the template event
> > directly. Declare it as an event class to avoid generating an unused
> > tracepoint while retaining 802154_scan_event.
> >
> > With the tested x86-64 configuration, size reports a reduction of
> > 588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.
> >
> > Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> > Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
>=20
> Reviewed-by: Lee Keon-Hyeong <leegun25@proton.me>

The change itself looks good to me.

It would be good to specify the target tree in the subject prefix.
This looks more like a cleanup, so I'd lean towards wpan-next
without the Fixes tag.

Thanks,
Lee
