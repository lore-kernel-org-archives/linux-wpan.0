Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164207;
	b=XxhRfxcwkCMiuuKH8vFphVKyY/h2gFTt1JN9VMTUqpjgZLB0FqOVIrR6kWxt9Zltd/c8
	 Yr2C7ZpbPPWxJI8iHajsyBIcSvEroXFVokqQ/6C6C+Pk21+XrywKgSWIB2QESZ9oegO09
	 YGqxCOomvzreF9w5Ct4w9jNN7TuXKuft8A0QbFev5C/NWhczQobBw+gtkt2Yq1THeF9t2
	 5Kal+Vyp5ZMcj+xtyDA5JIbhLgiXhTwivHg4Avn5B0Nlq0kh7XaqyAaW7UGYsuBnE9XOZ
	 oUBlJ51908moRhtMt4heHvm/BcjBFkl6H6BGTFHxV8KRabvj+OrC3mzdq08hD9ovQtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QZ/wDT9s1n7ugxnZ9Hs9Erbjaah61s5SYy4UOA+u0I0=;
	b=HoSmU/Ikg0C9BSawyLxu9Q13Ao3tZv5k4NU0RA5lIxONguzIUd6LOHFnB1qW1avb4J0D
	 rEoftjbQwuWEEc5si9cJAvF4aFt8ORSX9GfesK1EuKFdZW/EadhRH3s3fRmS369S7mb8j
	 EqV7E1STa4ZR6yL3Dssv/0Pm5ZvaIovhO3dwvkNNneZEy4bUw+8MU7dDNjyJnEtFiY2qP
	 C02CE9Jram3F/rjWCmqaJTji60pkyV6M2jyhhE20kigN2LQ5mzuM/Ro11ipFdN3+K4N2e
	 faIbMVT5z44Jgq+0+wuSKkRREA0h34BIMyfwgvgHyiDNVvBaQgVvszBzLl2b/7HmeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYcuywhS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D141606A329;
	Tue,  1 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYcuywhS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95281F00893;
	Tue,  1 Dec 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164206;
	bh=QZ/wDT9s1n7ugxnZ9Hs9Erbjaah61s5SYy4UOA+u0I0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EYcuywhSp67FG9kd3Vhkj23I22JhwJqZCSD7WvlEO90bvVsAy3ox2BUErFQ0etqoP
	 C1kcixU36xPSAToEeLUBE1eG+Qz4fuQAUi+QdtDzvPx831YQB8SHs0Pn2N9IiKLyWq
	 ku7IczPN2c0kK/Zlbuk7YyG2WV/HCYlIoqgJIg9n8SAtPmMBogGJZkHUUHPWuGcBe+
	 /GdELt9cr8amlnk1gvazsbEPuPQ6O3PeZteheYVN1wb+PRHLzEkvbbhr4In2R8FYNe
	 B3jr/YK4zdOUQRRTL4sKzu8envIRB+ycSM9XdB2PEKlePnouoTXCyEEowut+0+EU7s
	 z3u+CdWGCCaTw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE929380821E;
	Tue,  1 Dec 2026 22:30:06 +0000 (UTC)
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
Subject: Re: pull-request: ieee802154 for net 2026-11-26
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179616420550.1039728.15467212517477163187.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 22:30:05 +0000
References: <20261126114349.2003459-1-stefan@datenfreihafen.org>
In-Reply-To: <20261126114349.2003459-1-stefan@datenfreihafen.org>
To: Stefan Schmidt <stefan@datenfreihafen.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 linux-wpan@vger.kernel.org, alex.aring@gmail.com, miquel.raynal@bootlin.com,
 netdev@vger.kernel.org

Hello:

This pull request was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 12:43:49 +0100 you wrote:
> Hello Jakub,Dave, Paolo.
> 
> An update from ieee802154 for your *net* tree:
> 
> A bigger than usual round of bug fixes for ieee802154.
> 
> Adi Prasan fixe a race in our async tx.
> 
> [...]

Here is the summary with links:
  - pull-request: ieee802154 for net 2026-11-26
    https://git.kernel.org/netdev/net/c/0e4c3240b030

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


