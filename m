Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047441;
	b=dr70kqpxE4KspZERnHvhZMnsFwSNeX5EPS9QoUI9+pRzDCmiZoMV+eIlDcqJ/9mFFeRC
	 BYuKWjjr+xd01UpQEszQYYgLKpHpMz4T0kln5Qj9XUZMQu7Ebohbjpt++4PQ5o7HMPoyL
	 W+HNtXnd0NCbafWCooMhAECarcxllCeIxiyQu8aGlkm4sjpaBVaWUIuiuDUuo0K2veamd
	 y6Th/Q4NZmP5qv5v7m5x7jK79V5GGYBaokXKc5wal8xLns2Vpci7+01F25UrBqFq3atmg
	 v/KtZRK6epRN+LAe4GB+MjNZjp/aXN4SdJx8u56XXmhyYCNNrtBK8oIfNHc3RRh3olg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047441;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UDVg3jfxCISQgUIA5Q9WQ72q7G4PujAg7sd1z66FkYw=;
	b=RSw4s4oEq/QvwcNkAFOmaTdPmNB6Ru4q4hrnPuyKNgRQlZxVnnP3muDddUiqL4vecrps
	 0xyGwiJY1jyiCrPz9KKgXK5uqTNiPtQQnyKAWhj7yXJRBlzjscQp2CNkAC5UXShtCHkZ5
	 xVoD1bOGpI1T8btn+VfLSyBZc2sJYBSrEiJ8KdKULQ6wuVvKSuMA+pjb5S86I8GaZ1hYo
	 YhttIIF0JrY7DtmFbHZFwavNKjgVNfVNBXGHp2Va9xMyLO1fvLAsXLr/f+GjxJEi1MYsj
	 NIxvSd0RK3RkSf/kE7GIdr79uEDZDjhYsnfabDLOkOM07Fe23E6ddNHq2lEwv6CaROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AebxNklF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D90606A327;
	Mon, 30 Nov 2026 14:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AebxNklF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BB51F0089A;
	Mon, 30 Nov 2026 14:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047440;
	bh=UDVg3jfxCISQgUIA5Q9WQ72q7G4PujAg7sd1z66FkYw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AebxNklFzeDIos3/M1R43QPJRBkUSNNk0BdEWGZ4e0sz2V98rsOE0NGoq0374olkh
	 F/7SN1PWVkq1gDZI0RIjPcOkG1/4wXjeGOdhdjurqMc4UUiV0hGEG5kAof25cG9Jhw
	 SqfV0hGcUrR2pgN2J8IThq5aSsP76piEVxc/du63NWf9ikPcnVdwNPjdPhUDJ6+cwY
	 mdQWD/Ym9CMvGays+74y3YUUz09Wh7eETcSr9Wxu2r9LZoJPj9Y0ap4HLKbYyJ0av8
	 JiP/3ksqUvebXMnyqMfHw7dXpU9jpe0Sfb8D6ptf4Px1gQQXI7Yo5tQggSb0PRMqYY
	 tHd3ye+Ldmvkw==
Subject:
 Re: [PATCH net v2 1/2] mac802154: free the skb when MLME TX is rejected
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: miquel.raynal@bootlin.com, alex.aring@gmail.com, stefan@datenfreihafen.org,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org, kuba@kernel.org
Date: Mon, 30 Nov 2026 14:03:59 +0000
Message-ID: <179604743967.3146.9395968096525674183@kernel.org>
In-Reply-To: <179595738440.2351517.6900122072700162037@proton.me>
References: <179595738440.2351517.6900122072700162037@proton.me>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This commit was applied with its mbox headers left in.

--

mac802154: free the skb when MLME TX is rejected

This commit makes ieee802154_mlme_tx_locked() free the skb on its two
early -ENETDOWN return paths. Callers expect the function to consume the
skb, so it was leaked on both paths before this change.

Link: https://lore.kernel.org/linux-wpan/179370015236.488856.9062135405491525675@kernel.org/

> mac802154: free the skb when MLME TX is rejected
>
> >>From 0fb563b521939707808b720d3e5801b3370c97f2 Mon Sep 17 00:00:00 2001
> From: Lee Keon-Hyeong <leegun25@proton.me>
> Date: Fri, 27 Nov 2026 11:42:37 +0900
> Subject: [PATCH net v2 1/2] mac802154: free the skb when MLME TX is rejected

[Severity: Low]
This isn't a bug, but it looks like the mbox headers were left in when the
patch was applied. The commit body still begins with the escaped ">>From"
separator, then the in-body From:, Date: and Subject: lines.

Because the ">>From" line comes first, the in-body From: was not parsed.
The recorded author is the bare address:

  Author: leegun25@proton.me <leegun25@proton.me>

That doesn't match the trailer:

  Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>

Could these header lines be stripped, and the author reset to
"Lee Keon-Hyeong <leegun25@proton.me>", before the patch is applied?
checkpatch reports this as a From:/Signed-off-by: mismatch.

The companion patch, "mac802154: fix locking for association response
TX", appears to have the same problem.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179595738440.2351517.6900122072700162037%40proton.me
