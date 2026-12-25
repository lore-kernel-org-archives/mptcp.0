Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198694;
	b=JnKs8ZfCJdQo3XJKbqFPvEOsRm/p0xktlJpTOu1xxQZkklFqoq+bFaIiXh/uLQwjJ/+b
	 ECWlBC4fV/QS5YvXt9jNj8VvIC/SUyQ3nn4NFXMmmGtwoFqMc1G84o45BXlMQqvoiBSzW
	 3m9cSedZ/FzwPTNd3+Kxkh6YNaBByeLWQyJHNxxcGeHWyg18T6ROAadYi7xlEaf4MRdyZ
	 eB8r7blnOIbsCQLQjBRxXMSBBInw4kxUFZm9A128lmcYyrwXb/JXfT8ZoPqU4x5d62Gnm
	 ZTGVIEMy5IdbRNb6W/nUOtilSmgyDuY/08KqGH0TkipeISRB7UnZ/7JPbccb8j+8MMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198694;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l6ov0i0V1hslg+pBMBgguhgvo8eLb8KdsSOzSxmAhtw=;
	b=3L5XYzsvkDdtjKi/chOd7dmz3IbpJJcejrBF4KtkGYoxtT6Cmaj9vzztLLWDh5y3fWLh
	 RstPjosFm9Qg52aMnUm1brZ1TsKdYoZ3K3UfNU6g0jaMEORePdpEjv941T4qJR4nU8m4b
	 omeIHPu0WC0h3XoD/5Os0q69JQ99pt1SCRuQtGel76EYiqi6dNNP3nkJ7JHi4mJKlcm6x
	 jI8orgjl5JTizN9/8nFLYcZgzcEBoocyuwfBGU+nsgLPDK8vIAc2ebGHPr9/4LjnRTgk8
	 LMzMnq/YnN1a7MRgkoszMeSCxWvyS9M1TcslbajmfS2F3YlFEICpxrl1CpN3TZrLenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6TWQmZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13160606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6TWQmZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88921F000D9;
	Fri, 25 Dec 2026 11:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198693;
	bh=l6ov0i0V1hslg+pBMBgguhgvo8eLb8KdsSOzSxmAhtw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E6TWQmZSX//pc0rC2ynZe64NvZdadnmsCR8lxEnHu8a0Tjh4OT3YuSIzjdgf0SwfZ
	 va7nrWlLtbX2yIbh2Vv0CyXc3kXVZHHM4X3K2H+LFiX4og+Y3fAE5HUMQQwVg0t1Cg
	 06UIl7ztkEUI+NFU0lHakjt/1GsKu7brnmkQoCobn0bf00MTEgAP916FLHWe3FUbD3
	 JO7W1QA2OJ6SBy4q1V5Xezklv6ewSwwVv3eNsD7SXD3XPfU5XXuIerEvlrrzzawaJv
	 euSKZ6y+PPLBQOTtWG9kZaIPGnp2bxmKEZrJk1GSZKF4M8B7cb9ctewnl+9Cyk6zgr
	 wcrOMPl3qcC/w==
Subject: Re: [PATCH mptcp-net v2 04/16] mptcp: reset MP_JOIN subflows on
 simult connect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:13 +0000
Message-ID: <179819869324.3131.2629620787465857244@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-4-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-4-92406df01764@kernel.org>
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

- [Low] The reset added to check_fully_established() for an MP_JOIN
  subflow without a completed handshake sets no reset_reason and…
- [Low] MPTCP_MIB_MPJOINSYNACKNOMPJOIN is documented in net/mptcp/mib.h
  as 'MP_RST: missing MP_JOIN in SYN/ACK' and exported as…
- [Low] The non-RST path added to check_fully_established() can make the
  host send two RSTs for a single received segment.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the MP_TCPRST
  reason carried by a reset sent in reply to an MP_JOIN SYN is discarded…

--

mptcp: reset MP_JOIN subflows on simult connect

