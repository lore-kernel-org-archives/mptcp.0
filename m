Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943377;
	b=ITtaP4nNtWb1dton4fR/h4Rn6P2UsvyaNpTdjAVkuMpRAx5QpwSHfHXnluEI1F8iT7t5
	 zaE3kuUzPuytTNOKGlsRl9VwBLyLoq6W7b2FTpTHGVGTOdsxOnHGHU4ttIVzO/md3b9bC
	 zcJfZpvyMXvMHRuA7Ou37nnv1w6i5iQMtRuipzwBGDDaZztT7Nxmo3yWKpVyrd/3zApDx
	 Jc3lzc0F2ostqlmwECjM6QMl7Twp1uesPGrZPy78RZcPwcXEYOH00jeln4yZ3F0u9qHCk
	 EUSM6/0rZTi4gJJguxGzMjJrbQNXlmRmGsrnWQszBLpa4CZotXWrS8TPy7HrVksg8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943377;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K5xoBuE7L8FRLpC8kj/XjE/nf7+37nzXCt7b+N/huw4=;
	b=bmwlJ8Vwo25st2adYQsNky1PvUVWMkHz9tw9kuAdnoXBgTMpjjWADR8W23HJEGU45pLZ
	 nwVyIt6JP9wd7IjnAME1AMHoSfBB11U3fjAtXxBr1iRbkdtfq+nQDnajXtkNdB65nrw8h
	 xJaEW7LLBnwaQxjWeFcCbNZVOFXQ1bYhepHQFu7vIov7fldiZF2R8pbaR1F3Sp+y1k/NR
	 jSVJkE9kIWbFBBqQXCP8LI40+4KS1KbSlpWg8eGDhuCveOCwdqH7sCraMxszfvaCygBOZ
	 VFrwUgP7y9kNc9akVx2qdNncuQ/cAygCCzFaPMyCAz91RwnZChMWgI+DORpfG7pTh/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3Ua0aws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA20A606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3Ua0aws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ECDF1F00A10;
	Thu, 10 Dec 2026 22:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943377;
	bh=K5xoBuE7L8FRLpC8kj/XjE/nf7+37nzXCt7b+N/huw4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E3Ua0awszPpDmlR3DVrU4Otn0d+yBUHIEaYf7knbKiZ6IKqg6CkSVifHLMTrbtNPR
	 dmyD6nhnmtqU44GQ0+VAEOwQjS4CAh/k2buoXyJFnh1cdjmAbJ37cDBuuHu0AJKTdF
	 X/pcnuWAnW421YMxnTVw61VfITD9Vu9Kc3Yynrr3y5P8pb7/rhP2GtoeI7dGld8Ysj
	 8q9zn3h2HnuCyUGYSf69VbyicQ4PgVUrBys5UQolvRUzfZ+lHfi339/xkk9x9GoCW6
	 4fVt1wU7XwbwizZsBZoKf5LW9DJXqHF20ZnLG+W8cLksdqwn5sgYpvQn886pMGy46i
	 viPQxUy8a5/5w==
Subject: Re: [PATCH mptcp-next v14 05/11] mptcp: widen data frag fields to u32
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:16 +0000
Message-ID: <179694337688.3145.1380693373122110943@kernel.org>
In-Reply-To: <bfb8328e0f868551211102211523b76a6d87ad0e.1796808587.git.tanggeliang@kylinos.cn>
References: <bfb8328e0f868551211102211523b76a6d87ad0e.1796808587.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's reason for the change is wrong.
- [Low] The commit message says "The struct size stays 48 bytes".
- [Low] The author address and the Signed-off-by address differ.

--

mptcp: widen data frag fields to u32

This commit widens the data_len, offset and already_sent fields of struct
mptcp_data_frag from u16 to u32. It also widens the limit and sent fields
of struct mptcp_sendmsg_info and the related locals in
__mptcp_push_retrans(). The change is described as preparation for
MSG_ZEROCOPY support.

> The data_len, offset and already_sent fields of struct mptcp_data_frag
> are u16, so a data frag can not cover more than 64K bytes. On 64K-page
> kernels a single page already exceeds U16_MAX, and the page_frag offset
> can grow up to 512K, so these fields can truncate.

[Severity: Medium]
Is this the right configuration and mechanism?

mptcp_sendmsg() gets its buffer from sk_page_frag(sk), and
skb_page_frag_refill() refills it using:

include/net/sock.h:
    #define SKB_FRAG_PAGE_ORDER	get_order(32768)

On 64K-page kernels that is order 0, so pfrag->size is at most 64K, not
512K.

The dfrag header lives in the same page. mptcp_page_frag_refill() reserves
32 + sizeof(struct mptcp_data_frag), and mptcp_carve_data_frag() puts
dfrag->offset after the header. mptcp_sendmsg() then computes:

    offset = dfrag->offset + dfrag->data_len;
    psize = pfrag->size - offset;
    ...
    dfrag->data_len += psize;

So offset + data_len <= 65536. On 64K pages that means data_len, offset
and already_sent all fit in u16.

Truncation can happen when PAGE_SIZE is 128K or more, for example
PPC_256K_PAGES or Hexagon with 256K pages. There pfrag->size is 256K, and
"dfrag->data_len += psize" in mptcp_sendmsg() silently truncates while
msk->write_seq still advances by the full psize.

That looks like a long-standing bug which this patch fixes. Could the
commit message describe the affected configurations, rather than calling
the change only preparation for MSG_ZEROCOPY? Would a Fixes: tag also be
appropriate, so stable maintainers can pick it up?

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author is "Geliang Tang <geliang@kernel.org>"
while the only Signed-off-by is "Geliang Tang <tanggeliang@kylinos.cn>".
checkpatch reports this as FROM_SIGN_OFF_MISMATCH.

Could a Signed-off-by be added for the author address, or the author
field changed to match the sign-off?

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 7cdd0a7e8296b..3ba7ab1b1e47a 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -281,11 +281,11 @@ struct mptcp_pm_addr_entry {
>  struct mptcp_data_frag {
>  	struct list_head list;
>  	u64 data_seq;
> -	u16 data_len;
> -	u16 offset;
> +	u32 data_len;
> +	u32 offset;
>  	u8 overhead;
>  	u8 eor;			/* currently using 1 bit */
> -	u16 already_sent;
> +	u32 already_sent;
>  	struct page *page;
>  };

[Severity: Low]
The commit message says "The struct size stays 48 bytes". Is that
accurate for this layout?

Before the patch, on 64-bit:

    list          0
    data_seq      16
    data_len      24  (u16)
    offset        26  (u16)
    overhead      28
    eor           29
    already_sent  30  (u16)
    page          32
    total         40

After the patch:

    data_len      24  (u32)
    offset        28  (u32)
    overhead      32
    eor           33
    (padding)     34
    already_sent  36  (u32)
    page          40
    total         48

So the struct grows from 40 to 48 bytes. No ubuf member exists at this
commit. If the message assumed the MSG_ZEROCOPY patch, which adds struct
ubuf_info *ubuf, was applied first, the struct would grow from 48 to 56
bytes. The claim is wrong in either order.

sizeof(struct mptcp_data_frag) feeds dfrag->overhead and dfrag->offset in
mptcp_carve_data_frag(), so every carved dfrag now uses 8 more bytes of
page-frag space and wmem accounting. The BUILD_BUG_ON on overhead still
holds (7 + 48 <= U8_MAX).

Could the commit message be updated to state the actual size change?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
