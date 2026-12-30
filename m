Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675156;
	b=nOZLlWjJYtoLRR0MTRkqhCiwfyS7ukvqdhwK16G2VMw4xoIqOF5fnkbJtEdGvRWfa14j
	 F9Tr5nRegfDdm8OygC2zWWfIlrFgBh4bkLsG6fXlLbLLYiT4bGL03D6LG8EmzmTbM+GJF
	 7W5cj487YadzezhMjHVE8lVl6tv2yvy+kzv/l+UFK1hTCqoaA4bXy+/ZBw2QrFJ5iTM5H
	 1pbFQ3nndmS4LRJaqh/RIsOKnfCyrzO4+VGepVeBO0T0OiPklWeYdNlazTxbTtik4aEny
	 7nGfaHqfHIuv4kXZ2VRujN+zcoYDznhKHlqA0uO3FUNxrIX4lDlgzZmpgamsspJecVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FILL9zogb4pKbGNMx5J+mpbF0KUBSc7GsDtc3q+V9zI=;
	b=Lf5kagkl5QmuIavD3ICzfdW2a0hZ/c+JZrykMUeS5Xx7aqanziWSAxQl8TLUCQNZuhKX
	 la9452YXmGL6dWKLqgsee4f978lrQD8oEwme5s7vbhb2LcYCzgEVPoaHwj5GhvKRQ8foe
	 0rir5Zqf4N7mZdZjaPwHVmYsop7dbA9YPnsOAZsvvBdzK5BhlqiOOTIusMFmaOo7+YD6y
	 wFMy2oGI9xrWhpZUlAqDn1s6V4hxCo3tQRmxM69EXsgvZ2FJzuEbXjhNupYtM45kVw+De
	 6rARDlugpylQEoGS9u7SctBZsvfIysGI6ET14GyPZ8ZR03Begcq5mHdYHMQhgiC+r7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEha+gMv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C1C606A68C;
	Wed, 30 Dec 2026 23:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEha+gMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302581F000DA;
	Wed, 30 Dec 2026 23:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675156;
	bh=FILL9zogb4pKbGNMx5J+mpbF0KUBSc7GsDtc3q+V9zI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UEha+gMvteKUt8FIRpyRoMmz+60Rn9yKSZ7qCyv5RXN4gC1nk2JJp9DqaS1BNwJiu
	 UurjM6yo8p2goj88aIKgTm0IrTRdGnWoda0twQetlk1/RdRPuJOYoTYon0cID4Gvv5
	 hxZ00qXg4mexy3osZt28K0XCiTCZ4jnGYTf9VweCs5AiB/5XotahAwzOuI+BlA7ZVm
	 uhVxLz1twTm3bSR7u259UCB0xlg44Q2zD8r2G8N3GSMad/ICAzrG8eNF98wRrTZVa8
	 2NHm+rlMB61S4X0egx64JxXQMytLFxQHgB7lYOrnYxSBXsCVj5NA8anZ7H7U5z8Z4n
	 3fvL3HLyAqFLg==
Subject: Re: [PATCH net 08/11] mptcp: don't pass unmapped data before a reset
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 23:59:14 +0000
Message-ID: <179867515474.2435140.10967049912695982730@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-8-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-8-ab56669a26ee@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

Unanswered issues:
- [Low] The 'Note for the backports' in the commit message says the skb
  unlink and map_seq rework is needed 'in v6.1 and older, without…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but in
  __mptcp_move_skbs_from_subflow(), the out-of-order check before a DSS…
- [Medium] This problem wasn't introduced by this patch, but in
  __mptcp_move_skbs_from_subflow(), when an skb going past its mapping…
