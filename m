Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628991;
	b=sUD2GcwuOoZFsrt3R+FWpas6VvmqpFxUpVfcfkpfhR4c8IfpKb+ZxsUS3jQdpdKVHmux
	 CNljf/qzIfUjk50hQbcbvUDunJtnfzpNP0dX77s9SEoLmZMnvv/lSrw0uoMInRrVMKCdY
	 nmr/2iqlvh+YgIgAf5o3DDY/e/1vDe+ze5JBMKibXkgIK69HBrdGP/xlrBdAakqJKzNVS
	 iGSz5vEcy4xup34XoUWt1M1C5CrflqeJRM1AR9S4VZZK1uyIqk9lnrOlPi/SvWw4A3Re/
	 /6TVwOdRyBMGFwfK4O5ItwB/3fm/WoTlaVu1WeczBncNvrAkVyysI22a2QkYzhYJiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
	b=vGtH5nbbszERtW5WWTh51ku8O02qVI+A1XKt0z8tP9jIZ0/FlcFqjMsZSY7Gzmg7UsRF
	 5XEXd+vSn+Y5h/gQd7xaUDtKFuku54QwZjiKbzHG8SVHrwYtKUh7DhoisYxBv4fsbkjgX
	 red3oAQGHisp4oEn2iXE198K1ocyl7C7wEGOnxuHp2WXTBWdT4eyPpNMc8b5zvOevVW19
	 wi7eDex87/zzGJIVgZoHU9cazTuM52433Lkkl6oo7bzXENdCA5QFQuAkZd9mUeOCzwCMw
	 W/0DyNZUIL1V09E9gQ/Zu1z7hRl6BCNoi+sIZUSAvFsbH71DBSwjKMiwMJogCiIYePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aE/dW5EQ";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E61606A31D
	for <linux-wpan@vger.kernel.org>; Mon,  7 Dec 2026 07:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aE/dW5EQ
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1324267eec.0
        for <linux-wpan@vger.kernel.org>; Sun, 06 Dec 2026 23:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628989; x=1797233789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=aE/dW5EQueBbal2loCNZ6guhlgRlUVy0k75g02FneGtD/80+dy9CH/2AcJWaq1/J5H
         MyGch9aoAZ/OUJo9jmqvOst58k6cQkr/8lVOL8yeY4xslOE//2oULdrc2bRz3pYrKXTe
         OtqPM5OcImhwUg3K50fAPtDkM6vSFKSNg4i/phDO7qFzmhXXAwV+yTYJVCDWbbKccV+m
         FaL2JWEYhssrEcLh0dVe0mVeUpqCcyQMlGHeVkdTIlI5q7cd7CEhHAcj6XclZUY8heQc
         mLkPEh8lEyc0rYNqu7KeG3utNgyMe5UtDhwR9ElA1N/lxILdujnie2JqoBvMU1tKqq8r
         fKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628989; x=1797233789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7DiyQ6cUjOd2yWEHdRwYUIsBhmT3+ZbdHvmTJTib8c=;
        b=YfyxHs6H0aXScwJ3hDhow5mkqMWkJoDV2fbhhfh6mqPAEJXqDVmrEfDQRtJqJaEF+j
         g3gn+eLk9kcz8RzlWDvOTDlzgF8+3RDoElKEO2sDYEEFcbkrUK0UtjdVkfDIaXr08cHv
         GAfIpzYBQh0kGIKRB/JD2YQ1V1OeNY4h/pKgA3ORqdnT66ad+HvP6UpvbmKxIwDXnsDp
         WUL7zHpPQuIwqNhVOpsvP2jQpBvFr+lUORhVJd7VF237qYU1GwvT00Ci/rA2e80EQx4/
         XLG25nRM3AHPReomcGIVoqN1QnfkTU9MGa6okHPXazdBIPLZkKcOKifAid50iXJ3gcZh
         z+sQ==
X-Forwarded-Encrypted: i=1; AL+hErHfIll7UR7Cj552GggQI4CLXTIYLvmtvhnlK0hEwn8NEc+afsb/0wMBF3OL8Ynjl3iF1ED3oidQ4IyX@vger.kernel.org
X-Gm-Message-State: AB4q+uGRiZShrOgcvQ7qzZCFVPivFj/ePKRb5sMcw6A7bQyoBhFjHDmO
	njvPAp4hKU94RQZlfjsCl0ExlA991uHwyQ76KHXBEpjORCzSd68kKhVJ
