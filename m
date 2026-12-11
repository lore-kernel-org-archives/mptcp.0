Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022607;
	b=QGVk4yUHEkmb8xnTsvZG6JdbNXAVzgwHawANv18S/PYmJi9uDzJCcx06j+8kdJtBu9pl
	 /qP4YeLC7MJOIM2VNpBtOyk0niEEFa9wkEzRXe2vlV87BGo13mlbN8Z2BwKtOkCXosFoY
	 TE813MGh1rsekaItyg3jhH9HXjogy9JNXm9GGK1WJIPo0OoFjPLgySJz11QROWHW6FKMG
	 zSH7ToBYJuL9naN04vd75pE0NvYhZ+yOxCZVZw77RDTk0hLxh1Dqwmh2CmBYy5F/Vu9cS
	 CF5uLQWzR6fs3YGErSX3Ceh9pm4FXX4LNlabTmdE7sZaRRG65BEeaw5pzorpO6bMvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022607;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z0dcHmtc3KOLZn3nKQITIqSJMxtlWBBdjE32I2YDTdU=;
	b=rGSpaE3samLKnyPpJj58i4VZiztCezBy0Des0bur34Q/oRbMmhOrI6sbayP53nRXSlIp
	 7ritYuHvkMCe65lmiI9R7cKjj9CmPNroQ+EZDw0q3hK4PgcGbLwZayQdynmZZrMRq5zZL
	 hECYqcWMEAxfDAIY6y7XCpUubqqQzoqhObNIbVTkrUu11JHQ5h0GOY6SqqlMGGcNoKjSY
	 C8FPkz4UaDvbc8oV6ah/VRt6hZcm3dTN2dsA+qPCLkKtv+kiyVyN/EigViC7L/QA1rYxw
	 PejCBOfUIrG6PsdhgZzCwMwaFVF0Qx0EtGXQryXm+S6YiTR1UNjUc7IY+j+3tgmzMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVutEaOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC6606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVutEaOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898011F01567;
	Fri, 11 Dec 2026 20:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022607;
	bh=z0dcHmtc3KOLZn3nKQITIqSJMxtlWBBdjE32I2YDTdU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MVutEaOAY34zivPM61pY/L2t2tw08DVkgn7vtFFKL3xWsjWmwAR4EPWoOXHjVTb5O
	 HhNPg3aGWVAz1k+OyIMoC9mP2i64NHLMsijzBIfHEplqjT+eezwf4X5kK8EeEOMpIy
	 wkqfnN3wfnShKMQGiAGga/61shDwH85fqHLT2HWI/NA4FRQwhr8i9bxTZGBmylxF8J
	 wLowc1Sk/vy8iViRyf624aCjMF0j/7laC1VWo8/vmdPruUf46m7HQkZP8x6NocFfnV
	 +9kPCdYu7+PiPMeFtNUegvBTh5Byf8dm4VVytOzx0eeUmfuI9Qghw4D2IYO439Sgp9
	 m5JCx2Mez6dkg==
Subject: Re: [PATCH mptcp-next v16 03/12] mptcp: widen data frag fields to u32
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:47 +0000
Message-ID: <179702260711.3145.6962043276378630759@kernel.org>
In-Reply-To: <6a31f19980c9a8bf3c7a8a688f393c6985d919a4.1796884991.git.tanggeliang@kylinos.cn>
References: <6a31f19980c9a8bf3c7a8a688f393c6985d919a4.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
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

- [Medium] The commit message is wrong when it says 'The copy path never
  hits this limit: the page_frag is at most 32K on 4K-page kernels and a…

--

mptcp: widen data frag fields to u32

This commit widens the data_len, offset and already_sent fields of struct
mptcp_data_frag from u16 to u32 to prepare for MSG_ZEROCOPY support. It
also widens the limit and sent fields of struct mptcp_sendmsg_info and the
related locals in __mptcp_push_retrans() and __mptcp_retrans().

> The data_len, offset and already_sent fields of struct mptcp_data_frag
> are u16, so a data frag can not cover more than 64K bytes. The copy
> path never hits this limit: the page_frag is at most 32K on 4K-page
> kernels and a single page on 64K-page kernels, and the inline dfrag
> header keeps the payload below the page size.

[Severity: Medium]
Is this accurate for 256K-page kernels (CONFIG_PAGE_SIZE_256KB, which
hexagon and powerpc 44x with PPC_256K_PAGES can select)?

SKB_FRAG_PAGE_ORDER is get_order(32768), so it is 0 whenever PAGE_SIZE is
32K or larger. On those kernels skb_page_frag_refill() goes straight to the
order-0 path:

net/core/sock.c:skb_page_frag_refill() {
    ...
	pfrag->page = alloc_page(gfp);
	if (likely(pfrag->page)) {
		pfrag->size = PAGE_SIZE;
    ...
}

That gives pfrag->size = 262144. struct page_frag uses __u32 offset and
size when PAGE_SIZE >= 65536, so these values are not truncated there.

In mptcp_sendmsg(), psize is capped only by msg_data_left() and copy_limit.
By default copy_limit is UINT_MAX, because mptcp_send_limit() returns
UINT_MAX when notsent_lowat is unset:

net/mptcp/protocol.c:mptcp_sendmsg() {
    ...
		offset = dfrag->offset + dfrag->data_len;
		psize = pfrag->size - offset;
		psize = min_t(size_t, psize, msg_data_left(msg));
		psize = min_t(size_t, psize, copy_limit);
    ...
		dfrag->data_len += psize;
    ...
}

With the old u16 fields, a single large send would wrap dfrag->data_len,
while write_seq still advances by the full psize. Wouldn't that leave a
hole in DSN space that the push and retransmit paths never send?

After the wrap, mptcp_carve_data_frag() can run with pfrag->offset above
64K. It puts the header at the real page offset but stores a truncated
value:

	dfrag->offset = offset + sizeof(struct mptcp_data_frag);

The next do_copy_data_nocache() into
page_address(dfrag->page) + dfrag->offset + dfrag->data_len would then
write at a low offset inside the same page. Can that overwrite earlier
queued stream data, or with a large enough write the new dfrag header
itself (list, data_seq, page)?

If so, this patch fixes an existing, unprivileged memory corruption on
256K-page kernels. That bug appears to go back to commit f0e6a4cf11f1
("mptcp: add accounting for pending data"), where the u16 fields were
added.

Could the commit message describe this case, and add a tag like:

  Fixes: f0e6a4cf11f1 ("mptcp: add accounting for pending data")

so that stable backporters don't treat this as MSG_ZEROCOPY preparation
only?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
