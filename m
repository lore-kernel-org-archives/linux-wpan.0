Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732050;
	b=b5ftEvXqB4rqhU25iegJHBAiQA4xekFQYnilu8vZb6PBtU24Q5H01qxVPhK5ziIgY8Xe
	 wcbK4cSnwRrIIxUfuShtf3wCG994t+xrNa5lVmNcNXRUX0Lr+vaoV9r0x85jRkr+7wjFJ
	 Q8S9Utw2CIdyVNn9Zox6HG496T37np2miQeIx9eV/wiH4gab50/OoJGcBB4BrVGnj9bXl
	 wNGH3sOrt84f8m7NvLyYPkkpkWnOucRwRfSA25hUDkCXJVsmF1yhDJ0ochNzuiqOmE+GN
	 ioDbKiPeSqH8nQLZfG+8rH/xSRywPaWPLwtszv/fSCCyBefqS6UIMXYLlTsOp7cME/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EH06miypmCA/MMqnZmxItK2ecSFVVZvMDTDZo11bDQA=;
	b=PBh1nxaNyIhqpgMQp4yvk12fp7AbBR/RNg/eICFjl73dcag3BXdqwxmAhi8huMoynjXN
	 ZgVsq0p8Y9+C5nmLjHJPX2Jfh9fNn9L6UtU743C//NzQHVC0GP7RwL/QZwNUZADaH5rWq
	 DfRj9N9TvesZNqQKxQsmhEaVOcq7YruEEbivO9kKW87GOYRDhdoj8yN5ZNZ1p3zKXsgYl
	 TTnyOQH9TIx0a4GA97G/InI0AM1tlbdcZSGUWDihIASz2tW9y4vzvAtfgeKRJNaFi4tY0
	 f4AYVjY+DK1y9eCw4U3TkQYvNGlpZ0rV7YhHvnVlXVL11KVPDAzfLQEZDfhJfRoscuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvE2CE+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3776606A31F;
	Thu, 31 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvE2CE+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1441F000C4;
	Thu, 31 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732050;
	bh=EH06miypmCA/MMqnZmxItK2ecSFVVZvMDTDZo11bDQA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kvE2CE+xuXdV2Cei/93fG2V9ElvwJk0b2QxsWs4ZmQk5BxvJk9SB586krb2iXgtRL
	 CzpN5vS/81NyD3Ply0FHh2vIz56brJGOq7UTvKCAoJzWl+BGHaF41xyCct0RoiYr4K
	 RRC/4THtbP9QIEfSNSIuvvhJOYdhjk6Hje7Io8bP/QKI7NjRdZQfWhgYaCDBwbP3XK
	 bJwOsDR7A/VbwbBpli+d87UUmbmSPfdlCJQGLsaqLv73wmMRo1H3HP90dloFrTv00/
	 918kTYsNFhtWhVs6MfQUoenxokSi2ZHxXG8DC7VbQuKL4yGrY+bSKGE3vI6tJyPWfI
	 gSuCeqjW6C4MA==
Subject: Re: [PATCH net] ieee802154: 6lowpan: avoid read beyond tail on
 PF_PACKET sends
From: netdev-bot+sashiko@kernel.org
To: willemb@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, alex.aring@gmail.com,
 miquel.raynal@bootlin.com, linux-wpan@vger.kernel.org
Date: Thu, 31 Dec 2026 15:47:29 +0000
Message-ID: <179873204934.2435140.12806009988723868328@kernel.org>
In-Reply-To: <20261230034743.1481558-1-willemb@google.com>
References: <20261230034743.1481558-1-willemb@google.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 (1) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new pskb_may_pull(skb, sizeof(struct ipv6hdr)) check in
  lowpan_xmit() (net/ieee802154/6lowpan/tx.c:258-259) is too short for a…
- [High] The fix is incomplete for PF_PACKET sends.
- [High] The new check in lowpan_xmit() (net/ieee802154/6lowpan/tx.c:259)
  validates 40 bytes from skb->data, but lowpan_header_compress()…
- [Medium] The commit message says AF_PACKET places skb->network_header
  40 bytes beyond the IPv6 header, so 40-to-79-byte frames are read past…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  lowpan_header() (net/ieee802154/6lowpan/tx.c:231) reads struct…
- [Medium] This problem wasn't introduced by this patch, but
  lowpan_header() (net/ieee802154/6lowpan/tx.c:234) ignores the return…
- [Medium] This problem wasn't introduced by this patch, but
  lowpan_xmit() and lowpan_xmit_fragmented() update shared per-device…

--

ieee802154: 6lowpan: avoid read beyond tail on PF_PACKET sends

This commit sets hard_header_len to 0 for 6lowpan devices and validates the
IPv6 header length in lowpan_xmit() with pskb_may_pull() instead. The goal is
to stop AF_PACKET from placing skb->network_header 40 bytes beyond the IPv6
header, which made lowpan_header_compress() read past skb->tail.

