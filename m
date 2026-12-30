Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634731;
	b=tqUQGKH8MfMclgFsf29dc/6xZXkDE1qtnR4+k1bWLw9fk4vF2VzE4f0fsL81dVJfOjaY
	 XSBE3XKGS9jEwWrHP6oFvl0VSsfV4/XEJiuPvsBsdT7+PLQFeqoIEkNsqYIfVWqJsBqWw
	 Gck02Jq5Tz//RwLgN837/5w3gkSracrWfwCNuOlKAOoBZd16xMMlpNURl43zQbCOlQPmg
	 shaIftUseLUoYqzLPvZ8QSQKN9eskcQlO03dwrOkD6G2ykpyDVeFPkpr6QW4wrHyC3bdh
	 2UsC1dYY7+mDbEyYI5ZeD5eg/jSKDotZ2stI8jR51Sn0iuBSe/UC/IfwY+wkPHKgX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2IQqIeJ/o4FevB3Cr8AUVqxhUwNsmVZcohyZBnDQQyY=;
	b=Op5E4Qu6YUGVKWdawHZDyk0/kqxSe/g/KamZ//zHdf6SNG34B9CkA0IUiBj90FX+4STS
	 zk5k5m9ECRQ8Q1hSdBlbHH2MqWpBNg16kBBXLdSQaIqyIW14Rxaw26qAxQx4X8AptrDp2
	 RioCbB9R3RBCpnnP/b1kNqoYnQ9SijSjVnC3tOJDReJejCUg2hm+BANZTLodzHkdeYy5L
	 j4rG0J6ga/WHFLgfywZCiau2cCZkiTQ3S1sC7TULmZQjQnVrsY0/IIf0c1+093jrxdGQV
	 M5AeY/efX8tsyL3jXJ/XJ72trZVd0Q8hPpvaqaJbH8s7+yiqxmcTbi3Ht8cRyKsDFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QatguAe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B76E606A682
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QatguAe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB82F1F000DA;
	Wed, 30 Dec 2026 12:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634731;
	bh=2IQqIeJ/o4FevB3Cr8AUVqxhUwNsmVZcohyZBnDQQyY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QatguAe056FlG1LAXeO72RfP86NtTjHufDHIv28t5EF1iKdyS7nrTVcgl2O0MER1J
	 8ylR70r/QnP5swFdNorlQnctZBtZXxPIsqPhzWj1spqR9MILJFqGDrMsfLC8MqZrN7
	 XOp2kU6VKaSaqUBA9wjA1tmnX2RrYG/o7+xKEHiil23LFWeQg4065mgSlhRUO+Vn+M
	 uLjwg7fHynv8X0MUAhW4XsFDMFIjQpL6ups5ZUKHKOShXdoPQ9W/zcMvRF3ZoaQOfW
	 jgV+LGv1ZfEWbE+a4JsSoHoUrDJ+zoRuDUzZEt1kA/b43J0ZA0PXj77OmDm+9/aBdJ
	 c2CmOI3z+UDLQ==
Subject: Re: [PATCH mptcp-net v4 05/19] mptcp: reset MP_JOIN subflows on
 simult connect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:30 +0000
Message-ID: <179863473039.3131.5836618544153341118@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-5-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-5-de3bfa0879d9@kernel.org>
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

- [Low] The commit message understates the impact of the bug it fixes.

Pre-existing issues:
- [Low] The in-tree descriptions of MPTCP_MIB_MPJOINSYNACKNOMPJOIN
  ('MPJoinSynAckNoMPJoin') do not literally cover the two increments…

--

mptcp: reset MP_JOIN subflows on simult connect

This commit resets outgoing MP_JOIN subflows that reach the ESTABLISHED state
through a simultaneous connect, where the peer's HMAC is never checked. It
also resets subflows closed before being established when they receive their
next packet, unless that packet is itself a reset.

