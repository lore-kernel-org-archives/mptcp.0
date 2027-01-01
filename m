Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764719;
	b=v03rp/h3xImnFCxBm0knPKGZ4B1bRCn3oNK74Kgdq/xu72NUL3ltKIoH/a3Nis70TpMC
	 UZ4X1dTt0NAdwY+4+ZXCzJ2ZZU8OGdLwlo28224PhvQLvtEtx8zmaY3XpBdg0G7nOTrDX
	 199SgXpKct3xHN2nJEQD7SeEMwxvHp6BxlF4JN6m+gLZvOf2cZ44MPLCSENi8gWZPf8LB
	 /LHcJ/9sR2d0i5SWZJq3QZGN3ehxcqrRJvoDoS/NtMTCaLtUqqyZuVzTpJscE3WttA/Dp
	 5nW6f2cW7Fslc6N0Aecz/6JTvUaVVKfWQhgPCYcqa5HcZJCP7SjEfdADRM0oJlaZssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764719;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PS6by/zuanfD9PJ5NbgGcbTYwne9W1ElRYqJmSe+SX8=;
	b=wQgKq5YtUirl8iJAjs2CrWdximC9cuO+vRYwo3iwx3/3EnbndGDpUDISH25bGWs8EzOq
	 wAwfmd8uRPwWC1G3TcBcOYjmbkqOD5xDSnr8XULmTML8+7PDyGHBPan7GthSDkWgFYo35
	 Vhl0tM8uvNt9nJmtPsDxews8boPnJU1kCeGeXKvRdc+esrVPDwSKsA4KRBBv7WinnuWYX
	 vjas7st2D8iXZkXHrl2K22QsgtCRmlxjXkIC745tpX1vKkZCKAUar1LMcpwi7CjcrgHZ7
	 kpNgLaSCuDVvkIDea+QxUcfJyof29tds9b1hKiFliCBMOIdcc3qGz6spAHmiQBVJZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0zUGaFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F196B606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0zUGaFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A0E1F000C4;
	Fri,  1 Jan 2027 00:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764718;
	bh=PS6by/zuanfD9PJ5NbgGcbTYwne9W1ElRYqJmSe+SX8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K0zUGaFXFHlqbTL7MueYawP1xVT8c1/LA56oLug9I4qxXuJ+m8UxpAE9wm8SoQBGD
	 h7UY/jKhKRnw1SZcE6peVa97dWtDi96Ze3CeUMru4rXAwOHcnxGu/DqLQWeDLUFbYV
	 8MkIZMGgIg6OE752v6XjBTq7DwYZLgd9v11tmbwKQNbYX6/HMkKAZMn2dq7ydjLtAz
	 AFL5sADFwF+tyfcMOyplj4sraXo29qYlcqSGaIX4jSviE0SS1wCRM2eP6W3jhh6vkw
	 yOiFjReQH6dAg7xLsDhZxzE6a6it5TZBjO35Z9Kj7U02aINiDR0ZeCp05/A215asPa
	 wEveg8WJxGNZw==
Subject: Re: [PATCH mptcp-net v2 1/8] mptcp: grow rcvbuf before dropping data
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:51:57 +0000
Message-ID: <179876471788.3131.17652743998903862904@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-1-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-1-13c35b87e269@kernel.org>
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

Critical: 0 · High: 0 · Medium: 2 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_rcvbuf_grow() (net/mptcp/protocol.c) now returns true
  whenever autotuning is enabled and SO_RCVBUF is not locked, even if…
- [Medium] mptcp: mptcp_clamp_window() defeats fast-path check in
  mptcp_cleanup_rbuf()
- [Low] mptcp_clamp_window() (net/mptcp/protocol.c) raises only the msk's
  sk_rcvbuf and leaves the subflows unchanged.

Pre-existing issues:
- [Medium] The new receive buffer growth never applies to sockets that
  fell back to TCP.
- [Medium] With this patch alone, data already acked by a subflow can
  still be dropped in __mptcp_add_backlog() (net/mptcp/protocol.c) when…

--

mptcp: grow rcvbuf before dropping data

This commit raises the msk sk_rcvbuf up to tcp_rmem[2] before pruning the
out-of-order queue or dropping data already acked by the subflows, similar to
tcp_clamp_window() in TCP. It also makes mptcp_rcvbuf_grow() return true when
the msk buffer is already big enough, so that the subflow buffers follow the
autotuning.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/651

