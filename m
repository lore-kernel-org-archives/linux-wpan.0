Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879457;
	b=KDNuK7OBNElut7WMlLlRBj4kXN+kE/kY4swqqihU/tzU14l8tpUw7nGc7jFeokMG0P24
	 6lJNtnUGH7q7+7UtVDv7C2gEoWQgsQfsbjMVYa7RbOJ7mKaJPaL0IHvNVFFUNc8A5E5fc
	 zzJ77KnxNwt2EqdE/zM6rp47+8Kg81wD5/V6sYgtTh9867LVqeFiTECs7wZATInhC2pKo
	 A90TfmH75yOkIq6Tgyg85pUuJ0YsOD59atZ0Hdfj4QvVjrm02UfKlYaHYEohHNudjqw/m
	 9t9P4WGmxOv/W5vFWtidd/W3OQ6rhdaM9q6B0e/dbnnNLXJj55L8GIXyLGh/Xi976KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879457;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uXpqWEhjHz7zRLrax5XzJpFeBkJuJ4bpfMi+szoRsEY=;
	b=wHc2eaCVsXK1/0IEHjQT8Zdbn3FGF87T9w9rbfkQCadBu3w4tRqrDjH2XAtj5YMcZjc8
	 z5aJzhp9acU0DwHiWYNXcCLn6lzw4yXtYqMp2+2zBz/cAZmt6QUqvVaQHWIV8MWqTiyVY
	 OUk4v2PaYqdo/MHokpf1iB42pwuo63wVK2vWxdeF2IThgBTE5rQ8C68OWN44K+LPKboyO
	 dMIoeqBR4oZWjG2OAgcp68tL8IiIvw6Td0TxnTwfWRVttNQsSp4rKfWV1PbiHEptAh/nW
	 TUiJxCKoRObJj3zir/fOcBo+f1/24Q0xU/vyGud+KUXx5F+5O8bBFwoMUOAphhzC8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H82hb+VE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0F9606A336;
	Mon, 21 Dec 2026 18:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H82hb+VE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6520E1F000DC;
	Mon, 21 Dec 2026 18:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879457;
	bh=uXpqWEhjHz7zRLrax5XzJpFeBkJuJ4bpfMi+szoRsEY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H82hb+VERerc35jQ5RxMavJndWit7ugVuLZHiB8GwzMNa2YNidrAZ81R8GZoswRAi
	 c486xaYma8fRRKTCbEGoDquXTl7CTekYOrzT2XMfe9Nl1d4xQjEv5rqcaI8RkMAhdA
	 HNEl+AKjJcUNRp6cbxUya6YkpxFLmmwv8cMVMwvcfmINYi30swUAb9oHtTb8ps6GTp
	 yFAUoFJjgeHaLg8cQZZZx8sh2iCtjB4Y2R7Wx01e0uw+W4Q9967KmKZR4/wGz31Mkt
	 fS0Bk0EX/hQ6QMilj8Eg9ymoVzpw2MeLdVzYSz/b/lr8vGSOfIPXCAEwU8xKCCFIr4
	 NTXN4J+IxOq6g==
Subject: Re: [PATCH wpan v3 1/2] mac802154: Do not stop a device that is
 already stopped
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: miquel.raynal@bootlin.com, alex.aring@gmail.com, davem@davemloft.net,
 linux-wpan@vger.kernel.org, michael.hennerich@analog.com,
 linux-kernel@vger.kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuba@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch
Date: Mon, 21 Dec 2026 18:57:35 +0000
Message-ID: <179787945589.3147.11535511508556188170@kernel.org>
In-Reply-To: <20261217-wpan-v3-1-dd4004475a78@gmail.com>
References: <20261217-wpan-v3-1-dd4004475a78@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new guard only makes drv_stop() idempotent.
- [Medium] The new early return in drv_stop() (net/mac802154/driver-
  ops.h) reads the plain bool local->started without a lock.

--

mac802154: Do not stop a device that is already stopped

This commit makes drv_stop() return early when local->started is false.
The goal is to avoid the double ops->stop() that happens when a scan runs
to its end. In that case mac802154_scan_worker() and
mac802154_scan_cleanup_locked() both call drv_stop().

