Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164208;
	b=MYcd47KELPdSM1A+IYNuNGDQfvb77Ir+ke090nuKIsqI9jYvgciM6W29XQkJCww51CR6
	 OAKEhGDHWvFPcoCIl9ITq6Yo+NelGLpZRM5mXQqVtPh31u5pcF0W6ZycPqUkar0laiCzH
	 ypcIVHE+zNDYtZ7D+G8zkzToO5fUYOa3q+M87G2TMPGp5dQqbnUFjqt4gfiNDi+mRFO+9
	 fhBQHCYSTI6nNJhGpk9Bjx7NTjQKH16OtEP+S+rvRCM7S3HqEVJSldl7YqZ2Ne1+g9elg
	 ZcnOsNCfCiWniMg1b2xNBCMecA79W8NfMa7m2gF7eWSCN8kfttoAqmrTlbk6qA1fzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=DjOXDaCl8qj0TqJrmyIvKWUJbbPupwiht+pMDwJWHg0=;
	b=cJaMZ/UtNrIyYR5OAsdoQMIpJrn8SeId913lmgDAcrzUjt4BOIo3ptOIthsNBIaaNFI6
	 NRLUFJIPGFe5iyphwjdqRhaZqA0bVAWRO6O/LaYnXrOS1+spnrR4SJn4bXZ22IJgZuVE8
	 VFNK/v/O929b+0s1I14yZe+prtY1P4gYVD+XsfXm0ZEYU3SmvlpeVk83nGZ8kx4BNFkxk
	 U0AhIxJU4u542gzaDtHQ64oAz2rioJItCQzsth66zKo5p6esKismSmko6vAtR6zTA/tcf
	 04kTjEfb59TrqpU0K9/atAiBOlSHBY7ZZ+OedGQ6M3CZu2HakhpLYDbj8oqi/lhcnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjz1bKSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D97606A31A;
	Tue,  1 Dec 2026 22:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjz1bKSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0EC1F000C1;
	Tue,  1 Dec 2026 22:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164208;
	bh=DjOXDaCl8qj0TqJrmyIvKWUJbbPupwiht+pMDwJWHg0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Kjz1bKShn61Y0QINdvJUEisvnG6jAEPjZJLwqD1Shme3YcjvR+6BhbWw+I4Z09Eyo
	 6lfmXqy1TAA1BuTtiLD/DpZ8TKjXheig35uGnBbwxmvb+Gz4YCOvnDZy61LXqSmi2S
	 Q3G5CwlUuXgctSxFqWIg3xbms6kFLq89Poeqgm77KUTlyFsWOtrK9Vif35DVOuJbrW
	 wHnSYBp6OYdHtE8T+F+bKTFV/f65KUkqqyb3e2xJSo2vh2dBPfJ4GxDeBxHJYrqgbu
	 mKaKWkDFDmkX6sV+lQI1wORBiRvuDmmQi271rdIsh8mnaH/55KBioYho2DVMufwfeE
	 lHjdgjoQRMVcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346B0380821E;
	Tue,  1 Dec 2026 22:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ieee802154: keep the original error after a netns
 rollback
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179616420675.1039728.9956942836653040771.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 22:30:06 +0000
References: <20261120065750.3274661-1-amisiurov@cloudlinux.com>
In-Reply-To: <20261120065750.3274661-1-amisiurov@cloudlinux.com>
To: Andrey Misiurov <amisiurov@cloudlinux.com>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org,
 miquel.raynal@bootlin.com, linux-wpan@vger.kernel.org,
 netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Stefan Schmidt <stefan@datenfreihafen.org>:

On Fri, 20 Nov 2026 07:57:49 +0100 you wrote:
> cfg802154_switch_netns() moves all of a phy's netdevs into a new netns. If
> one move fails, it jumps to the errout label and moves the already-moved
> netdevs back to the old netns.
> 
> That rollback loop overwrites the same 'err' variable with the result of
> each move-back. The move-backs succeed, so 'err' ends up 0 and the function
> returns 0 -- success -- even though nothing moved and the phy stayed in the
> old netns. nl802154_wpan_phy_netns() then tells userspace the move worked.
> 
> [...]

Here is the summary with links:
  - [net,v2] ieee802154: keep the original error after a netns rollback
    https://git.kernel.org/netdev/net/c/006dfe9c1d68

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


