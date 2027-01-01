Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762516;
	b=vRnttIYQfZIbRPdOvXVUesge17gM5G9+37dVmkkZv+AqOspFMkCx8fhsmSeJM9ILF2tR
	 Wsyyrh/ii//tXM7lGJJXRZxWv6FKt1OK3rq1OzfJagwWl+5QRqXLuHrrlqSm3ZUGFtDie
	 XPqMp9ZnzF7aS39vxzjhJQqEzaXLS3jD/Wv10ncT0FStotgiVYqA9QuYlvXgVKi+qWDis
	 KfevH/Pfmi26Yb3GlBcez1pPcETEcMgPdL/B2D9Gs0wimaIV9voPMtoLXuOYeC/kX4NNN
	 x2UeGwjkJAzfb89zysw+Hwo2eK00AcY8gN27RM8XzUtInPselR+hNotSaOqWd2LIj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
	b=vb5yZVxyucqGgruVJjnupUr8Jl1+rP3AifpJHSUBlSqXbN4l7OhdkagRvlZFQDB+JdZ2
	 Ks3bpcMskpGsxAPoFcrUWth3p17J/2rwwfvTYOxqXom2QLZA7FLY9iM9uLCAD2IxM6jWd
	 WXQxbu0w7Iqe5rCsXbAPe91yQ9rbqyztNsNekoqFboexECeUtn9R+sIOT5UL81znLHIEt
	 3ItGnBvkjPCMJF97zNh3p//GdvZlsjtMQGdrC5Zmc6LjFc2JRtRzoFMPU042aUXvRYNsr
	 J0IT0KEGAx5o45suzYLI5N4ed+LenOkG0OvBvCmf9HGEhfzFrP20coCUIrRT/eMSORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjB3qPhl;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B4B606A31F
	for <linux-wpan@vger.kernel.org>; Fri,  1 Jan 2027 00:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjB3qPhl
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso1665897285a.1
        for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 16:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798762515; x=1799367315; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
        b=mjB3qPhl1DrglBapSc/kdkoGnx2k5hLXk/DAODq+XvuVRteXkK0RwH02kdFFVEECyp
         MzOY7IyGtmkDpO1Tj57nEyWHvI7W4dc0e+evVne424+poXm0vTuL3oNktHXTkwdER2QO
         9zmrZiLYhG/U3c3UzV5CjrgRFOfY794/u1yogwYGXgQqKUa8zxV4I5AsrrZdeIgASNF/
         d9hWqCiHz1l6Vd4/WANzTqJXSMaEIpktvzhSy//R9RnADiKgv0oKNl4TRa2ko9rAGXlw
         SdH/rNV4hyxPezMalk2U3s4Dqca9CpccPNMwSi1fNkKcs4bP8ru/TNrNEphjWMyZUSn+
         Lm2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762515; x=1799367315;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLld3HQIX7euNQ7dMrL+pvpObh/eU79RY027EETdf4k=;
        b=1smqH8B9o6dYCvzGOl6A2CZFcc0pgZ4yZoWWREcBxskBksS0m87w+RtfftwiLUtjd2
         147s1RF0x407YIEDBJAbS0AqIsmmkNhtXaE8iHAAIQFKVO+SJMsnWa8Aqmk84FCIhoGw
         L98C0UQVP2YKB1R1QfRebF5+gI6ihgCL63enqohxV+HnSKlXe2Evn6M1KaN8wtOLgiio
         wx/L+98UFxtIiHW6W+KoJP3Af4SZEC6oDHGbgVMq+WqTVVeIjV6a7m+IbjBtZTHXx+Fm
         HU9OB8dxkMgOiOjyXnQnXybkC872a5cNoNgdoQiVG6UeVh2o4jVxcqFGJPQtOwWafpf2
         oGyg==
X-Gm-Message-State: AB4q+uH4jMKGhmAA67CFTtKlj5F1qTxxEFq23SdBEy8lbiDte4U1DR/q
	qxqO4wcK+2OXGcZa6PCPJgPCnia/aCxPVzDKS7Q0JN1503jWFQBjtLoiCE9U7+mzU34xiHF1XpU
	s3DOHmKJhuQ==
X-Received: from qkak11-n1.prod.google.com ([2002:a05:620a:a0cb:10b0:94a:efd:c4d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:46a3:b0:96f:60c1:b10e
 with SMTP id af79cd13be357-96f60c1b1fbmr374406885a.23.1798762514737; Thu, 31
 Dec 2026 16:15:14 -0800 (PST)
Date: Thu, 31 Dec 2026 19:15:14 -0500
In-Reply-To: <179842167863.2162195.6405559542574195315@proton.me>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179842167863.2162195.6405559542574195315@proton.me>
Message-ID: <willemb.a3d4fd8a1ec4@google.com>
Subject: Re: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
From: Willem de Bruijn <willemb@google.com>
To: Lee Keon-Hyeong <leegun25@proton.me>, Alexander Aring <alex.aring@gmail.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Lee Keon-Hyeong wrote:
> MAC802154_HWSIM_CMD_MAX references the undeclared identifier
> __MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
> terminator.
> 
> The macro is currently unused, so this is a latent compile error for

If the macro is unused, better to remove that dead code, for net-next.

pw-bot: cr

> any future user rather than a present build failure.  Use the correct
> enum terminator; the command values and ABI are unchanged.
> 
> Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
>  drivers/net/ieee802154/mac802154_hwsim.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ieee802154/mac802154_hwsim.h b/drivers/net/ieee802154/mac802154_hwsim.h
> index 6c6e30e387..4cd740e3f1 100644
> --- a/drivers/net/ieee802154/mac802154_hwsim.h
> +++ b/drivers/net/ieee802154/mac802154_hwsim.h
> @@ -32,7 +32,7 @@ enum {
>  	__MAC802154_HWSIM_CMD_MAX,
>  };
>  
> -#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_MAX - 1)
> +#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_CMD_MAX - 1)
>  
>  /* mac802154 hwsim netlink attributes
>   *
> -- 
> 2.56.1
> 
> 


