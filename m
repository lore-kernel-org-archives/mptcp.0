Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484563;
	b=KDpOez3qzbv2T1vceKU9nWUc5+ZFsZjzZVa418L95LUI+IzugPJCZznesY2ENrY8Vyh9
	 DM3ALnOCgcL9dqRs+qHCklOntSKwcbQZiscbdeA3l7djyn6UGci5e1gR9XEy2cz9B6zZ6
	 0KvsqAQ+jJC2i5Ya6Qwzt5WRf0TPrELSdzCVhG6u/6W0HccBR5TC18+hG3CoZzaKMXNE8
	 6DskznKSSi6ES4tsiine5gfj6V1SLX8gd41Mr5MARg0wL/MY/7Y6ynkvo+GIhkraL8JEq
	 76vr6U8HTWWHSHuBQiTJq/RzV6niRPoeXYef9s7/Rg11Wk/mQPPTOOYLMW5cp7wSRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MWy2YBaaFeSZkkWYqEoq+jXxmzimGGT0cJ5yVrw88xw=;
	b=tw3T5VTlrtorNoafw0h4hWAIiMQnaUoktFBC/3ePO0LdXHQI9WUKpH+mSdypuDCbcCQ7
	 gJeH0CksXJ0INxsYAWhSPVax160SKFOAFLx+JBM8AGNYIPpFcQgnogO/5v6KYL1/geHha
	 hd5hTNoWJ4aGKREjCs0orNsmqfk2s+Ch8MLdaG3tzU1W+V36ctSJd+g/5ALF791v1IZuy
	 UtdXLNaD15pxHbD0mv4u84beaOrcBTPkvYI6XwvLk3ZJr2LQqlorUyvZQxf09F7GFpe/K
	 kYE+xuoO7F6zvJ6ro26wfAXRiuud4DhlLIPNxaMNB1CkU54Anyc5HV1lUjJTsVdnO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZCXlBqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B71E606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZCXlBqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA741F000D9;
	Mon, 28 Dec 2026 19:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484563;
	bh=MWy2YBaaFeSZkkWYqEoq+jXxmzimGGT0cJ5yVrw88xw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EZCXlBqfKSwEun6tFwtlHXJ9wZQhcGWfw0Q3Msdi2uL63W+wGgNuSjlUhkYoHYSDD
	 o8KsmThgHEPjBs+101rQIe8ZPSbvge05kGJwkp4PGmxDC9vToyhQK20CBidjzeMu4g
	 oOeglZFZAomrdI46pCXB2Z6+pWTrDIFR9b2D4vwjFNiHvAoe+kuROKW5w4wmxn/SHs
	 kYlei9xGiaR5E5WDBvvpvUmKTprY8aAibhQyC++qExoyppZHXUqdeQGrDa5SgzvvBY
	 FaKk02wmR+xZEN4s1jziLElTIoGh12jvT6DRbDMb64sYETG2p86HuqkKplxs92LNIj
	 eZtA85pw4lS1w==
Message-ID: <sashiko-outbox-290724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 1/4] mptcp: grow rcvbuf before dropping data
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-1-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
 <20261228-mptcp-rcv-small-skbs-v1-1-1975cdfb2435@kernel.org>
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
Date: Mon, 28 Dec 2026 19:02:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mptcp: mptcp_clamp_window() desynchronizes subflows and defeats
  autotuning
- [Medium] mptcp: mptcp_clamp_window() race with MSG_ERRQUEUE can shrink
  sk_rcvbuf
--

commit 23fb422eb1ae49c4aa38b74bc3e26b79595827ad
Author: Pierre-Yves Le Borgne <pylaterreur@gmail.com>

mptcp: grow rcvbuf before dropping data