X-Gm-Gg: AZFdTZfDoWw7uibqMw8CVu8PSkb7P/kKM43AxnUFsKhwNsaKNmdjbjmaIErrku65CIB
	D2OjOWAm5yKtAMq4TevCpsC70VS7zdUGYQNzgeXXCZev6erusktD5XGbb5h+fYPsgw/G9fXjPuQ
	Afpc+XsEQ6AhxKJsifWMClTaW9M5xyXRqXBMqTvohgHswiFnzLCiXzdBsHtF1T+e92paAFv5lHI
	uk3vFtBOgt7cvjvCxoofIonT0LEBPpNbE5q1C5UWk2pI0Hhs36RfclhKA7aoQxOLX7KCTqZNmA+
	6a8j41FGhl41jCmYdFlqEv68t4t/NR6+F7uxaCwWFwckfjfKhVTSzWVBxiv3yOkYUUSgCVAZj7t
	yI3vaGIwZAZuJvhUzcQ/1L+5BSCn5X8eXUfDXhTgJU90WcYxqBG2Rooug12SRxTn7EO3Awtop5H
	Mi+CP8WxKAMpLVNHJkecTzBSTI5XOtWiKeUcjZ677LcHAe5omWN8g+71lEfDd6WzdGHIP2QzS4e
	eTLhGd6N06G7K05KHe56ff+Eh5Inrd3vnjhTzWyNCYc10P4NRsSZQopYH5HMLMB+78yYwB3J55r
	A8503a4XkBQJNG+/IcFkSMU+FLgKeIyzzjb8+Yf2xbpB/mmAODNRJQEV
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr10506062eec.23.1796628989218;
        Sun, 06 Dec 2026 23:36:29 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm38092462eec.15.2026.12.06.23.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:36:28 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Alexander Aring <alex.aring@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-wpan@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] 6lowpan: don't take RTNL in the short_addr debugfs getter
Date: Mon,  7 Dec 2026 07:36:18 +0000
Message-ID: <20261207073618.4119793-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Reading /sys/kernel/debug/6lowpan/<dev>/ieee802154/short_addr can
deadlock against deleting that lowpan device.

lowpan_short_addr_get() takes RTNL. The lowpan device is deleted with
RTNL held, either by "ip link del" or when the underlying wpan device
goes away, and the deletion removes the device's debugfs directory.
debugfs removal waits for reads that are still running on the removed
files. So if a read is waiting for RTNL at that moment, the deletion
waits for the read, the read waits for RTNL, and RTNL is never
released:

  CPU0: ip link del lowpan0          CPU1: cat .../short_addr
  rtnl_lock()
                                     lowpan_short_addr_get()
                                       rtnl_lock()
  lowpan_dellink()
    lowpan_unregister_netdevice()
      lowpan_dev_debugfs_exit()
        debugfs_remove()
          waits for CPU1

From then on every RTNL user on the machine hangs.

The getter does not need RTNL. short_addr is an aligned __le16 that is
only written under RTNL, and the receive, transmit and neighbour
discovery paths already read it without RTNL. The wpan_dev that the
file points to stays allocated while a read runs: the lowpan device
holds a reference on the wpan device and drops it only after the
debugfs directory has been removed. Read the field with READ_ONCE()
instead.

Fixes: cfce94653dad ("6lowpan: add support for getting short address")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
I found this while looking for debugfs and sysfs files that are
removed under a lock that their own read or write handler also takes.
Reading the file needs root. The delete side does not need a command:
unplugging a USB 802.15.4 adapter takes the same path.

I reproduced it in QEMU on 7.4-rc3, with syzbot's upstream config plus
CONFIG_6LOWPAN_DEBUGFS and the built-in mac802154_hwsim radios. One
thread creates lowpan0 on wpan0 and deletes it again in a loop, the
other keeps reading short_addr. Without the patch the first delete
never returned, and the hung task detector reported both tasks. With
the patch, 300 rounds went through with no lockdep, KASAN or hung task
report.

I also checked that the file still shows the right value: set the
short address to 0x1234 with nl802154, read 0x1234, change it to
0x0042, read 0x0042. The result is the same with and without the
patch. Built with GCC 8.5 and W=1. The two test programs are small C
files, and I can send them if that helps.

AI tools assisted with the analysis, the code and the changelog.

 net/6lowpan/debugfs.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/6lowpan/debugfs.c b/net/6lowpan/debugfs.c
index d959b13..237d2e1 100644
--- a/net/6lowpan/debugfs.c
+++ b/net/6lowpan/debugfs.c
@@ -211,9 +211,7 @@ static int lowpan_short_addr_get(void *data, u64 *val)
 {
 	struct wpan_dev *wdev = data;
 
-	rtnl_lock();
-	*val = le16_to_cpu(wdev->short_addr);
-	rtnl_unlock();
+	*val = le16_to_cpu(READ_ONCE(wdev->short_addr));
 
 	return 0;
 }
-- 
2.53.0

