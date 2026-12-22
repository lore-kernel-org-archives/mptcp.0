Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944260;
	b=2zsKR1RMEXKzfY4nGWYZXxIyBTZOZXyMQzetvURMh5EuZnUImotfDmKWEl56C9zH1+WC
	 cPAAeKUXtCruGLmR+dAUyH2NW3VOiuACaPU30b2OvIXzqW5kI5fvkvvY3nP23emASULsW
	 VoEKH97sIBOLYQAiRbOd85ynp1nWMWPzJRUdb4zPEcJup+jf3pKYWs0ZWZFT+BhoDLMDu
	 sBG5QlBw6/xXiJFseDyRsJ446wa0PbasWMeihMaTaLe9U5v2oDD5TjUUWv8c5JZ5s8GSd
	 Y9XnGsER626xuOgWjJlGInwWvyo2FDJ0V7spBSqPJG7+MjhBXwlvjMBA/ttmUPUej+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aADc1WpczlKqvD4YyBswca/et5r0QA01cJKKbcUDuYU=;
	b=Iljgfiq2zYTX5dairM4XFi4GccvyvwstuolUiUZE/4QLgueNAp1BWwmL+cbvGVU4nch0
	 2UMQx1QH7CZeMENNwhU8oU7nKUG0c6BCFwQAOun+I+mhRTfKqjGUO/DxkX/IOGQ0/TH+y
	 sbbfboe4pY0qSCjjZ0X+x+PQoYNBj7sN66TxnZ/iOocDlXLXaLbSCTdaGca+oeF0sxo6F
	 vljo/yzFZuBxMsmLEM+SVvOraNc4mojxooGyPX1SYgpqze9hPrT42f15ZP/d/skMAw5CJ
	 4b6PHwyfy7N0Mqs8/OjOpGx9zfRTiaPCLlRqCJDFPIHG8eO4BwRlZfKmT2uYHmcAK5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuMg4XVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E49606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuMg4XVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06C91F000D9;
	Tue, 22 Dec 2026 12:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944260;
	bh=aADc1WpczlKqvD4YyBswca/et5r0QA01cJKKbcUDuYU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OuMg4XVmGvdnYD18n9Fcrzzh1rsZwS4pfvOBj9UJqm7kySZqNs8LINqHY4M6ASQyi
	 OjLXTqCjc5ieKxQ6JybFO9YB4F/1Z7k2nc0rrpCjWa+qTzNyUh2/h1Fe/1ivrsNntg
	 1YWW8Q2EekbxLmUWL3AhR64n1Mq6MGxznQBYcUgLufzSRmUHDQdYwsh+N/HEjJ/STB
	 CQXStjmKzGSDjLEk6a1jcpbaeVZbnHX2YxrXURykBoFay7XjyFvHIiLaN2Id82+J0Y
	 UDJIlRaHfagWQoMVXYKdpNe4973kWVUZRxlQu5Hf9KgaIF27hb5TlhatARZ9NbwANu
	 rFfIwlLKVnq+Q==
Message-ID: <sashiko-outbox-284329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 03/13] mptcp: reset MP_JOIN subflows on simult
 connect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-3-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-3-1869f51c504b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:57:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: TCP_SYN_RECV->TCP_FIN_WAIT1 bypasses MP_JOIN
  simult-connect reset
- [Medium] mptcp: subflow_state_change() reset leaves tcp_urg() running
  on closed ssk
--

commit 74d422b5117ce8483d18d3bb4b51a681e2861f6a
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: reset MP_JOIN subflows on simult connect

This commit resets outgoing MP_JOIN subflows when they reach TCP_ESTABLISHED
without completing the MP_JOIN handshake, and skips check_fully_established=
()
for those subflows beforehand.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 9964e049a12f8..71912535b5870 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1016,6 +1016,10 @@ static bool check_fully_established(struct mptcp_s=
ock *msk, struct sock *ssk,
>  		goto check_notify;
>  	}
> =20
> +	/* no MP_JOIN handshake, e.g. a reset in reply to the SYN */
> +	if (unlikely(subflow->request_join && !subflow->mp_join))
> +		return false;
> +
>  	/* we must process OoO packets before the first subflow is fully
>  	 * established. OoO packets are instead a protocol violation
>  	 * for MP_JOIN subflows as the peer must not send any data

[Severity: Medium]
Can a simultaneous-connect MP_JOIN subflow still bypass the reset and hit t=
he
WARN_ON_ONCE in subflow_data_ready() if it is closed locally while in
TCP_SYN_RECV?

On a crossed SYN, tcp_rcv_synsent_state_process() moves the subflow to
TCP_SYN_RECV without calling sk_state_change().  If local teardown via
__mptcp_close_ssk() -> __tcp_close() closes it there, tcp_close_state()
moves directly to TCP_FIN_WAIT1, skipping subflow_state_change().

When the peer's ACK+FIN arrives in TCP_FIN_WAIT1, this returns false without
closing the subflow, so mptcp_incoming_options() returns true to
tcp_data_queue().  Under memory pressure, tcp_try_rmem_schedule() fails and
calls sk->sk_data_ready() without checking SOCK_DEAD, hitting WARN_ON_ONCE.

Should simultaneous connect on MP_JOIN subflows be rejected earlier, similar
to commit 71154bbe4942 ("mptcp: fallback earlier on simult connection"), or
reset here when the subflow is past TCP_SYN_SENT?

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 1f95dc268d11b..9322e6278a93d 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1993,6 +1993,15 @@ static void subflow_state_change(struct sock *sk)
> =20
>  	__subflow_state_change(sk);
> =20
> +	/* simult connect: the peer's HMAC was never checked */
> +	if (unlikely(subflow->request_join && !subflow->mp_join &&
> +		     sk->sk_state =3D=3D TCP_ESTABLISHED)) {
> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
> +		subflow->reset_reason =3D MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;
> +	}
> +
>  	/* Rx queue processing is unneeded, error reporting will take place at
>  	 * __mptcp_close_ssk() time and subflow reset can't happen in case of
>  	 * fallback: subflow_sched_work_if_closed() would be a no-op.

[Severity: Medium]
Is it safe to call mptcp_subflow_reset() from subflow_state_change() while
tcp_rcv_state_process() is still handling the establishing ACK?

mptcp_subflow_reset() calls tcp_done(), setting TCP_CLOSE while leaving
sk->sk_socket grafted to the parent socket and SOCK_DEAD unset until
__mptcp_close_ssk() runs.  tcp_rcv_state_process() does not re-check
sk_state after sk_state_change() and unconditionally calls tcp_urg().

An unauthenticated peer setting URG on that ACK reaches tcp_check_urg() ->
sk_send_sigurg() and delivers SIGURG to the process owning the parent MPTCP
socket.  With urgent payload present, tcp_urg() also sees !SOCK_DEAD and
invokes subflow_data_ready() on the already-reset subflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D3
