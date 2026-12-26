Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319370;
	b=zeYR546ePP1hrHgmSR6I4cAM5Y3oQ5mjqY32JXVdPC9DZeqrhN7TNujCTKKqIXwQpIIB
	 J4j1t6+tBvH4uGcRL6yLsX+A5HaUwZuM/94ZjEyzfq+8kEZ7YUuGJJOcVs8B3JBBAGLBP
	 v0RGNzKo81ENaP4W/x3eDpUDh7Sxp6VzMfRYhItUfZStTWL/fNnQwIV0IB44NIOFerTTT
	 75Xf8kO2wwSdyklQdmWo/GChT+boSrPsylneeKd7Q9rghbjZomsNTom7LGEnB9AGsF0ii
	 txjwqZlDasycZbsUNolUPXd4pNEqWguqu9/o8kzVvnyBeWCeIJNypX9AuaVceFLndTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319370;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iHWd+45/pP8UWtuR5/aGrrxWqF8segN9Pcffu965a+8=;
	b=Az83MeGNxbxRtUZeiKBUtRHd7gQPq3L5HxXGoPa8Qq/drLCdzNhYlNL2DvifQOOsFq/T
	 gLiBRn22TYeJ/AySJQXL5GodSqaB96axwVV9lDLVFqZi2KfMnMRUNCJDaHEV8cQ0FYsm6
	 gw8K8NZphm/srYNM3lQRjEbjAN5uvZhIZbcmre3jbCnWTacz8FmJO4NiphSuYq7X+yjt9
	 kSNQlNwi5furnhEgHHNZtjcrw1eZuNkfMh134CVSqeeSe4K47v1vswHIBxZZHv+svu/ok
	 Hw25O9e2Nhr1NbuuF6EXXrrkBWFw1ptNfQP2BspVk8YoFKW1LPSOezMRWmHzFI3XASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Fnz9m+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AFE606A31A;
	Sat, 26 Dec 2026 21:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Fnz9m+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802771F000D9;
	Sat, 26 Dec 2026 21:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798319369;
	bh=iHWd+45/pP8UWtuR5/aGrrxWqF8segN9Pcffu965a+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i2Fnz9m+WWbWKbXdIpk1SPiddFuCP2mQIE3rrlBM3jpJ1aC4OgWtsUgb7xjS40eFu
	 5vCF4kN7dKWrT4GQHnrnuzx65wtg13618Ho0EfdTFyRWZbRjbstAEq1pzHbH1gYBwp
	 10pnXRi8+9BUqynFhsIw/OI2kh0qyeRvxF6L69rUqDcO+swDfi6WLh1j+QMqrozMJV
	 j1U8p9d0ftVS/LXAnB9TGBQMIkmeqNQss+9931+zJ+FYIFF9GW/UZ3l8HcvzM82Vji
	 SxBJY6GdILjtgk96veIMu1v6fCCdT/dNfiMmBeONcJw/4/cJvLHfvpCW10t0G5dbYc
	 rmMuVmOH5GNog==
Subject: Re: [PATCH net] mac802154: enforce configured security levels on RX
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 21:09:29 +0000
Message-ID: <179831936906.179043.2617484833214843659@kernel.org>
In-Reply-To: <20261224073538.1581722-1-shawnq1@163.com>
References: <20261224073538.1581722-1-shawnq1@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The protected-frame path of mac802154_llsec_decrypt()
  (net/mac802154/llsec.c:1085) still calls llsec_lookup_seclevel() with…
- [Medium] With LLSEC enabled, the new branch in
  mac802154_llsec_decrypt() (net/mac802154/llsec.c:1019-1058) drops…
- [Medium] mac802154_llsec_seclevel_add() accepts several rules for the
  same frame type (and command ID) as long as sec_levels or…
- [Low] The new unsecured-frame branch in mac802154_llsec_decrypt()
  releases sec->lock at net/mac802154/llsec.c:1026, right after testing…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mac802154_llsec_decrypt() commits the received frame counter to the…
- [Medium] This problem wasn't introduced by this patch, but nl802154
  uses two different formats for NL802154_SECLEVEL_ATTR_LEVELS.

--

mac802154: enforce configured security levels on RX

This commit makes mac802154_llsec_decrypt() apply the configured security
level policy to unsecured frames when LLSEC is enabled, treating them as
level zero. It also makes the level mask check effective for protected
frames, so that levels absent from the configured mask are rejected.

> diff --git a/net/mac802154/llsec.c b/net/mac802154/llsec.c
> index 32565f18897e5..cb3c0cb9c2933 100644
> --- a/net/mac802154/llsec.c
> +++ b/net/mac802154/llsec.c
> @@ -1009,14 +1009,53 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)

[ ... ]

