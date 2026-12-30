Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622952;
	b=wOtOei1V/ulwYalHjha9sEQhVOVljhCtZFDJfXVi41qPztYO82oQHVWuh1jM7rJokBXn
	 sos+FLOIAv/jRG8Hd5HgXlerjiYzbawvdB0cP8I/9hLL68+tbC3dxtCsQbwL2kYjCthZT
	 RZTcXHC9qW5VDFNBCJ8nW1U06S6rlITC4NxKb2W++qUkyHfyBg5D0FMAEXWjD8H+Vmi7d
	 RVY4DjBYQZIKMWsqAUZaIWKU6t51ZayuN6pofjnH1sNZzJbQkrRBchCvKMZiuF/Aj/1KL
	 IYVeKoJTWc31NBzt7Ensaa1Q9ETYxTZIYOZfQQrekwQeWhmr00TTVlSPL5Mq0NYj83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=za7Fik97Em401+s6eomy36ll2xgG374CCOXwXMRg+y8=;
	b=1AtHq535AuZvMsRggW2ubHeapKJ44YT1tqNAP/3Glzs1mcVcv9JjptC0I3K1KyDYk1Db
	 qlyUEHrVWXTALhQrKzY021RwiCoCx/0rvtyGq9s21ZBZPPEOyHKCySN/BCoAsP7ac3HZV
	 p14/MC2xsFKX4FTHoaNkHeokIPyAI8Vm5g1YhnOe4sOWX5NliQhrrd9/5CdTh5S4HWoh8
	 SeVc4Do4CYwu3RYmR7h+5xqMRJ8m0uLrjaum/UsX0s76ElvQfTs/LuFDIL95u6ir2LCgb
	 t0dxPyhi3eXilyn0J4ikZe35q7OGlK4w2FDop7WOP8gKxJyD4oHngxMjx2XStPhwbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYuPR6e1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DF1606A68B
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYuPR6e1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0C21F000DD;
	Wed, 30 Dec 2026 09:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622952;
	bh=za7Fik97Em401+s6eomy36ll2xgG374CCOXwXMRg+y8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nYuPR6e16TpMqhRevm8UWnBxwNym/vibzQTGbOiRuBTGYDimRRTvUFKK8qWesVZ35
	 4W8rK0NF5WlIB6MK8YTzBaMb/3JhYs2S3yAHS3KApD23JR+W4c/ZCzSR3Idxnay3cl
	 PiEIg5JTART4qcwnLoexoHYYmX10vwF1YJE60tPkt+jnO7y7EeRM59G3OaU3g0qnvw
	 5ff4yIcdnezUPc0eXSCgOt37ixRkC/lQ9DSijB+b4t7vK9d8pGnNi7i8+c/97hP1+f
	 JdQjwznYmejwVLFP/fi4ZaadQs29I6X9EKo60tCgAfqqNzHSV9XdBUq+jOqX6ULepJ
	 gWLyeOCpcLKLg==
Message-ID: <sashiko-outbox-292603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v2 1/8] mptcp: grow rcvbuf before dropping
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-1-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
 <20261230-mptcp-rcv-small-skbs-v2-1-13c35b87e269@kernel.org>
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
Date: Wed, 30 Dec 2026 09:29:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_clamp_window() defeats fast-path check in
  mptcp_cleanup_rbuf()
--

commit bae525752c969608a7bd696696044a3ebb73e5d7
Author: Pierre-Yves Le Borgne <pylaterreur@gmail.com>

mptcp: grow rcvbuf before dropping data

This commit adds mptcp_clamp_window() to raise sk->sk_rcvbuf up to
sk_rmem_alloc (capped at tcp_rmem[2]) before pruning out-of-order data or
dropping incoming skbs, and updates mptcp_rcvbuf_grow() so subflow receive
buffers still follow autotuning even when sk->sk_rcvbuf is already large
enough.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index af757fec53a27..bc24c6354e2b3 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -297,9 +297,26 @@ static bool mptcp_can_ingest(const struct sock *sk)
>  	       __mptcp_check_fallback(mptcp_sk(sk));
>  }
> =20
> +/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked b=
y TCP */
> +static void mptcp_clamp_window(struct sock *sk)
> +{
> +	int rmem =3D min(sk_rmem_alloc_get(sk),
> +		       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
> +
> +	if (sk->sk_rcvbuf < rmem &&
> +	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
> +	    !tcp_under_memory_pressure(sk) &&
> +	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
> +		WRITE_ONCE(sk->sk_rcvbuf, rmem);
> +}

[Severity: Medium]
Can raising sk->sk_rcvbuf here without updating subflow tp->window_clamp
defeat the fast-path check in mptcp_cleanup_rbuf()?

Once small skbs grow sk->sk_rcvbuf to at least twice ssk->sk_rcvbuf and
the reader drains the queue, __mptcp_space(sk) reflects the larger
sk->sk_rcvbuf.  Meanwhile, msk->old_wspace tracks tp->rcv_wnd, which
stays capped by tp->window_clamp in __tcp_select_window().

net/mptcp/protocol.c:mptcp_cleanup_rbuf() {
	...
	cleanup =3D (space > 0) && (space >=3D (old_space << 1)) && copied;
	rx_empty =3D !sk_rmem_alloc_get(sk) && copied;

	mptcp_for_each_subflow(msk, subflow) {
		struct sock *ssk =3D mptcp_subflow_tcp_sock(subflow);

		if (cleanup || mptcp_subflow_could_cleanup(ssk, rx_empty))
			mptcp_subflow_cleanup_rbuf(ssk, copied);
	}
}

With space >=3D (old_space << 1) stuck true, every mptcp_recvmsg() with
copied > 0 disables bottom halves and takes lock_sock_fast(ssk) on every
subflow, even though __tcp_cleanup_rbuf() sends no ACK once tp->rcv_wnd
is near tp->window_clamp.

On small-record or moderate-rate streams where autotuning never lifts
tp->window_clamp above space / 2, this per-subflow locking and softirq
contention persists indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rcv-=
small-skbs-v2-0-13c35b87e269@kernel.org?part=3D1
