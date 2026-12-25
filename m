Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198695;
	b=d1JpjD8DTE/ZP8w7sIa2fD94gAtgj6ace7krUkmh+UJknGO7LusigUr6zYQxm+Z3NasE
	 BZIbyyKr0BNBMKC0DhruWtnfcQifhfhUm/oTjPs+VgesFgeow8PKw/iYurPR1IMTjKvP5
	 8LsSFNoLUa768dhfqerPTUmr/TnJJpXO1tSZik6sPRl0yNHFdMQo9r+BvzGlsuPHTgsSy
	 LWwVN8OWgbchAb8zXXEfQaM5KpHrCo2bk2zxR+XH2GEKb8UM7uyY7cXEpCyHjcWD5V75+
	 RyLJGmGgqLXKoRP6hZPSCm4kBghv9OHuxksC5cRPto2EqgxVS9NYqZRNtWutK+Ly0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198695;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GGpAorKZc1Uz8MD1dI/lQakAd1iWDG2CBGAgUu42JJM=;
	b=UGOSfG+bPhtyRAT6KEG6wcH2H+xZB1eiLUBUEotSKuROMEDl3SDMCzrH+oTZkKHqF5/D
	 +/fzlROihg/quoOpNaWvcA8ys4BInsc6jqMj+wWhJKf4WjlzPJBDf1oDnSmJLbkv0NP3P
	 9TP6SXujrsazMW0hDBhPSSlf5cupQEuhTuD2tZp5vgBlaPtkDhWlBVSPaFvFQkYgNirTk
	 YDqutglLzEmUx3x9nX2ChyPTJjh9AGwxFw0eLVywtuzSetQKu0fODBh5Zi5z/m5cRAnsz
	 jwoJgIk7uZPH21k6EHAVULVnQqhAH+MKgVxWYYvusEgPlVrIYmaLicMy23kAkJu8VfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NggJJ/L7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2FB606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NggJJ/L7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B7C1F000DD;
	Fri, 25 Dec 2026 11:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198695;
	bh=GGpAorKZc1Uz8MD1dI/lQakAd1iWDG2CBGAgUu42JJM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NggJJ/L7CfXQT+Bkx01Dr+ZuEU5z7tJ/UW6TESjzegGJowG508PrJRs0BxHFoZaC0
	 hKaLES0AG7HlHjaIO0/56GAMfbUKN7p8F9PkwSlDAtamok9VcTeAWpYI0y9ze3dKHE
	 VH5HPh1KbTuh6USUIbaDwjCU/e73yXGFTQL++U6/ZiiB9WcLFrcMKZ1r+AJ6yxMRDS
	 TWqpwiLklNwrmgOi6cTgTaSFQ/W5eQEbTzA1xFDaCN622NJRpFemvdh84cggaiebt+
	 rIKGO1Y8Ej2kZU9vr+f18iTo4uK4yL/bhgMSQNyQb4+2i62mZIkZCUGkLBFehvkbhx
	 SNDuaSGniZ/4A==
Subject:
 Re: [PATCH mptcp-net v2 11/16] mptcp: don't pass unmapped data before a reset
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:14 +0000
Message-ID: <179819869481.3131.16645690427285316139@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-11-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-11-92406df01764@kernel.org>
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

- [Low] The commit message's backport note is inaccurate and incomplete.
- [Low] mptcp: __mptcp_move_skbs_from_subflow() drains TCP_CLOSE subflow
  after reset

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the new out-
  of-order check in __mptcp_move_skbs_from_subflow() does not cover the…
- [Medium] This problem wasn't introduced by this patch, but when a
  mapping overrun leads to a successful fallback,…
- [Low] This problem wasn't introduced by this patch, but the comment for
  MPTCP_MIB_DSSCORRUPTIONRESET in net/mptcp/mib.h says "DSS corruption…

--

mptcp: don't pass unmapped data before a reset

When received data goes past the end of its mapping, this commit tries the
fallback before passing the data to the MPTCP socket, and drops the whole skb
if the subflow is reset instead. It also refuses the fallback when this data
is out of order at the MPTCP level.

> Note for the backports: in v6.1 and older, without mptcp_init_skb(), the
> skb has to be removed from the subflow queue before this check, instead
> of in __mptcp_move_skb(): the reset purges this queue.

[Severity: Low]
Is the version range in this note accurate? mptcp_init_skb() also appears to
be missing from the v6.6.y and v6.12.y tags that could be checked (up to
v6.6.137 and v6.12.85), and from v6.17. It is present in v6.18. More recent
stable releases were not available to check.

In those trees, __mptcp_move_skb() still does the __skb_unlink(). If the new
block in __mptcp_move_skbs_from_subflow() is added before that call without
adaptation, could the skb be freed twice?

    mptcp_dss_corruption()
      mptcp_subflow_reset()
        __skb_queue_purge(&ssk->sk_receive_queue);   <- frees the skb
    kfree_skb(skb);                                  <- frees it again

There also seems to be a second dependency, which applies to v6.1 and older
too. Without mptcp_init_skb(), MPTCP_SKB_CB(skb)->map_seq is only written in
__mptcp_move_skb(), so the new ooo test would read leftover TCP_SKB_CB data
and pick between the fallback and the reset arbitrarily.

