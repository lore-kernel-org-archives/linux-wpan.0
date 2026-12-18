Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583630;
	b=sh39tnQWBByeNrYgP0h0dJMWHpS/zcdxaKr+GlnTVXDT1jGxeZNFx5703UoM6EKPqdV5
	 pxWN+dspviJ7gjX/GN8whkTygZDtnQosxqzhSylcsAH/dgUKKGvjsaPI1lhkood3tBX0h
	 sYP21HwnYrOloAb9fehP//Mfh9OqehHrFPyc7zKYJ/QNqXBh6lce29qZXHpNLV2qFFej4
	 Yf85DoIAkPXRTNVnkiRvNwEPcNIz2jm4nGGkv+ISPRepGcwTJ+MaXClq1RYjxkC7NPJUn
	 r7RtvH+yve2kk/IikxSLNiN6/jM/SwcdaTrPxVg2B4yk3sVenJBF48XszngQ+Fl8SMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0NAOdIM3rnSQZTsOp1I22XPpImE7j1dtOBZeBTm3snc=;
	b=P3gjPpHZGmUi66TH8jchH8l1wAGZIGK1CPrwVfTezfc+1a/P1oRGNlPlzCt9GXnT3Ypd
	 dWkzvzSEo+CRSyjEe2EKLly2ryWTsDWbY600gKr74FTe4/V+wZKakGCDdR65et/2ik25o
	 kja2KUwykJ4OBplxjU0Mvh1x1QJiDcuzi4AWFaSmETlWJPkVxn9njzcNL4lBIZ7V+xyiu
	 jwoKx0jfWDhD2XeVtozaZTIJzABiSi5Oi9isE0mMUmerWYVaioKjW8Ty8q2UYZO0npJ5f
	 EJNiWDVp6r3KXVvlnhODRDvsNHzatJHDNvMnzq+KYPprEQjB914Vjh3ykU/YhwgJkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2CYIeqD;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E012606A69C
	for <linux-wpan@vger.kernel.org>; Fri, 18 Dec 2026 08:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E012606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2CYIeqD
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1a4443407so8986325ad.3
        for <linux-wpan@vger.kernel.org>; Fri, 18 Dec 2026 00:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583628; x=1798188428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0NAOdIM3rnSQZTsOp1I22XPpImE7j1dtOBZeBTm3snc=;
        b=S2CYIeqDQsWSjDsuXfJ/1h+kBUX4FqdWsVvtBGGed2fkgRS5HNWbNFDG5Yw7dcQHJh
         G8/1FtFLhOqGzG7nZNaLtT4d9Px5qgaDpy8lK2mumHoCJzmGNrgUVz/y4WEOuYSLMWjM
         1kTwo732Wlojn9TMDlN3poUW/08aHiaGjNtjAdkqHLGYDSH3F97wUJqyUezt3arwHyAd
         VSqiO6Jf2MYJiN2bWTC2bgao7k18dBgASxzRGDTso4iNFNEem4L6/gcFfQaqCfv+pU64
         ra6apRNlY8R4g6nIiO01DvAGhFpDmGK0ZiUyoKKqPKuE3Wd2JwXysMthf7y+BnfyNO0T
         NFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583628; x=1798188428;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NAOdIM3rnSQZTsOp1I22XPpImE7j1dtOBZeBTm3snc=;
        b=nm7E7sZo3ZiUKvYOPY+STW8tNAkj9udCt9kYdHZbS8LNBw5SXHFn3JP1U/pqBdzGXZ
         Iez1jNjL/A/jYqujM79g49SPFEYhB4x7RD0zTdbNEBuImPBtDaDGoPf79O29mPq74fAe
         mWJEBICpIker+rIPXD4rfgYynUpn+Rura48RZRYGgqFuL+kWwIWBhLtSDccwt0nhm9N5
         eQdUXkk8wbM3BnTrYSH53Rp/zTL4yo9/PGRpGiSlWc0RCMrCXc0nC5HIhNOKwOL8qruU
         k38qMDQmjB+qCrIWRZGn+Jg/Ni/Dw1jvCnsdsrElCeRlduiDrqdXOf37SanVV6jerj3M
         ik4Q==
X-Forwarded-Encrypted: i=1; AL+hErFMufpM6yE10/51SHt7eIIfDUANNN3SE0ME8C70JvdGg4QqOW0GXsRuQLDikb7mwQ7ftzMGyCklfz4p@vger.kernel.org
X-Gm-Message-State: AB4q+uG920jM6TdqQBVLThNCsTIPaGpdU+V3u9+1EVq2Fk8qwGzWNPEK
	b+r5B54JAODWhwZwPHHQ912P8dUpX+Oh3mzTHaR6XZWV5fZus6sa2FR7
