Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619932;
	b=JFhr8Br432265QeQGph4/LI3miEJtGVp8ZMfeNOhb/uapaHfizLhdBo+hmQEchqOzYMQ
	 kJLb2OIghoz0Qz81vB79JlJSViQgTKGEpHGx8ol+pWvgLcUYSrJxNV7uXB0IOLmsCBK3D
	 lwzETARXLQ9yVNO8dU0OjkVZfY4LwTSirMH09WAkvvJjzrq9WZLuxoE6WlhR7jtKiKF1d
	 VXtUDzQm5FosbO2P2rlXlmhtYx7eZFU7Oc0MI05OY94lF028SMTNC/0PFKk6+0zKIN6Ef
	 YIHifdnqnFiDbdVpzDBVpJ+7B6/blxZCnhYKHKwq4+Kit5WIL/ita45DHPlS1Bn8uJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619932;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HC8nd3uEl5xvtqs1qKRDxsuT8HPtrIClbgvpgTewaZ4=;
	b=tB+fjV1UaSts+NSkdA+mb4YUZYqvoYRWKU9vj0guqwTk4/gVs82lF2Cu4/FvM9c/4M3d
	 tdqE4ee8qnB6gaSaGKB6lbh/0NufxVFjI9V3fV1z/suNG9rLsFJgBA6f1qE2V7tX/Cjik
	 IFFdYgil96CKdAfIFp12g9GEO2nrjxp2LmSZDChzJg+vcP+YOGVBZ7/S7j2Hr41kXeARd
	 m7t+4OjRa2Ra1Lj7dwmNSOnfyAadeER8g+1IonwIGObVRJzZfDx2MmGfrq3d7PYOuIO8b
	 9VOSyHrzXzR8RXfr4wgvRRchoahUr7zcwX7D1rhu1vmTkS5UVUTe+oH61afjyW81J9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7Kez7Bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CB9606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 08:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7Kez7Bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE411F000D9;
	Wed, 30 Dec 2026 08:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619932;
	bh=HC8nd3uEl5xvtqs1qKRDxsuT8HPtrIClbgvpgTewaZ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W7Kez7BkJMi2Rfqg9UJ+cjIKSye61pI/jzqXI25jq3ME7ZeT/3OsxxJHud5a3uYps
	 4iQ/ZGZi+wiYb3K9KLFOGPYLHUnmZjfpnSg8z5yckiXYu1q2eybe5R1Y/ObncqGi68
	 M1hN97jjbiLphrj0Qcmg1uMREJtbC/Qw1PBF6/repHdnwdG1UFBBUtVGMtKVPwodM+
	 nVvBWZbNzMs121sjX1OWevrBXuZGzsPpLHIxdJUs+xLN52G7F55Qs/L5iQ+lL3lEjE
	 vHmM6oXsJ+B+Ej1Jb1zo1LiKfXv3OoGQdRqauNivpmnWFeDJDmimS6ZKxIYOcvlybh
	 tA0re0bc8fpNg==
Subject:
 Re: [PATCH mptcp-net 3/4] mptcp: fix SO_RCVLOWAT hangs with small skbs
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 08:38:51 +0000
Message-ID: <179861993139.3131.12969329806046271868@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-3-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-3-1975cdfb2435@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_epollin_ready() (net/mptcp/protocol.h:922) only sees a
  closed window when ack_seq is exactly equal to rcv_wnd_sent.
- [Medium] The closed-window test in mptcp_epollin_ready()
  (net/mptcp/protocol.h:922) is an exact equality, but ack_seq can jump…
- [Medium] The closed-window test in mptcp_epollin_ready()
  (net/mptcp/protocol.h:922) can become true on the ACK transmit path,…
- [Medium] The new buffer-full condition is not evaluated when an in-
  sequence skb is dropped because the buffer is over its limit.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the window
  leg of mptcp_epollin_ready() (net/mptcp/protocol.h:922) does nothing…
- [Low] This problem wasn't introduced by this patch, but
  mptcp_epollin_ready() (net/mptcp/protocol.h:921) reads sk->sk_rcvlowat…

--

mptcp: fix SO_RCVLOWAT hangs with small skbs

