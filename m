Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583618;
	b=ayHLL5cZBmsCu4vy2K4l3jvdkR7QxtNBFETRzgqyglAAeySD1Z9/Qehg6IYRZU3yc2UN
	 hS55djMJqgYpZj/RZ6ow2SqaowZq4qrkkZpe+MYPcrcUGbNtKpAA6EHtglA9gQzMRRWGU
	 C+ZE6G11Lar67jgTpVn/NomKCPwQzaYqs9kWLU0bFKjZVIOvBt8I5AGJ+giWMmuLBKmSF
	 xqT3qTjLdfsaIcVibMQIYtXpzpLOvNbSlKvzMPNr0Bq6W8WZ2603UmmLTXYXujOPzQjH2
	 uGoeLNO7PUfXslnIsKEvel2X+UA4DFevi/3o1hmz8U81v+4ApoqAl9zZr8njAsFfCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TnnPCc0MKbqDdgPvNar0vgGXpFjBcQndmdGAzacw4tA=;
	b=mElrav4tcZynr+EojaB1xmZL7bKlGD2Ehw2rLKQATCUJfYOdY0kCJuDSrhoXJ5dCk4vl
	 dRi3Z5Sb4nbpDOETOaDXVDkZFW46Q3o/3vhux1gSfdFeXobkjwTj0uxKINc99hfovUIDd
	 +lhwlGYUDj0jsTlD1jcwGw7B9oBIHJ1s8JgwGksunUZt8aSpnI6EAtorpe6LwEB7e7OKk
	 v7+CANDshi/UCOYfSspZCOfpBjlaQMSLYXib+epGVlDj6dbAZKC47WKXm4Xq4AV1zXZN1
	 xS1O5zJKIAKBe2YF/MYNBtO1zm2Wcu0Jvb+c4FkF6f0JhpYyN+m3/BdDKpQByFyK2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWQh0ZX9;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42C360A2623
	for <linux-wpan@vger.kernel.org>; Fri, 18 Dec 2026 08:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42C360A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWQh0ZX9
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1240253a12.1
        for <linux-wpan@vger.kernel.org>; Fri, 18 Dec 2026 00:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583617; x=1798188417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnnPCc0MKbqDdgPvNar0vgGXpFjBcQndmdGAzacw4tA=;
        b=XWQh0ZX9lFvPntqZcFaIwMLqD4PuiwDEU3btrl8qoJt/B8EtuSYh1hELL4d7QBWXRz
         kPtbYnZ7eY0fKPi/YAE1xImuV+g9u7Ktruqnw+pogEa912rD5bNpYGCX9yf8uB/2YN4w
         BpDGxmQD0NRkBjx7t5q9iCg1bV/gYUkBLC6yv2pQEPGeQqDKqppuus2N4oT99ysZNXIc
         EDKdrL1ULG+ROey3/OvS1LgLtVjZllYQpO8JKOxPa/FLodq+6WXuerELpH1iv4ki5/2x
         WJt/6DrZFDeQ9uwNucI6HOlDRBOgi9OjWLRSGjB94myllKHxpE8GVYshXVLkoxhJaFff
         iIWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583617; x=1798188417;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TnnPCc0MKbqDdgPvNar0vgGXpFjBcQndmdGAzacw4tA=;
        b=Mqcu+Mq5SmidFyTHHrAzXxyqOpD+NUNfgzc881LIFOyVdC2nJHpz9wQ/qE09+DRsS0
         RX5dIggGD4ZXBLoJs26OngIG5zhmkrenPFO/mdyBTtteFlvh5frrYbFgEjc//tuBeOfd
         XB8335J132+Xm0UAh27DoblwF2cjdggNRRyfBeMKv9atepxLjeTwTjbvL7kwAztr+1AX
         s4rXEJ3Xs5SzHU9uVeBuEMLy5Pg/OkArotJEGWB5GG/9MrF8yaUTv/vwhBOSIxqyQB8Q
         uMKP4MtLcSfjHnZe7B5ax68J+YkFHe3C3sqPsVY5u3u/OflHVksTxODmK1OKlNYEfD6f
         Tu6g==
