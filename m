Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679014;
	b=iikS7bmJR+Pl/GBUKfzbFJirZJZaoJCrkAePEQkQ8Z4Wnnh02JMyy9NS+9qiuyMENpFq
	 99GBEgTor76zl5tshzif+UyfC4zdlKnpk8VBdFSyb/YjIunOs1PimAJWXlmoilx2xx/jN
	 psBPIozukm0Y8WsAgE3aPl5vxfJb6s+XsC7a7Bb7wdNekJ636BFdsvzAkAhb+I1+RMjZX
	 ZD4K0J3yiCXtHILcKed4lfE+90PFdBbghUGi+tU6ebLlWsvWz+NG8rlrszJabEVFcnwsS
	 5HHtdioh7TS2rF4NoWJTbA73HD1pydE0EsaQlzhmKMR/UCbFLLkxuGOK6PFUI9/GuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=acTNlwbe3U/I92n/fz0lYNuukPPVo29s64f1IrfFIPM=;
	b=mtSWmEVH7zWH4Y8nR2tpcXbjYrX2dQTY3Zndle8MR229DrqsPfjLd23gdSeLP79xpC6c
	 kkk8vCJH5vqIL17ajecw6EwCNWwJ+tGo+vvCqOKuX02tkZOuhM6lBY9KCei57YjRhTUA9
	 xkXcAfIbDEIRKlKeuVGpFynwxP4JpegsGXbs2dqlZMKtQaFZKk6nCQSU+2xejkkrugQ0J
	 XmheHOA0q1YER3vGzpbYYtYv4O5Rc9l4xJ9jZZf17BFU2mOqBouzaxN9W7kymqc5D7YzZ
	 +OLZR2g2kLqwDIraFtBfAtObhRofvXKQ1aSPSJOL4LSYhxYuY78gMgUeWQYSnzbJDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0jYOfNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0173A606A698;
	Mon,  7 Dec 2026 21:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0jYOfNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06E11F00A07;
	Mon,  7 Dec 2026 21:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679013;
	bh=acTNlwbe3U/I92n/fz0lYNuukPPVo29s64f1IrfFIPM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b0jYOfNtkZrdGSq4GgXlyIfCvhVu5VSSwz1fosoGYxar8go1Gp+douky/EsE2sC+k
	 sLh1jONSIccmAK5VWTDZr9ZD6JQ/OMeVMXTiLkwrrUStBeaNncCWYLsBVaJAR0qB6s
	 GQBJY6hcx4ao+LDArfGlGLij3Hb2j+t8ZqhlVNlaBU8l9xTULbJDRu4VNy5HSltxA3
	 93pVMlOblcluPnHDoY+ICUbc0xzUinPln0AiR+gmVfHjjADd7CUgAuosl5pf1orHH9
	 feBOSaC4XVqEleqeyxB69IIhw0lu4dID31NqxBzgboRepxELaQgOUm/vkkqyS3qepO
	 pLSz50NfmpXhA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD6380044D;
	Mon,  7 Dec 2026 21:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net] 6lowpan: don't take RTNL in the short_addr debugfs
 getter
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179667901214.271656.5243092551303320580.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:30:12 +0000
References: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kaixuan.li@ntu.edu.sg, linux-wpan@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 07:36:18 +0000 you wrote:
> Reading /sys/kernel/debug/6lowpan/<dev>/ieee802154/short_addr can
> deadlock against deleting that lowpan device.
> 
> lowpan_short_addr_get() takes RTNL. The lowpan device is deleted with
> RTNL held, either by "ip link del" or when the underlying wpan device
> goes away, and the deletion removes the device's debugfs directory.
> debugfs removal waits for reads that are still running on the removed
> files. So if a read is waiting for RTNL at that moment, the deletion
> waits for the read, the read waits for RTNL, and RTNL is never
> released:
> 
> [...]

Here is the summary with links:
  - [net] 6lowpan: don't take RTNL in the short_addr debugfs getter
    https://git.kernel.org/bluetooth/bluetooth-next/c/6b29fb2a2d55

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


