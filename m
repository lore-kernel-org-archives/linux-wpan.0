Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284787;
	b=a/Cs7O12Hn1ATfIms8yyQpVCLAs5ljGdempuYtuNU9Ppql7Y4PeyVuszLqdZ3LSZXH1X
	 lMtAkFM+W70WSoQubcALZVIqPqU5J69ZaXrvMTd6hmLbeY+MXpJyOsBrvAA6FG8cfXp7v
	 9AdVE1MqUFywSQdy17VBTDuZ/zZC3R+VFDPqXlTkoija8j//xmicpI+c2x+eM9FfpSNF9
	 DT1b1EqerJdb9X3JsETOcEExlzD9XHSoZnZtPRQL6FdB4U4rgxFsfuOb6sMqyeouUb3CI
	 f5K0BkH7pIGPO9H7Jg6u7lBeUGmr7bW+9ifHQMLAohQ7bTvOm8K6g8fMS0Ac1yHp6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284787;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=swaxO2sgOB6eyey970cqGHgzDdE+0HlgKVMKnh2JaEI=;
	b=bYqusTCoZ9fepxYQJEXREIyape2+BGMETWNa0HuktID+EnH/8yOndP5zaWOl+7EyF51E
	 13uEbYfW81IkFg7eIVrspbDAhYdPcuPaobQBWJJk2B3/iQrpav1T5+DOWL8cxbT2mwH32
	 zdujreL5F66azmg2eatejK8PYvVq3gwq/JSl87/7Q1lue+REtLC75M0a0Xi50ixxCP9ZV
	 5r37PsupHrEekxefDRnEd0Ignupnk35XqsCoLTcggfXdNf/8ibEykoxnFkZibyWXRdsPj
	 dbNlTMTA4f+Y5e/Y4xFQ9kEnPtndMfSdGansYiUf4+Xp5qaLx6gcTn9GfwytLc+XopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE66606A32C;
	Thu,  3 Dec 2026 07:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 28576C07F4;
	Thu,  3 Dec 2026 08:59:43 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] ieee802154: atusb: drop the URB reference after a failed resubmit
Date: Thu,  3 Dec 2026 08:59:38 +0100
Message-ID: <179628477012.215400.6628154324037488262.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104021458.1468481-1-vulab@iscas.ac.cn>
References: <20261104021458.1468481-1-vulab@iscas.ac.cn>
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

On Wed, 04 Nov 2026 02:14:58 +0000, Wentao Liang wrote:
> usb_get_from_anchor() returns the URB with a reference held by the
> caller.  When atusb_submit_rx_urb() fails, that reference is not consumed,
> and re-anchoring the URB takes an additional one.  The caller's reference
> is then never dropped.
> 
> Release it after putting the URB back on the idle anchor.
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/1] ieee802154: atusb: drop the URB reference after a failed resubmit
      https://git.kernel.org/wpan/wpan/c/28fe35febc69

regards,
Stefan Schmidt
