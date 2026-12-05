Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510426;
	b=YZNQmT0hzN/NZL9jgOVr1j7PfBGBiRnaHCFbj9kY9yqWcpG4UZXXI3c8xFDLmNYMm1z5
	 tjqMX2/kqgnk0+NyPxgYSgurGQFEC4HJxLNurz2xkPMo8irzd/H3XcwWqHzkmE+0IITxi
	 lHifBXHvADI6oPXnInpCQMYRVCuhZSv4w/FTj2zG9cBTMSeVznEnpopEg/47/JJ79PGjU
	 WLpQedBWo+UH+BYVNOFxXNGUHzJ2qB9HmnAZsd6P1RwFU1iGPIwjsHNPckMcDzTPniyOd
	 q4XQcRXQRwhuKYZN25QQHKpPphxU9lTKRrTxy4F5MbzX7KswMsr4aJ+Y55y3smq9pqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mdizISVmG5WSJGxA37P+Z3YSMa8lAJrtGiI3phAbeCc=;
	b=5GMwcZtYpd4r6aeMTb3qUnz0iFr/46pUiKYbC/lDcyAxhHm/Kdkc1tlSsYZPkWGUDSj8
	 +JovR23bw+/KiRSDKomih3saOFhKUZuA32TbumDTi3Nse2QupijdLpsKWXxYNTw8nkzD+
	 PYQSUXBajVr36FdntvWRuERO6NGVwR38e+uXNG51QGJ9Yv+ynqUajmxyjsnK+RMAs4Nyx
	 cdL+bKWiUeW6vXC/+L67/s95m58oQhj6OclXmG3nvgo7fSqrfoeZVaRS4YSLM6ohhZOqX
	 55L2R7hRCV9cffAIjwuVrpnW8KP60ttctVp0f8p62TekBq1oC1egc7t0B3LQXLMRhBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU1ZmjRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D243606A332
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 22:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU1ZmjRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9551F0092B;
	Sat,  5 Dec 2026 22:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796510425;
	bh=mdizISVmG5WSJGxA37P+Z3YSMa8lAJrtGiI3phAbeCc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oU1ZmjRGsuzL7Nl/RbLMR/IRbdypTu903DcjALuklCOfe8L3V043URywpI5Nse5SH
	 UG4VySO56gZ5v9RmGHqWTUvImDo26Hm0hg4IEDxqUaxyWXTez93Hy4qGKQmbHA5iLB
	 j16KW3EJopWZ6lrN3Zsmc5bSqTJzTM6PbAbMO08M2NkPfEXrwi4zab0iSOZ24jAJzI
	 SJkytXDbX3MWuRnVcW3bNBcMfQj3NdmndZj5nr3noSj3TOeNhVLfUN8UQJNdcwvjpw
	 fnhFirkFcFDM1jMpAMYVDDD0ycvZt+m3sRCOrvCb7Je3/Vg+DNJoiKhzMqgwTLbI6J
	 9+ljCwUqFDazg==
Message-ID: <sashiko-outbox-251968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v8] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn>
References: <29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 22:40:25 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_inq_hint() reports INQ=3D1 before SOCK_DONE
  causing recvmsg EAGAIN
- [Low] mptcp: unused u64 *seq parameter in static helper
  mptcp_pending_eof()
--

commit 2e71023ce38283df6ab91e55af965d48b4b59289
Author: Geliang Tang <geliang@kernel.org>

mptcp: count the DATA_FIN in mptcp_inq_hint

This commit updates mptcp_inq_hint() to count a pending DATA_FIN in
TCP_CM_INQ even while payload is still queued, introducing
mptcp_check_fin_eof() and mptcp_pending_eof().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..09380154ee55b 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -588,6 +588,22 @@ static bool mptcp_pending_data_fin(struct sock *sk, =
u64 *seq)
>  	return false;
>  }
> =20
> +static bool mptcp_check_fin_eof(const struct mptcp_sock *msk)
> +{
> +	return !__mptcp_check_fallback(msk) ||
> +	       (msk->first && sock_flag(msk->first, SOCK_DONE));
> +}
> +
> +static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
> +{
> +	const struct mptcp_sock *msk =3D mptcp_sk(sk);
> +
> +	if (!mptcp_pending_data_fin(sk, seq))
> +		return false;
> +
> +	return mptcp_check_fin_eof(msk);
> +}

[Severity: Low]
Is the seq parameter of mptcp_pending_eof() needed?

The only caller is mptcp_inq_hint(), which passes NULL.  Passing seq to
mptcp_pending_data_fin() before mptcp_check_fin_eof() would also write
*seq even when mptcp_pending_eof() returns false.

Dropping the parameter and calling mptcp_pending_data_fin(sk, NULL)
directly avoids this.

[ ... ]

> @@ -2480,22 +2495,15 @@ static bool mptcp_move_skbs(struct sock *sk)
>  static unsigned int mptcp_inq_hint(const struct sock *sk)
>  {
>  	const struct mptcp_sock *msk =3D mptcp_sk(sk);
> -	const struct sk_buff *skb;
> -
> -	skb =3D skb_peek(&sk->sk_receive_queue);
> -	if (skb) {
> -		u64 hint_val =3D mptcp_data_avail(msk);
> +	u64 hint_val =3D mptcp_data_avail(msk);
> =20
> -		if (hint_val >=3D INT_MAX)
> -			return INT_MAX;
> -
> -		return (unsigned int)hint_val;
> -	}
> +	if (hint_val >=3D INT_MAX)
> +		return INT_MAX;
> =20
> -	if (sock_flag(sk, SOCK_DONE))
> -		return 1;
> +	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
> +		hint_val +=3D 1;
> =20
> -	return 0;
> +	return (unsigned int)hint_val;
>  }

[Severity: Medium]
Can mptcp_inq_hint() now advertise TCP_CM_INQ =3D 1 on an empty receive
queue before SOCK_DONE or RCV_SHUTDOWN is set, causing a non-blocking
recvmsg() to return -EAGAIN instead of EOF?

When payload and a DATA_FIN arrive in softirq while the socket is not
owned by userspace, move_skbs_to_msk() queues the payload directly on
sk_receive_queue and defers mptcp_check_data_fin() to mptcp_worker().
If userspace drains the queue before the worker runs, msk->backlog_list
is empty so mptcp_recvmsg() skips mptcp_move_skbs():

<softirq>                        userspace
mptcp_data_ready()
  move_skbs_to_msk()
    enqueue on sk_receive_queue
    mptcp_schedule_work(sk)
                                 mptcp_recvmsg()
                                   drains sk_receive_queue (avail =3D=3D 0)
                                   backlog_list empty, skips move_skbs
                                   mptcp_inq_hint() -> returns 1
                                 recvmsg(MSG_DONTWAIT)
                                   SOCK_DONE & RCV_SHUTDOWN still unset
                                   returns -EAGAIN  <-- expected 0 (EOF)

Because TCP_CM_INQ =3D 1 tells a TCP_INQ reader to issue another read for
EOF without polling, this causes a spurious -EAGAIN until mptcp_worker()
runs.  Calling mptcp_check_data_fin(sk) under lock_sock(sk) in
mptcp_recvmsg() would set SOCK_DONE and RCV_SHUTDOWN synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/29b6798cd39edaab5dc=
d58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn?part=3D1
