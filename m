Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764720;
	b=dC5F/Wz/5MdOvepbiOpWmFgtCP3uO/P0459h6A+NlRlr25i4qpVv035PqpmRCtTVuGc6
	 uJvfXZM9EOQZTXArCBmlJZ1D/CtEQHcNBc54DaChCa8W4S7n4byA6bazwOsLWs8wkdPGo
	 a1STwL4iv3TYhTHx3Pk1CWevcod1Y649DbMmw1Eqd4KgpWaZ1r5GpN3YoHtwS6+V9LPoX
	 0mmyNOrMHoPf31Yosmz5n9ANeZlntWT2JQN0cdQX9SUQwxdGXe5QKyt6V6I7oYGjY5olK
	 HmfLmI0OMKHT99IGCypyXD1SMQYxNqlrWi6m9TMBBWbH+OR5Ee5mxKCeKug0BYkhJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764720;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nTHsdWQxVCsNyWZf2taU8FMUzzCjPKVpsyZBozdPnc8=;
	b=jEd3gZZqfEa4/SBtwBrtF4w+rfwWAOpL25MShHYdbOsmv0MwGpbmmEV6An/kzPUBID+4
	 1b6213bp/kPKvZ5wbttFqk3129GJFVGRlXF0r12qXl7VVi9d2h7oVRBaFR0m7h/OWvHSA
	 vu620u4NG47HU6vQc6mbwMqrGHJfw3gq5QG5TXwh8nNFTGefaZbHmHTeO6G00p5OJL+kD
	 NcEHPKUxoLidcYkkVGGwmoFr36NP5RhkDgqEH2tGqH283st9vj9gH+VnqWGPsnjBvC6WT
	 wWliNyXIPWPxozzYvvkmBWpmVE5Ivw4A60fJcIoFNIJnlNC/gXkBG5JLpfkquMFTW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM0ekslS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7798B606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM0ekslS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C8F1F000C4;
	Fri,  1 Jan 2027 00:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764719;
	bh=nTHsdWQxVCsNyWZf2taU8FMUzzCjPKVpsyZBozdPnc8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PM0ekslSzGfXTfaDNFpT1t3Al0TuAhSmxQ1accEXZI3t9hKAgd+91SgRshOffh5Xp
	 03TKz6yANODNLeJZiXRmx+TJEjSuIslpE199m9j4Cj+hlkuBXO1Nrqy+AJhD1NNK0q
	 gqZb3QOd16DpgQkuwnHWZtO/i3oKZHYFQMfuUVqWi2rnaFRt8Eq7/CiqfkwdHP6aqb
	 0Ku3//zq7kTPburtJYFsTIiMN+38CkgXZtyDP/lj30rbUUt/EjaDsNs01AVieTSv7e
	 xKnRPNcBKyMtYi0KPDgDdjNjRiXUt5sDnAFG6I/yccuzAJmY+tDkuEmYBx3a9hTkDR
	 fdNGk1SD+1+qg==
Subject:
 Re: [PATCH mptcp-net v2 4/8] mptcp: fix SO_RCVLOWAT hangs with small skbs
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:51:59 +0000
Message-ID: <179876471931.3131.9523798645337162842@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-4-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-4-13c35b87e269@kernel.org>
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

Critical: 0 · High: 0 · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The backport note in the commit message is incomplete.
- [Medium] After a fallback to TCP, the new closed-window test in
  mptcp_epollin_ready() does not work, and a reader using SO_RCVLOWAT…
- [Medium] mptcp_data_queue_ofo() drops out-of-order data over the memory
  limits without waking the reader.
- [Medium] The closed-window condition in mptcp_epollin_ready() can miss
  a zero window that was really announced to the peer.
- [Medium] If the first received data fills the whole announced window,
  the reader can still sleep forever.
- [Low] The new comment in mptcp_epollin_ready(), 'Or no more data can
  come: buffer almost full, or closed window', does not fully match the…

--

mptcp: fix SO_RCVLOWAT hangs with small skbs

This commit wakes up a reader using SO_RCVLOWAT when the MPTCP receive buffer
is almost full, or when the announced window has been fully used, even if less
data than the low watermark is available. It also wakes up the reader when
data is dropped over the memory limits, in __mptcp_move_skb() and, after a
fallback to TCP, in mptcp_over_limit().

