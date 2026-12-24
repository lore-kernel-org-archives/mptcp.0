Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075397;
	b=bUWnoOPLLGPFDUPEyoSi5HpubhA3WVh8FCnACxjccz1jpHLGXvg4U3HFfEee15nz6yJB
	 gpqNHsTxuXe3I+xVa+UzAK+m+W/1cEBYA6UMW7GgGN+ziFEU99JEJvrzoe3rFAS9eyS1e
	 PWo8kRgq8/NyJv09xxGRLm4qPnc95qWnVTNjMrEV1msd5ue1B37iK9Mpmmv9XgsQEUEZB
	 umLsHwjUxRoVjIWCZ1s49vyXTD6/bpaaTb77GPRdVM1Cu15FeeJLR17CLc/BBsNjWI3Yj
	 Pxd6TqryqQvVDzx4WD7qRvLY3PNewuyPOhgpV0iiGh3SsUoJwBDXuETCTql/N8VcTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075397;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q6oGE9GrD0GBPpg6CjCBNndXIjz28oFQ6CwAoc1fmLw=;
	b=wzBHFdsrfr57bg7rZmD/wxtWkI3oXxEqtUCBV+x+sYcfEB1l2fWX17iMMjnzyB+J7Kq/
	 sKNAS0ODthRyx5PYIkNS7FD2DNgw8Wc3v/JUN/+xp4J6xLmFpMzCN0BSl9U0GHFl0UPeR
	 hMNQXfLA2foRpXEOx+6IAqMGDuQ44Z9fYr2hWTY0RQPTFJ/JulaCplycVTVzyNAeZFdNk
	 mcp4zmuesnmYM2c8rHijB2x5UQxSDsNrwM12rnRvSO7Grv2hNQGwxTSDNgOYAJD4aRMC7
	 W9aynQdXSsCtu8VoWPSzx7+pCzWkMXgyRtZB6u4/O7BTLmRvNoy0ej2VvNptvgSBwQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+8KI38j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A27606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 01:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+8KI38j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AAA1F000D9;
	Thu, 24 Dec 2026 01:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075397;
	bh=Q6oGE9GrD0GBPpg6CjCBNndXIjz28oFQ6CwAoc1fmLw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l+8KI38jMfvrnPiIRqcM9dwEAY4fbH08xUZ7RzS4S4IFzLQCa2Lzur4KetosuYfjh
	 Ys0Qt7FJ1yHd+LEptYNcRy9SZrEJdsgSd27eJFqSFZEjp2Xfbg8gQaqXD4dbkGz9Tn
	 Xx9i0nFku8ls094w9rVAceym1KZuhG+1+pmSrlz4liWqBnBNzS1qXs81GhS4H1Cn3Q
	 yygKpmHuXE+2CYz2QgTnsAj+mkedJLdqyBA1HULZCBQVOspN5h02nDhD99tJ4qQBUD
	 PynSIMz08weqfamA5O4kWAF3XJEeemxrI8p5MQEB/CV3vHStY0+C64htu7nBsck29l
	 +ptMvXGKs/33g==
Subject: Re: [PATCH mptcp-next v19 3/7] mptcp: add msg_zerocopy support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 24 Dec 2026 01:23:16 +0000
Message-ID: <179807539638.3131.4520076691431102822@kernel.org>
In-Reply-To: <87756ee67c5c48ee2d4606900fb362f663959b65.1797932095.git.geliang@kernel.org>
References: <87756ee67c5c48ee2d4606900fb362f663959b65.1797932095.git.geliang@kernel.org>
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

- [Medium] This MPTCP feature patch changes msg_zerocopy_realloc() in
  net/core/skbuff.c, which every MSG_ZEROCOPY user shares, and the…

--

mptcp: add msg_zerocopy support

This adds MSG_ZEROCOPY support for MPTCP sockets. User pages are pinned
into a variable-length frag vector attached to each dfrag, and the ubuf
is shared across bursts when possible. It also adds
msg_zerocopy_charge() and msg_zerocopy_abort() to net/core/skbuff.c, and
changes msg_zerocopy_realloc() to reject reuse on overflow or page owner
mismatch for all callers.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 4e55ebcdb38b7..b5c3dc6a0041b 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -1801,8 +1831,10 @@ struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
>  		}
>  
>  		uarg_zc = uarg_to_msgzc(uarg);
> -		bytelen = uarg_zc->bytelen + size;
> -		if (uarg_zc->len == USHRT_MAX - 1 || bytelen > byte_limit) {
> +		if (check_add_overflow(uarg_zc->bytelen, size, &bytelen) ||
> +		    uarg_zc->len == USHRT_MAX - 1 || bytelen > byte_limit ||
> +		    (uarg_zc->mmp.user &&
> +		     uarg_zc->mmp.user != current_user())) {
>  			/* TCP can create new skb to attach new uarg */
>  			if (sk->sk_type == SOCK_STREAM)
>  				goto new_alloc;

[Severity: Medium]
This hunk is in the shared msg_zerocopy_realloc(), so the new owner check
applies to every MSG_ZEROCOPY user, not only MPTCP. Does it change
behaviour for corked datagram sockets?

For SOCK_STREAM a mismatch just takes goto new_alloc. For other socket
types the function returns NULL, and the callers turn that into -ENOBUFS:

net/ipv4/ip_output.c:__ip_append_data() {
    ...
		} else if (sock_flag(sk, SOCK_ZEROCOPY)) {
			uarg = msg_zerocopy_realloc(sk, length, skb_zcopy(skb),
						    false);
			if (!uarg)
				return -ENOBUFS;
    ...
}

__ip6_append_data() in net/ipv6/ip6_output.c follows the same pattern.

This affects MSG_ZEROCOPY | MSG_MORE appends to a corked UDP or raw
socket. If the current task's uid differs from the uid that started the
ubuf, the append now fails with -ENOBUFS. That can happen after the fd
is passed over SCM_RIGHTS, or after a setuid. It requires mmp.user to be
set, which means the original sender lacked CAP_IPC_LOCK and had a
finite RLIMIT_MEMLOCK. Before this patch the same append succeeded.

The existing mm_account_pinned_pages() charges mmp->user's locked_vm
but checks it against the current task's RLIMIT_MEMLOCK:

	rlim = rlimit(RLIMIT_MEMLOCK);
	...
	user = mmp->user ? : current_user();

If that mixed accounting is the reason for the new check, could the
net/core change go into its own patch with that rationale, and possibly
a Fixes: tag? The commit message only says:

    reject reuse on overflow or page owner mismatch in
    msg_zerocopy_realloc() for all callers.

It does not mention the new -ENOBUFS for IPv4 and IPv6 datagram sockets.

msg_zerocopy_abort() seems to undo charges against whatever mmp->user
is, so MPTCP itself does not appear to need the owner check.

The check_add_overflow() part also does not look reachable for existing
callers. TCP size is bounded by MAX_RW_COUNT and bytelen by byte_limit,
and UDP length is under 64K. So it only guards the new MPTCP charge from
msg_zerocopy_charge().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797932095.git.geliang%40kernel.org
