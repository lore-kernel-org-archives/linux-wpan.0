Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521359;
	b=RDtod1kh64pUznrD+NTm/cSvpKhliq0VtD6hWhrsk++9jj2Ji04UP7psvOXAHy06BA2V
	 rCZw1m2pJR8XgzrX1710P7OTQ2apKyjNIpTbvU8D1AJq3TeoockFSZmT28ZJ6p//NcfSW
	 HUF6xKD4foj+xaamsOVCJhSAtE06cH+Ekl9hbF6l8kh8XMZ024Zgm4c5/Wy8V2pLao5XQ
	 wclgC+CQnqVsHkBgGf/DSnPsxylACFUfO3jCZsfRDC1d4gSyqDqGAIk6DrZVdHqY9gBRW
	 XjFhG95TLx1kkMbOawRY1nQhUAYakkUehjOxM+oYfUR6/tBlhx9R7RufqqRoxbWqHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
	b=PDeyikZVMkaJmaSeiUuFpAe+4LbqPKFl6nEjWGkESev1gBgxzgw5GWsjMjnQ/I08Ic7B
	 0mV97A8yIGyJXwHmyELnoZekI4yu+9isMEDb2Ra4a3ub7QzaQewnGOUCjh5CcNtQX7Feq
	 8X1+q8ymI0lPTA8IFk6McJVfDeibeSHYFx6QyyOCvkJzg2xE0brXNPsoSEBacklslKU0F
	 LUpkLQArjb7Mj34cezP9MCouiCSOj4VKC3IzE520Su7dAprGUazdrgdPqOq91yqmLfnHl
	 GNP+yvNf6hyrBStwj1d4v5IPMBzbi3OXNSJb1/5Yy2VOS4XkYIh66S6M4u3fuZQ4uHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8488A606A323
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8488A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f052ae3c86so5125125ad.1
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521359; x=1798126159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=OTgt8veZGKLk3Thw3yEEkqs7e5G5m1iTrOSkJuy+nULejbfOVcwqNHIIS6YoE71o0c
         5eGw4lg5rnd6gfTHf5cg1rUlhAch2dVH3p0cOAyOSZCJ88Q/lXN3JM6tVqAHLxf2MRUs
         MxogNYfO4i9ThFe83BYFkUJUmDvbVlLHlPZNhvwRwvhgdOPFNCQ1O6MTE76tW1a24jNn
         3TuNvASsqhr/Y/lZQkDTyBWAXuxYszjjzVM4N/lEeI3XMZQ4ATsq2V+IdqR7G68i+5QL
         o9WMVQZ6g6VrjzvFiblgSPVlpi3OB9NgcupR/TbrZTw248VIpklWlQKAG0EvZDgIOwSJ
         ++Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521359; x=1798126159;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=O5SAAfGBB2C0DYBZK2XPyR/Jkz06BcWjrJgXyOxVTEkR/hd4aJmXQr/9D0YxwLUcay
         sXX0y5BjiAxlbZVzI38XEGuJqewdWEODYm3If35+IxRjdeOl61AMLnKp/BLjjNJ2cCi6
         JIEINU0Uv3Puw2YRoQDyCfpBOta+XBhvWaBRHK3AYguDiRYRVd6ZltPSOvGRXj6ltBJn
         SPs8ZTAF/s1T/VraktGbKq5XVs54W5yhqn0KDmkcwEFHKuPs7b7kU4Y8grFvnkk++Gwo
         Mqgoal4U85Bpd2hpd90kw8DmIeva+F9TC5cEL0Wti4M6+GiECpoquA+UlCxelKi01ikz
         NdIw==
X-Forwarded-Encrypted: i=1; AL+hErG/CsTmftVQKs/FgPPP7VORhrKSn9cauZAVfpT/mWYj9WWJY9xysf6x6si7m01W85Q+rItOTVtaj/jW@vger.kernel.org
X-Gm-Message-State: AB4q+uFUCZfsRgOXE/IqEZVXSfTkiD2S0GfezK5byMpuIve5qkQwFjSN
	Db5z8TYJzH0S4bn6UUkIeMI+aqrsqz3ilNV6cdQIO7EvRXwFlX+LiZEW
X-Gm-Gg: AZFdTZdjt8pdkLyCzbXxX3+NRx6k9+O2WSd7m+PlocUFtm/IWxl5TdagCBXAIdL+nTB
	udnbGriCaSXgH2oW0q0QzVWFH/zMpgtXoL5z18D5ZVYExvip4CG2hkAm42wPeBQbwjrmtYvbS5b
	F+nDokH4XtdPyVIZb7D4Z3NhB6CIf6IN1rbtg5+gPvc72K/ZWpMo2QmDNviZoTXHwrMJqCVydeK
	6BVe6qB1xANya5jU+S+6uABXH/Mftlt/2NtiqOIlccbmpbmtlulNGV/HbF0C9codzlwV3bRNj+a
	Oz6HXr3EtVxwEYjQWI9SLXQbcF7t+rtYN6TnRMDABeE3c7CiGtOuSLeMl8d27oqs8SRi0p7Tgcm
	C6w7FwB59udcL6sFuYxwalEMrmAK2/KQ3v3KWDSTqtTU8X6VOFAuecjTXKfDzApLVaQzwsU4hcS
	1+fTVatHs0yLQ1bGmcJ79/CuDk2aAprs2jRWbK+FsovGZZZqZ1hdQp/EMtusc9Y85MpQtAVrYmc
	ilg5Ueq3aKkn3tYKOKDurOORTDwhSTEJE+QrTgnE75SiJZlCgaoN8YKBcj7m+ky94mljry7Qjeu
	96ValhqpwrBAHvzaD+twqZ4J3Iy8GifbwnHoGrvjshlNUznF21nIY2GpE5gJqPFcAcaUjlALwmt
	Bj30z7LpurNe/vz6CVfAHPGUJE2N3TZo=
X-Received: by 2002:a17:903:1b30:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f548b6c364mr22726315ad.15.1797521358785;
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
Received: from reply.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a6e197sm76126875ad.37.2026.12.17.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sinfo@kernel.org,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Thu, 17 Dec 2026 23:29:08 +0800
Message-ID: <20261217232908.90905-rreply-sinfo-xuyuqiabc@gmail.com>
In-Reply-To: <179752080260.3303.17436201498636568042@kernel.org>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <179752080260.3303.17436201498636568042@kernel.org>
Subject: Re: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The issue was found during LLM-assisted static analysis of the 6LoWPAN
IPHC/NHC compression paths (no production crash or syzbot report).  It
was then checked with manual code inspection and confirmed with the
40-byte IPv6/UDP and 80-byte SOCK_RAW frames in the x86 QEMU
mac802154_hwsim setup described in the cover letter.  A Sashiko review
of a related 6lowpan patch also flagged the same unchecked header paths
as a pre-existing issue.

No repost is needed.

Thanks,
Yuqi Xu
