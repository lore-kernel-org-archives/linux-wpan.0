Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979649;
	b=pLQouMbEpHH1/EqOUhin5KBDwNiKVerBB8bhlhar3eSNTkEBxwfexnfonOI0yurJpZrO
	 5CzbAyybuF3qn2mswECKfRStnY/Kcsy9RpIzbOdTdnCO8cAuy+Yo2QdUsmEpcvLtfMsh0
	 PUm9JCeQWcYlv8fyA4T6FkkT98dnFhTOlVNxkrLGBiRoomc4NeY7M8XHmtsya32KOgvjw
	 xfJhMQ9a/vh26pu8yYhOaTMoFVp+prGEvTc5kqN1oUpxe45ri9LchlDQZS4slvx+KPISH
	 PeCP2p7fDs8A5szk7CWCx9QcC4MMgL0Dk98S4YCyq2toD6HP0rVUUljJymCancy0kZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979649;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
	b=iV0eV+J8zvHsXprtlCSn+V0+VQeXChV7cbnnxs3u5Qy56sgJXA/+h9Cvz/GMxrm33r2T
	 JT+1bqTi/8ipYa6mvf/7Tf/p/i5DcP/8EMbz/cyNbC95WyEpbraN0CY5eyssHSQKYY0yn
	 wA93QnJxbH8cOtIcgRznJDzCh7vyohWegQOIBJf12tgfrBoqFGrtvl/U4S9p8+SkR2it0
	 9TT45WfVG/hbjvhtqKDxUz1n6M+Y/3qeWv190j8UOCIuzZ54uV9BxVV4oBKWnA+umhTOl
	 uyAKYebrAwoD6zOAZr6/u2bRP4ElBZn3Ep99z1qwXeWqH5wz8W0Y2X39B3C4WAEbqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsGEajIt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SIVRpy0c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75DE606A681
	for <linux-wpan@vger.kernel.org>; Fri, 11 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75DE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsGEajIt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SIVRpy0c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796979647;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
	b=NsGEajItnxNCRUJ9sDJxbHHu+YgwvcwfUjJcFLkRQr9OOSuufgzPSmTTa/9ZSdgDm05OOg
	Me5i25KQwj1sEfevDjw+yHHaqvjNvf/Wscmh/O2nogC7uclHnPvaSd4Z+sMdg2HLLB5cDE
	0Acso8PvTEj5TZxNPt5Otiy0gZ0TXG0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-488-cw8gVFnoOoaRwRLVoKVYjQ-1; Fri, 11 Dec 2026 09:00:45 +0000
X-MC-Unique: cw8gVFnoOoaRwRLVoKVYjQ-1
X-Mimecast-MFC-AGG-ID: cw8gVFnoOoaRwRLVoKVYjQ_1796979644
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4db89ee9994so219463f8f.2
        for <linux-wpan@vger.kernel.org>; Fri, 11 Dec 2026 01:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796979644; x=1797584444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
        b=SIVRpy0c19gb8h9iQbYD7gBRKJWcYDNtuA32Gg0q1oWOHPHDIurFCwUZ+trcoqkKeL
         VaPzlI3BOehmR3tnDMpmcmq510U1GOdGhSTdkuQZFe1FBDIo/VI+uJsMLsKhwuSQG2w3
         kKe61jfFq/fM2oh4auBsqFy5IcNvq59GYQEx1+sJdZJySYc/jgd9Wy+Wg2+ARMhTnnRr
         eSoN3bdxKXCfArRnaOILQj9cqQ6jmQfOIVxK+ToTklKkcFaFYyaGlcu27KysvckHBaer
         mZVz6sJyB+wT5ObFucuGcMCGi8I++Ouf5IXFyJd6OisebD887CbtmAm5Cq9nydaY3oTT
         f4eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979644; x=1797584444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJqHwS2J3p+DRD7cp0MgwXb2jSr6wCQIi7UlNBHZuKg=;
        b=h0PuNXsZoOsYtcMtebmEFSS9vg/GqRxRweQaICASUJ/C4wGQmBrRpwUPtmB5UCSA1F
         NQQlzmCnyeS+VR+1jpFXDTbCrk3ZASYtjJVNQWYjocYc4Kp5PwrERIFBZ6yY2AqSscoW
         TltZIBVVe/C+8QOeLWVC6VwEnqA+okhdsOedZ4LTPEXXdwY5ff0L6d7OJog420EgQsM/
         kjqtC9T9Orvokqwt3dTUwywJ7AcuLn7mIDjcMqSoDY3ET9LCY5PkfJkkB5WupUnK+DrE
         093usSgjBRMO2gJWVAuktqqkxTs70KSsLpe4lROgvE6fDVcxuRVvuyHJT5t9dvb5hX2D
         A1Ng==
