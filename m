Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653326;
	b=E7F+OEFCEmqX29Aq0b7tJgkEvfaXT1szYSFSnqXmQppQNAPTVVLMSbDvEykUdPYMi4zA
	 McLgKREc+2UvN8fY8Kop/z2zgqVyQ+B/9i9MmL5pWiTE7c4RY+qpiFQVZmXgJB46Sg23b
	 G+8a7vNSD9anN6j6HCnEsYAsKzgrDUkotryOEQvxXc0WZzVHUvwGyTR1hP4yhe1LG1v94
	 GzG55iFNHptcFK01L1D0F6GgWR4wRtAFQ8ODz+UYp2q/d53w0Pdu8gqIFBS5V14D/wc5k
	 LKz3XWc+2bJR15eeeIO92YH7t72HlWefyn3TxftsXn3W68hpq7xZ015aGU5dNA9VfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=eVVr8XrTmHvBwpONulnleWlhc/alFLqGgYF+1sOpA71esu3FAX80zPcdriWu/98Gb4g6
	 IbNYa3OSUrulgXkGNrpKBI42Q6Dub5v6YevYPoEAH4Sgd1aU5Luxle3/p14hkB0Dlgrae
	 3zaPSKNBb9Bh5ZZdZoVzso3twXpI8RSnYX76qkznZWfsk0GK7dxIQnMwwyRrAYqkSPye7
	 jTE++kRQ7VGi8qtUpRBui9aNFM6BLTbBpUlmFIm7lUSebXu0hMGpZd9vzNazaBpoJc2Po
	 5KsfyzLyczi87PIhr2CUrwgasDqqAaC7mFUoA81f92ZwzxYEmbjYo0t9dAh4uet1yUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO6dppxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DF3606A31F;
	Wed, 30 Dec 2026 17:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO6dppxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6BF1F000C2;
	Wed, 30 Dec 2026 17:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653325;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CO6dppxPouGCZmns7RTUZ/J0V4NXv3gZ0Np+tXnXtCKqQ6+n85b4laqOB46UrAzpI
	 FpYdfcOfnPQoSbuBdJTE9SFMLmNnc/n70OQ31Eo4mJCfcpwlRVCFehDvX4gGlhuFM9
	 4lWkvOXLZeXZy0B+bD9M31W7kW/cNkseHpk2vJzcUbNVZ3k1nqtYKbyWxIyBGfrLx4
	 FMWsR9vbVwa0zZLUeR5ZcW8qDxwZpi7okMCpW9D5+cxF2XFfgIbdxe4uV6otRy5b8D
	 WrJV65Y9++Uqeowg0zMgpqejHpNPPhLilVnbalTWcVdiZ5hCIm/zSMStPV+VWRh7QY
	 7ApjokJj5Y4bA==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
 Alexander Aring <alex.aring@gmail.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Fan Wu <fanwu01@zju.edu.cn>,
 Hui Peng <benquike@gmail.com>, linux-wpan@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH] ieee802154: cc2520: disable fifop_irqwork on probe failure
Date: Wed, 30 Dec 2026 17:55:24 +0000
Message-ID: <179865332454.3287.16967898681207677773@kernel.org>
In-Reply-To: <20261230175145.1826928-1-0xbeac@gmail.com>
References: <20261230175145.1826928-1-0xbeac@gmail.com>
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
