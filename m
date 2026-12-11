Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005418;
	b=I/iOAA+EKaApx7ITxyQJsdhVqRi1iMbZKyutm1WIOcnaqjPQ+XDPlCE4TllaprRK2hf2
	 IQRYB/nJNZ4yFxtIUNOPFRMMC4U7QNndanJqkMxBX5OfPPgM37afm6UIEbNzJQBvdLYyf
	 XBfLhmSYH9DZtrfJyJd8dp6wFnjvvmcbQB3Bi1kJfu6wnmL+lTHzvedwK0Bro07syDDfB
	 8GFkp08H0CWUqphalW621qtyDrI/tanj3DXNYvFsLa62WN9hDpwqX1FBnf8U3M+lUj96Z
	 TPkFZ5RBWaIBu/ImNt17vQI2Z4YCjpyuWTx0M5kEXn1Ww9cj8yV/D9PB2AXuvvvXBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005418;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=e1vojGzFl7oCCZS3q0vInLct4ATNZ+mlEuwZL93p2WY=;
	b=J17fggwA0OfKW8IQ0k/g7NDC9x7kVyRHCLyXxrJXhPzSz7lawDbJcpRi7Ap4pt5Yq1xh
	 tSZqnNo3Ms0ZPilZpFfGgnSu0KEP0EElVwI4Zp/5hkY0QcfwT23aMjew1iy/mtaRVMd2c
	 EXJ4CqqKJyXZsR7WhTFonq/yazMpkhCZPUvebenLLpUzVV+k8QE7yXDuLshRn/h3lvsrj
	 fW+mJpGjaC0Y1RDXI/+BjWESfDWXm8t/Mm9x2rOfBnaEOin/oCMP4MqRQ1P0Fot1dSCOJ
	 +Bhnuv+Cee35FafbvQfH5aQiJeGDX8IHSIe3guZAf2QGbXH1hRI7tTrcQNQEQZjph5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW4waQtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4FA606A31D;
	Fri, 11 Dec 2026 16:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW4waQtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636231F01563;
	Fri, 11 Dec 2026 16:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005418;
	bh=e1vojGzFl7oCCZS3q0vInLct4ATNZ+mlEuwZL93p2WY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UW4waQtdTVJssLuOmjSzMxQ+GXQzY8w/tGIC9qyV4QhkCxpXeiBv145s1ht5UL91n
	 cDmZGY8qWQYq7YqvecDLt0AbsTKsC30eC+SG9kbZrsrMl38KMNkxE0PyhyvSjgQUtE
	 bYtL/fcxeJMraFTCxxtvaaumec0aCsy7LO4XjaQy/vp0pWVbPunOGOSDrFW5K7EkGl
	 D5tCqsfjk8QOPgVUQbUxBj5YOA/Cw1NIz+oHyYShgTaxaIVaKgYXacMFQAgGIhaX01
	 bu26ZufoN+f5vOs0+pAv0tUVO3IoO4ZpNgE4yNG4N23vfoXBZFCD6PP49N3D1G0dWT
	 wUQgWBuHgiF3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B46391B053;
	Fri, 11 Dec 2026 16:10:18 +0000 (UTC)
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
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700541689.763066.10838415054605879625.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:10:16 +0000
References: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kaixuan.li@ntu.edu.sg, linux-wpan@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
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
    https://git.kernel.org/netdev/net-next/c/3045c2e4909c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


