Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320006;
	b=e+K0UxZ2703ETmjLCCB29phG4vL8mVyi8BthOe+7SRLKy+FyntKlF4QvEm2wXQHPMzte
	 weXIAzqwLR5nxOSB/yJeelNsGA2E4ij4A5yaGox9IHlEBLZ1cx7RvSHnV2snPGN8AYCTq
	 0GdgX4aYQUGYux1t1m4ihju1lwpzyyZJ/1+dwuWKwx9KMeZ43oXtGc9fuZtRSfIQF9f0z
	 Qmjeyq8OimQNnPYvCblKoFwzqz9afhgBj47yyFyN+7u89ikJK3x84LhQ1jS+aqtGm9cHN
	 I9fLPgtQp+kKRDuJySSzBgwR4GEY3z0doyz8FQOTqfOtbDVHk76rbmeoyp3Yg2ckcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aU2Y73NbarUsppgt890CRI2evvnduFvWvvh8EPi7O/M=;
	b=Z9blvFVcmqkSgA0M5i0WrMbrDJQnoelMcuxNQBVjzr0jWgOwmwI/9DpbfFkVp0h3S8rw
	 9lEejs3yKoDJPLYb6EZUXW4djgxRy4FK/xiyGwsR2vIgA2CEXdrmNpzmskwHXvCCWXEu0
	 Ww3NcekyRXiLqzIVHC7o6rR+KNym28Mb8pA4USUbI+Bq2OuVAkzYVfGTSJBV4R9fvVnEn
	 GBBFwRM0OY0oDtAwYPVVRQPdemzxHHtwwttlOjopMKStodegQoGHEu4Y0JiDpzthE4QKX
	 1PaXLfBfvS3Lne7QHCuHEKO04AnMYTxvaEHJkMgrxq4o6jrdSMVxivt/xFa8sIdlNgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBvTFOkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56D6606A31A;
	Sat, 26 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBvTFOkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491991F000DB;
	Sat, 26 Dec 2026 21:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798320006;
	bh=aU2Y73NbarUsppgt890CRI2evvnduFvWvvh8EPi7O/M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LBvTFOkBvDhaw2HR/X1/OKv+XfWeEiE+D3Pu4MOzqAzMKLQmqOkEGwu/k0SR0ESN3
	 JBesFSnj1eh5NKf/Zn5Kt4hOuDOn/m1B0u4c/2eWqEKMFPmOs1Ytn3zLkR6eFTY3fX
	 Anc/7Kra+D2Q0w58MA3u8dHsZ/8Zcc46KFNLoreMC1lljJ8OKn4r3p6rS/JhkAwDsM
	 2CIktuUldIZpyJRRT/imNLb2LJcEWYP83sNSSaz9w3WQSdJ7d+hECxkF5sVUOOJYaS
	 5nP6esrYDLN/VKK3a2cH+0bSBpzfxp+5WcFeWJVVGSvBPQzXuGvBsz5zD3heaSfrW9
	 8Ou3JsIdt1UOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DE6E392653C;
	Sat, 26 Dec 2026 21:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3] mac802154: free the skb when MLME TX is rejected
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832000479.1038973.8593122073261312308.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 21:20:04 +0000
References: <179807008285.459885.511066386899176181@proton.me>
In-Reply-To: <179807008285.459885.511066386899176181@proton.me>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 23:54:47 +0000 you wrote:
> ieee802154_mlme_tx_locked() returns -ENETDOWN without freeing the skb
> if no interface is open or the netdev is not running. Its callers
> expect it to consume the skb, resulting in a leak on both paths.
> 
> Free the skb before returning from either error path.
> 
> I found this during an LLM-assisted review of the MLME TX error paths.
> An earlier review of beacon TX also identified the leak.
> 
> [...]

Here is the summary with links:
  - [net,v3] mac802154: free the skb when MLME TX is rejected
    https://git.kernel.org/netdev/net/c/76c16ec1e8df

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


