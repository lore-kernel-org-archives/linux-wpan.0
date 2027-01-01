Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764006;
	b=YLk3GZ0hkCnBLmXCdHHc4eST1EOPY5ibfvo+UcOu3CawbQMMVYDxMC83Qi5+16MSLmsa
	 JK+NcuYZ0gj0JygfEGZnzneRbNKT4qb7U5wWmVFOLbmiKEY2MOj3FNEd38MMO/Ag4uKck
	 YoA/o0Smz3tL6lAm/XCh53BpI40+fsRe0Updx5iu8ZtgUmSC2HgJoycevjkULuDAKrGJ7
	 taJg+FkZ2wZ0Vv3rlZ8NlWfeAxanTkuq83akpsS8fCeBbSAxbhZknT7ciHjrm60QbJHa4
	 rmTzzkHjSF1JOBtjsT98R2XtYVp3IXU7Yno3yJUupwRNP01wUbqKoq55vfqNMz5Ki2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QblKm2mtPrZZUDoORtfke0J8aNOVkAR3Z7Tg/RWy1Q8=;
	b=DUriT6yy4x9oe9A2qiT/NzGMptKpSZDGdLh2SPbCY7Der7airQrJTc7Is8x7CHqLO2oc
	 uZwukRq/C4S/k6lXpgu/RLwbuxqq2bIARREZqJDXZYbh7/SdG3nChO6hdfGkhBAtQcuWd
	 GHMm6i59+sIyxZMxrG8dhK7bbtZye2azNllAMMyqFWVdck+1olexEBqZDOYbL+IXVESD0
	 25YvxY65IYtpXNUyzUj68GHuXVC/NoOdoN0tuVqj7z+NKln8yKa7GikCfcN+NMZgeU//S
	 rHeiaa8FPIvR7N9dzmXors0RAr33ZkCjy8wGk3lXjF9fHgZXRhGugAzkn4Lmh24hxZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJA1vcWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95EF606A31F;
	Fri,  1 Jan 2027 00:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJA1vcWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E331F000C4;
	Fri,  1 Jan 2027 00:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764006;
	bh=QblKm2mtPrZZUDoORtfke0J8aNOVkAR3Z7Tg/RWy1Q8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BJA1vcWZZmPjoBg1Nnvb+416kiE5MdPfl3TAzAVvWRSPu5WU8cqdzC7AmjEpJjVcw
	 VJrAIT/uXcJ5xX2d+qitWQJtvajlfQ0oJSqW3/rpqRmjzFouwGx24MFaKXVn80dM94
	 DgBZTWKHPdN92Ro4PDfUK5s2Oi2N9J8rPFHIGcSZLxYA9zizQRCkkU9Pbrx847ZqV4
	 70bvt1dkRQCNMy/HTYtIXWvY1EmDPJS01FJv+Uj+6LQ0Zk35yAm9BDM+IRl/0uWyvs
	 uX0cKRsLAAi9Gg0nz6JOjdO8F4zQjuFAXrhVQ4CxK2eW7U7+HgvcTftOf9RVI2ShQx
	 z0SoosbORC0cg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CE32380820F;
	Fri,  1 Jan 2027 00:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net] ieee802154: hwsim: honor LQI when creating a new edge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876400503.108352.1510868159956960565.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 00:40:05 +0000
References: <179842252700.2166497.4448128119785460760@proton.me>
In-Reply-To: <179842252700.2166497.4448128119785460760@proton.me>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 28 Dec 2026 01:48:51 +0000 you wrote:
> hwsim_alloc_edge() ignores its lqi argument and always stores 0xff, and
> hwsim_new_edge_nl() ignores the optional MAC802154_HWSIM_EDGE_ATTR_LQI
> attribute and passes a hard-coded 0xff.  An edge created with NEW_EDGE
> and a specific LQI is therefore reported as 0xff by GET_RADIO until
> SET_EDGE is called.
> 
> Store the provided LQI in hwsim_alloc_edge() and parse the optional LQI
> attribute in hwsim_new_edge_nl(), keeping 0xff as the default when the
> attribute is absent.
> 
> [...]

Here is the summary with links:
  - [net] ieee802154: hwsim: honor LQI when creating a new edge
    https://git.kernel.org/netdev/net/c/28f589c9f61e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


