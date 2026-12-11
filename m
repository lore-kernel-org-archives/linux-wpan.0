Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005406;
	b=WCfBafbNQMoeHXt2TTqkL+hA2VJ4wBxXlIaAqzi9W0//JtuGzs02a/svXls7tXRzHNpv
	 ELkisPR4G0MKJMq5W+j7JfFQIT0G9wbKqKhIPq7AaVScTLAhBAcM6RCdzzQEHLWX/IB5e
	 kaldbS5Z7vSEZQf0uwJuuOUVA93tMrS2xb6km8G5OlPznWOZ1sir25CIX7VEraJxt0eLK
	 5BfuZG5DC7y6PxStY7ElJNkJVEQYfCxel/u2Y2RaFtsDHXtxi0HVvHzZFGIu9Q2Y8DKbV
	 iiRwY89Sl5rIaBG9/BJt3S+ocZTennFHwjJLd5lV+QOiTSc53eZjgi6mOW9XV9FQTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cIZYkgmlwsIfCeHu6Xv4khEaSkpTZuIEeLoNljVIeSM=;
	b=yKvd3ReTjwYgQubkovGJbZxFVD2MkBmUi6fxFnv/dLvyMIIvOGg41CcECql18X5qgewB
	 mdZ1E7+pfLSRc9b7Sp3o97ugf/wYu1VgwxIkjzo0o0fQEAat3Y0N+A6xi79hVaV6bkonX
	 jwSYEnGjfa0Eal4G9OND9oLvfm6ZJ+jhUX58nSoMP9mS2i+xl2kFUwWapbMeCFIv0Gmgt
	 5cpHCZGbep0DLgbxWhjyp3ah4os+ZiWgycaHxWFn50f01+EtWnWOtcCrDNmi8AQXMIY93
	 1hZLe3T2GBL0qBqSmWzZb5xSsCpQM2oAVrPLTUnH7HTJhh/aGl5tZtduXCjr6BTQSKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm93pDoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EFF606A325;
	Fri, 11 Dec 2026 16:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm93pDoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640651F01564;
	Fri, 11 Dec 2026 16:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005406;
	bh=cIZYkgmlwsIfCeHu6Xv4khEaSkpTZuIEeLoNljVIeSM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Hm93pDoUq0NwbHRdq7aDGsevzypQlcCS4izFpuzmEaYz11uc0/8le/FY9ka3/0wUC
	 OKFNjm5YqRci4yhgDjDW6JSV83O9tkpgYVhdjjWMRbinyIy2DPWDRznFNDH4WAEWV5
	 3Q9mvDdw5SizirE37MxKI8ivtcutEFSAK6eOLpcZ130v4QtRxLDQPsm299d7CFw3zd
	 Zylr6rB0QmJE8iX9Bnpf7b09niHDfOt4k8FNuTJ0nbHq+tjer0Qm6fzjdmkq8EeHWs
	 NEJol3JqcUUr+jTpOLm6uGmvBUil0Mx2w6qtCggYoD5JeO2lT2Kvpun6czTbhdHCNq
	 CzdoNcPgw221g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BEF391B053;
	Fri, 11 Dec 2026 16:10:06 +0000 (UTC)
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
Subject: Re: [PATCH] MAINTAINERS: Stepping down from ieee802154 core and
 drivers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700540516.763066.4064396008731911040.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:10:05 +0000
References: <20261203112009.307728-1-stefan@datenfreihafen.org>
In-Reply-To: <20261203112009.307728-1-stefan@datenfreihafen.org>
To: Stefan Schmidt <stefan@datenfreihafen.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 linux-wpan@vger.kernel.org, alex.aring@gmail.com, miquel.raynal@bootlin.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu,  3 Dec 2026 12:20:09 +0100 you wrote:
> It has been a long, interesting and rewarding journey. Time to hand
> over.
> ieee802254 will still be maintained by Miquel and Alex. Drivers will
> switch over to orphaned, but patches send for them should still be
> picked up from the mailing list.
> 
> Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
> 
> [...]

Here is the summary with links:
  - MAINTAINERS: Stepping down from ieee802154 core and drivers
    https://git.kernel.org/netdev/net/c/e5868cdc60f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


