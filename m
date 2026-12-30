Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622842;
	b=ui/mg9uwjRuanD+Dokkcg1IK5NPIiKPFbQn67F4MvVLYODH7NK6GEGM7I7WFLHNwkzhi
	 4GZt+UGyss+jO+rCEGiPYfMJk0EXWDVWR+YMJf3TMydqm6TKxhONz++iI5p06tSqOHB0a
	 YYOmW/0E2wJe96MttwpI+CBdAvWY64JLfZcMSEnK8GRUmL/tyW4yogcNGmbk7z8hMoFOm
	 N2NssUh7xImWwycJcnqMWwNO0yA27/B2nA7WChvbDbUKn/xScEJLHGesE/Crt/WvH1MAc
	 IsFrlyA9+6Ne2M5qVDuX23CSY5EbAt2xmCc3h/AHAHNqweamG+h3A6VcRZWV9+Sa1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BeKj6RTbLaqdR7LF86N/rx4KdcowQA8psCGD3SzfaVM=;
	b=Xuj8YBobSY80qrz0t6T0qhUUvea7fSDaXWBzB8bxzgWjD2uQzCIpQDDeWbiDKOYo1QNt
	 PtUIk3ulR+Xw9fWcMrWTbygm+yWQvE86BCc39ItyK2Tgs78To9GP5ucsY1Af3oLHvkDub
	 TjpIlSfPOTpNTKD6DnW9zixXCOOC9SXgHXlADodN5F4Tg02uqoFiOgIAnAKkmgY7SZ9LW
	 a6+rB2fHfWI/JwdlzedW6eboL+i7ADReauT+eMAO/XVr6ciaIA2OzscU/I9Gtrkeg4jqG
	 OcABKwPTNnhwSFd5U4wFio2rUeBdOz57PaRDIZgPtjr1Yso4yGUPgb6QViXBADXx9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMNOLSpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A16606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMNOLSpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FAF1F000D9;
	Wed, 30 Dec 2026 09:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622842;
	bh=BeKj6RTbLaqdR7LF86N/rx4KdcowQA8psCGD3SzfaVM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YMNOLSpWMsP4IoypyVvo7TUBHV/RlfzOIllZO96FWH1mHoJJ+D8+nLSq7Qjlf3VA5
	 ecTPdH3uvTtqThrC1HuhOuOMxCWehgHMkNMR3XN/Ly/bPQtIme9kU3vuhpgoCJODxs
	 8JwcpvTZ7ViQVnEXZ7pmX/RHPBpETJ7w1U2K5nZ8QF2TEZMxkKwhP6hLFw8freNl6h
	 0vl+trYD5MG4D/ziOHwHXqZW/7vFTHe/zjMI2JZMtUfu8jeaTHd11hzo1oYLtWpTOp
	 N4s8XJ5TeWey4jhcbnSl/TCOE1uIHlo1eNYtP1P8hWCSRocPpPJXluMamWMavijFoR
	 MlIt/La/ZsbZg==
Message-ID: <sashiko-outbox-292592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v2 5/8] mptcp: propagate rcvbuf to
 new subflows
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-5-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
 <20261230-mptcp-rcv-small-skbs-v2-5-13c35b87e269@kernel.org>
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
Date: Wed, 30 Dec 2026 09:27:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_subflow_joined() clobbers non-wscale
  window_clamp
--

commit 05a93ec3cc0c07700f3205acce4cef2197b37670
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: propagate rcvbuf to new subflows

This commit propagates the MPTCP socket receive buffer size to newly
joined subflows in mptcp_subflow_joined() when the MPTCP receive buffer
is larger and the subflow receive buffer is not locked by userspace.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b131777aa5dcb..c14a664087db8 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1122,6 +1122,8 @@ void mptcp_data_ready(struct sock *sk, struct sock =
*ssk)
> =20
>  static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ss=
k)
>  {
> +	int rcvbuf =3D READ_ONCE(((struct sock *)msk)->sk_rcvbuf);
> +
>  	/* some data can already be mapped if the join has been deferred */
>  	if (!mptcp_subflow_ctx(ssk)->map_valid)
>  		mptcp_subflow_ctx(ssk)->map_seq =3D READ_ONCE(msk->ack_seq);
> @@ -1129,6 +1131,12 @@ static void mptcp_subflow_joined(struct mptcp_sock=
 *msk, struct sock *ssk)
>  	/* an active join is added once fully established, see options.c */
>  	if (!mptcp_subflow_ctx(ssk)->request_join)
>  		set_bit(MPTCP_JOINED, &msk->flags);
> +	/* else, not updated until the msk rcvbuf grows again */
> +	if (rcvbuf > ssk->sk_rcvbuf &&
> +	    !(ssk->sk_userlocks & SOCK_RCVBUF_LOCK)) {
> +		WRITE_ONCE(ssk->sk_rcvbuf, rcvbuf);
> +		tcp_set_rcvbuf(ssk, rcvbuf);
> +	}

[Severity: Medium]
Can tcp_set_rcvbuf() overwrite the 65535-byte window_clamp cap on a
joining subflow that did not negotiate TCP Window Scale?

On passive join (tcp_create_openreq_child()) and active join
(tcp_rcv_synsent_state_process()), TCP caps tp->window_clamp to 65535U
when !tp->rx_opt.wscale_ok right before mptcp_subflow_joined() runs.

Because tcp_set_rcvbuf() -> tcp_set_window_clamp() does not cap
new_window_clamp to 65535U << tp->rx_opt.rcv_wscale, tp->window_clamp
is raised to roughly rcvbuf / 2 once msk->sk_rcvbuf has auto-tuned.

As data arrives, tcp_select_window() updates tp->rcv_wnd and
tp->rcv_mwnd_seq to that inflated window before clamping the wire window
to 65535U, and refuses to shrink tp->rcv_wnd when !rcv_wscale.

When the receive buffer fills, the subflow then keeps advertising a
65535-byte window instead of a zero window until packets drop.
tcp_sequence() also accepts segments well beyond the 65535-byte wire
window, weakening RFC 5961 validation.

Enforcing the 65535U << tp->rx_opt.rcv_wscale ceiling in
tcp_set_window_clamp() (and similar TCP window_clamp updates) would
prevent clobbering the non-wscale limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rcv-=
small-skbs-v2-0-13c35b87e269@kernel.org?part=3D5
