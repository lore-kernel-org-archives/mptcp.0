Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765431;
	b=lUJcGTYZUs6T3eVgHd/P8kbUgQOfeITYYk9NhFmrbPfDIbN7ka7+egB8zlkn8xksWe4H
	 L8zGmA7UNOEtHIlaQHu6NErgjGwXkF9pYXmwZ/HTcExiEZR3VcDzGQIUV5OYKMbd/T6mH
	 yY8k5j6HnWiZ10tbb00GrrzjEb8wLQK8oHdsRzDCXX2qDPwFEBV7NyihAAeHsKNWlDEOQ
	 Mo2N2yleWB/afc/j2hAJiLk/E8GzZOTdANodRKeacRGhG3sIuoazKMHaRugfL5OzY3Sr8
	 +4DQUh4PqX92xiYuSrOsJNDIQkypeyMBEM8zmejDo+ptjoeejzbWDDFm3wLHJ1I5ZsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765431;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wZfAQAdQsgTMIQW5qBFv8C2282wtp30WT7OOCpMyaC4=;
	b=DMnsWI3a2+5E3uQ8bupdsUuXFplFP2GTqEOyUCoZgUtq+HU/BP4BkCcazRuvLpet90Gb
	 /v4OIVW9pl/rZdjDNvOARAW9WpNyHelkLpKMJroL5GUehQ1G0qrJKG7C47Z39U/ZqWq9Z
	 JI8o/PXYdSvrL622Uw5Bae7vPbBc1JwaW5rwOwN6V2FTvK0EBJOzSHRZY8xXMPU7L8Nm3
	 RvQv8MKk72JvlHux4KRJXRQwnJEC4DkSdfoaNyBJvD1ixHT0WlUVsRXnHs8RMdqrzsqPg
	 h+k4CDVwnhrZsiH8garoCJ7RWWTXAgIXp9A2s0LEbM3bx8PUXt+cJVRb5FAcyskhl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In9SBbJR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F8D606A31D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 21:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In9SBbJR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B40D1F00A06;
	Tue,  8 Dec 2026 21:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765431;
	bh=wZfAQAdQsgTMIQW5qBFv8C2282wtp30WT7OOCpMyaC4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=In9SBbJRNNOC4OHr9c8fQwm3J9CM1CQIrbjGp3FBxhOUofpUOLbrs+dcQieXLejuz
	 HeVfHF2FzLFEBl1dY9fEmzaoI849Z/g/+vifIBv0HDioGWd3Uet57TPz54b137vl2y
	 mW9ETI+iQkuXofRTODsYQDR1J0sH6xy1RbiggiMeo5HFrnGCsgqH0IkflBDCTJ/qfd
	 ik+l6aFQr+zbrqhlOPnfjX4HI8RUcvXgMXss2fhOmu+Hm3rV5CrX3TtQphwVv2h0m3
	 40ZTORzPIKraOFSkLPzh+XLzDVn1neJUf0oOjO7ZRP2YzeI4U1UvQPnNnqOV8cJKKd
	 kUN8ABmkQeAfQ==
Subject: Re: [PATCH mptcp-next v31 5/6] mptcp: remove CB offset field
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 08 Dec 2026 21:30:31 +0000
Message-ID: <179676543107.3145.2982220001142880043@kernel.org>
In-Reply-To: <810ef999db31a8d6bc817b120268f3ad964cbc79.1796629227.git.geliang@kernel.org>
References: <810ef999db31a8d6bc817b120268f3ad964cbc79.1796629227.git.geliang@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not mention the patch's largest
  functional change.
- [Low] Several statements in the commit message do not match the code.
- [Low] struct mptcp_skb_cb (net/mptcp/protocol.h:135-140) now uses non-
  obvious semantics that are not documented in the code.

--

mptcp: remove CB offset field

This patch drops the per-skb offset from the MPTCP skb control block. In
its place, a new msk-level copied_seq field tracks how much of the receive
queue has been consumed, similar to TCP. The patch also changes what the
CB end_seq field means and reworks the out-of-window check in
mptcp_data_queue_ofo().

