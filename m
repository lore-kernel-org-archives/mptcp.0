Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333545;
	b=lqx2b9HjTqIuVhqEVhEI2irFS1ONLqvrTpT1urWmQfIRiPIaVXjqiKYkZY/bjj6M87gI
	 noZ0p7riiylIF4KKn7fvrRuDsyGcESg/H61MPUgRlKpsbHzVpZjWySPVzmyJYFwgTxzF8
	 58zo53Gvi+AXugD93X0FaK6GVi4Bv2hWP0bMBJzUCZn+W7w/KJu2Da148M4DxOEX2X+G+
	 CfVawN0cl2Vp54oK6nplheZMNUY9fVmsW5xUIgjP6DrYWinT6ZfhOPKTpFww6GqKFA03P
	 J59OXcAfZDSVjVXYXgBANI4OvxPcrBBeTQqOCWvoMQurQ9t1SnQ3i0Kzd0IV46lNqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ARO6uBx5xqhEHWiGzQgzBCcJZJwhC/DqNb9TqQs7NvE=;
	b=480IDbgQQ1WI/IOGemLpREcXEnmYkxBSlQqwQXOEK/UXhuSZsL09Y7ZL8we5D/Dmpi3A
	 l3Eyi6ejIE+C+4j3kzKDb2cSG4oTgqlGNuIWIHuJZJGBN1TIJb1veEV8Ig0d6sVrJcPs4
	 dSIQ4Ob2/v5eSgIOBa+0nyZVnIVFOqcoHpKn/FnF9aldx5Elv3gxb/RhZIIc/EZa0b2UT
	 McpAg6m6Vjrbac+jVnx7aiquDB7FdgEW1K6KDPCdPIugkwKEr4ZZ2zXiuVHIoS2b1cvgv
	 kfxih4S20ozw2w68m388vLUpG4KxCS3WG4gwXkYZwbbxfHzPPljyLFtxwMl84tIJnGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N44+h1wO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C83606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 21:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N44+h1wO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412551F000C2;
	Thu,  3 Dec 2026 21:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796333545;
	bh=ARO6uBx5xqhEHWiGzQgzBCcJZJwhC/DqNb9TqQs7NvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N44+h1wOyjGPnlNMPgAD3WCyrpKAFgbYZblDaBcO4OKURDbcFHQaKWVNtCiZmdXpi
	 F4l5dEkIk/ZMih0NNZhDX44MbBmg24tj+z5DIN3wLM6JFNYYPp3DZHnpBUhys2tClC
	 4yotZOwgRsJKUwHmK1u2p5ffbi24FbD83Eg5EEe5WI5jfYqSbfCb/b+DkJE75O729Y
	 lOI4oThr+Kl6JkqU+3+KMCrwj9RN2dXXGhwvKmuHeJPKrzN8bxfejHt2vdMNwlX9nT
	 E2yKD9LqQYaIvLsqJ0gq0hmO47ymX2J6I6AEK10O7OFaBV9VxCj65JRazPRIb+RHG0
	 HyulrrDlkRv/Q==
Message-ID: <sashiko-outbox-248694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 5/9] mptcp: return EOF after a DATA_FIN, as TCP does
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-5-9f03efcb1a17@kernel.org>
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
 <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-5-9f03efcb1a17@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:32:24 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: incomplete DATA_FIN state in
  __mptcp_subflow_error_report()
- [Medium] mptcp: setting TCP_CLOSE before mptcp_close_ssk() in
  mptcp_stream_accept()
- [Medium] mptcp: early return in mptcp_check_fastclose() skips subflow
  cleanup
--

commit 6fb285f716a7250c7468727d6c38e6ff75defbfa
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: return EOF after a DATA_FIN, as TCP does

This commit sets SOCK_DONE on the MPTCP socket when processing a DATA_FIN
(or an emulated DATA_FIN after a TCP fallback FIN) and checks SOCK_DONE
before sock_error() in mptcp_recvmsg() so that recv() returns EOF even if
the connection is subsequently reset.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/647

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index fc8aad7e2fde9..1f045348764ad 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
[ ... ]
> @@ -934,6 +938,9 @@ static bool __mptcp_subflow_error_report(struct sock =
*sk, struct sock *ssk)
>  	 * destroy the msk as needed.
>  	 */
>  	ssk_state =3D inet_sk_state_load(ssk);
> +	/* a FIN received before still leads to EOF, as with TCP */
> +	if (sock_flag(ssk, SOCK_DONE) && mptcp_pending_data_fin(sk, NULL))
> +		sock_set_flag(sk, SOCK_DONE);
>  	if (ssk_state =3D=3D TCP_CLOSE && !sock_flag(sk, SOCK_DEAD))
>  		mptcp_set_state(sk, ssk_state);
>  	WRITE_ONCE(sk->sk_err, -err);

[Severity: Medium]
When a fallback subflow receives a FIN followed by a RST before
mptcp_worker() runs, does setting SOCK_DONE and moving sk->sk_state to
TCP_CLOSE here skip the rest of the DATA_FIN and subflow close handling?