X-Forwarded-Encrypted: i=1; AL+hErGCP7yAvp1mHBTakp/CUOit+hXkU3LN0SBmZBeCsAv3/T50a0m+A9Qy7dEXIYSMdNurAOQwnR/pJDz1@vger.kernel.org
X-Gm-Message-State: AB4q+uHaPHtJ982W4ZRpGnNFuYOujURJOad2rwdU3k98yNheJBHgjrWh
	aVem5e5vCmtqTH5oc7wGOUvU0nlYZMC6+NgkzXz+D6rAOGzyg02koGKFO0xXHZzsTK0=
X-Gm-Gg: AZFdTZeeESzaO6CR3yNJsbukfQ53NYdZrfUiPNwNAOgP0Cj3TmhDrvfao6ZJTQfC4/8
	GiJUIYx6w5CumyDQqReGMiL/0747zBUWE9Vy9aijg1CVM1Hrjlbrl5cEHKtEdYUcL8YKxniZXzl
	38ITepIAb+lUjuctffxLfuIzTFAHhxgky6S+p5CpeReXpLkDhXx49zEmnvkBL6zO4asJIT3RJOg
	ayFKUSc8gAekdcZ3BgpjygF/l2L1PO6/peIQVeGoDKpI50I/Deg+4Z8qT5kvZ3q1xVaIiprjO8B
	SU0sHRGsYiNloS0C2/E2J0Ol66JKOhtOWa9q3SqIavdDc1TZ5aHQmlT+cdxbTVU1L3IKtKF7J82
	39nQbw35dAYafRoqZgk2cK13EQmKRQjOkj1Q84OGZ2i4YpRulE7vjsOE2/M/VwfQv7jvuKrUdgv
	jK0YWoc1x5gxCtwNKwoINmlkOJDXxLa9Y47LUrY7G3Umbwxdm2dZ14/tx0byvABFNOEw9F2qhai
	yk7xcAY0BkcCDOba+GSD/eJfnw/0mmtm/heHTvN+QADGO5F2B0TlO6C/1zR1s92xwsE9QrH4d4+
	wL7eRGJYZ/aQVvD64glUcMun33qa4refKwQr27BD0oBryDVF9Dx8bDIER0wYqbnqTg0NkXzV+kU
	rx/8=
X-Received: by 2002:a17:90b:3848:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b970289b10mr4027721a91.47.1797583616916;
        Fri, 18 Dec 2026 00:46:56 -0800 (PST)
Received: from cover.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c51b354sm1705201a91.4.2026.12.18.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:46:56 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org
Cc: Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 12:38:01 +0800
Subject: [PATCH net v2 0/1] 6lowpan: validate the headers used by IPHC
 compression
Message-ID: <cover.1797568681.git.xuyuqiabc@gmail.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linux kernel maintainers,

