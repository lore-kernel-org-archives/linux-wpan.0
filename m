Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403742;
	b=S/t4+7uwuoZK4DWC4lv2NL+sBDu4GIYGMVz+9aFSMJMgWLAh8MvD0ByQkU0I55y3djc/
	 w+MjSaagvWJxjm1okFGcxw9PLorOXOPuO9wSZPZns2VwKHGmecZuWp95znYDv1ZdpF2nb
	 TCXzqPaM6V/LxUZR5gtMhqt76AYkcS4XI8CyeDsT3SMgH2uPU0deJCXFOYH7rf7ddTSCq
	 yLoPF9XR85MypYdaK0HkLMONHjudu/AGjvIUHjvFLpsvtCbg488Evw9lwvcTW+v+XxlLP
	 5pg4hRIfYjUOIZI0XREX/DdhwPACx1SycywnqZAwHozqjX5da1H9jpT40On/sqrpXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
	b=PA1p9M4zHd59wf3dzKaompA3B1vn3fL0ozoYidxlUo3MqtVHhaERJYNODlKHrkL+f0mb
	 j6jBR7UGzRK/h0Yq4KqV0ub3QsJW2q696j0btdrS1LNyOMaItoVDeqHruAWjzJP+sy6Nw
	 Q5mWWSnzmkCNJ3BjTy4ZSVyxO4istWLSPnHAoRifPiKe2frzdS0N5TldgcAJRA5zBJaKs
	 h47pMG4BtgQttyFiQuCRGqvuhH9j9lCR/0CX/VYs4xC1n/nGxC+bfTr5lLPVuU0CXG22k
	 tZzlwnTJO6h7loMoc7HzV0/2FPEHeW5pFhm3HRBrR0SNuAKT3OxB767rawQdEWnmmAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE15C606A320
	for <linux-wpan@vger.kernel.org>; Wed, 16 Dec 2026 06:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE15C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1t+iJCI
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1387104eec.1
        for <linux-wpan@vger.kernel.org>; Tue, 15 Dec 2026 22:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403741; x=1798008541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=m1t+iJCIFn7lMRtkofB1WsUM1o5j7+FZCxfuTwt5EkU9IfLoHO5R2vCYgofSX/p6RZ
         F1CTRJGedSMChR5mPrP9PL4aFnc87xTwcsodbHb6uzub6hTXg6PbN/ADT7aTcDKaMJXf
         yegpQWO8G3bm/jvdLdDvHHFr7SpCO3uPrU5U4NyNdyFluGxGhTmwr7vb7ueWBhunMlHn
         7IRBcv1OYCgwWr7azop85P9SKzx/DEK1poePk23UbCfaHnof4aydE+s/BTweCyrLOIML
         W5tsU1PojWvdV9eqsAqyT1t4WW+2fZiZ7PrOkGsT0NzhBPxll3rdO6+67Ytj6/kHNga3
         KP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403741; x=1798008541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCF1ws+ybXWIMRHI+2QxzrU17OLuNfphogzN+kCQvdw=;
        b=S5/sgxTQlQa2W1lcGpD1QGl8EQnu4/0d0CymRGF0tcu1aAuw9eSyM8nwI9nCxIaDbB
         0basVZjh5cLJMJVsNy5B7iypmK2XjwPOZj1ANhIisz8/MavHPk4OvkUVrezVAxqI+hmI
         JO4l8pU7JnHOgejMj7rt/EI84X9PcKrygOKgpZBnYo1HiEnlDHPvbe6gO/0qft+uwa6r
         S8OAy/0UKRKUp45ldMxyme8dkB3Y4l5YZXhm02ccAWfY8ROJio39sZwpXwWYv0Aep2OK
         ysvV7joa2/4F9HueTRJxpKtGsvRvzwRkpAS/UWEF9YI7NncceyaiAd9eqhDv8ZwTk8tI
         4yPw==
X-Forwarded-Encrypted: i=1; AL+hErFKHrjxtjLTmmT/Wl5yGp3izEsE+H3pma0WGsCn+0Eh1P1uTyRUK5c5oQw8dQ65OC1ISgq3vds/9MOI@vger.kernel.org
X-Gm-Message-State: AB4q+uFlAXjeQIScFVka8zR8QPkfyjZGLHw7X51CLGg1Lyumpn54TNH4
	VYfzHjMncLbTTMzPu95iQwSvsMNVXillXrhxWOeP3+nWZ8f2coY7bjrX
X-Gm-Gg: AZFdTZf8BkPYq6HIpr4dr+M4CAXn0lWIMoAPyFXI8fsob7Ty3KrFVAoG7zetxsicYoG
	K3hCt6AAzvPO/Q3JUMJupC7U6KE+R+jZnxFSrK3bithG2SBnFjiirIK7Ivo/8jk4G1semXLwb0P
	6ioN590ZJF2EdB+58HkuRikA1dKQx/Lo5xFDKTt24sTpXZyWSLKnI7xnSLhIJW9m8lzQ/aQnH+7
	qXZRHLcZbqcvu0JbzhQElqVIIWuvCZyMlfFQOHSC5dIQqhYqe5iaKKYvv0mdUhoNuquvy3T6gK7
	sw0jTt8C17ZdP7gp1VdnrsJfmzlwLWKEKdEc+YsAjCkvPA/NdY7/SaObN0+RiZWrCZiOk001PbD
	vPRCs/7fkKUPO1UWxFmY2xcyKJP+F54StkikbVHcRxFu0abBZRTE5hasETsT4kbvhq+gy9z33K+
	i5n6LJuZIrPEgbDRj9a6imMUmU4r5kaaHHjGV6Sxws32jyIeefMAIMGPOzY7p8J4GE5tXa2sqXP
	iZO/olufUzteO7KHB2gZeJyIL6zXVhqn/cVWlKHgCE0SgFR4nNHIxqBQMgxoNtDvIdUTOqsFRfG
	RCGdFtse3c/9NhnTh/iSUvpo7wCGVvtCQeSSusF5MueerPUOEb/LpUv6EK+rl8Wo5fEfcneDebK
	TkA==
