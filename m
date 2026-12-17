Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520804;
	b=YA4JdG/KOL7vrWZjqhz7ju74+5ecF0RihWNh0lfD5v7WReDKfpIGDdkVA9SuN2Vkp5i7
	 bcaN0VtnhM3KqzSrV+zgG6XNATT8Su9yNvaDHorb8yGvHp8gkO+YsmIkWDVtN0fyb19su
	 FUDwbjPlfN/2NPrQyO6HCXTbTs0ulP6Xsx1W1v7fD7CVen2qtgdIem2jazedNOXLYHml3
	 LZsNwSP7opNS7jiLm4enCuwER3cjGphcwW1QRKJuno+exhADHSXmHea/KdUwuQvsbzUg7
	 WaD2yG40TKe2V/GdsiPYKm+6Ifcs7t/p6W4KsWf/8dsgOyQtPeKGwQL/G37AL+MvbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=gM+8b1rbKbjnNpkOipa29PVDY08tVhJDOym8Rcl5+H0JHVQzJQWoDVy6T1CB/eVM7waq
	 qXgvZ4KkVyGKHpyBDLk3cfkgw50xm0R9Cb8HbFynmjDSXE27fhWZVCNy5IR6/UPWPZ/MX
	 35bZa4QUAps7n6RUb4JilxamRnqgTAbKgcsBzLPhcQFjQ7pvyOLDSnnIAbnODwBsB3WkN
	 KySBu5NzKSAUKvGFcFEcjRb8DpIhHltmVqfaucu/P2ibWe6XbPsO2WahbyJIFkPP2LVbn
	 dxnWxAlV6gx3pDxVPZhw6RsJx4XoQKAPvx5MlDB86k8ppkAFdGqaRo70mE89XeA2ymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm4a1AbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D56606A31D;
	Thu, 17 Dec 2026 15:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm4a1AbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D4B1F000D9;
	Thu, 17 Dec 2026 15:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520803;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gm4a1AbTeNX+N7eHVqAM9xf43vAmQ6LoUlpy64ZH8LQ03KnZNiIiRR1t94MtQpy0W
	 LtzNMECePQ+Vj6/Lm4UE5ghidPVw53BnV1f2l+f+FgcMNnN9hmJ9qsN8CyScuPP7Vh
	 /sV0nwnCN0ZadG0ns27dsr94k9kUimQ5O3/kq5HrBihKN3hn6piGnMLUV3TDVP3G6G
	 DHHoe+jnCe+j7jjfYb4f6XNPzn5nQA1xqEfgoP8RWx1DkHVFBfNujyWel51DqIaD5y
	 0HtrjwpNp/TLzXIM2OwO6q4AQNYJspsPcoh0om/u7VD5PhniE2gfYBfV6hWODjyIgM
	 7vxBJDlbTCtKA==
From: netdev-bot+sinfo@kernel.org
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-wpan@vger.kernel.org, Alexander Aring <alex.aring@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: 
 Re: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC compression
Date: Thu, 17 Dec 2026 15:20:02 +0000
Message-ID: <179752080260.3303.17436201498636568042@kernel.org>
In-Reply-To: <cover.1797519720.git.xuyuqiabc@gmail.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com>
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
