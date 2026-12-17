Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532466;
	b=vir2Gz1aveq176OmZf4cVL+CQrdCPjP5iE1rT6khIQHFi7/PQ3M5Dr0pKIioT8/DK940
	 uqxqCWpVVnHQOegkS1+pA1PqvKO1GyedNsk9rVb97eId2c9WeodrwPLPH0Lhof1rFmPpf
	 mB7+9JkWu3cECHGZrbykOGUBvU96iSeowGJ7VWqn24yIRL6KKIwhNwEQRf9cK/IyMVoHj
	 uNzMnsOsG0tB/kaVbowSc/FfZP8Fj4MV4tfY3QwxUQ3V1hWq/1/7qRttGNpb8fnAlt8w+
	 /Pq/pz520xmiFOnHGtU/rlJ7Togz8ufFV2nebnaCcca2yIDndRBsohR6jBmad731zFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=spxOxwpIDy/rhk6XmUNMSkngkfqx+IYGswLjgUrY1p0=;
	b=ysNs9j+kdhm2tVNjNV6Jd/tvwvIiSb66gsroHtXXgAlR8PLiCssIK7pC651ScJ+URPFn
	 oW1ZH39yR9wfCgxKM27I2g4e6EHKoyLoYM84sy7zXZhh0vxqhBmZcq+ABmkPvnHxrLroF
	 xXTKTfRbjmSQBkw1xhhtUD/9imft11MizPtuEglW4N0+GPOGwyondNdMQXfFmoEwdwD3D
	 Ql85jDj8qeeO4ulau82ybATVh48JHjwSs/eH9CxLX7JvMuN26QtKlSnjpSOyxF+UUmsoU
	 YBCIp11d4yRMSFXyegIaOZYdtBGisr7phVOtDs2KDBP1ajQNy5CI9Yr+BGzEn1ttYRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZd6tdp9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9CE606A32E;
	Thu, 17 Dec 2026 18:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZd6tdp9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797532466;
	b=v3Q60EOwexmUXeQN0tuUXpY5QXjWEfmJw9o4vuVZfjoW9887DJRP7eK1AoEMIqdqNaVC
	 1gFmARyeec1ow01GS3OmGDMiCi5Qr0Yehn2FTUbmj27mDcRvRzP5B0yM7GAQdKPrsE2m0
	 odqudatF7kcAJQnNE8cyhB7mlJqz7HsnY6yWbwyJstGBbLadDFDSMDlivbNue/B/9BSMD
	 XNWUGv1inX4hZ3yvFqCA4Cs/423G0QoCrpsmu5H1mADsPpl9aRByUVXLkGq9SaO+x6lRb
	 gGagfNMP1asBbQlAZs0aeHPEcJqQy1p8gZ4NYuRcUJvm5WoreJiARr4pq3vfaQdgCIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797532466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=spxOxwpIDy/rhk6XmUNMSkngkfqx+IYGswLjgUrY1p0=;
	b=ZScNBnvxlj5kWYM+DaXxzAHPG/CuNBtMoleveCmD7PtKyFTMrCt32GgSim67c0sVFgiO
	 5u4uX1cjSXyh0mg3T2IGokygUzVza4QU+q8H4KxMGXxb1NVwI58CfMhYYaNEgfs/9OjF7
	 BSJA92VK9Va7iXeC+85e5KKV1rPSWfYx0YBQiCmL2daR8WzxQxgk7YlFF0abYt/T4vHod
	 fMM0k1TA7BlX3JF+n+gsxsCmfmDUR+8R1KteYYot7A69CHctOssmq/CPVYneISgVZ3oKD
	 ZYwKiJ+DfOxwgzsPYzsz19G87NMhn+mVZRWSz1pKZXTv4XGgyJEbeg7XzwwPBzS6CCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA1BA1F000DB;
	Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532466;
	bh=spxOxwpIDy/rhk6XmUNMSkngkfqx+IYGswLjgUrY1p0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oZd6tdp9+sAKCgplzSqt1IVQC0+6SGqEUPjhOBDw1wo1vhnS/1RwsaWw7W4JDFme2
	 LimDErcnPF1wINpPhE0ZE7uForI3OCr+RTsd5AyT8rJSmFGfQJvCVdBpXsKQk5CaU4
	 Mrx00d+iWAN4M3QO0Iu172x96hM2Us5f/8iqspgrQOCCSQFE+vGryxdLkebUzNPngO
	 MhSyRmemO5PuSc+OPf4ywOY5VNRyEl8GFDoPtFy18PWbo+wWOpgQQpQLbUncTbeemW
	 J8Q6EtPluq+Je75lzrG83pgssGeMXpbM5hDJr1St1uMHHDG0cd6Fo27rImeZ2LPQ1V
	 G+NlYJFH2PQWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4685A411FE;
	Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:34:23 +0000
Subject: [PATCH wpan v3 1/2] mac802154: Do not stop a device that is
 already stopped
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-wpan-v3-1-dd4004475a78@gmail.com>
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
In-Reply-To: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
To: miquel.raynal@bootlin.com, alex.aring@gmail.com
Cc: davem@davemloft.net, linux-wpan@vger.kernel.org, 
 michael.hennerich@analog.com, linux-kernel@vger.kernel.org, 
 pabeni@redhat.com, horms@kernel.org, kuba@kernel.org, edumazet@kernel.org, 
 netdev@vger.kernel.org, andrew+netdev@lunn.ch
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532463; l=1634;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=/dB1HTsgRREqQohdWE8ngLM6wbc8H6KReylkAHJfvaw=;
 b=hltpzsbh9t40LjjVgyS2dAZARM+3xNtxuKeRkfxKDfpX3i7tDRgjXlh+RH3oUzLZAmvIOxjFg
 yJ3nNO9T8RZCM1xn6FNVOTQ/PSxVXwyWYAdIrb95k6nnlcuXza4z7Fv
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

mac802154_scan_worker() calls drv_stop() before it looks for the next
channel. When there is no channel left, it calls
mac802154_scan_cleanup_locked(), which calls drv_stop() again and then
drv_start() once. So every scan that runs to its end stops the device
twice and starts it once.

This matters for drivers whose stop() and start() must be balanced. The
at86rf230, adf7242 and mcr20a drivers call disable_irq() in stop() and
enable_irq() in start(), so their interrupt stays disabled after the
scan. fakelb calls list_del() twice on the same entry.

local->started already records whether the device is started, but
nothing reads it. Return early from drv_stop() if the device is not
started.

Found by reading the code.

Fixes: 57588c71177f ("mac802154: Handle passive scanning")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 net/mac802154/driver-ops.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mac802154/driver-ops.h b/net/mac802154/driver-ops.h
index a7af3f0ddb3e..1f5fe1df3e10 100644
--- a/net/mac802154/driver-ops.h
+++ b/net/mac802154/driver-ops.h
@@ -216,6 +216,10 @@ static inline void drv_stop(struct ieee802154_local *local)
 {
 	might_sleep();
 
+	/* The scan code may stop a device that is already stopped */
+	if (!local->started)
+		return;
+
 	trace_802154_drv_stop(local);
 	local->ops->stop(&local->hw);
 	trace_802154_drv_return_void(local);

-- 
2.34.1


