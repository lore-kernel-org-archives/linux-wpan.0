Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269164;
	b=4WBQ3rDSR/kUYPBGImS7T+zutC2GkEh9i6u4VjvvgfLPEbSNUf0S1NLTsu3HWUVdm/y0
	 2UiKF4u/Z1tQ4jBRzFla7WiksPKpAClM4n/tzbD7WdNTRuWn8DRY2hj0GIhNJF0iXdIfY
	 ID61U7Q5dYOJaOy26pOwq8VNpQEHkwWXLqmgKNzYKs/MUiIj/cPyNtlnmOVcEOp/ytf3C
	 /Ur/inv2OcTImPUrpEH4nC0zYTgBm3ap2UM5CinF8FRh4a3KaXPTy6LWpeIpzWyEqsOMc
	 2l/RKc4Nz3tgMv+cY8kFPdAeZZizbdN0Vwy3QJx4REdI+7irCPhJXvPH1AWejkn0mEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269164;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UZdcHNAOHTdi83h3fZf6wynIj39ThFkJ5iHvrXjoAMI=;
	b=rp7tVRwfICxZXbKd4cV3SzZMrb1reOI4mBydQbRqC+5TNvdcNDHM7iUikcv63hZ6TnC/
	 nTv6zOclhDSjyiS02nOLRw74PbUyS6Lra0WzdRC1E3cfNpzlTGaEO7+CI1ld0Y2kYAGBu
	 +DrJxsoK0RzYkn6QX1kq9v7YrYCTnPEUvowgqknwmvC/kEvRPcDmbu59B7A4cMGHBXkRM
	 qZUo7FRNc/UdIEth9oehwBJqaIV47ht6KlIYmm17VdPj8C2Fx+tHSmILKA4my6oQH5Fdx
	 Tv/veUSmSBpYPxz5NsuI7tQvJt+XuBIfF+OosynK/H1LJ2avbmjgGRU0nalzSPVwG2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgDQmlUs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91410606A331;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgDQmlUs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269164;
	b=eCFlbPCV0WX2Rv1xeqS7CNGLKB5x4fpRIjBKxmTaD5kXIB7DcnHjEb+nvpvny4RylXBB
	 ghra7Sf9G+YcIPPsha3won0pc/eZySfg7N7/WCx6bpGGXqaVD1j5lnFqBag85pwOmd7LG
	 6DYnYkJyEEOsLxQWoUa8sjT7yNfvtM/7UnUkSWF7mh/Kw63tvFl9vpCaALenn6pkrJJBP
	 bNtRoxzocLuls9Dt8kp5rSRis/AQ3DHOrBrupYwpGRWUmcqQNocb90Ie2mSwwxlDfoYQ5
	 TR/ofpjI+rWwsa3Xps4fyx7Jz5INzXQNyqKzHz9Pdrqt5BeHt4RpS59OAuc40j06X+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269164;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UZdcHNAOHTdi83h3fZf6wynIj39ThFkJ5iHvrXjoAMI=;
	b=xAbFMO5cEAqKE80LIr7M3m4u8d3WWPxileGN65OKLgVdI18JwP+P0Zui+d13IGitzVJ5
	 6Tc/RPQ9WR8DxHf4SkqnclDMjAxnIdQgZPWOXLl46viW5/Y4z1gPSQT5aOtl2pGPq8H3U
	 cCL4jdsdbHvih/WdRK7tIQW8hA0tluluGEvdz+OiuqpljCk7U03X5RAJdTpWrpRlQQVw0
	 EpKfesRX8QyKYpADGsJl/EFaorTXNoZD40r7GTyCoAYzJku7I8FoaWpbPg8DLIz8P2oiV
	 lduHpoKX1n9VupjBTKiDEaSa3t3wL5DVN5jyNKv7TUV7Y7Kmqy4OPp0s9jRv1OvA9Zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D860A1F01565;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269164;
	bh=UZdcHNAOHTdi83h3fZf6wynIj39ThFkJ5iHvrXjoAMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KgDQmlUsYtmClM6GrtrjESKnxa9UbcwtRpG8nnks9a+chVgixTFL2nR8LN3chZfqv
	 aVcZUJ+H0cnCymPPJRNh4tY2TVrn9Lp7YsraJqXC99hFvJI1RLpDS5rJFMrNtuKTuF
	 2rqHJ5LqkIizNC+BnuTelNX9dzJz4wMCls4Mu4PSyqy+542dR2bgVpEFX02rcFh5HU
	 RAnUo9rADvTQBsghf1lFqL9ukY3RSJbUE3QcGCnPNLgmPpT3Sb4vjDmBm7V7qQ0yK9
	 tI1Gvd6sZjK37yAy9D0aIx5oJrEGBk4w5z0a+v6+G59ucl8RUlkw0Ou9W7sppe4V8o
	 XRLiyMxa+NnhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6196453C88;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 17:26:01 +0000
Subject: [PATCH wpan v2 1/3] mac802154: Do not stop a device that is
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
Message-Id: <20261214-wpan-v2-1-c4688fefa57a@gmail.com>
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
In-Reply-To: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
To: alex.aring@gmail.com, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
 kuba@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269161; l=1578;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=p4bzQ13XrkUT4fLZtapIgtSaiEiVbGlx8b+omhvZudY=;
 b=+q/LNQyQlPCQaQWa6FmdsKmHF18W4N4U7tJ6uwvrOvW9sUO+/GRx5qV71eKx+06QVl1YLcdyt
 uSMN4PzAqOVCQHcmoE855tGYWhVVbfh28g8mqj4rnij6DonvNon6j1V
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


