Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421690;
	b=3y+NNcHdxEnFm4K4zkOpWtCoyjnnIl6CNDcxJBYIaRhZxDhTVzznM40N+nj44INCucjC
	 ARqTOiny6sibq6h4bF52+3Nmj7MHtDFzSH79zBI+dUDfibYY1JHm4YnLuI2DtFTwmLMZt
	 Xo3XSkRv0rEpRQ/2smjSQIPLCApoSb3gh6NtVP+UFz+7BQnKSsQyEe7LExPqTZmdV/+oi
	 F/iAYULXY6vdWz6KnpT3y9CRjUPCgeP3Xk7YpRtbikIitJM5EUDezrneYqdk7Bnd0Xuz1
	 ALyZpL39Q/kQZqNUnYZuy+JQx32i5uWsd6oj64cghNwTZRe93BsiwrlV9CP28UHtF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421690;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5vGGV4+xkK5jm6jD8HK9ksH2719Db6bnemMwJa7MjTc=;
	b=fc7xyIaRCQLB7bxs7/nCV3+Y0nDVRzv/mHZm/txT3lzFWr3s/dFqlNJHITavxytIx9qU
	 IxgnjYk/zv7Jo9UbziZrHQO33a/n8LPciKJmdDFT5H6J9sibUfdx/ZL0dv8ORjn5PstCb
	 VQ4wuye6744ZFwN1MzIT85MuOE6XkVjOBmp1+f5ATsDP7M7T0CiYV1faSD5Z1ip+G7BcD
	 UhYFqtnaI4D0NwaRyIlsE8nNb5NkIOMQjrwgtIvQpKpqoarS/MVO2qh9FTgr9fGt8PUzS
	 aLn+zxLjC34gM/i9hEIpS9GU/Uqb9T3yGvNViLE+gfxlaZ+xDiaqyVXJYNzInIDj2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="Ec/djW17";
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C3F606A31F
	for <linux-wpan@vger.kernel.org>; Mon, 28 Dec 2026 01:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ec/djW17
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798421685; x=1798680885;
	bh=5vGGV4+xkK5jm6jD8HK9ksH2719Db6bnemMwJa7MjTc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ec/djW17+w/6W/QaTmb6Gjo+mc78G9Rkm+8oOIJiT7U8nhEltEPQcM3LejZpduNds
	 Ol/ETo0FMMhpPzBYoXAECkX4S8+gKG9pTnAfVQegxF8i2cGy9xJqaNIL+q939c9pUb
	 ZPQlROEo2QK1GMKgcxa/0gR0tckd7gG7z37f2u1czmsFQPkNocKJLgN25AqtTYuXCX
	 iOHcqEUfHQTKQ9JcRXzDVu4EFtTqYG1U+cleandhpFUsgaPRpwadDwt7TIvMyQvGkB
	 Z0YV8X+3PaJkCOsXAOMAVnkZUClLWWy/STBLwWT+hUgCVbj/3n5WClEstOKr7iTHkl
	 h5dTiVmubBzYg==
Date: Mon, 28 Dec 2026 01:34:44 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
Message-ID: <179842167863.2162195.6405559542574195315@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: b757ca6f5fd0d89b17d2e7351f1d80d5c7c006a3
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

MAC802154_HWSIM_CMD_MAX references the undeclared identifier
__MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
terminator.

The macro is currently unused, so this is a latent compile error for
any future user rather than a present build failure.  Use the correct
enum terminator; the command values and ABI are unchanged.

Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 drivers/net/ieee802154/mac802154_hwsim.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ieee802154/mac802154_hwsim.h b/drivers/net/ieee802=
154/mac802154_hwsim.h
index 6c6e30e387..4cd740e3f1 100644
--- a/drivers/net/ieee802154/mac802154_hwsim.h
+++ b/drivers/net/ieee802154/mac802154_hwsim.h
@@ -32,7 +32,7 @@ enum {
 =09__MAC802154_HWSIM_CMD_MAX,
 };
=20
-#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_MAX - 1)
+#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_CMD_MAX - 1)
=20
 /* mac802154 hwsim netlink attributes
  *
--=20
2.56.1


