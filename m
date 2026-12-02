Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199761;
	b=rWl0c2eni8zjoWxkCpUWxX2ozc5wP0BP5K3OXPdTwc/TbRG24UFZChIoUae6NedByhZ4
	 4QARVPqngGzBX04V2PQQsELuxbZVJsgXr7KVMV7QZ9+ddIZlwxbmPs9C+27lWC+joj4Ql
	 gZgl7e95qrdevqkDFEqstrNjhZVfgCcyznWenakCZ2hIyV7lxlzf0nZO5dIEDLdyCAMeA
	 zmODHWSOZq3NA2yfWosbuiAHTgVQnPcId5JmjE7Ip/OTM1UIg4uQsOvvEGOgLig5NoUsC
	 XAr7ug4KCqlPn1BoVq/8TVhlufd1ii/YdFaiZZKmwVppvFL/czk2kONRPaT9B1v16VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199761;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bpW5tsr2+o+/jSxBZ9GGYEblsBw5loVrcgeTkeO39KM=;
	b=bpQ6dXgb6NrEXCaRA00x6fMvjBywJ9M1YcZJZ5BhspNrH46Zfnm0OYa28CW2nhgrboRA
	 AOPEpo+qWY98zVVJ07NagJ9DNuRn4n5fUhy5D8tiUg6dghxaj5pdM8cAmtgI1K7hYqbA/
	 9sKi+svzVutFXRpeLu5g8pnx042Q4gPheSTsS31yQcerTjAwwMlCymk9hKsx/Uc7zGhm+
	 ppipGUJ9taoyzBc76vEG8l9uSDI2hrnG0meqoAq9476KbCWyBeyA21iI6ui0N0YvMRvNs
	 5WtYjcNM7UzkF5G4bnv1Wi5/NS7qto8RCuMYbn9hKq+zfhtqMybch4cPfV6bdzfsxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E331C606A6A9;
	Wed,  2 Dec 2026 08:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E331C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id CF1C3C07E6;
	Wed,  2 Dec 2026 09:22:38 +0100 (CET)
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
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ieee802154: fakelb: release platform device if driver registration fails
Date: Wed,  2 Dec 2026 09:22:34 +0100
Message-ID: <179619974992.3931075.2260015051099513584.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103102854.1340581-1-vulab@iscas.ac.cn>
References: <20261103102854.1340581-1-vulab@iscas.ac.cn>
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

On Tue, 03 Nov 2026 10:28:54 +0000, Wentao Liang wrote:
> fakelb_init_module() registers a platform device and then registers the
> platform driver, returning the result of the latter directly. If driver
> registration fails, module initialization fails and the module exit
> function is never run, so the platform device is never unregistered and
> leaks.
> 
> Check the result of platform_driver_register() and unregister the device
> on failure. Also check the device registration result, which can be an
> ERR_PTR, before using the stored pointer.
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/1] ieee802154: fakelb: release platform device if driver registration fails
      https://git.kernel.org/wpan/wpan/c/c113890c5450

regards,
Stefan Schmidt
