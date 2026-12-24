Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089155;
	b=NEWQ+fWQc6ag09QpabhaB5TXaRXu5+eRgBkFifXYBrnXpSlrqnkdW7LA4rmNU80j05az
	 XjSS8bHpkrozP19M+XXz4Im5cp6LDahUrBD4WV16Y7AEGa46d4+3Pr7pI+MyylzFYTX+R
	 XrWwMKphemBBbUslKeJlHOj+8upQCSM7PE7Dm6wo7MUjZnFyo7OrVVMMGASVq36KF5/18
	 LfOcTnIB+TUXmso9ge/pKaeN/7c5Q4q4em5gFPDlmw25rT4v+4TQL56V08DUiuT8t38Gk
	 QDaSrMv4BPVzzotE0817sNIHFrn1+LuusDb7EeAj5tX18rRZSo+lV9aK1keW1NXrNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089155;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S3ovfbPa+tRoMy54F7rLcoBEk1IdSaGOHtiQmiU2WQQ=;
	b=tiEoB+W+r5yllBv+X8G/sTWGMQ+lcH95w0kweX/dKUY7OPtZ55ZNZV+y79I9xifnGj2u
	 hzVCU0voffeQkj7a+o1KChk7aX3Pk4yH39Mpqo6vewoTYBYVXL1XayDuRFkgx7LAeBYcx
	 foc7qpriGRoZPksmk167XXkFb+u7NkVQ7E+Mf3jerOkgo2QgOITiJ35cEkGJw6DcUlSN8
	 3gPXgoJrqjTwT8QUfVKGYm+2yKBerdzuezGIKiiruUMjZflebOqNz+SqgqST6JMnbOIOq
	 9Ubg03AKmj9jCXmzI+2uniz6L5CimRxA2ahTY2l+HYaWGKCCoYYwQ1XCFK0cSfZ3IaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7o0trv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E18E606A33B
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7o0trv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24D71F000DE;
	Thu, 24 Dec 2026 05:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089154;
	bh=S3ovfbPa+tRoMy54F7rLcoBEk1IdSaGOHtiQmiU2WQQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B7o0trv2iE8R7zJCejObrVAQLvvgG6+rzlE5W8TCzlGx6aFsZ0B2U1HpuB2+OAUm3
	 0ugcEkPRQVjUtqs+CdqavREmVSiPyS/tAjKdU8IDP2Yk9H8CSROvHrTO6uKOT3NKtH
	 EodxPHYpY8c286u+zX9rYc8gh3t9p4mEjOyXbHAm8uUsTYYUfIDOxff4eiyTo47SQj
	 dZaqSEDUJKFAswiL2ft44gQSfZVZ8t6eD6BPS0Vy4nTozlxvATTEOphN/bBoWRDSBW
	 hAOuFMSvPyvUoWVypD0Rq2wua8PYKB9zRclO+AG6PUIQGly6vtvPqM3tgiqu3/+XIS
	 ZXkL6Etxbi7zg==
Subject:
 Re: [PATCH mptcp-net 10/13] mptcp: don't pass unmapped data before a reset
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:34 +0000
Message-ID: <179808915420.3131.10787922346699888595@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-10-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-10-1869f51c504b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new out-of-order check does not cover the backlog path.
- [Low] The changelog does not say that the correctly mapped prefix of
  the skb is dropped too.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a successful
  fallback on a final skb that goes past its mapping makes the MPTCP…
- [Medium] This problem wasn't introduced by this patch, but
  DEBUG_NET_WARN_ON_ONCE(1) in __mptcp_move_skbs_from_subflow()…
- [Low] This problem wasn't introduced by this patch, but the comment at
  validate_seq in get_mapping_status() (net/mptcp/subflow.c) says the…
- [Low] This problem wasn't introduced by this patch, but net/mptcp/mib.h
  describes MPTCP_MIB_DSSCORRUPTIONRESET as "DSS corruption detected,…

--

mptcp: don't pass unmapped data before a reset

When received data goes past the end of its DSS mapping, this commit tries the
TCP fallback before passing the data to the MPTCP socket, and drops the data
if the subflow is reset instead. It also refuses the fallback when this data
is out of order at the MPTCP level.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 92bd78e5575d5..aeae6128811b4 100644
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
net/mptcp/mib.h be updated? It currently says:

	MPTCP_MIB_DSSCORRUPTIONRESET,	/* DSS corruption detected, MPJ subflow reset */

mptcp_dss_corruption() increments it for any subflow on which the fallback is
refused, without checking subflow->mp_join. The new ooo condition adds another
case where the initial MP_CAPABLE subflow is reset and counted here.

