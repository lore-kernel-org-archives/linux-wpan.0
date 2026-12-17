Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522468;
	b=vvvnA39DzKfZ20BokSdPoyMJjYMNz68Iw2xsQddJRUu9ql7+hWjBfZM8ZCjOO2b6tOmv
	 XwJVGErnuTghXDaE+uVskpKXqRhYYyiviJpKl7yZxAbWdQpyf9RShg6dLypbOUFOGiIKF
	 MwBUZCQXWd+GigHqKEt0J8JnSvGZWXrDGvF7Jr2byfVlmq1Lq5FmXhiAi2epLSfdebJLe
	 ptC+6kDnd2tFjutO+/d9DRX82XMxP/a1of/bodADCAluVtl1HJAwxcl3YxuxO/EMlZwbJ
	 q14wnqaubl8KBzQe9H/IsYQh6j7RNmCrJ+CC1Vhg6MmXh/eYJK0jBiZys7y+W/p8P8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522468;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=oYfZE6rfhItZhG7aBnd3uSWUz9tWjO5KJ0ITfzGQT7U=;
	b=OiUdVToSvbjKz55pCkQd27mCZuX9lHiHgokb671cpw3xyd2ekiy8h/fPAe62rx6emmmk
	 XUHIm7NRY1s6npB2kKbeqEv9l9mPnqB7yeUZsguRxYRTSyEChNKIxXXDBeEFQ5EIHZeFu
	 QNMzC1CmZGSP5/edadgOUYSJ/rrjx0Cfj6y0GH/gWtQVYMIZuXUQbWZ7qdku7qZCy9zXr
	 6m2qHQMLiMSNziK5MgraGKniYdqcvXpGMcih2c0kyPmPuolpMvDgrSA9OSCgrTx7ssTe/
	 2BJArR1NreOyhhjUE9d1DQFtKh1NBTyIJau2EflzxwLMr0gyayHi6YiAeD61A2cbdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0dw0cOGF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2550606A31D;
	Thu, 17 Dec 2026 15:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2550606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0dw0cOGF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1CBA64E41A01;
	Thu, 17 Dec 2026 15:47:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E311E60439;
	Thu, 17 Dec 2026 15:47:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D4BCC103C1F49;
	Thu, 17 Dec 2026 16:47:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797522460; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=oYfZE6rfhItZhG7aBnd3uSWUz9tWjO5KJ0ITfzGQT7U=;
	b=0dw0cOGFibok6hKvYLR7ThD+iqJPxIGldJncD8EJ1LyUmgQsBzl5OisZ8cTbDG0BJ8Nuvo
	B2cgOVBMpGILiEdgK4My7N+qy8FhXG3vEC0A4xdy5JBq/AeFGrlAahDV/Owb9xsrBSE2Tl
	e+pTgDi3yjITJ4cEbaDrl4Goo1elN56XNhAdCcN/5SL472uWhdLT4351yb7SQB+G/WUDOj
	6EBBF1LGcv6798DtfYc7dE0sXHuIUw21TNzvXkMK8GIlTU4CuJ5xjD1FUkIk2/GcK8Bfr/
	as2d+GTG6rKUJBKJ2VXUxcXe5Pl9bA+uOcvxvhWo3YcR0dCuDfxzlEySP8Jq3Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org,  linux-bluetooth@vger.kernel.org,
  linux-wpan@vger.kernel.org,  Alexander Aring <alex.aring@gmail.com>,
  "David S. Miller" <davem@davemloft.net>,  Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni
 <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon Horman
 <horms@kernel.org>,  Marcel Holtmann <marcel@holtmann.org>,  Luiz Augusto
 von Dentz <luiz.dentz@gmail.com>,  stable@vger.kernel.org,  Vega
 <vega@nebusec.ai>,  Ren Wei <weir@nebusec.ai>,  xuyq21@lenovo.com
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
In-Reply-To: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
	(Yuqi Xu's message of "Mon, 14 Dec 2026 11:44:34 +0800")
References: <cover.1797519720.git.xuyuqiabc@gmail.com>
	<702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:47:34 +0100
Message-ID: <87sdzvdi3t.fsf@bootlin.com>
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

On 14/12/2026 at 11:44:34 +08, Yuqi Xu <xuyuqiabc@gmail.com> wrote:

> lowpan_header_compress() parses the IPv6 header and, after looking at
> hdr->nexthdr, may take the NHC compression path.  Neither step checks
> that the bytes exist inside the skb or lie in its linear area.
>
> The NHC compress callback reads the transport header and
> lowpan_nhc_do_compression() then pulls nhc->nexthdrlen bytes.  A frame
> that carries only an IPv6 header, or that keeps its transport header in
> a fragment, therefore has the callback read past the end of the linear
> area, and the pull that follows is charged against bytes that do not
> hold a transport header.  Measured with dynamic debug on a 40-byte IPv6
> frame whose nexthdr is UDP and which carries no UDP header at all:
> udp_compress() runs, logs "UDP header: can't compress", and encodes the
> source port, destination port and checksum that it read past the end of
> the frame.  The IPHC header for that frame is 41 bytes instead of the 35
> bytes the inline nexthdr encoding needs.
>
> The callback also trusts skb->transport_header:
> lowpan_nhc_do_compression() only sets it when it equals the network
> header.  AF_PACKET can already set it through PACKET_VNET_HDR with a
> csum_start near the end of the frame, so checking only the network
> offset lets udp_compress() read past the linear area.
>
> Validate the IPv6 header with pskb_may_pull() before it is parsed, and
> in lowpan_nhc_check_compression() require the transport header to be in
> the linear area.  Both checks are relative to the network header, not to
> skb->data: lowpan devices reserve hard_header_len bytes, so an AF_PACKET
> SOCK_RAW frame reaches compression with a non-zero network offset.  Drop
> that link header after validating the IPv6 header, so the pulls removing
> the IPv6 and transport headers start at the network header instead of
> removing the link header.  If the transport header is not linear, fall
> back to the inline nexthdr encoding, which needs no transport bytes.
> Check linearity with skb_headlen() instead of calling pskb_may_pull()
> after hdr was taken: a pull there can move skb->head and leave hdr
> dangling.  Set the transport header to the position directly after the
> IPv6 header before calling the compress callback; that is the position
> lowpan_nhc_check_compression() validated.
>
> Both callers ignored the result, so a frame that failed compression was
> still transmitted.  Propagate the error from the ieee802154 transmit path
> and from the Bluetooth setup_header() path, and validate the IPv6 header
> in the Bluetooth path before it dereferences it.  The ieee802154 caller
> also subtracts the link header from the datagram size it reports before
> compression, so the fragment header size and offsets describe the IPv6
> datagram.  On the Bluetooth side this also means a frame that fails
> compression is now dropped instead of being sent unmodified, which is
> the intended behaviour but a change from before.

That is too long. Write it yourself.

> Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
> Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")
> Fixes: 8df8c56a5abc ("6lowpan: Moving generic compression code into 6lowp=
an_iphc.c")
> Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices=
")
> Fixes: 36b3dd250dde ("Bluetooth: 6lowpan: Ensure header compression does =
not corrupt IPv6 header")
> Fixes: 187625e18498 ("ieee802154: 6lowpan: remove tx full-size calc
> workaround")

That cannot be a real list. Trim it down please.

> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>

We need individuals identities because there are rights attached to the
contributions.

> Assisted-by: LLM
> Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
> Reviewed-by: Ren Wei <weir@nebusec.ai>
> ---
>  net/6lowpan/iphc.c          | 12 ++++++++++++
>  net/6lowpan/nhc.c           | 21 ++++++++++++++++-----
>  net/bluetooth/6lowpan.c     |  8 +++++++-
>  net/ieee802154/6lowpan/tx.c | 11 +++++++++--
>  4 files changed, 44 insertions(+), 8 deletions(-)
>
> diff --git a/net/6lowpan/iphc.c b/net/6lowpan/iphc.c
> index 37eaff3f7b694..861e33574c7f7 100644
> --- a/net/6lowpan/iphc.c
> +++ b/net/6lowpan/iphc.c
> @@ -1135,11 +1135,23 @@ int lowpan_header_compress(struct sk_buff *skb, c=
onst struct net_device *dev,
>  	struct ipv6hdr *hdr;
>  	u8 head[LOWPAN_IPHC_MAX_HC_BUF_LEN] =3D {};
>  	struct lowpan_iphc_ctx *dci, *sci, dci_entry, sci_entry;
> +	int network_offset =3D skb_network_offset(skb);
>  	int ret, ipv6_daddr_type, ipv6_saddr_type;
>=20=20
>  	if (skb->protocol !=3D htons(ETH_P_IPV6))
>  		return -EINVAL;
>=20=20
> +	/* The IPHC encoder reads the whole IPv6 header. */
> +	if (network_offset < 0 ||

This cannot happen, can it? Isn't this yet another LLM hallucinated case
because the function returns an integer and the stupid machine believes
every single case should be checked?

> +	    !pskb_may_pull(skb, network_offset + sizeof(struct ipv6hdr)))
> +		return -EINVAL;
> +
> +	/* AF_PACKET SOCK_RAW leaves a link header ahead of the network
> +	 * header.  Drop it so the pulls below start at the IPv6 header.
> +	 */
> +	if (network_offset)
> +		skb_pull(skb, network_offset);
> +
>  	hdr =3D ipv6_hdr(skb);
>  	hc_ptr =3D head + 2;
>=20=20
> diff --git a/net/6lowpan/nhc.c b/net/6lowpan/nhc.c
> index a4dde85664f2f..ddf5e3b1f1010 100644
> --- a/net/6lowpan/nhc.c
> +++ b/net/6lowpan/nhc.c
> @@ -47,7 +47,16 @@ int lowpan_nhc_check_compression(struct sk_buff *skb,
>  	spin_lock_bh(&lowpan_nhc_lock);
>=20=20
>  	nhc =3D lowpan_nexthdr_nhcs[hdr->nexthdr];
> -	if (!(nhc && nhc->compress))
> +	/*
> +	 * The compress callback reads the transport header at
> +	 * skb_network_offset(skb) + sizeof(struct ipv6hdr), and the
> +	 * transport header plus IPv6 header are pulled afterwards, so those
> +	 * bytes need to be in the linear area.  Fall back to the inline
> +	 * nexthdr encoding otherwise.
> +	 */
> +	if (!(nhc && nhc->compress) ||
> +	    skb_headlen(skb) < skb_network_offset(skb) +
> +			       sizeof(struct ipv6hdr) + nhc->nexthdrlen)
>  		ret =3D -ENOENT;
>=20=20
>  	spin_unlock_bh(&lowpan_nhc_lock);
> @@ -79,11 +88,13 @@ int lowpan_nhc_do_compression(struct sk_buff *skb, co=
nst struct ipv6hdr *hdr,
>  		goto out;
>  	}
>=20=20
> -	/* In the case of RAW sockets the transport header is not set by
> -	 * the ip6 stack so we must set it ourselves
> +	/* The NHC header directly follows the IPv6 header.  Normalize the
> +	 * transport header here so the callback reads the bytes checked by
> +	 * lowpan_nhc_check_compression(), not an AF_PACKET PACKET_VNET_HDR
> +	 * supplied value.
>  	 */
> -	if (skb->transport_header =3D=3D skb->network_header)
> -		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
> +	skb_set_transport_header(skb, skb_network_offset(skb) +
> +				      sizeof(struct ipv6hdr));
>=20=20
>  	ret =3D nhc->compress(skb, hc_ptr);
>  	if (ret < 0)
> diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
> index 68ca2f49dadc9..d668fc3e1b0cc 100644
> --- a/net/bluetooth/6lowpan.c
> +++ b/net/bluetooth/6lowpan.c
> @@ -389,6 +389,10 @@ static int setup_header(struct sk_buff *skb, struct =
net_device *netdev,
>  	u8 *daddr;
>  	int err, status =3D 0;
>=20=20
> +	if (skb_network_offset(skb) < 0 ||
> +	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
> +		return -EINVAL;
> +
>  	hdr =3D ipv6_hdr(skb);
>=20=20
>  	dev =3D lowpan_btle_dev(netdev);
> @@ -420,7 +424,9 @@ static int setup_header(struct sk_buff *skb, struct n=
et_device *netdev,
>  		status =3D 1;
>  	}
>=20=20
> -	lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
> +	err =3D lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_add=
r);
> +	if (err)
> +		return err;
>=20=20
>  	err =3D dev_hard_header(skb, netdev, ETH_P_IPV6, NULL, NULL, 0);
>  	if (err < 0)
> diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
> index d346e906e41e2..94f80e40c8852 100644
> --- a/net/ieee802154/6lowpan/tx.c
> +++ b/net/ieee802154/6lowpan/tx.c
> @@ -226,12 +226,19 @@ static int lowpan_header(struct sk_buff *skb, struc=
t net_device *ldev,
>  {
>  	struct wpan_dev *wpan_dev =3D lowpan_802154_dev(ldev)->wdev->ieee802154=
_ptr;
>  	struct ieee802154_mac_cb *cb =3D mac_cb_init(skb);
> +	int network_offset =3D skb_network_offset(skb);
>  	struct lowpan_addr_info info;
> +	int err;
> +
> +	if (network_offset < 0 || (unsigned int)network_offset > skb->len)
> +		return -EINVAL;
>=20=20
>  	memcpy(&info, lowpan_skb_priv(skb), sizeof(info));
>=20=20
> -	*dgram_size =3D skb->len;
> -	lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
> +	*dgram_size =3D skb->len - network_offset;
> +	err =3D lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
> +	if (err)
> +		return err;
>  	/* dgram_offset =3D (saved bytes after compression) + lowpan header len=
 */
>  	*dgram_offset =3D (*dgram_size - skb->len) + skb_network_header_len(skb=
);

How has this worked since the begining? It cannot just be fully broken
since day 1. or it means your network_offset is always 0 and purely
defensive.

Thanks,
Miqu=C3=A8l