> Like TCP, also do that when dropping data over the
> memory limits: the receive buffer can already be full if SO_RCVBUF has
> been lowered while the reader was waiting.

[ ... ]

> The data
> is only dropped since commit e0e4d56b0505 ("mptcp: explicitly drop over
> memory limits"), in v7.3: only mptcp_epollin_ready() has to be modified
> before that.

[Severity: Medium]
Is this backport note complete for the case where SO_RCVBUF is lowered while
the reader is waiting?

Before e0e4d56b0505, data over the limit is not dropped, but it is not moved
to the msk either. In the parent of that commit, the skb goes to the backlog
and the return value stays false:

net/mptcp/protocol.c:__mptcp_move_skbs_from_subflow() {
    ...
	if (own_msk && sk_rmem_alloc_get(sk) < sk->sk_rcvbuf) {
		mptcp_subflow_lend_fwdmem(subflow, skb);
		ret |= __mptcp_move_skb(sk, skb);
	} else {
		__mptcp_add_backlog(sk, subflow, skb);
	}
    ...
}

mptcp_data_ready() then skips the modified helper:

	if (move_skbs_to_msk(msk, ssk) && mptcp_epollin_ready(sk))
		sk->sk_data_ready(sk);

At the commit in the Fixes tag, 5684ab1a0eff, mptcp_data_ready() returns even
earlier:

	/* over limit? can't append more skbs to msk, Also, no need to wake-up*/
	if (__mptcp_rmem(sk) > sk_rbuf) {
		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
		return;
	}

If SO_RCVBUF is lowered below the current sk_rmem_alloc while an epoll reader
waits with less than SO_RCVLOWAT bytes queued, would a backport changing only
mptcp_epollin_ready() still leave this reader asleep?

Could the note say that this over-limit path also needs a wake-up on these
kernels, or that this scenario is not fixed there?

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 9bf4dccdf16df..b131777aa5dcb 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -490,6 +490,7 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
>  insert:
>  		if (!mptcp_try_rmem_schedule(sk, skb)) {
>  			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
> +			sk->sk_data_ready(sk);
>  			mptcp_drop(sk, skb);
>  			return false;
>  		}

[Severity: Medium]
Should the out-of-order drop in mptcp_data_queue_ofo() also wake up the
reader?

The commit message says "Like TCP, also do that when dropping data over the
memory limits", but this drop uses the same check and the same counter, and
has no wake-up:

net/mptcp/protocol.c:mptcp_data_queue_ofo() {
    ...
	if (!mptcp_try_rmem_schedule(sk, skb)) {
		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
		mptcp_drop(sk, skb);
		return;
	}
    ...
}

The TCP counterpart, tcp_data_queue_ofo(), calls sk_data_ready() before
dropping the skb.

__mptcp_move_skb() also returns false for the out-of-order branch, so
mptcp_data_ready() and mptcp_move_skbs() do not evaluate mptcp_epollin_ready()
when only out-of-order data has been received.

If some in-order data is queued below SO_RCVLOWAT with a hole after it, and
out-of-order data from another subflow is dropped here because sk_rmem_alloc
is over sk_rcvbuf, does an existing waiter stay asleep until the hole is
filled?

This looks like a delayed wake-up rather than a permanent hang, because the
data filling the hole is either accepted, or dropped with the new wake-up.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 9b0abbc6ad4ce..da7aa174a526e 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -914,16 +914,16 @@ static inline u64 mptcp_data_avail(const struct mptcp_sock *msk)
>  
>  static inline bool mptcp_epollin_ready(const struct sock *sk)
>  {

[ ... ]

> -	/* mptcp doesn't have to deal with small skbs in the receive queue,
> -	 * as it can always coalesce them
> -	 */
> -	return (data_avail >= sk->sk_rcvlowat) ||
> -		tcp_under_memory_pressure(sk);
> +	/* Or no more data can come: buffer almost full, or closed window */

[Severity: Low]
This isn't a runtime issue, but could this comment in mptcp_epollin_ready()
also mention memory pressure?

tcp_rmem_pressure() first returns true under global or memcg memory pressure,
whatever the buffer usage is:

include/net/tcp.h:tcp_rmem_pressure() {
    ...
	if (tcp_under_memory_pressure(sk))
		return true;
    ...
}

With the explicit tcp_under_memory_pressure() call removed, nothing here says
that this is one of the wake-up reasons.

Is "no more data can come" also too strong for the 7/8 threshold?
mptcp_can_ingest() still accepts data until sk_rmem_alloc exceeds the full
sk_rcvbuf. Describing these as early wake-up conditions would match the code.

> +	return data_avail >= READ_ONCE(sk->sk_rcvlowat) ||
> +	       tcp_rmem_pressure(sk) ||
> +	       READ_ONCE(msk->ack_seq) == atomic64_read(&msk->rcv_wnd_sent);

[Severity: Medium]
Can a reader using SO_RCVLOWAT still sleep forever after a fallback to TCP,
because rcv_wnd_sent is no longer updated?

During the connection, rcv_wnd_sent is only advanced by mptcp_set_rwin(), when
a DSS ACK is written. In fallback, mptcp_established_options() returns early,
and mptcp_write_options() takes this branch:

	} else if (unlikely(!opts->suboptions)) {
		/* Fallback to TCP */
		mptcp_track_rwin(tp);
		return;
	}

mptcp_track_rwin() only updates msk->old_wspace. __mptcp_move_skb() continues
to advance ack_seq, so the equality says nothing about the current window.

If __tcp_select_window() returns 0 because free_space < mss, while
sk_rmem_alloc is at most 7/8 of sk_rcvbuf and data_avail is below sk_rcvlowat,
are all three conditions false for the last in-sequence data?

The peer would then only send zero-window probes without new data, and
mptcp_over_limit() would not reach its new wake-up, as the limits are not
exceeded.

This limitation is mentioned in the notes below the --- line, but the commit
message ("or when the announced window has been fully used") and the comment
above ("or closed window") have no such restriction.

Could the fallback case be handled here, for example by checking the window of
the single remaining subflow, or could the limitation be stated in the commit
message and in the comment?

[Severity: Medium]
What happens in mptcp_epollin_ready() if the first received data fills the
whole announced window, before the first DATA_ACK is sent?

subflow_set_remote_key() in net/mptcp/subflow.c initialises rcv_wnd_sent
without the window already announced during the handshake:

	atomic64_set(&msk->rcv_wnd_sent, subflow->iasn);

With a first block of N bytes, below sk_rcvlowat and without rmem pressure,
the sequence on the TCP slow path looks like this:

tcp_data_queue()
  mptcp_data_ready()
    __mptcp_move_skb()        ack_seq = iasn + N
    mptcp_epollin_ready()     rcv_wnd_sent is still iasn: false
tcp_ack_snd_check()
  mptcp_set_rwin()            rcv_wnd_sent = ack_seq + 0

The equality becomes true in mptcp_set_rwin(), but does anything evaluate it
again for a reader that is already sleeping?

An MPTCP-level window probe from a Linux peer resends one old byte.
__mptcp_move_skb() treats it as duplicate data and returns false, so the
readiness is not checked at that point either.

This needs a receive buffer small enough to be filled before the first
DATA_ACK. The notes below the --- line mention it for a SO_RCVBUF of 2 KB, but
the commit message presents the fully used window as handled. Could the
limitation be stated there, if it is not handled here?

[Severity: Medium]
Can this equality in mptcp_epollin_ready() also miss a zero window that was
really announced to the peer, due to the window scaling?

When TCP selects a zero window while the MPTCP right edge already announced is
slightly ahead of ack_seq, the remaining window is restored, then rounded
down:

net/mptcp/options.c:mptcp_set_rwin() {
    ...
		rcv_wnd_new = rcv_wnd_old;
		win = rcv_wnd_old - ack_seq;
		new_win = min_t(u64, win, U32_MAX);
    ...
		/* RFC1323 scaling applied */
		new_win >>= tp->rx_opt.rcv_wscale;
		th->window = htons(new_win);
    ...
}

With 64 bytes left and a rcv_wscale of 7, the TCP header carries a window of
0, while rcv_wnd_sent stays 64 bytes ahead of ack_seq.

If these last bytes are already queued in the peer's subflow at this moment,
they are blocked by the zero window, and ack_seq cannot reach rcv_wnd_sent.
Would the reader then stay asleep, unless tcp_rmem_pressure() is true?

This has not been reproduced, and the notes below the --- line describe it as
theoretical. Each step looks possible from reading the code, and nothing was
found that rules out the full sequence.

>  }
>  
>  int mptcp_set_rcvlowat(struct sock *sk, int val);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
