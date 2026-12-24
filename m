Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097766;
	b=qD2u5dCSeVzBEQLXtrO/gNAamBkAwkiGJXV1pGCQ9nq88cX0vHTuCK+6E7r+f9ap3buj
	 k0kxhS+FyjTC58Vz3HuDb+kH9LFiIWfhEWDAdWzjKgbgd+a4fSOC5CaDhm6VNphsj6sdJ
	 aKx7v+yrZFXojCDAkPZCeBgtrXFWSS9Mvj4PgtnO+j3f7LmJobLJ9O/zaDHePwmuedo04
	 fXOdHqDXBQen5Rh0RmOoLz3tIUvP3Ka3GHlD1y0AuHUXRyShFmyR8o/xguWQsB7RynTB2
	 1UpSXmrAnbJnzFeDT6x/FVyXm3gpEQMkMFJWNqjftzxqfgb0FucAfGy1vObgwUEKqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097766;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MNxocs5cxgroBhg7l6RYZHtXxbsUWBqTMKhgJvREU2c=;
	b=uTUlHLn9u+ujvne0OoZf+L9n+CAA6GoWkQzEJKNa8eXdDaHhnmgffAZlcNAekSGhSNPW
	 bA17LnN2g0Vme5cgfnBEQ9t3h7q2D0c12qZECIRBnNMfGJfu8IqS2eQvR7uPAmc+nmtjK
	 LWgtda12HaOOP45ek46C8qzNLlvzYyYc0HcMq6n5RwS/88k8uLF2pC69K4Hf1zGPPFmnO
	 RKXwhrk1vX1ieXqZ/PlshMxgzeSCLpFbOK5N+gdhvhgD+RUhpn2xC0xaPfFtstpYYQ4kd
	 zm6zBzfZV1e8cBqhrDnuOu7wkv/freB7wzcKtPF5R2tY8xojnbqhxURhJA0vfCj8oEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dtfDAOf6;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6E6606A336;
	Thu, 24 Dec 2026 07:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6E6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dtfDAOf6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MN
	xocs5cxgroBhg7l6RYZHtXxbsUWBqTMKhgJvREU2c=; b=dtfDAOf6p6AYCkG0qX
	L/3+uNu5cqBr7QCD3hV9G9r+SvmsqQO3BlT7p7uokZJ9KWUyBwgzcckQWGZ79n3J
	hT3zl9vqb5bswf+upiDiJ0xH+5uGZUa56pQDFfBz0jOo0OpJc7PGpQqRQ/HUhhY7
	Ch4i7bTceOGHB7M3xe3r8PxTM=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXnydKyyxr+HNyMw--.54068S2;
	Thu, 24 Dec 2026 15:35:38 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] mac802154: enforce configured security levels on RX
Date: Thu, 24 Dec 2026 07:35:38 +0000
Message-Id: <20261224073538.1581722-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgDXnydKyyxr+HNyMw--.54068S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFWDJryDWF1UZw18WFykZrb_yoW5KFyDpF
	nIkrn8Ar1kX3ZrurnxtF4kWryrtrWkJanYyrZ3JFn5A3s8ZryUXFZ2vry2qFy7JFs3Zay5
	ZF1DGa15Cw1DGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY-eOUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwvq+Gssy0siEwAA3g

LLSEC rules must be checked before a received frame is accepted. When LLSEC
is enabled, mac802154_llsec_decrypt() currently returns early for frames
without the security-enabled bit. For protected frames, it also accepts
security levels that are absent from the configured mask.

Apply the configured level policy to unsecured frames as level zero, using
the command identifier for MAC command frames. Preserve the explicit
level-zero and exempt-device overrides, and reject protected frames whose
level is not allowed.

Review of the receive path identified both missing policy checks. A
deterministic test was added as a temporary built-in initcall in the test
kernel and called the production decrypt path. It confirmed the behavior on
the base and patched trees. The affected object builds with W=1.

Fixes: 4c14a2fb5d14 ("mac802154: add llsec decryption method")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU baseline/fixed runs with the temporary in-kernel reproducer;
no existing mac802154 selftest covers this policy path; llsec.o builds with
W=1 under allyesconfig and allmodconfig. Full-tree builds stop on unrelated
existing W=1 diagnostics outside this patch.
Verification summary: https://gist.github.com/shaos26/e9e18a386498d0d4ff5a731f3acecfa6
Reproducer source is available to maintainers; it is not in the public Gist.

net/mac802154/llsec.c |   46 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/net/mac802154/llsec.c b/net/mac802154/llsec.c
index 32565f18897e5..cb3c0cb9c2933 100644
--- a/net/mac802154/llsec.c
+++ b/net/mac802154/llsec.c
@@ -1009,14 +1009,53 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 	struct ieee802154_llsec_key_id key_id;
 	struct mac802154_llsec_device *dev;
 	struct ieee802154_llsec_seclevel seclevel;
+	u8 cmd_frame_id = 0;
 	int err;
 	__le64 dev_addr;
 	u32 frame_ctr;
 
 	if (ieee802154_hdr_peek(skb, &hdr) < 0)
 		return -EINVAL;
-	if (!hdr.fc.security_enabled)
+	if (!hdr.fc.security_enabled) {
+		/* Unsecured frames have level 0 and still need policy checks. */
+		read_lock_bh(&sec->lock);
+		if (!sec->params.enabled) {
+			read_unlock_bh(&sec->lock);
+			return 0;
+		}
+		read_unlock_bh(&sec->lock);
+
+		/* The command identifier is the first octet of an unsecured payload. */
+		if (hdr.fc.type == IEEE802154_FC_TYPE_MAC_CMD &&
+		    skb_copy_bits(skb, 0, &cmd_frame_id, sizeof(cmd_frame_id)))
+			return -EINVAL;
+
+		rcu_read_lock();
+		if (llsec_lookup_seclevel(sec, hdr.fc.type, cmd_frame_id,
+					  &seclevel) < 0) {
+			err = -EINVAL;
+			goto fail;
+		}
+
+		if (seclevel.sec_levels & BIT(IEEE802154_SCF_SECLEVEL_NONE)) {
+			rcu_read_unlock();
+			return 0;
+		}
+
+		if (!seclevel.device_override) {
+			err = -EINVAL;
+			goto fail;
+		}
+
+		dev = llsec_lookup_dev(sec, &hdr.source);
+		if (!dev || !dev->dev.seclevel_exempt) {
+			err = -EINVAL;
+			goto fail;
+		}
+
+		rcu_read_unlock();
 		return 0;
+	}
 	if (hdr.fc.version == 0)
 		return -EINVAL;
 	if (hdr.sec.level == IEEE802154_SCF_SECLEVEL_NONE)
@@ -1048,9 +1087,8 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
 		goto fail_dev;
 	}
 
-	if (!(seclevel.sec_levels & BIT(hdr.sec.level)) &&
-	    (hdr.sec.level == 0 && seclevel.device_override &&
-	     !dev->dev.seclevel_exempt)) {
+	/* Level 0 was rejected above; all other levels must match the policy. */
+	if (!(seclevel.sec_levels & BIT(hdr.sec.level))) {
 		err = -EINVAL;
 		goto fail_dev;
 	}

