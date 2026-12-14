Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244519;
	b=2R9A4gD9ptwrw3WCICmZubLwmc1uTtlkXkos5RJ3b4RA1HKTIoiewwSWBUWBciefeg8Z
	 cNBp8HzhDziPoKo+hBCu706DQ1IQpXBzhl7Z+f3Q8CzGD4UAusdLKhtdhqYpT7tIfB/Qo
	 JeQmG0P/zBzEEj9OuAW8VZRXTzorJx2kFy+xDboagR7FA6MRE94XIrWAVrMe5oUeI9pWb
	 oJ+Sj0zslmSvfDLQT2pMNgtJHcaKvP6DShctiRzIPSecY1pY9RYHudE7n4pSlDw1Tr0iB
	 OEzsFeKKWy/etAswxnrddiBmjFsLD/0ShhYEB5ve2Ak5ptSDdbrsuX1mPaNlJAILq1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
	b=LkBzHqRf8i2ln5DZFR2TAH62TjS4FvG1Tund4l9w/vMK0a7NIBAq0t5/VQeePGfanhlD
	 Wzxtvrv03TfqYStZSyw1HhqqMaR/TV+oxwcIN+1mGkWTU25Utk/LhLfNZnlnHLKNgR+5R
	 ZZ4WYrL5A9aPSnPKEDvwQ0q7kFVuYwl5z3fscLAzCPI/YBt5M3O3YF8DjTFZhc1qFghg9
	 Tger2EXmErbORqjlVhIJERqdqKMEFn1+yYAj2x3bZMmzuV3JRedKvuRIYndrn6YNUrwvB
	 PG5AxSQD0oZmFarVihWOuRtLX5UyaG6dNMWMv2VMIwVXBKIand/7VOYTROP2aVonGHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17E1606A32E
	for <linux-wpan@vger.kernel.org>; Mon, 14 Dec 2026 10:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db23d8892so2548928d50.2
        for <linux-wpan@vger.kernel.org>; Mon, 14 Dec 2026 02:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244518; cv=none;
        d=google.com; s=arc-20260327;
        b=V/iLGwiRF1oeDtwwYpcJnluG1FOPuF4tj00a1aCAgxMroeASf6+/WYMqkw0cUFE1TX
         BMPqqJjh4I8jN/VYjMmxA3R7tnogpBc7MN8/SBOYxdGd4FuLnaMuGfcsDZc+Rac/cVbD
         9dJU6Ktk5gBSgDpb7DtqKmgHau1S2Rmg1vgr3V/iO6pbI30fWBqjRoXsPtnxTGHd5yza
         ZywUlz9Lax/PHq16aremT301VpIXKnZksGMVA/xLVpZrNlGufmfEDMgLjxppZG0CYNwf
         ykU9/nuGfgj9aSA1eF9/XpdQmaSPDqfbxtlk7Ea/whXskwhskJG2R9q/sI/JzTC0Itrj
         PK1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        fh=TVsx3a0JG/0Y+MKZsBwYO6cuOA2Y86TnWpko/BkocbU=;
        b=iE0kcTjLQ34TkKxJ2dYn/xir4kta6EaGKTxH6S0usvBRKgCd8xygQnDcPs1S3BXc+S
         pRgHBF1IIKyUeG89L8SMxnzaS59ZjwANW33JjhCRukX6KzgTF+rToWjB0dehr9feQrYa
         O5FjGR9J4ljIcimIWLevMRBaXIwcZqwhLo5FM2QlTOesXy18PXb3ztrMbBSZkEPQPqR8
         vZOTc6FhwUxrru9Sc7civVWnuIH7vFpyd/hld/CcIGgqELABP4K1UFwBEAsvb3Wrq3xf
         yuleT7l94bkSyIb9ZfHteY1zF+GCWHnu1lK7EIBpnvvu/iqfXebvfGLRVNyPmELc3xd+
         rY4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244518; x=1797849318; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=SA2wx9zU34fjFABmD4rH8p8nH0xShxuktoIK7HKWvEc4EXGr+g6HyMEuyfULclEhcF
         XHv8fLHA0BC8ED68i24JIBRMvxS9LGKo8czu5z1lJbbA8qUk39DNd3mGeH4b6rarC8CE
         OE9RPMzh9s9kNNNxWHzqrY7F1BkbGCmXhALGTWYTuxEcp9/uYFRF3zIkCgc5v7m0gsxY
         K86n28ofm4QiPFYkOmPjbWKm8l1hzWGuYoUecTlxCLble4ft+7ATAFvb3owT0iYCvHyM
         t0qQfZpnAinigRUQS05JD9gPpuLALJu2/8G1NdtSXx4EytmDPmzxEmU/2x+NrpfSqqKZ
         sAZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244518; x=1797849318;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=yMmnpI16Tac8jlnGhzIlOO65P8IhAl7qw+4RkYm0jv7MRAiewj7wcHzN6axniuqFLc
         XKvATnIUDoHw5YoT1C4rFY6n8RBsgZ33fu5Mr72zNNp0LRZyNWXCohaOxX3Z87rHvZ5z
         3FFfiFBcYFCFPCOPgoQ90srQrx9cCDFbl2AWfrwwpwL5C+hFooVQ/i42Na2kbO6eDNFq
         tpjbhfaf7c0dRtEcaPVjL6DHda896Oy/Z8kvTDmEoUIuu78RzFPy29JA2neDEJBgEsxw
         lS7udlTDadKpSAgpK5sa4h/JQL0Fa/Bvc/WbpkmuXQTq9rjNZN3wLvJNKezQgMNauFjV
         KI3w==
