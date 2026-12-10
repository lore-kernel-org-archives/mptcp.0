Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908772;
	b=VD9YYa4SsfYOysyYihVcu7uCg37oxKotSyGlXuZv7iJY9dzj/0zwEV7pGZyEUts5qesB
	 8ieI2TwAHZtQUafxPNe3Lzyx6V/Pj/OZxSoiggAa4KR6PHBy9zjap6Z1PuVFakVpFiNpL
	 f3ol6PIMIyXOXQg4OgMadth/FvTkFD8sIAN3hxqu0uPzD+cVk3scaouI/qYS7v0Bu3u5s
	 WLfvZY2gMX4L40Ds6PFYSvXhPhNlS9D6TcElNbtln8RRjMmhD0B9MrRp6hkHD4Deb0S7X
	 S/o7p+1Ym4I8IghdjhAheNFiv3eXBeTgTNDxV32hLgU0KHaVqsT0XpUr4WCK00xIqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908772;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/CM8H1ivQH5qsTbOGuHMQd7SlbajnMpS8M/wVa8DdzE=;
	b=fs9cKcqXpoOIY/hnh2+2P6owD8DXO0NKiDE50Tw3uE4udqv8ZnWPpk6nVTZ794R2A9Dk
	 ciUC28dmC2N/k2OvAwcZWZXS6KRxCyQJw6/iwaBaLWWi4wwR3633CbtgEeqsXPX1hMv6I
	 0y1MnRu8Iw6HFjpW06KIlLmIGaK/+zt5ulxZU68W6NEl3mq6yY3EFnECqzkP2uQFUMhN4
	 FyriXLF2jGo/uI2AMLyu5pdL9zWNkNMMUiz3ATlLGmsRBAZnTmqS5WU9cLXxlNxozkHhP
	 INZn7HExd2YVXUcuQ8zqikp0LBuWA/6KXZ0EwPJLPQVn3r1QkHHzleEQrr1CnEY5PwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g98TLSQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F70606A687;
	Thu, 10 Dec 2026 13:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g98TLSQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663441F00A24;
	Thu, 10 Dec 2026 13:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908772;
	bh=/CM8H1ivQH5qsTbOGuHMQd7SlbajnMpS8M/wVa8DdzE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g98TLSQwn6vGauNCs7Y3R5EM5JALO2GpTuzDcLqQqTpTLBtMbQKr84/REpo0H/beh
	 Y7vQzL1LdSD7oRMSq9i3yH87zsrQrprr+QIAV7IxjMhZ669F/d0MZTl9Vv5cq/SzR+
	 +/W8aWQ5NLXcTOAJw3EF4cKm0TYtpX48Gi82JSllX+HDUOKEtt1mQmsDGSf7UhdypF
	 cx7BlLfoCSx13AtnUezaWrIyo+19/QG+Ti8tu71bYek8LOSxp8EmPni47q6NYRDHMD
	 Oxve/KrTKYuf6PEzJy0Os0nxNmKVjxuFXvCmkVJPwED8pcksN53Ejt2L85OBvifovB
	 7G7k672x4qIcg==
Subject: Re: [PATCH net 9/9] mptcp: don't resend data acked without MPTCP opts
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:30 +0000
Message-ID: <179690877099.3148.13661439366680602974@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org>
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

