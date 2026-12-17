Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530185;
	b=VyYnZYscJLRjl4ZkpPw6upj3krSmpdWyC3Ere3I9Vh1nGKi/JIg3DPSplIPkeslZ5YiO
	 wAbYD3H25iOPtcorkiafGbrbn6RWKbTTIMCIZ7CqcWEhqBwUlvjYn9rCuR3H8HwqbUeme
	 7gZCy9CnJWESvtcN5RP3HkE5T3w3BB61kIQFa3axyedEJRbTW42wgU176GjZqnSJp5J2k
	 BimI0B5xdQwuTwUisVlCXI099AzVdZUdrctRzAF3m+9BanRw9iMOujZTbQzaO1sAPORMu
	 D1RutSbTaXLPFOT7hiSfFMOdDPQA+xNLw97c9MDJfthsMrE20h3xiN+mK4qtXYrnMOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
	b=rl4mMGbWQqI11zoR/kmjiurLwqWV/qhW3iHSors3Vp9vQvHm/OeBY51633J6Z6NL6JEx
	 CmI6z5BB0Xj+B9WZkcaRYYhWxNicITYzPz+TuMKVWM60gZ24Ru44d8fei3JD4wXBiCVrV
	 Z7F17slj2CaXPVUKlz0lnXj8W0HX8IFkoJAaaJDMv7J9PWCf1d16o4QSywYsMUGEQ8/PV
	 khT3XPyMEPB93zmueOaBBV83FRpYeN4ZnZF3NLkusAnZBlTOAaiRzOFheAsCzezNBZ4Ad
	 xCKWJauOgNylICwmqHu6gcvp5XQW6n2mdMQfxQ5KJEuydxcDBnLkZWMEqiYv6hMCLFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFAA606A329
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso656141f8f.0
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 09:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530184; cv=none;
        d=google.com; s=arc-20260327;
        b=FKbh+z5QfEYuV9Q8CewAr3hJ9tB8rWyU9LIYqr9vJag1RONXaiKTE53yvk/jDFeb/m
         zRK8JejIhgAoeMCJL38qi2fQ9cM+iVpjtLFnUfjNupiMBri8eSA0tpNvHmVC11cWXcLI
         PSS7h95Wc23O5nOgd/fnhbl3T6S1PB/teJAMS0bKOa9NbBsnr8lIf5D/aVpNjCvpgFvP
         nHFLY/UntJzQQ/anDLOSCHdwN8jVg2wzSyNwNA2fc3pEqxnWxAyJLeaM4c6aPTTlBrAg
         6n3Eq8SCpRBc0RwKRJ++HZ54WYZubWheJ91DMDpdj1oW7/p2PxcyrqtTMCu35Zj+sDJc
         aqcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        fh=z/K7CHI4kABaQpUpqRugReAbvOj+bxpBdqOGjacP6cs=;
        b=bAHSHdHdgTbz8jAoRB1J6KE9TiAkEMnYVmS1bsDvZculL+ZQXp3Pj6Xi+CJSl4VpSE
         ycyNDIiHP5vn3x1IewgZt4dJV2Pf+xkEBtLT5gyqhNMkBDMlIpe+G4phc4aAirRwCvgu
         djC4Zv4VMeRVZxq3YSNiQGiVklS1Ri1vlrXvUFRXiKKtGh+Lk5zdJhU3O3FKc6MtYQZH
         8pxLup2Zar2Km2RxybMAMlWRmI7gkCbwCwcJ1pLzrliVgm3zd5cC8+ES4IJEUyrNwId2
         Y1QY/R+/sW7U+GbnvMA0kOT16OurMr/o9XMvO+31t6Bwh7lzt98avaMKyxU251icbAoF
         IzSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530184; x=1798134984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=xwWzddDXR3nurgggxfWb9dEZl4XGMHLuYNYdzYwTQ4KnaEBwuyb5H/fl53H6NUu25d
         i9U+c8jb5oBoStj0vsd82P4DW553LN0GKuwYko7InFob4lgkoDmgSlPj5xUwsDG7MJ+2
         dAJT+Ql6wh4m9yrjaRDWOLgh0T6nz7pSDZCCI7Yy2QXCc3UUtCGyThMIK/v95owhMP+p
         e4cdYyyUh63bY1sqfIwTPDKrjU6Zmtcke9pIIBgb/KvKpBQTpK1uLCTIXavvINwbxwgK
         gZgwgYKAQEM5K07bohbnbLCuCV8SYrW0ASiwFtfhmaBn9PfyE8iEQi3IoFULCIbAapEL
         7FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530184; x=1798134984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=mn9qIG04HZSOv2RqBZ0pOok7X7n15Asm2UQzbNypcPFuBKUp790N12rCESZHsyiH/B
         et8FVqzIQnnFUbCtjgQ8x8zq+DmDgO3dxT3XiCBSOz1DBIBqZj4ddXy+PqcF06netCv5
         sgIreTIMTUCr/5t3HF5cp5QFFq9XnxOu3fjvEGS1L3Nl79FSsMj3YttC/dw1z+1mwl01
         QWrDCT5cmt/k35yZnlLiLFyBmjoX+Orkns8p5rZibmbwBnUtD1uB/cVNnuWadvPp+zrf
         0z+oKP7hXx0hjiboBxzkQxIAeLkRAVswlFDpzJs6UDsmPx5OBuYpHhuyGBj3D7cypQFA
         En9g==