> -	if (!hdr.fc.security_enabled)
> +	if (!hdr.fc.security_enabled) {
> +		/* Unsecured frames have level 0 and still need policy checks. */
> +		read_lock_bh(&sec->lock);
> +		if (!sec->params.enabled) {
> +			read_unlock_bh(&sec->lock);
> +			return 0;
> +		}
> +		read_unlock_bh(&sec->lock);
> +
> +		/* The command identifier is the first octet of an unsecured payload. */
> +		if (hdr.fc.type == IEEE802154_FC_TYPE_MAC_CMD &&
> +		    skb_copy_bits(skb, 0, &cmd_frame_id, sizeof(cmd_frame_id)))
> +			return -EINVAL;
> +
> +		rcu_read_lock();
> +		if (llsec_lookup_seclevel(sec, hdr.fc.type, cmd_frame_id,
> +					  &seclevel) < 0) {
> +			err = -EINVAL;
> +			goto fail;
> +		}

[Severity: Medium]
Can this break scanning and association on interfaces that have LLSEC
enabled but only a data frame rule configured?

A missing rule now means the unsecured frame is dropped, and
mac802154_llsec_init() leaves the security_levels list empty. The beacons
and the association and disassociation commands generated in
net/mac802154/scan.c are always sent unsecured, for example in
mac802154_perform_association():

	frame.mhr.fc.security_enabled = 0;

mac802154_send_beacons_locked(), mac802154_send_disassociation_notif() and
mac802154_send_association_resp_locked() do the same. These frames are sent
through:

ieee802154_mlme_tx_locked()
  ieee802154_tx()

which bypasses mac802154_llsec_encrypt(), so there seems to be no way for a
Linux peer to secure them.

On receive, ieee802154_subif_frame() calls mac802154_llsec_decrypt() before
beacons and MAC commands are queued. With LLSEC enabled and no level 0 rule
for these frame types and no device exemption:

  - scans discard the received beacons
  - mac802154_perform_association() times out because the association
    response is dropped
  - a coordinator ignores association requests

All of these frames were accepted before this patch.

If the stricter policy is intended, could the commit message say that a
missing rule now means drop, and that scanning and association need explicit
level 0 rules for beacons and for each command identifier? The patch carries
a Fixes: tag, so it may be backported to existing setups.

> +
> +		if (seclevel.sec_levels & BIT(IEEE802154_SCF_SECLEVEL_NONE)) {
> +			rcu_read_unlock();
> +			return 0;
> +		}
> +
> +		if (!seclevel.device_override) {
> +			err = -EINVAL;
> +			goto fail;
> +		}
> +
> +		dev = llsec_lookup_dev(sec, &hdr.source);
> +		if (!dev || !dev->dev.seclevel_exempt) {
> +			err = -EINVAL;
> +			goto fail;
> +		}

[Severity: Low]
Is it safe to call llsec_lookup_dev() here after sec->lock has been
released?

For a frame with no source address, llsec_lookup_dev() calls
llsec_recover_addr(), which reads several params fields with neither the
lock nor READ_ONCE():

net/mac802154/llsec.c:llsec_recover_addr() {
	__le16 caddr = sec->params.coord_shortaddr;

	addr->pan_id = sec->params.pan_id;
	...
		addr->extended_addr = sec->params.coord_hwaddr;
	...
		addr->short_addr = sec->params.coord_shortaddr;
	...
}

struct mac802154_llsec documents a different rule for these fields:

	/* protects params, all other fields are fine with RCU */
	rwlock_t lock;

mac802154_llsec_set_params() updates them in place under write_lock_bh().
The update can overlap live receive, because ieee802154_start_req() tests
netif_running() before taking the RTNL lock and does not repeat the test.

Could the seclevel_exempt check then use a mixed coordinator address, or a
torn coord_hwaddr on 32-bit systems, and judge an unsecured frame against
the wrong device entry?

Would it work to hold the lock across both the enabled test and the device
lookup, or to copy the needed params while the lock is held? The protected
path already had the same unlocked read before this patch.

> +
> +		rcu_read_unlock();
>  		return 0;
> +	}

[ ... ]

