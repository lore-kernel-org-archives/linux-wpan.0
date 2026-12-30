Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637576;
	b=QgXQ+0XsAsB08Gh125Z1kw9Nb9PSzVHb73YPchjfjMJ98lxp3riEStvJ7CMq2QQAznTy
	 6fbLnjzii2v9emV54sxqCEtfQLm/hzL1jJueBL/S6TFnaXUqieBah+c/efEMMCMRVBIlw
	 4C4N2X2QZVVYUToxc0z8MhgOLpz07pcg19KjtUMlEsulYypfClw/qTLaxtgYjBsvpOTlf
	 Rg76kxZZ5ad4jZ8XNsVXZiM8wiqQTcmh21RGvdYZKbCrOnBuM3dcQRYFG4ceQDksbPciq
	 Syi3IuWbmnHSgaO7A4HSFtFZR660nr0monK/MzeT4lL4sabPEvQSI9vaLZvtR6OVZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R7bjZq3DPMknhrmuinTHt6s4Ge2rObYjW6b71YyRlVQ=;
	b=uTVJKUOiBXttlE36U+LKmbNqGRvKfjXZvHu3PrRhaTgpZE7p8V0J8pAst9gZLcH3fhhv
	 MFP4ZGR1sIcOzzqAQLkpV8z+qG3YfvBc55UPDmPQHfORzJPthbOva2OedC4HAHN8pwgZ7
	 uMIQn+GnlfQbRGbRF9gZ3+Eoef5U91Eau7DE3oT3EkWalkHBIG1vLj7aCUWIEf/OM4Yo2
	 urP+LLh4EboLBIQhYqdBlni1rbhZt/TmFveOTQBG713dHXdU3KnubInh55eUucU4mnyYp
	 ZryMPSvvwwavOy7WbEr5PSlF7AQTbfI7LdMSY30CodjDeUx6x3mOk21w4Zx2xXJCvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0BmVhyt;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B153F606A335
	for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 13:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B153F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N0BmVhyt
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso1432394185a.1
        for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 05:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798637574; x=1799242374; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7bjZq3DPMknhrmuinTHt6s4Ge2rObYjW6b71YyRlVQ=;
        b=N0BmVhytdKw4EgEbBWznZPPEQG7F1VLo4+kH/MkWCso6w4hlLw1rDgLnIWu41mkrL6
         /QkTtH1dhlKrycsrkTPFSsvQkFdhTEsk5WFzg6xv8QCZz8gm6jAXVaba7yf9FNd56bx5
         wKqWGEQ2eLewXZT1drNIpzsn0JeA6ZLAAEJuD5PIJDWAOd/Y9moBeSODD6pzJAr47uQl
         y2t/IU7FAiBqaI18M28Fn8uR3eHbS0n6YMBwSziiP0tVNH7mX9UcttyO0pU61LfKoE4n
         3rJ1mQatLfffRQ6G9Mp1J3p7RyqtHVbo2VqROAyIluyaC1XotZJF0csKwW5XRsopDng7
         votw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637574; x=1799242374;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7bjZq3DPMknhrmuinTHt6s4Ge2rObYjW6b71YyRlVQ=;
        b=IWF6PPaE9vhoPrtzYecdUtf9O+qCs9qFUPeu9PEu/J5Vav9CO6TfJJX97hafki8an8
         K34u7A/qbD6FC61JPjr+8Sw2WE97YvR3LqEFz+Tq3aakTOnKByCa3MpiZupUsevDKWcn
         UdaYqSpVjy+6f1ahG0cC5dUpjfTMeg/u5jz3DKpj9QhYVrLv6JMEIkbuvrsdbgHpa+XN
         v0QQ0SEQP9Gfbh5ejOeuHY8yQlUIr4qFvdZVJ5D5Bs3bqllY8ItLNkHxq+nEwTinCQol
         5qZuxOoXQ+sbkZo38HXtd5c0wEqgPv7vgbrApyZjvxm7vNMAztGAWR1CG2kz6DT63upj
         MDzA==
X-Forwarded-Encrypted: i=1; AL+hErFBEKSwIHBe9dCRYJUUq8ZiuKOZLGCh9KKx8e3M+VUTq1WdqeFrcg3yvW3zQ8rr/vshNs8sHaExDR6g@vger.kernel.org
X-Gm-Message-State: AB4q+uF8jSvNPHH7QMVvHDk57T/rRjq05G2xGQscKbUpENFxL3K3thLB
	bJfRo+Fxni95Q4AEnu3wMWdZzzwmabJqOErtZfYGjpqHxYUQ1Mmlz0xaqUBd/aPnJv84gpINgmc
	vJey5mFNSOQ==
X-Received: from qknri6.prod.google.com ([2002:a05:620a:8f86:b0:952:5043:a7be])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:f06:b0:952:eb7c:8b38
 with SMTP id af79cd13be357-9562c4dab48mr4378381685a.32.1798637574255; Wed, 30
 Dec 2026 05:32:54 -0800 (PST)
