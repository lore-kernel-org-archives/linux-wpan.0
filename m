Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532466;
	b=pxwguJhEiqLEoKCnx/EDTD5Wv7hSYCJuxvTlxEOStTxUbCyeJudAH/UtBKD84YLW2BBS
	 2kor/Az2W21W1lvun7SUsCkrK3KHJFwjWoyyRFDlaVeGx4DSWQKoPL7eozA3DqnHiexoo
	 /KmM/rULBaYI5r3fLrMz2rmO3FLvzHOaPsN/0hIk6PsI6sGtFgTfUPsp2kZZ1XdzJisiX
	 cE5UHxL/l2e3wwFC0TQPQb3YZiV2DENU6a7m5eYZolEAoEU37okSCJc18SpItnI9wb4QZ
	 JZT4MoGDzP4YT9YLG+8/EOjCLgkhWM0xW1h4x3vD7jdlFx9TuVGFrYZjjKw0Bo9GA6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532466;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SMqrRTi49xuehU1LYash9F/9L8szNxuH653rPNWV9KY=;
	b=cwwNXup30fR4T3b866qhgNdsuB/2bNM8o39JZ+0eEwCYtkg17POhWr7C+PbnBK+Y0//N
	 f/mIoqyqPYMHZJ0oTHQ+6xYlGqySRMC5/Sg/t3L1Pg6RJN4Hwq6DLx6IaezgURpfMspj4
	 1njYcOmh0CRq47Xe72daNVckPpwd45TtnsTUthGPmlzcP+/2hNgfvGMG5kRRGhlK5GLGm
	 EkdVAyDY/EljAT5facrd1bapXPmywBjpb9gH3SMVZ/HwtIrKWOXXYhKCNTFN28+6Wmw9o
	 F+XDBIL2MFtwG5PiN2xAk3ie84wHwAnER1CeRt5n9RrRKM9j6Tc50JKbOawDad57IbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PIZz/Zg8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9587606A31D;
	Thu, 17 Dec 2026 18:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIZz/Zg8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797532466;
	b=LfWH+6/GwO69/KEtH4gZXTa1OxbGDWEV4mm4tTJImYThPX9+6KANXgcV9cEmPZ2wi1mp
	 +uL4TRHNtD4AAGY3PbckVWecwnF9Xm2ZsnDdzB1uq+pCpLp6KP3SA4U0/b/C4lkC+CZQ/
	 d9l9s4JwG4SK3GBWxaDw66BId2KDy4ryC6jU6VA6oocWxfY0vBN/r5OXN2U0kHtbd5q9b
	 Tf5tn4oyuDQxfuPrMq+OBYmr7uALKkJHRsjZ3OSwqapQse0A/BqZzK08ciP/7epQOiLL+
	 safFuQp0LZRtL3s3OPzfbE+f1yf+0xwxL2Lh7YzR7BsaG8mnE8aSfnVU0xNjcgpXJhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797532466;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SMqrRTi49xuehU1LYash9F/9L8szNxuH653rPNWV9KY=;
	b=o+d01u7Ahj9UlJAurfei9UQ17CLcsj7wD49C/zHovP4H1/QZOCL3YtzalqwFxfw/623q
	 Ue7vo8zW3MnzKfKdnHqNOYcpAbvkmE8K9PXzm8G5GyLXdQLHWIfrgaHp5JeI9dVfyrTYh
	 0W+nGy38PrmA8vc67GNSddWTmy5yAdX1qKyu2OQwo6l15+fNhOomFQKB6+0hVUc59lof1
	 lvrLrESjyXL4ZCvrKtxXmS9iJDayM8ofr5xe3EsOS+S8g7ysfVoCuCx2n2GDAhfaAx7tK
	 VnHjZcd1c3I34I2prgdMzfW9pGNyVw49a8IQexXT+X5kDVSieSZvlC3eVbr5pUC60Ug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A97131F000D9;
	Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532466;
	bh=SMqrRTi49xuehU1LYash9F/9L8szNxuH653rPNWV9KY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PIZz/Zg8DIN3FNoaZToflRsfckao3/XNN6xn4lfL/qt1IC8iZCeE8Ogi6HKz/iLgn
	 AOkR5iVaMmqiSxU/xlDsJuy4LSOVI9DxqEithQ0Tx92XNI9+lwYHeC6uNUmFLHQxKM
	 fm/9Z5eBbfwKqI4+TXTVWx2Euq8DrlrwRX9FnJ6FyV0mLkqX2obssqN+fdc5WFflsp
	 QfQGP1ogNelbjKlQ6Z69vS2rWZ37kYbAxVtcJAtHgIdtqZXVRFgRznjmFs3vmD7Egs
	 xkUa93nywExAhCKwfT1IZMkMS2goizAMhTQ+jmapSLR+xQQd9wetajQLsVsRZ1SBd0
	 k/0GNCdTxYvgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08371411F4;
	Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH wpan v3 0/2] mac802154: Keep starting and stopping the
 device balanced
