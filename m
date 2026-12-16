Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420140;
	b=vLCEaeUTntvRQjpEA+4vSC3u35DJihkVDlSKBBoyDgLyDoVwxBNkpSWLrMY1Ek2G21Mi
	 90r4/fd2YcHtm2FtE1bv4esJz7RxOjQ3/wiTZovB6ujdPH87SFeflClpJ0cpVb6+Zid/M
	 f6ZQ2LmtYItDKQXmZr/fz3ls5sQYvS1fgjvXf2YbHWDZXEYVYzPOxrcxDLrmdk4pq8yHf
	 6mracyQFzsrT9y/d16d0HhrPAOT+dJ8ElY5k4gubClSKNvc+60meXliBCqjGZlsi39dCf
	 sxJFOoScKYrgcd16O5EpqqY1OwBPZAOb7C5LuFIUASY+5kk0kPpVBsT0oB2MSpIz/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420140;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=qkQ5iKbVuAO3YAw4dAqm++BaiV7TxKnkJlyklwIWwOg=;
	b=c1+/02kjF7vFijhF9vCbCuEWVs4pE1AkjspFtiMQjzliFZ9ylXFmIeN/xcAnx2C5Xh/1
	 yBmENVVHgtNrUsz/iaPCXMMjWRZ7R1zyzfUYBRpNRu6jSz9TqBLEKCrmd0O/xJ0b83jy9
	 1+jT5hxOhLqAAklKzTsfI6Lb/9o3S2XYcLGEuq3MGtpkZvIVmPTP4EMZL+YU96ND8oedU
	 Q4srew8A9Iswj3WRZKRtdiMU2K1NG6TRXvWeOBUNoXX2wngeNt0tQo11fXtoRyWzi20Pv
	 MelBsmO8XxJUyBLmKR72aL/3kX68B/iEaqsQxh7mZZ03tlpKfv8tPwBy+ix4f046S6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sN4zd4DM;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996F606A31D;
	Wed, 16 Dec 2026 11:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C996F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sN4zd4DM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1FD5F1A1ADD;
	Wed, 16 Dec 2026 11:22:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D92D660887;
	Wed, 16 Dec 2026 11:22:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0DB5B103C1EE6;
	Wed, 16 Dec 2026 12:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797420136; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=qkQ5iKbVuAO3YAw4dAqm++BaiV7TxKnkJlyklwIWwOg=;
	b=sN4zd4DMnwGst7vGMWNt0dypWQJm2z/F+dIB+SDrrwI6GVqhuG0d0q1sG6IYww80Q8zYfU
	4zRUhQONOf1YcYysL8RBFEJZ4brmfylth1D53vsOinvxqDD7Lz6BBTXqS1o9Jd5c6AXX0X
	xjpzACObtfOW8J/wEWeSbwK8qsLYhRohCpHyLx081d8pilpZQJ30+aDuamvhLjN1TxeLS1
	1R1+o7kjTyg2VgPY/YRIqs4Z+2HAukvL/rOFeVpwMH/Lu8OI0SfTL3UHlbEjAMyGcKgDL+
	hJdI0afmc/KKy78/l6w0whC/9CA00/RB0hjv048VYJfbcZLEc5N6h7/Q3n4/CA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Cc: Alexander Aring <alex.aring@gmail.com>,  Stefan Schmidt
 <stefan@datenfreihafen.org>,  "David S. Miller" <davem@davemloft.net>,
  Eric Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,
  Paolo Abeni <pabeni@redhat.com>,  luob87709@gmail.com,  Simon Horman
 <horms@kernel.org>,  linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mac802154: disable beacon and scan work
 synchronously during teardown
In-Reply-To: <20261214091700.500-1-luob87709@gmail.com> (Bin Luo via's message
	of "Mon, 14 Dec 2026 17:17:00 +0800")
References: <20261214091700.500-1-luob87709@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:22:12 +0100
Message-ID: <87mrq5cvx7.fsf@bootlin.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 17:17:00 +08, Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:

> From: Bin Luo <luob87709@gmail.com>
>
> mac802154_stop_beacons_locked() uses cancel_delayed_work(), which does
> not wait for a currently running mac802154_beacon_worker().  While
> ieee802154_unregister_hw() holds RTNL in ieee802154_remove_interfaces(),
> an in-flight mac802154_beacon_worker() can be blocked waiting on RTNL
> inside mac802154_transmit_beacon().  Once ieee802154_unregister_hw()
> releases RTNL, the worker resumes and unconditionally re-arms
> local->beacon_work for local->beacon_interval.
>
> Commit f89a03c1e1db ("mac802154: Cancel scan work synchronously during
> hardware teardown") added cancel_delayed_work_sync(&local->scan_work) to
> ieee802154_unregister_hw(), but missed local->beacon_work.  Because
> destroy_workqueue(local->mac_wq) does not cancel pending delayed-work
> timers, ieee802154_free_hw() then frees struct ieee802154_local while
> local->beacon_work.timer is still active, triggering:
>
>   ODEBUG: free active (active state 0) object: ... object type: timer_list
>           hint: mac802154_beacon_worker+0x0/0x990
>   WARNING: lib/debugobjects.c:629 at debug_print_object+0x189/0x2a0
>   Call Trace:
>    debug_check_no_obj_freed+0x4b7/0x600
>    kfree+0x2db/0x530
>    device_release+0xc8/0x240
>    kobject_put+0x14d/0x280
>    hwsim_del_radio_nl+0x136/0x1d0
>
> Use disable_delayed_work_sync() for both local->scan_work and
> local->beacon_work in ieee802154_unregister_hw() before destroying
> local->mac_wq, so neither delayed work can remain armed or be re-queued
> (including by a concurrently running mac802154_rx_mac_cmd_worker()).
> Also check mac802154_is_beaconing(local) before re-queueing in
> mac802154_beacon_worker() so stopping beacons does not schedule an extra
> delayed tick.
>
> Fixes: 3accf4762734 ("mac802154: Handle basic beaconing")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
