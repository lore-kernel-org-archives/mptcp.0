Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355463;
	b=XMW8VLsjV8p6yn8YR404RRkmgSQvxSMwWO1HFGVDBvtR7QgXLnga3QKrL5Va+X6DDulD
	 QEocHfw16Wv7l/NL92cQFPNh2pb+bksqidBTAx+Ldcv2Lk8T5o0XTejr7/F6FD/jwGpcr
	 p1hqd4dJXk6FmEZL3zyVx3Bvz2JpDCDmXmYoq2/dsLve5nL5+08/tqjOp5Tw1sH5yON9b
	 PXXL4HPa8qT6gXK5FHQm6OIirkbF1LHFJO8ghr198naUjoCfzJPnjfmW9w+iVoz1wRigt
	 DtWLhn1WVomw8nr1panwRHC2VOYay3U4Yb56DX2WFhe2E3lgBvC8gz4nhTYcv4HHaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kltlzxzyKtCjmMKM3E86UEZDlPn/N0i/TJm4xkZSokM=;
	b=Bm2qV40Ro9N0aLcrvXlDx6X6Ms+J+JqEUbcWbmIxLBdGG2EFtdFGAPtbiV7+WT6F3AB4
	 ByEK5w4gGpEdaErJzqbFRR3gwfYRngmJK1CKTBNKd5LAMv3tOr26pRy4lFjXcl8hFoOdq
	 1jPtt2w7dWEJObnyAQ4SwbjyobYAtyvdz5A61omYm0cLXuEXvk5Doum/V5BqzUiEH9BwU
	 ExB7ht9RInjfyvTEW4N+q93Gdct5rLbd/5ZomIbMMdq0/4L+RiefUlshY/851P2nz6vAD
	 zXn+Gi/RuLAHrj7m/QCritnzSyhtsAGHXgBbHAFAlQf2RIdsw/qKNFehwb6RHFvSAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmU8bHQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91E7606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmU8bHQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2561F000D9;
	Sun, 27 Dec 2026 07:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355463;
	bh=kltlzxzyKtCjmMKM3E86UEZDlPn/N0i/TJm4xkZSokM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EmU8bHQ71CtP0EgRzl+IXQ5lCVXXgjXcQBLPhOWBsp5ss5Q1LKrWWEyK+13r8haf0
	 NMORvsthE9UnyO12WjJ3r4jG/CmL8daRo7iGPTcY4yPZoviGb42paGUBfgxBYY6AB8
	 dyb7aiBy5qcJTx9IhBuIpTkub+HTFpLh3w781IA8QkLDSt3KLuUDOzwSnnOdB5Rkq7
	 Zr5CJrfREoeXzsmHZWsEYl6pof0/cIFsu8ATzG6BHCOVZGV0oyhxDx6ZFTg/TMhxpB
	 4L8B5xGBmzT8J8W1QbRjCvGBd+Uotd3ukmB0YVXK3Z/emr7bf7B9pQzxR1yW1ssb5O
	 7K1nUYewF1utA==
Subject: Re: [PATCH mptcp-net v3 05/19] mptcp: reset MP_JOIN subflows on
 simult connect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:02 +0000
Message-ID: <179835546288.3131.10320439492929057359@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-5-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-5-1a7bf2a84b41@kernel.org>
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

- [Low] The backport note in the commit message is incomplete for older
  trees covered by the Fixes: tag (ec3edaa7ca6c).
- [Low] The two new MPTCP_MIB_MPJOINSYNACKNOMPJOIN increments, in
  subflow_state_change() (net/mptcp/subflow.c) and…

--

mptcp: reset MP_JOIN subflows on simult connect

This commit resets MP_JOIN subflows that reach the established state through
a simultaneous connect, where the peer's HMAC was never checked. The reset is
done in subflow_state_change(), and in check_fully_established() for subflows
closed before being established. This avoids a warning in subflow_data_ready()
and a forced fallback to TCP of the whole MPTCP connection.

> Note for the backports: MPTCP_MIB_MPJOINSYNACKNOMPJOIN has been added in
> v7.3, and reset_reason in v5.13: the lines using them can be dropped
> before.
>
> Fixes: ec3edaa7ca6c ("mptcp: Add handling of outgoing MP_JOIN requests")

[Severity: Low]
This isn't a bug in the target tree, but could the backport note also cover
trees without commit 71154bbe4942 ("mptcp: fallback earlier on simult
connection")?

Before that commit, subflow_state_change() in net/mptcp/subflow.c still had
this block right after __subflow_state_change():

	if (subflow_simultaneous_connect(sk)) {
		WARN_ON_ONCE(!mptcp_try_fallback(sk, MPTCP_MIB_SIMULTCONNFALLBACK));
		subflow->conn_finished = 1;
		mptcp_propagate_state(parent, sk, subflow, NULL);
	}

There, subflow_simultaneous_connect() accepted TCP_ESTABLISHED and used
is_active_ssk() in net/mptcp/protocol.h:

	return (subflow->request_mptcp || subflow->request_join);

So the old block also matches an MP_JOIN subflow established after a crossed
SYN. If the new check is placed after it when resolving the conflict, wouldn't
the whole connection fall back to TCP before the subflow is reset?

The message of 71154bbe4942 only asks for a backport up to 1e777f39b4d7
("mptcp: add MSG_FASTOPEN sendmsg flag support"), so older trees in the range
of the Fixes tag here are expected to keep the old block.

Could the note say that the new check has to come before the old block, or
better, that request_join should be excluded from the old block?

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
> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		goto reset;
> +	}
> +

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
Do this increment in subflow_state_change() and the one added in
check_fully_established() in net/mptcp/options.c still match the description
of the counter?

net/mptcp/mib.h has:

	MPTCP_MIB_MPJOINSYNACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in SYN/ACK */

It is exported as MPJoinSynAckNoMPJoin in net/mptcp/mib.c, and the comment in
chk_join_nr() in mptcp_join.sh says:

	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.

The existing increment in subflow_finish_connect() checks the received options
for OPTION_MPTCP_MPJ_SYNACK first. The two new ones only check request_join
and mp_join, plus the TCP_ESTABLISHED state or a packet without RST, and don't
look at the MPTCP options of the packet.

If the peer answers the SYN with a SYN and then a plain ACK, the counter is
increased although no SYN/ACK was received.

>From reading the code, it also looks like a crossed SYN followed by a SYN/ACK
carrying MP_JOIN can increase it, as tcp_validate_incoming() accepts such a
packet in TCP_SYN_RECV:

	if (sk->sk_state == TCP_SYN_RECV && sk->sk_socket && th->ack &&
	    TCP_SKB_CB(skb)->seq + 1 == TCP_SKB_CB(skb)->end_seq &&
	    TCP_SKB_CB(skb)->seq + 1 == tp->rcv_nxt &&
	    TCP_SKB_CB(skb)->ack_seq == tp->snd_nxt)
		goto pass;

The notes below the --- line say the comments are still valid because no
SYN-ACK with MP_JOIN has been processed, but the text in mib.h says "missing",
and those notes will not be in the tree.

Could the comments in mib.h and mptcp_join.sh be extended to mention the
simultaneous connect case, or could a dedicated counter be used, like
MPTCP_MIB_SIMULTCONNFALLBACK for the initial subflow?

> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;
> +	}
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
