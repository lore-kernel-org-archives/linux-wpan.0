Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586392;
	b=CB/rhkrrc31BtNGjEvgEh3SMfapE1lR43yKR/SW1QTu/sUCHLLVUvYFxNnYkdQb9NtNE
	 MYM34NxpHXvYcSSbmO2W/ef1kFvkwnjT0iup1I66APp2810HQJzuFZMbnfYU8fk0Rhvgw
	 U1Jt2CYfygbasEL6zCvCMxeTF9Hd6pDq8wZOg06p+GT6KjoRraqqjS3z69/RAryEyvDJ7
	 eLdpCY0iGXsQOvj+L4y++0Iq7bHah0PiXBHSQfbEa7b+ZwfwQNHQr/robDtQqRPwrx0PW
	 abDxy4bNrInu39uTmR6Lp+pfJPzNgwH7OnoEQ6cC2RpB402lcFmj6cTKFpQfgdiQuIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
	b=2/qFPsoFw5vXTMhTmlFhFwtjLy7VjpQ2W33fpNcniZ14aQGhvSx3gr9eJdFUhNr1p8P0
	 g/P7ku+ndrPFm5r3W44VlMHUG6zS6FOTPMBV4DvB336xbgpEXn18BEUeBt1Sb903Idspg
	 PYcftUJs2clEJV87sVVc0I4mnY6fFAbH8eVzLZQmZeVlUJptD8rqPhMBbJBdZFVebZUJL
	 zDQW5eZxS7VD7G4ZtV0FYrdA5agzjvQtzpgDO4fFxOI/pvLMGKPLtcvV2aayb3TH2OLgl
	 Wk8E4d1ols2B3le7itzxYsIhWkIRGFccBy4j0HcflSjZ2BMwVbHIJpZswffigJFVPDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753B9606A31F
	for <linux-wpan@vger.kernel.org>; Tue, 29 Dec 2026 23:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2122919f8f.1
        for <linux-wpan@vger.kernel.org>; Tue, 29 Dec 2026 15:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798586391; cv=none;
        d=google.com; s=arc-20260327;
        b=noI8GFS2A34WUHPbQeoZ8lHzEBL6XxLnrPxgaw1RsVh8kl0A2Ce+UV2Ati5wk4y+kC
         brRMIwCR1sheJ7jQyp0qP1qpjoGjYHA+khOg9R3ygKUP2n0jryMq/bC7tRpYWH7Jdag0
         U+8qSAgtsBwZf1rA5iXpOpKmQ2Mb0NVZSa2XcHgR2ZGlvwgaFdI7RekqC1ZNlEr6MA+p
         CU16fVH/eDmkOGPjJXbUBECWT+9xcguAf3SuHL/sRiZoSnph6NAV+ibEra191skaHH5v
         cPliiLWyC/XzNch2Du3ZY2EYiF8FSC0GHGwcrP0+lxL3fhvXKs2mrB44UdYYs9Cz6OqO
         CDOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        fh=Z7NBzqUHu52GbGVgI1z5sEgIomdo7EEKrZDuFhvwuuQ=;
        b=ZIVUQk4zMCaGaTyUW0uCMiIi7lTiI8dOYpzAfx8DDVrb+6Nn7iJgugsAZApTNWa4VX
         Q5EU7CB/8Cus6egdMNyL/WzgaMXwl7IEWwtZlL6OlfnI5jV2iGySBkfpNcVgYu3WsLA8
         GgkrTzcJ0mI4oRn3fO0Xz8T8ml1mnKv1XA/IvT8GKajscgJL9AVM8ponD1lJF+fd8xbp
         tq+xtTRoGnc0+VwSDGrNwKydfXzPeAVxUEtbwqHGwwrt1SvEW6tAes6mXL3u3hy6Twf2
         9GFGndM/PfqCaYq38f2mEFVuQEO2mjI7JB5Lw1djLDSlXzUvjjLsFAdWknT39AgR5zJc
         Ra2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586391; x=1799191191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=WIZocJHQSywIpESptrymTp9jsK9Krnkg/UEpd0WaFdHnmlfGgjiRm0+wF8hphpYuWw
         +1mdlJia/TuRDV2x1aOa+h4iEOTug1FAI6Qr6bIcQsVM5mMS7ZkgmP/qPsTbnXQOLPKd
         e/JyR9Oe8tfvjUBJholNuOUmbUb3QrI38HgkKpSG1zRqxkBQIZRF8xseBxj0yRExyWTa
         ve2+2uO6oZ0gdyqw9LZm64ykJl8vwV1qW07mBoY/PTwtWfWHizQGFAr0NARsvWSDyq4m
         9/vgy5lt6bj4xxUasggFJ7MYhlyRJAkrb6kUOIKrzWh8NikNUkW/bTzMyzKHV7uCElKz
         rn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586391; x=1799191191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=IM+jELBbYAfRuR7VRcRMpxh6p/CPz4drg9DWjWzWt6AeVxdY/A7t+5uK6NdIfIWAhA
         MGjtSVH0OQLvCaonSzJnfx/VZis3xjTPM/BTJbkswuOy6KmuM9p8QohZTNSm+ZfXrvVc
         n2JeAa6kSCVuooIobm+8WDbJmR0A5KYHie8SBIQv1xVjUrhLemci4uKHbayYKqta1Z7f
         a9Amz4DN9UHhX9CzlYE71shtiwadiXVOobbELuH155HhsNqZXeGH0n88XF1zISz4DZIV
         vy3YB2YC6Sp2KPj1M1T5JnKGZLMTCLYscadgrkIKgvcHXE4U/bSDTxFy6xlT0dK8kxBP
         F2kQ==
