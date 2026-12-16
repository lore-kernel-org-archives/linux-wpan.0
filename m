Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460079;
	b=usSfD5HyWToCpgkgnpXP3kwdECzbL0Vem8/UBw0EllYZ6E4TWMJzw6xAH6Q6NbZt2Md+
	 J5+UJ/xq7slmuAeF7oZ5z1AW+K3ec8vnkEq5h3vttCAV1jSjKytStcDz3NMrvnfGy7/lz
	 S280TWX6jkqw0Ka7u2nl/G43dirtNXUkFO6JgTwWlcq1+8CG9eKu8WLe1vjOKcy5MfnU7
	 Fq6Y07r8heJTStvcQK18E9vsGUpy0l0uAsNynTsfzMX36xbZcv5WxWrjFlhwy4Cf//HJA
	 kNhNm9CVo8REz4L+WHOocmymZKgNKQj1ixunGo0zNszs3r8MyNXyV1f3ys/8MdbuRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JuA753NmQEyYFjGcLc0dLiUje3XpoKlmM1hCYOlcekA=;
	b=uY+PE7/wH2tCh+0q4ID276u4BqlWgk6hxSxImJugHxR1W8iDP7b4i9XH9Z5g245IwdU3
	 PCGvogmPe7fiMO5JTHXLjzds+JrWXTbj8EgLJKGcUEpWNHuRzzqpZ6/LlZYKwo3jViZXg
	 vW/8QS2f3dFvyvjz6QmT59Lh3JU6UopkXVO7J/oJEkU98cqsR+DNrvJuf8VRKAwrgnwOD
	 YaVVMqNpEXdlb1CxzEqCkTpPQ5UM6Mk2+7UqyG61XVAQ7vZq7pg1NnUdEkH/8FIpU5Tox
	 Z4UH20M3/HOJ/uiogMpGSfMkAmwFAJiwd+OZdCZOwSRi7p0T3czCi+Su0E5tEK7SHtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTKTY1HA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B18606A320;
	Wed, 16 Dec 2026 22:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTKTY1HA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FE51F00936;
	Wed, 16 Dec 2026 22:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460079;
	bh=JuA753NmQEyYFjGcLc0dLiUje3XpoKlmM1hCYOlcekA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RTKTY1HAjqIcXmD+U9zVmhnJm9vXpNdYcLPAw2YGFaz02MWocaJ9KLy73eTnAFS5c
	 5qnrU1D6bsTPeVgrla5g99Uwlp/SSVHDr5QuAsVPsBhauXpCuKzzGRT3ph0u62q+Tp
	 TnqgfnULtB6GY3augkBHC1cPH6H66SpZXEcdZ2MGY8ewP0vq5pYfB8QYU6Sebx0ZaQ
	 fnT01UPuXQOo769KjCo/q+Ete3MSVxWk6deg16WD5ZqRBLnw+Gn5hEY3T7cXftrOwz
	 lRuHPHrMN7/vGqoxKZg6wq/UWeH95cN5aXfeCnHm9m2Fcdy/C9nxGCds+dzjXZY7Nj
	 YQ7kgwWepf3PQ==
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-wpan@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 22:27:58 +0000
Message-ID: <179746007822.3136.12897444930104839765@kernel.org>
In-Reply-To: <20261214091700.500-1-luob87709@gmail.com>
References: <20261214091700.500-1-luob87709@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds a mac802154_is_beaconing() check before
  mac802154_beacon_worker() re-queues itself.

--

mac802154: disable beacon and scan work synchronously during teardown

This patch changes ieee802154_unregister_hw() to call
disable_delayed_work_sync() on both scan_work and beacon_work. This stops
either delayed work from staying armed after struct ieee802154_local is
freed. It also makes mac802154_beacon_worker() check
mac802154_is_beaconing() before it re-queues itself.

[ ... ]

> diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
> index b590cfb70dac3..63825abd19c44 100644
> --- a/net/mac802154/scan.c
> +++ b/net/mac802154/scan.c
> @@ -434,8 +434,9 @@ void mac802154_beacon_worker(struct work_struct *work)
>  	/* Wait an arbitrary amount of time in case we cannot use the device */
>  	if (local->suspended || !ieee802154_sdata_running(sdata)) {
>  		rcu_read_unlock();
> -		queue_delayed_work(local->mac_wq, &local->beacon_work,
> -				   msecs_to_jiffies(1000));
> +		if (mac802154_is_beaconing(local))
> +			queue_delayed_work(local->mac_wq, &local->beacon_work,
> +					   msecs_to_jiffies(1000));
>  		netdev_put(sdata->dev, &dev_tracker);
>  		return;
>  	}
> @@ -451,7 +452,8 @@ void mac802154_beacon_worker(struct work_struct *work)
>  		dev_err(&sdata->dev->dev,
>  			"Beacon could not be transmitted (%d)\n", ret);
>  
> -	if (interval < IEEE802154_ACTIVE_SCAN_DURATION)
> +	if (interval < IEEE802154_ACTIVE_SCAN_DURATION &&
> +	    mac802154_is_beaconing(local))
>  		queue_delayed_work(local->mac_wq, &local->beacon_work,
>  				   local->beacon_interval);

[Severity: Medium]
The commit message says this check was added "so stopping beacons does not
schedule an extra delayed tick". Does it fully close that window?

The test_bit() takes no lock. It also runs after mac802154_transmit_beacon()
has already dropped RTNL. The stop side still does a non-sync cancel:

mac802154_stop_beacons_locked() {
    ...
	clear_bit(IEEE802154_IS_BEACONING, &local->ongoing);
	cancel_delayed_work(&local->beacon_work);
    ...
}

While the worker is running, nothing is pending, so this cancel does
nothing. Suppose the worker has already seen mac802154_is_beaconing() return
true when a concurrent nl802154 stop runs. It will then call
queue_delayed_work() after the stop has returned.

The suspended / !ieee802154_sdata_running() branch in the first hunk has the
same check-then-queue gap.

Stopping and then restarting beaconing seems to open a wider window. The
worker reads interval from the old request under RCU. It then blocks in
rtnl_lock() inside mac802154_transmit_beacon() while
mac802154_send_beacons_locked() runs:

mac802154_beacon_worker()
    interval = beacon_req->interval;    /* old request */
    mac802154_transmit_beacon()
        rtnl_lock()                     /* blocks */

mac802154_send_beacons_locked()        /* holds RTNL */
    mac802154_stop_beacons_locked()
        clear_bit(IEEE802154_IS_BEACONING, ...)
    rcu_assign_pointer(local->beacon_req, request);
    set_bit(IEEE802154_IS_BEACONING, &local->ongoing);

When the worker resumes, mac802154_is_beaconing() is true again. The stale
interval from the old request then decides whether to re-queue. The bit only
says that some beaconing is active. It does not say that the worker's own
request is still the current one.

If the new request only answers beacon requests,
mac802154_send_beacons_locked() returns without queueing anything:

	if (request->interval == IEEE802154_ACTIVE_SCAN_DURATION)
		return 0;

The stale tick still fires after the old local->beacon_interval. Would that
send an unsolicited beacon under the new request?

Now suppose a stale tick is already pending when a periodic request starts.
The call queue_delayed_work(local->mac_wq, &local->beacon_work, 0) in
mac802154_send_beacons_locked() returns false. The new request's first
beacon is then delayed by up to one old beacon_interval.

The teardown problem itself looks fixed by disable_delayed_work_sync(). This
comment is only about the runtime stop/restart path.

Before re-queueing, would it help to check under RTNL that
rtnl_dereference(local->beacon_req) is still the request the worker started
with?

>  	netdev_put(sdata->dev, &dev_tracker);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214091700.500-1-luob87709%40gmail.com