> diff --git a/net/mac802154/driver-ops.h b/net/mac802154/driver-ops.h
> index a7af3f0ddb3ef..1f5fe1df3e108 100644
> --- a/net/mac802154/driver-ops.h
> +++ b/net/mac802154/driver-ops.h
> @@ -216,6 +216,10 @@ static inline void drv_stop(struct ieee802154_local *local)
>  {
>  	might_sleep();
>  
> +	/* The scan code may stop a device that is already stopped */
> +	if (!local->started)
> +		return;
> +

[Severity: Medium]
Only drv_stop() is guarded. Can a scan abort now cause ops->start() to be
called twice? drv_start() still has no matching check:

net/mac802154/driver-ops.h:drv_start() {
    ...
	local->started = true;
	smp_mb();
	ret = local->ops->start(&local->hw);
    ...
}

mac802154_scan_cleanup_locked() uses only the non-sync
cancel_delayed_work(), so it does not wait for a scan worker that is
already running. Consider an NL802154_CMD_ABORT_SCAN racing with
mac802154_scan_worker():

worker (no RTNL)
mac802154_scan_worker()
  drv_stop()                  ops->stop(), started = false
  rcu_dereference(scan_req)   non-NULL
  rtnl_lock()                 blocks

abort (RTNL held)
mac802154_abort_scan_locked()
  mac802154_scan_cleanup_locked()
    cancel_delayed_work()     does not wait for the worker
    scan_req = NULL
    drv_stop()                now skipped, started == false
    drv_start()               ops->start(), started = true

worker
  drv_set_channel()
  drv_start(local, IEEE802154_FILTERING_3_SCAN, ...)
                              ops->start() a second time

For at86rf230_start(), adf7242_start() and mcr20a_start(), this is an
enable_irq() with no matching disable_irq(). That triggers an "Unbalanced
enable for IRQ" warning.

fakelb_hw_start() would call list_add() on phy->list_ifup while it is
already on fakelb_ifup_phys. Without DEBUG_LIST this leaves a self-loop,
and the list walk in fakelb_hw_xmit() can hang on it.

On its next run the worker calls drv_stop(), sees that scan_req is NULL,
and returns. The radio then stays stopped while the interface is up.

Before this patch the same interleaving was stop/stop/start/start, so the
IRQ disable depth ended up balanced. Now it is stop/skip/start/start.

Would it make sense to also make drv_start() a no-op (or WARN) when
started is already true? Another option is to wait for the worker with
cancel_delayed_work_sync() (or similar) before cleanup restarts the
device.

The follow-up commit "mac802154: Fix the cleanup after a failed start"
only clears started when start() fails. It does not add a guard against
starting a device that is already started.

[Severity: Medium]
Is this check safe against concurrent callers? local->started is a plain
bool read here without any lock. It is only cleared at the end of
drv_stop(), after ops->stop() and the tasklet sync:

net/mac802154/driver-ops.h:drv_stop() {
    ...
	local->ops->stop(&local->hw);
	...
	tasklet_disable(&local->tasklet);
	tasklet_enable(&local->tasklet);

	barrier();

	local->started = false;
}

mac802154_scan_worker() calls drv_stop() without RTNL.
mac802154_scan_cleanup_locked() calls drv_stop() and drv_start() under
RTNL, from the NL802154 abort or from mac802154_slave_close(). The
cleanup path uses the non-sync cancel_delayed_work(), so the two can
overlap.

If both callers read started == true, both call ops->stop(). That is the
same double disable_irq() on at86rf230/adf7242/mcr20a, or double
list_del() in fakelb_hw_stop(), that the commit message says is fixed.
at86rf230_stop() does sleeping SPI state changes, so the window between
the check and the clear is not small.

There also seems to be a new outcome. After the double stop, the abort
path's drv_start() sets started = true and restarts the device. The
worker's delayed "local->started = false" store can then overwrite it:

worker                         abort / close (RTNL held)
drv_stop()
  started is true
  ops->stop()                  drv_stop()
                                 started is true
                                 ops->stop()
                                 started = false
                               synchronize_net()
                               drv_start()
                                 started = true
                                 ops->start()
  tasklet sync
  started = false

The device is now running with started == false.
mac802154_slave_close() then continues to ieee802154_stop_device() ->
drv_stop(). That call returns early, ops->stop() never runs, and the
hardware stays started with the interface down.

For fakelb with DEBUG_LIST, the sequence is:

- The second list_del() is reported and skipped.
- list_add() re-links the phy.
- The skipped stop leaves phy->list_ifup on the global fakelb_ifup_phys
  list after fakelb_del() frees the phy.

Other phys walking the list in fakelb_hw_xmit() would then touch freed
memory.

Before this patch drv_stop() always called ops->stop(), so the lost stop
was not possible.

Could the worker's first drv_stop() be done under RTNL, like its other
device calls? Other options are to cancel the worker synchronously before
cleanup, or to make the check-and-clear of started atomic.

The follow-up commit "mac802154: Fix the cleanup after a failed start"
does not change the locking around started or the non-sync cancel.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-wpan-v3-0-dd4004475a78%40gmail.com
