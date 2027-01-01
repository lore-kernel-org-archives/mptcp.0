Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764720;
	b=RHHgiE3o1IZ6kBEYLjBX8tr3RMaMLauZYb5yU/sMkg8TtxQkrFCX56M2YCCpQZdqdNXd
	 ktdvUas9XvJheSkk2JokwewWTkKn1+02rQcgXMaEKsSyDMZhL4bT7GIGbIZln7q8evBB1
	 R4/epFLsAOmtFdc1GuxcUxGKkARcLPiuZ2PxbyAoI6wInC9sxUY9JsozJYVxJagLjNo4v
	 Chreo3b3q9xHlQHFzTHapkRPyLLn8AGQ+0OBo8NiuqB7OoiauNWoBGysMGzyYskWpFDzz
	 kYdrfRot+knwfzwQi4EW1YHs9aeBBr+i+tFldJiYmc4Wm5T7sQqAvd+989J2x3wZmVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764720;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hWUsEK9tnRvsstT69xkdrwsDx6hDsLSAmwhjkzPN6CY=;
	b=C1tW3oeC2y5Z2eWB0qXsIqdMO+/joSj7vo62Pq5bGGByBtIDcomgQi3IKGVYIHG036+b
	 /pQNwoD+RxIRd8y2bDvXnRA3Qn98qrAU5e1mNp/oUCokCMI7rHYEhHd3zsecG4T5sg0xu
	 JIjhqly/fhR1I4mYFgaqQ6pyyt/tqKRwtvGYTY7fPncvtv2zm2ArOA+MRAe011ZPXDxmp
	 j85D6Aour8k58xY+bZq8dcvnog2KSMpAR6MYDaCYIrMSyORkjcT/KDmU4xI/CPlM5v4xN
	 wKSu1noVb8RJEl5cTU+OX/dEcSAysRc/s/wwGbRxfjG8Wr9eoHgrzN/p53rChMpO+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ43MJpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B21606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ43MJpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754241F000CA;
	Fri,  1 Jan 2027 00:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764720;
	bh=hWUsEK9tnRvsstT69xkdrwsDx6hDsLSAmwhjkzPN6CY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SZ43MJpmkSbntHbcbiCjZ8OE/5CYwHZO8hYHauUI7RQTZLRsON8B0Jqd9NwUxIPDV
	 7PFDak3t2jdMhtZrILRqRPNsCkuHejFLUtYd/vXZMN3GtPKNZQzkzMDR3qoZxWGold
	 tE6iIhaA5IO3ip9c0UBAzpJdjtDxzTfAdujnJiedLhPRl8oSw2lOQHjt9s1cZmOtze
	 Ff/V8hfUrm8G3AZ9Juu4WKuq2XlAFgwyCYwaBL334sdw6MDJU1qhLyruh4UeCSXmEc
	 JL6/R5/G0Ikq0r6NynHARP4Su/HsTN9f8jNCROdTaZQtWFnpbZcUhqdS4H6f+eveYN
	 YaUWQF406Fe+g==
Subject: Re: [PATCH mptcp-next mptcp-net v2 5/8] mptcp: propagate rcvbuf to
 new subflows
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:52:00 +0000
Message-ID: <179876472004.3131.12298663633519258621@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-5-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-5-13c35b87e269@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: mptcp_subflow_joined() clobbers non-wscale window_clamp
- [Low] The comment added in mptcp_subflow_joined()
  (net/mptcp/protocol.c:1134), "else, not updated until the msk rcvbuf…

--

mptcp: propagate rcvbuf to new subflows

A subflow joining late starts with the default receive buffer size and can
keep it until the end of the connection, which limits its throughput. This
patch gives the receive buffer of the MPTCP socket to a subflow when it joins
the connection, if that buffer is bigger and SO_RCVBUF was not set on the
subflow.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b131777aa5dcb..c14a664087db8 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1129,6 +1131,12 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
>  	/* an active join is added once fully established, see options.c */
>  	if (!mptcp_subflow_ctx(ssk)->request_join)
>  		set_bit(MPTCP_JOINED, &msk->flags);
> +	/* else, not updated until the msk rcvbuf grows again */