- [Low] The new reset condition in mptcp_sendmsg_frag()
  (net/mptcp/protocol.c, lines 1509-1511: `before64(data_seq,…

--

mptcp: don't resend data acked without MPTCP opts

The patch tracks the highest TCP ack_seq received with MPTCP options on
each subflow. Before resending old data, mptcp_sendmsg_frag() now resets
the subflow if snd_una is past that point, which catches data acked
without MPTCP options even the first time it was acked. The check only
applies while a new MPTCP_JOINED msk flag is clear, because after a join
the peer can no longer fall back to TCP.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 7274ece00bfd1..d69f9af2e499f 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1046,6 +1046,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
>  		pr_warn_once("bogus mpc option on established client sk");
>  
>  set_fully_established:
> +	/* the peer can no longer fall back to TCP */
> +	if (subflow->request_join)
> +		set_bit(MPTCP_JOINED, &msk->flags);
> +
>  	if (mp_opt->deny_join_id0)
>  		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
>  
> @@ -1278,11 +1282,16 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
>  	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
>  		return sk->sk_state != TCP_CLOSE;
>  
> -	/* MPTCP opt acking the old data, not an infinite map: no fallback */
> -	if (unlikely(subflow->old_data_pending) && mp_opt.suboptions &&
> -	    !(mp_opt.use_map && !mp_opt.data_len) &&
> -	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
> -		subflow->old_data_pending = 0;
> +	/* MPTCP opts, not an infinite map: the peer did not fall back */
> +	if (mp_opt.suboptions && !(mp_opt.use_map && !mp_opt.data_len)) {
> +		u32 ack_seq = TCP_SKB_CB(skb)->ack_seq;
> +
> +		if (after(ack_seq, subflow->opt_ack_seq))
> +			subflow->opt_ack_seq = ack_seq;

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 24c8c68ee664f..bfbf33ec3a4b7 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1038,6 +1038,9 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
>  {
>  	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
>  	msk->allow_infinite_fallback = false;
> +	/* an active join is added once fully established, see options.c */
> +	if (!mptcp_subflow_ctx(ssk)->request_join)
> +		set_bit(MPTCP_JOINED, &msk->flags);
>  	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
>  }
>  
> @@ -1500,10 +1503,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>  		copy = 1;
>  	}
>  
> -	/* old data acked without MPTCP opts: the peer may have fallen back */
> +	/* data acked without MPTCP opts: the peer may have fallen back, only
> +	 * possible before a join, see RFC 8684
> +	 */
>  	if (unlikely(before64(data_seq, msk->snd_nxt) &&
> -		     subflow->old_data_pending &&
> -		     !before(tcp_sk(ssk)->snd_una, subflow->old_data_end))) {
> +		     !test_bit(MPTCP_JOINED, &msk->flags) &&
> +		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {

[Severity: Low]
Can MPTCP_JOINED still be clear here after the peer already considers a
join established?

The commit message says the reset applies "only before any MP_JOIN
subflow has been established". In two cases, though, the bit seems to be
set later than that point.

For a passive join where the msk is owned by user, mptcp_finish_join()
only queues the subflow:

net/mptcp/protocol.c:mptcp_finish_join() {
    ...
	} else {
		sock_hold(ssk);
		list_add_tail(&subflow->node, &msk->join_list);
		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
    ...
}

So set_bit(MPTCP_JOINED) in mptcp_subflow_joined() is deferred until:

mptcp_release_cb()
  __mptcp_flush_join_list()
    __mptcp_finish_join()
      mptcp_subflow_joined()

For an active join, the bit is only set in check_fully_established()
when the 4th ACK arrives. The remote passive side already considers the
subflow established after the valid 3rd ACK. If the 4th ACK is lost,
this window lasts until a 3rd ACK retransmission gets a reply.

Some peers may omit non-advancing Data ACKs once they see the join
established, as RFC 8684 sections 3.3.2 and 3.7 allow. Linux always
sends the DSS ack, so this needs a different peer implementation.

A bare TCP ACK on the first subflow during either window advances
snd_una but leaves opt_ack_seq unchanged. That is because
mptcp_incoming_options() only updates opt_ack_seq when
mp_opt.suboptions is set.

Suppose old data is then resent on that subflow, through
__mptcp_retrans(), reinjection, or a zero window probe. Would this
condition then bump MPTCP_MIB_FALLBACKFAILED and reset the first subflow
with MPTCP_RST_EMIDDLEBOX, even though the peer can no longer fall back?

For the active case the delay looks deliberate, given the comment in
mptcp_subflow_joined() and the rejected-join test mentioned in the
commit message. For the passive case, the delay seems to come only from
the join_list deferral. Is that window expected here as well?

>  		tcp_remove_empty_skb(ssk);
>  		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
>  		subflow->reset_transient = 0;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
