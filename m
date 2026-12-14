Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269164;
	b=CK/GN6KzFcAzW0IvwgYTOZ9BrGIKsgkYCoDan4j6fTYepIdHTr4Sz9YmX2jAlQZf2Ctt
	 NZUekvri8PeKKBZ+C5bS3oscW9QpXAL9+/fUpbHqfIQFbODg+5Z2s4KiFzECUQAfmiNSm
	 dIhk3tzx7CXcfuymcLd0DeH+EHovmh0+UkC5UzD9WnFDlZkMUS1Ki6LleX+03opUglMOy
	 pI9PxXYIZ58baC0H95647NjO5v2tFbnRmKQ2tBIrtNZUrlJybRLS5R05I8hO5f0DYR9rh
	 UNgdz1XnXRZBJn8WuSZFoIPhq89mAuNFpt3bA6ZASRrOXnIOaCdinlnJIHl3gftcDcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269164;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vH32Bm+ehSjZ3sjlxIKvJeH+dqEiK8i66pKuMAq1Zm0=;
	b=DzgeA9qtkmzGyJB6GAqmn6BK2grWc5GeaZe2Q+Kywgoz418X9AB7DYcXrBhw1gGqmJr7
	 IUep1UPnEXsFNXPzL+Gh8hBS7di1hduJqi3Y6q0DN0qiVOkwaM8jtrnWFa/82ARWWHlJI
	 zk0Hf6CZ/UJvqX57y7lazu553vRkYbNI+dpCTOunPm3eMqvFY3T8WeCKLCae3gR+0y3Qn
	 VPsP0P7qjljFsJoQkMRYCblAOWWUEaAEGhFZHP94CiHFRcm1o2AhwWcAu9da3JQWA+TzH
	 QyWoGu4UR2XAbcJ2AG3EqPsslrPCNye0K35cfCruZh7G2/r7i+pjkUQ3+w2LzR+uG3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxUy3MaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F59E606A329;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxUy3MaB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269164;
	b=LMLXn3Afas7blX9oHqZLsBqh9/yYFSRBooQlh8vWheo4WfNHMDlk5AznDL6XMuY9UvaU
	 IZNckm3TzUkOVI5G5n7O0ViWmAVcdZuSiyYna/66Ce13sv/ljwdEJ55yLtEkjLSQhJlgH
	 nt3s2qheaY9G4x7etVHrdx+UjftjlssU0b07ISURSbImqt/KbLD/yTSW42U0SQo9Cahsl
	 Jl4chgFHImDvAotLivaP43qrGP2F+pRgFABTjxnBg9ZGyhiBfEWouNzlcNbou5NUJ+oJE
	 Px2sIw0Oreohe1SfYGvkbq0wVFvuNB5CMsBJMGHOr/ShCKc7tgzfBvF/qsW8JuQkJYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269164;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vH32Bm+ehSjZ3sjlxIKvJeH+dqEiK8i66pKuMAq1Zm0=;
	b=rI/7P4b4TtVfF0h9/BIFfhXb3MYsSw7vN+ctGutH1QoN8vO/n3OANmZ+eRqusEnPSTG+
	 6A81SUdiNFl1jsYW20CgS4p9gmByTtgYm4tNZ2QxcrszgLFmLZQ3sReoidtn+E4fqXMev
	 bUIG4ecT9s1yyif40eW93xyLKCjKo2CLuNG8UcYQLZxMzwjIMqahwjp4h1h1EkTmQ3Z38
	 /SPEpgIzGEmGRgByvnOWlggN+lF/3148EgM8SXqVZDZWRR/I6kjYi97hhktQ81LtlmBq5
	 s7h3bg44WAtAv8VyiOwAndBwlO9Dj7jTqmUxHtCSlkvNrtYpxIHulFZAfZbqtFgyXrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDA3C1F0156D;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269164;
	bh=vH32Bm+ehSjZ3sjlxIKvJeH+dqEiK8i66pKuMAq1Zm0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hxUy3MaBtP01JlaL9tBOWK14ilsE9bhsJmjw4TjkYipmk/lop+mVH1J5BlLbysfaI
	 26+53/9e2bBheSa2rlXPk3vEQYDWtzFA9RtLWB+OHUUa2zfF/7ZtWt3KaGTPlWho4L
	 Qct9czgl4X1NCVVnaT8qUfERq5dX/6dH51PmfA47TtpmPLnPJEQ92n6jpvdRhUieg4
	 krVmImBmyER+zfPkX1oe879HSqcqKBRsNn3KKFrOzh3gNxMtvr7nSM9X2n0JfdgAM/
	 1Sz9IlrEkDhZ+HXX9f9Qa2tnFyq0DZjsf0SzWx+5Cr6VYyFGPIdTnb8jWqVRKcgTH+
	 A27HpWa181h3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AFEB53C8D;
	Mon, 14 Dec 2026 17:26:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH wpan v2 0/3] mac802154: Keep starting and stopping the
 device balanced
