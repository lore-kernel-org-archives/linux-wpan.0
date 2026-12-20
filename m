Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784101;
	b=VZeBfrbfLF6+wN7ho8u9LZKZKN/S+saA31W4THZTjN2lP9koZ6Aj8IB/xteXRN/Y10Ly
	 ioSKWNJTTRHdASIe+pnZj0NvUVaaYGnvGd/+rAROROqdxmtY2u6YW1rCjewQ4OCh0CipX
	 kdmhN0WXZYGSCeyySeFSYaD0cxUI/txTEVdYe5CpGxKBd8UXZHoD86u1l1cSq/elDiQMg
	 dPWyrK8U8QSBQrkISz+RLXJQwItZ1w92f/kZXRqgiJCojHQgtLGnEQZnKIuGVk+0HUyFH
	 jirlaspQnopsku0aeP3hermtyCZ84jH+zXakkh2Gm00cKtSoBEEGA/TmwWc5f6kg8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784101;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dvay4KJu7HT0JVSTtY+Boxkd/QGrVaLRSGBeSexuBMc=;
	b=eGI1mj9s5rW5c+HrbIf0R5byKWgr5PDEkv2F8dIb2JI9jCl/drmhqD7ueFXpHAXShjCE
	 vuEMpvWttBlj7GxWoAw2AzsycB5Z+G8+dkfaYcNRhVZg9xwkN2FJqrsvDCpLHWgmg3+SB
	 e1KromJyzaJ5NSLO/Joaed83+gWIvZGPUVQZFmY2RoctD1liCknTwBpz79jI4Cfn8SbOt
	 kTOzwI/G6McEmA4hNi30RMsr+mOyCxlOAn8mIcw2DQQGitnQXEUyYHMJWo71QDJTXcGUu
	 XyA4SUGCI+1qjzarjZ1g6NTZ9r6gPiLYGd0leMSB0xSbeihcrArf+o6NarltnpJhP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	dkim=pass header.d=datenfreihafen.org header.i=@datenfreihafen.org header.a=rsa-sha256 header.s=2021 header.b=BGOnWKLL;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C05606A31A;
	Sun, 20 Dec 2026 16:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=datenfreihafen.org header.i=@datenfreihafen.org header.a=rsa-sha256 header.s=2021 header.b=BGOnWKLL
Received: from [192.168.2.30] (unknown [46.253.254.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@datenfreihafen.org)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 6221EC08B2;
	Sun, 20 Dec 2026 17:28:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=datenfreihafen.org;
	s=2021; t=1797784091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dvay4KJu7HT0JVSTtY+Boxkd/QGrVaLRSGBeSexuBMc=;
	b=BGOnWKLLljVqaMfsGTLciDuqSzWsbqYK3+3WpHDoDMlnD1pw6VHalWxyMu/LsW91msJDEP
	A7AteYUoPiG1SiBHkKio23J/ghKZXgcR8nQ4qYLIxf1VKxGWLQHOrdSY6dqEqGqbbs05Dz
	s0WBOHCYV9aJWIHF4L06ZdEQcLxruA29HJ1GSrd8wAtme29HUg2k00ogCn1LENA9UgB54X
	NC9K0E2NYq4elsYc8Q6k5jCC0LEU3PYrC8xcMqsXFc7rBX9Kgo4fc6kZSkPerI8tqqNonK
	N2XXEgyZDqwzA846k0gt7SnHhgQAHmtdbAQWD0Kk5fh9bJICXQFHkjxLXmOPuQ==
Message-ID: <909868a8-9a47-476f-96a6-7a5d6c859856@datenfreihafen.org>
Date: Sun, 20 Dec 2026 17:28:05 +0100
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: pull-request: ieee802154 for net 2026-12-03
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, pabeni@redhat.com, linux-wpan@vger.kernel.org,
 alex.aring@gmail.com, miquel.raynal@bootlin.com, netdev@vger.kernel.org
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
 <20261218074242.48f8328e@kernel.org>
From: Stefan Schmidt <stefan@datenfreihafen.org>
Content-Language: en-US
In-Reply-To: <20261218074242.48f8328e@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Jakub,

On 12/18/26 16:42, Jakub Kicinski wrote:
> On Thu,  3 Dec 2026 12:14:47 +0100 Stefan Schmidt wrote:
>> An update from ieee802154 for your *net* tree:
>>
>> Hui Peng fixed problems in the ca8210, cc2520 and mcr20a drivers.
>>
>> Joas Antonio dos Santos ensured that frame submissions are handled correctly in
>> corner cases for the atusb driver.
>>
>> Wentao Liang fixes a pending urb in atusb and ensures references are relased in
>> fakelb and phy.
>>
>> This will be my last pull request for ieee802154, I am stepping down as
>> maintainer. Miquel and Alex will review/ack patches on the list directly.
>> It has been an interesting decade. So long, and thanks for all the fish.
> 
> Pulled now, thanks for all the work Stefan! :(

Thanks for getting this in. No need to be sad. It's all good. It has 
been a good time. :-)

regards
Stefan Schmidt