X-Forwarded-Encrypted: i=1; AL+hErG7isbxw6zNOc0Qm2i2h63eWvoD47nSCQFf5uikb6UiT4+NVfqzPO+7n0mW+ww9fBrcSArK693gjoTh@vger.kernel.org
X-Gm-Message-State: AB4q+uEMZkti+J2Hr6QfT8dRlESOdWCul1uXKfgjThBScChK/zieQM2G
	OEVNXw4Ky1Sb8qap1A+Fv/pBLxJUJxxfw7a1HS6x9mTceSB3tdEexN/FUZlpNbkC483LZlPHRZa
	gNZoiOXro6Zn4+pW3MmzsnEaN8aAmgOA=
X-Gm-Gg: AZFdTZdCXfK2To+/W1VHzWgyYe8+uPxoi6QlGFYI3Z4p5zWWEb0Y0/DU4AmGm3RFm3/
	qzAgOrne0q05eQvhm6uhfKF9X7B456pK1KoH373l5SUuQj8vDu37oD4k6ORbiX1Q0HFfpOjJyYs
	ODARr/Vv+snw9aM2683/JCWVvJS571WHhY53NFg451DKahAnMPoA0HQsKcn0kGmIUtjEWh1g05L
	vQLMwYhfhQWfa+xEkyCLE0rWA6Khil8nvkT0nTlk4x5hBEPa9oVbIPhfLVZeX10BA+nY/lS4kcI
	oOul7UB6DS39IXm+2Dv3kGCPCcfepK98YmWqXNHXoEpRxQwdvdTawdkVamUskEPW+CQ1/M7w+cH
	LLo05Sfaj89l460WhFa7wzrTT2kzV9rwvMT0p8yQC6mjUzDIhO/hHT/RsCrQN8gfo+nlYGVTD1n
	wuiodCQ2o4G4BznHSVKGjuQ+aUJ3PsAMQ939Wa
X-Received: by 2002:a5d:5f56:0:b0:4f1:5523:1c3c with SMTP id
 ffacd0b85a97d-4f155231f33mr32161834f8f.53.1798586390754; Tue, 29 Dec 2026
 15:19:50 -0800 (PST)
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com> <20261228170358.1d82cfd2@kernel.org>
In-Reply-To: <20261228170358.1d82cfd2@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 30 Dec 2026 07:19:38 +0800
X-Gm-Features: Aa3M54rtN5979cFC_FpnloNgPIyq2O8KOWUIaBoiE4zwt5n3K-Ftb7WVGE4uzBg
Message-ID: <CA+X8Sdi4RCei3c1Ckn+9QTWkuM+0qZyvVP4Dg_YX1Sf=1A0KQw@mail.gmail.com>
Subject: Re: [PATCH wpan v3 0/2] mac802154: Keep starting and stopping the
 device balanced
To: Jakub Kicinski <kuba@kernel.org>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, miquel.raynal@bootlin.com, 
	alex.aring@gmail.com, davem@davemloft.net, linux-wpan@vger.kernel.org, 
	michael.hennerich@analog.com, linux-kernel@vger.kernel.org, pabeni@redhat.com, 
	horms@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jakub,

  Yes, the one on patch 1 is right: with only the check in drv_stop(), an
  abort during a scan can now start the device twice, which is worse than
  before. Please don't apply v3, including patch 1, which has Miquel's
  Reviewed-by.

  I'll send a v4 with a different approach: the scan worker takes the RTNL
  for drv_stop() as well, drops it for synchronize_net(), and checks the
  state again after taking it back. Patch 2 is dropped.

  Miquel, sorry for the time you spent on v3.

  Thanks,
  Suyuan

Jakub Kicinski <kuba@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8829=E6=97=
=A5=E5=91=A8=E4=BA=8C 09:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, 17 Dec 2026 18:34:22 +0000 Suyuan Wang via B4 Relay wrote:
> > Several drivers enable their interrupt in start() and disable it in
> > stop(). mac802154 does not always call the two in pairs, and then the
> > interrupt stays disabled or is enabled twice:
>
> At least some of the Sashiko findings look real
> --
> pw-bot: cr
