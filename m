Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156049;
	b=sJzVMp0H/IQZIK/BcxwA8/zk13No5/Ur1TgRJc3imRKAaX78cO7SSvrSgqw/A06Z8TEI
	 P+4gxfW2KwOKi8Ch4dZLHUK+zNrf1YJ2VhY+ifO3rPMjMRBZOVLwmiqcQXdm57xPPb51J
	 dcUT5wB8HYc5iFIkfyOEAYQ6ubeycL9n+HwUb/hNZaZlShXvER5WLUr1kTCfjqsK5hY4O
	 zbU0KoukV3jnICrsUV5Ol1CBaCdKJDEIPXttOzadXfcJq8RxHhIn2G38/uN/iskYt2qAs
	 Gg+Hg72qJZWHv78u7k698K/uSSRA8036EWnkA5BU5lQT6VsmbGPC+ihP1fgkEo+X/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156049;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=t3lLybRC2XfCRZOtUH7aLFfHrzth1D9mRKJ9H+n3d5A=;
	b=H1e9l0HfroPk/j08dHpyj8CXWDIyE+4KNvYFWcDQeLU7q0lRPBorMuT/116jCWoGHe+D
	 axutBPamroUX93QA7nLYXtq2f91p0sMAdid8Op878gCZC773QvKYBf/a5r6V+OWwBi5+e
	 YS12AUZVYtTpkZeQjo13VfZTzFbqoNPjyy7w5wFETlyk8ybxfblvudl06ghh85K+erU6S
	 2jx24nN9HrCnuLPBtuRq05Jr9pW/EbX1eDDRpAl5cbCq6oq1rhRz3TOUYqbc0PtwQhxS4
	 VOSMmqNtqBpdqluQE9/Wgs5Xa92vilsKX0G2sXGThBU3J+WJV3jHc7+Y2WFQ6/01OKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wksg4xRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BEB606A6A0
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wksg4xRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D651F0182F;
	Tue,  1 Dec 2026 20:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156048;
	bh=t3lLybRC2XfCRZOtUH7aLFfHrzth1D9mRKJ9H+n3d5A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wksg4xRnWW6CcINfq7E9cPMwmoeiNoGrve0W778kmnTDg/TGskv+fdu50xjipgDhj
	 6dU+FyNZ7efhoTLavxxBB3A57wFlux1GL98xsdRJ7JLw/Mak+FqjFWcfGeSaCq8b0D
	 Vf2+JwIKPguElQlgbHvM1S6CgTWLEm+EvzFrlFkedLLQY0j6HDyB9Zp/eMeU99bQCi
	 c6cSEnckD3p2rIMkdajDtjbvgjwtc1vMAWTgoPYA8BgBXWWQl7Dx58UvDdyOnybP7M
	 wTv8PTu6PcdsS8VT1FH1413lz5p9Zy+Jg7sUHxy+ObvxUVjBHzbVq62KRynQ7PIz9a
	 BpJz/utShSz/Q==
Subject: Re: [PATCH mptcp-next v12 3/7] mptcp: add MSG_ZEROCOPY support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:07 +0000
Message-ID: <179615604731.3143.3307850369811587156@kernel.org>
In-Reply-To: <ed8eb747ee5adf2f9a2c2078d2a7364d78ec549a.1796019473.git.tanggeliang@kylinos.cn>
References: <ed8eb747ee5adf2f9a2c2078d2a7364d78ec549a.1796019473.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_sendmsg_frag() (net/mptcp/protocol.c) mishandles
  zerocopy dfrags on a subflow whose route lacks NETIF_F_SG.
- [Medium] mptcp: broken zcopy coalescing via skb_can_coalesce() in
  mptcp_sendmsg_frag()
