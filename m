Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487008;
	b=LTjFtTBgE3p8BKeA8MTZI5C9FvnwU6s3rA5soFLOCbnW3wtgrwby0YzY5A8KkGESvnYR
	 gBpQV1gG1Y7fpUvs3xc0TlTD3vkW4A4Ktigzeb5roG9rewjgzUp5zt1UE3b+eO7WPo1aq
	 9PXVQvBwJCaCMUPKxoWnICQcdwocoFuetj8ibLRghWk82tJXbgwCLMaYBmE9g2z3Q5hoD
	 W9QiiATW1q53acT7DAPvXnLltNJLvp29f/O6/QBO+ZKHD7sFj9YJDnbk8vgjc0ERa0Suo
	 AVnJNmb6AJyhAoUtb4mjjZ+spbSSQs/s4VIvB0Yu8zaafhutmXduzfI7wTmdddpe7pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+wIf/U6qe5Rpb78oaG2JdsTl8LOEiYlzUc5HlEB2rI=;
	b=FUKWhvKis7blZym9AVdY47VqHRw+TzYn0POkBNlIyh5rWSO5JuLohFxwbfuVlheSRsOU
	 41mweurXBjIQlA/p6FMi0Qv2BCadzAZg8w1bsSN06ump/8O4lAQFjleN8z4+Zs4Yqg7t0
	 JsjM2VwOQqvRucNgyOm6+SMH5iId6j3jk3ZR/QK+VyRZL3sGMbaE7o1T/AN8Wz2QW2KjV
	 NCw/uN8n++pcZ/AXa3x+eqFINnr+2QuACyFyLT4tcT3Jrmp8+bOr3aqgBzlTQWHIV1oL8
	 BH+I5z5fZ1xzOm4eUqwnXGkTKxFM4HrLxwt9ldz0ZEEOniWR0IfIeTdbuobXpzLy1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDOOFRUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FEB606A335
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDOOFRUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF481F000D9;
	Mon, 28 Dec 2026 19:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487008;
	bh=9+wIf/U6qe5Rpb78oaG2JdsTl8LOEiYlzUc5HlEB2rI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UDOOFRUm+lxIeSkmGf37YLChEUpP71w8IhO+CMWWjzmXZ7jStM+tWjc7fFa12alqM
	 4heHTpUwhgUFO/Rnxt1mUt5I168vslyfvyPx40NUgvmgkzmwYDtx9J5rBpSSo9jAtP
	 75jmWpYFM01o6uUC1/lE5treEUixFvvPsJKz2OJBEivuFGHEUGihcAaOTZUEDkqmiu
	 C9ec5JKn71oAiTjHrRrf8p6MdKrlQRycr4mjuHoONA16BLVSx2ZGsNjtXWZWvA5qGg
	 +6Z0IGlY9e5X+352eBHOUbtT2cBQLxmR7ti1bQIl5NkuuURClIlYnp1ANmyrJtsdVo
	 JuLxS7bWnUI6Q==
Message-ID: <sashiko-outbox-290792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v4 12/19] mptcp: don't pass unmapped data
 before a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-12-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
 <20261228-mptcp-cmason-fixes-extract1-v4-12-de3bfa0879d9@kernel.org>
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
Date: Mon, 28 Dec 2026 19:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: __mptcp_move_skbs_from_subflow() drains TCP_CLOSE subflow
  after reset
--

commit 80ce6464ce89dccd30267197a55f99eb4bf965dd
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't pass unmapped data before a reset

This commit moves the DSS corruption check in
__mptcp_move_skbs_from_subflow() before queuing the skb to the MPTCP
socket, refuses fallback when the skb is out of order, and drops the skb
when the subflow is reset instead of falling back.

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

[Severity: Low]
Can jumping to next: keep draining ssk->sk_receive_queue after a reset
when ssk is already in TCP_CLOSE?

mptcp_subflow_reset() returns early on TCP_CLOSE without purging
ssk->sk_receive_queue.  This is reachable when msk enters TCP_CLOSE with
the fd still open, since mptcp_shutdown_subflows() leaves subflow->closing
clear.

An out-of-order FIN skb followed by an in-order skb with
map_remaining < len then runs tcp_fin() -> tcp_time_wait() -> tcp_done()
-> subflow_state_change() -> __mptcp_move_skbs_from_subflow() with both
skbs queued.

Because the first out-of-order skb is now dropped instead of queued on
msk->out_of_order_queue, the next iteration lets subflow_check_data_avail()
succeed in mptcp_try_fallback() on a follow-up skb with no valid DSS,
causing a spurious fallback after the reset.

If the follow-up skb instead maps at msk->ack_seq, it is queued on
sk->sk_receive_queue and delivered by mptcp_recvmsg(), which drains the
queue before checking SOCK_DONE, RCV_SHUTDOWN, or TCP_CLOSE.

Purging ssk->sk_receive_queue and breaking out of the loop on reset would
prevent processing remaining skbs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-cmas=
on-fixes-extract1-v4-0-de3bfa0879d9@kernel.org?part=3D12
