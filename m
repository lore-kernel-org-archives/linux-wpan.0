Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793628;
	b=F7NjNUwU1+WCMLE1zqQpDDLJirHfF4/qf/flnTfAy7DkzAWTnXeCiOD7Ba1jpzigGBB0
	 mdF8Ui2sBskpzZuW60pElc6tH/BlWW9ymXyfmYmU1TNiMSxhpBBh9qIEtm/I3MyqKVzlt
	 J+WPPd7xobtpn7etZr+HIr2RKdjUwaSuBYZXElvoD0gr7dIH0Oocx/ef0m8Pq+SbdcnuO
	 qXCWQsXLnauXVJL5NAX2wmjSe1XRAN+EwXSA+UUgDMok9N68UQDeDNdRZHlXgw/DVu072
	 XVVqweawiPGnnoTGwbag3k2v7AeWlEwizbvqgH6FEROGqznS6VH6mTteAa08uSksriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793628;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qf2ZY5NvhcE67JSADKA8dHTHAgyC/3qceSvZzOEbuEo=;
	b=SD+BmiqTfeg9sH3ynp4nQAooTcmSlfyAoy77q2fpS/yPXi0JJOMAks8UD9qoC5yFQtM9
	 PfX2iki3Vonko5Q9Af6PPcOnLY409bXtbeq4idVhi0lM5zKkvcgGXuXFFvX0ncbBPBzlE
	 VWzcgWr9psGcwHJ3OunYUJrmLH6WyBP/ejF7+kc29DLXh2nE7tWiGcktmqoE9p7JysloU
	 +nZS7yqdUqKltgJElyR/adghY1l5nF4iIuJCGiBwu0UvIEIdYidE79N9HfoDgcsWXU9mV
	 ul0amF1N2+AFzboUaSaoC59+X3Ql/pxwTrNJas7nba8E7Bp65/DPFC7hafB0qcMy1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkDlbSiz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B9D606A320;
	Wed,  9 Dec 2026 05:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkDlbSiz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6251A1F00A11;
	Wed,  9 Dec 2026 05:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793628;
	bh=qf2ZY5NvhcE67JSADKA8dHTHAgyC/3qceSvZzOEbuEo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fkDlbSizY4QogP95/zFMk2csjKl/IrKgD4TVfsYq/q0MgeaZLGCyR9s9PgmmEHGob
	 ZrDgCfIoVfQ/W367En+6a0eCEzVN+vLMYx06/B4HfLbLYz2VtSK8XP3Kx6r4oS/cQb
	 /XDfI0Zgmg81hiR9SBlOhoFMPe1PkDK2evXxcN+hUsd/fN1hDN1RGq6ioRBAYRgowK
	 Ib/o7P4/8IDxKJHNj2xG2dwjKdGXlZQeMJU9mZ5ewNXLI7vCQSYQdqf8dNvRxksHr7
	 vEWF8aV8JHqLiU6uf+Xd0y8Gh7wldO2+RldIGK2kO5YCzsMioPqV8e7F1OIaBQjO0o
	 TwSTiNbTB4xTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BD23808236;
	Wed,  9 Dec 2026 05:20:28 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] ieee802154: hwsim: fix PIB lifetime during
 teardown and error unwind
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362689.1636849.10280213971383160558.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:26 +0000
References: <20261206080036.2769662-1-roshaen09@gmail.com>
In-Reply-To: <20261206080036.2769662-1-roshaen09@gmail.com>
To: Roshan Kumar <roshaen09@gmail.com>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org,
 miquel.raynal@bootlin.com, alex.aring@gmail.com, stefan@datenfreihafen.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alhouseenyousef@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 13:30:34 +0530 you wrote:
> Miquel asked me to forward Yousef's teardown fix after no v2 was posted.
> Patch 1 preserves Yousef's authorship and existing Signed-off-by. It moves
> the final PIB lookup and free after unregistering the hardware, uses
> rcu_access_pointer() as requested, and corrects the Fixes tag after checking
> the file history.
> 
> Patch 2 fixes the related error unwind issue reported by Sashiko. Once the
> PHY is published, a callback can replace phy->pib and queue the original
> object for RCU freeing. The unwind must therefore free the final published
> PIB rather than the stale local pointer.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ieee802154: hwsim: free PIB after unregistering hardware
    https://git.kernel.org/netdev/net-next/c/567ca6aba05e
  - [net,v2,2/2] ieee802154: hwsim: free the current PIB on registration failure
    https://git.kernel.org/netdev/net-next/c/cff89fef3c2c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


