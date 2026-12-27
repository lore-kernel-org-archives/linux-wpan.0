Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394038;
	b=QDOrNRxO/MIofKCeFkp4l2aDCZSLWpHfbwmj1mwVYOEYaZEplBfqhjeEPFAaJ2XWe6AW
	 lp/P6x4cRB5CkUNuntj2yBCss29oP2uqzVVaGfjJ51zN+v/u33oTLuanfPhgNF9JBOOB4
	 GRoztZnxrragDsvNMZ7cc3gkv9n+hjRoBkLHX6EPSxKBpgCBj94ugCR6AN5Dg5ZPJ3Eud
	 Ltv8kCsNMPLRigwoFav+E3EnbZ7qATGEB+mhbY1jK+/sikvu+bFZtgJn/MKmHL9yGWMl2
	 BTHOkSIYh/wGIQSpGA/fbN77ngQ/r+gz+eEm46IztW2FF8MmNsDixNSUPy+rAsJWK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394038;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RxXZ3xYeRa+XJLAsHeeHU3SCox1O+sKBv2/+ZiPZWyc=;
	b=yLLw3QC0ov0l7RoCa6Rp5rLMCsELVf3ymwoibzDaaGtp0PxTp4ZgRPyZ9aWZfmu0cXcm
	 9Kwikz7CV4bYuCT2DSwgkjCzrr8aANv7jdWT/ilghHPoysZL5v9SxVyQE/C+r90E/2JvT
	 8BxANUjj6j/tKCMAv2xUZ+5ee2F7I/0S3/NXpvtefAmKb/a+GrwcWg7hnhksBt3fvUaRg
	 +7LlFfzWrP2/JuVsgxddy1tZ+kKIstth0S7uel9gmZNxFzjKW3gkZLDS02JEuHBKZnVW0
	 aVYq6LeZL0P0K6XKmfwsD2rHOWpZewLYadw8007w2N1SjUads1zBPGguD0BsodZpXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SqPpPkg8;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459CB606A320
	for <linux-wpan@vger.kernel.org>; Sun, 27 Dec 2026 17:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SqPpPkg8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798394034; x=1798653234;
	bh=RxXZ3xYeRa+XJLAsHeeHU3SCox1O+sKBv2/+ZiPZWyc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=SqPpPkg8DmV6oDGH/uMpTilpM29n6AFoeUYvwiWAr99oG0WvTzn7t9pcl1rQzEKby
	 fjMghDKh78cB+P5TDT4J1oynYYsq0ZzF3b7IlvRImtG7fggNCpd9ul1Ps1Zr7RAslX
	 8+EWtt2MQnctfbz3x0wkYbStcK1fo1ZlSgHKzJN3p/WAgXUkevWwaqfFUPJ5qfpLTC
	 zmRBs2p/014WVbBENCL86eg+FYcUgIC6iqtmpzS8WbwOJMdtJrNdGfdBTImr2bFQEh
	 JezZ9ppMNaxYCe3/nU3TyPldr471/TWqbCiW9CxLMJgyiqaRa0IjJfy7P6nSSC75zW
	 sPgbn8xWZ2aHA==
Date: Sun, 27 Dec 2026 17:53:48 +0000
To: Cen Zhang <zzzccc427@gmail.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, zhilinz@nebusec.ai, lucien.xin@gmail.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, baijiaju1990@gmail.com, jjzuming@gmail.com
Subject: Re: [PATCH net] ieee802154: 6lowpan: Hold wpan reference until lowpan destruction
Message-ID: <AgjmflU794V4Vx2ja6TRH1iaUW1y7Ej6cIKkCTLlUwLgEgr8dvHFhJ7MisD6fjKUK1D9euWHyds2_MSCyc6XVDrIqZVxDsGbmfY1BtMfW0Q=@proton.me>
In-Reply-To: <pm-ip-core-objects-candidate-0015-v5-006dffdec5c84633dfbe@gmail.com>
References: <pm-ip-core-objects-candidate-0015-v5-006dffdec5c84633dfbe@gmail.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 587ec164f281579bc5017cfa73f4a10d31b5fe44
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Monday, October 12th, 2026 at 10:24, Cen Zhang <zzzccc427@gmail.com> wro=
te:

> The underlying wpan device must remain alive while users of the lowpan
> netdevice can invoke its neighbour discovery callbacks. lowpan_newlink()
> retains wdev, but lowpan_dellink() drops that reference immediately
> after unregistering ldev, before ldev's outstanding references have
> drained.
>=20
> With router reachability probing enabled, rt6_probe_deferred() holds
> ldev while sending a neighbour solicitation. If the worker selects a
> valid link-local source before physical wpan unregister, it can continue
> into option sizing after address teardown. The following order is
> possible:
>=20
> 1. The RT6 worker enters ndisc_send_ns() with its reference to ldev.
> 2. ipv6_get_lladdr() copies the source and releases its lock and RCU
>    read section. The worker is preempted before ndisc_ns_create().
> 3. Physical wpan unregister calls lowpan_device_event(), which calls
>    lowpan_dellink(). It unregisters ldev and drops the wdev reference.
> 4. netdev_run_todo() skips the still-referenced ldev and frees wdev.
> 5. The worker resumes into lowpan_ndisc_opt_addr_space(), dereferencing
>    the freed wdev through ldev's stored pointer.
>=20
> RTNL and synchronize_net() do not join this workqueue execution after
> source selection. Out-of-order netdevice finalization therefore permits
> a use-after-free read of wdev->ieee802154_ptr and its embedded wpan_dev.
>=20
> Release the existing wdev reference from ldev's private destructor so it
> covers the worker's entire use of ldev. Install the destructor only
> after successful registration, preserving the existing reference release
> on registration failure. Once ldev's users finish, its destructor drops
> the wdev reference and physical device finalization can proceed.
>=20
> KASAN report as below:
>=20
>     BUG: KASAN: slab-use-after-free in lowpan_ndisc_opt_addr_space+0x324/=
0x380
>     Read of size 8 at addr ffff8881077d44c8 by task kworker/0:1/11
>=20
>     CPU: 0 UID: 0 PID: 11 Comm: kworker/0:1 Not tainted 7.2.0-rc5-pmb-bt-=
functional-v1+ #1 PREEMPT(lazy)
>     Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,=
 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
