Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355465;
	b=nSpEetz1mgymQpF3tm7CTnCKk5tAXqT91gadq3nv4L4FBTyqxZ0xvVkXuSzTNcTk8QhU
	 LOT+ORuG9cCv2R3UXKbbmRfRKe2F0ali7kacAj28uV9ly3mcGI05gicpuCLncfux9GzeB
	 ijWxfcsx0KrbHOSaj8g4kdQ1NBRpo6PEDl/3pdJS5hVyM6zKS88qtwpWsfwq39Fr2gkpI
	 mvKDdW5IVk2hHqisuFP5EYwAOgFZzmGLwkV2Bxaa9tQKnbasbgIQvofBR2SQ+Jx9VUqZB
	 mONqeRNLCII0Ygzh8G78t4WLjKEyZ8xk2Fd3dOOmNNGS4RgJ0g9Q4lzIoIN5P0s+6KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pdVAcCiRryu0ymrqP9lUaBWCaEVAT11HYWGxGku9t1U=;
	b=gi80oItteK6wWvHdOz9B+oxvzXzaqge32/z24NuVB1kFFRPBXFwr95GFkUfJfZ0gJxDV
	 fhKhQ2VyG8OrE0N/URQ6HEHsmwMFFa5csnMPclipZjIqfeJxr84AG0kAi61jvyDLjaAKU
	 lAK9r7ICkMRvo02FMGqusDtGvJSme+NpxZ2er+6vmwrDYRjRCL1hrzl7bnXkjGyuDTfL2
	 IlPrLxk+R0ObC2k8WsHK0YC/zrnzFtY83uLqT0vOwkj4qxu7ZJXoaOW3QX8v6izHPc9N1
	 /0Mi4Py2LoFvCqqJ1mXiSYc+i2H/sLCoZ7+exaZmhzncCY5Tj1J7iHVK7ApZ/rIYESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN7vq06u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD965606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN7vq06u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944FC1F000D9;
	Sun, 27 Dec 2026 07:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355465;
	bh=pdVAcCiRryu0ymrqP9lUaBWCaEVAT11HYWGxGku9t1U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eN7vq06uNJBu083eRY7eAboQV8gvHD6YsEHV6T3rh+1vASh8ruVGfo9rMc7Yfx3Ui
	 +e9AIoWd5KSqeXfO9d6QmwI1M+Pl8L3kBo2NFK+kY+8rUHv82gmOPuuW5MJv3sBrbX
	 9GteKD4NeegrxAPvNX7LN0stHFVhPRFsBr9MpsDKtsYhMc/2pQH8+z8xTa1uVkMhVL
	 0aSMRr8P77aUjtuDFMmtwohdHNE5VVbyC18QdwGftA5Db0DjpEkA1qWfOwbHaF2Fo9
	 24QHz+B/xXySlDlXVcYBGZDS8xbRwHJswGBFKciq8y6k/sqls7RD73SnvPihDX926E
	 ADpILZiJv88Ww==
Subject:
 Re: [PATCH mptcp-net v3 12/19] mptcp: don't pass unmapped data before a reset
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:05 +0000
Message-ID: <179835546517.3131.6191210585319774426@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-12-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-12-1a7bf2a84b41@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The out-of-order guard added in
  __mptcp_move_skbs_from_subflow() (net/mptcp/protocol.c:850) is only…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but when an skb
  carrying both data past its mapping and a TCP FIN triggers a…
- [Low] This problem wasn't introduced by this patch, but
  mptcp_dss_corruption() (net/mptcp/protocol.c:748-755) resets the…
- [Low] This problem wasn't introduced by this patch, but the comment for
  MPTCP_MIB_DSSCORRUPTIONRESET (net/mptcp/mib.h:38) says "DSS corruption…

--

mptcp: don't pass unmapped data before a reset

When received data goes past the end of its mapping, this commit tries the
fallback to TCP before passing the data to the MPTCP socket. If the fallback
is refused, the subflow is reset and the whole skb is dropped, including its
mapped part. The fallback is also meant to be refused when this data is out
of order at the MPTCP level.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index db4f31f8ffed2..af757fec53a27 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -745,9 +745,10 @@ static void mptcp_check_data_fin(struct sock *sk)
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
This is a pre-existing issue, but should the comment for this counter in
net/mptcp/mib.h be updated? It currently says:

	MPTCP_MIB_DSSCORRUPTIONRESET,	/* DSS corruption detected, MPJ subflow reset */

mptcp_dss_corruption() has no mp_join check, so the counter is incremented
for any subflow whose fallback is refused.