Date: Mon, 14 Dec 2026 17:26:00 +0000
Message-Id: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKgmIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3fKCxDxdY9NkyzQjw8Q0c6MUJaDSgqLUtMwKsDHRSiAVSrEQ0eL
 SpKzU5BKQCUq1tQAcaXAZbgAAAA==
X-Change-ID: 20261214-wpan-35c9f21af72d
To: alex.aring@gmail.com, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
 michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
 kuba@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269161; l=2192;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=+QgGOG/bjvHKKs2S6MDS4KGlLCo4uEU95kqcKXy8arc=;
 b=ePPbE7gUWiwO/kO28W2fo6A3yACyqoOZQFmcndpn/NF1h/gIG6mGCUtMQfeU5RVBrHUxFJqd3
 yDOuZboCDGQAGQV6ekNGfJM21al5B9Fj/QOTSnGweaVY70z5YVcGqlB
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

Several drivers enable their interrupt in start() and disable it in
stop(). mac802154 does not always call the two in pairs, and then the
interrupt stays disabled or is enabled twice:

 - a scan that runs to its end stops the device twice (patch 1);
 - a failed start() is not undone when the interface is opened
   (patch 2);
 - aborting a scan can run at the same time as the scan worker
   (patch 3).

v1 tried to handle this in adf7242 and mcr20a alone. Review showed that
the repeated stop() comes from the core, and that the check added to
mcr20a_stop() could lead to a second enable_irq() when a scan is
aborted. v2 fixes these parts in the core.

Tested in QEMU with mac802154_hwsim. For the test I changed hwsim to
count enables and disables as a driver with an interrupt would, and to
fail or delay start() and stop() on request. Without the series, the
count is wrong after a full scan, after a failed open, and after some
aborted scans. With the series, it is right in all of these cases, and
lockdep and KASAN report nothing. This covers the core changes. The
changes to at86rf230, adf7242 and mcr20a are only compile tested,
because I don't have the hardware.

Changes in v2:
- Fix the repeated stop() in the core instead of adding a check to each
  driver.
- Keep the cleanup after a failed start() in the drivers, do the same
  for at86rf230, and tell the core that the device is not started.
- Add patch 3 for the race between the scan worker and an abort.
- Link to v1: https://lore.kernel.org/linux-wpan/20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com/

---
Suyuan Wang (3):
      mac802154: Do not stop a device that is already stopped
      mac802154: Fix the cleanup after a failed start
      mac802154: Hold the RTNL while the scan worker restarts the device

 drivers/net/ieee802154/adf7242.c   | 10 +++++++++-
 drivers/net/ieee802154/at86rf230.c |  7 ++++++-
 drivers/net/ieee802154/mcr20a.c    |  8 ++++++--
 include/net/mac802154.h            |  2 ++
 net/mac802154/driver-ops.h         |  8 ++++++++
 net/mac802154/scan.c               | 19 ++++++++++++++-----
 6 files changed, 45 insertions(+), 9 deletions(-)