- [Low] This problem wasn't introduced by this patch, but the description
  of MPTCP_MIB_DSSCORRUPTIONRESET in net/mptcp/mib.h ('DSS corruption…

--

mptcp: don't pass unmapped data before a reset

When received data goes past the end of its mapping, this commit tries the
fallback to TCP before passing the data to the MPTCP socket, and drops the
data if the subflow is reset instead. The fallback is also refused when the
data is out of order at the MPTCP level, except when the MPTCP socket is owned
by the user.

> Note for the backports: in v6.1 and older, without mptcp_init_skb(), the
> skb has to be removed from the subflow queue, and its map_seq set,
> before this check, instead of in __mptcp_move_skb(): the reset purges
> this queue, and map_seq is used to find out-of-order data.

[Severity: Low]
Is "v6.1 and older" the right range here?

The v6.6.137 and v6.12.85 tags don't have mptcp_init_skb() either. In both,
__mptcp_move_skb() in net/mptcp/protocol.c still does the __skb_unlink() and
sets MPTCP_SKB_CB(skb)->map_seq.

If the new check is placed before __mptcp_move_skb() in these trees without
the rework, map_seq would be read before being set, and kfree_skb() would free
an skb still linked on ssk->sk_receive_queue.

These tags are a few months old, so mptcp_init_skb() may have been backported
since then. Could the range be confirmed?

The own_msk parameter used by the new check in
__mptcp_move_skbs_from_subflow() is also missing in v6.18.20 and older. Would
it be worth mentioning that in the note as well?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 17737c1c341e9..464d6f66a074d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -744,9 +744,10 @@ static void mptcp_check_data_fin(struct sock *sk)
>  	}
>  }
>  
> -static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk)
> +static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk,
> +				 bool ooo)
>  {
> -	if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
> +	if (ooo || !mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
>  		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSCORRUPTIONRESET);

[Severity: Low]
This isn't a bug introduced by this patch, but does the description of this
counter in net/mptcp/mib.h still match when mptcp_dss_corruption() increments
it?

	MPTCP_MIB_DSSCORRUPTIONRESET,	/* DSS corruption detected, MPJ subflow reset */

mptcp_dss_corruption() doesn't check that ssk is an MP_JOIN subflow. The
initial MP_CAPABLE subflow is also reset and counted when mptcp_try_fallback()
refuses the fallback, e.g. with a non-empty msk->out_of_order_queue, and now
when ooo is true.

The counter is also incremented before calling mptcp_subflow_reset() in
net/mptcp/subflow.c, which can return early:

	if (ssk->sk_state == TCP_CLOSE)
		return;

Can a reset then be counted when none is sent?

>  		mptcp_subflow_reset(ssk);
>  	}
> @@ -842,6 +843,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
>  			size_t len = skb->len - offset;
>  
>  			mptcp_init_skb(ssk, skb, offset, len);
> +			seq += len;
> +
> +			if (unlikely(map_remaining < len)) {
> +				bool ooo = own_msk &&
> +					   after64(MPTCP_SKB_CB(skb)->map_seq,
> +						   msk->ack_seq);

[Severity: Medium]
This is a pre-existing issue, but can the receive side of a single-subflow
connection stall when own_msk is false here?

The commit message says that out-of-order data is not checked when the MPTCP
socket is owned by the user, as before. In this case, the remaining protection
is this test in net/mptcp/protocol.c:__mptcp_try_fallback():

	if (!RB_EMPTY_ROOT(&msk->out_of_order_queue))
		return false;

It doesn't look at the backlog or at the current skb. It is also not
serialised with the socket owner: mptcp_move_skbs() releases the data lock
before moving the spooled skbs.

Could this sequence happen?

mptcp_data_ready(), with the msk owned by the user
  __mptcp_move_skbs_from_subflow(msk, ssk, false)
    __mptcp_add_backlog()
      backlog_len > limit: a first skb is dropped, but tp->copied_seq
      still advances
    the next skb has map_remaining < len
      ooo is false, and the fallback succeeds across the gap
      __mptcp_add_backlog() queues the skb

later, when the backlog is processed:
  __mptcp_move_skb()
    map_seq is after msk->ack_seq
      mptcp_data_queue_ofo()

The next dummy mappings, set in net/mptcp/subflow.c:subflow_check_data_avail(),
follow the TCP sequence numbers and keep the same gap. Would msk->ack_seq then
never advance?

> +
> +				DEBUG_NET_WARN_ON_ONCE(1);
> +				mptcp_dss_corruption(msk, ssk, ooo);

[Severity: Medium]
This is a pre-existing issue, but can the EOF be missed if the skb going past
its mapping also carries a TCP FIN, and the fallback succeeds here?

The whole skb is then passed to the msk by __mptcp_move_skbs_from_subflow(),
while subflow->map_data_len still only covers the mapped part. If this is the
last skb, net/mptcp/subflow.c:subflow_sched_work_if_closed() emulates a
DATA_FIN at the old end of the mapping:

	mptcp_update_rcv_data_fin(msk, subflow->map_seq +
				      subflow->map_data_len, true))

This is below msk->ack_seq, so this check in
net/mptcp/protocol.c:mptcp_pending_data_fin() never matches:

	if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

mptcp_update_rcv_data_fin() also returns early when msk->rcv_data_fin is
already set, so the sequence number is not corrected later.

Would RCV_SHUTDOWN and SOCK_DONE then never be set from this FIN, leaving a
blocking reader waiting? __mptcp_close_subflow() skips a subflow in
TCP_CLOSE_WAIT after a fallback, so the worker doesn't seem to recover from
this.

The notes below the --- line mention that "mptcp: fallback: map the data past
its mapping" is going to be sent to -net later. Is this the case it is meant
to fix?

> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);
> +					goto next;
> +				}
> +			}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee%40kernel.org
