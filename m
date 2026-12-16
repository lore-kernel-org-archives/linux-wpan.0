Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436251;
	b=MJMuLUuJb9ZYC/MulLQ2jYiEqS0PUDuaasKahaOnPXh25EjmJ3jFG+opPifkS6cbafEf
	 WXJOMhcVxwZWi0jRcsLZxEbG4491h8/HStbTFjJT9XLIxI4Fr4QRL6hnm1xeV/zPD9PAr
	 An6qs1gCQlNDoc/hd3Dc1XCgpvdf6+4Vq+l+gDeHcvu9DQ7D+alqtQeBFR9p4r6WnYr0H
	 q6Tf19DdYApfxhfvZEd4EPkN2f4BBRDDkeVQjVdAdOKSrkoNo1uxBZW6kzrxsST0/wbOE
	 qv9JSPltfuOSbYkOinX98Pa/zes/rKkBcbjycZ13en9ua8ZZ5JMPIv5wKCkMDzkLqQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436251;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=e+Mf6TR9aKwn0E+8GY+HB1zMAQSHcDRyTro9v9r/uyQ=;
	b=jNgbYUrAVeLlEQ6dfQ+5uJ9U7AnQwWKPRJJ4q8aiG1gq54kyEV1K/UYy2xGHAXeRsB/t
	 KwkwDzxRfXhKY9QF+MgSeu9EHkFRkX5SOwWG7kp7rBLhfLTKvCy/ZFipStAHiRPoJg+DB
	 fbxU54yOHlI9LbSXrEyLqnGz8QFLpPAylQvpMl/5Qcp0FBMRtI5OeJiqYiuY71iwK+oJF
	 AX51XDovx2mT0ANHRlSYHnPAx/kv6XBhn8Ro4hHKiu3WEaO5R7fyTLJFqqFfS8yrn+06R
	 g8c/io88yoikv/Qe+G8nsCGGo49kZm6TlSuMF35TBd5vamb4G6Jmve6H/X+hP3sZfMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gs57ASfi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CD8606A337;
	Wed, 16 Dec 2026 15:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CD8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gs57ASfi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5D68CC07292;
	Wed, 16 Dec 2026 15:51:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2AF1260887;
	Wed, 16 Dec 2026 15:50:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 78A4C103C1F7F;
	Wed, 16 Dec 2026 16:50:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436244; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=e+Mf6TR9aKwn0E+8GY+HB1zMAQSHcDRyTro9v9r/uyQ=;
	b=gs57ASfi8zor7qiN2+rJUQ1JQ/tnOpX16mNNWLrm8+OPcaH7O4xUN4MaoOB38eG9Kj+8DY
	1H2oHL1HKo3iQ1/YyR+xLbNt0l9UWvHSyJuGTkZ19DBpE/Irhuj3jIhPPzCdSKt6HkChB7
	x8a1XMNDhDdORrIcQacspwOcXo0uBWf03SEEvlRpdgsaAyZdgtHnrURjGm/J+Tg1pbmvIb
	FlaNm3Yrv6CvPegN+VLA3Lo+1kj2eYCDnXjZ/JA/q+9y4enw0/krocZ7/LPausmcYKhdrO
	qsQ5ZVxTKhFr9N6l+uQgH6PCyTnn/6nG+Z94m44iHusOHKF8kAFKi9ZcothkCQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Alexander Aring <alex.aring@gmail.com>,  Stefan Schmidt
 <stefan@datenfreihafen.org>,  Kaixuan Li <kaixuan.li@ntu.edu.sg>,  "David
 S. Miller" <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,
  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>,
  Willem de Bruijn <willemb@google.com>,  Simon Horman <horms@kernel.org>,
  linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,
  linux-kernel@vger.kernel.org,
  syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
  syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net] ieee802154: read the socket state under the socket
 lock in dgram_sendmsg()
In-Reply-To: <20261216064849.1146964-1-zhangjiayi1014@gmail.com> (Jiayi
	Zhang's message of "Wed, 16 Dec 2026 06:48:49 +0000")
References: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:50:37 +0100
Message-ID: <87y09p6x82.fsf@bootlin.com>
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

On 16/12/2026 at 06:48:49 GMT, Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:

> dgram_bind(), dgram_connect(), dgram_disconnect() and
> dgram_setsockopt() change the state of a datagram socket under
> lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
> reports the race with dgram_bind():
>
>   BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg
>
>   read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
>    dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
>   ...
>   read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
>    dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
>   ...
>   value changed: 0x0007 -> 0x0006
>
> dgram_bind() clears bound, changes src_addr and then sets bound again.
> This affects a dgram_sendmsg() running at the same time in two ways:
>
>  - If it reads bound while bound is cleared, it sends the frame through
>    the first IEEE 802.15.4 device instead of the bound one.
>  - It reads bound and src_addr twice, once to look up the device and
>    once to build the frame header. A bind between the two reads sends
>    the frame on the old device with the new source address.
>
> READ_ONCE() is not enough here: bound and the flags are bitfields, and
> src_addr is a structure that has to match bound. Take the socket lock
> in dgram_sendmsg() while it copies the socket state into local
> variables, and release it before the device lookup and the skb
> allocation.
>
> Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
> Reported-by: syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=ea5147c96f50d27d3f96
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

That's a lot of churn, but I don't have a better altenative to propose.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