- [Low] At this commit, nothing can set SOCK_ZEROCOPY on an MPTCP socket.
- [Low] In mptcp_sendmsg(), the code inside the `if
  (unlikely(inet_test_bit(DEFER_CONNECT, sk) || msg->msg_flags &…
- [Low] Two behaviours are not mentioned in the commit message.
- [Low] mptcp_sendmsg_zerocopy_iter() calls `sk_wmem_schedule(sk,
  PAGE_SIZE + dfrag->overhead)` but never uses the reservation: no…

--

mptcp: add MSG_ZEROCOPY support

This patch adds MSG_ZEROCOPY support to MPTCP sockets. User pages are
pinned with iov_iter_get_pages2(), stored in a separately allocated
mptcp_data_frag that holds a ubuf_info reference, and attached to subflow
skbs marked with skb_zcopy_set() and SKBFL_PURE_ZEROCOPY. The feature
silently falls back to copying in some cases, such as MSG_FASTOPEN.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index ab86f8ee1f033..3009d54eb3d92 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1571,26 +1591,41 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>
>  	copy = min_t(size_t, copy, info->limit - info->sent);
>
> -	/* like TCP, allow some progress up to tcp_wmem[0] */
> -	avail = tcp_wmem_schedule(ssk, copy);
> -	if (avail <= 0) {
> -		tcp_remove_empty_skb(ssk);
> -		return -ENOMEM;
> +	if (!dfrag->ubuf) {
> +		/* like TCP, allow some progress up to tcp_wmem[0] */
> +		avail = tcp_wmem_schedule(ssk, copy);
> +		if (avail <= 0) {
> +			tcp_remove_empty_skb(ssk);
> +			return -ENOMEM;
> +		}
> +		copy = avail;
>  	}
> -	copy = avail;
>
>  	if (can_coalesce) {
>  		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
>  	} else {
>  		get_page(dfrag->page);
>  		skb_fill_page_desc(skb, i, dfrag->page, offset, copy);
> +
> +		if (dfrag->ubuf && !skb_zcopy(skb)) {
> +			skb_zcopy_set(skb, dfrag->ubuf, NULL);
> +			if (ssk->sk_route_caps & NETIF_F_SG) {
> +				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
> +				zc = true;
> +			}
> +		}
>  	}
>
> +	if (!zc)
> +		zc = skb_zcopy_pure(skb);
> +
>  	skb->len += copy;
>  	skb->data_len += copy;
> -	skb->truesize += copy;
> -	sk_wmem_queued_add(ssk, copy);
> -	sk_mem_charge(ssk, copy);
> +	truesize = (!can_coalesce && zc) ? PAGE_SIZE : copy;
> +	skb->truesize += truesize;
> +	sk_wmem_queued_add(ssk, truesize);
> +	if (!zc)
> +		sk_mem_charge(ssk, copy);

[Severity: Medium]
Can can_coalesce ever be true for a zerocopy dfrag here?

skb_can_coalesce() goes through skb_can_coalesce_netmem(), which
returns early for any zerocopy skb:

include/linux/skbuff.h:skb_can_coalesce_netmem() {
	if (skb_zcopy(skb))
		return false;
    ...
}

A freshly allocated skb has i == 0, so skb_can_coalesce() returns false
there as well. Once the first slice of a zerocopy dfrag is attached,
skb_zcopy_set() has made skb_zcopy(skb) non-NULL. Every later reuse of
that tail skb by a dfrag with the same ubuf then also gets
can_coalesce == false, even when the new slice is contiguous with the
last frag on the same page.

That makes the can_coalesce half of the new truesize expression dead
for zerocopy skbs. Each slice takes the else branch instead, which
means:

    - another get_page()
    - another skb_frag_t slot
    - a full PAGE_SIZE added to skb->truesize and ssk->sk_wmem_queued

Contiguous slices of one page can land on the same skb in several
cases:

    - a dfrag is split across calls by info->limit, the send window
      or the size goal
    - copy_limit makes two iov_iter_get_pages2() calls on one page
    - on 64K-page kernels, the U16_MAX clamp in
      mptcp_sendmsg_zerocopy_iter() splits a page into two dfrags

In those cases the subflow send budget is overcharged by about a page
per slice. The frags array also fills faster, so the
sysctl_max_skb_frags check forces new skbs and DSS mappings sooner.

TCP does not hit this because its zerocopy path does not rely on
skb_can_coalesce(). __zerocopy_sg_from_iter() compares the new page
and offset against the last frag itself and extends that frag.

Should mptcp_sendmsg_frag() do the same for zerocopy skbs with a
matching ubuf, by open-coding the last-frag page/offset comparison
instead of calling skb_can_coalesce()? Or is there another way you
would prefer to account truesize for zerocopy slices?

[Severity: Medium]
What happens here when the subflow route lacks NETIF_F_SG? This can occur
with IPsec without offload, or when sk_gso_disabled is set.

The tcp_wmem_schedule() call is skipped because dfrag->ubuf is set. But zc
stays false, since the NETIF_F_SG branch is not taken and the skb is not
pure. So sk_mem_charge(ssk, copy) charges memory that was never reserved,
and sk_forward_alloc can go negative until the next schedule or free.

TCP handles the same case in tcp_sendmsg_locked() by falling back to a copy
and clearing the zerocopy indicator:

net/ipv4/tcp.c:tcp_sendmsg_locked() {
    ...
			if (sk->sk_route_caps & NETIF_F_SG)
				zc = MSG_ZEROCOPY;
			else
				uarg_to_msgzc(uarg)->zerocopy = 0;
    ...
}

Here uarg->zerocopy is never cleared. The completion therefore does not
report SO_EE_CODE_ZEROCOPY_COPIED, even though the non-SG path will copy
the frags.

The skb is also zerocopy but not pure. Because of that, the new reuse check
earlier in mptcp_sendmsg_frag():

    if (skb_zcopy_pure(skb) != !!dfrag->ubuf ||

forces a new skb and DSS mapping for every later zerocopy dfrag on that
subflow.

Should mptcp_sendmsg_frag() check NETIF_F_SG the same way TCP does?

[ ... ]

> @@ -2113,27 +2149,125 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
>  	}
>  }
>
> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghdr *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{

[ ... ]

> +	if (pg_len > U16_MAX) {
> +		iov_iter_revert(&msg->msg_iter, pg_len - U16_MAX);
> +		pg_len = U16_MAX;
> +	}

[Severity: Low]
On 64K-page kernels, does this clamp split a full, aligned user page into
two dfrags?

The first call gets pg_len 65536 and clamps it to 65535. The next call gets
pg_off 65535 and pg_len 1. That passes both the pg_off > U16_MAX check and
the pg_off + pg_len > U16_MAX + 1 check.

Each dfrag then runs:

    sk_wmem_queued_add(sk, PAGE_SIZE + dfrag->overhead);

So 64K of user data uses about 128K of the msk send budget.
mptcp_send_limit() compares sk_wmem_queued with sk_sndbuf, so zerocopy gets
about half the in-flight data that copy mode gets on these systems.

On kernels with pages larger than 64K, this check in mptcp_sendmsg() turns
MSG_ZEROCOPY into a plain copy:

    if (zc && PAGE_SIZE > U16_MAX + 1) {
        uarg_to_msgzc(ubuf)->zerocopy = 0;
        zc = false;
    }

Neither behaviour is mentioned in the commit message. Could it describe
them?

[ ... ]

> +	if (!sk_wmem_schedule(sk, PAGE_SIZE + dfrag->overhead)) {
> +		kfree(dfrag);
> +		iov_iter_revert(&msg->msg_iter, pg_len);
> +		put_page(pages[0]);
> +		return -ENOMEM;
> +	}

[Severity: Low]
Is this reservation ever used? No sk_mem_charge() or sk_forward_alloc_add()
follows it.

The other side matches this. dfrag_uncharge() skips sk_mem_uncharge() for
ubuf dfrags, and __mptcp_clean_una() skips the partial-ack uncharge for
them.

Since sk_forward_alloc is never reduced, later calls mostly return true
without reserving anything. The check does not limit how many zerocopy
dfrags get queued. Its only effect is forward-alloc memory that sits
unused. Because sk_mem_uncharge() is skipped, sk_mem_reclaim() is also not
triggered on this path.

The only real bound left is the sk_wmem_queued vs. sk_sndbuf test in
mptcp_send_limit().

Unlike page-frag-carved dfrags in the copy path, the kmalloc'd dfrags are
charged to memcg via GFP_KERNEL_ACCOUNT but are not counted in protocol
memory_allocated.

[ ... ]

>  	lock_sock(sk);
>
>  	mptcp_rps_record_subflows(msk);
>
> +	if (!sock_flag(sk, SOCK_ZEROCOPY))
> +		msg->msg_flags &= ~MSG_ZEROCOPY;

[Severity: Low]
Can SOCK_ZEROCOPY be set on an MPTCP socket at this commit?
mptcp_setsockopt_sol_socket() still rejects SO_ZEROCOPY with -EOPNOTSUPP,
and its comment in net/mptcp/sockopt.c still says:

    * SO_ZEROCOPY is currently unsupported, TODO in sndmsg

As a result, this check always clears MSG_ZEROCOPY, and none of the new
zerocopy code can run yet.

The next patch in the series, "mptcp: handle SO_ZEROCOPY in setsockopt",
adds the setsockopt handling, removes the stale comment, and syncs
SOCK_ZEROCOPY to subflows in sync_socket_options(). So this only affects
bisection at this point in the series.

[ ... ]

>  	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
>  		     msg->msg_flags & MSG_FASTOPEN)) {
>  		int copied_syn = 0;
>
> -		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
> +		if (zc && (msg->msg_flags & MSG_FASTOPEN ||
> +			   inet_test_bit(DEFER_CONNECT, sk))) {
> +			uarg_to_msgzc(ubuf)->zerocopy = 0;
> +			zc = false;
> +		}
> +
> +		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn,
> +					     zc ? ubuf : NULL);

[Severity: Low]
Inside this block, the inner condition reduces to just zc. Doesn't that
mean zc is always cleared, so mptcp_sendmsg_fastopen() always receives
NULL?

If so, the new ubuf parameter of mptcp_sendmsg_fastopen(), and its
forwarding to tcp_sendmsg_fastopen(), never carry a value. They could be
dropped.

The commit message also seems incomplete here:

    The feature silently downgrades to regular copy when MSG_FASTOPEN is
    set or the application has not opted in via setsockopt(SO_ZEROCOPY).

The code also falls back to copying without notice in these cases:

    - DEFER_CONNECT is set (TCP_FASTOPEN_CONNECT)
    - PAGE_SIZE > 64K
    - page pinning returns -EFAULT on the first chunk

The new memory accounting rules for zerocopy dfrags are not described
either.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
