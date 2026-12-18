Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608563;
	b=BXS6ASIXAgSiGqMtXJA1e+9LbvJy5pvNW+aE9Cgs2yIsZpwbj9cu5gbrJxB9t6QaiO+C
	 pHwRXq2Z9cAwbJqpMAw/KAGefmJ5c+Br5+BYaY5xiqbk/p5dNLRqYytt05lcDnwmMqGe+
	 ZuYSAOrLRwUQGklBw2YAQ3nc9Z/DaW3nV5OdWJtjz5JUgcx75ckxYmBrUuT8F9124pJs6
	 IaIG3+Shdv+FHrPGOKR83fFZL7hHYywoqQYdAhVjx7iSDQxSaOkmMAPUfDfEqVad2+XYX
	 6FsxorRy03TR9GCxscgxEl40vdGfaz9MPDnhGpBXayPr5hQG/tGmPvtkykXVA8Cwxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=km9q/L7oolYDgxXP3N3Dx0aa0f0Ku6auRj4PY/9E3kg=;
	b=yZwCsvAKub/0pWojKEhAbUY/ShMuw25ooXI+LpNub1GCd7PgBYbXrJ4ijw2E5+u8sWFj
	 VgT9vaxcM7FdqaTi54fkmJQERuuLb8imNRBQT8Q67zTVGT8oMyYIz5VOvFkxjFkKxnV6N
	 SR+kH++69kuiyrZBdWj7JkBDQh2+aHr+pVxZNmHPbq5G3SHwAa7sxHi5pAdclakymmmmo
	 7pvfgWFKdN14XJeKpiKS/5uyFvzbQB5UUTrnqJo+ILRqXPdb6zG+TsDXa9YarvZGedjBw
	 D7KtK5qZOUnViqJSr/30+FNj8TT78TeuF18mu7nayvMQzzOpdbiPJ9gvFGKTRjljYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVWmGXU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F11606A32E;
	Fri, 18 Dec 2026 15:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVWmGXU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381C61F000DB;
	Fri, 18 Dec 2026 15:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608563;
	bh=km9q/L7oolYDgxXP3N3Dx0aa0f0Ku6auRj4PY/9E3kg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eVWmGXU4124/XxULd8C3llSDkEt94q5vKKsb3DXvefQp/JMGQIkKKfsuFvo9pu6HT
	 nr7973W8OQD2QLyNq4oR3BYXlpV3uLul+UIem0kJ6tVIQ1yM2vt7NQlkkEPmGb17lB
	 WpbDbKhSyF4DaDbdDICFj8BHBy9zxEQh7mgseFGMUay86Dy5JydHYA7ASOms6nAj8a
	 Kb3ML+wv76Xg3J0YRTyYda/RnvtGNWHRA9KJEeodV8t7bafEaHQxCd4V2oyEi4o24W
	 m0UvYj5pkY2UiWMdCH9hxYzfOh5ahMjslLxoz2+gXmrf1sGn6F7Vp+scuDrnmvnFMt
	 VeX8SonvvdU3Q==
Date: Fri, 18 Dec 2026 07:42:42 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Stefan Schmidt <stefan@datenfreihafen.org>
Cc: davem@davemloft.net, pabeni@redhat.com, linux-wpan@vger.kernel.org,
 alex.aring@gmail.com, miquel.raynal@bootlin.com, netdev@vger.kernel.org
Subject: Re: pull-request: ieee802154 for net 2026-12-03
Message-ID: <20261218074242.48f8328e@kernel.org>
In-Reply-To: <20261203111447.305861-1-stefan@datenfreihafen.org>
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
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

On Thu,  3 Dec 2026 12:14:47 +0100 Stefan Schmidt wrote:
> An update from ieee802154 for your *net* tree:
> 
> Hui Peng fixed problems in the ca8210, cc2520 and mcr20a drivers.
> 
> Joas Antonio dos Santos ensured that frame submissions are handled correctly in
> corner cases for the atusb driver.
> 
> Wentao Liang fixes a pending urb in atusb and ensures references are relased in
> fakelb and phy.
> 
> This will be my last pull request for ieee802154, I am stepping down as
> maintainer. Miquel and Alex will review/ack patches on the list directly.
> It has been an interesting decade. So long, and thanks for all the fish.

Pulled now, thanks for all the work Stefan! :(