> Prior to this patch, the TFO skb dummy mapping was always ignored, now it
> affects the 'copied_seq' initial update: be sure to extend the sign
> correctly of such mapping initialization time.
>
> The end_seq field changes meaning: it now stores map_seq + copy_len
> (where copy_len = skb->len - offset) rather than the end DSN. Helper
> functions mptcp_dsn() and mptcp_end_dsn() are updated to compute the
> actual DSN and end DSN from map_seq, end_seq and skb length.
>
> The out-of-window check in mptcp_data_queue_ofo() is extended with the
> unsigned distance comparison 'end_seq - ack_seq > max_seq - ack_seq',
> which also catches DSNs ahead of the window edge by more than 2^63 that
> the signed after64() comparison alone would miss. after64() is kept as
> well, since it still covers the transient case where ack_seq overtakes
> rcv_wnd_sent and the unsigned comparison becomes vacuous. The
> MPTCP_MIB_NODSSWINDOW accounting is preserved.

[Severity: Low]
A few statements here don't seem to match the code.

There are no helpers named mptcp_dsn() or mptcp_end_dsn() in net/mptcp/.
Should these be mptcp_map_seq() and mptcp_end_seq()? Those are the helpers
this patch updates in protocol.h.

On the sign extension, mptcp_fastopen_subflow_synack_set_params() sets
copied_seq from a truncated value:

	msk->copied_seq = (u32)MPTCP_SKB_CB(skb)->map_seq;

skb->len is unsigned int, so the old -skb->len was 2^32 - len and the new
-(u64)skb->len is 2^64 - len. Both truncate to the same u32 value, so
copied_seq ends up the same either way.

The cast seems to matter only for the 64-bit results of mptcp_end_seq()
and mptcp_map_seq() on the dummy TFO skb (0 instead of 2^32). Could the
rationale be reworded to say that?

map_seq also changes meaning, and the message doesn't mention it.
mptcp_init_skb() now stores mptcp_subflow_get_mapped_dsn(subflow) - offset,
which is the DSN of skb->data[0], not of the first unread byte. The
partial packet path in __mptcp_move_skb() and the overlap path in
__mptcp_ofo_queue() also no longer advance it. Would it be worth
describing this next to the end_seq change?

Last, "after64() is kept as well" is a little loose. The original
after64(end_seq, max_seq) test is removed and replaced by
!after64(max_seq, ack_seq). The new condition does cover the old one, so
this is only a wording question.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index feeddc7fdd4c9..3df7f22231119 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -430,9 +433,10 @@ static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,
>  	 * mptcp_subflow_get_mapped_dsn() is based on the current tp->copied_seq
>  	 * value
>  	 */
> -	MPTCP_SKB_CB(skb)->map_seq = mptcp_subflow_get_mapped_dsn(subflow);
> +	MPTCP_SKB_CB(skb)->map_seq = mptcp_subflow_get_mapped_dsn(subflow) -
> +				     offset;
>  	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + copy_len;
> -	MPTCP_SKB_CB(skb)->offset = offset;
> +	MPTCP_SKB_CB(skb)->flags = offset ? MPTCP_SKB_CB_F_OFFSET : 0;
>  	MPTCP_SKB_CB(skb)->has_rxtstamp = has_rxtstamp;

[Severity: Low]
The comment above this assignment dates from when map_seq held
mptcp_subflow_get_mapped_dsn() unchanged and the offset lived in its own
field. The offset is now subtracted, so map_seq is the DSN of
skb->data[0]. Should the comment be updated to match?

A related point: struct mptcp_skb_cb in protocol.h still calls the field
end_seq:

	struct mptcp_skb_cb {
		u64 map_seq;
		u64 end_seq;
		u16 flags;
		u8  has_rxtstamp;
	};

It now holds map_seq + copy_len. The real end DSN comes from
mptcp_end_seq() (map_seq + skb->len), and the start DSN from
mptcp_map_seq(). When MPTCP_SKB_CB_F_OFFSET is set, any code that reads
MPTCP_SKB_CB(skb)->end_seq directly as an end DSN gets the wrong value.
Only the commit message describes the new meaning.

