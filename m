Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422539;
	b=JaRhKU0do+ddmoUR5X2euhzmPlpxOCR5yflkEqm6YfUf05FVhw8WuWy0cDpHLVTZYEfC
	 JlCt2paF1ejUbX6ypz4CF2dS+sb9+9ab6bEp2L8xBNbO15B1XHQFUnYbAxGF5qz639el7
	 yWcCGeOwQyXVBbcO7TYWvcPe57VQ0VXLkLszAA0JEI6vx388OQpoi1GsxAEFvVBZYKHpE
	 H5TESL2ci//0Gt5o48bvfUa7rugI+9XeQ1WL45nlQj3rrZHZbtc+RJVYQzieCEgF/yzFo
	 th/XL0tyfW5CVS57wFG43vR6m4Rpf0pW3hAnZ/afFc2pl/JX7FWbp84pnAHP/g52z8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422539;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kN3+5LRuw0HIeKdCNoU5PiPBSM9MQnJfRnluLufKp2E=;
	b=VMoOlaGO1Caq8qerXWfUrO3Ik7nExLSyBE/tAk7A/b+0YMMJ8K1mk3tDs68pogjpA2sC
	 fpIR2ZNrZDw00HVAhIL9IMsBVkxbgOTot2vd7P4yOABwFYfXnpyzIA0RoIJ3B/cfn6U49
	 mvIrlXslVheoAhzTFq6DOWq2PlCXrHW1seD9ejNHimgNJGUZfJatK+uGgxGXZHY/cosk+
	 YAhk5Iqm7eEl7ghFEK3SKXKXbpbHMmWfKzuL3xESmNA/wBK+N9DfJUsyOZW1+kDyIicDB
	 lCVcKisqHlrYtXYyo4iHC59Bc5aaW/fQVN6v8uW02JqqFN1iTawtpt7Ei7USHRcAqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=O3Pfwj2h;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A6B606A32A
	for <linux-wpan@vger.kernel.org>; Mon, 28 Dec 2026 01:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A6B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=O3Pfwj2h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798422536; x=1798681736;
	bh=kN3+5LRuw0HIeKdCNoU5PiPBSM9MQnJfRnluLufKp2E=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=O3Pfwj2hJvtFTYrY2LGNANCXf/443yOBSJLUkGKsnh/T6hd5WJvjFydJU2ZuS7iyu
	 +anOqOWGLake2mHMwEa28qLggKeTmyPIDj1kjDbuMpgrrUHuzNi6yQu9+G7gs3RbZK
	 ZyzZZCX2NvLshw5HM0Z/u4n7HEslvLlIjdFbQJcmoEU7FQb7XvHIf2TurZKaekmLAY
	 +5DUExymAR6vWy51Kd3MRWTf3IUuMjF06243OI1IHDVQGsbsfo3M0DO5Wgui9Gl7KK
	 sPmnQB2t1HglCqcwXvBj4arpO7Tc1234O+MRRpOUG3CZzC5JAtR96dCFX/NAOVqoi4
	 +u9ioExiJerwg==
Date: Mon, 28 Dec 2026 01:48:51 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] ieee802154: hwsim: honor LQI when creating a new edge
Message-ID: <179842252700.2166497.4448128119785460760@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 2d098709b51a66303d0c14453ef50b764a939e79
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

hwsim_alloc_edge() ignores its lqi argument and always stores 0xff, and
hwsim_new_edge_nl() ignores the optional MAC802154_HWSIM_EDGE_ATTR_LQI
attribute and passes a hard-coded 0xff.  An edge created with NEW_EDGE
and a specific LQI is therefore reported as 0xff by GET_RADIO until
SET_EDGE is called.

Store the provided LQI in hwsim_alloc_edge() and parse the optional LQI
attribute in hwsim_new_edge_nl(), keeping 0xff as the default when the
attribute is absent.

Verified over Generic Netlink that default, 0x00, 0x80, 0xff and 0x42
are returned by GET_RADIO, that SET_EDGE still updates LQI, and that a
received frame reports the configured edge LQI via WPAN_WANTLQI.

Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 drivers/net/ieee802154/mac802154_hwsim.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ieee802154/mac802154_hwsim.c b/drivers/net/ieee802=
154/mac802154_hwsim.c
index 056e64b31b..4ec6a36646 100644
--- a/drivers/net/ieee802154/mac802154_hwsim.c
+++ b/drivers/net/ieee802154/mac802154_hwsim.c
@@ -558,7 +558,7 @@ static struct hwsim_edge *hwsim_alloc_edge(struct hwsim=
_phy *endpoint, u8 lqi)
 =09=09return NULL;
 =09}
=20
-=09einfo->lqi =3D 0xff;
+=09einfo->lqi =3D lqi;
 =09rcu_assign_pointer(e->info, einfo);
 =09e->endpoint =3D endpoint;
=20
@@ -583,6 +583,7 @@ static int hwsim_new_edge_nl(struct sk_buff *msg, struc=
t genl_info *info)
 =09struct hwsim_phy *phy_v0, *phy_v1;
 =09struct hwsim_edge *e;
 =09u32 v0, v1;
+=09u8 lqi =3D 0xff;
=20
 =09if (!info->attrs[MAC802154_HWSIM_ATTR_RADIO_ID] ||
 =09    !info->attrs[MAC802154_HWSIM_ATTR_RADIO_EDGE])
@@ -594,6 +595,9 @@ static int hwsim_new_edge_nl(struct sk_buff *msg, struc=
t genl_info *info)
 =09if (!edge_attrs[MAC802154_HWSIM_EDGE_ATTR_ENDPOINT_ID])
 =09=09return -EINVAL;
=20
+=09if (edge_attrs[MAC802154_HWSIM_EDGE_ATTR_LQI])
+=09=09lqi =3D nla_get_u8(edge_attrs[MAC802154_HWSIM_EDGE_ATTR_LQI]);
+
 =09v0 =3D nla_get_u32(info->attrs[MAC802154_HWSIM_ATTR_RADIO_ID]);
 =09v1 =3D nla_get_u32(edge_attrs[MAC802154_HWSIM_EDGE_ATTR_ENDPOINT_ID]);
=20
@@ -623,7 +627,7 @@ static int hwsim_new_edge_nl(struct sk_buff *msg, struc=
t genl_info *info)
 =09}
 =09rcu_read_unlock();
=20
-=09e =3D hwsim_alloc_edge(phy_v1, 0xff);
+=09e =3D hwsim_alloc_edge(phy_v1, lqi);
 =09if (!e) {
 =09=09mutex_unlock(&hwsim_phys_lock);
 =09=09return -ENOMEM;
--=20
2.56.1


