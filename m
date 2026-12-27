Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355465;
	b=2Wo7e6EaD989UEddSyqnCSYsrlbO9JT0BWUlwpXBA9/To480n0jg0BoG6kNX4tUCMYGx
	 2zaQP5PvoflBu+WQK286fTtW7ya8Ock6ShIsaINrjW0wr6/ypWqcwORtdc1CRqszhbX8Y
	 9X2av7v1MnGvPY+D7kcvnNFKRRG+8XOhBrhV0Ydsc6Tm8lzoLpl4j+oxhnYSCFsfGnvVw
	 13loMTlPz1N4eA4q6/Lpxg/WDC5CPD9fplsZSm430sC5p95Fn43aKi51YanSJbTK08hW8
	 wRuJG5xq/jGLvu1LFG8h/ljpffxRgBVURzgXIZDj34CWUn6zaTOGoSHKvgIN874/6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pSsyg/Q26A+PwhbJQAv9gyIpa2kyUJNPDa/FnU/Y7j0=;
	b=JLUoguZRrrePTM+dNS/3K7GxUBf8+rcRH/jqRJk03eRPw9Kz3zCl98wLeuvWry8n1o8I
	 T3Sn/U33x8se/qF/umlsXsd3HH1v0Jfn7+vxhUVynrLMoIZ3a/KNwyacOl5RDmxBwdEbl
	 6OJptK9wVtOxF6r01drTPGLNnMJ4EQFXFhWyBJNDMVk5wIYffWBf0+oDQpfneWi+ZpXKB
	 idzql7waZ6/V3otqoRBQhxX6O68xwvAaUYC2EXLd525lf6/Ox6VoJjay84sBOevGXVa+P
	 VSwSbPMjcmsfDbov4wgHci5ltYhBvp0mc7HK84fr1LmTmsgET23SlQno0HutZ9IR7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RytkRaEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B55F606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RytkRaEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEBB91F000E7;
	Sun, 27 Dec 2026 07:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355465;
	bh=pSsyg/Q26A+PwhbJQAv9gyIpa2kyUJNPDa/FnU/Y7j0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RytkRaErpWuWxrPQ8tHHvAnTYWeYaGfkUC0mF9EwPjho1TdO601W/SY9CXgH97DSt
	 xBV0n5i9RyfmlHPDuf2Vv8wHsQiMa1y+AOTPFGRtMBkd6AyucT2Bn2ziWxGgHTdMka
	 in6IKS8zU2okBd6g4AEGuawJJ8x6/3ojikJpXML0EsdRyf1srLwb0T0BY+DIgPD6YD
	 iWnLLc5V97UF8q8g8icayAAnbmiowNzET97T9jEO9vXbxoi2+5AewUkVd4HYvYsF7g
	 Q+hRyCXDD87RwpZLRCRve6tMBt0MJ5tdr7GDJGqCMoyzxmoVfDCRhQ8/wCOJCa3WYC
	 KH/+8h5gJAysQ==
Subject: Re: [PATCH mptcp-net v3 10/19] mptcp: close subflows closed while in
 the join list
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:04 +0000
Message-ID: <179835546438.3131.6703151088446821028@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-10-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-10-1a7bf2a84b41@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The worker pass added in __mptcp_flush_join_list()
  (net/mptcp/protocol.c:1132-1139) cannot close a deferred MP_JOIN…

--

mptcp: close subflows closed while in the join list

A passive MP_JOIN subflow that is closed while still on the join list can
have its close event consumed by the worker before the list is flushed. It
then stays open and counted by the path manager. This patch schedules the
worker again from __mptcp_flush_join_list() when a flushed subflow is in
TCP_CLOSE or TCP_CLOSE_WAIT.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 72fb5433a44fb..de1897928a2bb 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1128,8 +1129,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
>  		list_move_tail(&subflow->node, &msk->conn_list);
>  		if (!__mptcp_finish_join(msk, ssk))
>  			mptcp_subflow_reset(ssk);
> +		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
> +			closed = true;
>  		unlock_sock_fast(ssk, slow);
>  	}
> +
> +	/* the close event might have been consumed while it was queued */
> +	if (closed && !test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
> +		mptcp_schedule_work(sk);

[Severity: Medium]
Will the worker scheduled here in __mptcp_flush_join_list() always be able to
close the subflow? It looks like a subflow that received a payload-free TCP
FIN carrying a DATA_FIN before being reset would still be skipped.

A FIN uses sequence space, so this early return in mptcp_incoming_options()
is not taken, and the skb is queued with its mapping extension:

net/mptcp/options.c:mptcp_incoming_options() {
    ...
	if (TCP_SKB_CB(skb)->seq == TCP_SKB_CB(skb)->end_seq) {
    ...
}

With data_fin == 1, data_len == 1 and no current mapping,
get_mapping_status() then returns without removing the skb from
ssk->sk_receive_queue:

net/mptcp/subflow.c:get_mapping_status() {
    ...
		if (data_len == 1) {
    ...
			return MAPPING_DATA_FIN;
    ...
}

subflow_check_data_avail() goes to no_data for this status, which does not
consume the skb either:

net/mptcp/subflow.c:subflow_check_data_avail() {
    ...
		if (status != MAPPING_OK)
			goto no_data;
    ...
}

If the peer then sends a RST while the subflow is still on the join list,
tcp_reset()->tcp_done_with_error() purges only the write queue. The flush
sees TCP_CLOSE and schedules the worker, but __mptcp_close_subflow() skips
the subflow because its receive queue is not empty:

net/mptcp/protocol.c:__mptcp_close_subflow() {
    ...
		/* 'subflow_data_ready' will re-sched once rx queue is empty */
		if (!skb_queue_empty_lockless(&ssk->sk_receive_queue))
			continue;

		mptcp_close_ssk(sk, ssk, subflow);
    ...
}

In that case, would the subflow stay counted in pm.extra_subflows, with the
close timeout stopped by __mptcp_finish_join() not being restarted?

If the DATA_FIN sequence is ahead of msk->ack_seq, the msk stays in
TCP_ESTABLISHED. That seems to leave the situation described in the commit
message: a connection possibly kept without a usable subflow until the
application closes it.

The code leaving this skb in the receive queue predates this patch, and also
affects subflows already on conn_list. But the fix here relies on the
rescheduled worker closing the subflow.

Should the DATA_FIN-only skb be consumed when there is no current mapping, so
that the worker can close the subflow?

>  }
>  
>  static bool mptcp_rtx_timer_pending(struct sock *sk)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
