Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764077;
	b=O7OUGdfxYQwxzV/WOK5q0+c4R37HRZ6qguYmzBPFvw/5uYJaS6MrSrN6sjsQwn2I2skU
	 c0oeasURO22wZSbdBcW3dRNMNcfKJMk83tkzODFFYmldwgMFE9HGmEtgFk1X1jQzIUi9O
	 HXq1aequDc4B76eqZ+SK3sEzrLiCcI3E/scg7VsVk+ETkrVIHQ294kalA7hNXvk1SSGRz
	 KALQZEPApyl6tvmR6r3H9wKY4lMCvSueMCbWAJWYtWGXMM/2sV2ecEG2OAtp62SYExKnF
	 VfDAxVaXGpx+WMmh8iiX9tZI2Qb2YpCFDt4EsmMtLB3OtRDZCSJxZXhK6H7ECVNRwTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764077;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IeIDGAx34WV2GlD+3jJ2KGiLA62czJjUtjUkZP9UXLI=;
	b=HuxrERCHyginviDTC0FoajQ6cvoSvxHuMRqxa41WenMy0x9BpxcGzFigBnmoBhR5d8EK
	 0TAkGTKhe9rFLWJemRwJyLX76f9djocpqMF4GchyySpu67pGq5Egyi9iE0efINzw+iiBP
	 0BiuQLFIOvfAjYTjoJx8i9j2NUn6ux9KhpfvnfyD+glVRNDl4oVsV+FIDjXrZmQT5Rtz+
	 tdALGFIjWj/8LhpEf529RpnNvN0Y3SA44jki/klkLRp/q6zx0PsR1ME66Js6FP+H04Q5+
	 CbrqnTka6mXkTsSM8u0IApj5kwN/ohGS4RHyEBkUPAO9j+Y+f9RS/XnGHw/w1TYfm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="qgj93U/b";
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498FD606A31F
	for <linux-wpan@vger.kernel.org>; Fri,  1 Jan 2027 00:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qgj93U/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798764073; x=1799023273;
	bh=IeIDGAx34WV2GlD+3jJ2KGiLA62czJjUtjUkZP9UXLI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qgj93U/bCVMTBEuLV345efq4RiLOszZrhpSQWsHG3i3Rdk4fuVWx/YduHuVcqbBwF
	 9m3x8Ryr8iGhhYMWRmjDY8IwPaTBjOgrNhSMDIn4AjNwkXyph+URv1HK+cuARgaRqw
	 WteQZhPIJpFOT0KVK1IOT4p+y5EKtIIoGMj1P1fmOVmfGLAnhh8MUtX1lIuCg/covJ
	 w12Pcl5RvpbJVXd87cokIyET9om4v1x2dkLi6OJJWy2RKa+Mb7Keyn3o27RM6geOGm
	 QgyRevhGCEgR0a/ZCVzFCx0GPkTnNNPgmEOGe8xQZRPwsyQOUKGT50jqUG1KLhrLrH
	 jKzj+sw04qOIw==
Date: Fri, 01 Jan 2027 00:41:09 +0000
To: Willem de Bruijn <willemb@google.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
Message-ID: <yZXT2YPa9Klz1sX2utIS2cQEttuDwZl4lz-RlEncBnc7zyYr2ADFMtFvvw4Ld-3LHYPRCXSutiahP_Q7CtVz3RVehbYmUID9EclrLItsRXU=@proton.me>
In-Reply-To: <willemb.a3d4fd8a1ec4@google.com>
References: <179842167863.2162195.6405559542574195315@proton.me> <willemb.a3d4fd8a1ec4@google.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: e477f63940ca620b618d96e8d2c67cb1a7d0e07c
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

On Friday, January 1st, 2027 at 09:15, Willem de Bruijn <willemb@google.com=
> wrote:

> Lee Keon-Hyeong wrote:
> > MAC802154_HWSIM_CMD_MAX references the undeclared identifier
> > __MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
> > terminator.
> >
> > The macro is currently unused, so this is a latent compile error for
>=20
> If the macro is unused, better to remove that dead code, for net-next.
>=20
> pw-bot: cr
>=20

Agreed. However, I'd like to extend hwsim to support TX failures
and delayed TX completion in the future.

I'll leave this for now and revisit it as part of that work.

Thanks,
Lee
