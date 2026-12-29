Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506240;
	b=RMCfoLov9CwM9M2VwCDjBnlrg7G0T59xg2AbF+KL8wZx0a6vLQ2frpcgcCZFG33F9dxj
	 HZ9d0NX5dP3ZoV2AqRwlmKwc6PBAWS/3RfTXJkrau8PD+1mWqFQQlipC74CnZo0MgiDQ9
	 pD+xN22ssOveob05THAwWpB2FMnXBAZRh+Uru7OIQHhqV4/DbzVHnBfJFcsj1R4MsN3B5
	 JZskbX3SoYvaqvF92hZ1DOMZiTbQfBlgk6rUsrcy1ZCwjrQq1Ti8oua8NNAf7nNCEtEvN
	 e3iLYQ+fTgfTXLx+/A5ZWbEanDM8imQCGoHGSESrrHHAccJDtJnKytv5r42049FEs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j7VSznuyv0yBW+tR4AyHgnTkoO3rihEqUFxRQ+ZAVc4=;
	b=FK/zRULKyHFsxLAom9REKxj6voGV9InwToHg1rT4Weg5bW5UCAGlN1cAwd4vs2bgWe1l
	 E9muk9/+BbQXlB9hwBsWaDfGAWL8YrB0nPJEEKlNumfZgOpG+vFr3/vN4j1yAcO7y2vc7
	 xCYFu9j9pctIqINS99ffIkqBwZKDK/OUxla7hOZX/5VgIq3b4B998uhGJ6FUp86QKc5gc
	 RjXYUQrrSFEvpT5fBqYU46ffKTnJYIrnJFX4Fi/F7o6IZnAk44z4OZCPg2l6eKn36heAe
	 qp0d7xHMOJmC4EJriUoKtFPkwMGVanrS9QJLoo4Pw2tJZ/cBAz+cAJj1jk80moeOHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REXiWMXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2F7606A31F;
	Tue, 29 Dec 2026 01:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REXiWMXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE741F000D9;
	Tue, 29 Dec 2026 01:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506239;
	bh=j7VSznuyv0yBW+tR4AyHgnTkoO3rihEqUFxRQ+ZAVc4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=REXiWMXW19ju8oaNOJ1iNHHbOiQcfzJTFqq1UuIMNwA389BzgsY1EqKCO5rSVKWUO
	 fv0IEw+GKCUJTIblOXWk/2/Qv9L7hjhZv5xnqgR+6gSZcepTL1e7g+JVDPdny2jtFK
	 mz+t6FZx6TbA7OSZTm0+dm9mBlwT8lQGKAc9xBsueIbrayqKDHcCvc8/QZRIiGpbHN
	 yDyoC3ZCBw5l9tpu3hWze6oIutLHCpTdFsDUnqbq6TlVlFXHPv+Ch77IkXWp5M3JPA
	 ksj4+kjtVizUG06LQk0Y3lw5K7CyEGEyES8eN2BgCtxIJ3SjPj+FakwVJCi1Or1rba
	 iD8yx/iWm5yvA==
Date: Mon, 28 Dec 2026 17:03:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: shyckless@gmail.com, miquel.raynal@bootlin.com, alex.aring@gmail.com,
 davem@davemloft.net, linux-wpan@vger.kernel.org,
 michael.hennerich@analog.com, linux-kernel@vger.kernel.org,
 pabeni@redhat.com, horms@kernel.org, edumazet@kernel.org,
 netdev@vger.kernel.org, andrew+netdev@lunn.ch
Subject: Re: [PATCH wpan v3 0/2] mac802154: Keep starting and stopping the
 device balanced
Message-ID: <20261228170358.1d82cfd2@kernel.org>
In-Reply-To: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 18:34:22 +0000 Suyuan Wang via B4 Relay wrote:
> Several drivers enable their interrupt in start() and disable it in
> stop(). mac802154 does not always call the two in pairs, and then the
> interrupt stays disabled or is enabled twice:

At least some of the Sashiko findings look real
-- 
pw-bot: cr
