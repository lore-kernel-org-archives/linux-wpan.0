Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478666;
	b=u4hByydohiFRy3YTr/iHh7WnAKWyODHqFYKshXQv7jPdY3pt4M62YvzqHOlCbJTibmut
	 MznehFUXLSWlI9FoLvJggxN6dfVMCCsFyIOvXQlLKdHHXdWpXVXtJ3S26z4imok8dE2wm
	 cXvQoYUnTFqrxby0y+AvSfpQagwnQxuDgT/I+8SuVdZloJYCCPQs+j6DzFFzWyFsPKdCD
	 hapV1cpO0o7ZmDUtvDHBqoVQaOaptDZ+UaZV+lKKJFSD5F6Olz/Ip7US1UXQuS2peeVR+
	 7eOC0Be3tbSlSOkdkasgVzughKezEbNM1s0k7GtAJmEuDRnu87wZIgeSq+1QtGY7mQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
	b=v61ehBS8CMXzyWIAU55pniAZcFIw9qALf7QZoPcICZAU2jhGxD9E7zCRBVvB/SHqxtF6
	 LKctT0WKzYAycFS2lVO7JDMg+NYUOXx3sz5N7zv73CHr478E3TAfxRE+Ec2C12UCbHjuG
	 i6S11Enf0kgSMIyxY2CpgluBrHCSQUQkLyIa/xPLlEbF/UY1nQEajLPfonzRbDZX8XjC4
	 +8xhax2tfCf+LpkBA3KYLx6EdxaBpCJwUxqqeRMpL5duRXw5s2y7v3D/8i3OtHHhsCwEX
	 LX7ROGfukkXRXOjBa9yM3tTt+yYsV5XkZsoM+aMFPjKE6edwtt0OUtYF/1yWpWqI0bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/OemE7a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F0A606A321
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 03:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F0A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/OemE7a
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b4095ddaso307843d50.0
        for <linux-wpan@vger.kernel.org>; Wed, 16 Dec 2026 19:37:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478665; cv=none;
        d=google.com; s=arc-20260327;
        b=pp7Bw/tOLZNfMApvygVBnxS8fhLA+BDOxHUB1ZvL/foxqz3tDWeHNmGJqhWcOy+YC6
         09qjY/czzh3B6yWGHTxI6mxX6NgtjR/Kcd2ZSFyxC3VVghMoKyYOkfl9ERumoe0WLRQY
         Db6jDNOLdiRgPh50GrsQ7RvH4b41oSLICTtuogEGaDqbMDBDTUZv5Kxy8VxOt3/o6p0s
         LPcTGzw9g5vl4D8Aqdb5w2dB/NCEjhfKW+FARkNa34BGm4zFvZf1sBy/1A1Cx82bGYiq
         8I6cEWYfteqxWPQjFUVHZLXP3RURScI0EPMVpTVE12mekyP69YorMJ6vC6HUk/KKBK/L
         iXAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        fh=q0Q5yRYMn9U21BAZLanT2dOmPLVT1Dh4dCQlLiZ9fUU=;
        b=Wl2xYHemjjwOzUvGx7YcCVCOrWD4ecYRzL5mks4bhpx6xcqE0KPAX7YyKSzjk5BK1A
         K4o/z1p5tzuF2wlTRiooaLiaq9jHoGFfXzfBcwR5PlGS0wdeCjs1lCLkxALh5Dnzvckm
         UyM7Sh5ah3MZN3Owj0zg1UwblYs4JZBbxhIVBOYv6hs2iAmGAHT1dRmq9arl2eWLIM/U
         iIkCYDphb+1+Cd6H08Uj6c1geYRxu1PAyJEzJLRxe/d14s0snj3ZYagXVMWO6tzXaxdy
         rBryD+XD4MtU8d8yUn8vrMOftz9rE5C0Y6J5FHqs5Ahhie8/oNKpPN/NKw0JSfKBctUv
         qgTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478665; x=1798083465; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=q/OemE7aAkJrFsMCa4alqdaCyrQzXktMyCRUMY9iEYj3p8VmDm3IvrbRRat2vhsjqT
         b84EdZUGgwe8k3XX/92g3gr6hpldLAasdoC2Ug01PtxrUpVJsavlqkNAAfKZxueuNXsD
         lv9bRUCBnnqdRV9eZIqk8eIdIFTYr/2BGBWrxnVNaLJF8r6JIGnynVzMUsgYm3K7BdrK
         yThYxw7APeV6QW64i346pkULJWt34Kx6EyaubMj9rS/rHwGfj7oD3Ku25jUouzNUvp3L
         xyjfkYdpLLAv/jeOIMI2+C37WVkAk2/9jsMGhEkmcM/Y98FamYMOGliQyu6+CGdsgyau
         K4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478665; x=1798083465;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=bqzSD86ElRmh5rAQcCgCmA9Yb5tjTCiAtpIdtRs1xu69zFYg79Gw0N3EFKyw4JepJ4
         LAgBfN9ZDXXmbFa/jQt0U0jOxw6ycfHkZvJdlMnIo63YJ0M/1IAwxfZdsMXX0hjWUc8K
         pCpkwgVsJD+KlAwCuoc0KGVjW1ReX7Dj9gXHxXbs/Ib0i/vAwoH0IWnsnLFKM6828U+9
         xdAXDJB3GSnbgSAuHWO76NrwmJ4/bWdnosuLvIDFS82h0mHS+n10iBH18gMLfzX9XiBy
         JWs4k3b0QzWbX24FqWPvbfnvuMm65khH/2egv030xyubQFKV3lXSLLtFEHOWPNgTQktx
         TQww==