> @@ -1048,9 +1087,8 @@ int mac802154_llsec_decrypt(struct mac802154_llsec *sec, struct sk_buff *skb)
>  		goto fail_dev;
>  	}
>  
> -	if (!(seclevel.sec_levels & BIT(hdr.sec.level)) &&
> -	    (hdr.sec.level == 0 && seclevel.device_override &&
> -	     !dev->dev.seclevel_exempt)) {
> +	/* Level 0 was rejected above; all other levels must match the policy. */
> +	if (!(seclevel.sec_levels & BIT(hdr.sec.level))) {

[Severity: High]
Does this check the right rule for protected MAC command frames?

The lookup just above it in mac802154_llsec_decrypt() still passes a
constant command identifier of 0:

	if (llsec_lookup_seclevel(sec, hdr.fc.type, 0, &seclevel) < 0) {

For IEEE802154_FC_TYPE_MAC_CMD, llsec_lookup_seclevel() needs an exact
cmd_frame_id match, and real commands use identifiers 0x01 to 0x09. The mask
tested here therefore comes from the rule for identifier 0, not from the
rule for the received command. The new unsecured branch does pass the real
identifier.

An identifier 0 rule can be installed, since llsec_parse_seclevel() in
net/ieee802154/nl802154.c only checks the upper bound:

	if (sl->cmd_frame_id > NL802154_CMD_FRAME_MAX)

For example, with these two rules:

  MAC command, id 0x00, levels MIC-32
  MAC command, id 0x01, levels ENC-MIC-128

a MIC-32 association request (id 0x01) passes this check, although its own
rule forbids that level. mac802154_rx_mac_cmd() then acts on the real
identifier, and nothing rechecks the level after decryption.

The opposite also happens: a command allowed by its own rule is now dropped
if the identifier 0 mask lacks that level. With no identifier 0 rule, every
protected command is rejected, which was already the case before this patch.

The commit message says:

    reject protected frames whose
    level is not allowed.

Is that achieved for MAC commands? For the encrypting levels (4 to 7) the
identifier is still ciphertext at this point, so would the per-command check
need to run after decryption? For the MIC-only levels (1 to 3) it can be
read directly.

[Severity: Medium]
What happens here when several rules exist for the same frame type?

mac802154_llsec_seclevel_add() accepts them as long as the mask or the
override flag differs, because llsec_find_seclevel() compares both fields:

		    pos->device_override != sl->device_override ||
		    pos->sec_levels != sl->sec_levels)
			continue;

llsec_lookup_seclevel() returns only the first match:

			*rlevel = *level;
			return 0;

If a data frame rule with levels BIT(5) is added, followed by another with
levels BIT(6), both adds succeed. Is every protected data frame at level 6
then dropped with -EINVAL, depending only on insertion order?

The old condition also required hdr.sec.level == 0, which had already been
rejected earlier in the function, so the mask had no effect on protected
frames and this configuration worked before.

The new unsecured branch has the same behavior if the first matching rule
lacks both BIT(0) and device_override but a later rule has them.

Should all matching rules be evaluated, or should a second rule for the same
frame type and command identifier be refused?

[Severity: Medium]
This is a pre-existing issue, but can the mask tested here end up empty on
big-endian systems when a dumped rule is replayed?

nl802154_send_seclevel() in net/ieee802154/nl802154.c dumps the attribute as
a u32:

	nla_put_u32(msg, NL802154_SECLEVEL_ATTR_LEVELS, sl->sec_levels) ||

while nl802154_seclevel_policy and llsec_parse_seclevel() treat it as a u8:

	[NL802154_SECLEVEL_ATTR_LEVELS] = { .type = NLA_U8 },

	sl->sec_levels = nla_get_u8(attrs[NL802154_SECLEVEL_ATTR_LEVELS]);

nla_parse_nested_deprecated() only warns about the length mismatch, so a
tool that sends the dumped attribute back unchanged has its first byte used
as the mask. On big-endian that byte is 0.

An add then installs an empty mask, and a delete does not find the original
rule. With this patch an empty mask rejects every protected frame of that
type, where previously it had no effect on them.

Could the dump and parse sides be made to agree on one format?

>  		err = -EINVAL;
>  		goto fail_dev;
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but can a forged frame lock out a
device further down in mac802154_llsec_decrypt()?

The received frame counter is stored before the frame is authenticated:

	err = llsec_update_devkey_info(dev, &key_id, frame_ctr);
	if (err)
		goto fail_dev;
	...
	err = llsec_do_decrypt(skb, sec, &hdr, key, dev_addr);

llsec_update_devkey_info() stores frame_counter + 1 in either the device or
the per-key entry, and nothing restores the old value when the MIC check in
llsec_do_decrypt() fails.

The source address, key identifier and security level are all sent in clear,
so a sender in radio range without any key can copy them from an observed
frame. If it then sends one frame with frame_counter = 0xfffffffe and an
arbitrary payload, the stored counter becomes 0xffffffff.

After that, genuine frames from the device fail this test in
llsec_update_devkey_info():

	if ((!devkey && frame_counter < dev->dev.frame_counter) ||
	    (devkey && frame_counter < devkey->devkey.frame_counter)) {

and a frame with counter 0xffffffff is refused with -EOVERFLOW. Does the
peer then stay blocked until its device or key entry is reconfigured?

Could the counter be committed only after llsec_do_decrypt() succeeds, with
the freshness check repeated under dev->lock at that point?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224073538.1581722-1-shawnq1%40163.com
