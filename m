Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602466;
	b=VG1CC/jvrAGb76OKRL/5RGUaHsq56slobB2KG456hw98uZQlhvlM8Vq5YHxm0JKY4YY/
	 EiFVlh/OzdNGUG3vA2PzMFtSVz+UXcppHz6EuBw2/8f0liPx7+vLYetNuAYitLZBZ4Wc5
	 u2l6Aw55hMvF5E8yKVi8CAcHdGB2P1F6YwAolrSqnS3EG5PpKSp5+E+bGHq1WTbTzBopx
	 7l7H1/gwroKmAUtHDVlBFTc7mZFllGL7VY02PoVWCUrPUgQZjy7u61KpMGk58vIiKWe02
	 p20ulzwSCRbhUxD5M9weZ3crSa6Xt3F88jvCqgg8dEr1bTzBW9+3J58azGSBEae2FWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
	b=PsbsTq3Kv407c3OjyAcPpI6kBAAl8ZaUctca+tTbt95v8vhBg9n4zi/DOrK59sf1k5dN
	 onuR91tIGIuMQixEg9ZSXIDX8T9+mCj9uU22uXcag68//e87t+3ldRX13J+Udg5HmG/gY
	 eLdGJetv2t1hl6RvK1zL4OJJ8dg3llxCse7vb/jIwHgsGsBocyzpT7xJX5Gmb2Lw/3Ys3
	 96vYbYrJgBlrHkyuEgD4IcHFYuIoDGZda8Lx5JgCdQrowaKe3xptZBkX9tvAILLUOFWJ0
	 ApstfahLPOdEpv4uU5JrRJhY+3k9UnOx3Oia1RK4sJUTNk8lzlYGTBjdztV9MVvtCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o/RhL75a";
	arc=none smtp.remote-ip=209.85.128.198
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE67A606A335
	for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 03:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE67A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/RhL75a
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b960eba460so37721527b3.2
        for <linux-wpan@vger.kernel.org>; Tue, 29 Dec 2026 19:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798602465; x=1799207265; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
        b=o/RhL75a8JLI2fLVjBUxYBE7mctTce/vfr16awgJIK4ML2jOlA05oHGrog3edV70LE
         NqX1UeUi1sqnthcV3yrL9300CUrcCGg/IRjdrJOAn7CFSbIPpkRScJWmJlC1p0Rj8/9o
         9wjwlMqz4RVMYfEhdBjz8ciyofxp6ObuBGrqnOrmJ/rMHpfXz8yqhrInfM1NFF0YkOTO
         9q+atNBIxXTJdjjmGhF165wLeGOtNtmYNCVuD2JY81QCEXIGkiWQfaNfQf4l5Hai1nlf
         /loV8Nu4me6mtqinq06BMFZ4VrTSvVjM1WfVu36y6jY6SznwGgDDz19aJCYaKquuAkTx
         Uk6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602465; x=1799207265;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRrmdi2UeoU6ig9ioDIpcDxqmjqSLmST/DR0ttTy2Lg=;
        b=STTUSAzJ8AOSfse9POXadKb6GOlszdqylZ7Nr9kmXFoRQ+kfPW7EYXg9Q93Fdxb9z2
         8ahkBWDlaTQSzF5xMHwThGamUKe/qn5bvhJNy+l7DLKxU2rdh5FalojLHpnhSQLBd5vw
         VunlApsP3Ycb3gkDDaUsSpbOKdXo6Bw5TT+YALSY469s8kmbBiWJJMM4FJ48bPKNnhfW
         uN1aomH9tqgyO0cSagwAOx/30INhRImbdkt36iljyr+iFV4h/Vruo3//ITxgxIjbEzHJ
         rHswAtluNA8xiTtjq0fvKCUwMOGl3wwN/Uk8LwFkuGbzN0u8QZXYQSI/AALcWnJyfmmA
         gcuA==