> When the SYN of a new MP_JOIN subflow is answered with a SYN instead of
> a SYN-ACK, TCP handles it as a simultaneous connect, and the subflow is
> established without the MP_JOIN handshake: the peer's HMAC, normally
> checked by subflow_finish_connect() when receiving the SYN-ACK, is never
> received.

[ ... ]

> The peer, or an attacker on the path of this new subflow, could then
> trigger this warning, or force a fallback to TCP. Reset such subflows as
> soon as they reach the ESTABLISHED state, before processing the packet,
> as done when the SYN-ACK has no MP_JOIN option, and ignore the MPTCP
> options received before.

[Severity: Low]
This isn't a bug in the code, but does this paragraph understate the impact of
the issue being fixed?

It lists the warning in subflow_data_ready() and the forced fallback to TCP.
Before this patch, could MPTCP options from a peer whose HMAC was never
checked also be applied to the whole MPTCP connection?

__mptcp_subflow_connect() sets remote_key_valid before the handshake, and
ssn_offset is still 0 after a crossed SYN. If the peer picks SYN sequence 0,
the ACK establishing the subflow has seq == ssn_offset + 1. If that ACK also
carries a DSS with a DATA_ACK, this check in check_fully_established() is
true:

	if (subflow->remote_key_valid &&
	    (((mp_opt->suboptions & OPTION_MPTCP_DSS) && mp_opt->use_ack) ||
	...
		goto set_fully_established;

MPTCP_JOINED and subflow->fully_established are then set, and
mptcp_incoming_options() goes on to process the rest of the packet:

	if (mp_opt.suboptions & OPTION_MPTCP_RM_ADDR)
		mptcp_pm_rm_addr_received(msk, &mp_opt.rm_list);
	...
	if (mp_opt.use_ack)
		ack_update_msk(msk, sk, skb, &mp_opt);

A DATA_FIN or a data mapping would be handled there as well. With a pure ACK,
neither the warning nor the fallback would be seen.

ADD_ADDR (without echo) and MP_FASTCLOSE still need a valid HMAC or key, and
the DATA_ACK and mappings have to match the current sequence space.

The only hint is "ignore the MPTCP options received before". Could the commit
message say explicitly that MPTCP options, and possibly data, could be
accepted without the MP_JOIN HMAC being verified, to help with prioritising
the backports?

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 9964e049a12f8..5dfa29f9e35dc 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1016,6 +1016,15 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
>  		goto check_notify;
>  	}
>  
> +	/* no MP_JOIN handshake: only accept resets, e.g. in reply to the SYN */
> +	if (unlikely(subflow->request_join && !subflow->mp_join)) {
> +		if (TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)
> +			return false;
> +		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);

[ ... ]

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 1729c4db5f770..b285bf8a7d3c8 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -2001,6 +2001,15 @@ static void subflow_state_change(struct sock *sk)
>  
>  	__subflow_state_change(sk);
>  
> +	/* simult connect: the peer's HMAC was never checked */
> +	if (unlikely(subflow->request_join && !subflow->mp_join &&
> +		     sk->sk_state == TCP_ESTABLISHED)) {
> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but could
the description of this counter be extended to cover the case where no SYN/ACK
was received?

net/mptcp/mib.h has:

	MPTCP_MIB_MPJOINSYNACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in SYN/ACK */

and the comment in mptcp_join.sh says:

	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.

The increments in subflow_state_change() and check_fully_established() can
both fire after a crossed SYN. Someone reading MPJoinSynAckNoMPJoin in nstat
could then conclude that MP_JOIN was stripped from a SYN/ACK.

The counter was already incremented in this case before the patch: after a
crossed SYN, the first packet handled by tcp_rcv_established() reaches
subflow_finish_connect() via sk_rx_dst_set(), and no MP_JOIN SYN/ACK option
is found there.

The notes below the commit message also mention that no SYN-ACK with MP_JOIN
has been processed here, so this is only about the wording of the two
comments.

> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;
> +	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
