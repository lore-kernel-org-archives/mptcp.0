Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858173;
	b=OjlIS6EBwkdxwQyPeG32NxGCe1w2z/cxzbEsmV92Aju5sIAUe69QbldVd8QkoeJpCq1T
	 rKyB9aotu9nloOio9OCZruafAnhDcJ8q1Zw0VbXmFG4IbWGL6uoEoqYo4+0lsnRb4N9F5
	 /ztnXGIFOCjdxD+tAxpoMNYuG0wXXUBeITzN0mTIxq+7mK4v7UoEfMeKBtCtbIR7zwZDj
	 e4Xdh9dB96Yitl9EHokOliwZoIOaFxJ6abFWAY1RuBL4Ry0pkGNH73C5JjVv9Kel144fg
	 M1hpXnk5dATsf+Ejh8/6ukqzo2ynD6U5qwd9Lf36BM1t5jFw3w8pBqgazIA6xD/lxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858173;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WG8vU9aP8HoJI69DqbjmXUOu5s0Rx6VmkiVk7tVCKaI=;
	b=RrSJCG6o7NMeUuG1y//hAUb8EgHqvhmNUU5Z4rfzLpqhNUz9Yd+IRIKLKA4Ko8mYvAkd
	 m06anzBrzSXHG/DOvAaHkh/EvwvjwiScU9/PchVuZ+pINlp7Pg01VBut9Xz7qZCm2aDZD
	 6M5MsxgxJe8/eNzCRXYMx9XI/4kobU0Ac5ZHspB8GJ7ZlMKmxa79oZJZPGlvVWS6VFpG2
	 oXBUzB6zsbcr+GwZ0cqpEmp7ZyqkTGp92w2IZ1IhCCmN8AOF2LTIBwzfoHAC0Fcx/vDrH
	 TdCjW/rwTB6tZod9yGMbI60IR57y90P3m9wWyLNy1kZb8EgNqSndNZwS4tp2E2eZ0YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q76gv57N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CF2606A31A
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 23:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q76gv57N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D041F00A11;
	Wed,  9 Dec 2026 23:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858172;
	bh=WG8vU9aP8HoJI69DqbjmXUOu5s0Rx6VmkiVk7tVCKaI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q76gv57Ng4JpGK1pXKcT3jBxyFH1qyVLVXxUQQwjs1XzEsNzAiILc20JCd1x2XioA
	 s4EEl5Flhteq2l8pVQHBwMrfrbNWeAzLW1DNhNkEReqE5w2kG8z713zc2T7UDUv0KR
	 nfQRk8906bVteZBEcyq2rvDVTfdsQHcda7nhz9YazoeH36i52XQS3N+9WO2dFjcd58
	 JL/WhLM9NvGrj1kByUyDVZ6Gj1Yzw0LsG8r5wzjLNPSS26qeRX3nfxGQQ/p6yC04Q/
	 UIPM3Tj2LZYDRNwsG7jW+zvV/rtGDlCHwqrV6KhiUHJLr4VpJnU4mdzN/BogU039Gk
	 fodN/TJ5LATNg==
Subject: Re: [PATCH mptcp-next 3/4] mptcp: drop skbs beyond the DATA_FIN
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 09 Dec 2026 23:16:11 +0000
Message-ID: <179685817197.3145.2337429963993136641@kernel.org>
In-Reply-To: <0739070b53ea011fd0a38fdcce4b9e4d408247ef.1796720923.git.tanggeliang@kylinos.cn>
References: <0739070b53ea011fd0a38fdcce4b9e4d408247ef.1796720923.git.tanggeliang@kylinos.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit says it fixes the stall where ack_seq overshoots
  rcv_data_fin_seq, but that state is still reachable.
- [Medium] While a DATA_FIN is pending, mptcp_post_data_fin() drops any
  skb whose end_seq is past rcv_data_fin_seq as a whole.
- [Medium] mptcp: post-DATA_FIN OoO skbs stay stranded in
  out_of_order_queue
- [Low] Once the DATA_FIN has been consumed (RCV_SHUTDOWN set and the msk
  in CLOSE_WAIT/LAST_ACK/CLOSING/CLOSE), the first clause of…
- [Low] The commit author is 'Geliang Tang <geliang@kernel.org>', but the
  only Signed-off-by is 'Geliang Tang <tanggeliang@kylinos.cn>'.
- [Low] mptcp: commit message cites nonexistent /proc/net/mptcp for
  DataFinDrop

--

mptcp: drop skbs beyond the DATA_FIN

This commit adds mptcp_post_data_fin(), called from __mptcp_move_skb() and
__mptcp_ofo_queue(). It drops skbs that end past a pending DATA_FIN, and
any skb once the DATA_FIN has been consumed. A DataFinDrop MIB counter is
added for these drops.