X-Forwarded-Encrypted: i=1; AL+hErFJWDm1k/G4dMNv1JPe1fXEBWBWVKHGM/BjVDCpg7VseQrcjyhtY92MhB66eMxsGVi4fcQw0tM86m2c@vger.kernel.org
X-Gm-Message-State: AB4q+uGvdDv++K5H2p1hvgVev/+FaQb7yOhdvbIr2kKRsca80PK/dUnX
	CaKFUkFOwGjN1ZPpJd00+0VouWu8/hg9EO2fNdL2dgRyMea1SI/gSNYA7UHuejb0jBiZBPP2t1G
	7I+oY2k3r5w==
X-Received: from ywtt16.prod.google.com ([2002:a05:690c:a590:b0:8b8:f5e3:ee1f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:388:b0:8b5:6a83:5e05
 with SMTP id 00721157ae682-8b9192e8ff0mr81466607b3.62.1798602464616; Tue, 29
 Dec 2026 19:47:44 -0800 (PST)
Date: Tue, 29 Dec 2026 22:46:40 -0500
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230034743.1481558-1-willemb@google.com>
Subject: [PATCH net] ieee802154: 6lowpan: avoid read beyond tail on PF_PACKET sends
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	linux-wpan@vger.kernel.org, Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

Validate the IPv6 network header length in lowpan_xmit() with
pskb_may_pull(), instead of repurposing hard_header_len.

This matches the behavior of net/bluetooth/6lowpan.c and other L3 devices
with hard_header_len == 0, such as ip6_tunnel, sit, and gtp.

Commit 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom") moved
802.15.4 MAC headroom into needed_headroom. And repurposed hard_header_len
as sizeof(struct ipv6hdr) to make AF_PACKET SOCK_RAW reject frames shorter
than an IPv6 header.

The non-standard hard_header_len makes AF_PACKET set skb->network_header
40 bytes beyond the IPv6 header. Which makes lowpan_header_compress() read
ipv6_hdr(skb) past skb->tail on 40-to-79-byte frames (and wrong payload
bytes on larger frames).

Discovered by Sashiko review; tested over mac802154_hwsim with AF_PACKET.

Fixes: 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom")
Signed-off-by: Willem de Bruijn <willemb@google.com>

---

This issue was discovered in the process of removing dev_validate_header()
and min_header_len in [1].

[1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google.com/
---
 net/ieee802154/6lowpan/core.c | 3 +--
 net/ieee802154/6lowpan/tx.c   | 3 ++-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.c
index 6a8d6852cb93..0c84614e9bb1 100644
--- a/net/ieee802154/6lowpan/core.c
+++ b/net/ieee802154/6lowpan/core.c
@@ -109,8 +109,7 @@ static const struct net_device_ops lowpan_netdev_ops = {
 static void lowpan_setup(struct net_device *ldev)
 {
 	memset(ldev->broadcast, 0xff, IEEE802154_ADDR_LEN);
-	/* We need an ipv6hdr as minimum len when calling xmit */
-	ldev->hard_header_len	= sizeof(struct ipv6hdr);
+	ldev->hard_header_len	= 0;
 	ldev->flags		= IFF_BROADCAST | IFF_MULTICAST;
 	ldev->priv_flags	|= IFF_NO_QUEUE;
 
diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
index d346e906e41e..5cf71c1e21ca 100644
--- a/net/ieee802154/6lowpan/tx.c
+++ b/net/ieee802154/6lowpan/tx.c
@@ -255,7 +255,8 @@ netdev_tx_t lowpan_xmit(struct sk_buff *skb, struct net_device *ldev)
 
 	pr_debug("package xmit\n");
 
-	if (skb->protocol != htons(ETH_P_IPV6)) {
+	if (skb->protocol != htons(ETH_P_IPV6) ||
+	    !pskb_may_pull(skb, sizeof(struct ipv6hdr))) {
 		kfree_skb(skb);
 		return NET_XMIT_DROP;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

