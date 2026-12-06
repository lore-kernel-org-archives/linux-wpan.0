Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544120;
	b=0ZvVBUvj+TDNHxLLCSIWuhqDjYjiYXPBbJdF9V9XK/svRuLIE8vJ2LxpRQ1/LxRDNbej
	 rojkg+BSZ19z/yYQZM2INSYRUv8bDBU9XDmIPw5GEL6Xzguujus0UeHHgcuqCojKxAIRg
	 JemaiKiF3IFc4TXd8L6AODnyxSxGGi0ezvgIEm0VD3UsAWBo1wlW8F68BqjcXGAkV6Xj2
	 OchpYQQg8WA+3dJJaxHYgmLLGKtgItC3JQ0aW6Vi4oTeYAqJyBpfVAzbv1ciA9vO8NL78
	 mqeGk7V44uDA05qV8lWu8jthLpfY3W8snK/TG6cbcN0b6PWAbCJZXGqHbBLvGLtSn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NuzQcjQpvgXrXhLoINptnPfmwZDF3449vXOo14ZxEyc=;
	b=wePZcDkAi5QltiePYKoH3W8EBZIF5wVQY9SfaNcweL2lwszO57vYSjxAZBTqkFGeeE+h
	 spkHXlV4PftV1vyPYfy1Ja74Pz0AwLJ5Mt6Yj26tlD0/KiVTrIHG13YHEYkNtdPRPxWh3
	 PlDtA80QwmpnfW7uDR58hGNjBzI1MytbWGFJLpf8+h9VHFOu2HOSpGuvIjJR4HHKPr1yH
	 rLTVZ5yiBLp8wweC3843CXYcsVCwSTN2BCZJN1mqXB19bDpuap4huj3Z77pRIleAi7GAI
	 nmtPjU2bgKkjzBHC9bAnKnIB3R96Hprb+5+IBKMrDR/OmO5HTK9CKX6PRu0i51B+eOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY6ziIzn;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D157A606A31F
	for <linux-wpan@vger.kernel.org>; Sun,  6 Dec 2026 08:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D157A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY6ziIzn
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3409968eec.1
        for <linux-wpan@vger.kernel.org>; Sun, 06 Dec 2026 00:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544119; x=1797148919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuzQcjQpvgXrXhLoINptnPfmwZDF3449vXOo14ZxEyc=;
        b=BY6ziIzn55X1dkeQwj7H6Wt8fiOFynjHAeEOoxGNYV5kvC1hBvwfNMrSAE69FA4VGY
         k5zOljm2CZxjlOpipm6RVhodjwu0gRvoUS07gnTs+N6MN2S2BeoCQv8VfRTVuMFbgmnv
         GMFzod5zHB8bokBJE9BBBH823q4G/mxRATNgZV/lTLTXgOTqLFais1PzcRj3XnWG5ijY
         ez5pOOaKnszLNQBKy3PFe7utp5s/pypBonPNV7ESreo+88yJ1SclnUz4Akhat8e1rPne
         bN6wW1hWm/veRFdrJMJ+rRPK5UpL45F3Ek0YD77LjpUcifsq/SLT1u/44wSjG6xlueOY
         aHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544119; x=1797148919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuzQcjQpvgXrXhLoINptnPfmwZDF3449vXOo14ZxEyc=;
        b=t8kBzNb8X/Zd41dd/jIFPmWipPlWGF6Wo+h6XRTB/XtbL4tV/lt3bKy8aBOxQCiFW6
         OutijRfXf3FDhnzjK0FcBamKSYrqbrdXCw97roup0diVybQPLKHqlVzUjVt/m8apmEZs
         arBCRdCp0jOVabpjnIPp/MqBVQ3Mk+fr8hVF+OV1a6r4BPZtVZsmqiaJK9ReVUsD3ruZ
         l1teqZapWOe6E1FupDRk/7lD5LNCfqHoENCo7+xvVoIwyYrl/IwyAOy2yPGJq8NEVQJa
         mv9nwpGyr7ME6a9O4u0LIBN82i8haZ5D35aAnDlZR3ByEM3b9xZCfiDpiXbQNMrMsxrf
         4vPQ==
X-Gm-Message-State: AB4q+uGWn4NYrvE18GkIpqQAF8r1tDKfHcXyyiMwqD6oL/h9ulm7fIx7
	5AdE487lw1QVSlahLjYWnNw1Y7vY0gqfh2T/4RPm5+/7h0P0rWHOU2EyBbMpUizoEHkfRg==