X-Forwarded-Encrypted: i=1; AL+hErHIvvH8a8UmVbtybBsauczDCDVXPfHzfhHZijuQdDTlrbENjMW9otEvRO3Z7m+1HN/+uWpKNM2MPIIK@vger.kernel.org
X-Gm-Message-State: AB4q+uGC1OJY21L2tIkL8cBBuJaeJ9ayqVuCwkcSCIBsrgyu9tngVgV2
	ef5dy7d1s+vth1vBF4pD93P7sFFrM73AqV+5sRe88j1Uo18ONxeU1FfUNRryJTYSJ963I0e6H9a
	mMGM2KFV1sfQ1BrIA5LNoheMnGMOtu9o=
X-Gm-Gg: AZFdTZcDjVA6AAX1cVA+F8PBL8RzlOZukXs+JzJ9mbeljWan00d9FnYVroAHMthgBpU
	X/ctThQ/ntDX542Nz8na6k+DCb4NSjeywOVmBY0ZBAEH5RzbXZuXHL+jhmkHkHBKHrRk+2m2d60
	LZNbQOddMJav/FmodjwC1W7ePJdeei8+JZAi6JLzu1LazhQrX6hBbsldUuiC1Cur7Rc8rqd7/nU
	+cMygp/m4nMnuS4O1HvoMHXzW/hYm5Zny/bPbgZ1Ygm5Fjy/LHlw2D+x1EpAx9aSQH154Lx92qa
	qIYTS+fw+p2g8DHK3aLolJaIfMcuvN2Xct5TceVALrzmp+yn0f6p5VpEyPZ/N7kG8+X+yq8lRBH
	fU//DVkGvII6w2+Zt5Sk6p/WEwRvkHhU+px+oFXNhSstD6b355X8XiJu2Q+7TvCRbnnHHq6z4RG
	MKIxmoPOwVAMyKGnGQ+dZciHHDmpT5Zibx8YYsLA==
X-Received: by 2002:a05:6000:2882:b0:4eb:1759:1cd4 with SMTP id
 ffacd0b85a97d-4ec1de58203mr5231252f8f.23.1797530183574; Thu, 17 Dec 2026
 09:56:23 -0800 (PST)
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com> <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
 <87bj6l9tr1.fsf@bootlin.com> <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
 <874iccdjbz.fsf@bootlin.com>
In-Reply-To: <874iccdjbz.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Fri, 18 Dec 2026 01:56:10 +0800
X-Gm-Features: Aa3M54oiQySkmh7xCexQDWy17cJLKLVb6nuMqV-ouMLsS2mUQlTcWusDDBUkCpg
Message-ID: <CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, alex.aring@gmail.com, 
	linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
	michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
	kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Miqu=C3=A8l,

  Fair enough, I'll drop 3/3.

  1/3 and 2/3 don't depend on it. Can they be applied as they are, or
  should I resend them as a v3 without 3/3?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
17=E6=97=A5=E5=91=A8=E5=9B=9B 23:21=E5=86=99=E9=81=93=EF=BC=9A
>
> On 17/12/2026 at 20:45:10 +08, Wong Steve <shyckless@gmail.com> wrote:
>
> >  Hi Miqu=C3=A8l,
> >
> >   Thanks for the reviews.
> >
> >   On 3/3, I looked at waiting for the worker in the cleanup, but I don'=
t
> >   see how to do it there.
> >
> >   mac802154_scan_cleanup_locked() is reached from
> >   mac802154_abort_scan_locked(), and both callers of that, the
> >   nl802154 abort_scan op and mac802154_slave_close(), already hold the
> >   RTNL when they get there. So the cleanup cannot wait for the worker
> >   before the RTNL is taken. Waiting with the RTNL held, for example wit=
h
> >   cancel_delayed_work_sync(), would deadlock, because the worker takes
> >   the RTNL itself to set the channel and to start the device again. It
> >   already did that before this patch.
> >
> >   The worker also calls mac802154_scan_cleanup_locked() itself when the
> >   scan ends, so a wait in there would have to skip that case.
> >
> >   The patch does not hold the RTNL over the whole worker. It takes it
> >   before drv_stop() and drops it after drv_start(), so it only covers
> >   the stop, set_channel and start sequence, where the worker already
> >   took it twice before. Sending the beacon request and waiting for the
> >   next channel still run without it.
> >
> >   Did I miss a way to do the wait there?
>
> It's a complex situation. I understand there are downsides to the
> current situation, but I haven't invested time in searching for a
> solution myself. LLMs help a lot but tend to paper over the bugs rather
> than fixing them, and I believe here it is one of these cases where the
> locking is not ideal, but this patch makes it worse.
>
> Thanks,
> Miqu=C3=A8l