> Fixes: 3721b9b64676 ("mptcp: Track received DATA_FIN sequence number and add related helpers")
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author is Geliang Tang <geliang@kernel.org>. The
only Signed-off-by uses <tanggeliang@kylinos.cn>, so checkpatch will warn
about a From:/Signed-off-by: email mismatch.

Could a matching sign-off be added, or the author address updated?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 83920fbcf69c9..135dacf23325d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -452,6 +452,23 @@ static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,
>  	skb_dst_drop(skb);
>  }
>  
> +static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *skb)
> +{
> +	const struct mptcp_sock *msk = mptcp_sk(sk);
> +
> +	/* A consumed DATA_FIN ends the byte stream. */
> +	if ((READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) &&
> +	    ((1 << inet_sk_state_load(sk)) &
> +	     (TCPF_CLOSE_WAIT | TCPF_LAST_ACK | TCPF_CLOSING | TCPF_CLOSE)))
> +		return true;

[Severity: Low]
This clause returns true without looking at the skb's sequence numbers. Both
callers run it before their existing duplicate checks.

In __mptcp_move_skb():

	/* Completely old data */
	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DUPDATA);

In __mptcp_ofo_queue():

	if (unlikely(!after64(MPTCP_SKB_CB(skb)->end_seq,
			      msk->ack_seq))) {
		mptcp_drop(sk, skb);
		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DUPDATA);

A correct peer may retransmit or reinject data that ends at or before
ack_seq. If that data arrives after the DATA_FIN was consumed, it used to
count as DuplicateData and now counts as DataFinDrop.

Is that intended? DuplicateData would miss these duplicates. DataFinDrop
would also count normal traffic, not only data that a misbehaving peer sent
past the DATA_FIN.

> +	if (!READ_ONCE(msk->rcv_data_fin))
> +		return false;
> +
> +	smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
> +	/* Keep ack_seq from advancing past a pending DATA_FIN. */
> +	return after64(MPTCP_SKB_CB(skb)->end_seq, READ_ONCE(msk->rcv_data_fin_seq));

[Severity: High]
Can ack_seq still end up past rcv_data_fin_seq? This check only helps if the
DATA_FIN is already recorded when the post-FIN data is moved.

mptcp_update_rcv_data_fin() stores the sequence the peer supplied without
comparing it to ack_seq:

net/mptcp/options.c:mptcp_update_rcv_data_fin() {
    ...
	WRITE_ONCE(msk->rcv_data_fin_seq,
		   mptcp_expand_seq(READ_ONCE(msk->ack_seq), data_fin_seq, use_64bit));
	smp_wmb(); /* ensure rcv_data_fin_seq is visible before rcv_data_fin */
	WRITE_ONCE(msk->rcv_data_fin, 1);
    ...
}

A misbehaving peer could send data [X, X+n) first. It could then send a
DATA_FIN at X, either as a pure DATA_FIN or as a DATA_FIN mapping, on the
same subflow or on another one:

__mptcp_move_skb()
    mptcp_post_data_fin() returns false (no DATA_FIN pending yet)
    ack_seq = X+n

mptcp_incoming_options()
    mptcp_update_rcv_data_fin()
        rcv_data_fin_seq = X

mptcp_pending_data_fin() still requires an exact match:

		if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

So the DATA_FIN is never processed, and the bytes past it have already gone
to the reader. No special ordering is needed for this either. Another
subflow can record the DATA_FIN between the lockless mptcp_post_data_fin()
check and the ack_seq update.

This patch also adds a new effect in that state. Every later skb has
end_seq > ack_seq > rcv_data_fin_seq, and rcv_data_fin is never cleared. So
this check returns true for every skb in both __mptcp_move_skb() and
__mptcp_ofo_queue().

Won't all later MPTCP-level data, including reinjections, be dropped as
DataFinDrop? That would turn the stall into a full receive blackhole.

Could data_fin_seq also be checked against ack_seq when it is recorded? For
example, a DATA_FIN behind ack_seq could be treated as DSS corruption. The
last patch in the series, "mptcp: fix out-of-window DSN check", only changes
the window check in mptcp_data_queue_ofo(), so this problem is still present
at the end of the series.

> +}
> +
>  static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
>  {
>  	u64 copy_len = MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq;
> @@ -460,6 +477,12 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
>  
>  	mptcp_borrow_fwdmem(sk, skb);
>  
> +	if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DATAFINDROP);
> +		mptcp_drop(sk, skb);
> +		return false;
> +	}

[Severity: Medium]
Can valid bytes before the DATA_FIN be lost here? With a DATA_FIN pending at
F, an skb covering [X, F+n) is dropped whole. It is not trimmed at F.

The commit message treats a straddling skb as a single mapping that violates
the protocol. Such an skb can also be built locally before this check runs.