X-Forwarded-Encrypted: i=1; AL+hErG4HHlnGO6PjdvRoGVOjkaMAWDmg98/tmXLv1Tll/b9jZY0Vx2HW1T5cDtzG8MZrUfwVOk3rznpkT6T@vger.kernel.org
X-Gm-Message-State: AB4q+uFDhi4ZCtzMXol97PDmD9GzBnxgPn2InYTr+eL7x77HwvvHE5m2
	UXF0cvFXD8ZNIA2oCV0Z2VO2jY+EH0pW8sirkhxLmp5HdackD1soEto8oTKKcngYzOfcBjRob4+
	r2w4V5a+y+gLh7a0BmlPNi4l9TkW2fIE=
X-Gm-Gg: AZFdTZe/Ry/ffkHYHoU7+sjI5bJhuiHwtZ33s24TiJDOGLxX5Wyh9NtoASZJ3qr5aON
	+Q+qN90H+rbBvICdNBCGT8QUZsfg4ZOQgAlsezDfqphVh4ZbvjImZzzrqgUkm6IWdXDFwcdTNzJ
	6KLsdN9wwV7gtrW5Oc0NqwZhaQsSBJWzKMbrOPbJFmHpnHoBf4ChY4h5FdfWtJF/5SewMukb53j
	9DU6FYrQe97SiGB42oK2GCipGH8PLTAwEkWh96zgXR3Kf54OEI6T6+IH13A81MmcgVsGW1BtgoQ
	MFxw3eLb12L1SaI5aOp3CQ55IlarrkG8I4vvPOI+3KF7s025NYdc7gHIkuCSSgvJWUoX8ZRzgjZ
	JiqhK3kGdER9jJJwTL+zEYa50Qm5k6WkxDVuFfPVxf/uWcHo1mDMhU1NY/fWA/lS11OBxXsp+Oj
	pkjzWVF0FeTy8FIPGQ804cvbX5968IB7wPo0H5fhV3V30Nu1k0aLgZ2WOR2lbsIp6OB4Awz8NPS
	w2Vc0qKd0Gvz9wBbJCbhvqJZO+fhmKZBIblYYmLvR5+coTZIopCg93Eg/2AZ2Y=
X-Received: by 2002:a05:690e:814:20b0:680:acf5:29fc with SMTP id
 956f58d0204a3-680bd5d01f1mr152971d50.56.1797478664828; Wed, 16 Dec 2026
 19:37:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 19:37:42 -0800
In-Reply-To: <179746007822.3136.12897444930104839765@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179746007822.3136.12897444930104839765@kernel.org>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 16 Dec 2026 19:37:42 -0800
X-Gm-Features: Aa3M54rJ2vLvygQ-w-lRIb7Ych5ukITGubd9W-0_BkqAg4LTbBkUvNPu37cnkZs
Message-ID: <CALa7h7G+fiRqq6wQzXy8oScs8Jne_sBOA7USWFToy3C7uX8LFw@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com, alex.aring@gmail.com, 
	stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 10:27:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> The commit message says this check was added "so stopping beacons does not
> schedule an extra delayed tick". Does it fully close that window?
> ...
> The teardown problem itself looks fixed by disable_delayed_work_sync(). This
> comment is only about the runtime stop/restart path.

Thanks for the review.

The runtime stop/restart race on local->beacon_req (where
mac802154_stop_beacons_locked() uses non-sync cancel_delayed_work() while
an already-running mac802154_beacon_worker() holds a stale interval from
before RTNL was acquired) is pre-existing and orthogonal to this teardown
UAF fix.  As noted in the review, the hardware teardown bug itself is
fully fixed by disable_delayed_work_sync() in ieee802154_unregister_hw().

The mac802154_is_beaconing(local) check in mac802154_beacon_worker() is
purely a lightweight best-effort check to avoid re-queueing an extra tick
when beaconing has already been stopped, without altering runtime locking
or beacon restart semantics.  Since the patch introduces no regression and
already has Miquel's Reviewed-by, no respin is needed; any runtime
stop/restart synchronization of local->beacon_req can be handled
separately if desired.

Best regards,
Bin
