Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490126;
	b=rmqA7QvjmGPRj5NtPuPYqESVyJAEsAkBBrxVxPS6r5KSCkr8bJI7XGI0nM8u8ExUs0uy
	 RXeTsU69vZRSewaTxx0Lo7URmoWUwCMc4AFgNNAmPuoIY4DgwpgE0tuanDuOIrul3dv0x
	 4PO1fp0GelM5Ss0Id6kF/nwic1D+T3Dla58GFDmbt4MC4p69aD7ZiLkpF05xlGyoYLUMe
	 K2e+pFTEwjEa8+YEPQnh1tlH6iihv7vH/7frtvKVrlAUgrMxZPMZFlO+RJeX8TIhI0Ud7
	 FeG3aERUCHnNSPVXBQrkFygeK1F5qVtaVYfYV5KHaa5KIk6v/AKH9si0Mnua6O+O1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490126;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uWQJOprIMeElNJu+cdYNsNVCzx3AC1EbzFg2+IZmv9Q=;
	b=Q7B8qKtF1x/ySd8UH6QyinF6KQzkzBg+oPz5TTFZW2/tpXU6Nc7ViWw3pf5gQe7Hw17O
	 i8A0ZmhcqD8QNvFRGE7S2Z28lkPlSg9anSTxSMXSauT9HCfPUDPOpCOi0FSwSa8CBvzjz
	 WHAvO73ohQgO7wuhlxy3MBTH3sD4rt+pIr04jyNhXSU2kum811sT9NSjX0NGH/qmFSuO5
	 EVUXr6A9WvLtVY5yBGV8Wu4pbmjPLo0iq7U1EYiA//F3jzQ1wguIV8b9DmKoip193KLB/
	 RqW6oUllO5a1f9cr7vwzXF7QrN60t139la7t2oL5vW4cW5VQL6dSAeC1GRnkG1DlS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgJs5bkf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75930606A31D;
	Thu, 17 Dec 2026 06:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgJs5bkf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6358D1F00936;
	Thu, 17 Dec 2026 06:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490126;
	bh=uWQJOprIMeElNJu+cdYNsNVCzx3AC1EbzFg2+IZmv9Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bgJs5bkfJwCgBPnCjbCvJ+VnMw5pwFiSZdmijKcncy20pg/xODJ3UqYmuPE0WRxiV
	 DKmj6wmnHxcn0eeAhqZn/02RmF/k5mvoo3UAuXQXJAAjimFu9O1OusZ39OL1iQJfDp
	 /Eh77S3QFBAguupJ/uHv2qKGsVN1gwS7cEkHg8EgXYaglp8iBXCDX40toZvycd6kVu
	 zj3rXGXqvSTmhasU5sGvzV6y9nluB3th9vSmyFKzoSwWCBZMqNjhvwxydByhcizXq2
	 l/rQo3+SDCO4wlrV8NRrqshNQ+oey3Rl9X4oqnBXCup9NE7N3dtPd1joxysIfpNyb9
	 /xbwITsNU4Raw==
Subject:
 Re: [PATCH net-next 04/13] mptcp: fastopen: keep listeners and connections
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Thu, 17 Dec 2026 06:48:44 +0000
Message-ID: <179749012496.3147.16366683047493818101@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In mptcp_sendmsg_fastopen() (net/mptcp/protocol.c), the new
  condition decides whether to retry the disconnect with an exclusion…

--

mptcp: fastopen: keep listeners and connections

