Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705606;
	b=ywUKReCuLt26On/kLi8qZ2NPVZYf/ZgSYjLNSuXjbe6WZa+Sdl7bDiE0UWjxCHXeMZFO
	 RHPGTdoXZ3S+nsYfgWNfPVwk/7hDz4xlxuzGVH2n9+o5FLAjp5okMbtkERfmAF8J8o29W
	 BgGvfP6LEONkRL8kV374H6otlGnOri6zStfIXjc8B5VTiTJgu0ToBpt33MTojlRZjkVlP
	 WxU9NKE5dl9iFX7ds+aCTuROQXKO4FzTlTbcP5V0xqsKMFRh9eZf2Eq63IiSm02u0L9VY
	 uv2ZShubzIVE7vVB5YqGp+ccXeHxLhhBhyaMX9HcM5S0qL3Ta11l6bho3WKebZde7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bJxumCpEuT49mvXU9RQ9JNALxOmPJ6OjVroMNujlLVE=;
	b=bCl4p3hEMigfKuNwD2AqD28BucD+Od5BATduJB++Vb1ezg1q+Iwfiq6OKKzsuSnZsGed
	 rjN90ojzeMh0yRHH1xdztghzq9Jl2UIv2Qn+sXzxhSZYd7hqPBDmnByCtxaC2PWRPNoaD
	 omLAIwWV+RKgFJLcmYoDyfzLbP3fFh19AdsUslNgCr80eitKK/g6z9n9HfhGCX5S58Vep
	 E6+v9IAsm18keiqM5+cPNBJbfnKcKaHe7KBajiyC4lYV5tQQ1qfUCvizQ3skgEGMK1bOi
	 dmNJjEW9V7FioySzceG/uqacywixv3F+k1ys+52He6zO8HwjuX8m3Ae2h6ggJltRO2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD1PLVNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B4606A32F;
	Sat, 19 Dec 2026 18:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD1PLVNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009361F000D9;
	Sat, 19 Dec 2026 18:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705606;
	bh=bJxumCpEuT49mvXU9RQ9JNALxOmPJ6OjVroMNujlLVE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WD1PLVNtKHUM0N2DEI+e/9q1rQryj6CKwZZRgPEu7rOjRpRWtAHu4bpVvbHlTw5kD
	 BYV2yhjo13eY9clFoTyoRBoA9h/Quq69yq3trta3m421uVNhPoGU0OrSw/SrcPGWPv
	 9IN57T7vGfxtx7jk78XOUCdIBV6N8C7mc7SYOJH64+Yp29GkERpfkiiN2ZWeOdAnNt
	 WSZgVElsUOtAo2s5TCJIF1n1EvOwzvdkvMqFz3VwXJDsigULeoodnZo9au5jUfVcq4
	 wj0+D3CgLOsBignItcVDrKj1tUcuaDBMzV8kGKQn2x0wNoMgOZwKlx4yykzZyivc0R
	 V86FPBWFl1+FA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CFB39D0C3A;
	Sat, 19 Dec 2026 18:40:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] ieee802154: read the socket state under the socket
 lock
 in dgram_sendmsg()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770560475.2433626.892526652362558343.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 18:40:04 +0000
References: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261216064849.1146964-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org,
 miquel.raynal@bootlin.com, kaixuan.li@ntu.edu.sg, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-wpan@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 06:48:49 +0000 you wrote:
> dgram_bind(), dgram_connect(), dgram_disconnect() and
> dgram_setsockopt() change the state of a datagram socket under
> lock_sock(), but dgram_sendmsg() reads it without the lock. KCSAN
> reports the race with dgram_bind():
> 
>   BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg
> 
> [...]

Here is the summary with links:
  - [net] ieee802154: read the socket state under the socket lock in dgram_sendmsg()
    https://git.kernel.org/netdev/net/c/7c790c7d8869

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


