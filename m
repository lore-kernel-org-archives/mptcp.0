Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619931;
	b=14sCEdDiwZWBkqW5xjKdXTOs7COZhG/k7/X4XR6t3PVB358IbNhdjIFu5kJ5GFJykIBr
	 5HALryG+R6hpdBHLgDiHBXGMIwhlOcDViSSwePQ/pt9H7F17shiYMkdpYDGT4m0M0pkEy
	 oBFzGnj9CqvInaRZgl+ZdJEIip1lSYxCqEmfijfA0vvQBKZYYiPcCrnR2SgLv7Nlk9kHl
	 Fc/U8Km4tXKKP+hfZSJT16xu0fC9DvY0LyEy6OsAGZ42ga9iQviqMAkK6Ije46a+dqg/3
	 OxYoY11DSxxseyUA687Vr/0v33RxQE/YO9W3v6VvI7lIdnnuB/gjJe8583f+IBzxLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619931;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K1hTJwOWCAvJzeFTfXiXmTIzfrDcMO4gV8XaULyN8E0=;
	b=cDW+vmHX+3AWCAOkS6F6krJ8NUhS/fnh2O4DMlzWygu77ekD9EDmrCvl8CK6F1ziWTnz
	 3kdcUice9Fv+kyu3yiI2T1RQ5mtZlheFrbXzkYUSOZ8lGYAqYxzIPUpVuCyqDFtsgjY0S
	 W+W1CP5ldfCLhWQEkG+vLSiU796kxTg+ENW4xQoS9PI3xlq7ykCm9IKWcYYyCtr/JrGZe
	 zrbinOGE2oWcQncDT+BPRv9okE5WTUvjHwbfE6N4ABvdjnQTQJ3OFMz5iTwzV4OQEqdDZ
	 xUgirajzz1o/u9il5b25IOf5pWo1E73rk0bP4zWhOi4C31x3wZdaV3U4CRpQym9FULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbIeDhU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8323F606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 08:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbIeDhU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD6C1F000DD;
	Wed, 30 Dec 2026 08:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619931;
	bh=K1hTJwOWCAvJzeFTfXiXmTIzfrDcMO4gV8XaULyN8E0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UbIeDhU5hoD7GrXpsOuJyhuaPGWNFLBgSnPFWpvfbV++51aIKtTy0VkVQRYpBIHBG
	 xSBZmAmSz7BhEdig7R2PHPLqeRXJigPsmBPbatQ2wecphUzQIwN9RlhXY9qaLnLgei
	 ESsXMyBGgB+eJgwpD6IhNtjyIPSHNYKOSWbTJpg6QNUsp1MmLR0OLmGsD1vzpbo6ac
	 2ghrgiG+N5k54b7jzGhb3Ch3QkTmN8Y+28i5ynjD1q8Lec6B/aB5jbPZ8puF03XTmq
	 0g3/lJ2jSXNPHILm5inIyH8/2Kmx2CoaVNwcaWHWJnb8Mgyz8Jch4kBO+V1894ONXS
	 ODaYuFEWntL5A==
Subject: Re: [PATCH mptcp-net 1/4] mptcp: grow rcvbuf before dropping data
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 08:38:50 +0000
Message-ID: <179861993054.3131.7246475258754702064@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-1-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-1-1975cdfb2435@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The clamp is applied only in mptcp_try_rmem_schedule().
- [Medium] mptcp_clamp_window() raises only the msk-level sk_rcvbuf and
  leaves every subflow's sk_rcvbuf and window_clamp unchanged.
- [Low] mptcp_clamp_window() is meant only to raise sk_rcvbuf, but it can
  lower it.

--

mptcp: grow rcvbuf before dropping data

