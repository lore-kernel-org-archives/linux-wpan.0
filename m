Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199535;
	b=k+IVItB46iQdtv3qtsBDnz3krNW8riIuppETqMjwVqD/96zh4sTTlLf8gZ8CzMXAc3YZ
	 2/mISyqKE3XKg/+8mtIPjVylqlhcnKdbh1BTIa3moaLBRaKV/LeiCephiBkIiTURjIk2B
	 2NVLt5wj9LneYWnOMoID/ImU6nhzuudfn+768/Ooy9xW7GURl58ToP9Xngy4ICLPKBSKu
	 2js7xVlNLnhePhoee9St/fNEJFQfZhfxh+yQydSmP3SY5dffcXckhpxT/M4pxTj91oOQM
	 7U74KHdr4zhPwFJlvFaHkpRg6POZSiuGLlIZKDlUMn9p3OQzI3DPF1wvWoY/lE2wNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199535;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JsU/KCW3NjI1m3h+w3oYXgFyacPPrtkmyMrpAN/xX8o=;
	b=N96ICjCnROw/FZP+p19zB/EdYmRFvO1N2EPi9J0KsKUEqad+nSSmEtyBe/MBf7ifPjOM
	 zCCeIIWdjVt/svQeoAjOCjxVd3zP8UHuFSbfIZqvSeUWpEd/IrJ9ny59D2EKojiSYRK2B
	 XjDkfCL3ZMb3o1+dp4irITCtCFEGeNNxOLk62kABEcO/OlK/yZPor31iSoZVTs/QUxesK
	 VAjZKc1dygfvWIpHUpzCFdznzRIZthiJNvSvRL3i16hWQJvZAEwAFQIGnAj7Fa/fhr3Eq
	 eHGVTThrcvQtJPS91Nv1ZUXBFsE94VJexxdDUeDUjzF+sM5AtaTPZvtjvm/ri2YsjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDE1606A31A;
	Wed,  2 Dec 2026 08:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 69ACDC0B04;
	Wed,  2 Dec 2026 09:18:45 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Wentao Liang <vulab@iscas.ac.cn>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] ieee802154: drop the extra phy reference in del_iface
Date: Wed,  2 Dec 2026 09:18:38 +0100
Message-ID: <179619949876.3922458.9503553453874675855.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104022809.1484165-1-vulab@iscas.ac.cn>
References: <20261104022809.1484165-1-vulab@iscas.ac.cn>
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
Content-Transfer-Encoding: 8bit

Hello Wentao Liang.

On Wed, 04 Nov 2026 02:28:09 +0000, Wentao Liang wrote:
> ieee802154_del_iface() takes a reference on the phy of the interface and
> then looks up the phy named by IEEE802154_ATTR_PHY_NAME, which takes
> another reference. When the optional attribute names the phy of the
> interface being deleted, phy and phy2 are the same device, the lookup
> reference is not dropped and the function later puts the phy only once.
> Deleting an interface while passing its own phy name therefore leaks a
> wpan_phy reference.
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/1] ieee802154: drop the extra phy reference in del_iface
      https://git.kernel.org/wpan/wpan/c/aa0363c1b535

regards,
Stefan Schmidt