X-Gm-Message-State: AB4q+uHezwlii5aNm2FKJzReLcjjzmFIK0SQWBUhVnNcxU+NLY6VQ9zd
	byfo8qyH+/2759l6YLTDkx0WN8B4C+zrTOjsly0YOYpD8hay3/RpFWCBAPFrb1jZML5HjEQFUpW
	7UXr2gEmTRs+yrYeUs5igK5AodsQonyrAsWi7D/PIy+V6n+VekwQH+IbVA5kp9Rc=
X-Gm-Gg: AZFdTZfamVSD4vrEIyykV4RzogqEfisq8vTDrQx4oxcSwD4v+66JLxVHC+I66GU8C8R
	rSkDzanjftoki5uiRys1TiAb9kE84y1Ps1/9O7W8vonLcnJYq0qepwZXQbTesjMrM97iI66LTEf
	QAZE5NYuc2f4xzI3UG+oTQtFdQMSf9zSxfKfuoVjhvEPFqM3XmQe1vdHQbEhSAn/ieESo6DeaPw
	Md1r+E4eiPJuCdILDln3aZuZTZuSNqUipJobCcPOI2uG6NxJkPYAuukxpQpldxAxj//FmuOf15I
	srVs9AylMAv9hzzRFL6XZUApIUJ4X7aTMYidkfMugzHbcAeswVRf2FNOBGa67KFjHKXL0alvZrc
	xwZcREK0keYRNrdXK26hax2dtwbsglxlCnENYg3/UrANf5Bw8s8blPL1rzc4nzMv9VDgYwgsd2n
	ORvx/Ws/tgz7Pus/TOSI8oVYpJ3ZImHA==
X-Received: by 2002:a05:6000:2ad2:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e33d82bd6amr2008729f8f.40.1796979643145;
        Fri, 11 Dec 2026 01:00:43 -0800 (PST)
X-Received: by 2002:a05:6000:2ad2:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e33d82bd6amr2008601f8f.40.1796979641994;
        Fri, 11 Dec 2026 01:00:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm3957753f8f.18.2026.12.11.01.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:00:41 -0800 (PST)
Message-ID: <b565556a-cc59-4627-b9c7-c13a03d2450c@redhat.com>
Date: Fri, 11 Dec 2026 10:00:40 +0100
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
To: Stefan Schmidt <stefan@datenfreihafen.org>, miquel.raynal@bootlin.com
Cc: linux-wpan@vger.kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
 davem@davemloft.net, kuba@kernel.org
References: <20261203111447.305861-1-stefan@datenfreihafen.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203111447.305861-1-stefan@datenfreihafen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 12:14, Stefan Schmidt wrote:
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
I'm sorry for the latency.

Quickly skimming over the contents, most of the patches there address
issues broken from day-1 - with one notable exception.

We received explicit guidance from Linus to defer if possible this kind
of fixes, especially when the impact is low.

I'm wondering if make sense to pull this series _after_ rc8, so that it would
land into 7.5-rc1. WDYT?

/P



