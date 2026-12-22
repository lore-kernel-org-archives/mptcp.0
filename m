Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944580;
	b=gjpvPORTJ7g3oEKyRwlj3t8gtK6n8p1GKJWku/zk5lquT6VLz0inE/shvqwCkRFWgHUC
	 BHhjh29rLTO5WY1Vxjn+Pi0vcz3SlRHdGgsljwZqRkOs6UWgAuwd4K2ovMai158FyZob2
	 YyQkushjod3jhTn1+Ig8eavyzHt885bWu7eNSMegO7Ut/bDbhydkoa2tougDj4c9bhV1M
	 mLiuxbaJk/eYWLMGDhre65/v49EDsVXdYeSgWSrTDKXG1HSdJMUI7OoDrtVVV/0kt1IfB
	 M3rPdxJoXHWVaYlCuRwXfuSdF+lOf6CeR9Vsum7S7aYa6RHOpHomY/A6/rsuJ64IAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6q+all7+wn/Fomj2jSuTCotQLkX5kY1Sr9BYXH1P7Os=;
	b=o9ClYZ5kEVN953/UQjJWvpnnqdWMo9YsKqXC6I43z0H+I3jtWGqCbaJUrmYfle9608oP
	 mDc9xl+fpBYGj4zDzHi8239Jl3gPzcXBF2lfUP/21Bx4r4KE47gpdbj0UmlxuHJKHfkZe
	 vxc+czK06zYTA9/0Law+efdtEehUnheKkwDdOYiSYWmjtXIEYhbWqKbj5ZN8+UzhbGDWd
	 w7i8d/+pEkqdphzPOg0AGs7Vg9Hoh65evC986pogaVFXl62p/Kca2d9W9Mwh7qhsMA1nb
	 vQJCK8+/9lmTkq9UF7S74hDEtTnOUGB9Pztqdue6/gC52jL49vdbwgbb90iZ4OUVCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoPG8OZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51CD606A684
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoPG8OZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56E831F000DA;
	Tue, 22 Dec 2026 13:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944580;
	bh=6q+all7+wn/Fomj2jSuTCotQLkX5kY1Sr9BYXH1P7Os=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MoPG8OZJS7Gna5HrXgUcr3CqyYPGRi8J94nVjdQmXrKm3QB3SHqMs6oXKM5J62/PN
	 qS9og66AZSbL78j204rqEN18jj33ArIaADR4lDG0lHs9PlJH2eVwzAF0BMt1pXyjH2
	 7g0U/gwhvfZTRsVCjcGwt7nvvZy68MGQHHQPKB1/Ag0D1JSaXThqxv9GBQgmvGb5sh
	 C/6YSHq8CYqpJkwmlsfK0aehtXnNxrj6M3C7MfL+r/hYdMmFQoTDVw13H6tmJ8g2mE
	 R6PLUDMEH+2VM+9mLONn4TAhrMdBLUWMun4VIX/Wi0KiZABA1ZRD6pHZdLrjVvT7xS
	 QTB2pWY/OilVQ==
Message-ID: <sashiko-outbox-284341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 10/13] mptcp: don't pass unmapped data before
 a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-10-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-10-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 13:02:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: __mptcp_move_skbs_from_subflow() drains TCP_CLOSE subflow
  after reset
--

commit 48d367f1ac9dc9ac994f770e0fffe1305770c39b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't pass unmapped data before a reset

This commit attempts TCP fallback before passing an skb to the MPTCP
socket when received data exceeds its mapping, refuses fallback when the
skb is out of order, and drops the skb before resetting the subflow.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 92bd78e5575d5..aeae6128811b4 100644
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
> =20
>  			if (own_msk) {
>  				mptcp_subflow_lend_fwdmem(subflow, skb);
> @@ -850,21 +866,16 @@ static bool __mptcp_move_skbs_from_subflow(struct m=
ptcp_sock *msk,
>  			} else {
>  				__mptcp_add_backlog(sk, subflow, skb);
>  			}
> -			seq +=3D len;
> -
> -			if (unlikely(map_remaining < len)) {
> -				DEBUG_NET_WARN_ON_ONCE(1);
> -				mptcp_dss_corruption(msk, ssk);
> -			}
>  		} else {
>  			sk_eat_skb(ssk, skb);
> =20
>  			if (unlikely(!fin)) {
>  				DEBUG_NET_WARN_ON_ONCE(1);
> -				mptcp_dss_corruption(msk, ssk);
> +				mptcp_dss_corruption(msk, ssk, false);
>  			}
>  		}
> =20
> +next:
>  		WRITE_ONCE(tp->copied_seq, seq);
>  		more_data_avail =3D mptcp_subflow_data_available(ssk);

[Severity: Low]
Can jumping to next continue draining ssk->sk_receive_queue after a reset
when ssk is already in TCP_CLOSE?

mptcp_subflow_reset() returns early on TCP_CLOSE without setting
subflow->resetting or purging ssk->sk_receive_queue.

A subflow can reach this loop in TCP_CLOSE after mptcp_shutdown_subflows()
moves it to TCP_FIN_WAIT2 and an out-of-order FIN skb followed by a
DSS-corrupted skb triggers tcp_ofo_queue() -> tcp_fin() ->
tcp_time_wait() -> tcp_done() -> subflow_state_change().

Jumping to next lets mptcp_subflow_data_available() process the queued
FIN skb.  If fallback was refused only because ooo was true and the
second skb lacks a DSS, subflow_check_data_avail() can enter TCP
fallback after dropping the first skb.

Purging ssk->sk_receive_queue and breaking out of the loop on reset would
avoid processing further skbs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D10
