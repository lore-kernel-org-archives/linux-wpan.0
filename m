Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010609;
	b=B3Gw3ybD+KzVVIyzx1EdTUlmsD87V6iPykUXObu3sE6YJkao/3j9Dhm3y4chL7bFMMQN
	 lKKftx7OZ7rr6a6W8Qf11ByJg9SXztGpCcaTYtOnlSLo25WDNmF4BloJ/ueKF2CfgUdF+
	 DH+Wj+RK3/5rXxXK0TnZwA9A32rMownZTp10B9pcFcR8x7sYbZ78Ki+LrAcGMHGbLKYqS
	 mk5OkxeyTyZDwQA9frZKvXf/Obqs1hd9PoDTYAaiDPtujkc5kAoah3XhTOn/igzoUEkqT
	 OPqOEh4pioTBPlXQ5Ts73Pm+jsnzIvDiV6cgUDvIsPNXHueBjSy0awZiz6f9WuCuf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HhRFI4/ArSB8Nj9n+w1yXCBC6jfKqGQOB0jIPJieemc=;
	b=bzO2KzW70K3GVRHfIZTJEBkvReFFqhOiAZIiEB2Lx2Q3Nnnhrk9ef4Dl47B40HDSaOyh
	 zBYnFIfOyZPSBknmeDiih+6oYw2Wcww/r4LRx4NdFoqQKddOkYGNIY0Uc8kdLRfOQ9gxc
	 u1EQZ/hiAwAk9dY6E0pqizFA+c16wiWAznIgJcylyPJBMNFGsQBMVBzrX/blG7agyfkRD
	 nxyNuHq3CE2cSxf2cvEEVMFK8ypqli5N96N9gbMoEG3YaVSVEZO0eE+VkVAbn8gi41Esg
	 ih03zjT2QhbChNebM8qwC9jPIrRQXpfGMdje+5HWYbDx4AXc2BKscpZ1bwERfi8kx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsioMpa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7500D606A32F;
	Mon, 30 Nov 2026 03:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsioMpa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5E71F00933;
	Mon, 30 Nov 2026 03:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010609;
	bh=HhRFI4/ArSB8Nj9n+w1yXCBC6jfKqGQOB0jIPJieemc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XsioMpa4Cn/38WGDQCRiwVblmQYee5g6GaIHbHmMWP5VKmZCqmEu96LpEvOiDn0ug
	 M7KehfNpKq/TPBZzGtYLyAaW/RzWoOngIAQWvqE4PD+skhnRFTOOORhQago1ip16Qk
	 olrw1xbNr9DgJ992cBzwEpzmBm1tmt+fYjXmmJKfhr7Z2ZkJZvrpJFgzLPHknj2uAc
	 zOfFtJN8Qm10fOxt0llI/OZdGoLWUY1Ro2/kK9IbkLSwLsIudIEeskTR4yelDByLWp
	 pw7Bo/eT6fb89XpI3mMkrtMbnjZeiL9esxKRX9lFTEjx8rktTjb7a17djOi5IPHStJ
	 bGMvHXdqhIoaQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347B2392EA7F;
	Mon, 30 Nov 2026 03:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net v5] ieee802154: 6lowpan: validate fragment offset
 against
 datagram size
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601060775.3033121.2257014171396074599.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:07 +0000
References: <20261124074531.1701179-1-rc4d5a@protonmail.com>
In-Reply-To: <20261124074531.1701179-1-rc4d5a@protonmail.com>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org, alex.aring@gmail.com,
 stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 07:45:51 +0000 you wrote:
> A 6LoWPAN fragment carries the datagram's total size (d_size) and its
> own offset within it. lowpan_frag_queue() never checks that the
> offset, or offset plus length, fits inside d_size, and never rejects
> an empty fragment.
> 
> A datagram is considered complete once enough bytes have been counted
> (fq->q.meat) toward d_size, regardless of whether those bytes actually
> form a contiguous range. So an out-of-range or empty fragment's length
> still counts toward completion, even though it doesn't belong anywhere
> in the datagram.
> 
> [...]

Here is the summary with links:
  - [net,v5] ieee802154: 6lowpan: validate fragment offset against datagram size
    https://git.kernel.org/netdev/net/c/9e16b3557ced

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


