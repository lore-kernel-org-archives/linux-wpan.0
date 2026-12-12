Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083407;
	b=XSKAaMwR8zm7CBU4NAnRmbvgLjvDv8EK/aU9baG0DeamBL1AXEGQO9WMzYq/HdMohHq2
	 VmrVIWuOfZNCXnPHHv3yIIruXw0athrWYAD+CgQeMDQ3OtssQNoCbfE7aetn26eY7xRVn
	 cyEW07q8o/+bTVMs+Kcjs5R7xsYlX0whWx482b6fYDc5rk3zFzYgpFA2dWCOzyxSeqkRd
	 Y2HYt2g2V7aYJRBpZu/wpT7YvAtFtRe/RHtRsFHwqkssqEBk+7w6l+gzFr0MVqWvje93J
	 K0A6QYW0WhTAEm0u4yo2HjhEuWA+lGtu+PuqYSrbUi1d1jGfzaaZEYv/77NT9U3g9Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083407;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ag6Q6htW6JUBhhQNwTCiyKBx9G3RtiTrsdc+aQldMj0=;
	b=qMWWB3bBBx3uJrv/W+PvuiCFOzBS82QyvRxJwkH0GhddLKo2KjJGb/b4Rb1+bzeZm/5a
	 q90uR3uWEDQ3VRWWyUdJtXZu70xWW4G067oUNHvLAljehHtSba9I07JJh2tWHO2pBLg+i
	 HHA5yqO4QctV2SfwxALD9hcAz2NPdUQE4I5AikjAqG+6vqvEwng0S9pPVmuz9JOB2AMUh
	 hqPP/4b0WLAQQl2VghGTmV6eed8JxH6APgE9Zmy/Z+EFNUql9LYZHWFl5O+CKDCwrd8Xr
	 EP5cC4PiX9GIoU2y0jUK0JFX5YpVaH8I09BM9x7MwI8uY+N4+1HHZ6pnZZm9j/3Jnkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrIcdbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3087606A31A;
	Sat, 12 Dec 2026 13:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLrIcdbd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083407;
	b=KCp4sQIWUrCPPeNQce/4FsNf+aWrGZrTJeDM90rWFjAYa7uJILTnTI/qWUaHhrgNsV37
	 8zvYQaObgyUDbPk+X1zgjOJJ7M/TEvO6X9cdw8CtH+xEG3kO8fBoLGh9FWrmi6C3M7xbd
	 9S/nuDSfWPBPkF7xaTXgaye3BoLjmSlaX13TV+DybaGaCfGVvsWrRMMzS0vhE/WW0i3XO
	 W+KI82uKBtSmKN8bH8RHA4VgST1qhGtcrnbJAr+KcrQlND90ocazXWgBCIy+RDVCXHZBQ
	 dS277M6pLV416+a24vgni6T85KgmaDGGvFZaBoNcAr79gNVwaQR69xMD8SdAdK4OBIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083407;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ag6Q6htW6JUBhhQNwTCiyKBx9G3RtiTrsdc+aQldMj0=;
	b=PLLGOgHhd+htwRWpPwAGFG20SPa24RFSB1FtMMlz0KLEUGihk0QBRz+zhQnV35aFWawx
	 5likFWrACkGwt/VDPeY2PIYFdnHCbVFq+eQ7ss6fJvyhgFpGnZmDslWwZA+z1o3BOZ09s
	 K8SPRSGmin9J/I2gWPw94E7kqO9AoKoVpsmFISDBfMFJmfCIDin6nkWE9YDfFHgJfay2m
	 CUw5tMc6THhx84yfFfJX5DdH+c10nW9FL343/qXrEBLaxOaHUBB9zGcg0d21DVCh5GIoM
	 OPmReY+vuvLmuEMs9dBTcu5kExzltif20YpMxYbJDVRzs7JYV1akgV3LNjuLGOz5Ydg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92CFA1F00936;
	Sat, 12 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083407;
	bh=ag6Q6htW6JUBhhQNwTCiyKBx9G3RtiTrsdc+aQldMj0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NLrIcdbdZIIAMNKVK5mkbyKEQILN9Ehbxs2CkOaCZ8We3DsrTHX6z7rAmDf418vXC
	 eYWWeTpVA4pCewqqIlhNRxdVwZD8Ul/EJOi1pOqZYHqrS+i3KxdAParu2yDovZssqe
	 8JeilBE9F5daC477T1qZzNNxBE71XNKdIOMDnrWhShnEPsfxld7H/DosXQiKjXQtnk
	 pcCPJHHJZEuUE8A0cE6ZMVNu5HpsGR/ZP84Bxnc7/EacOaCEJ0LeY0jdPvsN62uKmj
	 DgVL16QOqUmAdzp8BDcprq7A58zud6dAf7Zc1OtnlBqDT7FP99HyuC06Xiu/I0vue0
	 e1UKKXb2Eb7hA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E783252EB5;
	Sat, 12 Dec 2026 13:50:05 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH wpan 0/2] ieee802154: adf7242, mcr20a: Fix the IRQ balance
 of start and stop
Date: Sat, 12 Dec 2026 13:50:03 +0000
Message-Id: <20261212-ieee802154-start-v1-0-ef74692a0b69@gmail.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAxRHWsC/yWMQQ6CMBAAv0L2bJPtqmj8ivGwtCush0q6RUkIf
 7fIcSaZWcAkqxjcmgWyfNT0nSr4QwNh4NSL01gZCKn15MmpiFyR/PnkrHAujiKH2CLy8YJQszH
 LU+f/8g7fkRM8dmtT95JQthus6w/+fKEgegAAAA==
X-Change-ID: 20261212-ieee802154-start-2dacd600a370
To: alex.aring@gmail.com, michael.hennerich@analog.com, 
 miquel.raynal@bootlin.com
Cc: edumazet@kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org, 
 andrew+netdev@lunn.ch, linux-wpan@vger.kernel.org, pabeni@redhat.com, 
 netdev@vger.kernel.org, davem@davemloft.net
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083404; l=1096;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=VeXlpRGbILJFX6HySyUkWjsPC/N6p65KsWihNXXW8VQ=;
 b=5jdZg8rsf5687Jfn2qoAm9lYr3KTXqlD17WYxsGrtjq4dR9Ls/Tg0wvGmGc5Pg3NoYBsitIdh
 kcu2aGTiuXiCkUZZ1LqR53jSgkUXjAe2W4gMb3KZmVF3UAGyt2vkD9O
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

adf7242_start() and mcr20a_start() enable the interrupt and then do
more work that can fail. When opening the interface fails this way,
mac802154 does not call stop(), so the interrupt stays enabled and the
next start enables it again. Both patches undo the start on these
error paths.

mac802154 can also call stop() when the device is not started: the
scan cleanup stops the device again after the scan worker has already
stopped it, or after a failed start. Both drivers disable the interrupt
unconditionally in stop(), so after that the interrupt stays disabled.
Both patches make stop() return early in that case.

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1); I don't have the hardware.

---
Suyuan Wang (2):
      ieee802154: adf7242: Undo a failed start and skip stop when not started
      ieee802154: mcr20a: Undo a failed start and skip stop when not started

 drivers/net/ieee802154/adf7242.c | 14 +++++++++++++-
 drivers/net/ieee802154/mcr20a.c  | 16 ++++++++++++++--
 2 files changed, 27 insertions(+), 3 deletions(-)