This commit adds mptcp_clamp_window(), modelled on tcp_clamp_window(), which
raises the msk sk_rcvbuf to sk_rmem_alloc, up to tcp_rmem[2], when the
receive buffer limit is exceeded. It is called from mptcp_try_rmem_schedule()
before pruning the out-of-order queue, so that data already acked by the
subflows is kept instead of dropped.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/651

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index abaacbfbf07ca..d449ff02a7dca 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -297,9 +298,25 @@ static bool mptcp_can_ingest(const struct sock *sk)
>  	       __mptcp_check_fallback(mptcp_sk(sk));
>  }
>  
> +/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked by TCP */
> +static void mptcp_clamp_window(struct sock *sk)
> +{
> +	int rmem2 = READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]);
> +
> +	if (sk->sk_rcvbuf < rmem2 &&
> +	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
> +	    !tcp_under_memory_pressure(sk) &&
> +	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
> +		WRITE_ONCE(sk->sk_rcvbuf, min(sk_rmem_alloc_get(sk), rmem2));

[Severity: Medium]
Can raising only the msk sk_rcvbuf here prevent later autotuning from growing
the subflows?

mptcp_clamp_window() leaves the sk_rcvbuf and window_clamp of each subflow
unchanged. In net/mptcp/protocol.c, mptcp_rcv_space_adjust() only grows the
subflows when the msk buffer itself grows:

	if (mptcp_rcvbuf_grow(sk, copied)) {
		/* Make subflows follow along. ... */
		mptcp_for_each_subflow(msk, subflow) {
			...
				tcp_rcvbuf_grow(ssk, copied);

and mptcp_rcvbuf_grow() returns true only in this case:

	rcvbuf = min_t(u32, mptcp_space_from_win(sk, rcvwin), cap);
	if (rcvbuf > sk->sk_rcvbuf) {

If the reader pauses while small skbs arrive, the clamp can inflate the msk
sk_rcvbuf. When a bulk transfer follows, any autotuning target at or below
that value returns false and the subflow loop is skipped.

The subflow rcv_ssthresh then stays bounded by the old window_clamp in
tcp_grow_window(), and __tcp_select_window() still caps the advertised window
at rcv_ssthresh, whatever mptcp_space() reports.

If the clamp reaches tcp_rmem[2], the condition can't be true again on that
connection unless the sysctl is raised, because the target has the same cap.

mptcp_set_rcvlowat() in net/mptcp/sockopt.c has a similar early return before
its subflow updates:

	if (space <= sk->sk_rcvbuf)
		return 0;

Should the subflows be updated separately from the msk comparison? The
limitation is mentioned in the notes below the "---" line, but those are lost
when the patch is applied.

[Severity: Low]
Could this store also lower sk_rcvbuf?

The over-limit check in mptcp_can_ingest() and the value stored by
mptcp_clamp_window() come from two separate reads of sk_rmem_alloc, and the
new value is not compared with the current sk_rcvbuf.

With TX timestamping enabled, __mptcp_subflow_splice_errqueue() charges error
queue skbs to the msk. mptcp_recvmsg() handles MSG_ERRQUEUE before
lock_sock(), so those skbs can be freed concurrently:

CPU0                                 CPU1
mptcp_try_rmem_schedule()
  mptcp_can_ingest()
    sk_rmem_alloc > sk_rcvbuf
                                     mptcp_recvmsg(MSG_ERRQUEUE)
                                       inet_recv_error()
                                         sock_rmem_free()
                                           atomic_sub(skb->truesize,
                                                      &sk->sk_rmem_alloc)
  mptcp_clamp_window()
    sk_rcvbuf = lower sk_rmem_alloc

The second mptcp_can_ingest() call then succeeds with the smaller buffer.

Would it be better to read sk_rmem_alloc once, and store it only when it is
larger than the current sk_rcvbuf?

> +}
> +
>  static bool mptcp_try_rmem_schedule(struct sock *sk, const struct sk_buff *skb)
>  {
>  	if (!mptcp_can_ingest(sk)) {
> +		mptcp_clamp_window(sk);

[Severity: High]
Is the backlog path still able to drop acked data in the scenario described
in the commit message?

The commit message says:

    these drops are then only possible when memory is short, with SO_RCVBUF
    set, or at tcp_rmem[2].

The clamp is only applied here, in mptcp_try_rmem_schedule(). When the msk is
owned by the user, the skbs take another path first:

mptcp_data_ready()
  __mptcp_move_skbs_from_subflow(msk, ssk, false)
    __mptcp_add_backlog()

For non-fallback sockets, __mptcp_add_backlog() in net/mptcp/protocol.c drops
against the current sk_rcvbuf, without trying to raise it:

	limit = READ_ONCE(sk->sk_rcvbuf);
	limit += (limit >> 1) + 64 * 1024;
	limit = min_t(u64, limit, UINT_MAX);
	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk)) {
		__MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_BACKLOGDROP);
		kfree_skb_reason(skb, SKB_DROP_REASON_SOCKET_BACKLOG);
		return;
	}

At that point the subflow has already advanced rcv_nxt in tcp_queue_rcv(), and
__mptcp_move_skbs_from_subflow() advances tp->copied_seq whether or not the
skb was kept. Only an MPTCP-level retransmission can then recover the data.

With a 128 KB sk_rcvbuf, the limit is 256 KB of truesize. At the ratio given
in the commit message (13 KB of data filling 128 KB), about 26 KB of similar
data arriving while the msk lock is held would reach it. That doesn't need
SO_RCVBUF or memory pressure, and can be well below tcp_rmem[2].

Should __mptcp_add_backlog() also try to grow sk_rcvbuf before dropping, or
should the commit message be narrowed? The backlog exception is currently
only mentioned in the notes below the "---" line.

> +		if (mptcp_can_ingest(sk))
> +			return true;
> +
>  		mptcp_prune_ofo_queue(sk, skb);
>  		return mptcp_can_ingest(sk);
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435%40kernel.org