X-Received: by 2002:a05:7300:e42f:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a5769b4aamr1652602eec.19.1797403740834;
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm4918874eec.19.2026.12.15.22.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:49:00 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net] ieee802154: read the socket state under the socket lock in dgram_sendmsg()
Date: Wed, 16 Dec 2026 06:48:49 +0000
Message-ID: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dgram_bind(), dgram_connect(), dgram_disconnect() and
dgram_setsockopt() change the state of a datagram socket under
lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
reports the race with dgram_bind():

  BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg

  read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
   dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
  ...
  read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
   dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
  ...
  value changed: 0x0007 -> 0x0006

dgram_bind() clears bound, changes src_addr and then sets bound again.
This affects a dgram_sendmsg() running at the same time in two ways:

 - If it reads bound while bound is cleared, it sends the frame through
   the first IEEE 802.15.4 device instead of the bound one.
 - It reads bound and src_addr twice, once to look up the device and
   once to build the frame header. A bind between the two reads sends
   the frame on the old device with the new source address.

READ_ONCE() is not enough here: bound and the flags are bitfields, and
src_addr is a structure that has to match bound. Take the socket lock
in dgram_sendmsg() while it copies the socket state into local
variables, and release it before the device lookup and the skb
allocation.

Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
Reported-by: syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ea5147c96f50d27d3f96
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is still in moderation and has no reproducer. Tested
in QEMU with the KCSAN config from the report and a small program: one
datagram socket is bound in turn to the extended addresses of the two
mac802154_hwsim radios, while two other threads send on it. Only races
between dgram_bind() and dgram_sendmsg() were reported.
  without this patch: 1360 reports of this race in 300 s
  with this patch:    none in 300 s (39 million binds, 8 million sends)

The receive path, ieee802154_match_sock(), also reads bound and
src_addr without the socket lock. This patch does not change it.

AI tools assisted with the analysis, the code and the changelog.

 net/ieee802154/socket.c |   37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/net/ieee802154/socket.c b/net/ieee802154/socket.c
index 362457d..c5c1c7a 100644
--- a/net/ieee802154/socket.c
+++ b/net/ieee802154/socket.c
@@ -615,8 +615,10 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 	struct sk_buff *skb;
 	struct ieee802154_mac_cb *cb;
 	struct dgram_sock *ro = dgram_sk(sk);
-	struct ieee802154_addr dst_addr;
+	struct ieee802154_addr dst_addr, src_addr;
 	DECLARE_SOCKADDR(struct sockaddr_ieee802154*, daddr, msg->msg_name);
+	bool connected, bound, want_ack, secen, secen_override, seclevel_override;
+	u8 seclevel;
 	int hlen, tlen;
 	int err;
 
@@ -625,8 +627,20 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 		return -EOPNOTSUPP;
 	}
 
+	lock_sock(sk);
+	connected = ro->connected;
+	dst_addr = ro->dst_addr;
+	bound = ro->bound;
+	src_addr = ro->src_addr;
+	want_ack = ro->want_ack;
+	secen = ro->secen;
+	secen_override = ro->secen_override;
+	seclevel = ro->seclevel;
+	seclevel_override = ro->seclevel_override;
+	release_sock(sk);
+
 	if (msg->msg_name) {
-		if (ro->connected)
+		if (connected)
 			return -EISCONN;
 		if (msg->msg_namelen < IEEE802154_MIN_NAMELEN)
 			return -EINVAL;
@@ -635,15 +649,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			return err;
 		ieee802154_addr_from_sa(&dst_addr, &daddr->addr);
 	} else {
-		if (!ro->connected)
+		if (!connected)
 			return -EDESTADDRREQ;
-		dst_addr = ro->dst_addr;
 	}
 
-	if (!ro->bound)
+	if (!bound)
 		dev = dev_getfirstbyhwtype(sock_net(sk), ARPHRD_IEEE802154);
 	else
-		dev = ieee802154_get_dev(sock_net(sk), &ro->src_addr);
+		dev = ieee802154_get_dev(sock_net(sk), &src_addr);
 
 	if (!dev) {
 		pr_debug("no dev\n");
@@ -673,14 +686,14 @@ static int dgram_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	cb = mac_cb_init(skb);
 	cb->type = IEEE802154_FC_TYPE_DATA;
-	cb->ackreq = ro->want_ack;
-	cb->secen = ro->secen;
-	cb->secen_override = ro->secen_override;
-	cb->seclevel = ro->seclevel;
-	cb->seclevel_override = ro->seclevel_override;
+	cb->ackreq = want_ack;
+	cb->secen = secen;
+	cb->secen_override = secen_override;
+	cb->seclevel = seclevel;
+	cb->seclevel_override = seclevel_override;
 
 	err = wpan_dev_hard_header(skb, dev, &dst_addr,
-				   ro->bound ? &ro->src_addr : NULL, size);
+				   bound ? &src_addr : NULL, size);
 	if (err < 0)
 		goto out_skb;
 
-- 
2.53.0