>  		mptcp_subflow_reset(ssk);
>  	}
> @@ -843,6 +844,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
>  			size_t len = skb->len - offset;
>  
>  			mptcp_init_skb(ssk, skb, offset, len);
> +			seq += len;
> +
> +			if (unlikely(map_remaining < len)) {

[Severity: Low]
This isn't a bug introduced by this patch, but the comment in
get_mapping_status() (net/mptcp/subflow.c) suggests this branch cannot be
reached:

validate_seq:
	/* we revalidate valid mapping on new skb, because we must ensure
	 * the current skb is completely covered by the available mapping
	 */
	if (!validate_mapping(ssk, skb)) {

validate_mapping() only checks that copied_seq falls inside the mapping, and
never looks at the end of the skb. A partially mapped skb is then accepted as
MAPPING_OK and handled here.

Could that comment be adjusted to match what is really checked?

> +				bool ooo = own_msk &&
> +					   after64(MPTCP_SKB_CB(skb)->map_seq,
> +						   msk->ack_seq);

[Severity: High]
Can out-of-order data still trigger a fallback when own_msk is false?

In __mptcp_move_skbs_from_subflow() (net/mptcp/protocol.c), ooo is always
false when mptcp_data_ready() runs while user context owns the msk socket:

	} else {
		__mptcp_move_skbs_from_subflow(msk, ssk, false);
	}

The only ordering check left is then the one in __mptcp_try_fallback():

	if (!RB_EMPTY_ROOT(&msk->out_of_order_queue))
		return false;

That queue contains neither the current skb, nor the out-of-order skbs still
in msk->backlog_list.

Take a single MP_CAPABLE subflow, with a hole at the MPTCP level, e.g. because
__mptcp_add_backlog() dropped an earlier skb over the backlog limit, or because
the peer sent a DSS ahead of ack_seq. If the next skb goes past its mapping
while the msk is owned by user context:

__mptcp_move_skbs_from_subflow(own_msk = false)
  ooo = false
  mptcp_dss_corruption()
    mptcp_try_fallback()        <- succeeds
  __mptcp_add_backlog()         <- skb queued with its unmapped tail

and later, when the backlog is processed:

__mptcp_move_skbs()
  __mptcp_move_skb()            <- map_seq is after ack_seq
    mptcp_data_queue_ofo()

Nothing fills the hole after a fallback, and the following dummy mappings are
also ahead of ack_seq. Does the receive side then stall permanently?

The changelog says:

  If this data is out of order at the MPTCP level, it is no longer in the
  queue checked to refuse the fallback, so refuse it as well.

This seems to be done on only one of the two receive paths. With own_msk set,
the same skb leads to a reset.

A plain comparison with ack_seq would not be enough for the backlog case, as
in-order data still in the backlog also makes map_seq go past ack_seq. Could
the backlog contents be taken into account, or the fallback be refused when
contiguity cannot be established?

> +
> +				DEBUG_NET_WARN_ON_ONCE(1);

[Severity: Medium]
This is a pre-existing issue, but can a remote peer trigger this warning
directly?

In __mptcp_move_skbs_from_subflow() (net/mptcp/protocol.c), it is reached
whenever the received data goes past the end of its DSS mapping, i.e. when
map_remaining < len. That depends on the data length sent by the peer, or on a
middlebox dropping the options of some segments.

With CONFIG_DEBUG_NET, DEBUG_NET_WARN_ON_ONCE() is a real WARN_ON_ONCE(), so
this gives a one-time splat and a taint, or a panic with panic_on_warn.

The DSSCorruptionFallback and DSSCorruptionReset MIB counters already report
this event. Is the warning still needed?

> +				mptcp_dss_corruption(msk, ssk, ooo);
> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);

[Severity: Low]
This isn't a runtime bug, but should the changelog mention that the correctly
mapped part of the skb is dropped too?

When map_remaining < len and the fallback is refused,
__mptcp_move_skbs_from_subflow() (net/mptcp/protocol.c) frees the whole skb
here. This includes the first map_remaining bytes, which have a valid data
sequence number and were passed to the MPTCP socket before this patch.

The subject and the comment above only mention unmapped data, and the
changelog says:

  To fix this, drop this data before a reset: as it is not acked at the
  MPTCP level, the peer sends it again on another subflow.

That is not the case when no other subflow is left. This exception is only
mentioned in the notes below the --- line, which will not be in the git
history.

Could this be stated in the changelog, or could the mapped part be delivered
and only the tail dropped?

> +					goto next;
> +				}
> +			}

[Severity: High]
This is a pre-existing issue, but should subflow->map_data_len be updated here
when the fallback succeeds?

In __mptcp_move_skbs_from_subflow() (net/mptcp/protocol.c), it is only
adjusted if the fallback was already done at the start of the iteration:

	if (__mptcp_check_fallback(msk)) {
		...
		map_remaining = skb->len;
		subflow->map_data_len = skb->len;
	}

When mptcp_dss_corruption() does the fallback later in the same iteration, the
whole skb is delivered and ack_seq advances by len, but map_data_len keeps the
shorter DSS length.

If this skb also carries the TCP FIN, subflow_sched_work_if_closed()
(net/mptcp/subflow.c) emulates a DATA_FIN behind ack_seq:

	mptcp_update_rcv_data_fin(msk, subflow->map_seq +
				  subflow->map_data_len, true))

while mptcp_pending_data_fin() requires strict equality:

	if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {

For example, with 1000 bytes and a FIN, and a mapping covering only 500 bytes,
ack_seq is map_seq + 1000, but rcv_data_fin_seq is map_seq + 500.

Would the DATA_FIN then never be processed, leaving the msk without
RCV_SHUTDOWN and a blocking read() waiting forever instead of returning 0?

__mptcp_close_subflow() skips a TCP_CLOSE_WAIT subflow in fallback, so the
worker does not seem to recover from this.

>  
>  			if (own_msk) {
>  				mptcp_subflow_lend_fwdmem(subflow, skb);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