__mptcp_add_backlog() merges into the backlog tail:

	if (tail && MPTCP_SKB_CB(skb)->map_seq == MPTCP_SKB_CB(tail)->end_seq &&
	    ssk == tail->sk &&
	    __mptcp_try_coalesce(sk, tail, skb, &fragstolen, &delta)) {

mptcp_data_queue_ofo() also merges adjacent skbs through
mptcp_ooo_try_coalesce(), possibly before the DATA_FIN is known.

So a valid [X, F) and a separate post-FIN mapping [F, F+n) can reach this
check, or the one in __mptcp_ofo_queue(), as a single [X, F+n) skb.

After the drop, ack_seq stays at X, below F, and the exact match in
mptcp_pending_data_fin() never succeeds. The subflow has already advanced
copied_seq and TCP-acked those bytes, so only an MPTCP-level reinjection can
fill the hole. A reinjection of the same straddling range would be dropped
again. The last patch in the series does not touch this logic.

Would trimming the skb to end at rcv_data_fin_seq let ack_seq land exactly
on the DATA_FIN, instead of stalling the connection?

[ ... ]

> diff --git a/net/mptcp/mib.c b/net/mptcp/mib.c
> --- a/net/mptcp/mib.c
> +++ b/net/mptcp/mib.c
> @@ -95,6 +95,7 @@ static const struct snmp_mib mptcp_snmp_list[] = {
>  	SNMP_MIB_ITEM("BacklogDrop", MPTCP_MIB_BACKLOGDROP),
>  	SNMP_MIB_ITEM("RcvPruned", MPTCP_MIB_RCVPRUNED),
>  	SNMP_MIB_ITEM("OFOPruned", MPTCP_MIB_OFOPRUNED),
> +	SNMP_MIB_ITEM("DataFinDrop", MPTCP_MIB_DATAFINDROP),
>  };
>  
>  /* mptcp_mib_alloc - allocate percpu mib counters

[Severity: Low]
This isn't a bug, but the commit message says these drops become
visible in /proc/net/mptcp, and there is no such file.

The counters in mptcp_snmp_list are printed by mptcp_seq_show() under
the MPTcpExt: prefix. mptcp_seq_show() is called from
netstat_seq_show(), which backs /proc/net/netstat. The new counter
will therefore show up there, and as MPTcpExtDataFinDrop in nstat.

Could the changelog point at /proc/net/netstat, or just name the
MPTcpExt counters? Otherwise people may go looking for a file that
does not exist.

[ ... ]

> @@ -904,6 +927,13 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
>  		p = rb_next(p);
>  		rb_erase(&skb->rbnode, &msk->out_of_order_queue);
>  
> +		/* The DATA_FIN may have arrived after this skb was queued. */
> +		if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DATAFINDROP);
> +			mptcp_drop(sk, skb);
> +			continue;
> +		}
> +
>  		if (unlikely(!after64(MPTCP_SKB_CB(skb)->end_seq,
>  				      msk->ack_seq))) {
>  			mptcp_drop(sk, skb);

[Severity: Medium]
Can post-DATA_FIN skbs get stuck in msk->out_of_order_queue? The new
check only runs on skbs that pass the map_seq test at the top of the
loop. Dropping one does not move ack_seq.

Suppose the peer first sends [F, F+n) and [F+n, F+2n) out of order,
as two skbs that are not coalesced. It then sends the data up to F
with a DATA_FIN at F. Once ack_seq reaches F:

__mptcp_ofo_queue()
    skb [F, F+n): map_seq == ack_seq, erased from the tree
        mptcp_post_data_fin() returns true, skb dropped
        ack_seq stays at F
    skb [F+n, F+2n): after64(map_seq, ack_seq), break

An skb queued with a gap past rcv_data_fin_seq hits the break right
away as well.

mptcp_check_data_fin() then consumes the DATA_FIN and sets ack_seq to
F+1. It never touches the out-of-order queue. From then on, every new
skb is dropped by the RCV_SHUTDOWN clause before it can advance
ack_seq. So __mptcp_ofo_queue() makes no further progress, and
mptcp_prune_ofo_queue() is never reached.

The stranded skbs stay charged to sk_rmem_alloc until
mptcp_destroy_common() purges the tree. For a socket that sits in
TCP_CLOSE_WAIT while the application keeps sending, that can be a long
time. The amount is bounded only by sk_rcvbuf. These skbs are also
never counted in DataFinDrop, even though they are exactly the data
the counter is meant to report.

Plain TCP handles this case in tcp_fin(), which purges
tp->out_of_order_queue once the FIN is processed. Would it make sense
to purge msk->out_of_order_queue, with DataFinDrop accounting, when
mptcp_check_data_fin() consumes the DATA_FIN? Or should
__mptcp_ofo_queue() keep walking and drop everything beyond
rcv_data_fin_seq instead of breaking out?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796720923.git.tanggeliang%40kylinos.cn