Once sk->sk_state is set to TCP_CLOSE, mptcp_worker() bails out at its
TCPF_CLOSE check before reaching mptcp_check_data_fin() and
__mptcp_close_subflow().  As a result, RCV_SHUTDOWN is never set on
sk->sk_shutdown (so mptcp_poll() does not report EPOLLIN | EPOLLRDNORM |
EPOLLRDHUP once queued data is drained), msk->ack_seq is not incremented
for the DATA_FIN (leaving mptcp_inq_hint() off by one while data is
queued), and mptcp_close_ssk() is skipped until the socket is closed.

[ ... ]

> @@ -2763,12 +2775,21 @@ void mptcp_close_ssk(struct sock *sk, struct sock=
 *ssk,
>  	subflow->close_event_done =3D true;
> =20
>  	if (sk->sk_state =3D=3D TCP_ESTABLISHED)
> -		mptcp_event(MPTCP_EVENT_SUB_CLOSED, mptcp_sk(sk), ssk, GFP_KERNEL);
> +		mptcp_event(MPTCP_EVENT_SUB_CLOSED, msk, ssk, GFP_KERNEL);
> =20
>  	/* subflow aborted before reaching the fully_established status
>  	 * attempt the creation of the next subflow
>  	 */
> -	mptcp_pm_subflow_check_next(mptcp_sk(sk), subflow);
> +	mptcp_pm_subflow_check_next(msk, subflow);
> +
> +	/* On fallback, the FIN of the first subflow is cleared when it is
> +	 * disconnected: process the DATA_FIN emulated from it before.
> +	 */
> +	if (ssk =3D=3D msk->first && __mptcp_check_fallback(msk) &&
> +	    READ_ONCE(msk->rcv_data_fin) && !sock_flag(sk, SOCK_DEAD)) {
> +		mptcp_move_skbs(sk);
> +		mptcp_check_data_fin(sk);
> +	}
> =20
>  	__mptcp_close_ssk(sk, ssk, subflow, MPTCP_CF_PUSH);
>  }

[Severity: Medium]
Can mptcp_check_data_fin() here fail to set SOCK_DONE when a passive
fallback socket receives a FIN and a RST before accept() and before
mptcp_worker() runs?

In mptcp_stream_accept(), newsk->sk_state is set to TCP_CLOSE before
calling mptcp_close_ssk():

net/mptcp/protocol.c:mptcp_stream_accept() {
	...
		if (unlikely(inet_sk_state_load(msk->first) =3D=3D TCP_CLOSE)) {
			if (unlikely(list_is_singular(&msk->conn_list)))
				mptcp_set_state(newsk, TCP_CLOSE);
			mptcp_close_ssk(newsk, msk->first,
					mptcp_subflow_ctx(msk->first));
		}
	...
}

Because mptcp_pending_data_fin() requires sk->sk_state to be in
TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2, mptcp_check_data_fin()
does nothing when called from mptcp_close_ssk().  __mptcp_close_ssk() then
disconnects msk->first (clearing SOCK_DONE on the subflow) and propagates
EPIPE to newsk->sk_err without SOCK_DONE set on newsk, so recv() returns
-EPIPE instead of EOF after draining the received data.

> @@ -2881,6 +2902,11 @@ static void mptcp_check_fastclose(struct mptcp_soc=
k *msk)
>  	if (likely(!READ_ONCE(msk->rcv_fastclose)))
>  		return;
> =20
> +	/* a DATA_FIN received before still leads to EOF, as with TCP */
> +	if (READ_ONCE(msk->rcv_data_fin))
> +		mptcp_move_skbs(sk);
> +	mptcp_check_data_fin(sk);
> +
>  	mptcp_token_destroy(msk);
> =20
>  	mptcp_for_each_subflow_safe(msk, subflow, tmp) {

[Severity: Medium]
If sk is in TCP_FIN_WAIT2 when DATA_FIN and MP_FASTCLOSE are processed,
does calling mptcp_check_data_fin() here cause mptcp_check_fastclose() to
return early without scheduling subflow cleanup?

In TCP_FIN_WAIT2, mptcp_check_data_fin() calls mptcp_shutdown_subflows()
and sets sk->sk_state to TCP_CLOSE.  mptcp_check_fastclose() then sends
active resets and sets each subflow to TCP_CLOSE via tcp_set_state(), but
hits case TCP_CLOSE: return; in switch (sk->sk_state) before reaching
set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags):

net/mptcp/protocol.c:mptcp_check_fastclose() {
	...
	switch (sk->sk_state) {
	case TCP_SYN_SENT:
		WRITE_ONCE(sk->sk_err, ECONNREFUSED);
		break;
	case TCP_CLOSE_WAIT:
		WRITE_ONCE(sk->sk_err, EPIPE);
		break;
	case TCP_CLOSE:
		return;
	default:
		WRITE_ONCE(sk->sk_err, ECONNRESET);
	}

	mptcp_set_state(sk, TCP_CLOSE);
	WRITE_ONCE(sk->sk_shutdown, SHUTDOWN_MASK);
	smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
	set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags);
	...
}

Because tcp_set_state() does not trigger subflow_state_change(),
__mptcp_close_subflow() will not run in mptcp_worker(), leaving the
subflows unclosed until the application closes the MPTCP socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-net-mptcp-=
misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org?part=3D5
