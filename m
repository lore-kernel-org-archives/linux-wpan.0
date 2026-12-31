Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721281;
	b=4KxNcRWuvpd8TSIvAFVhtc72ptaFbPW7tJbSS3Nh54miuIyqfcSfiYKqx/hVEzNlxbEh
	 D4H+lT25xFZorCv3lh59vtK3or1DXgste4oEJkhH8yx08Xp9U0KfKFZQaSLouwSwQ9czi
	 PObClhnWAZupEAgzvCNf5GdQtTIkyenoeOdA16PVWq4dTl1Dh6Te1AYn6+F9IUsZ3jVag
	 2zTsda6ypQyW8BrQWUn6NBOzyfbH/L/k4H4Z5+fn00hWz1tOAXLEcj8HGtOTGsrayIEDI
	 W6Rod4c8xtEWqUxdq2zvtA7aDXXPfN0EaRMGrhMWF1/QmNuFVRnsBr+akSuBxvaeFYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
	b=mfZnygbBtRscK1Fmt+x0MpTvXprXfi7XP01e/y7a4yDjDmmKLqGubaCUKluqbTbgXrT0
	 yy3ARWrtfmZhPzoSz6/7JUjQwlL17UufmKkxD5zGiXU/PFUW/sIVYHuJRhmdaXMpg4dW7
	 3SGfSS5pIjRP8E2A5iaTA2rJS8nKb9Fb+7vy/M9DeYFq37MOlBbIg6jVyIbNEF8PJzQq5
	 h2Uohy8KaJ24f3wSSZ8MHxLn5jb9OzTq0wVzTHH5iZ7zKYwHusuhlInfsT0iXq8UHmesp
	 IAVJhN2BHxWhSe5IBHM5cWJ5Uq+RgBpXMk7KKOK7097z2mjNW86NB/u8DQqK9KQ/6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB85606A31F
	for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 12:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so3669938a91.1
        for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 04:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721281; x=1799326081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=bu5sUE7CmRpmA2hrqGi647RTGEqch+eaVob/i08HxozGMHSOSmG29faUYuK2RGmgck
         T2YgqF4rWBOXmBsdBYvHxt0tuUEX28/SYSb8ZNMFRHxG9USidr1g7XNUKNK+HuI3yF3g
         8ZQc9wOmrdzQj6VHbhPukzWueqdHNitk9eQ229VkZcPwAED6asHeBCiyxLeKlAnZEtts
         +EiN2ppMQNQeRuv+D/YicB/GE/IrqEQWxNjFM7r+tsWEWfpcR3Kq5rJ04Ntf00TP6WS+
         OmFMkKDXZvaJjUbReXhPF/RxfRPIAhrn2SkJUQR+RGCoq1oxlGOkytkp0de/t0wTFkCl
         iVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721281; x=1799326081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=fFKrNREmi/mLfgedLiab0IAqth3BStwPXSuvwrlrlCQ9f06KRyMJN0wAPhIcA4pdMM
         J3eNmh8U4pi0DWlFnCZkUKNKDmlzuu6bIiFC+K2dV3eqZ+//3g6VlDTDaLpex99Nr8dB
         tA1coKeZOqUjL2OjvjMLFsZXTJ07P4WznOn7BqIo6o7RJA+TvVePidK1fNP/77L9Mv5N
         l0rFiJ0VQbH/lo9puY00L8m4MsQ7YmhglXP7uslu4iX9oD91kl+/6dXVH88d4995c08c
         ih4gskNKUpCYfLW+1Ikmwt9vc6AfxiFo4rkyOH/MpUM6X39dQTiHxSn/Io9GiSoBOTRc
         +BCw==
X-Forwarded-Encrypted: i=1; AL+hErEdWXTdwF30PO0KnOTOa3X0I/jS8kr5ODcwPxirY8Qr/GbNi5BhvHaxgweLk1yk+bwAxsF/DsH05Vmi@vger.kernel.org
X-Gm-Message-State: AB4q+uF5bF5N7h+SNyK5j0YiyhP7mVohitgP63raFY3kegMl90HcvuQy
	kHHCebbLmEVzc00YCkwUJYpeqt6ibl90W4ypeyuh0ffECIAcskV55u6v
X-Gm-Gg: AZFdTZe2CSGir9ExGbBA3M2kNJc621YkW5US2g8ZqEZIeepnfYGTYipN9r8yzjnOO9u
	3fG3qlYx94zUBhMK14tUnzT+dRQMSFu805T9MhMPya/UJZtklOlNYGjVxeR2HNNGgaOEoRH2d70
	8kIMaAQbmcToe7HcuVCAfOb3FYEWUCpc1pcesMLM7VfKjjGvzOnmPsnrGWurTEAL0gPsUkfXXIu
	gvoFZl14uzZI3nKqIyrRCkKTdf9Ashov0r/1khaNjw/W4SOsC7x1flw+w5iGOr0mAVaCkDw+6OU
	SuXHi6P51HLjpGo/fMCSEP9llIUwYdC98PrI+EgUGHqhW97SOWdgI9YIDx6wAL+wTKbDr+PD/am
	0zJG2FgFEfPvvKecTsdA/MMeo+ksV1N5JK8pyxDH8wKlt0qHt9yZrRlsGjM14Hy/Rh47s51wZCV
	u03nJACnVvmVu+g6uVOIMEZVdhp5+UKqfP3wPbJOwdxrxA+jtasf+OGURbSFiviwpM6i6t3SaAU
	ggYkqy6uhXyKwDHGSXxeia1GoO8mYG+/VGZAlYSRK0uKYtDFib/QvOC3PLOQr1jBAuoLZk5qQiE
	Jmq/HuEKrBNZJD4/nDBBNh25lTC5rv75tKkK80ZSQdiS0kvlPIo+X6l9RuJKpMJ+TBu4nxyBKvi
	u04PUGla9a1/8MOJDbjsCd10YXmhAeyqdq0i+GwT8iONN+7Feql1g6Aou+tSmFJ8105s1R2HcUi
	eKhWvmMVc=
X-Received: by 2002:a17:90b:3c41:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3bbbb8de62amr22557959a91.53.1798721280572;
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:d4:2b7e:9f2f:3af6:c822:3a9a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm33135590a91.2.2026.12.31.04.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: alex.aring@gmail.com,
	stefan@datenfreihafen.org,
	miquel.raynal@bootlin.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: [PATCH] mac802154: Declare scan event template as an event class
Date: Thu, 31 Dec 2026 18:17:16 +0530
Message-ID: <20261231124716.5633-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
added 802154_new_scan_event as a trace event and used it as a
template for 802154_scan_event. No caller uses the template event
directly. Declare it as an event class to avoid generating an unused
tracepoint while retaining 802154_scan_event.

With the tested x86-64 configuration, size reports a reduction of
588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.

Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 net/mac802154/trace.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac802154/trace.h b/net/mac802154/trace.h
index 1574ecc48075..37bca3383427 100644
--- a/net/mac802154/trace.h
+++ b/net/mac802154/trace.h
@@ -264,7 +264,7 @@ TRACE_EVENT(802154_drv_set_promiscuous_mode,
 		  BOOL_TO_STR(__entry->on))
 );
 
-TRACE_EVENT(802154_new_scan_event,
+DECLARE_EVENT_CLASS(802154_new_scan_event,
 	TP_PROTO(struct ieee802154_coord_desc *desc),
 	TP_ARGS(desc),
 	TP_STRUCT__entry(
-- 
2.47.3

