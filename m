Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422586;
	b=Z/Ar55YyBUGYICt6Sn9Yjl8dUnrge8pcfDnTRd6DVhqIEYhqZYrq2KgC62YkV4r6hpiY
	 I6zE+Ik/zpTX5rIDuMC6mdAP5ql2SJhLSYvoNXdke8+YjBhjje12Aj4jzhd9NY5gFTfIY
	 i/+yQjSsOwfU5rwCN0XQJPRRTl4X97uszzktY9IYC8Ll/peUDkDXwo5ngACmszz2Og5Wi
	 HTHd8lb6SVwzK0SxK01Z31dEbUI8qbrHFNa+j13CsrdCRBiWrofLe0kD5Al/Ef4ESYUD4
	 TU+Hz8khKqhiFemu7adGcL5HKAWBqFMJ8NTdWi8ySM26B+5aDpVBQQdqAGFcjTndx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=B6CWN+4b+9C1BcDbHxeZmjTO8MR2gL9eC45tHPB8XR/zhHjFJ2PsbLDOmQ4cUigr0cMZ
	 SuCD6RecdzhUhUZjz88KhJg0EAX1Kl+Co28LTIWVzcfI32xSZVgkr06tSlqB4Q3aeXMsk
	 MMOiQJ8KgE+DH4x+NJo3QzSbBJy9cH9n2KbYKtGPIWBgXr5SUAURvZRrSwiaiGG+o0TyT
	 +fhPpQzkSwsFYPuXsE0QhhJEc/Hm4UNOCotB7h0Bc5SaafM3cAeyNa5DZM8bn1QyKLeDb
	 G1B4EKMfyiuWMji9Rp2qlqsEkEr3enbKUBZH+9U0gbrUSjBzIydQjKgk4qpxKZB17Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fV+r2phx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48904606A31F;
	Mon, 28 Dec 2026 01:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fV+r2phx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4E21F000D9;
	Mon, 28 Dec 2026 01:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798422585;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fV+r2phxwwYux25K/9Xvjay0t1RR8Oltj9wVaMtHw1u9p0P4ni3UwvkB/Cly1sibO
	 zdpWKupyQJzM1pnMs/24NCFaSL9sEjVQxx0kZikfMlJOo0N4ymNP1PIVD5eYRTw0vt
	 kbrJSRNQUS0IErhE+BpkyE/c4yv4bIyrkdhPDWQl/eQt2FKAOd3zdae351cMVxPog0
	 Phagj/oZvVGLyWG3cyOvnHmpiktsq53H149OKk/FggVdfLXeUbiSe+t9IewLG1AsCp
	 yFyNgsQGiEiWnhs2LmZrySf9JHZ6rpi5agNtYNETH/SBpRSAxV/gkSNdQsZUQZeGJb
	 MwTWdBrEcuhzg==
From: netdev-bot+sinfo@kernel.org
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: hwsim: honor LQI when creating a new edge
Date: Mon, 28 Dec 2026 01:49:45 +0000
Message-ID: <179842258512.3287.13618808579255629459@kernel.org>
In-Reply-To: <179842252700.2166497.4448128119785460760@proton.me>
References: <179842252700.2166497.4448128119785460760@proton.me>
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
