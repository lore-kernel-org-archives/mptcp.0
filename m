Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619933;
	b=zc+4AbUccYKkkQ3pcqJBOZGROmWhdYqNJpw27yvdqPcS3VitNmmUrT3pCCiQeYBGNoWr
	 ZfavqYXfFXPZB5zXvI+2WRH5I1mgRKh9PDfBSAcXhfEwwRghaiF+LEAybKjCwXK5Nb1Xy
	 uQXakkuvO0BbSTVeDvNfnvwm6piwIsDLeP56igV+fUCyY+zCT4njv/11HgN7ouWs1t+5W
	 3GUQvt+Jeh1T9xlRVQyhWdjug2jWjRPQQXvZ34uPpfx7ghhHvXWAnUaDFwjJqP1Gklo1z
	 /01BlICcvo23Th36etNdywi20PS7h2cXybWacZxNmG1HmKVt8c9I8ncVkH2KV3FPzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619933;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jTM0GmclNmMIQu0i7kBPjQWYPlXXux4BeVodrFcobsU=;
	b=wj+NrV10fkxqJFuXQjJ5AuiN7PnH+RBQiBYafS3fAdXEyYjTjpVUuAHJ8bauoRT2chen
	 NP6xKnQ2v+pxX0WedLec/XTf/oaizvrSdsztV2BhWHFFA91vDwqBIeKm+A4Yit8IXpu/2
	 ffu4D1PKPQOBgScbZgMglY4sL5MyUqFNgQBX8Qzjp/ju3tIUCKxNTV+1nhiyqcv8rBWsP
	 fMRauOOJnZJbxM2pqOkQdQU0K9eLy4MPo4YO/S+MGVEN6MpOaa7kJyuyUrx4ioRM8g8rK
	 FqxhpOaxgQjVE80G4y2DvDIgTQ+xGI5+X7u2pX4vPigy67IYZLOWMKmH9Sx5Nznbuhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSTM90a+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AF2606A687
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 08:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSTM90a+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936CE1F000D9;
	Wed, 30 Dec 2026 08:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619932;
	bh=jTM0GmclNmMIQu0i7kBPjQWYPlXXux4BeVodrFcobsU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JSTM90a+VooRDMakYQO7mRU1O8DIdNk3bil7SKMnYKx1Z6e3z99GO3xUYDd/oPkNa
	 q8ENGzChDZVcwaCkXXGnHn1HHNcNjDnxAujmdn5OEAYpbq/ES4zYc4pn06hE4/1nwo
	 t86DXXTwUfxq1Jx/qlorNZhlsOeiLBIhtUNmmkUXS+Oa9XSVuFx7Sw5sfJcTUQOiKx
	 G6G6heEg7BwEnY70RrJDo7sGIgrI3RexUkYbkMj8V1xh1oR/hVVuFVCyHhqMBHPqj9
	 BpQGI5LsNYRT2ZIybZDJKM6AhJUQ0RjGR5dIDPII5NJafQ/OnwpA1gIyBpZeKXfD3y
	 EpdyRHLi8C9EQ==
Subject: Re: [PATCH mptcp-next mptcp-net 4/4] mptcp: merge small writes with
 data already sent
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 08:38:52 +0000
Message-ID: <179861993218.3131.7341154404605580069@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-4-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-4-1975cdfb2435@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 2 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Appending unsent data to a fully sent fragment in
  mptcp_sendmsg() can stop an ACK for the sent part from freeing send-…
- [Medium] With checksums enabled, a retransmission can send the newly
  appended, never-sent part of a fragment and clear first_pending…
- [Low] The commit message describes a user-visible stall (the connection
  "looks stuck", transfers of less than 3 MB not over after 160 seconds).
- [Low] This patch depends on "mptcp: csum: update the send head after a
  rtx" from the same series, because it makes that bug's warning easier…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  makes it easier to hit: with checksums enabled, __mptcp_retrans() can…
- [Low] This problem wasn't introduced by this patch, but the comment in
  __mptcp_push_retrans() says "limit retransmission to the bytes already…
