Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511527;
	b=OoftgOt8ggPGqFOKBEPQ9aD4mIu5opGvELYN8SJLUKaQe+PRT8blg7Gyi1dRLdEJtNtX
	 ehazuvy8ga5CTK3c45P4pvDZNV7u7u0SCzS6n3G0krKLYdBOZT1qOYOH+krIXWbVAOCEi
	 NBuAXSJtl7dj/1l1Ir+jdXH+4ItLrCQn3EUU1zzWEm4j0tRfHo88P2gPR5ZNeclKNyPY9
	 mwHnG7MBnVaAytAPrGDcze/2+vDjHx66hLA/vlIVWrCs//PiFs8Qhc83d5tk9kmfbYMGq
	 C87HGP38gariM+LGrDMVf4VkfvYfBmgNTRJu2UOhP9vbraKShR5LsFfksBtwOP5WfnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
	b=0sBvjBw1ldPQQccIy/XvrmsQvgZijQTeqAZuVtuYNdN9mJ95rt9Swrj4w61akDwGUNdw
	 XaJo4qyv6bgn1hivJqKiTiKT2CLYILCEBRomhP5UfA7GD2RGgMpupbQheKs7N/S2jqD1C
	 w6+iYIMIRMzeRkm1+g9xH6kAn3esINcqiURCfXF5fYEwJXPedhtU3sd1J1WhhhcHwIeIM
	 PpM6tpXpJQuyPNzFYBQRgXd0f9ZTOOAZMuqeAgSQH6D988/XGfSigk6ETvYpR4axRnyue
	 hxwO0KhphIqqCPwX4gT92nMYRSI861s4P5ddAGKMMvkQkdyVSJjnrpOQJXENjXON9jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D326606A329
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D326606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec860521d9so369657f8f.3
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 04:45:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511525; cv=none;
        d=google.com; s=arc-20260327;
        b=MTF5+wkkm+qVrz0WGnEF0brOJ7bkesw7Kyi8WEltkTc/wlye9yoJIxEwbjEbcP0rJm
         pS1fqHc2LzWK5vUbsHL552Tzf9Ey8al9CzRovYCJdQ7B+0p4C6lUNHPlEibCs4qw7b7P
         mwKLEcq03tQNjIl4G+hGpzjEJi75pLPy1vAR8I0GivG27GRLjK9eiDKnBc9SavAO5nH2
         MYdc0hLSa4+yjcaHsE5eXf0wjgbmnXgwBwZp3qQ/718VR0VJiMLEdANAW432bbLnEVG3
         2Z4orPL5cTkRqQkHdWyJ434gGQnCR0anQozESjpyD3c6GB0YwAb/IM2w+BxRGSiOTRX3
         9wig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        fh=j7nhht4duteS2mN/8RytBnuKEBxjEDn+DetgMU8SXa8=;
        b=ZJGQQy4falPhaK7Xo3jys6jXOdnIlyCwmcNBn8zfsQ7gC8EtuH4BP7xk+918ST1t75
         w9EOLQC0z50U4AVb7lcBZSyfT6ITQn4tuVd5kGjZm4drQ8wpbnEYguM09AfVNqBCfit+
         X6uurDF+2bYYIvmfa5CRj7Wn/3WBkGrg0P1v5qPD2ONEmJOPjc1/HqZjb4EHoeiCmH4f
         vHxe2KRKEtGn1ILZKbfgquny9XWxdbETxur/S3f04ErFS8e+fNeFw05eruZaqfICxagE
         zA8mi3o9DhyCwXtI+Z0fTqV818cGhuWC7zOcOKhNxTCwclHYOLNGf7Wx3Aln00tRvEar
         GZmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511525; x=1798116325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=g+QFghQ2kLBTTY0F9SB1HTiITqt+KWQdD0IDbSFz+YPjz3bMa/EWB/z3JYiFDWbiCF
         JPPaVDn5x06Pr5qfNVfofcecc6161zKnNjvJlYcrXfmcDhFd4w1PE7lKEFI34GnDSrDK
         xQZEZWl9K7EAyq6inC+UjcV/E5p4j0S6fDAHGDRE24vFvdGMuE06dKt5fAlKjs3Pp1sC
         ALAyMceZcNU+7+DSgkJKXJseNuAaeKc4aIEuxULZbAGaPTe4VK5Xhs1yYNgCSJpKY+ZE
         kIGFrdf561TCmAWk/zKpdz218MBR+80nwfOmjR1LrUgQ69cjmykxkauYU7oMG/2cUU49
         XbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511525; x=1798116325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=sWvWi9IJdFAk51pQz/vtoDITogdhRUML0UHTujgF+4T4PvN58JOs5QNERoY0zehn4q
         zh1MN+m6d2wXeYhYngsO14ZvYoQn6YjmrWus3JruRvswGgzvtmlT/aT9tUA9FUHKWw7O
         NakrDYHayQowNIp19v/TeLqrmG4cAwN0NK9BJOlBNrVbAuSN/lgdtiL2s9owOcrG7SYA
         5ZVoChSlWahvSvyIv+HFSu17mp4CPWCP/f9zWd0huQdD1pkYTze4iaTJgyaGLk5k4l4C
         hqlfotcz5LURVuvPkUJIwdE1nBlv/TonlDwQsfj+zCPftnRjbWvAa0iPRmuFcDuIN23x
         3Csw==
