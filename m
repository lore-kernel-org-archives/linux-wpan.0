Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564816;
	b=SFn0MdyFNrmrRHZXYbVgzaw6hr3FlnR10AW/TTJt2XdDHbg96Kmrin1hW2wyV/Ihxjht
	 Gq6cCMiKoZ1sKWEJi4y2Wn+f2h+oPZ2fe+nbeHzGMLU5jKsBJ5FXzFwJdpo/0pGzGHQtX
	 XdStX7qjQN9ezLrhKwbYRR4Si/TT5whEtbNh/4a6WaDqWZyE/xmncu9PWH7yP75FkxdxS
	 7x+An8KchrKuqOjmqmdHqde1oxL539FCnsGieq8+W2yD61azjkP7V8lQleP9l93U6k1BS
	 EblDtgV6XJqXFlTDSr/dl4JfsxohDiA/b+bWrGec+pXRpwUvLVsRTuc9Rn2H57VwICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
	b=i7Awk1v5o/6Gq4LC/iXktZ9JmKkUaIXwfPrBnU3gWDNCIsiDH7D0pxwkqvmr12JmLReA
	 RvYnYzSqdSK0DInFeqzm4YcC9pDLoPR/G6BA2eFG0NdPwVMn3Rx5oVcXbbjDVfAPJDhI5
	 YRvNCKUhJ83jrVOLESVSygU9T1XtnEBwEYFbSmbSWg+NivT17qZVqsaChUgmKlLuW+RnX
	 L9qRzxWXmb+8lvQgXMWLlWlcBPOCV+KlrAJyJ8FmJf5tymDr3fYdtj3Fk4ZCaCSfT7tI+
	 p2iXaeieac3dC0hKQ2pHT9jFRn3qxTuDg3z0Q4gs9CSKvxQbKWer9ecrVMLXXQSr3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB40606A31D
	for <linux-wpan@vger.kernel.org>; Fri, 18 Dec 2026 03:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so97473a91.0
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564816; x=1798169616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=M7Z2J0mjO/iYYYklj3AnI7gu7m8K9KH8IgUESKXAdIQ7cDosCk/jSEMu89ih2kjj2z
         pHCXlkqdQQExpZHoxCjtOGIpbM9ky34fXQXwuz09DaS9cQFeaE+S1i0EAnaRnFI9YWMK
         dU/wS8PWSpc8+rMCdGYZUFJcVtYyEvCaja0sd3VWNuukHz4jzQX2YYQdrChlbif35fEI
         qQoQDc7LKtN9AduYYvRMZq3JYzbqUUgM+RbH621YPxxUd0P/Vq0fNr4GlrNrbRnbyVhb
         lTYAk4eplDRR50X/m0PGspL9nkuQl7sKdKl2n0bsPiBBSg3eqGMQeCvES3MPlHjXAifd
         hnyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564816; x=1798169616;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=xa32Up9bv2QnQJ1AeLJ0AOncv277sAzE7LqCUSHV4i+18rUWiSU0XnljaQg2Ko0BTD
         KDA0Jvchrokt2rXHJy5sbduNh/hTOWnAqc4bzq6+AMEBLDu3QNqUV2PwHZkeWvyHYeVj
         7Z7+OIQAOm4hZPKxQUyQce5+5w6Oc0hlNJ/MGoDZPhiDCPE66Ft1+1Ri/h3pMSwZLYEe
         Fc4wS2c6rDvQkdF+Y7QbccvzNofVXIuMDb3ggVolw+IPMQUZM0DaAJEMsX0A2Drx/3/J
         F6Lt3o5WbGZrcsotyE+A3Y0ziLU998nS8mhlL4Jirh+NxKJWG5f75Sq76Env9hl3hD6O
         4c2A==
X-Forwarded-Encrypted: i=1; AL+hErEkpDFmZXqwOHZdbJhaf1/YeJNSmr+V0vLZ02bPIaacbeGz9zaqgtaMBOverKSRbsceQPBGYQnXYixG@vger.kernel.org
X-Gm-Message-State: AB4q+uEtMiGwV0G1P0yDzZmJd8hxp9Ht/ZQ4BIuMl9v9uSMzaLrMSE7e
	Ltls3Hd1+4YbY8739NWuN/BgoZilXS5IEBcj9fK+rDvKAujhZNF00Mfc5LRa+/pE3rw+Ow==
