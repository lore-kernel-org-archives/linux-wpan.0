Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696353;
	b=T6NOrX1HvbKH7F+ht3jeh6vhpzhkLKD722ZjrqfIOeoJjp9YhBSukS/JUipo4lkz296U
	 lR3DgN+DFjSarLPOLjMl/1UBuUcHrYHgFck5UBC1DqZ+HUyaiHVKHtkb4mdY0uFo0kmZ9
	 986pogw7psAbHiCv2cjpipHCl6TAojXckZNH2UEii+dDv4WZmxVHBMJfEsdBpTSvHAe4Y
	 wh7Glp5OZDcOaQqpSGgtNUz5HIjev7wc9V9dNV9a3L/LVR0RvZvtbK2RpbNmP2mmkZJ/D
	 mGOc/mbfvQ8zzwk8So4hbBE+hl72Lpaq1l2H8UY8osSOaQLzOZ3djBjvuA8yZtQihIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
	b=eQ3ouJbV9W6hi4Ff3WvjzO8yaJI6H7fFVzoPchLBFO83XW0fNe9CooTFnyZDJKeP1rCf
	 5fy02GcQ1SBUkApmEi9GqxX/dKiNfT/Jyr8cAJMvbB+bAj1bHiijmnSELBXp9FlQ9CAtn
	 rquKeAmlGK8gZtjAFNj6Eg2ZM0LNSZpn/WORxykElzZtvHjghvtQnG0cVGjAgz385XRzP
	 OeHfkbW9exdvDIUN9QdhVaxPC3+186fRJh/8eqI90yvqXBSwy/rh3+h+6JjmQ4zsTi00V
	 GhCIqHXCx4ujX82kZCQbsUOuRBL5boYmuNj4f90kqLgsw9GGwpRMKeUrfuDA3Ocwqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz45jmJQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BD9606A684
	for <linux-wpan@vger.kernel.org>; Thu, 31 Dec 2026 05:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BD9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz45jmJQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7607efdb3so69275995ad.3
        for <linux-wpan@vger.kernel.org>; Wed, 30 Dec 2026 21:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696353; x=1799301153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
        b=Yz45jmJQhXAlWfQ73/WiN6mDzbHi42ON9Vgf16F6K9H3/rOmcdsTqioxRpNVaYpPZx
         0PMhzBnBJqjMvqN49+KkIEsaoYiEJKdKuISIQ94hhWCL9f/cN4GVs1+myWKUFxSAfOP4
         3HB3/PUKVqRINAlpUp4D2SUfF566DMenb175WH5sgYSaNCi5HkrBZu8WHj8Z1nit8KsE
         L91QaHd/L/RWXsiBueET3fL/va0fke4qcfEA5+6PJnA2mRdTNPRlAr6KjouATXHmu1wd
         Thvnf5bpwFcuL9Yw0lkvQoYS9+PMCvEsXB0EPQiaJUS/Qw9Q6kt2dZnxazqr2JY6OuQr
         q58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696353; x=1799301153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
        b=1m4XsHcV6ito+3gEY4FUoHZxFJI4X/I/6Z8vhQs29QObX96iwmIHkyLY00z8JysD1q
         4MfJoq1tVgqGRI8JvllLBCmvD72hD7V1R8K0Njj8KLu3ESFr9JNahSr0EERZ1BJ3kZae
         G4vz9mqgF0Oo/OmeR2NL3oA+/S0QdZvt+dxdvUIW5sAPW1Qub6TGxw+vrtg4uDMeUr8i
         c5Scw/s01qNC19RsSMRrMW49jDzcfnqWwoOevSG1kv+nFh7m61qK8ZFp4KowOGv8xLZ/
         9kdlNsfHRIHFDJWl6V2EcFX+n5qtTKTJJUKFwgSXUW3ycNGH2tVkw/tfMSdLbDGTp+lT
         Z9SA==
X-Forwarded-Encrypted: i=1; AL+hErHlXvRIfHtZxXMeQwA8Ot5NyO4w46W2H0A9Hk4k9GtfQSd1gedMqbB26oOQyh3IuE+22oyGUKT+gVHP@vger.kernel.org
X-Gm-Message-State: AB4q+uGMtysAX5x1SbXD6euVVRDsqJZbU1YZWKb3XWjZqTGdRG8DWttK
	R1vFkaUn/96F774o1AY39SNCgzxJhrQE03fmyVXHeLJ+eUqx1TZ1MZvv
X-Gm-Gg: AZFdTZeSKAWl92Xo2e8NodLtd0Jb91fj/KcEbvH4U/AGlaDHuKU6bGuwqKLRxl0oeIQ
	XKEUX9mXoA2ihIInQ/CLyIbalw6thBcsPYieh0Vg6AmDyEaDHMeSl+XsBuCywbu4jFzrzcH3zfC
	JpPNAYX2L6kx1yKgDGu2iXp23W4NGixAc6hBm8SUrApaltzWll2xbKwoB85fsmrLphT8QZIff6c
	ZGBMfKvlHUzbDTnEe4sNungFCqvfRua5WpSY5XLL9YdUEjkbJ1zw30z6QVaa6El3YzYYANjUwuX
	G0Jmpe+GWvWOEPaauIwFbNZvuNl1J24h2I+2mE8sboCcx+tJAGJ+dziReGiS1+TUp5JUJGe//Aa
	k167uqRuVgz1EoTQ3gIq6j+sYv8jCLtZ+ei4vfR4q3KJBMs9hK9MzXweKTto3BWDB94djt/Ngmx
	Cer4lsVIy6YSNPJIEd7RwdWj8iazQhr+yamasgzfcF+zQSP1dDp5evMN0W/hNi/8G5ARpmigmqU
	CXO6KelsjzTWm6Sj97nmj9kQrhDwdNZG6srBxWY9sB6BBaVqgops9jBFfGWA2ooLtK0eK/MH98N
	kKC7Q5p/Qxo5ycsrmBbjXDSEpxCon0hmEKs=
X-Received: by 2002:a17:902:e844:b0:2f5:4c9b:703f with SMTP id d9443c01a7336-2f772325f3amr227178525ad.33.1798696352691;
        Wed, 30 Dec 2026 21:52:32 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm124914035ad.9.2026.12.30.21.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Hui Peng <benquike@gmail.com>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] ieee802154: cc2520: disable fifop_irqwork on probe failure
Date: Thu, 31 Dec 2026 13:52:25 +0800
Message-ID: <20261231055225.2177068-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179865332454.3287.16967898681207677773@kernel.org>
References: <20261230175145.1826928-1-0xbeac@gmail.com> <179865332454.3287.16967898681207677773@kernel.org>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code inspection of cc2520_probe()
and its err_hw_init rollback path.

As noted below the '---' line, the patch has not been tested on physical
TI CC2520 hardware; it was compile-tested with W=1 on x86_64 (0 errors,
0 warnings) and validated in an x86_64 QEMU guest with CONFIG_KASAN=y
using a mocked SPI/GPIO harness (reproduced the pre-fix slab-use-after-free
and verified 10/10 clean iterations post-fix). I will include the
discovery details in the commit message if a v2 is needed.

Regards,
Yuansheng
