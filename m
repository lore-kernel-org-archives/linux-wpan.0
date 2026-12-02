Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.47.171.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213027;
	b=rdMQY2Ntw/E1dfFn3MNXmsDMK2SQAwemHI+5YbgWx2yMlUdF13acC+K5AkUCcANL+CfH
	 ayHT8mzg0lXwUdJyJlwDPB2Lr3qScOGm44z/QZAjfrIBTcW5XSEqhgXacJUsJH3JpBccH
	 PNbEQg2obP/CRg2jkYE3FbEahDzJDkx81QXhMuvczm1y4nQTX2xlc+0/GqQ8jtqPRxCRB
	 EgOhxOgQra646U1gOgSH3emu5g6pqMRLkPKGKLmKG9WUCGu6tYETY0vzQZKaQNzbtLhC9
	 9EZBp28SJiqZRdBcSAA/x2yw11zPA0mGV+E+KLbEBWGMZuRsYz5gwaqYqXppOYCcPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213027;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3NaTcyVtuuekbZ+0fMNoIU7R/BQMUG2PYNyH9n1tSR4=;
	b=4FjrAC4MgLQht82kE5UICHYe/xzI51azzeHaA+0d5WXBdQiqN6P3hrHLPaImvGvaqbo8
	 x4Vpedjh6iA+ZEPTc35MfdEZd6nRwoblxGFDggp1rW9MMcjpzFHByeIRnEPlurHWfNgak
	 TdQBGSkH86b2hQrFy4wPkKzNroW8bl6dkLsJ5o1UVzjVPf7AZ5SRV6rzVgNbbU33YOFOn
	 +Kq68d0h0akXn72aBkP4eZV6OSbnDkq6dJtacU+GF2wrlHRP3dJywivrg7HuoFB+7fECL
	 sO03S2NwlIh/0ZemsGuH8CKV6E0OVyUopZC/7QhSJAIZ86f+7OP2M7WFvZSSEMUvm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=datenfreihafen.org;
	spf=pass smtp.mailfrom=datenfreihafen.org;
	arc=none smtp.remote-ip=78.47.171.185
Received: from proxima.lasnet.de (proxima.lasnet.de [78.47.171.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00C3606A31A;
	Wed,  2 Dec 2026 12:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=datenfreihafen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=datenfreihafen.org
Received: from work.datenfreihafen.local (unknown [46.253.254.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: stefan@sostec.de)
	by proxima.lasnet.de (Postfix) with ESMTPSA id 065D9C07E6;
	Wed,  2 Dec 2026 13:03:43 +0100 (CET)
From: Stefan Schmidt <stefan@datenfreihafen.org>
To: Harry Morris <h.morris@cascoda.com>,
	Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Hui Peng <benquike@gmail.com>
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v3 1/3] ieee802154: ca8210: prevent stack buffer overflow in ca8210_rx_done()
Date: Wed,  2 Dec 2026 13:03:38 +0100
Message-ID: <179621295441.3997721.5428937010575651760.b4-ty@datenfreihafen.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260930071914.421586-2-benquike@gmail.com>
References: <20260930071914.421586-1-benquike@gmail.com> <20260930071914.421586-2-benquike@gmail.com>
X-Mailing-List: linux-wpan@vger.kernel.org
List-Id: <linux-wpan.vger.kernel.org>
List-Post: <mailto:linux-wpan@vger.kernel.org>
List-Help: <mailto:linux-wpan+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wpan+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wpan+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wpan+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hello Hui Peng.

On Wed, 30 Sep 2026 07:19:12 +0000, Hui Peng wrote:
> In ca8210_spi_transfer(), each SPI transfer reads
> sizeof(struct mac_message) bytes into cas_ctl->tx_in_buf:
> 
>   cas_ctl->transfer.len = sizeof(struct mac_message);
> 
> However, ca8210_rx_done() only checks the received packet length
> len = buf[1] + 2 against CA8210_SPI_BUF_SIZE (256). When buf[0] & SPI_SYN
> is set and priv->sync_command_response is non-NULL, memcpy() copies up to
> 256 bytes into priv->sync_command_response, which points to a
> struct mac_message object on the synchronous caller's stack, overflowing
> the stack buffer:
> 
> [...]

Applied to wpan/wpan.git, thanks!

[1/3] ieee802154: ca8210: prevent stack buffer overflow in ca8210_rx_done()
      https://git.kernel.org/wpan/wpan/c/9ab687710922

regards,
Stefan Schmidt
