Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636606;
	b=GutyvYd1N36ufHGRD5gFeWksAYRr+os6XBF3P2d+1HssBo6ExNW3p8FkCdeRJ/FSb/y0
	 Jq32ccRrGhP3SO8uRL9/ZTmNv3qyqwoTKkp5gGbkuOjqmCyYO2FsEzQr0aSsevH5ZqO7+
	 RLZJkpyB+ussPMeTD4uv9hScSeMtnUXeXYuBikKzaWOTPCKErhmiF2b6GtQ63JT3z9IEe
	 glyu+dpJ2lK80T41e5ubtuTdsH6u0FWE3f/8lzLZCs6EN0OJU+aKVwCqjnbKrvunPVrpT
	 PdedARQZ+C18pSzP8XowiCpLhJVV9zkcQmbAFSHVPpMqFrKKSahpNM6XCg/oCL7wfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=syowVpOqv/WOuzyclRSah/9JAGpoiUgsFmSK+fg2sCw=;
	b=J4lo8rBRRH3BAPvCO8jo3ytooRlcwLDw5aTjLazUt31iv4+WuRqhZPzVEM5/fw5lZYC7
	 8I7Op5qU1d+aPcc31ZT7FHsfolmS7ELAr1YEH7+bGe72L1pMR4PkOh9ewvTpPm6lTsWbe
	 0laCSyKmkdnV+3w2/laCUMeQGU1zJjHYgH8dodmASaeg4YcKZLBTApaKDTbeDhKoiPPz1
	 nVq0tn0+1zgvqScBni2M+iCTNeNetp+CeOzE6Ze2JukZaKUFcHdXoGHHKpLCTUKXr9EoY
	 /QDCTukammTL7TgfrVud5k1/5qL3icrr73ajVwxhI7dXwsG8UYWkCWc8oxVq4gI454g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF5BVRAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6213606A32D;
	Fri, 18 Dec 2026 23:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF5BVRAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC401F000DA;
	Fri, 18 Dec 2026 23:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636606;
	bh=syowVpOqv/WOuzyclRSah/9JAGpoiUgsFmSK+fg2sCw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CF5BVRAVJEns8x85RP7vD3YasPxCauPbhGKh/2li714rB7l2yDQgGur3Vb2Xs++mr
	 pEj06ZzanLFFlVx3AiYooBeAeznOPJj5LbqYnvbm7x7pD3KL0WTZ2PtOBdZhZOXd18
	 7f8R5/tI2BlgiOxeKAeo1++b8jUUUEREw+AEeeiZWBvLwRWUpe6sr0dNDPSgbRseRN
	 lK8WkjbUWFomQRZ7bK3eHqi1thVBhrVb97BgbphWvg4RhmLSL3A/h5KXDMkT/j/7z4
	 L4ZvCx03YYyAnxNny+0by56FSXPwtOvfK+Hn9+YiP1xhnoTsAcqxecpq2cc5pP1CQm
	 BSuJ5JYc8aA5g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id A3AFC392ED77;
	Fri, 18 Dec 2026 23:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763660550.2030876.2490276768416027439.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:30:05 +0000
References: <20261214091700.500-1-luob87709@gmail.com>
In-Reply-To: <20261214091700.500-1-luob87709@gmail.com>
To: bin luo <luob87709@gmail.com>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org,
 miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 17:17:00 +0800 you wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> mac802154_stop_beacons_locked() uses cancel_delayed_work(), which does
> not wait for a currently running mac802154_beacon_worker().  While
> ieee802154_unregister_hw() holds RTNL in ieee802154_remove_interfaces(),
> an in-flight mac802154_beacon_worker() can be blocked waiting on RTNL
> inside mac802154_transmit_beacon().  Once ieee802154_unregister_hw()
> releases RTNL, the worker resumes and unconditionally re-arms
> local->beacon_work for local->beacon_interval.
> 
> [...]

Here is the summary with links:
  - [net] mac802154: disable beacon and scan work synchronously during teardown
    https://git.kernel.org/netdev/net/c/83f83e344587

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