This commit changes mptcp_epollin_ready() so that a reader using SO_RCVLOWAT
is also woken up when the receive buffer is almost full, or when the announced
MPTCP-level window has been fully used. It replaces the previous memory
pressure check with tcp_rmem_pressure(), and adds a comparison between ack_seq
and rcv_wnd_sent.

The scenarios below come from reading the code, they have not been reproduced.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 0c41ebb0e402a..beab71c957a4b 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -911,16 +911,15 @@ static inline u64 mptcp_data_avail(const struct mptcp_sock *msk)
>  
>  static inline bool mptcp_epollin_ready(const struct sock *sk)
>  {
> -	u64 data_avail = mptcp_data_avail(mptcp_sk(sk));
> +	const struct mptcp_sock *msk = mptcp_sk(sk);
> +	u64 data_avail = mptcp_data_avail(msk);
>  
>  	if (!data_avail)
>  		return false;
>  
> -	/* mptcp doesn't have to deal with small skbs in the receive queue,
> -	 * as it can always coalesce them
> -	 */
> -	return (data_avail >= sk->sk_rcvlowat) ||
> -		tcp_under_memory_pressure(sk);
> +	/* Or no more data can come: buffer almost full, or closed window */
> +	return data_avail >= sk->sk_rcvlowat || tcp_rmem_pressure(sk) ||

[Severity: Medium]
Is the new buffer-full condition evaluated when an in-sequence skb is dropped
because the buffer is already over its limit?

In net/mptcp/protocol.c, __mptcp_move_skb() returns false in that case:

	if (!mptcp_try_rmem_schedule(sk, skb)) {
		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
		mptcp_drop(sk, skb);
		return false;
	}

and mptcp_data_ready() then skips the readiness check:

	if (move_skbs_to_msk(msk, ssk) && mptcp_epollin_ready(sk))
		sk->sk_data_ready(sk);

This looks reachable when SO_RCVBUF is lowered below the memory already used,
while less than SO_RCVLOWAT bytes are pending. The setsockopt path in
net/mptcp/sockopt.c, mptcp_sol_socket_sync_intval(), updates the buffer size
but does not check readiness again.

All following in-sequence data and MPTCP-level retransmissions would then be
dropped. Can a reader already blocked in epoll_wait() stay there forever?

After a fallback, mptcp_over_limit() in net/mptcp/options.c also drops data
without waking the reader. Plain TCP calls sk_data_ready() in tcp_data_queue()
when tcp_try_rmem_schedule() fails. Should MPTCP do something similar?

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should
sk->sk_rcvlowat be read with READ_ONCE() in mptcp_epollin_ready()?

The helper is reached without the socket lock:

mptcp_poll()
  mptcp_check_readable()
    mptcp_epollin_ready()

while mptcp_set_rcvlowat() in net/mptcp/sockopt.c can modify the field at the
same time:

	WRITE_ONCE(sk->sk_rcvlowat, val ? : 1);

KCSAN could report this data race. A stale value would only affect one
readiness check. The previous version had the same plain read, but this line
is being modified here anyway.

> +	       READ_ONCE(msk->ack_seq) == atomic64_read(&msk->rcv_wnd_sent);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but the window
condition in mptcp_epollin_ready() does not seem to help after a fallback to
TCP.

In net/mptcp/options.c, mptcp_write_options() then only does this:

	} else if (unlikely(!opts->suboptions)) {
		/* Fallback to TCP */
		mptcp_track_rwin(tp);
		return;
	}

mptcp_set_rwin() is not called, so msk->rcv_wnd_sent stays frozen while
__mptcp_move_skb() keeps advancing msk->ack_seq.

If __tcp_select_window() returns 0 because free_space < mss, while
sk_rmem_alloc is still at or below 7/8 of sk_rcvbuf, an epoll reader using
SO_RCVLOWAT can still hang. This needs an SO_RCVBUF that is tiny compared to
the MSS.

The notes below the --- line already describe this limitation and leave it for
later. The small skbs case is covered after a fallback too, thanks to
tcp_rmem_pressure().

Could the in-code comment, which only says "or closed window", mention the
fallback exception?

[Severity: Medium]
Can a zero window be announced while ack_seq is still slightly below
rcv_wnd_sent, making this equality in mptcp_epollin_ready() false?