X-Forwarded-Encrypted: i=1; AL+hErGr3GLAoS6n3RuXGf/N9TcMHr2HuijvqwJbQRWghJd0a7BKHW0Fs/XmGVtmPUOBWJgfS+dxXoqph5uW@vger.kernel.org
X-Gm-Message-State: AB4q+uHH6Lro6H7oB4+AlsWfu4pLB3aMbi1PFgmPNXHm7fCLRb0iWlTU
	m8apaqV9vmxuYZjkvl+OBdimBy4O93s2guZ/BCy5dN0QQ6F7fO7rEwK5h/nrx8MV1lHW5c5wvFk
	FYdt5xTYc6OxqipGcwoQRB0vj+bRXx4o=
X-Gm-Gg: AZFdTZckUJXhaMXMu3tdMsjz1wAo+yIs1Wqs20+LyK30zURODcrEfOXUzYewbrN6nDm
	RgMBqUz3DsBgSSMrHLtEyNr3GR+5I7P2HGrUUaDbxdURq5in717JQbV6tbeFC30SxtAU7cxbYKq
	2zLSiuyEkpi6TlTkOmGGwOw6Cg9SiHYuRiL+or+LP1cTGtdUMFwP5/Lezqym/E1dj+wg/gLg5CX
	6I0Nris35sR5+js6sK6Q/uW2tJzjyyB1sTWFo/17Ql2/CUIU3gwedfkIqmGXrGj1N3An/uF4L9F
	lcSZeihwmK18iaYfeSZMKjC3T3BYHYSfNlQWtbc/0EcUljRuKkuwRAwaoyayRsjc2dL31VsY/Po
	XIE+8erkkT51biXP/NEN4mkqQYOkEjOJ/l5dFAIYJO1maZNcq7D2B8Io+5/ptTHqxgj+5iCACwA
	RtGOZ4aFpRUB39kSpmpq6LCNy9glUxMSzDNT1m
X-Received: by 2002:a5d:5e8d:0:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ec1f1aad83mr3596331f8f.43.1797511524973; Thu, 17 Dec 2026
 04:45:24 -0800 (PST)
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
 <87bj6l9tr1.fsf@bootlin.com>
In-Reply-To: <87bj6l9tr1.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 20:45:10 +0800
X-Gm-Features: Aa3M54oiNMgpAKNffXq1FEEhYMKKLrVVncOd4g5XUplAO6DJevkkXDZB3pmZFwE
Message-ID: <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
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

  Thanks for the reviews.

  On 3/3, I looked at waiting for the worker in the cleanup, but I don't
  see how to do it there.

  mac802154_scan_cleanup_locked() is reached from
  mac802154_abort_scan_locked(), and both callers of that, the
  nl802154 abort_scan op and mac802154_slave_close(), already hold the
  RTNL when they get there. So the cleanup cannot wait for the worker
  before the RTNL is taken. Waiting with the RTNL held, for example with
  cancel_delayed_work_sync(), would deadlock, because the worker takes
  the RTNL itself to set the channel and to start the device again. It
  already did that before this patch.

  The worker also calls mac802154_scan_cleanup_locked() itself when the
  scan ends, so a wait in there would have to skip that case.

  The patch does not hold the RTNL over the whole worker. It takes it
  before drv_stop() and drops it after drv_start(), so it only covers
  the stop, set_channel and start sequence, where the worker already
  took it twice before. Sending the beacon request and waiting for the
  next channel still run without it.

  Did I miss a way to do the wait there?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
16=E6=97=A5=E5=91=A8=E4=B8=89 22:37=E5=86=99=E9=81=93=EF=BC=9A
>
> On 14/12/2026 at 17:26:03 GMT, Suyuan Wang via B4 Relay <devnull+shyckles=
s.gmail.com@kernel.org> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > mac802154_scan_worker() stops the device without the RTNL, and then
> > takes the RTNL separately to set the channel and to start the device.
> > Aborting a scan runs mac802154_scan_cleanup_locked() under the RTNL.
> > That function does not wait for a running worker, and it also stops and
> > starts the device. The two can mix in several ways:
>
> Should we wait for all workers to be stopped there before acquiring the
> RTNL? I don't like much the idea of covering this whole worker using the
> rtnl. What I mean is in the cleanup:
> - wait all workers to finish
> - acquire rtnl
> - make sure all workers are done
>
> Thanks,
> Miqu=C3=A8l