X-Gm-Gg: AZFdTZe7SHkzdHqIUJGYbuW97rXHgz9qCR4DrSOJ8Tai22O0D1bZlZqoPmKZh2LqT2L
	lP54ehiO8YzQve3TI8L0b6pxmXRR85aB5GeGTE9eFoq8YLcCTiqifbHaQgZwbuJRSXmzaoSDv+L
	Oq38G47AVCkmaI9q8A8xTA/7zkdYe4MnnPu6luj26OMQAB11lnfBu1/TUgeF700wVXtDfV0BghU
	Yze8CfSprFFc71rNFt21klO3MW2/4OqWZs7xBwcnPISAC9qLi1aaoBsDi4yMquZi4UMZWU82IAA
	hzmwx5ElQeORtQH56MrHj/OW5CCtZNqmkx0RlIktUk4lfZSZrSWWso8CoDRR74Degx8e0gmVxjp
	2TKtJK0QsNJz4CZ63w/BZYorwI30u/6rb57YCyAEv9bX4g72O59EQNF5rryzbyrPlVZk2yX4m9a
	AvuZRcgLlhKaXavE02R37f17kMaJ4uvFEQ7uaCyxEfk+5CWNKJzowSUsV7UDA0n2dulz1CWDWRt
	DbLkdcEiD1sWmNsjVxFaFXrvOMlx7zycGeVg/YoRLptY5yLwB0YlVG+hzW47kIMRnUTTRuQSxr/
	b7XA2wluCyWyFaY1xqlFT3fxeXy2cNncjfKd+nqKklnLKP+ri9Rr6zFDU9FwUSAQglwUgQfDgJI
	B7py2YaRmMbyRlLGB9JF5Ll/v
X-Received: by 2002:a17:90b:3b49:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b96fac3cd3mr2218621a91.6.1797564815798;
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
Received: from reply.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm19589732a91.15.2026.12.17.19.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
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
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 11:33:13 +0800
Message-ID: <20261218113313.266992-rreply-miquel-xuyuqiabc@gmail.com>
In-Reply-To: <87h5gbdg78.fsf@bootlin.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com> <87sdzvdi3t.fsf@bootlin.com> <87h5gbdg78.fsf@bootlin.com>
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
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

Hi Miquel,

Thanks for the review.

> That is too long. Write it yourself.

You're right, it is too long.  I will rewrite it concisely for v2.

> That cannot be a real list. Trim it down please.

You're right.  I will keep only the two commits that introduced the
unchecked accesses:

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")

I will also drop the Bluetooth IPv6 header validation hunk, because
bluetooth-next already has c779b53b14e4c ("Bluetooth: 6lowpan: Validate
IPv6 header length in setup_header()") with the same check.  v2 will keep
only the lowpan_header_compress() error propagation there.

> We need individuals identities because there are rights attached to the
> contributions.

The report came from an AI-assisted static analysis at Nebusec, not from
an individual, so I will drop Reported-by: Vega in v2 rather than put a
non-existent person there.  Nebusec is at https://nebusec.ai/ and the
finding is tracked at https://bugtracker.nebusec.ai/f/10805.  The AI
assistance is recorded by the Assisted-by tag, and my Signed-off-by
covers my contribution after verifying and testing the patch.

> This cannot happen, can it? ...

You're right, the negative case cannot occur on these TX paths.  v2 will
drop those negative checks.

> How has this worked since the beginning? ...

On the regular IPv6 TX path the offset is always 0, so the accounting
change is a no-op there.  It only differs for AF_PACKET SOCK_RAW:
packet_snd() resets the network header, then moves data back by
hard_header_len (40 bytes for a lowpan device) with skb_reserve();
because the frame is at least hard_header_len + sizeof(struct ipv6hdr),
the network header is not reset again.  Thus lowpan_xmit() reaches
lowpan_header_compress() with data 40 bytes before the network header.
The QEMU test as root (CAP_NET_ADMIN/CAP_NET_RAW) logs:

  DBGENTRY len=80 data_len=0 headlen=80 th=136 nh=96
  UDP header: can't compress
  header len 41 skb 73

So it is not reachable through the regular IPv6 TX path, but it is
reachable through AF_PACKET SOCK_RAW.

Thanks,
Yuqi
