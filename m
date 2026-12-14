Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240110;
	b=hgodNQwxXqqVKj/Ltnfu/vnZG20ZggjvW5ZRS4/oUwLOFKyiZK4PgoQafxkEAN9SaM8A
	 ls70axxd5V/8P1/LKINyGRDf7SH/qybDR5mICMUBGv0EEs9VESgBcrsNq2E78eyCSGc03
	 SAalZrn86RXmEg3NN+BuqEHEyIsxzb22C9fWM6EfGwi9FG7gIm7a0sS+UKupIUy1T+Pki
	 4BtHut2JUssRlMzMSisCruNybwgo6Nms9sDF8Mx0fg2pkj2JQM2f1zeuzBjzt28x4YMXv
	 xWcT0NEO1TKJJ0rN+JLw8oqNS8PHIw8hk/LGrM2o+V9ry1rPCXNQSSEyGOw3KpJ7p6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=3Le7OmvCuY+EdPj/h+q9qCqF7Hjns8q1+R+9HuLNx0j8J43hrYqqSLiR42vTJBfo/ltQ
	 GAPnyqrIVatPj7TjWl/ZcZBK2TfhxIPeZyptHGcp4+T0p8GbOTnnDXhLw5DeHhkPi/YFg
	 CEOrTWx/VqiqsfoXBn5PDkqtrQX8ckD7BDpXqwtmkmC9ag51YCfraJXeQSAY9BRdGPauw
	 G93KnkLlqPDFxXAXlw18lk2deL9Fm70C0Ck7DrhRXo93WKAIKyG4as4FHmWIBFqWLqiAd
	 QHW5A0Z2Ia3DC23a7MZPsB+jF+zPqKTi5CJkUQCdSEqFSAmlOQvvSfZ3hfzOjA1Di9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApzUm3a7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7864606A327;
	Mon, 14 Dec 2026 09:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApzUm3a7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B431F00936;
	Mon, 14 Dec 2026 09:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240110;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ApzUm3a7VP3JgMJkueNDWvQlJgJHZhLioyzhGt3zp6jBYqtJBp9K9ZxUCHTYs1lHz
	 fnqP0Vszgu09hRcVrADsA5lZHeIY01g6qz8/D71K/+WAFqMuAgTL0DcuDckt6/Lxpp
	 Y6dfQYMf6/1tPvt4SPAn7dCtYCRhDQsZ+WrPiPu7g9XdWCCWqvg67EIKl+qqdAAZ6S
	 o0vDRfd0Zzs2D/NuZSXo8H3ITJiVcFRmjFduBVjk9HTSIcIBvFrLpcnBuXHGpNIlQe
	 UEh3+38JxGliO7gLU2EYkWVP3urAtZthxOyAIx+shM2h7BTtZmIWbWhg7iK3O4n0NF
	 0cTjC3NNS+WUg==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: Alexander Aring <alex.aring@gmail.com>,
 Stefan Schmidt <stefan@datenfreihafen.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-wpan@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
Date: Mon, 14 Dec 2026 09:21:49 +0000
Message-ID: <179724010937.3294.15993087010437518104@kernel.org>
In-Reply-To: <20261214091700.500-1-luob87709@gmail.com>
References: <20261214091700.500-1-luob87709@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
