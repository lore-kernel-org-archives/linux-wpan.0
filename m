Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583969;
	b=DcfqfgG9hyri+gJEH8EiCudWRnEQ643v6w4MkppyirGj/C2UstvTCSPh2JmFSQo7Vrg7
	 NZ1b9IZXwU04tjXvMIeKxTqQEINHwsEzsGSIXcYjef6HpdXNnzhaSU3pEAMbYNc50mRD+
	 E+MHw3rBwN3vYvIheigKJM3jcYYumpnOjz9a10Em0TWmEtjC5KJrtrxpNV+aetfwbvVVY
	 2CJCgE16yOigg092RKNq34iVENLepfaESiv4wQx9qgV2sxwpw4LPIvRFwciTucKKI0i1d
	 HYNRvxU+3ZKc3M1Q66FE1nNR6vAN/X2Fg+cF1Bx2gj6UYCG6nVP/yi9l10KILNeSDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583969;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=1j59MKFcnwv9IXCDnXuqs1OytRBR7vpCGwSbbA/R1tI=;
	b=3nsqzZ+j0m8yuiIO4AFwt2AaRrU6OS0szPW2B/5LzGEe3TPwwSXtMFKID3/WVGqcU0Qs
	 jwRpbzkkOBwLLHVfYfbbDrNx8wUG2JMNJFML7zhhgUYXJZ67/vgl3SVQuycxrHXUGtE6Q
	 /q+XmEDtzDZeJbecsDkGHrB+emLURJQYEU7FS9Pm3EsL36ifeOr+gTfz7dZQyX4WL46yI
	 7/4kWlmJ3mGjgWJ/MhGfDi2igxUINmZUr3IhGi6JjlB0/AzWKZcB4DgKIx12TsAbY2xEA
	 hi5OAlVKd/5WoCWWknNjnP3IlXk5HsL4tSElzRokn38yda4UkVaOc6Q3xebC7mOQFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="j0o1/eL0";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB5B606A32D;
	Fri, 18 Dec 2026 08:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j0o1/eL0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DEF204E41A1B;
	Fri, 18 Dec 2026 08:52:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9A8796054E;
	Fri, 18 Dec 2026 08:52:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A229F103C0FA5;
	Fri, 18 Dec 2026 09:52:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583963; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=1j59MKFcnwv9IXCDnXuqs1OytRBR7vpCGwSbbA/R1tI=;
	b=j0o1/eL0NGa+YzBtbt9IMc0YorkRrLaiYZKePM86iXO13CmtIbTJSG8LCu8GeWcx+pVQPD
	gDsAHFA6ByomFfqQ4RdZaoD4idfw2MrxejH0ulBps3Qj39xAHdzilO+C7skCumESUe8RpB
	4rV3KzFXZBft5I5Cb1wjcs8Ti87Wyt9XU1nsDZ4gtOPvL4UL0+V9nKDkgK28sRUBCVPOOR
	nsddPzdTaAA4EVMyPL3BpOUvdrBMl/nhBQg/pIpLcqqMQGD1h+P3rKcJ+/9neJNcept2DV
	WNss/E3GjmnvQ5el+GyvV/W84R77hvNzdmlV5Q3qxru01I/QweMPR/xh/QwTrA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org,  linux-bluetooth@vger.kernel.org,
  linux-wpan@vger.kernel.org,  Alexander Aring <alex.aring@gmail.com>,
  "David S. Miller" <davem@davemloft.net>,  Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni
 <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon Horman
 <horms@kernel.org>,  Marcel Holtmann <marcel@holtmann.org>,  Luiz Augusto
 von Dentz <luiz.dentz@gmail.com>,  stable@vger.kernel.org,  Ren Wei
 <weir@nebusec.ai>,  xuyq21@lenovo.com
Subject: Re: [PATCH net v2 1/1] 6lowpan: validate the headers used by IPHC
 compression
In-Reply-To: <6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
	(Yuqi Xu's message of "Fri, 18 Dec 2026 12:37:25 +0800")
References: <cover.1797568681.git.xuyuqiabc@gmail.com>
	<6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 09:52:37 +0100
Message-ID: <87wlp7as2y.fsf@bootlin.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 12:37:25 +08, Yuqi Xu <xuyuqiabc@gmail.com> wrote:

> lowpan_header_compress() parses the IPv6 header without checking that it
> is present in the linear area.  The NHC compression path also reads and
> pulls the transport header without ensuring those bytes are linear.  A
> 40-byte IPv6 frame with nexthdr UDP therefore makes udp_compress() read
> past the end of the frame and encode those bytes into the IPHC header.
>
> Make the IPv6 header linear before parsing it, require the transport
> header to be linear before taking the NHC path (falling back to the
> inline nexthdr encoding otherwise), and set the transport header to the
> position directly after the IPv6 header before calling the compressor.
> For AF_PACKET SOCK_RAW frames, which can reach compression with a
> non-zero network offset, drop the link header first.
>
> Validate the IPv6 header in the Bluetooth transmit path before
> setup_header() reads it.  Propagate compression errors from the
> ieee802154 and Bluetooth callers, and subtract the dropped link header
> from the ieee802154 datagram size used for fragmentation.
>
> Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
> Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")
> Fixes: 55441070ca1c ("Bluetooth: 6lowpan: Fix memory corruption of
> ipv6 destination address")

Still there? The rest of the commit looks much better.

With this dropped (unless relevant, but I don't think so),

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