- [Low] This problem wasn't introduced by this patch, but the comment
  above mptcp_frag_can_collapse_to() lists the conditions for appending…

--

mptcp: merge small writes with data already sent

This commit lets mptcp_sendmsg() append new data to the last fragment of the
rtx queue even if that fragment has already been sent. With small messages,
an MPTCP-level retransmission then covers many consecutive messages instead
of only one. mptcp_pending_tail() is replaced by mptcp_rtx_tail(), and
first_pending can now be set to a merged fragment.

> New data can also be added to a fragment already sent. This was the case
> up to v5.10, then restricted to the data not sent yet, on purpose, but
> without giving a reason, see commit d9ca1de8c0cd ("mptcp: move page frag
> allocation in mptcp_sendmsg()"). What has been sent is not modified, and
> an ACK cannot free the fragment while mptcp_sendmsg() owns the msk
> socket. The retransmissions then contain many consecutive messages, as
> with bulk data.
>
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

[Severity: Low]
This isn't a bug, but should there be a Fixes: tag here?

The commit message describes a user-visible stall (the connection "looks
stuck", transfers of less than 3 MB not over after 160 seconds), and names
d9ca1de8c0cd as the commit that restricted merging to unsent data. The
switch from mptcp_pending_tail() to mptcp_rtx_tail() in mptcp_sendmsg()
reverts that restriction.

The three other patches in the series all have Fixes: tags, so stable could
pick those up and miss this one. If this patch is deliberately not meant for
stable, could the commit message say so?

> ---
> Notes:
>  - To be applied after "mptcp: csum: update the send head after a rtx",
>    from this series: this patch makes its warning easier to trigger.

[Severity: Low]
Could this dependency be mentioned in the commit message itself? Being below
the "---" line, it will not be in the git history.

The order is correct in this series. But if only this commit is backported,
mptcp_sendmsg() can set first_pending to an already sent fragment, and with
checksums enabled, __mptcp_retrans() can then send the rest of it without
moving first_pending.

If the peer acks everything before the next push, __mptcp_clean_una() would
hit this warning and stop freeing the acked data:

	if (unlikely(dfrag == msk->first_pending)) {
		/* in recovery mode can see ack after the current snd head */
		if (WARN_ON_ONCE(!msk->recovery))
			break;

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 9dbf5b0d06781..5564ea0b9f929 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2185,10 +2185,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		if (!copy_limit)
>  			goto wait_for_memory;
>  
> -		/* reuse tail pfrag, if possible, or carve a new one from the
> -		 * page allocator
> +		/* reuse tail pfrag, if possible, even if already sent, or carve
> +		 * a new one from the page allocator
>  		 */
> -		dfrag = mptcp_pending_tail(sk);
> +		dfrag = mptcp_rtx_tail(sk);

[Severity: Medium]
Can merging unsent data into a fully sent fragment here prevent an ACK for
the sent part from freeing send buffer space?

For example, with an sk_sndbuf of 8192 bytes:

- A 4096-byte write is fully sent and fills the peer's window.
  first_pending is now NULL.

- A contiguous 4096-byte write is merged into the same fragment, but cannot
  be sent: data_len is 8192, already_sent is 4096.

- The peer acks the first 4096 bytes without reopening the window, so
  snd_una == snd_nxt.

In __mptcp_clean_una(), the loop stops at this fragment because its end is
after snd_una:

	if (after64(dfrag->data_seq + dfrag->data_len, snd_una))
		break;

The partial cleanup below it is then skipped, because mptcp_rtx_head()
returns NULL:

	if (msk->snd_una == msk->snd_nxt)
		return NULL;

dfrag_uncharge() is not called, and the acked bytes stay in sk_wmem_queued.
mptcp_send_limit() then returns 0, so the next write blocks, or gets -EAGAIN
with MSG_DONTWAIT, until the pending data can be sent.

Before this patch, the second write had its own fragment, and the ACK freed
the first one. The mptcp_rtx_head() shortcut could already affect partially
sent fragments, but this now extends to small writes following fully sent
data.

Should the partial cleanup look at the first queued fragment even when
snd_una == snd_nxt?

>  		dfrag_collapsed = mptcp_frag_can_collapse_to(msk, pfrag, dfrag);

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but could the
comment above mptcp_frag_can_collapse_to() also mention the end-of-record
restriction?

It lists three conditions to append data: space in the page_frag, matching
offset, and matching sequence number. The code also requires !df->eor:

	return df && !df->eor &&

A fragment marked by mptcp_sendmsg() with MSG_EOR is then rejected even when
the three documented conditions are met.

[ ... ]

> @@ -2231,9 +2231,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		if (!dfrag_collapsed) {
>  			get_page(dfrag->page);
>  			list_add_tail(&dfrag->list, &msk->rtx_queue);
> -			if (!msk->first_pending)
> -				msk->first_pending = dfrag;
>  		}
> +		if (!msk->first_pending)
> +			msk->first_pending = dfrag;

[Severity: Medium]
With checksums enabled, can a pending DATA_FIN be delayed by about one more
MPTCP retransmission interval when first_pending is a merged fragment?

The sequence would be:

- A fragment is fully sent, but not acked.

- A small write is merged into it, but the push fails, e.g. because the
  subflow send buffer is full.

- The application calls shutdown(SHUT_WR). mptcp_check_send_data_fin()
  returns early because mptcp_send_head() is not NULL.

- The retransmission timer fires:

    mptcp_worker()
      mptcp_check_send_data_fin()     <- still deferred
      __mptcp_retrans()
        __mptcp_push_retrans()        <- sends up to data_len
        snd_nxt is advanced
        first_pending becomes NULL
        mptcp_check_and_set_pending() <- no send head, nothing to do

Nothing after that calls mptcp_check_send_data_fin(), so the DATA_FIN would
wait for the next mptcp_worker() run. The retransmitted data does not carry
it either, because snd_nxt is still one behind write_seq.

Before this patch, the small write was in a separate fragment with
already_sent == 0. __mptcp_retrans() stopped there and scheduled a normal
push, which checks for the DATA_FIN after sending. The same gap existed for
partially sent fragments, but this patch extends it to fully sent ones.

Should __mptcp_retrans() call mptcp_check_send_data_fin() once it has
consumed the last pending fragment?

[Severity: Medium]
This isn't a bug introduced by this patch, but it makes the following easier
to hit: are bytes_sent and bytes_retrans wrong when a retransmission sends
new data?

With checksums enabled and data_len > already_sent, __mptcp_retrans() does:

	msk->bytes_retrans += len;
	[ ... ]
	/* With csum enabled, retransmission can send new data. */
	sent_seq = dfrag->already_sent + dfrag->data_seq;
	if (after64(sent_seq, msk->snd_nxt))
		WRITE_ONCE(msk->snd_nxt, sent_seq);

The bytes sent for the first time are counted in bytes_retrans, and snd_nxt
moves over them without a bytes_sent update. The normal path, in
mptcp_update_post_push(), updates both:

	msk->bytes_sent += snd_nxt_new - msk->snd_nxt;
	WRITE_ONCE(msk->snd_nxt, snd_nxt_new);

mptcp_diag_fill_info() then reports a mptcpi_bytes_sent that is too low, and
a mptcpi_bytes_retrans that is too high.

This was already possible with partially sent fragments, and can now also
happen with fully sent ones that later get new data.

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but does this
comment in __mptcp_push_retrans() match the code below it?

	/* limit retransmission to the bytes already sent on some subflows */
	info.sent = offset;
	info.limit = READ_ONCE(msk->csum_enabled) ? dfrag->data_len :
						    dfrag->already_sent;

With checksums enabled, the limit is data_len, so bytes never sent before
can be sent as well. This becomes more common now that new data can be
appended to fragments already sent. Could the comment mention the checksum
case?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435%40kernel.org