>     Workqueue: events rt6_probe_deferred
>     Call Trace:
>      <TASK>
>      dump_stack_lvl+0x93/0xd0
>      print_report+0xce/0x630
>      ? lowpan_ndisc_opt_addr_space+0x324/0x380
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? __virt_addr_valid+0x20d/0x410
>      ? lowpan_ndisc_opt_addr_space+0x324/0x380
>      kasan_report+0xe0/0x110
>      ? lowpan_ndisc_opt_addr_space+0x324/0x380
>      ? __pfx_lowpan_ndisc_opt_addr_space+0x10/0x10
>      lowpan_ndisc_opt_addr_space+0x324/0x380
>      ndisc_ns_create+0x5c9/0x760
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? pmbd_probe_hit_cookie+0xee/0x1c0
>      ? __pfx_ndisc_ns_create+0x10/0x10
>      ? __pfx_pmbd_probe_hit_cookie+0x10/0x10
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? ipv6_get_lladdr+0x287/0x470
>      ndisc_send_ns+0xae/0x1a0
>      ? __pfx_ndisc_send_ns+0x10/0x10
>      ? __pfx_pmbd_probe_hit_cookie+0x10/0x10
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? debug_object_deactivate+0x2f8/0x3c0
>      rt6_probe_deferred+0xf4/0x290
>      ? process_one_work+0x895/0x19c0
>      ? __pfx_rt6_probe_deferred+0x10/0x10
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      process_one_work+0x908/0x19c0
>      ? __pfx_process_one_work+0x10/0x10
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? lock_is_held_type+0x8f/0x100
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      worker_thread+0x65c/0xe40
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? __kthread_parkme+0x175/0x220
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? __pfx_worker_thread+0x10/0x10
>      kthread+0x34f/0x460
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? __pfx_kthread+0x10/0x10
>      ret_from_fork+0x659/0x940
>      ? __pfx_ret_from_fork+0x10/0x10
>      ? srso_alias_return_thunk+0x5/0xfbef5
>      ? __switch_to+0x74f/0xf80
>      ? __pfx_kthread+0x10/0x10
>      ret_from_fork_asm+0x1a/0x30
>      </TASK>
>=20
>     Allocated by task 1:
>      kasan_save_stack+0x33/0x60
>      kasan_save_track+0x14/0x30
>      __kasan_kmalloc+0xaa/0xb0
>      __kvmalloc_node_noprof+0x358/0x900
>      alloc_netdev_mqs+0xa0/0x1250
>      ieee802154_if_add+0xdb/0x10e0
>      ieee802154_register_hw+0x6ef/0xa10
>      hwsim_add_one+0x699/0x12e0
>      hwsim_probe+0x2c/0x130
>      platform_probe+0xbe/0x1d0
>      really_probe+0x21f/0xa90
>      __driver_probe_device+0x1ec/0x490
>      driver_probe_device+0x4f/0x130
>      __driver_attach+0x248/0x580
>      bus_for_each_dev+0x143/0x1d0
>      bus_add_driver+0x2ea/0x660
>      driver_register+0x155/0x490
>      hwsim_init_module+0x11f/0x170
>      do_one_initcall+0xf3/0x4e0
>      kernel_init_freeable+0x59d/0xae0
>      kernel_init+0x24/0x280
>      ret_from_fork+0x659/0x940
>      ret_from_fork_asm+0x1a/0x30
>=20
>     Freed by task 535:
>      kasan_save_stack+0x33/0x60
>      kasan_save_track+0x14/0x30
>      kasan_save_free_info+0x3b/0x60
>      __kasan_slab_free+0x5f/0x80
>      kfree+0x236/0x5a0
>      device_release+0xd7/0x280
>      kobject_put+0x1ad/0x610
>      netdev_run_todo+0x931/0x1460
>      ieee802154_unregister_hw+0x5f/0x100
>      hwsim_del+0x304/0x580
>      hwsim_del_radio_nl+0x158/0x1f0
>      genl_family_rcv_msg_doit+0x1f6/0x2e0
>      genl_rcv_msg+0x48b/0x700
>      netlink_rcv_skb+0x133/0x390
>      genl_rcv+0x2d/0x40
>      netlink_unicast+0x504/0x840
>      netlink_sendmsg+0x7f7/0xcf0
>      __sys_sendto+0x425/0x470
>      __x64_sys_sendto+0xe5/0x1c0
>      do_syscall_64+0x115/0x6a0
>      entry_SYSCALL_64_after_hwframe+0x77/0x7f
>=20
>     The buggy address belongs to the object at ffff8881077d4000
>      which belongs to the cache dyn-kmalloc-8k of size 8192
>     The buggy address is located 1224 bytes inside of
>      freed 8192-byte region [ffff8881077d4000, ffff8881077d6000)
>=20
>     The buggy address belongs to the physical page:
>     page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x=
1077d0
>     head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount=
:0
>     flags: 0x200000000000040(head|node=3D0|zone=3D2)
>     page_type: f5(slab)
>     raw: 0200000000000040 ffff888100048280 dead000000000122 0000000000000=
000
>     raw: 0000000000000000 0000000000020002 00000000f5000000 0000000000000=
000
>     head: 0200000000000040 ffff888100048280 dead000000000122 000000000000=
0000
>     head: 0000000000000000 0000000000020002 00000000f5000000 000000000000=
0000
>     head: 0200000000000003 fffffffffffffe01 00000000ffffffff 00000000ffff=
ffff
>     head: 0000000000000000 0000000000000000 00000000ffffffff 000000000000=
0000
>     page dumped because: kasan: bad access detected
>=20
>     Memory state around the buggy address:
>      ffff8881077d4380: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>      ffff8881077d4400: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>     >ffff8881077d4480: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>                                                   ^
>      ffff8881077d4500: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>      ffff8881077d4580: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Fixes: faab39f63c1f ("net: allow out-of-order netdev unregistration")
> Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
> Assisted-by: LLM
>=20
> diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.=
c
> index 6a8d6852cb93..42ae2df8b9a4 100644
> --- a/net/ieee802154/6lowpan/core.c
> +++ b/net/ieee802154/6lowpan/core.c
> @@ -67,6 +67,11 @@ static int lowpan_dev_init(struct net_device *ldev)
>  =09return 0;
>  }
> =20
> +static void lowpan_dev_free(struct net_device *ldev)
> +{
> +=09dev_put(lowpan_802154_dev(ldev)->wdev);
> +}
> +
>  static int lowpan_open(struct net_device *dev)
>  {
>  =09if (!open_count)
> @@ -181,6 +186,7 @@ static int lowpan_newlink(struct net_device *ldev,
>  =09=09return ret;
>  =09}
> =20
> +=09ldev->priv_destructor =3D lowpan_dev_free;
>  =09wdev->ieee802154_ptr->lowpan_dev =3D ldev;
>  =09return 0;
>  }
> @@ -193,7 +199,6 @@ static void lowpan_dellink(struct net_device *ldev, s=
truct list_head *head)
> =20
>  =09wdev->ieee802154_ptr->lowpan_dev =3D NULL;
>  =09lowpan_unregister_netdevice(ldev);
> -=09dev_put(wdev);
>  }
> =20
>  static struct rtnl_link_ops lowpan_link_ops __read_mostly =3D {
>=20

I reproduced the UAF on 52ea7895c5 with mac802154_hwsim and KASAN, without =
modifying the kernel source. The UAF no longer occurs after applying the pa=
tch, and the fix itself looks reasonable to me.

However, I noticed that the KASAN report includes pmbd_probe_hit_cookie(). =
Were any kernel modifications needed for reproduction?

It would be helpful to include the reproduction and testing methods in the =
commit message. I also think the KASAN report could be shortened to the rel=
evant stack traces.

Thanks,
Lee