X-Gm-Gg: AZFdTZfibEx5Fwuw71XfjZH6wlYmPZLu2uJ3bT8KnSm8zdR4PXBX8VPXkglhlx/5jCx
	/VVUYLeowCZRvb4B9FCOlNMhmT9Q9bA92hLF01g9W7POuJu/do+3O9eGpv2uPuXwEB7MH5DUdfw
	EmirEX8rgG+ONiszG9sH8MOi+VBhroghk6qv62ik54Innt3bb/ZGnLJHcDbobg+0VEM1TFRbEOJ
	9TjBtu0nFm3ucCtpsqWX0LUYcoYQ+Wz/VTKztJe0/f7d+hRZh2L7YK5d13/fh5FwocUMAF53vgf
	lPX4mv8iJ4dBLT9bifLhwJ3dDdlW2dhYWYEZFqyhK7C3HQnjFq5oevxUjJI5aP9z9I+lZd82zrx
	FcksabRK7KqllvgigtNb+W22r8gs+CuIfBRhUo0TAXpgEAWGiYQ4U3KGqdoPVVOSkfrUIf1CMUE
	rONocrP8bTBfEE4hJFhGbnQvXHEb4+PRfttQG77aXfhWxe3om3nOCvTiv1hbbkCNjtXxF+4s75T
	gVItZ8vEZpfBSAa+OIQgpnZIbp16GnioJd0TdHNDcyp7ksYdfn3fIGlB76eGcL+ji7d2swIyxzC
	mmX6QE7JtLkiF5QIQYU=
X-Received: by 2002:a05:7300:d215:b0:386:bc40:1508 with SMTP id 5a478bee46e88-387520ee54emr7158300eec.14.1796544118821;
        Sun, 06 Dec 2026 00:01:58 -0800 (PST)
Received: from fox.. ([43.242.224.196])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm38935351eec.7.2026.12.06.00.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:01:58 -0800 (PST)
From: Roshan Kumar <roshaen09@gmail.com>
To: linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Alexander Aring <alex.aring@gmail.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Yousef Alhouseen <alhouseenyousef@gmail.com>,
	syzbot+4707bb8a43a42fca2b97@syzkaller.appspotmail.com,
	syzbot+8a8482d4c33cc58babb4@syzkaller.appspotmail.com
Subject: [PATCH net v2 1/2] ieee802154: hwsim: free PIB after unregistering hardware
Date: Sun,  6 Dec 2026 13:30:35 +0530
Message-ID: <20261206080036.2769662-2-roshaen09@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206080036.2769662-1-roshaen09@gmail.com>
References: <20261206080036.2769662-1-roshaen09@gmail.com>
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

From: Yousef Alhouseen <alhouseenyousef@gmail.com>

hwsim_del() queues the currently published PIB for RCU freeing before
unregistering the hardware. The unregister path can still invoke driver
callbacks, including set_promiscuous_mode(), after that grace period has
started. Depending on timing, a callback can consequently dereference the
freed PIB or queue the same object for RCU freeing twice.

Unregister the hardware first, then fetch and free the final PIB. This also
handles a PIB replacement performed by a callback during unregister.

Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
Reported-by: syzbot+4707bb8a43a42fca2b97@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4707bb8a43a42fca2b97
Reported-by: syzbot+8a8482d4c33cc58babb4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a8482d4c33cc58babb4
Cc: stable@vger.kernel.org
Signed-off-by: Yousef Alhouseen <alhouseenyousef@gmail.com>
Signed-off-by: Roshan Kumar <roshaen09@gmail.com>
---
Changes in v2:
- move the final PIB lookup and free after ieee802154_unregister_hw()
- use rcu_access_pointer(), as requested by Miquel
- correct the Fixes tag to f25da51fdc38
- rebase on wpan.git commit bc10f5da3e77
- preserve Yousef's authorship and existing sign-off while forwarding
- complete 200 KASAN teardown race rounds after both patches, with no
  sanitizer findings
- complete targeted W=1 allmodconfig and allyesconfig builds, with no hwsim
  diagnostics

v1:
https://lore.kernel.org/r/20260627235805.17310-1-alhouseenyousef@gmail.com/

 drivers/net/ieee802154/mac802154_hwsim.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ieee802154/mac802154_hwsim.c b/drivers/net/ieee802154/mac802154_hwsim.c
index a9bd1555d2dc..fc2b7415afec 100644
--- a/drivers/net/ieee802154/mac802154_hwsim.c
+++ b/drivers/net/ieee802154/mac802154_hwsim.c
@@ -1008,12 +1008,11 @@ static void hwsim_del(struct hwsim_phy *phy)
 		list_del_rcu(&e->list);
 		hwsim_free_edge(e);
 	}
-	pib = rcu_dereference(phy->pib);
 	rcu_read_unlock();
 
-	kfree_rcu(pib, rcu);
-
 	ieee802154_unregister_hw(phy->hw);
+	pib = rcu_access_pointer(phy->pib);
+	kfree_rcu(pib, rcu);
 	ieee802154_free_hw(phy->hw);
 }
 
