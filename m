Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530610;
	b=2mPdqIikzls43JyV3lkd6yHPCwXJszO3Bh6J3hmFxfVi2PmCIes/26HKISt1q7wX0GTH
	 usCXOfVy9Uh4EwmKr+024IaXI6AoUeoXCFNyRey4jTzNFQZ3jJhWybNdOsKjoZ6nvNIz1
	 cBYkZQ339zV1GzQD7j/A/ZNbgF1IfKhmYDq0H2xAl3vz/4LtWL65TmgeHTz3jG8swsXA7
	 ndqSjqvz8o0GZAlz9RJJ+CPipCIJLpe4N9IgmcBZJi4U60Odwh7QPuKOQyVhBLx6zOat1
	 r0MZxXZCzJeuNTTVsByiSob7xBZPwZ/G+twliRobJPo04px+th5xamsqV3cwspXOJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530610;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=L1Uq3YAG9moPAemc8xzsNzdUNm5CKRO/UVu3P9IS3NXUN5F6JYG/hoH8S5w8V1ToUFVL
	 QZxT495Wv/tplMFQcefEKq9LKLtJ0czMWTVrbj1WeLDSxAm5+P2JWXVSk89v7dcAMxmk/
	 FdWxMIrQYFhalxtLT41YiirJSodkauEzCq3jZxKuEsumfxiUTdo7DAYoL++k7+sN7Yejy
	 rfdN/lkSSUBGz4X9KJAbOp2Tg01P73uSCRsPE7m5jxMe2udE+P+JGNqlf2QSp0X6GoT3g
	 lBN6hwFWMTXcbPGTavWr+V6cLHn0ntjq7ho2hW1GT5jLbz8YmpihRrH7CnmwY/QX9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAE8606A68E
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 18:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAE8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57e3f40cc16so593633b6e.3
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 10:03:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530609; x=1798135409;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=vBl1FqQTSAQMskbePboRuX00GP2sPeUQrtWtI+XP/L0eBPzEJSJRnJg34xssZPQ/o+
         yY7Cxa0TOvXR010OAgjrQ2JT4cjZLDY63FChz/XBo465WgNjapGn+xJDWCndKxH4OlfC
         CxNEfvJllH9odYZK8v61hBlXjuPUeel0chZVMduv4zoVQUgnlwSrlr4owjnFyRvevQP/
         hBbbvONSEm5BEQPNQ26t2MybeAwvJroDuE+MiS9JE1Gce/bj88Ua+zOMoCQlh7MG1sY6
         5wAie+u7hq2ASBM1nuRI0UMpEL1c4V2EjO7A9jcnC+puqxdmcdB6hZ42XcyO0gchhlcO
         xRIA==
X-Forwarded-Encrypted: i=1; AL+hErFyXVJq7cZQ5AwDdgPmOBsuZqChHofx2YWferyvgmRwna5KRGNcc8lFWdh0OAbGZXFfBwYdwQb7vA/z@vger.kernel.org
X-Gm-Message-State: AB4q+uFJD0dpxC7KsNF5PEM5/PNWbwm9PvWN7zubY9gc2rqiPpQdZM6P
	bKI60UPJ3nXyZI3p3aRaytZ0jDlAdBrBKtYalwE62JyihX9NBPJ8nmJACJ6InzxxT6xcSTK86nE
	EAMeN8Gwy/0fOG1j05hOSsScRHEv81mEhmw+KTM+gzZFClIGBRjimg2tfMB4=
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a0:b0:580:3771:bd3e with SMTP id
 5614622812f47-5826e98b69cmr2059004b6e.4.1797530609339; Thu, 17 Dec 2026
 10:03:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:29 -0800
In-Reply-To: <6b21a498.de89c5d3.17db57.000f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2423f1.85da8077.280ac3.000c.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in dgram_bind / dgram_sendmsg
From: syzbot <syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com>
To: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kaixuan.li@ntu.edu.sg, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, linux-wpan@vger.kernel.org, 
	miquel.raynal@bootlin.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	stefan@datenfreihafen.org, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com, willemb@google.com, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