X-Gm-Gg: AZFdTZcukYFmDZSNq+bto3w0KO1E+KMYFn13QLuiutrLE8T70ub9Nt2vcqNw/X9lmT0
	53uJTzPcHDixID7FSvoCOQyQVzBvIPFR2f8FPWtTV6RRc1sSw2amgQU5/AXli2i8NR77z3zTZIF
	d1atIiqp1WXw7s1+CXoGbZj+WZ+SRYohkDJwVi+eADuBHcGIxEKY+qxOG3Tdks3aZDdntsMfS/V
	UmmmxrffkE8VFZ+bF3nnE0IOWhyMqq7NiZjyvIsFCoXtivck1i07SI3phHGRio25vb4fpD5jehl
	OHz2orWJjsDSAzv6Sf62BpJH9+onoVlS1QVq/b7C9ZyY0l2ewSug+a/LDIi61CgYvVtx63Su7o3
	qKgTz1ygoltrksrId2a1MHFxvG1C3vVyY+4xP6y76byl759qUH5ISimKoBL7LIbUqGI15Rg0Cln
	PTRZelNNV9Srd6ZUEcf92Cq0XgK9FUyDsKJc/EXaw0sKw5Yv+9LCR98f1FF2NGWAfiHxwJ7NpeU
	kivty84BbM3ChjlTIDa4u3L/8oXETfRqNotYXudvIywipLVOMrbXaAnAN7N3IABttNOQqsphoZB
	/e5OeorULcA0czAeqR6W6+7Pp48kJjSbDG9GpAuR+Fyuo85U6goOgyJxnD3bBRw7EbaJDReYe30
	UUAM=
X-Received: by 2002:a17:903:2a84:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f548cae5f6mr40765065ad.34.1797583628318;
        Fri, 18 Dec 2026 00:47:08 -0800 (PST)
Received: from patch.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm95413245ad.6.2026.12.18.00.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:47:07 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org
Cc: Alexander Aring <alex.aring@gmail.com>,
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
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 12:37:25 +0800
Subject: [PATCH net v2 1/1] 6lowpan: validate the headers used by IPHC
 compression
Message-ID: <6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
In-Reply-To: <cover.1797568681.git.xuyuqiabc@gmail.com>
References: <cover.1797568681.git.xuyuqiabc@gmail.com>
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

lowpan_header_compress() parses the IPv6 header without checking that it
is present in the linear area.  The NHC compression path also reads and
pulls the transport header without ensuring those bytes are linear.  A
40-byte IPv6 frame with nexthdr UDP therefore makes udp_compress() read
past the end of the frame and encode those bytes into the IPHC header.

Make the IPv6 header linear before parsing it, require the transport
header to be linear before taking the NHC path (falling back to the
inline nexthdr encoding otherwise), and set the transport header to the
position directly after the IPv6 header before calling the compressor.
For AF_PACKET SOCK_RAW frames, which can reach compression with a
non-zero network offset, drop the link header first.

Validate the IPv6 header in the Bluetooth transmit path before
setup_header() reads it.  Propagate compression errors from the
ieee802154 and Bluetooth callers, and subtract the dropped link header
from the ieee802154 datagram size used for fragmentation.

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")
Fixes: 55441070ca1c ("Bluetooth: 6lowpan: Fix memory corruption of ipv6 destination address")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 net/6lowpan/iphc.c          | 11 +++++++++++
 net/6lowpan/nhc.c           | 21 ++++++++++++++++-----
 net/bluetooth/6lowpan.c     | 10 +++++++++-
 net/ieee802154/6lowpan/tx.c |  8 ++++++--
 4 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/net/6lowpan/iphc.c b/net/6lowpan/iphc.c