[Severity: Low]
This isn't a runtime bug, but does this comment in mptcp_subflow_joined()
match the current code in net/mptcp/protocol.c?

mptcp_rcvbuf_grow() now returns true even when the msk sk_rcvbuf is already
big enough and is left unmodified:

	if (rcvbuf > sk->sk_rcvbuf)
		WRITE_ONCE(sk->sk_rcvbuf, rcvbuf);
	return true;

mptcp_rcv_space_adjust() then updates each initialised subflow. It only skips
this step when no more data was read per RTT than before:

	if (copied <= msk->rcvq_space.space)
		goto new_measure;
	...
	if (mptcp_rcvbuf_grow(sk, copied)) {
		...
			if (tcp_sk(ssk)->rcvq_space.space)
				tcp_rcvbuf_grow(ssk, copied);

tcp_rcvbuf_grow() compares its target with the subflow's own sk_rcvbuf, so
the subflow buffer can grow while the msk one stays the same.

In the other direction, mptcp_clamp_window() can raise the msk sk_rcvbuf
without updating any subflow.

The commit message has the same mismatch for the tree this patch applies to:

  "The receive buffer of the subflows is only updated when the one of the
  MPTCP socket grows."

The notes below the --- line do describe the current behaviour, but they are
lost when the patch is applied. Could that explanation be moved into the
commit message?

The leading "else" can also be read as belonging to the request_join check
just above. Would something like this be clearer?

	/* otherwise, the subflow keeps its default rcvbuf until more data
	 * is read per RTT than before, see mptcp_rcv_space_adjust()
	 */

The change itself still looks needed, as a transfer in steady state does not
read more per RTT than before.

> +	if (rcvbuf > ssk->sk_rcvbuf &&
> +	    !(ssk->sk_userlocks & SOCK_RCVBUF_LOCK)) {
> +		WRITE_ONCE(ssk->sk_rcvbuf, rcvbuf);
> +		tcp_set_rcvbuf(ssk, rcvbuf);
> +	}

[Severity: Medium]
Can this overwrite the 64 KB limit set on window_clamp when window
scaling has not been negotiated on the new subflow?

If the peer omits the Window Scale option in the MP_JOIN SYN or SYN-ACK,
rcv_wscale is 0, and TCP caps the clamp shortly before
mptcp_subflow_joined() is called. For a passive join, this is done in
tcp_create_openreq_child():

	newtp->window_clamp = min(newtp->window_clamp, 65535U);

tcp_rcv_synsent_state_process() does the same for an active join.

tcp_set_rcvbuf() then calls tcp_set_window_clamp(), which doesn't take
rcv_wscale into account. window_clamp goes from at most 65535 to
tcp_win_from_space(ssk, rcvbuf), e.g. around 3 MB if the msk sk_rcvbuf
has reached the default tcp_rmem[2] of 6 MB.

rcv_ssthresh can then grow well above 64 KB. tcp_select_window() stores
the new window in tp->rcv_wnd, and updates tp->rcv_mwnd_seq, before
limiting the value written in the TCP header to 65535. The subflow ends
up tracking a much bigger window than the one seen by the peer:

- When __tcp_select_window() returns 0, tcp_select_window() refuses to
  shrink the offered window without window scaling. It can then continue
  to announce 65535 instead of a zero window, until the subflow receive
  buffer is full and packets are dropped.

- tcp_sequence() and tcp_data_queue() accept segments far beyond the
  announced window, which weakens the RFC 5961 protection against blind
  injections on this subflow.

- mptcp_set_rwin() advances msk->rcv_wnd_sent using the inflated
  tp->rcv_wnd.

The memory usage is still bounded by the subflow sk_rcvbuf, so this is
about wrong window accounting, not a crash or an unbounded allocation.

The missing limit is not specific to this patch: tcp_measure_rcv_mss()
and tcp_rcvbuf_grow() can also raise window_clamp without looking at
rcv_wscale. But the new code makes this happen as soon as such a subflow
joins, if the msk buffer has already grown.

Should the U16_MAX << rcv_wscale limit be enforced on the TCP side, when
updating window_clamp or rcv_wnd on an established socket, to cover all
these paths? Or would you prefer to limit the clamp here first, and
handle the TCP side separately?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