This commit changes mptcp_sendmsg_fastopen() so it no longer retries the
disconnect when the msk is a listener or the socket is SS_CONNECTED. A
failed sendmsg() with MSG_FASTOPEN then no longer closes a listener or
drops data still to be read on a connection closed by both sides. The
aim is to behave like plain TCP, which leaves these sockets alone.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 25d58e8a0e958..a98b0a4abc6fa 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1938,11 +1938,14 @@ static int mptcp_sendmsg_fastopen(struct sock *sk, struct msghdr *msg,
>  		 */
>  		if (ret && ret != -EINPROGRESS && ret != -ERESTARTSYS && ret != -EINTR)
>  			*copied_syn = 0;
> -	} else if (ret && ret != -EINPROGRESS) {
> +	} else if (ret && ret != -EINPROGRESS && sk->sk_state != TCP_LISTEN &&
> +		   sk->sk_socket->state != SS_CONNECTED) {

[Severity: High]

The commit message gives this reason for the skip:
"__inet_stream_connect() returned without trying to disconnect them".
The same is true for other socket states. With this exclusion list,
can those states still reach mptcp_disconnect()?

tcp_sendmsg_fastopen() can return early, before it calls
__inet_stream_connect():

net/ipv4/tcp.c:tcp_sendmsg_fastopen() {
	...
	    (uaddr && msg->msg_namelen >= sizeof(uaddr->sa_family) &&
	     uaddr->sa_family == AF_UNSPEC))
		return -EOPNOTSUPP;
	if (tp->fastopen_req)
		return -EALREADY; /* Another Fast Open is in progress */
	...
	if (unlikely(!tp->fastopen_req))
		return -ENOBUFS;
	...
}

__inet_stream_connect() can also return -EINVAL for msg_namelen < 2
without calling disconnect. In the deferred case, tcp_connect() has
already sent the SYN by then.

The first case is a pending deferred TFO connect:

- TCP_FASTOPEN_CONNECT is set on the first subflow and a cookie is
  cached.
- connect() leaves the msk in TCP_SYN_SENT, with DEFER_CONNECT copied
  from the ssk in mptcp_connect(), and the socket in SS_CONNECTING.
- A later sendto() to an AF_UNSPEC address fails early, as does a
  -ENOBUFS allocation failure.

The error passes all the new checks. msk->fastopening is 0 again, so
mptcp_disconnect() succeeds:

mptcp_sendmsg_fastopen()
  tcp_sendmsg_fastopen(ssk) -> -EOPNOTSUPP
  inet_clear_bit(DEFER_CONNECT, sk)
  mptcp_disconnect(sk, 0)
    msk -> TCP_CLOSE, subflows closed
  sk->sk_socket->state = SS_UNCONNECTED

Does the next write() then fail in sk_stream_wait_connect() with -EPIPE,
and raise SIGPIPE without MSG_NOSIGNAL? Plain TCP returns the error
through tcp_sendmsg_locked() and keeps SYN_SENT, SS_CONNECTING and
DEFER_CONNECT, so the next write() works.

The second case is a fresh socket (TCP_CLOSE, SS_UNCONNECTED) that calls
sendto(MSG_FASTOPEN) with an AF_UNSPEC address, or with addrlen 0 or 1.
mptcp_disconnect() is still called here.

mptcp_ca_reset() then overwrites the msk->ca_name set through
TCP_CONGESTION with the netns default, while the first subflow keeps
the user's choice. The PM state and flags are reset too.

Later patches in the series don't change mptcp_sendmsg_fastopen()
again, so both cases still apply at the end of the series.

Could the retry be gated on whether a disconnect was actually tried and
failed? __inet_stream_connect() sets SS_DISCONNECTING exactly when its
disconnect fails:

net/ipv4/af_inet.c:__inet_stream_connect() {
	...
sock_error:
	err = sock_error(sk) ? : -ECONNABORTED;
	sock->state = SS_UNCONNECTED;
	sk->sk_disconnects++;
	if (sk->sk_prot->disconnect(sk, flags))
		sock->state = SS_DISCONNECTING;
	goto out;
}

Comparing sk->sk_disconnects before and after tcp_sendmsg_fastopen()
would work too. Either check would cover the listener, connected and
pending cases at once.

If the socket is kept in the deferred case, does mptcp_sendmsg_fastopen()
also need to stop clearing DEFER_CONNECT on the msk every time?

	inet_clear_bit(DEFER_CONNECT, sk);

Otherwise the msk loses the bit while the ssk keeps it. The next write()
would then wait on a connection that never sent a SYN.

>  		/* The disconnect() op called by tcp_sendmsg_fastopen()/
>  		 * __inet_stream_connect() can fail, due to looking check,
>  		 * see mptcp_disconnect().
>  		 * Attempt it again outside the problematic scope.
> +		 * A listener or a connected socket is not disconnected there,
> +		 * as with TCP.
>  		 */
>  		if (!mptcp_disconnect(sk, 0)) {
>  			sk->sk_disconnects++;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37%40kernel.org