Date: Thu, 17 Dec 2026 18:34:22 +0000
Message-Id: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAC8rJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3fKCxDxdS+OkFAND01RzY3MDJaDSgqLUtMwKsDHRSiAVSrEQ0eL
 SpKzU5BKQCUq1tQAANJo/bgAAAA==
X-Change-ID: 20261217-wpan-93bd015e7370
To: miquel.raynal@bootlin.com, alex.aring@gmail.com
Cc: davem@davemloft.net, linux-wpan@vger.kernel.org, 
 michael.hennerich@analog.com, linux-kernel@vger.kernel.org, 
 pabeni@redhat.com, horms@kernel.org, kuba@kernel.org, edumazet@kernel.org, 
 netdev@vger.kernel.org, andrew+netdev@lunn.ch
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532463; l=2060;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Ncy9JLx1wLMXzrXGqXV8apXIT7w8vYxhO39lfbltc4k=;
 b=C+HQtn9rSouhbX1LR6nD8mMx1t1b/SD+dbstGgkWlkHHM1ZoLi744NQVi4jmFzqoDmj8jnyVl
 tAFj2So0FQHAbp0OBsTb740zjDjgv2W6OKgp69fUrpf6AGcXl9LdapX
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
   (patch 2).

Tested in QEMU with mac802154_hwsim. For the test I changed hwsim to
count enables and disables as a driver with an interrupt would, and to
fail start() on request. Without the series, the count is wrong after
a full scan and after a failed open. With the series, it is right in
both cases, and lockdep and KASAN report nothing. The changes to
at86rf230, adf7242 and mcr20a are only compile tested, because I don't
have the hardware.

Aborting a scan while the scan worker restarts the device can still
leave the count wrong. v2 tried to fix that by holding the RTNL in the
worker, but that is not the right approach, so it is dropped here.

Changes in v3:
- Drop patch 3 (Miquel).
- Add Miquel's Reviewed-by to patches 1 and 2.
- Rebase on next-20261211.
- Link to v2: https://lore.kernel.org/linux-wpan/20261214-wpan-v2-0-c4688fefa57a@gmail.com/

Changes in v2:
- Fix the repeated stop() in the core instead of adding a check to each
  driver.
- Keep the cleanup after a failed start() in the drivers, do the same
  for at86rf230, and tell the core that the device is not started.
- Add patch 3 for the race between the scan worker and an abort.
- Link to v1: https://lore.kernel.org/linux-wpan/20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com/

---
Suyuan Wang (2):
      mac802154: Do not stop a device that is already stopped
      mac802154: Fix the cleanup after a failed start

 drivers/net/ieee802154/adf7242.c   | 10 +++++++++-
 drivers/net/ieee802154/at86rf230.c |  7 ++++++-
 drivers/net/ieee802154/mcr20a.c    |  8 ++++++--
 include/net/mac802154.h            |  2 ++
 net/mac802154/driver-ops.h         |  8 ++++++++
 5 files changed, 31 insertions(+), 4 deletions(-)