> tcp_rmem[2]. The backlog, used when the socket is owned by the user, has
> its own limit: see the next commit.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but with this
patch alone, can data already acked by a subflow still be dropped in
__mptcp_add_backlog() in net/mptcp/protocol.c?

When the msk is owned by the user, the skb takes this path:

mptcp_data_ready()
  __mptcp_move_skbs_from_subflow(msk, ssk, false)
    __mptcp_add_backlog()

This does not go through mptcp_try_rmem_schedule() or mptcp_clamp_window(),
and the skb is freed once backlog_len exceeds sk_rcvbuf * 1.5 + 64 KB:

	limit = READ_ONCE(sk->sk_rcvbuf);
	limit += (limit >> 1) + 64 * 1024;
	limit = min_t(u64, limit, UINT_MAX);
	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk)) {

This appears to be addressed later in the series by "mptcp: don't drop small
skbs in the backlog".

Could the commit message give that subject instead of "the next commit"?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index af757fec53a27..bc24c6354e2b3 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -240,11 +242,9 @@ static bool mptcp_rcvbuf_grow(struct sock *sk, u32 newval)
>  	cap = READ_ONCE(net->ipv4.sysctl_tcp_rmem[2]);
>  
>  	rcvbuf = min_t(u32, mptcp_space_from_win(sk, rcvwin), cap);
> -	if (rcvbuf > sk->sk_rcvbuf) {
> +	if (rcvbuf > sk->sk_rcvbuf)
>  		WRITE_ONCE(sk->sk_rcvbuf, rcvbuf);
> -		return true;
> -	}
> -	return false;
> +	return true;
>  }

[Severity: Medium]
Can the unconditional return true in mptcp_rcvbuf_grow() cause a u32 underflow
in tcp_rcvbuf_grow() for a subflow whose estimate is larger than copied?

mptcp_rcv_space_adjust() in net/mptcp/protocol.c checks that copied exceeds
the msk estimate, but for each subflow it only checks that the estimate is
non-zero:

	if (tcp_sk(ssk)->rcvq_space.space)
		tcp_rcvbuf_grow(ssk, copied);

If the subflow RTT is at or above tcp_rcvbuf_low_rtt, tcp_rcvbuf_grow() in
net/ipv4/tcp_input.c then does:

	grow = div_u64(((u64)rcvwin << 1) * (newval - oldval), oldval);

The TCP caller, tcp_rcv_space_adjust(), only gets there when copied is above
the estimate of that same socket, so newval - oldval cannot wrap there.

For example, with a single subflow and a standard MSS:

- mptcp_rcv_space_init() runs at the first read while rcv_wnd is 0, so the
  msk estimate is 10 * 536 = 5360, while the subflow one can be 14600.

- The application reads 8192 bytes. The msk rcvbuf computed from that is
  about 67 KB with a 50% scaling ratio, below the default of 128 KB.

- Previously, mptcp_rcvbuf_grow() returned false here and the subflows were
  skipped. Now tcp_rcvbuf_grow(ssk, 8192) is called, and 8192 - 14600 wraps.

The subflow sk_rcvbuf can then jump straight to tcp_rmem[2], with
window_clamp following.

The notes below the '---' line say that the estimate mismatch is not new, and
that it will be fixed by "mptcp: avoid underflow when growing subflow
rcvbuf". But isn't the case above newly reachable, now that the return value
no longer filters it out?

Should mptcp_rcv_space_adjust() skip the subflows whose rcvq_space.space is
already >= copied, or should that fix be merged before or together with this
patch?

[ ... ]

