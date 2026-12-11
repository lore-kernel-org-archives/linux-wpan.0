Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985694;
	b=ZA/J8jiQPAdcpdkksSVofl+K2l5Bunh/Jfyfd9XSLiDZ87D/OQxDJiBsSgnp13zRTfdM
	 FDaVB6wbYIVBrY5yTmNBjnPMjDQpiGx1va+sBB/ghDTcxefmgsWSS2XbQLK227r+jQ8Ck
	 u2+TWPuMbw7O60mTkT0PcxvRaSwdGW5mMNNi0kYXRa1cTOID4QChZx6BtSOqKm/GmBBBN
	 IEzhtO7jcRotoXPXTEXeJ97NKTGlK2Up+sin0oZZP0WeRyEwADRIFO3mVwMZiXYcBv6U3
	 6OEN4tK/NEy8Rhr3SXsXvm8RZIY2dSg2OZ8u88Y5YaWymFVVz8m83ZR03Qzbuic+yVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985694;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=5XUzl+6nNdFtZjuYn5EFgRsAnpe/49FXvBc6FOdxI4M=;
	b=cUHeYFLNYcIz5UH2JQJatnYuYfDKjajlzvaQmAE0iCyZ+UQkx0WKJAKntWq476qQeYfQ
	 bw+oh6ZQ4aET87LXeQBk3mg6TFmtTnAy6EpGqtlReC0orr/AyiLx3Jd5ow/VsaxBhSk0R
	 fOedfcuZV1wT6+6nP4w09H0z+EKrLtWnN+bRWukmgfaSHYnHdmdcmAYxR42UqBR32ayoK
	 MfA6owBEwmSl6sdfV5nJjmsUGRQI4Z8nNkfAOMjSdjMlxCy6OvO7WioU1A3uB8f9Ix/Sh
	 JyStSbRgAjioC6xNf5xDr9/FlhroI6brD2Dk/kKbhd74q/X0PRJXu/5gfHvI2T9kY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QNjpvWrg;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B21606A31A
	for <linux-wpan@vger.kernel.org>; Fri, 11 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QNjpvWrg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A67F1C000A4;
	Fri, 11 Dec 2026 10:41:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B428A60223;
	Fri, 11 Dec 2026 10:41:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D7D8E11ED04E6;
	Fri, 11 Dec 2026 11:41:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985691; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5XUzl+6nNdFtZjuYn5EFgRsAnpe/49FXvBc6FOdxI4M=;
	b=QNjpvWrgBc4CZcZsDgwCGTiTWSNBLIdHueUKIsHhG8uQ+0D5WFlPwopN5GWvDcuvA52mUW
	99CJbPbyIgU6+G9JyYlnsjcF3NTxp7bNccH7DgSfokKYtSp7MRXGCgqZ6KXdhdLnBuGQce
	YJDaMeH+fQXC+tHdZh9veMJUd4unFe6ub+tRwogjh2FD2b3qdlOjUSfzw6WKdT0/XuYgPy
	8Jm3wLe01r5Gg9A743bjNuwT9qXbc5AnwVi17Woqn2VvTATkI0beLsnUCGzkSgTr+kNyTZ
	8etzwXzSFhqPoPwREeWSTayyjD4GuOUr5ttyKA0cUAIpbLHvGtR/DOLu7fNmhw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Stefan Schmidt <stefan@datenfreihafen.org>
Cc: Paolo Abeni <pabeni@redhat.com>,  linux-wpan@vger.kernel.org,
  alex.aring@gmail.com,  netdev@vger.kernel.org,  davem@davemloft.net,
  kuba@kernel.org
Subject: Re: pull-request: ieee802154 for net 2026-12-03
In-Reply-To: <3afa0f13-34d2-4fd2-9e0b-08916b1218de@datenfreihafen.org> (Stefan
	Schmidt's message of "Fri, 11 Dec 2026 10:04:59 +0100")
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
	<b565556a-cc59-4627-b9c7-c13a03d2450c@redhat.com>
	<3afa0f13-34d2-4fd2-9e0b-08916b1218de@datenfreihafen.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 11 Dec 2026 11:41:29 +0100
Message-ID: <87fqw4nlpi.fsf@bootlin.com>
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


>>> This will be my last pull request for ieee802154, I am stepping down as
>>> maintainer. Miquel and Alex will review/ack patches on the list directl=
y.
>>> It has been an interesting decade. So long, and thanks for all the fish.
>> I'm sorry for the latency.
>> Quickly skimming over the contents, most of the patches there address
>> issues broken from day-1 - with one notable exception.
>> We received explicit guidance from Linus to defer if possible this
>> kind
>> of fixes, especially when the impact is low.
>> I'm wondering if make sense to pull this series _after_ rc8, so that
>> it would
>> land into 7.5-rc1. WDYT?
>
> That is totally fine with me. Given the little exposure of this niche
> subsystem nothing here is critical for 7.4.

Agreed, of course.

Miqu=C3=A8l