Date: Wed, 30 Dec 2026 08:32:53 -0500
In-Reply-To: <Kjd4UY_IMpUxRVZUbsSWqatQrwwsq-AE2sduSekp83hnxeVUkuGRLAEc_mQ4CGmWLdXmnScMePr4R8ibYh1ehv8OLOQxYJ8N4AHjg3teDVA=@proton.me>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230034743.1481558-1-willemb@google.com> <Kjd4UY_IMpUxRVZUbsSWqatQrwwsq-AE2sduSekp83hnxeVUkuGRLAEc_mQ4CGmWLdXmnScMePr4R8ibYh1ehv8OLOQxYJ8N4AHjg3teDVA=@proton.me>
Message-ID: <willemb.259bab833f239@google.com>
Subject: Re: [PATCH net] ieee802154: 6lowpan: avoid read beyond tail on
 PF_PACKET sends
From: Willem de Bruijn <willemb@google.com>
To: Lee Keon-Hyeong <leegun25@proton.me>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Alexander Aring <alex.aring@gmail.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Lee Keon-Hyeong wrote:
> On Wednesday, December 30th, 2026 at 12:47, Willem de Bruijn <willemb@google.com> wrote:
> 
> > Validate the IPv6 network header length in lowpan_xmit() with
> > pskb_may_pull(), instead of repurposing hard_header_len.
> > 
> > This matches the behavior of net/bluetooth/6lowpan.c and other L3 devices
> > with hard_header_len == 0, such as ip6_tunnel, sit, and gtp.
> > 
> > Commit 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom") moved
> > 802.15.4 MAC headroom into needed_headroom. And repurposed hard_header_len
> > as sizeof(struct ipv6hdr) to make AF_PACKET SOCK_RAW reject frames shorter
> > than an IPv6 header.
> > 
> > The non-standard hard_header_len makes AF_PACKET set skb->network_header
> > 40 bytes beyond the IPv6 header. Which makes lowpan_header_compress() read
> > ipv6_hdr(skb) past skb->tail on 40-to-79-byte frames (and wrong payload
> > bytes on larger frames).
> > 
> > Discovered by Sashiko review; tested over mac802154_hwsim with AF_PACKET.
> > 
> > Fixes: 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom")
> > Signed-off-by: Willem de Bruijn <willemb@google.com>
> > 
> > ---
> > 
> > This issue was discovered in the process of removing dev_validate_header()
> > and min_header_len in [1].
> > 
> > [1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google.com/
> > ---
> >  net/ieee802154/6lowpan/core.c | 3 +--
> >  net/ieee802154/6lowpan/tx.c   | 3 ++-
> >  2 files changed, 3 insertions(+), 3 deletions(-)
> > 
> > diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.c
> > index 6a8d6852cb93..0c84614e9bb1 100644
> > --- a/net/ieee802154/6lowpan/core.c
> > +++ b/net/ieee802154/6lowpan/core.c
> > @@ -109,8 +109,7 @@ static const struct net_device_ops lowpan_netdev_ops = {
> >  static void lowpan_setup(struct net_device *ldev)
> >  {
> >  	memset(ldev->broadcast, 0xff, IEEE802154_ADDR_LEN);
> > -	/* We need an ipv6hdr as minimum len when calling xmit */
> > -	ldev->hard_header_len	= sizeof(struct ipv6hdr);
> > +	ldev->hard_header_len	= 0;
> >  	ldev->flags		= IFF_BROADCAST | IFF_MULTICAST;
> >  	ldev->priv_flags	|= IFF_NO_QUEUE;
> > 
> > diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
> > index d346e906e41e..5cf71c1e21ca 100644
> > --- a/net/ieee802154/6lowpan/tx.c
> > +++ b/net/ieee802154/6lowpan/tx.c
> > @@ -255,7 +255,8 @@ netdev_tx_t lowpan_xmit(struct sk_buff *skb, struct net_device *ldev)
> > 
> >  	pr_debug("package xmit\n");
> > 
> > -	if (skb->protocol != htons(ETH_P_IPV6)) {
> > +	if (skb->protocol != htons(ETH_P_IPV6) ||
> > +	    !pskb_may_pull(skb, sizeof(struct ipv6hdr))) {
> >  		kfree_skb(skb);
> >  		return NET_XMIT_DROP;
> >  	}
> 
> This appears to regress AF_PACKET TX_RING with PACKET_LOSS enabled.
> 
> Moving the length check to lowpan_xmit() causes short frames to
> hit the out_status path in tpacket_snd() instead of tpacket_error,
> leaving the slot in TP_STATUS_SEND_REQUEST without advancing the ring.
> 
> Confirmed on mac802154_hwsim: with PACKET_LOSS=1, a short frame
> causes repeated ENOBUFS errors and blocks subsequent frames.
> 
> Can we preserve the existing behavior here?

Thanks for the report!

The issue here is returning NET_XMIT_DROP, which is interpreted as
transient backpressure, rather than persistent failure.

Return NET_XMIT_OK should fix it. And should be the return code for
all non-transient errors, as it is in the other quoted drivers like
sit_tunnel_xmit.

NET_XMIT_DROP is a qdisc return code that tpacket_snd() interprets
as transient backpressure (retry same slot). Working around that in
this driver, in this one branch, is not a correct long-term strategy.

But we should not break behavior indeed! Will respin.

pw-bot: cr