> The non-standard hard_header_len makes AF_PACKET set skb->network_header
> 40 bytes beyond the IPv6 header. Which makes lowpan_header_compress() read
> ipv6_hdr(skb) past skb->tail on 40-to-79-byte frames (and wrong payload
> bytes on larger frames).

[Severity: Medium]
Is this description accurate for SOCK_RAW sendmsg()? packet_snd() in
net/packet/af_packet.c already has a reset for short frames:

	} else if (reserve) {
		skb_reserve(skb, -reserve);
		if (len < reserve + sizeof(struct ipv6hdr) &&
		    dev->min_header_len != hard_header_len)
			skb_reset_network_header(skb);
	}

Before this patch a lowpan device had hard_header_len == 40 and
min_header_len == 0, so 40-to-79-byte frames took that reset and had a
correct network header. On this path only frames of 80 bytes or more were
affected, by compressing the wrong bytes.

The read past skb->tail appears to apply to these two paths instead:

  - TX_RING, where tpacket_fill_skb() has no equivalent reset
  - SOCK_PACKET, where packet_sendmsg_spkt() resets only if len < hhlen

Someone testing a backport with a plain SOCK_RAW sendmsg() in the stated size
range would not reproduce the over-read. Could the message name the affected
paths?

Could it also mention two user-visible changes that come from setting
hard_header_len to 0 in lowpan_setup()?

  - SOCK_RAW sends shorter than 40 bytes now fail with -ENOBUFS (from
    NET_XMIT_DROP) instead of -EINVAL (from dev_validate_header())
  - the maximum SOCK_RAW frame length drops from mtu + 40 to mtu, because
    reserve is now 0 in the packet_snd() and tpacket_snd() length checks

> diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.c
> index 6a8d6852cb930..0c84614e9bb16 100644
> --- a/net/ieee802154/6lowpan/core.c
> +++ b/net/ieee802154/6lowpan/core.c
> @@ -109,8 +109,7 @@ static const struct net_device_ops lowpan_netdev_ops = {
>  static void lowpan_setup(struct net_device *ldev)
>  {
>  	memset(ldev->broadcast, 0xff, IEEE802154_ADDR_LEN);
> -	/* We need an ipv6hdr as minimum len when calling xmit */
> -	ldev->hard_header_len	= sizeof(struct ipv6hdr);
> +	ldev->hard_header_len	= 0;

[ ... ]

> diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
> index d346e906e41e2..5cf71c1e21cac 100644
> --- a/net/ieee802154/6lowpan/tx.c
> +++ b/net/ieee802154/6lowpan/tx.c
> @@ -255,7 +255,8 @@ netdev_tx_t lowpan_xmit(struct sk_buff *skb, struct net_device *ldev)
>  
>  	pr_debug("package xmit\n");
>  
> -	if (skb->protocol != htons(ETH_P_IPV6)) {
> +	if (skb->protocol != htons(ETH_P_IPV6) ||
> +	    !pskb_may_pull(skb, sizeof(struct ipv6hdr))) {

[Severity: High]
Is a 40-byte check in lowpan_xmit() enough when nexthdr is UDP and the nhc_udp
compressor is registered? A 40-to-47-byte frame passes it, and then
lowpan_nhc_do_compression() in net/6lowpan/nhc.c does:

	ret = nhc->compress(skb, hc_ptr);
	if (ret < 0)
		goto out;

	/* skip the transport header */
	skb_pull(skb, nhc->nexthdrlen);

udp_compress() reads udp_hdr(skb) at offset 40, partly or wholly past
skb->tail, and copies the ports and checksum into the transmitted header.

The skb_pull() of 8 bytes then leaves 32 to 39 bytes, so the next pull in
lowpan_header_compress() returns NULL and removes nothing:

	skb_pull(skb, sizeof(struct ipv6hdr));
	skb_reset_transport_header(skb);
	memcpy(skb_push(skb, hc_ptr - head), head, hc_ptr - head);

Can the later MAC header push then hit skb_under_panic()? Setting
hard_header_len to 0 in lowpan_setup() reduces LL_RESERVED_SPACE() from 96 to
48 bytes when extra_tx_headroom is 0.

Take a 40-byte SOCK_DGRAM frame with a non-zero traffic class and flow label,
an uncommon hop limit and global addresses:

  headroom at lowpan_xmit()                      48
  after skb_pull() of 8                          56
  after pushing the 46-byte compressed header    10
  ieee802154_hdr_push() with long addresses      needs 21

With the old 96-byte reserve the same send had 37 bytes to spare. Raw IPv6
sockets using rawv6_send_hdrinc() reserve the same amount and look able to
reach this too.

Could the code check that nhc->nexthdrlen bytes follow the IPv6 header before
calling nhc->compress(), or drop such frames in lowpan_xmit()? If the check
goes in the nhc code, lowpan_header() would also need to stop ignoring the
return value of lowpan_header_compress().

[Severity: High]
Should this check be relative to the network header? pskb_may_pull() in
lowpan_xmit() validates 40 bytes from skb->data, but lowpan_header_compress()
in net/6lowpan/iphc.c reads the header through skb->network_header:

	hdr = ipv6_hdr(skb);

The two can differ for skbs redirected from an Ethernet-type device by tc
mirred or bpf_redirect(). ARPHRD_6LOWPAN is not in the false list of
dev_is_mac_header_xmit(), so tcf_mirred_to_dev() and __bpf_redirect_common()
push the MAC header first and skb_network_offset() is 14 here.

A redirected frame of 40 to 53 bytes, including the Ethernet header, would
pass the check while ipv6_hdr(skb) covers bytes 14 to 53. That reads up to 14
bytes past skb->tail as part of daddr.

The commit message says this matches net/bluetooth/6lowpan.c, but
setup_header() there includes the offset:

	if (skb_network_offset(skb) < 0 ||
	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
		return -EINVAL;

ip6_tunnel, sit and gtp use pskb_inet_may_pull(), which is also relative to
the network header.

Would pskb_network_may_pull(skb, sizeof(struct ipv6hdr)) or
pskb_inet_may_pull(skb) work here? Frames with a non-zero network offset would
also need to be dropped or normalised, since lowpan_header_compress() pulls 40
bytes from skb->data.

[Severity: High]
Does this cover the earlier IPv6 header read on PF_PACKET SOCK_DGRAM sends?
lowpan_header_create() in net/ieee802154/6lowpan/tx.c runs before
lowpan_xmit() and uses the IPv6 destination address:

	const struct ipv6hdr *hdr = ipv6_hdr(skb);
	...
		n = ipv6_neigh_lookup(ldev, &hdr->daddr);

This is reached for ETH_P_IPV6 sends to a non-broadcast link-layer address,
before AF_PACKET has put any payload in the skb:

tpacket_fill_skb()
  dev_hard_header()        <- skb->len is 0
    lowpan_header_create()

packet_snd()
  dev_hard_header()
    lowpan_header_create()
  skb_copy_datagram_from_iter()

On TX_RING, all 16 bytes of daddr are read past skb->tail for every frame
size. With sendmsg(), the bytes are uninitialised for any length, and partly
or fully past skb->tail when len < 40.

The lookup key is then stale heap data, which can also select the wrong short
or extended destination address. The code predates this patch, but it is the
same kind of read that the subject line describes.

Could the daddr-based lookup be deferred to lowpan_xmit(), where the header is
present?

>  		kfree_skb(skb);
>  		return NET_XMIT_DROP;
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but can SOCK_RAW frames that pass
this check be sent with uninitialised link-layer addresses? lowpan_header() in
net/ieee802154/6lowpan/tx.c copies the address info from skb headroom:

	memcpy(&info, lowpan_skb_priv(skb), sizeof(info));

The only writer of that data is lowpan_header_create(), reached through
dev_hard_header(). packet_snd() and tpacket_fill_skb() call dev_hard_header()
only for SOCK_DGRAM, so for SOCK_RAW the headroom holds whatever was in the
newly allocated skb head.

Depending on the stale mode bytes, it looks like one of these can happen:

  - ieee802154_hdr_push_addr() writes stale heap bytes into the MAC header
    and the frame goes to a stale address
  - the frame is sent with no addresses
  - the frame is dropped
  - for link-local IPv6 addresses, WARN_ON_ONCE(1) fires in
    lowpan_iphc_compress_802154_lladdr()

[Severity: Medium]
This is a pre-existing issue, but should lowpan_header() in
net/ieee802154/6lowpan/tx.c check the result of compression? The return value
is currently ignored:

	*dgram_size = skb->len;
	lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);

If the nhc module is unregistered between lowpan_nhc_check_compression() and
lowpan_nhc_do_compression(), the latter returns -EINVAL and
lowpan_header_compress() returns before replacing the IPv6 header.

lowpan_header() still adds a MAC header, and lowpan_xmit() sends a raw IPv6
header with no 6LoWPAN dispatch byte. The comment in
lowpan_nhc_do_compression() says this case will always drop the packet.

Any length check added inside the compression helpers would have its error
ignored in the same way.

[Severity: Medium]
This is a pre-existing issue, but can two CPUs race on the per-device state
updated by lowpan_xmit() and lowpan_xmit_fragmented() in
net/ieee802154/6lowpan/tx.c?

lowpan_xmit_fragmented() does:

	frag_tag = htons(lowpan_802154_dev(ldev)->fragment_tag);
	lowpan_802154_dev(ldev)->fragment_tag++;

and both functions do:

	ldev->stats.tx_packets++;
	ldev->stats.tx_bytes += dgram_size;

The only serialization is the per-queue lock from HARD_TX_LOCK(). The default
single queue is fine, but rtnl_create_link() accepts IFLA_NUM_TX_QUEUES > 1
for a lowpan link, for example with "numtxqueues 2".

Two CPUs sending on different queues could then use the same fragment tag for
different datagrams, and a receiver could mix their fragments if they go to
the same peer with the same size. Updates to tx_packets and tx_bytes could
also be lost.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230034743.1481558-1-willemb%40google.com