Could the note cover all the trees without mptcp_init_skb(), and mention that
map_seq has to be set before the ooo test as well?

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
This is a pre-existing issue, but should the description of this counter in
net/mptcp/mib.h be updated?

    MPTCP_MIB_DSSCORRUPTIONRESET,	/* DSS corruption detected, MPJ subflow reset */

mptcp_dss_corruption() increments it without looking at the subflow type. The
initial MP_CAPABLE subflow can be reset here too, when mptcp_try_fallback() is
refused because of map_old, old_data_pending or a non-empty out_of_order_queue,
and now also when ooo is true.

>  		mptcp_subflow_reset(ssk);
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
This isn't a bug introduced by this patch, but can a fallback still be
accepted with out-of-order data when the msk is owned by the user?

In that case, mptcp_data_ready() calls:

    __mptcp_move_skbs_from_subflow(msk, ssk, false);

so ooo is always false here. The remaining ordering check is in
__mptcp_try_fallback():

    if (!RB_EMPTY_ROOT(&msk->out_of_order_queue))
        return false;

This queue does not contain the current skb, the skbs in msk->backlog_list, or
the ones already spliced by the msk owner.

For example, with a single subflow:

    __mptcp_add_backlog() drops an skb, backlog_len is over the limit
    the next skb goes past the end of its mapping
    mptcp_try_fallback() succeeds
    __mptcp_add_backlog() queues this skb, the limit is now ignored
    __mptcp_move_skb() later sees map_seq after msk->ack_seq
      mptcp_data_queue_ofo()

Would the receive side of this connection then stall on the missing data?

The notes below the --- line describe this case as not new and theoretical
with a single subflow. The commit message says that out-of-order data is
refused as well, without this exception. Could it be mentioned there?

> +
> +				DEBUG_NET_WARN_ON_ONCE(1);
> +				mptcp_dss_corruption(msk, ssk, ooo);
> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);
> +					goto next;
> +				}
> +			}

[Severity: Low]
Can this loop keep processing data from a subflow that was meant to be
reset?

mptcp_subflow_reset() returns early if the subflow is already closed:

    if (ssk->sk_state == TCP_CLOSE)
        return;

In that case, subflow->resetting is not set and ssk->sk_receive_queue is
not purged. The current skb is dropped here, but the code after the next
label then calls mptcp_subflow_data_available(), and the loop continues
with the following skb.

This seems reachable once mptcp_shutdown_subflows() has been called,
because it doesn't set subflow->closing. For example, with the subflow
in FIN_WAIT2, skb2 carrying the FIN is received out of order, then skb1
fills the hole and goes past the end of its mapping:

    tcp_data_queue()                  <- queues skb1
      tcp_ofo_queue()                 <- queues skb2
        tcp_fin()
          tcp_time_wait()
            tcp_done()                <- ssk is now in TCP_CLOSE
              subflow_state_change()
                mptcp_data_ready()
                  __mptcp_move_skbs_from_subflow()

skb1 is dropped and MPTCP_MIB_DSSCORRUPTIONRESET is incremented, but
skb2 is still handled:

- If skb2 has no DSS, subflow_check_data_avail() calls
  mptcp_try_fallback(). If the fallback was refused for skb1 only
  because ooo was true, it can now be accepted: skb1 has been dropped
  instead of being added to msk->out_of_order_queue. The connection is
  then marked as fallen back just after having counted a reset.

- If skb2 is mapped at msk->ack_seq and own_msk is true,
  __mptcp_move_skb() adds it to the msk receive queue. mptcp_recvmsg()
  reads this queue before checking SOCK_DONE, so the application could
  still get this data.

The notes below the --- line say this is harmless, because the subflow
is closed after having received all the data of the MPTCP connection. The
impact is indeed limited, as the msk is already in TCP_CLOSE, but does
this reasoning also cover the late fallback and the extra data queued to
the msk?

Would it make sense to stop the loop here, and to drop what is left in
ssk->sk_receive_queue, when the fallback is refused and the subflow is
already closed? Or is there a reason to keep processing this data?

[Severity: Medium]
This is a pre-existing issue, but what happens when the fallback succeeds here
and the same skb carries the TCP FIN?

The whole skb is passed to the msk, but subflow->map_data_len still only
covers the mapped part. __mptcp_move_skbs_from_subflow() adjusts it at the top
of the loop, only if the fallback was already done at that point.

With 1000 bytes plus a FIN, and a mapping covering 500 bytes at sequence A:

    __mptcp_move_skb()
      msk->ack_seq = A + 1000

    mptcp_subflow_data_available()
      subflow_sched_work_if_closed()
        mptcp_update_rcv_data_fin(msk, subflow->map_seq +
                                  subflow->map_data_len, true)
          msk->rcv_data_fin_seq = A + 500

mptcp_pending_data_fin() then requires a strict equality:

    if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

Does this mean the emulated DATA_FIN is never processed, and a blocking reader
never gets the EOF?

The notes below the --- line say this is not new, and will be fixed by "mptcp:
fallback: map the data past its mapping", to be sent later. That fix is not
part of this series.

>  
>  			if (own_msk) {
>  				mptcp_subflow_lend_fwdmem(subflow, skb);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
