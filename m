Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905801;
	b=o/mHd+YO5PufA6GRwGITlpT/+4cfEHvuUzC4iuhPtxKZus9d4ff8BDJMvBbaxQlRp31s
	 xetZDQG6YJIrDA6NO6zSdIzfe94gIFGYkAXhvqK+DAi1ZRt87YPpsBQENesse8n9+PkGJ
	 68LaOByWDpUCVsG20x02VREBArtmRxvV9GzJRN4uCIF5jsGCyHFvOQybd+HyMM9OCdkhZ
	 xqrOFZ/iuLBhHq5MQ7z8HOz3KpcphkXXO7zZneJQqidhlbjBu1woTH3PsiaFCByraxaqt
	 PuLWTC6ko35uQSRR4Rnegpml/3r74w51Vg1D3jYHwKomPs6gd/YkPjHt7l34MIh7utw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7bBv8HL2rUiQ1kBE/3mVEnY2WVbIf6iSMmE0SmLlXJ4=;
	b=E34Ar7pcKddj2r9xBUBr57eC9RjChJrdvlAOFiKJePjqFcnPoxcJBqp9DNkpXPMKLGDe
	 LHzpopQY1u/HkgoEGSdOQHXmekeAwloOPi5sr76sy5DbpzLZzW1y59j21hRZeTePBmttk
	 e0rf8iI4kO7O7ylGWZLo2UmRSwCpWziahikSA0ETa39TktMLEBRnYphhamkhE5MDHHpHw
	 Vf7jTTOVYjVScMzdqVT/32jSj3a7s0YG37AuBHSZlAZDAVrOQcN8xVCajocpXOMmBOmNl
	 NYBbnP+FnPJOo2lewt2fyczKQEUw2qP4Z+U+5tLorFTRf9K8SeaSf8ZMkIShldjVeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYJRVGxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517BD606A325
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 12:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYJRVGxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AACC1F00A18;
	Thu, 10 Dec 2026 12:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905801;
	bh=7bBv8HL2rUiQ1kBE/3mVEnY2WVbIf6iSMmE0SmLlXJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KYJRVGxt+N77iqUh4923tIH3jjtAejCRwWYfchBLOI3OYW7ge0iPNS9IUlFp9SzZJ
	 qD8azH/6AQqZkYsmQFLAGSmzJpZSLcj6T5e7aRixObwwmjzzs6v1SMy5hNyAdTOPRZ
	 K/1ic6/HxtPsEQxVBNBOnILEoY9S71xOIe7E5NRj+TKq1HQQlck1lwAAbiMwsrd27u
	 UXvOyKFx+N93DwVv1NgwO/StcDymOEDAWdwWnFpfh68xhpLlbKUbKOUUPXF7DEzD/6
	 Ypd+ZFUr2tloSDB8kaWeXZzqVMcLP9LRd+ll5+rOdKbiknZepzNssyDFhYRi5AMWvn
	 gx8GXjwaI2SVg==
Message-ID: <sashiko-outbox-261044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 9/9] mptcp: don't resend data acked without MPTCP
 opts
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org>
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
Date: Thu, 10 Dec 2026 12:30:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: deferred passive join leaves MPTCP_JOINED unset after
  4th ACK
- [Medium] mptcp: opt_ack_seq dirties read-only cacheline on every ACK
--

commit eeb689d0b7ffe8329d21ca6174dc5563dc41df0e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't resend data acked without MPTCP opts

This commit tracks the highest TCP sequence number acknowledged with MPTCP
options per subflow, and resets the subflow instead of resending data
acknowledged without MPTCP options before any MP_JOIN subflow is
established.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 24c8c68ee664f..bfbf33ec3a4b7 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1038,6 +1038,9 @@ static void mptcp_subflow_joined(struct mptcp_sock =
*msk, struct sock *ssk)
>  {
>  	mptcp_subflow_ctx(ssk)->map_seq =3D READ_ONCE(msk->ack_seq);
>  	msk->allow_infinite_fallback =3D false;
> +	/* an active join is added once fully established, see options.c */
> +	if (!mptcp_subflow_ctx(ssk)->request_join)
> +		set_bit(MPTCP_JOINED, &msk->flags);
>  	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
>  }

[Severity: Medium]
Can deferring a passive MP_JOIN onto msk->join_list leave MPTCP_JOINED unset
after the 4th ACK is sent, causing a spurious reset of the initial subflow?

When a passive MP_JOIN 3rd ACK arrives under lock_sock(sk),
mptcp_finish_join() defers setting MPTCP_JOINED to release_sock(sk), but
check_fully_established() still sends the 4th ACK in the same softirq so
the peer can omit Data ACKs on the initial subflow ssk1:

CPU0 (kworker)                    CPU1 (<softirq>)
mptcp_worker()
  lock_sock(sk)
                                  subflow_syn_recv_sock()
                                    mptcp_finish_join(child)
                                      list_add_tail(..., &msk->join_list)
                                  check_fully_established()
                                    tcp_send_ack(child)  /* 4th ACK */
                                  /* peer sends bare TCP ACK on ssk1 */
                                  tcp_ack(ssk1)
                                    snd_una > opt_ack_seq
  __mptcp_retrans()
    ...
      mptcp_sendmsg_frag(ssk1)
        !MPTCP_JOINED &&
        snd_una > opt_ack_seq     <-- resets initial subflow ssk1
  release_sock(sk)
    __mptcp_flush_join_list()
      set_bit(MPTCP_JOINED, ...)

Because mptcp_sendmsg_frag() runs before release_sock(sk) flushes
msk->join_list, it sees MPTCP_JOINED still clear and resets ssk1 with
MPTCP_RST_EMIDDLEBOX while incrementing MPTCP_MIB_FALLBACKFAILED.  Setting
MPTCP_JOINED when mptcp_finish_join() accepts the subflow, before the 4th
ACK is transmitted, would close this window.

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index be756d2927764..550aed4f2c590 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -644,6 +645,7 @@ struct mptcp_subflow_context {
>  	int     cached_sndbuf;	    /* sndbuf size when last synced with the msk=
 sndbuf,
>  				     * protected by the msk socket lock
>  				     */
> +	u32	opt_ack_seq;	    /* highest TCP ack_seq with MPTCP opts */
> =20
>  	struct	sock *tcp_sock;	    /* tcp sk backpointer */
>  	struct	sock *conn;	    /* parent mptcp_sock */

[Severity: Medium]
Does placing opt_ack_seq next to tcp_sock and conn introduce cross-CPU
cacheline false sharing on bulk MPTCP flows?

On 64-bit kernels, opt_ack_seq shares a 64-byte cacheline with read-only
pointers including tcp_sock and conn.  mptcp_incoming_options() writes it
on every advancing ACK with MPTCP options, even after MPTCP_JOINED is set
and mptcp_sendmsg_frag() will never read it again.

When TX and RX softirqs run on different CPUs, the RX CPU dirties this
cacheline on every ACK while the TX CPU reads subflow->tcp_sock (in
mptcp_subflow_get_send() and mptcp_timeout_from_subflow()) or
subflow->conn (in mptcp_established_options()).

Gating the update in mptcp_incoming_options() on
!test_bit(MPTCP_JOINED, &msk->flags) and moving opt_ack_seq off the
read-only pointer cacheline would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-net-mptcp-=
misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org?part=3D9
