Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979911;
	b=sumhl885DpgbfzJqITrA0qNJB5txnlyTO+BAbmnLXQKc6DePDdJU+FLnjQNOeB3NAFZv
	 jl5NagGnQFZqnXBTansASi0lSAdh7vRGCT83W2M12T1PDMYVO9Cs7MEorzpbDhFpLj/Br
	 u3pCKeAyj+bb4NUUshxBkmJ0EH6Hm8syEY+RgJ4hA3/wkRV2vXXwphf71fM5tOHsG/CXj
	 TNImDldP4WeJyQflBMw5l0FwZg/2A4apaoM2mq/7R+vxYMby0lMrPXIXrmnO/Vy++vzan
	 l8yb3PUSXwkYCkHDMChdY5QQ1RK4tjlLm6SccRxpZaV2HcizKqAZw4RXyMgFsrRCMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979911;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6NbtIE6rMvKL0dA8BthA7kW01nsJRPooyQrxRS/p3Zs=;
	b=j3v5fW6+7nBSGZO51qnEpuZSTNYXMNJssd604D/gnVK0wFwxitu2A16rS03N84Z7xdL7
	 JL0gbIls7q8CzXwa+okRL5752l05gdpLvEYr4oAQY+qhgMSEBplpIU7G329hG9GcTYNdM
	 NdyVCbN6RBpj5sST63OqfLvrX1+nYuDySM3bWg8lihMer/Xvub50nB1aYEyiIpxgjFfKC
	 tGsqns2MeThO4v3nqAetqRb+wjtG/wPM2nnuKL+CRhN+t/WJWSuZGmj2LVe7NYoEc9N/I
	 IGpUQWZlMv1AuAsH9/90qp81WdUn5CFjOlPCPYeoWpJKi5xwDp31GI1v47XTyQdwb/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	dkim=pass header.d=datenfreihafen.org header.i=@datenfreihafen.org header.a=rsa-sha256 header.s=2021 header.b=h7HYB2TC;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB04606A681;
	Fri, 11 Dec 2026 09:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB04606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=datenfreihafen.org header.i=@datenfreihafen.org header.a=rsa-sha256 header.s=2021 header.b=h7HYB2TC
Received: from [192.168.2.30] (unknown [46.253.254.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@datenfreihafen.org)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 1A261C049B;
	Fri, 11 Dec 2026 10:05:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=datenfreihafen.org;
	s=2021; t=1796979901;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6NbtIE6rMvKL0dA8BthA7kW01nsJRPooyQrxRS/p3Zs=;
	b=h7HYB2TCeqbuBSgChNGBxaCjaXUO2TufIjBFUYVv588E4Ufd/gNGNyLL/zZenfmigeUn6M
	/CtTBDW3L1KHAmBS+0E4DkYzSoVO6ZrBnxKgNeb19UY3nc/jMPrC7XkpwoblmdEjVnAJT0
	03q8+Y/Lrpa+JwLuadeLWfCNL5In4Ap1v3jtjNQX79tEzNMTepHadK8Q1+1Nlk2i5sR3jE
	FK31hFu24r6eimcBJ6GcWXKiIN1EwYTk9QKZrzj5a6Yk8WdpVvsWQLZtxQMT0TGA2ZWl3E
	Vj+zerTswSRX62hJtnbiBk4HffsvaAe23o1JoXrenvEAXgy3kIrs0IfMCcYUTg==
Message-ID: <3afa0f13-34d2-4fd2-9e0b-08916b1218de@datenfreihafen.org>
Date: Fri, 11 Dec 2026 10:04:59 +0100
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
To: Paolo Abeni <pabeni@redhat.com>, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, kuba@kernel.org
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
 <b565556a-cc59-4627-b9c7-c13a03d2450c@redhat.com>
From: Stefan Schmidt <stefan@datenfreihafen.org>
Content-Language: en-US
In-Reply-To: <b565556a-cc59-4627-b9c7-c13a03d2450c@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Paolo,

On 12/11/26 10:00, Paolo Abeni wrote:
> On 12/3/26 12:14, Stefan Schmidt wrote:
>> An update from ieee802154 for your *net* tree:
>>
>> Hui Peng fixed problems in the ca8210, cc2520 and mcr20a drivers.
>>
>> Joas Antonio dos Santos ensured that frame submissions are handled 
>> correctly in
>> corner cases for the atusb driver.
>>
>> Wentao Liang fixes a pending urb in atusb and ensures references are 
>> relased in
>> fakelb and phy.
>>
>> This will be my last pull request for ieee802154, I am stepping down as
>> maintainer. Miquel and Alex will review/ack patches on the list directly.
>> It has been an interesting decade. So long, and thanks for all the fish.
> I'm sorry for the latency.
> 
> Quickly skimming over the contents, most of the patches there address
> issues broken from day-1 - with one notable exception.
> 
> We received explicit guidance from Linus to defer if possible this kind
> of fixes, especially when the impact is low.
> 
> I'm wondering if make sense to pull this series _after_ rc8, so that it 
> would
> land into 7.5-rc1. WDYT?

That is totally fine with me. Given the little exposure of this niche 
subsystem nothing here is critical for 7.4.

regards
Stefan Schmidt

