Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485712;
	b=dOvGLSLqOeMkxAX3EMNEWm8fyLII4k8T5uUZqsPIVjYT9SWTiQc76LD55yDc5gP7Hhoj
	 0ZhLep8RMQYwoj9EDm4Gw3E9moTYjwoGGulss+Y9KMZU7yMiB/7PxFn0ha9FW8tZTsHEa
	 vYZB4qu1xSZcv+GW+ejY3Dxf2G/3bc1RzarM7Uf5X2ENJwPaL/ypfzN9ZXp6QZzdF3L87
	 8khRWcBxDTbTvk+Ox7bR/H+IyuusoUcCUe00GK9vfhJ1f5RhBHG8oa5MKHtipQNLOrOZQ
	 Ocs5lin1HX3v5u+WsPSJhIMqSkN5EH4xB0rIZvkdjqwUZ8fbuuY8mAyO8/0taZ59opg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VVM75Bii3GF7X0pg+OIbu2fNUHIhFn/nLMlatQeTBmc=;
	b=PYDHOKJqoZIvhP06KmhFaQfAA+A4EpY589LrIXpf2V6VVRen3mRFdHSKvshbnAbe+rPt
	 1o4JPQMCpFqG1uXgD14Q4oAcRxcvEYwqXsTJTEmr6+KdBLLOg4mPz2w8kXh50Ry+ZQhHw
	 uXPSPdt0wKWE7Eax3GUjzYCfSVk4w38kWg+wj83c5YVZ7u/KjzsjLDrAQVFYzcyoI6C2A
	 3+zhM/Wor34KbbOPEKs5kkXLFxz/lFXe2Kx6OZWQTmuTcfGEjLSfkZ38J5dFvZ4siU6W7
	 VZ9EEqcwrb4UcKbwnHrw81Xdpz4YrJVswVxca7fNtxNaNEyfMIQMD8Yc3c/1v5GqRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCammigY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B171D606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCammigY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCE81F000DA;
	Mon, 28 Dec 2026 19:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485712;
	bh=VVM75Bii3GF7X0pg+OIbu2fNUHIhFn/nLMlatQeTBmc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VCammigYTUlxU/jeLG096yUuPlHq0/s+t8csOW6H0/MSm9DKDlFuTpC+0WhUjgTA0
	 75Lqyul4e8iv+YnOtSoxTxXgcaIJ0tE9hHceYVo4KYoDtH1/SyjJNERF3OUdRoqLDe
	 gEnB9CKl7XIZbHApMEOLHaCdiJGJe57dFz8vV5dKDIcCYKY1K+tw/Kj6LeKI5ZNUOB
	 7jUCWZrr/TNRm6lvovL48LifUXpO2NRWpppMBFj8oUE5cXsHELlzpk4uI4J6ruFTNQ
	 B5nOtBquZVPA1XV9ImyL+XcNLVcIRpxc5NQc9rFSpGNdFbzitsQNJEk/W/hj2QIBLv
	 WV3fEXV+fpsrA==
Message-ID: <sashiko-outbox-290754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 3/4] mptcp: fix SO_RCVLOWAT hangs with small
 skbs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-3-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
 <20261228-mptcp-rcv-small-skbs-v1-3-1975cdfb2435@kernel.org>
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
Date: Mon, 28 Dec 2026 19:21:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_epollin_ready() misses closed initial window
  before first DSS ACK
- [Medium] mptcp: mptcp_epollin_ready() misses rcv_wscale zero-window
  and sub-MSS stalls
--

commit 1ae6cb16f57f2701779f4d2abe2d8298a9dfabfa
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: fix SO_RCVLOWAT hangs with small skbs

This commit updates mptcp_epollin_ready() to also wake up readers when
tcp_rmem_pressure() is true or when msk->ack_seq equals msk->rcv_wnd_sent.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 0c41ebb0e402a..beab71c957a4b 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -911,16 +911,15 @@ static inline u64 mptcp_data_avail(const struct mpt=
cp_sock *msk)
> =20
>  static inline bool mptcp_epollin_ready(const struct sock *sk)
>  {
> -	u64 data_avail =3D mptcp_data_avail(mptcp_sk(sk));
> +	const struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	u64 data_avail =3D mptcp_data_avail(msk);
> =20
>  	if (!data_avail)
>  		return false;
> =20
> -	/* mptcp doesn't have to deal with small skbs in the receive queue,
> -	 * as it can always coalesce them
> -	 */
> -	return (data_avail >=3D sk->sk_rcvlowat) ||
> -		tcp_under_memory_pressure(sk);
> +	/* Or no more data can come: buffer almost full, or closed window */
> +	return data_avail >=3D sk->sk_rcvlowat || tcp_rmem_pressure(sk) ||
> +	       READ_ONCE(msk->ack_seq) =3D=3D atomic64_read(&msk->rcv_wnd_sent);
>  }

[Severity: Medium]
Can the exact equality check on msk->ack_seq and msk->rcv_wnd_sent miss a
closed window on the initial data flight before the first DSS ACK is sent?

subflow_set_remote_key() initializes both msk->ack_seq and msk->rcv_wnd_sent
to subflow->iasn, without accounting for the initial TCP window advertised
in SYN or SYN-ACK.  Because mptcp_set_rwin() is only called for DSS packets
and not MPC handshake packets, msk->rcv_wnd_sent stays at subflow->iasn.

When initial peer data arrives, tcp_rcv_established() runs tcp_data_queue()
before tcp_ack_snd_check().  mptcp_data_ready() advances msk->ack_seq past
msk->rcv_wnd_sent, so mptcp_epollin_ready() sees ack_seq > rcv_wnd_sent and
skips sk->sk_data_ready(sk) when tcp_rmem_pressure(sk) is false.

tcp_ack_snd_check() then calls mptcp_set_rwin(), which updates
msk->rcv_wnd_sent to ack_seq and advertises a zero window if the initial
window is full (for example with a small SO_RCVBUF), without waking the
reader.  The peer stops sending while the SO_RCVLOWAT reader hangs.

[Severity: Medium]
Does exact byte equality also miss a zero wire window caused by rcv_wscale
truncation, as well as sub-MSS remaining windows?

In mptcp_set_rwin(), the raise_win path keeps msk->rcv_wnd_sent ahead of
msk->ack_seq and shifts new_win right by tp->rx_opt.rcv_wscale without
rounding up.  When 0 < rcv_wnd_sent - ack_seq < (1 << rcv_wscale),
th->window is 0 on the wire while msk->ack_seq !=3D msk->rcv_wnd_sent.

mptcp_epollin_ready() then returns false if tcp_rmem_pressure(sk) is not
set, leaving the peer in exponential zero-window probe backoff and stalling
the SO_RCVLOWAT reader.

Even with a non-zero wire window (for example when tcp_select_window()
aligns cur_win up to 1 << rcv_wscale), a peer with MSS-sized segments stops
sending in tcp_write_xmit() once the remaining window drops below mss_now,
which exact equality misses unlike TCP's check against icsk_ack.rcv_mss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-rcv-=
small-skbs-v1-0-1975cdfb2435@kernel.org?part=3D3