The issue was found by AI-assisted static analysis at Nebusec
(https://nebusec.ai/) in net/6lowpan/iphc.c, net/6lowpan/nhc.c,
net/ieee802154/6lowpan/tx.c and net/bluetooth/6lowpan.c.  The reproducer
requires root: it needs a 6LoWPAN netdev on top of a mac802154_hwsim
radio, which is not tied to a net namespace.  Valid frames from the IPv6
stack and AF_PACKET SOCK_DGRAM keep taking the same compression path.
A frame whose transport header is missing or not linear falls back to
the inline nexthdr encoding; a frame without a full IPv6 header is
rejected, and a transport header supplied at a different offset is
ignored in favour of the header directly after the IPv6 header.

This bug is tracked at: https://bugtracker.nebusec.ai/f/10805

We will provide detailed information about the bug
in this email, along with a PoC to trigger it.

Changes in v2:
- Rewrite the commit message more concisely.
- Keep only three root-cause Fixes tags: 44331fe2aa0d, 3bd5b958c2a2
  and 55441070ca1c.
- Move the Bluetooth IPv6 header validation from setup_header() to
  bt_xmit(), before calling setup_header(), and drop its negative offset
  check.  bluetooth-next already guards setup_header() as
  c779b53b14e4c, but net does not.
- Drop Reported-by: Vega; the finding came from AI-assisted static
  analysis at Nebusec.
- Drop the unreachable negative network_offset checks.
- v1 Link: https://lore.kernel.org/all/cover.1797519720.git.xuyuqiabc@gmail.com/

---- details below ----

Bug details:

lowpan_header_compress() parses the IPv6 header and then decides whether
to use NHC compression based on hdr->nexthdr.  Neither step checks that
the bytes exist inside the frame or lie in its linear area.

The NHC compress callback reads the transport header and
lowpan_nhc_do_compression() then pulls nhc->nexthdrlen bytes.  A frame
that carries only an IPv6 header, or that keeps its transport header in
a fragment, therefore has the callback read past the end of the linear
area, and the pull that follows is charged against bytes that do not
hold a transport header.

The callback also trusts skb->transport_header:
lowpan_nhc_do_compression() only set it when it equalled the network
header, and AF_PACKET can already set it through PACKET_VNET_HDR with a
csum_start near the end of the frame.  Checking only the network offset
would let udp_compress() read past the linear area.

Measured with dynamic debug on a 40-byte IPv6 frame whose nexthdr is UDP
and which carries no UDP header at all.  udp_compress() runs, logs
"UDP header: can't compress", and encodes the source port, destination
port and checksum it read past the end of the frame.  The IPHC header
for that frame is 41 bytes instead of the 35 bytes the inline nexthdr
encoding needs.

The same happens on the AF_PACKET SOCK_RAW path.  A lowpan device
reserves hard_header_len bytes, so an 80-byte raw frame with the IPv6
header at offset 40 reaches compression with a non-zero network offset,
and the transport header lands one byte past the last byte of the
frame.  An 80-byte raw frame reproduced the same "UDP header: can't
compress" line on the unpatched tree.

The fix validates the IPv6 header before it is parsed, drops the link
header ahead of a non-zero network offset so the pulls that follow start
at the IPv6 header, requires the transport header to be in the linear
area before taking the NHC path, and sets the transport header to the
position directly after the IPv6 header before calling the compress
callback.  The header is still pulled in with pskb_may_pull() before hdr
is taken; only the later linear-area test uses skb_headlen(), because a
pull at that point can move skb->head and leave hdr dangling.  Both
checks account for skb_network_offset(skb), so they remain correct when
skb->data points at a link header ahead of the IPv6 header.  The
ieee802154 caller subtracts the dropped link header from the datagram
size it reports, so fragment header size and offsets describe the IPv6
datagram.  The Bluetooth transmit path also ensures the IPv6 header is
linear before setup_header() reads it, and both callers now propagate
the compression error; on the Bluetooth side a frame that fails
compression is dropped instead of being sent unmodified.

Farhad Alemi posted a fix for the same missing checks in September
(https://lore.kernel.org/all/CA+0ovCgMrVBnn+0d198i0th0bcr0EAwNZ=0juh1ug8DdJX5mPw@mail.gmail.com/).
It added a caller-side pull, but also pulled again inside
lowpan_nhc_check_compression(), where a pull can move skb->head under the
caller's hdr pointer, and it did not change the two callers that ignore
the error.  This patch keeps the pull in the caller that owns hdr, tests
the linear area with skb_headlen() without reallocating, and updates both
callers.  The three Fixes tags point at the commits that introduced the
unchecked IPv6 header, UDP header and Bluetooth setup_header() accesses.

Reproducer:

  # modprobe mac802154_hwsim
  # ip link set wpan0 up ; ip link set wpan1 up
  # ip link add link wpan0 name lowpan0 type lowpan
  # ip link set lowpan0 up
  # gcc -O2 -static -o poc poc.c
  # ./poc lowpan0

  poc.c sends one 40-byte IPv6 header with nexthdr set to UDP and no
  transport header at all.  packetdrill cannot express this trigger: it
  depends on a 6LoWPAN netdev created over a simulated 802.15.4 radio.

We reproduced the behaviour on the unpatched tree and on the patched tree
in x86 QEMU guests with the same configuration (2 vCPU, 2 GiB) and
CONFIG_KASAN=y, loading mac802154_hwsim, and dynamic debug enabled for
the 6lowpan and nhc_udp modules.

Observed on the unpatched tree.  The frame enters compression with
skb->len = 40 and the transport header at network_header + 40, one byte
past the last byte of the frame.  The DBGENTRY line below comes from a
temporary print added to the test kernel, not from this patch:

  DBGENTRY len=40 data_len=0 headlen=40 th=136 nh=96
                  nexthdr = 0x11
                  dest    = 2001:db8::2
  UDP header: can't compress
  header len 41 skb 73

The final length follows from the pulls: 40 - 8 (the pull keyed on
nhc->nexthdrlen, which removes the first 8 bytes of the IPv6 header) = 32,
the pull of the 40-byte IPv6 header is a no-op because skb_pull()
returns early when len > skb->len, and pushing the 41-byte IPHC header
gives 73.

With the patch the same frame does not take the NHC path, so no
transport byte is read or pulled and the inline nexthdr encoding gives a
35-byte header:

                  nexthdr = 0x11
                  dest    = 2001:db8::2
  header len 35 skb 35

Both lines above, and the patched raw line below, come from a kernel
built from commit 6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a (version
7.4.0-rc6-00241-g6be19a38bd72).  The unpatched raw line below comes from
the baseline test kernel.

The 80-byte SOCK_RAW frame reaches compression with the same IPv6 header
and network offset 40:

  unpatched:  "UDP header: can't compress", "header len 41 skb 73"
  patched:    "header len 35 skb 35", no NHC line

  The raw variant is the same program with SOCK_RAW and a 40-byte link
  header prepended to the IPv6 header.  The patched run drops the 40-byte
  link header after validating the IPv6 header, then removes the IPv6
  header and pushes the inline 35-byte header, so skb->len is 35.

Neither kernel reported a KASAN splat for these frames.  The read lands
inside the skb head allocation for these producers, so the bug is
visible through the encoded header rather than through KASAN.  The other
nexthdr blocks in the logs are unrelated IPv6 traffic on the same radio.
The trailing "Kernel panic - not syncing: Attempted to kill init" in the
logs is the test script powering the guest off, not a crash from the PoC.

------BEGIN poc.c------
#define _GNU_SOURCE

#include <arpa/inet.h>
#include <errno.h>
#include <linux/if_packet.h>
#include <linux/if_ether.h>
#include <net/if.h>
#include <netinet/ip6.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

static void die(const char *msg)
{
	perror(msg);
	exit(1);
}

int main(int argc, char **argv)
{
	const char *ifname = argc > 1 ? argv[1] : "lowpan0";
	struct sockaddr_ll addr = {
		.sll_family = AF_PACKET,
		.sll_protocol = htons(ETH_P_IPV6),
		.sll_halen = 8,
	};
	struct ip6_hdr hdr = { 0 };
	unsigned char frame[sizeof(hdr)];
	unsigned char bcast[8] = { 0xff, 0xff, 0xff, 0xff,
				   0xff, 0xff, 0xff, 0xff };
	int fd;
	ssize_t ret;

	addr.sll_ifindex = if_nametoindex(ifname);
	if (!addr.sll_ifindex) {
		fprintf(stderr, "if_nametoindex(%s) failed\n", ifname);
		return 1;
	}
	memcpy(addr.sll_addr, bcast, sizeof(bcast));

	fd = socket(AF_PACKET, SOCK_DGRAM, htons(ETH_P_IPV6));
	if (fd < 0)
		die("socket(AF_PACKET)");

	hdr.ip6_flow = htonl(6u << 28);
	hdr.ip6_plen = htons(0);
	hdr.ip6_nxt = IPPROTO_UDP;
	hdr.ip6_hlim = 64;
	if (inet_pton(AF_INET6, "2001:db8::1", &hdr.ip6_src) != 1)
		die("inet_pton(src)");
	if (inet_pton(AF_INET6, "2001:db8::2", &hdr.ip6_dst) != 1)
		die("inet_pton(dst)");

	memcpy(frame, &hdr, sizeof(frame));

	ret = sendto(fd, frame, sizeof(frame), 0,
		     (struct sockaddr *)&addr, sizeof(addr));
	if (ret < 0)
		die("sendto");

	printf("sent %zd-byte IPv6 header-only packet on %s\n", ret, ifname);
	close(fd);
	return 0;
}
------END poc.c------

Best regards,
Yuqi Xu

Yuqi Xu (1):
  6lowpan: validate the headers used by IPHC compression

 net/6lowpan/iphc.c          | 11 +++++++++++
 net/6lowpan/nhc.c           | 21 ++++++++++++++++-----
 net/bluetooth/6lowpan.c     | 10 +++++++++-
 net/ieee802154/6lowpan/tx.c |  8 ++++++--
 4 files changed, 42 insertions(+), 8 deletions(-)

-- 
2.56.1