index 37eaff3f7b69..9265f4108c61 100644
--- a/net/6lowpan/iphc.c
+++ b/net/6lowpan/iphc.c
@@ -1135,11 +1135,22 @@ int lowpan_header_compress(struct sk_buff *skb, const struct net_device *dev,
 	struct ipv6hdr *hdr;
 	u8 head[LOWPAN_IPHC_MAX_HC_BUF_LEN] = {};
 	struct lowpan_iphc_ctx *dci, *sci, dci_entry, sci_entry;
+	int network_offset = skb_network_offset(skb);
 	int ret, ipv6_daddr_type, ipv6_saddr_type;
 
 	if (skb->protocol != htons(ETH_P_IPV6))
 		return -EINVAL;
 
+	/* The IPHC encoder reads the whole IPv6 header. */
+	if (!pskb_may_pull(skb, network_offset + sizeof(struct ipv6hdr)))
+		return -EINVAL;
+
+	/* AF_PACKET SOCK_RAW leaves a link header ahead of the network
+	 * header.  Drop it so the pulls below start at the IPv6 header.
+	 */
+	if (network_offset)
+		skb_pull(skb, network_offset);
+
 	hdr = ipv6_hdr(skb);
 	hc_ptr = head + 2;
 
diff --git a/net/6lowpan/nhc.c b/net/6lowpan/nhc.c
index a4dde85664f2..ddf5e3b1f101 100644
--- a/net/6lowpan/nhc.c
+++ b/net/6lowpan/nhc.c
@@ -47,7 +47,16 @@ int lowpan_nhc_check_compression(struct sk_buff *skb,
 	spin_lock_bh(&lowpan_nhc_lock);
 
 	nhc = lowpan_nexthdr_nhcs[hdr->nexthdr];
-	if (!(nhc && nhc->compress))
+	/*
+	 * The compress callback reads the transport header at
+	 * skb_network_offset(skb) + sizeof(struct ipv6hdr), and the
+	 * transport header plus IPv6 header are pulled afterwards, so those
+	 * bytes need to be in the linear area.  Fall back to the inline
+	 * nexthdr encoding otherwise.
+	 */
+	if (!(nhc && nhc->compress) ||
+	    skb_headlen(skb) < skb_network_offset(skb) +
+			       sizeof(struct ipv6hdr) + nhc->nexthdrlen)
 		ret = -ENOENT;
 
 	spin_unlock_bh(&lowpan_nhc_lock);
@@ -79,11 +88,13 @@ int lowpan_nhc_do_compression(struct sk_buff *skb, const struct ipv6hdr *hdr,
 		goto out;
 	}
 
-	/* In the case of RAW sockets the transport header is not set by
-	 * the ip6 stack so we must set it ourselves
+	/* The NHC header directly follows the IPv6 header.  Normalize the
+	 * transport header here so the callback reads the bytes checked by
+	 * lowpan_nhc_check_compression(), not an AF_PACKET PACKET_VNET_HDR
+	 * supplied value.
 	 */
-	if (skb->transport_header == skb->network_header)
-		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
+	skb_set_transport_header(skb, skb_network_offset(skb) +
+				      sizeof(struct ipv6hdr));
 
 	ret = nhc->compress(skb, hc_ptr);
 	if (ret < 0)
diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f49dadc..0c0c092f7e2c 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -420,7 +420,9 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 		status = 1;
 	}
 
-	lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	err = lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	if (err)
+		return err;
 
 	err = dev_hard_header(skb, netdev, ETH_P_IPV6, NULL, NULL, 0);
 	if (err < 0)
@@ -525,6 +527,12 @@ static netdev_tx_t bt_xmit(struct sk_buff *skb, struct net_device *netdev)
 	if (!skb)
 		return NET_XMIT_DROP;
 
+	if (!pskb_may_pull(skb, skb_network_offset(skb) +
+			    sizeof(struct ipv6hdr))) {
+		kfree_skb(skb);
+		return NET_XMIT_DROP;
+	}
+
 	/* Return values from setup_header()
 	 *  <0 - error, packet is dropped
 	 *   0 - this is a multicast packet
diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
index d346e906e41e..f6f3e2337b3e 100644
--- a/net/ieee802154/6lowpan/tx.c
+++ b/net/ieee802154/6lowpan/tx.c
@@ -226,12 +226,16 @@ static int lowpan_header(struct sk_buff *skb, struct net_device *ldev,
 {
 	struct wpan_dev *wpan_dev = lowpan_802154_dev(ldev)->wdev->ieee802154_ptr;
 	struct ieee802154_mac_cb *cb = mac_cb_init(skb);
+	int network_offset = skb_network_offset(skb);
 	struct lowpan_addr_info info;
+	int err;
 
 	memcpy(&info, lowpan_skb_priv(skb), sizeof(info));
 
-	*dgram_size = skb->len;
-	lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	*dgram_size = skb->len - network_offset;
+	err = lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	if (err)
+		return err;
 	/* dgram_offset = (saved bytes after compression) + lowpan header len */
 	*dgram_offset = (*dgram_size - skb->len) + skb_network_header_len(skb);
 
-- 
2.56.1

