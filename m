Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045268;
	b=kgS8maLAH3d93NN/REfVqIDw/SWGJdtue6N5psN2GjlBpWIie3ttQl3lk3yB4WEWwBMX
	 +fYibOkGz+Txy6WNmBe9vl71cXgMcBzbnHVsXD9oRvjuXLVoqImpuL8ZoDi28G+T9W1fR
	 GSKsSEZMBPu/UpTOO158lefbVAyfd3Mx0xE3NTiXCCH7y+JuEzz27mNej59NaansZo6x7
	 97svfLcipExc4Yvoee41CuZ+QjO3kFFNILmQv82FU+ieIP5u1L5euoIfnaqrb0p+Spk8t
	 dC/shOK+AdKAUahILqsRouRhXIeShVUdnmy6qGj9t7QoiBrBnjqgZgTgkDSLcLFvAGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C0FU/no5UtFwDmZ4CcqWxZT7w7tEVH1v55JYrD2pBbw=;
	b=tT6cQp1Od0fRNrY8YvCmxn29MudGE3PZcZHl83jJyD4+U3Ea/jbWFYd0KoI8Jkblr0lC
	 /rP+XFSF1jtqxoWmsXzd52VhIGiwNG8tBEuqq9qFznHS2zw2X4ipQlMK+jD0eMUWydqy+
	 Hq786HRe2NtnK8g0btJI9suJD/Laz3TmIsK/idrvQSsqtuIgFQkzFpXMYMkpfjM6NGzf7
	 KGnxO7qCOdrWvSycs3hnGaZqYNBZE+jxitYyH3tAmwY9Fj8h6RPwybvS5GMz+eUwhPpYq
	 v6kIlSeDBBJpRgbDY2H02Q5eG/EOS1bviwvw44ejfiv1MRin2BAvIS7epn8piXnxKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGxUifGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556FD606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 17:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGxUifGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208B41F000D9;
	Wed, 23 Dec 2026 17:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045268;
	bh=C0FU/no5UtFwDmZ4CcqWxZT7w7tEVH1v55JYrD2pBbw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nGxUifGO+ILuPKiJNWGOPPZN4/ZhlI+LX+vd601k+3ldzYM/5DCXQYAD36pfRnT5W
	 f18P9dUa7i6zOL2CZ7norNlLChGChExLzoXL+oegCLQLxf38lghKWnIym7TlM5I1my
	 WKF3gkXGZlNZrKSc71iXEPKEWuDb/qvqhP/Pkg+oJaOA9DAULb1hXPexGfp4w0POM8
	 jfimL82duhYCsxYjObGpCfSoWhCuvJUTsFES1cbcMLP/uzoeZlRYris/xO1DM+HRxZ
	 gO/vtvCpialqMC86TZsq7xyjZVQHGJJCJa9OHyVrJ3mFqE8ZWKvwHBTW2LG0vD/Uwo
	 eJHQAZYeT2xEQ==
Message-ID: <sashiko-outbox-286444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v2 11/16] mptcp: don't pass unmapped data
 before a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-11-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
 <20261223-mptcp-cmason-fixes-extract1-v2-11-92406df01764@kernel.org>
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
Date: Wed, 23 Dec 2026 17:01:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: __mptcp_move_skbs_from_subflow() drains TCP_CLOSE subflow
  after reset
--

commit c6e8492229a91f75cc90794e540b4c4def8660a8
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't pass unmapped data before a reset

This commit attempts fallback before moving an skb whose length exceeds the
remaining DSS mapping, and drops the skb instead of passing it to the MPTCP
socket when the subflow is reset.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index db4f31f8ffed2..af757fec53a27 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -843,6 +844,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mp=
tcp_sock *msk,
>  			size_t len =3D skb->len - offset;
> =20
>  			mptcp_init_skb(ssk, skb, offset, len);
> +			seq +=3D len;
> +
> +			if (unlikely(map_remaining < len)) {
> +				bool ooo =3D own_msk &&
> +					   after64(MPTCP_SKB_CB(skb)->map_seq,
> +						   msk->ack_seq);
> +
> +				DEBUG_NET_WARN_ON_ONCE(1);
> +				mptcp_dss_corruption(msk, ssk, ooo);
> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);
> +					goto next;
> +				}
> +			}

[ ... ]

> +next:
>  		WRITE_ONCE(tp->copied_seq, seq);
>  		more_data_avail =3D mptcp_subflow_data_available(ssk);

[Severity: Low]
Can jumping to next: after a failed fallback keep draining
ssk->sk_receive_queue when ssk is already in TCP_CLOSE?

mptcp_subflow_reset() returns early when ssk->sk_state =3D=3D TCP_CLOSE wit=
hout
setting subflow->resetting or purging ssk->sk_receive_queue.  This state is
reachable when mptcp_shutdown_subflows() moves ssk to TCP_FIN_WAIT1 or
TCP_FIN_WAIT2 without setting subflow->closing.

If an out-of-order FIN segment is followed by an in-order segment with
map_remaining < len, tcp_ofo_queue() -> tcp_fin() -> tcp_done() transitions
ssk to TCP_CLOSE and calls subflow_state_change() -> mptcp_data_ready() with
both skbs still on ssk->sk_receive_queue.

Because the first skb is dropped before reaching msk->out_of_order_queue,
continuing onto the second skb lets subflow_check_data_avail() fall back to
TCP on a missing or invalid DSS option after the reset, and deliver the sec=
ond
skb to sk->sk_receive_queue before mptcp_recvmsg() checks SOCK_DONE.

Purging ssk->sk_receive_queue and breaking out of the loop instead of jumpi=
ng
to next: would avoid processing remaining segments after a reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mptcp-cmas=
on-fixes-extract1-v2-0-92406df01764@kernel.org?part=3D11