The later commit "mptcp: sync mptcp skb cb layout with tcp one" keeps the
end_seq name. It also keeps this comment, adding only a note about the
32-bit end seq.

Could the struct fields get a short comment saying what they hold now, or
could end_seq be renamed?

[ ... ]

> @@ -455,9 +459,25 @@ void __mptcp_sync_rcv_sequence(struct sock *sk)

[ ... ]

> +static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *skb)
> +{
> +	const struct mptcp_sock *msk = mptcp_sk(sk);
> +
> +	/* A consumed DATA_FIN ends the byte stream. */
> +	if ((READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) &&
> +	    ((1 << inet_sk_state_load(sk)) &
> +	     (TCPF_CLOSE_WAIT | TCPF_LAST_ACK | TCPF_CLOSING | TCPF_CLOSE)))
> +		return true;
> +	if (!READ_ONCE(msk->rcv_data_fin))
> +		return false;
> +
> +	smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
> +	/* Keep ack_seq from advancing past a pending DATA_FIN. */
> +	return after64(mptcp_end_seq(skb), READ_ONCE(msk->rcv_data_fin_seq));
>  }
>  
>  static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
> @@ -475,6 +495,11 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
>  	if (unlikely(msk->rcvd_dummy_seq))
>  		__mptcp_sync_rcv_sequence(sk);
>  
> +	if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +		mptcp_drop(sk, skb);
> +		return false;
> +	}
> +
>  	if (dsn == msk->ack_seq) {
>  		/* in sequence */
>  insert:

[ ... ]

> @@ -918,6 +941,12 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
>  		p = rb_next(p);
>  		rb_erase(&skb->rbnode, &msk->out_of_order_queue);
>  
> +		/* The DATA_FIN may have arrived after this skb was queued. */
> +		if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +			mptcp_drop(sk, skb);
> +			continue;
> +		}
> +
>  		end_seq = mptcp_end_seq(skb);
>  		if (unlikely(!after64(end_seq, msk->ack_seq))) {
>  			mptcp_drop(sk, skb);

[Severity: Medium]
The commit message presents this patch as a refactor. However,
mptcp_post_data_fin() adds a new drop policy for incoming peer data, and
the message doesn't mention it. Is this meant to be part of this patch?

The helper returns true in two cases:

- RCV_SHUTDOWN is set and the msk is in CLOSE_WAIT, LAST_ACK, CLOSING or
  CLOSE.
- rcv_data_fin is set and the skb ends after rcv_data_fin_seq.

__mptcp_move_skb() calls it before the in-sequence, OFO and partial
checks. __mptcp_ofo_queue() calls it for skbs already in the OFO queue.
Either way the whole skb goes to mptcp_drop(), including any bytes before
the DATA_FIN.

Is dropping an skb that straddles the DATA_FIN the intended behavior?

Before this patch, neither function checked for a DATA_FIN. Data past
rcv_data_fin_seq was queued and ack_seq moved past it. Meanwhile,
mptcp_pending_data_fin() only fires on an exact match:

		rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
		if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

So a misbehaving peer could stop the DATA_FIN from ever being processed.
Data that arrived after the DATA_FIN was consumed (ack_seq + 1 in
mptcp_check_data_fin()) could also still be queued for the reader.

That makes this change one of two things: a fix for a pre-existing issue a
peer can trigger, or a prerequisite of the copied_seq design (copied_seq
does not count the DATA_FIN byte that ack_seq does). Could the commit
message say which? If it is a fix, could it go in a separate patch with a
Fixes: tag?

These drops are counted only in sk_drops. The nearby NODSSWINDOW and
DUPDATA drops also bump an MPTCP MIB counter. Should these drops get one
too?

The out-of-window rework in mptcp_data_queue_ofo() raises the same
question:

	if (!after64(max_seq, ack_seq) ||
	    end_seq - ack_seq > max_seq - ack_seq) {

It fixes an existing edge case (end_seq more than 2^63 past max_seq), but
it is folded into a refactor with no Fixes: tag.

The helper and both call sites are unchanged at the end of the series, in
"mptcp: sync mptcp skb cb layout with tcp one".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796629227.git.geliang%40kernel.org