This commit adds mptcp_clamp_window() to raise sk->sk_rcvbuf up to
sysctl_tcp_rmem[2] when sk_rmem_alloc exceeds sk_rcvbuf, before falling
back to out-of-order queue pruning or dropping incoming skbs.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index abaacbfbf07ca..d449ff02a7dca 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -297,9 +298,25 @@ static bool mptcp_can_ingest(const struct sock *sk)
>  	       __mptcp_check_fallback(mptcp_sk(sk));
>  }
> =20
> +/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked b=
y TCP */
> +static void mptcp_clamp_window(struct sock *sk)
> +{
> +	int rmem2 =3D READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]);
> +
> +	if (sk->sk_rcvbuf < rmem2 &&
> +	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
> +	    !tcp_under_memory_pressure(sk) &&
> +	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
> +		WRITE_ONCE(sk->sk_rcvbuf, min(sk_rmem_alloc_get(sk), rmem2));
> +}

[Severity: High]
Can raising sk->sk_rcvbuf here without updating the subflows permanently
defeat receive-buffer autotuning?

Subflows do not run tcp_rcv_space_adjust(); their receive buffers and
tp->window_clamp only grow when mptcp_rcv_space_adjust() gets true from
mptcp_rcvbuf_grow() and calls tcp_rcvbuf_grow() on each subflow.  Newly
joined subflows also skip __mptcp_subflow_set_rcvbuf() in
mptcp_sockopt_sync_locked() because SOCK_RCVBUF_LOCK is not set.

If mptcp_clamp_window() raises sk->sk_rcvbuf to sysctl_tcp_rmem[2],
mptcp_rcvbuf_grow() can never satisfy rcvbuf > sk->sk_rcvbuf and returns
false for the rest of the connection, so tcp_rcvbuf_grow() is never
called again.

Even at an intermediate sk->sk_rcvbuf, __tcp_select_window() caps each
subflow's advertised window at its untouched tp->window_clamp.  When bulk
traffic resumes, copied per RTT stays bounded by that window_clamp.

If the resulting rcvbuf does not exceed the inflated sk->sk_rcvbuf,
mptcp_rcvbuf_grow() still updates msk->rcvq_space.space while returning
false, after which mptcp_rcv_space_adjust() permanently short-circuits.

The subflow windows then remain frozen near their initial window_clamp,
capping bulk throughput for the rest of the connection.

>  static bool mptcp_try_rmem_schedule(struct sock *sk, const struct sk_buf=
f *skb)
>  {
>  	if (!mptcp_can_ingest(sk)) {
> +		mptcp_clamp_window(sk);
> +		if (mptcp_can_ingest(sk))
> +			return true;
> +
>  		mptcp_prune_ofo_queue(sk, skb);
>  		return mptcp_can_ingest(sk);
>  	}

[Severity: Medium]
Can a concurrent MSG_ERRQUEUE drain cause mptcp_clamp_window() to shrink
sk->sk_rcvbuf?

With SO_TIMESTAMPING enabled, __mptcp_subflow_splice_errqueue() queues
timestamp skbs onto sk->sk_error_queue via sock_queue_err_skb(), which
charges them to sk->sk_rmem_alloc.  mptcp_recvmsg(MSG_ERRQUEUE) calls
inet_recv_error() without taking lock_sock(sk) or mptcp_data_lock(sk).

CPU0                               CPU1
mptcp_try_rmem_schedule()
  !mptcp_can_ingest(sk)
    /* rmem_alloc > sk_rcvbuf */
                                   mptcp_recvmsg(MSG_ERRQUEUE)
                                     inet_recv_error()
                                       consume_skb() -> sock_rmem_free()
                                         /* rmem_alloc < sk_rcvbuf */
  mptcp_clamp_window(sk)
    WRITE_ONCE(sk->sk_rcvbuf, ...) <-- shrinks sk_rcvbuf

Because mptcp_clamp_window() re-reads sk_rmem_alloc_get(sk) without
checking that it still exceeds sk->sk_rcvbuf, this race can shrink
sk->sk_rcvbuf (even below SOCK_MIN_RCVBUF), collapsing the receive window
and causing subsequent sock_queue_err_skb() calls to fail with -ENOMEM.

Clamping the re-read value with clamp(rmem, sk->sk_rcvbuf, rmem2) or only
updating sk->sk_rcvbuf when rmem > sk->sk_rcvbuf would avoid shrinking
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-rcv-=
small-skbs-v1-0-1975cdfb2435@kernel.org?part=3D1