In net/mptcp/options.c, the raise_win path of mptcp_set_rwin() keeps the old
right edge, then applies the window scaling:

	win = rcv_wnd_old - ack_seq;
	new_win = min_t(u64, win, U32_MAX);
	...
	new_win >>= tp->rx_opt.rcv_wscale;
	th->window = htons(new_win);

With rcv_wscale = 7 and 64 bytes left, th->window is 0, but ack_seq is still
64 bytes before rcv_wnd_sent. This could happen when SO_RCVBUF is set to a
small value after the handshake, so with a non-zero rcv_wscale.

A Linux sender can normally fill these remaining bytes, because
mptcp_check_allowed_size() raises snd_wnd up to the MPTCP-level edge. That is
only done for data not yet handed to the subflow.

If the last bytes are already queued on the only subflow but not sent yet, the
zero window blocks them. mptcp_subflow_get_retrans() also skips this subflow:

	/* still data outstanding at TCP level? skip this */
	if (!tcp_rtx_and_write_queues_empty(ssk)) {

With data_avail below sk_rcvlowat and sk_rmem_alloc at or below 7/8 of
sk_rcvbuf, would the SO_RCVLOWAT reader be left waiting in epoll_wait()?

The notes explain why rcv_mss is not used as a threshold here. Could the
condition at least treat a remaining window smaller than one window scale unit
as closed?

[Severity: Medium]
What happens in mptcp_epollin_ready() if ack_seq jumps over rcv_wnd_sent
instead of landing exactly on it?

In net/mptcp/protocol.c, __mptcp_move_skb() accepts in-sequence data without
comparing it with rcv_wnd_sent:

	WRITE_ONCE(msk->ack_seq, msk->ack_seq + copy_len);

and in net/ipv4/tcp_input.c, tcp_sequence() accepts a segment ending beyond
the window when the subflow receive queue is empty:

	/* Only accept this packet if receive queue is empty. */
	if (skb_queue_len(&sk->sk_receive_queue))
		return SKB_DROP_REASON_TCP_INVALID_END_SEQUENCE;

For example, with 1280 bytes left in the window and a peer sending 2000 bytes,
ack_seq ends up 720 bytes after rcv_wnd_sent. Commit ff6ab320ca89 ("mptcp: do
not use a raised snd_wnd for the send window") describes Linux senders without
that fix doing exactly this.

If data_avail is below sk_rcvlowat and sk_rmem_alloc is at or below 7/8 of
sk_rcvbuf, mptcp_data_ready() does not wake up the reader. The ACK sent
afterwards can announce a zero window, and mptcp_set_rwin() then sets
rcv_wnd_sent to ack_seq, but nothing checks the condition again.

Would an ordered comparison be safer here? It would need to exclude fallback
sockets, where rcv_wnd_sent is frozen.

[Severity: Medium]
Can this equality in mptcp_epollin_ready() become true only when the ACK is
sent, at a point where nobody wakes up the reader?

In net/mptcp/subflow.c, subflow_set_remote_key() sets both values to iasn:

	WRITE_ONCE(msk->ack_seq, subflow->iasn);
	...
	atomic64_set(&msk->rcv_wnd_sent, subflow->iasn);

rcv_wnd_sent is then only updated when the first DATA_ACK is written. With N
bytes in the first data segment, and a reader already blocked in epoll_wait():

tcp_rcv_established()
  tcp_data_queue()
    mptcp_data_ready()
      mptcp_epollin_ready()
        ack_seq = iasn + N, rcv_wnd_sent = iasn: no wake-up
  tcp_ack_snd_check()
    mptcp_set_rwin()
      zero TCP window: rcv_wnd_sent = iasn + N, no wake-up

mptcp_established_options_dss() resets tp->rcv_wnd so that the window can
shrink, and rcv_wnd_sent never included the window offered during the
handshake. A zero window can then be announced in this first DATA_ACK.

Further segments are dropped by tcp_data_queue() because the receive window is
0, so readiness is not checked again.

This needs a very small SO_RCVBUF, where the first data uses more than half of
the buffer, but not more than 7/8 of it. The notes mention a possible early
wake-up before the first DATA_ACK, but not this missed one.

Should readiness be checked again when mptcp_set_rwin() closes the window?

>  }
>  
>  int mptcp_set_rcvlowat(struct sock *sk, int val);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435%40kernel.org