X-Forwarded-Encrypted: i=1; AL+hErFfS7Hw2SaqzAiYrMsNTKskN81hV42md5CUcEKlYCqK9mP6o83vlQrN+hGROmF9M/FlhG4MTRFzNHIc@vger.kernel.org
X-Gm-Message-State: AB4q+uGiOn3NAeoZ48/H7Xwb6SlhjilHE2FBtmvZadpZ075kB9k1N3Fi
	8NRCyAo9msNH6XmECKUyySzqoeK+DgH2Gh0UZRM4vNYP7B5wKKfs2K3mLwdKk/7pNUidk8HaR5L
	Zh750cj12Ap1OFUCtLvDotGMyBk14JLQ=
X-Gm-Gg: AZFdTZdWeWxrO0ugSkJ+MIn/iWESBiGnku3SguxAbvLdBBgPvt9x5UKe2kEymohBrUE
	u1JngVQZOCyvViy74JAqByR9r/siLzpPMwtVv1bE2j9xA92CpC5iDaVjmyHReisDji6VmUqWEPP
	sp2UfXL1gExSsRUwcT2pByntJADnxVWXUoqn04NrtPKxMGeLC5uYtyw7xk2xy5fqVfA3rp6vGN0
	3rPz84ct7vJvQh4418cHMEqfWIYkaX+gPz6uSa6gmC/v1/F27a5ne3t/szOHyaY5uJ9FOZGByuW
	bcnoMoJEtCmgqzf1UeHQq9701z/mnTrjA8TbTUsATsMy+2xgv4SQI52fZxvjpZ+22Ay9WTvFq5y
	qOvDClWKAqCTkCQbX+uMhUFfxxPiivuUK8P7VvKnHSCfyC0dkg7gVgsPOSAdHsbp1xvaF7qacVf
	esPH1Rwe/LJGsqvc9R9W2742Cu/gLJeV6fZgLwxGZkBXeAejj7rm1F0dRef66+tvt4I6di4Th8L
	qxQ3I/33VWk20QBVF60dShernt7NGeMrOAjaagr
X-Received: by 2002:a05:690e:b86:b0:680:46e4:252 with SMTP id
 956f58d0204a3-6806448730amr3245569d50.31.1797244517686; Mon, 14 Dec 2026
 02:35:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 05:35:17 -0500
In-Reply-To: <179724010937.3294.15993087010437518104@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179724010937.3294.15993087010437518104@kernel.org>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 14 Dec 2026 05:35:17 -0500
X-Gm-Features: Aa3M54rxwG-G0i6BOg2K17uRAf14dRocS9yqYZ7Ph-k8trPbNkBzDxLhQMwt0HE
Message-ID: <CALa7h7F0z9KJ5rCV3LN2Jzkwr-e9-YcQHDJ44L642c-FXN4paQ@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Alexander Aring <alex.aring@gmail.com>, Stefan Schmidt <stefan@datenfreihafen.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This issue was discovered by a static analysis scan for delayed-work /
reference-transfer lifecycle inconsistencies across net/mac802154,
followed by manual code inspection comparing commit f89a03c1e1db
("mac802154: Cancel scan work synchronously during hardware teardown")
against local->beacon_work.

It was then reproduced and verified on an unmodified kernel in QEMU KVM
(KASAN + PROVE_LOCKING + DEBUG_OBJECTS_TIMERS) using mac802154_hwsim
and nl802154 by deleting a radio with active periodic beacons
(reproducing ODEBUG: free active on mac802154_beacon_worker in 5/10
rounds before the fix, and 0/30 rounds plus start/stop/restart
functional tests passing after the fix).

Thanks,
Bin Luo