That includes the initial MP_CAPABLE subflow, for example when map_old or
old_data_pending is set, when msk->out_of_order_queue is not empty, or now
when ooo is true.

>  		mptcp_subflow_reset(ssk);

[Severity: Low]
This isn't a bug introduced by this patch, but could mptcp_dss_corruption()
set subflow->reset_reason and subflow->reset_transient before calling
mptcp_subflow_reset()?

The comparable DSS error path sets both:

net/mptcp/subflow.c:subflow_check_data_avail() {
    ...
	subflow->reset_transient = 0;
	MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
	subflow->reset_reason = status == MAPPING_NODSS ?
				MPTCP_RST_EMIDDLEBOX :
				MPTCP_RST_EMPTCP;
    ...
}

mptcp_established_options_rst() then copies these two fields into the
MP_TCPRST option.

When a middlebox strips DSS options, the data runs past its mapping and the
fallback is refused, the peer would normally get MPTCP_RST_EUNSPEC instead of
a more specific reason.

>  	}
> @@ -843,6 +844,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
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
Can the fallback still succeed with out-of-order data when the msk is owned
by the user? In that case, mptcp_data_ready() does:

	} else {
		__mptcp_move_skbs_from_subflow(msk, ssk, false);
	}

so own_msk is false, and ooo is always false. The only ordering check left is
this one in __mptcp_try_fallback():

	if (!RB_EMPTY_ROOT(&msk->out_of_order_queue))
		return false;

This doesn't see a hole with nothing queued after it yet, nor data in
msk->backlog_list or in the list already spliced out by the msk owner. It can
also race with mptcp_move_skbs(), which releases the data lock while moving
the spliced skbs, possibly to the out-of-order queue.

Could this sequence stall the receive stream on a single MP_CAPABLE subflow?

  1. In-sequence data already acked at the TCP level is dropped at the MPTCP
     level, leaving a hole.

  2. The next skb exceeds its mapping while the msk is owned by the user:

     mptcp_data_ready()
       __mptcp_move_skbs_from_subflow(msk, ssk, false)
         mptcp_dss_corruption(msk, ssk, false)
           mptcp_try_fallback()       <- succeeds
         __mptcp_add_backlog()

  3. When the backlog is processed, __mptcp_move_skb() finds map_seq after
     ack_seq, and moves the skb to the out-of-order queue.

After the fallback, DSS mappings are ignored and data sequence numbers are
derived from the subflow sequence, so a retransmission at the MPTCP level can
no longer fill the hole, and ack_seq stops advancing.

The commit message says:

> If this data is out of order at the MPTCP level, it is no longer in the
> queue checked to refuse the fallback, so refuse it as well.

The exception for a msk owned by the user is only mentioned below the ---
line, which won't be in the git history. Could it be described in the commit
message?

That note also links this case to the backlog being over its limit. Can't the
same hole be created without any backlog overflow, by this drop in
__mptcp_move_skb()?

	if (!mptcp_try_rmem_schedule(sk, skb)) {
		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
		mptcp_drop(sk, skb);
		return false;
	}

Note that comparing map_seq with ack_seq alone would not be enough when the
msk is owned, because valid in-order data can still be in the backlog.

> +
> +				DEBUG_NET_WARN_ON_ONCE(1);
> +				mptcp_dss_corruption(msk, ssk, ooo);
> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);
> +					goto next;
> +				}

[Severity: Medium]
This is a pre-existing issue, but when the fallback succeeds here and the skb
also carries a TCP FIN, should subflow->map_data_len be extended to cover the
data past the mapping?

The existing adjustment at the top of the loop is skipped, because the
fallback was not active yet at that point:

	if (__mptcp_check_fallback(msk)) {
		...
		map_remaining = skb->len;
		subflow->map_data_len = skb->len;
	}

With a mapping starting at S with a length M, and a payload of length L > M,
ack_seq advances to S+L. The emulated DATA_FIN is then placed at S+M:

net/mptcp/subflow.c:subflow_sched_work_if_closed() {
    ...
	    mptcp_update_rcv_data_fin(msk, subflow->map_seq +
				      subflow->map_data_len, true))
    ...
}

mptcp_pending_data_fin() requires an exact match:

	if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

so the DATA_FIN is never processed. __mptcp_close_subflow() also skips
TCP_CLOSE_WAIT subflows after a fallback, so the worker doesn't complete the
receive shutdown either.

Would the application then read all the data without ever getting EOF?

The notes below the --- line already mention this, with a fix to be sent
later: "mptcp: fallback: map the data past its mapping".

> +			}
>  
>  			if (own_msk) {
>  				mptcp_subflow_lend_fwdmem(subflow, skb);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
