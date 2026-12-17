Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530636;
	b=qudX3omK57mgeLzs3LOIkRCVywqElEoG5XP7YmXFLOx472jCLFw6NNDDyIxflDgAuOgY
	 cpI+O0LdfyL+xQUJUMXVt/ExWHoxVXpsOUAizZsDHJZJfRUazoAXNPCrsZvzVVCJXRESp
	 NBSI4qtLEzw7RMcg+NNpXf22qBKmdHiZ59X20wdjlDDFYnw2ptzGoAAtICPYYSae2nIz4
	 3hHO6oYxikcLtP+v/MXkNIW/59YYNSNpAfgPzapkfg6vWScYap8y4UO9Kd89CJ+dWXAL4
	 jchZXZivpVSDT7DvUKhToKhIAys5BPSGCXTKYrndoSrFkLRwqsUCfCvJxSUnppK+rvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=TR+zWVquXmuU/FaaaZWFeRPDXYsmxolyzYIFqvbH2cI=;
	b=Zc2gHde5oQzVyxS/c9TKMKPfW9IbWuOupxYbRxQb+OwbWH2+XpSRhtMGPY8fBVeMB0yl
	 zFp3BQNEp1BkzJNRcQLLs2tV/cBJgcr9Ri9K+Lahcb2QsJHWDTgL/dFLkKbjUz+Ezutfy
	 zGljAexcUosylnmQLo9gp95UGYtsgjvzLNet2blrTTLdX9SMB3sZZg1hWyCCWpE/DcQsi
	 DweFsOWe+3AT+LN6JdVuLwOkl4HNvY1osIlUluDgpfhJHfo66fUrnDMyjNz1N7+mnMb9j
	 BhpragLVzBFsmid1PcoZdiOX6CgvSzcSk4UCv+/P1JASy/tzMa0xl+BT3Rjt2A0XZ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1FB606A68C
	for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 18:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1FB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-568042aaf90so118447b6e.1
        for <linux-wpan@vger.kernel.org>; Thu, 17 Dec 2026 10:03:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530635; x=1798135435;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TR+zWVquXmuU/FaaaZWFeRPDXYsmxolyzYIFqvbH2cI=;
        b=yaWRHhBVSQIjB+0OfEWgQeuHd/ygtUhumEIdKyPUw40oM1KkyatS8mthiOTS2Xee2t
         kEAdCxH11G47jZGB5XywiHM0hZEdowBmfTEZk+KsURDR35IlTb1Ci9TUhZLqcNhR0bW5
         +NfMel5vudPp79nqhZd5OhkP33blWXNUc2w0DWeFSWyId4eQDE0PlrZ9YDUdM7mmAjW6
         SvYzD2VjATctkZunse/5jWY4EpKaD+AQF8GzNa0QocgZaywtON/V1jtqg/ZGR+Z48YSY
         coluSyMmeBcgUkdXQrByMWL4V40frt+T0o2bU6oPsJ3Pcjs4GdxjJmHJPB17TfII1Jb1
         xLcA==
X-Forwarded-Encrypted: i=1; AL+hErFuUTfnd19dfxMthgG/9RipgF4yvgq6ZfCmfwnIdHhAhWLCiiCyEQn28AfZ8vTTFWtzz+A1nUhulpDG@vger.kernel.org
X-Gm-Message-State: AB4q+uFONTqudC84c0mKwm7Nudb7jiEtFgFDPoc4GYF1kwrjN2NV8zN8
	KV6ouBlojp+OeXSGnw+FhKDKA5jlIbAxAVeh8r2PZon3RlRlmCA19p/e00PzK1KNehy75x+24np
	6Gp5i30T2URuogEWiNsfewIL6t0I4aXBAdNwL7hAKdpTYO0XFPq1c11FLdfQ=
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c235:b0:580:36ec:ef68 with SMTP id
 5614622812f47-58271b1bc2emr1711133b6e.24.1797530635301; Thu, 17 Dec 2026
 10:03:55 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:55 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b24240b.85da8077.280ac3.000d.GAE@google.com>
Subject: [syzbot] [wpan?] KCSAN: data-race in dgram_bind / dgram_sendmsg
From: syzbot <syzbot+ae451ab6de0dfd4bd9cc@syzkaller.appspotmail.com>
To: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-wpan@vger.kernel.org, miquel.raynal@bootlin.com, netdev@vger.kernel.org, 
	pabeni@redhat.com, stefan@datenfreihafen.org, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9e74372f2d5d Merge tag 'fsverity-fix-for-linus' of git://g..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1566e5bb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=ae451ab6de0dfd4bd9cc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/b843f5f7a726/disk-9e74372f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/8e5524edc47e/vmlinux-9e74372f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/861f7409b83e/bzImage-9e74372f.xz

AI-generated root cause summary:
In net/ieee802154/socket.c, struct dgram_sock packs bound, connected, want_ack,
want_lqi, secen, secen_override, seclevel, and seclevel_override into a shared
bitfield word. While dgram_bind() modifies ro->bound and ro->src_addr under
lock_sock(sk), dgram_sendmsg() reads these bitfields and address fields without
acquiring lock_sock(sk). As a result, dgram_bind() performing a
read-modify-write to set ro->bound = 0 races with dgram_sendmsg() reading
ro->secen_override from the same 2-byte bitfield location, causing the reported
KCSAN data race.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ae451ab6de0dfd4bd9cc

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ae451ab6de0dfd4bd9cc@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in dgram_bind / dgram_sendmsg

read-write to 0xffff888100371bd8 of 2 bytes by task 18081 on cpu 1:
 dgram_bind+0x50/0x2d0 net/ieee802154/socket.c:503
 ieee802154_sock_bind+0x64/0x90 net/ieee802154/socket.c:105
 __sys_bind_socket net/socket.c:1945 [inline]
 __sys_bind+0x1e4/0x290 net/socket.c:1976
 __do_sys_bind net/socket.c:1981 [inline]
 __se_sys_bind net/socket.c:1979 [inline]
 __x64_sys_bind+0x3f/0x50 net/socket.c:1979
 x64_sys_call+0x1ac7/0x2550 arch/x86/include/generated/asm/syscalls_64.h:50
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff888100371bd8 of 2 bytes by task 18073 on cpu 0:
 dgram_sendmsg+0x3ae/0x780 net/ieee802154/socket.c:678
 ieee802154_sock_sendmsg+0x51/0x60 net/ieee802154/socket.c:96
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 ____sys_sendmsg+0x50f/0x550 net/socket.c:2711
 ___sys_sendmsg+0x1c8/0x220 net/socket.c:2768
 __sys_sendmmsg+0x1b6/0x310 net/socket.c:2857
 __do_sys_sendmmsg net/socket.c:2884 [inline]
 __se_sys_sendmmsg net/socket.c:2881 [inline]
 __x64_sys_sendmmsg+0x57/0x70 net/socket.c:2881
 x64_sys_call+0x1fb4/0x2550 arch/x86/include/generated/asm/syscalls_64.h:308
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x0007 -> 0x0006

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 18073 Comm: syz.2.5010 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
