Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982457;
	b=yqqMcGTS57R356IIh6qnvpF07O7X+uui5Y8e8NW6cjji4Wdq682+9jwc10ojT+TP1R4T
	 6zjKoWfcGXDorMW7gR8CkM6C6SVMX/w1AfaS9s6x4S6YH/aOCzZZ1TAv+q9WZcsr6dwCT
	 ueOInUK5GIoebQOLap6+6tgOR/uQ+6kx63cb3ceBsI0EcSPm3ELuxBzda0ZSz+3PRantK
	 cwCIXlro+GXUHI69nvd0h7zfPHIwGP8iuGg8i3e6P2yECcsQVBN0qNCb57ktTw0LVwkLr
	 uNIhCBXz0APyvzzLYwgdiQ+utebrCMaEcFaucH++zit+qHxPx0X616vmGaGJg40S8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QcZvphQX1u0oOg8C0GrcgBWkoccfr6mwWxM4cayVKvU=;
	b=eB827WD3lIiEyY1c9v8+3Tyhk0bDdfGF6j4w5LC9RUgwUtaCLwbSy56NyKZ7LWdwbvVu
	 Q4W76LnP5kDkuFw8iIjIYpErO6SeFoh9coi3OgPxZMIfdzHIofr+aKCrG7ykSGXKxyewu
	 fUZY4T8VjLNT/vNJ0hqf85VMsfXLMgi9DWhujOQdprNEFSx1MMtYkQmkO9rivin5/g4N8
	 O5McW+YrNtCSuZ/WdnbCzEEHRmVWEanFoF/w5dQOSP4oOZJIrYXA7ZxY/KwAtoPe7zQZK
	 1XUVplkk7ysgl9aj0OGY/BJ/8THHH+swZkCRUiA+o/FnLsbh03pyV2qzFyfhSLULwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCgs4pG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F9C606A31A;
	Tue, 22 Dec 2026 23:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCgs4pG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250081F000D9;
	Tue, 22 Dec 2026 23:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982456;
	bh=QcZvphQX1u0oOg8C0GrcgBWkoccfr6mwWxM4cayVKvU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SCgs4pG9/7tAvCyvp5MZ9dyas7E6H61WbZk5z9DMtM4O2aw5zWh99Coo1vSCgphSn
	 /nNF35+EgNx2dLV9+Q0/OadfgXua/h7yhgo8iiSY2MmAST0Ic7qHnzSAQh6qit7a4M
	 l3BCOCd0BkILVn9v0K5ac0nODcItytAwoqAmEaKZhOfbUQSJXRJcxSjNttkNAf4mVN
	 UbVkEAqEYi/iAIedqRQO9BQjE6ed65UaK7dbcYZR6WSX0iz1YKqZ+jSBPqrjeN6TGf
	 Miawvnk1YWZdI3m4jMmuhjuj0s2S0XNNF9Ziacu8eGC3BoN+w3FzYEsXDcQAe9r4qV
	 lJc9rj491Y9CA==
Date: Tue, 22 Dec 2026 15:34:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-wpan@vger.kernel.org, Alexander Aring <alex.aring@gmail.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Marcel Holtmann <marcel@holtmann.org>, Luiz
 Augusto von Dentz <luiz.dentz@gmail.com>, Miquel Raynal
 <miquel.raynal@bootlin.com>, stable@vger.kernel.org, Ren Wei
 <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: Re: [PATCH net v2 1/1] 6lowpan: validate the headers used by IPHC
 compression
Message-ID: <20261222153415.47d12d43@kernel.org>
In-Reply-To: <6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
References: <cover.1797568681.git.xuyuqiabc@gmail.com>
	<6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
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

On Fri, 18 Dec 2026 12:37:25 +0800 Yuqi Xu wrote:
> lowpan_header_compress() parses the IPv6 header without checking that it
> is present in the linear area.  The NHC compression path also reads and
> pulls the transport header without ensuring those bytes are linear.  A
> 40-byte IPv6 frame with nexthdr UDP therefore makes udp_compress() read
> past the end of the frame and encode those bytes into the IPHC header.

Does not apply cleanly, please rebase and repost
-- 
pw-bot: cr
