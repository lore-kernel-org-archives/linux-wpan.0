Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064184;
	b=tGUuKsqFePbMHtG3/fL0AkVwAfEHNMEmdrqZ9OJPepbVlu0Knj+VCtz8Y4yN3JndKRjZ
	 Z/xC99ghukGkqPHCkXOSRynQcczRTL5vagdCqzzll9o1O+kxmlyNrNB0w14xCU3Ea8Gns
	 eU6EdUACBJGaTUUynNqdvDoezxZt2fZQgbWADPz+bZQjWgzhYXKrG+7V9XuFgMHtW3gc/
	 yHiP9TfXD1g4TKFae7wkyoXNwK2tEWHD+/fArC29/teArqqroqabKOODYDjP2Y43sQ52e
	 tvnXyt7vMrrkMfZol+ko7X2fFUzKEAc9B+4fEA+rugHLPq8irja5XeMBjEVo++mGYGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=BDDLzKR8QCAPAlDrxbsKAlQQ3dIsZGimeLoLaFiX1Ku36JQ0kvPi9o5xjKfrzIUVXfHx
	 4xmjmUQmMO5m5xI2Tk8onW3KIkJme7C/TKHcfGx3QNNTI5nly5GhrJY40JTDSfDexmuZq
	 eLnJuNpIdCC9rvvJkIkFaAXTDvojxE7Zja2ok6JZ90Q6a/zZ/HpQHxbuCgn8LD+1e80Bi
	 Qz62D6M1S0ggU5jEAKVvfhu4AaFHDR9t3fc/5Z+kOSpghqgIb91BbdxTtvtZxeOxemLDI
	 +pTc0m8J54EBPBjtOUpXJTrfHvoLs4U6dEPDiLIjbyUZvR9ZaN7n2AE5nxuC0thrKgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F1E606A325
	for <linux-wpan@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F1E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1884216d50.0
        for <linux-wpan@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=Ul/b7i57FeT83wRn/RRta3zg4OYTcM6V7RhYPtaFADX7auOGqtlnlSrdLOZzZ0hckH
         +eb3q8BLOHPoc2ysuq1v+EGzNhZicTZfGF/L7IXSDMbDDatlox2dsQpu8noqvmZDchXF
         rOesWDEEu5kPAjL3clVwrXmUPeLr5kTsDVAEeVM2N2t+eiHpjTleZSaywl3AaG+OTuas
         tMA6Sm8elMMptwzDPUxB1GKq4JfnzxZfRxqRKMVSYnYStOsAGKzxdoqztlPSJX/jeEFs
         zN/2SWa2bVA0ib90TkCOyNqL+9gbrHT2Gmi2sqhSpxGO7GT6a9cbAP5A5NCW2PIL3uaw
         BOlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=nirOEWop3EzxhfdResID5HHIC19i394apbZfq44IrK8=;
        b=O3HUYTAij17g4zAiBlInRQvP4NAGwp4e2LCzmmqLgFAaaxVWmRyBg98kxFnM5bGm2e
         2uYJNDrSf8TlNyiLj7Sa4Egniq7ln2zB61gGs+poqiMSk3Mt/WD4ehdWSqDCDwbVbusr
         kyO0GuIpcFfON5skQM70+7Bw5pU6/PnhcdU2e1r6DQG8KFTwve0p5U2dIIuKUkZAXCn8
         G/e07C66wJom63kWFgyRsX/mcSZW1koxxfGl6MfnqrjlBmmaLCMeXicmEzVCIJv3fDUD
         pEUVdzKbsifnyvQn4MkxFwjy0PM4KWxR2OclB3kl/EZMsnRfXtMtBG3k6w/PeAt84sjd
         xwvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=nWmXKpe++o5LPkc6Wq29cnPAT97sc6T3XG3Bo+uXbDeq1sOAQa6EBtKKQ8WS1rVaKn
         NdsBF+UEXPKSdoxee0ZPZjebgR7T00iOiR4s5FrcnGVQrxkhB6mQfZPaD/JHgthpJNuO
         q3+1z6S4cjaAv31PLkTaZTNT0pw0iG9o933pQLuVm0Z3tAHduqa2sfEHIIDpyW6E2nfQ
         wi0G1zdWNVFsFKKO0GQSRZQELg43JvmRA1SOBoW9rmYjam20m374lEu7/KeHKn3NC+CD
         niALYQwkhZhAK0UnC3bK4b2OYxS9LWhoPp00sfsbpN/CWaTl+q8S/yrYCVk12gauxXfs
         P9Gg==
X-Forwarded-Encrypted: i=1; AL+hErE30Ny2sGynWpx8cx9Wac6o9s80mU7nK2aPbl+153FwC6c3aeLrG+mKe73gQuh64cFFdRfW+frwFI70@vger.kernel.org
X-Gm-Message-State: AB4q+uGOgMvc2MpPBIwEtjQxX13/QCj4RXzD6AU2V7rMPgD1P52SsnJt
	FpCd+iHyfSFa2crIy/6kW1wsWxEbpftK+ArE1wJZE3ztwn/is14CEKkIaKY+/3Y81sZ/5hT5qm1
	VHC1/XkyiH5Q81BX9FKUT40SO/b8lgo1fVmS2HL93cg==
X-Gm-Gg: AZFdTZc+vdngTRPsfG5vGbbHg8dfETWNZxHr+rrFqopvRfk9ERjujtaUrtdmb3+Csta
	Rv23y39a+vsA5fgr52AXQ+wc0DYimd1Ic25r5M6JKKcvhqylRtnm9JYTmvWrluQ4gZyWqFLVU55
	UaYCyxe71SaNRHzJt3H3F0HbPHjXDKbTbzaJ/Lmg+SBDDViy2s3+6j0kOsRgM+V+P2x6WfD6m6e
	A4DJ4NQRVnaXMH3LVJEr91OAAuOdIOXKGL73YU8gighHVe5JF1fGr41SLMSVLFO/w95nf6HGTAY
	bmePK22jFgKn9hd5YSZQXxsLZDmtoHN9RFpkSHw+tDH64TYx/Ksn2IYD+GabxM0srNQSON2dTkk
	eQAIRuPUaHn23Dciw1/9KHiOKURlu8HOeekS5tb3klUFnJ5trp2ieFqUFxdBbF+5yvr261Tjz5E
	zgC3ytxSbSIC3h5hfvCetrkuhyVwuVa2aAHMBHjqseSMnAJbX0tsjsUGGnGozLrbA9YJctXhFXw
	eGC5riEFXy14MQLJCs7VysqCN9zo5OpucRH
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