> +/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked by TCP */
> +static void mptcp_clamp_window(struct sock *sk)
> +{
> +	int rmem = min(sk_rmem_alloc_get(sk),
> +		       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
> +
> +	if (sk->sk_rcvbuf < rmem &&
> +	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
> +	    !tcp_under_memory_pressure(sk) &&
> +	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
> +		WRITE_ONCE(sk->sk_rcvbuf, rmem);

[Severity: Medium]
Can raising only the msk sk_rcvbuf here defeat the lockless check in
mptcp_cleanup_rbuf()?

That function is meant to take the subflow locks only when the window
can be opened significantly:

	cleanup = (space > 0) && (space >= (old_space << 1)) && copied;

Here, space comes from __mptcp_space(sk), so it follows the msk
sk_rcvbuf raised by mptcp_clamp_window(). But old_space is
msk->old_wspace, which is only updated from the tp->rcv_wnd of the
subflows, in mptcp_set_rwin() and mptcp_track_rwin(). That window stays
bounded by tp->window_clamp, which is not modified here.

For example, with a 50% scaling ratio:

- A burst of small skbs raises the msk sk_rcvbuf from 128 KB to 256 KB
  or more, while the subflows keep 128 KB and a window_clamp of 64 KB.

- Once the reader has drained the queue, space is at least 128 KB, while
  old_space cannot exceed 64 KB.

- cleanup is then true for each mptcp_recvmsg() or __mptcp_read_sock()
  call that has copied data.

Each of these calls then goes through mptcp_subflow_cleanup_rbuf() and
lock_sock_fast() for every subflow in the conn_list, including the idle
and backup ones, and contends with the softirq receive path. This is
mostly for nothing: when rcv_wnd is already close to window_clamp, the
2*rcv_window_now <= tp->window_clamp check in __tcp_cleanup_rbuf() is
false, and no window update is sent.

Before this patch, the paths raising the msk sk_rcvbuf also raised the
subflow buffers and window_clamp, so the two values stayed comparable.
Now the gap remains until the autotuning raises window_clamp enough. That
might never happen with small records at a moderate rate, which is the
VPN case described in the commit message.

Should mptcp_cleanup_rbuf() limit space to what the subflows can really
announce, e.g. by looking at their window_clamp, or should the subflows
follow when mptcp_clamp_window() raises the msk buffer? The latter looks
harder, as the locks of the other subflows are not held here.

[Severity: Low]
mptcp_clamp_window() raises only the msk sk_rcvbuf here. Will
mptcp_set_rcvlowat() in net/mptcp/sockopt.c still update the subflows after
that?

It returns early when the msk buffer is already big enough, before the loop
that raises sk_rcvbuf and window_clamp on each subflow:

	space = mptcp_space_from_win(sk, val);
	if (space <= sk->sk_rcvbuf)
		return 0;

	/* propagate the rcvbuf changes to all the subflows */

If a burst of small skbs has raised the msk buffer, and the application then
sets SO_RCVLOWAT to a value that fits in it, the subflow windows stay small.

The notes below the '---' line mention this, saying that TCP behaves the same
way and that the autotuning corrects it when the data is read. With
tcp_moderate_rcvbuf=0, however, mptcp_rcvbuf_grow() returns false while
mptcp_clamp_window() still raises the msk buffer, so the subflows never catch
up.

Could mptcp_set_rcvlowat() update the subflows even when the msk buffer is
already big enough, as done for mptcp_rcvbuf_grow()?

> +}
> +
>  static bool mptcp_try_rmem_schedule(struct sock *sk, const struct sk_buff *skb)
>  {
>  	if (!mptcp_can_ingest(sk)) {
> +		mptcp_clamp_window(sk);

[Severity: Medium]
This isn't a bug introduced by this patch, but should sockets that fell back
to TCP get the same treatment?

In mptcp_try_rmem_schedule(), mptcp_clamp_window() is only called when
mptcp_can_ingest() returns false. That helper always returns true once
MPTCP_FALLBACK_DONE is set:

	return likely(sk_rmem_alloc_get(sk) <= READ_ONCE(sk->sk_rcvbuf)) ||
	       __mptcp_check_fallback(mptcp_sk(sk));

For fallback sockets, the limit is enforced earlier, in mptcp_over_limit() in
net/mptcp/options.c:

	if (likely((u32)sk_rmem_alloc_get(sk) <= rcvbuf &&
		   READ_ONCE(msk->backlog_len) <= rcvbuf))
		return false;

Above that limit, new in-sequence data is dropped without first trying to
raise sk_rcvbuf towards tcp_rmem[2].

If small skbs arrive on a fallback connection while the reader is paused,
segments are then dropped and a zero window is announced at the initial
tcp_rmem[1] limit, where plain TCP would call tcp_clamp_window() and keep the
data. These segments are dropped before being acked, so TCP retransmissions
do recover them.

Could mptcp_over_limit() also try to grow the buffer before dropping?

> +		if (mptcp_can_ingest(sk))
> +			return true;
> +
>  		mptcp_prune_ofo_queue(sk, skb);
>  		return mptcp_can_ingest(sk);
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