This commit resets outgoing MP_JOIN subflows that become established through
a simultaneous connect, where the peer's HMAC was never checked. The reset is
done in subflow_state_change() when the subflow reaches TCP_ESTABLISHED, and
in check_fully_established() for subflows closed before reaching that state.
This avoids a warning in subflow_data_ready() and an unexpected fallback to
TCP of the whole MPTCP connection.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 9964e049a12f8..fe0e6ec25ccbf 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1016,6 +1016,13 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
>  		goto check_notify;
>  	}
>  
> +	/* no MP_JOIN handshake: only accept resets, e.g. in reply to the SYN */
> +	if (unlikely(subflow->request_join && !subflow->mp_join)) {
> +		if (TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)
> +			return false;

[Severity: Low]
This is a pre-existing issue, but is the MP_TCPRST reason lost here when the
peer rejects the MP_JOIN SYN with a reset?

When check_fully_established() returns false for such a reset,
mptcp_incoming_options() in net/mptcp/options.c returns early:

	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
		return sk->sk_state != TCP_CLOSE;

The code recording the option comes later in the same function, so it is not
reached:

	if (mp_opt.suboptions & OPTION_MPTCP_RST) {
		subflow->reset_seen = 1;
		subflow->reset_reason = mp_opt.reset_reason;
		subflow->reset_transient = mp_opt.reset_transient;

A listener rejecting the join in subflow_check_req() attaches
MPTCP_RST_EMPTCP, but the client does not increment MPTCP_MIB_MPRSTRX.
mptcp_event_sub_closed() also omits the reason, because reset_seen is still 0.

The previous code also returned before recording the option for these resets.

Could the MP_TCPRST option be recorded before returning in this case?

> +		goto reset;

[Severity: Low]
Should this path in check_fully_established() set subflow->reset_reason and
increment a counter before the goto reset?

The reset label only calls mptcp_subflow_reset(). For the same condition, the
block added to subflow_state_change() in net/mptcp/subflow.c does:

	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
	subflow->reset_reason = MPTCP_RST_EMPTCP;

subflow_finish_connect() does the same when the MP_JOIN option is missing.

This path can be reached if the subflow is closed locally in TCP_SYN_RECV
after a crossed SYN, and then receives a non-RST packet, e.g. an ACK covering
the SYN but not the FIN.

In that case, mptcp_established_options_rst() copies the unset value, and the
peer gets an MP_TCPRST with MPTCP_RST_EUNSPEC instead of MPTCP_RST_EMPTCP. The
event is not counted locally either.

[Severity: Low]
Can this goto reset in check_fully_established() also cause two resets to be
sent for a single received segment?

Suppose an outgoing MP_JOIN subflow is closed locally after a crossed SYN and
is in TCP_FIN_WAIT1. It then receives new data with an ACK covering the SYN
but not the FIN.

tcp_rcv_state_process() in net/ipv4/tcp_input.c then does:

	if (sk->sk_shutdown & RCV_SHUTDOWN) {
		if (TCP_SKB_CB(skb)->end_seq != TCP_SKB_CB(skb)->seq &&
		    after(TCP_SKB_CB(skb)->end_seq - th->fin, tp->rcv_nxt)) {
			NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPABORTONDATA);
			tcp_reset(sk, skb);
			return SKB_DROP_REASON_TCP_ABORT_ON_DATA;
		}
	}

The first reset would come from the new branch:

tcp_reset()
  mptcp_incoming_options()
    check_fully_established()
      mptcp_subflow_reset()
        mptcp_send_active_reset_reason()

The second one would come from tcp_v4_do_rcv() or tcp_v6_do_rcv(), because
tcp_rcv_state_process() still returns SKB_DROP_REASON_TCP_ABORT_ON_DATA.

Before this patch, the usual sequence mismatch returned subflow->mp_capable,
which is 0 for a join, without sending a reset from here.

The effect looks limited to a redundant packet and an extra count in the reset
statistics. Is that expected?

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
This isn't a functional problem, but would it make sense to extend the
description of this counter in net/mptcp/mib.h?

It currently says:

	MPTCP_MIB_MPJOINSYNACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in SYN/ACK */

With this increment in subflow_state_change(), the counter also covers an
MP_JOIN subflow becoming established after a crossed SYN, where a SYN/ACK may
never have been received.

The patch notes say that the comments about the MIB counter are still valid,
as no SYN-ACK with MP_JOIN has been processed here either, so reusing the
counter looks intentional.

Could the mib.h comment mention the simultaneous connect case as well?

> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
