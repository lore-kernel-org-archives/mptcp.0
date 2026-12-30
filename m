Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634731;
	b=1MT+uaOODf049J/4qI8K9fWrDdZ3eFmJIA4ywISsXulsLNgoxs9NrJHhSlU7f7SLTb08
	 eIYEBcIXk/5rsWs4Qgq9fpOXpy/tEQDoDwbeyL3KhmyAiQs2Zjir7JH4vXNFmMLa242DZ
	 JCE61K7ujafGE0gdMnQB5ARh5ogGvyyDr6h9Qg4181v6RNG7r1DtyT5mqRp4qhb5jigLg
	 DD3Yjkdq0Mq50rKLW/ltmROsUH7q21s+8Xpi5Bh6ljWP5sfRQ/y0AQ/eyjnC88bq3yqhA
	 wUvPpOU1079HIOxksIe0cotvrvstOiTkvCI+2vh5LHJlhsKIinURirJLRT4soVrQe+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z1xPaFJjhjPEGrNGbOk+fXty/dJ3oyKNSuwIsMtJwxk=;
	b=1NYfPUjdYpF5kufRyi+rTgua5aHnD2O0b0sZ7nN7mes/OarMdfQ83sRZl26/6jRiOvky
	 qsjs6MDczMwxYgUAxQfM0FT0+6A040Ep9mc+4NIIccLKyA8XoPCWySVIuP6M/ltX7+sfU
	 Q1Ro8yIaIaWZyNzEJSLsXSA14IWWGkvp0qQua/HILDr59ps2RaAC+/fOKDHNEXvWOxKfW
	 j/8/dSfqjfyWz7VS2Xqcic34giA2vYzJvBRKEjWTMoQz54lWXQRZzbV7PyFO1dbAOUZJY
	 wzGoSW8WRynEzvFgM8Hnus+sdcISEPGcNbLiIGaAdBuQwRBzn/JdMWrG2R63SCAmyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVmiGKhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1621606A682
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVmiGKhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890C61F000D9;
	Wed, 30 Dec 2026 12:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634731;
	bh=Z1xPaFJjhjPEGrNGbOk+fXty/dJ3oyKNSuwIsMtJwxk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JVmiGKhr0skB2c7VG2jIF4nRXho9ByxTOGrHL6SAXDC2qUnbSTY80DWu56As5AG1q
	 A/XsEPuah2dJCgy83nXb6szfclEsjc2MbrcoHG8Euy2HTzyliZq1DkKzI4Xd2IqUb9
	 g+IkVyATS9x/NWi74YNTdZYbtO+jItVOiPiYxswsBVaetwvjtvnw305mvuhei+rHEw
	 IPJRrV3+ukTd+hD0N39TitcBug9RYlI0Ii+w+bx3ZM6IT5EHfqEty8aGEFn9DEo8j/
	 KOP48g7yWTmyjtkAstsZes+kju61RXv8rMLJSbSyFkdV6VeX1wocu9PnxjO3y/K+9L
	 OndNDf7L+F1xw==
Subject:
 Re: [PATCH mptcp-net v4 07/19] mptcp: forbid fallback when queuing an MP_JOIN
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:31 +0000
Message-ID: <179863473114.3131.17894371940089385310@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-7-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-7-de3bfa0879d9@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At the reviewed commit, the new refusal in the owned branch of
  mptcp_finish_join() (net/mptcp/protocol.c) reaches…

Pre-existing issues:
- [High] At the reviewed commit, mptcp_disconnect()
  (net/mptcp/protocol.c) does not drain msk->join_list.
- [Medium] This problem wasn't introduced by this patch, but when
  mptcp_finish_join() (net/mptcp/protocol.c) queues a passive MP_JOIN on…
- [Low] This problem wasn't introduced by this patch, but a passive
  MP_JOIN refused by __mptcp_flush_join_list() (net/mptcp/protocol.c) is…
- [Low] The comment re-indented in mptcp_finish_join()
  (net/mptcp/protocol.c) says that __mptcp_flush_join_list() "will…
- [Low] This problem wasn't introduced by this patch, but the comment on
  fallback_lock in struct mptcp_sock (net/mptcp/protocol.h) says that…

--

mptcp: forbid fallback when queuing an MP_JOIN

This commit clears allow_infinite_fallback as soon as a passive MP_JOIN
subflow is queued on the join list, instead of waiting for the MPTCP socket
to be released. It also refuses the subflow at that time if the socket is no
longer in TCP_ESTABLISHED, or if additional subflows are not allowed.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index e1f8da8fbf7ff..7d9415937f7c5 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -4367,14 +4367,24 @@ bool mptcp_finish_join(struct sock *ssk)
>  			mptcp_sock_check_graft(parent, ssk);
>  		}
>  	} else {
> -		sock_hold(ssk);
> -		list_add_tail(&subflow->node, &msk->join_list);
> -		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
> +		/* its data can be received before flushing the join list */
> +		spin_lock_bh(&msk->fallback_lock);
> +		ret = inet_sk_state_load(parent) == TCP_ESTABLISHED &&
> +		      msk->allow_subflows;

[Severity: Medium]
Can this new refusal trigger the extra_subflows warning when it races with
mptcp_disconnect()?

Before this patch, the owned branch of mptcp_finish_join() never failed. It
can now reach mptcp_pm_close_subflow() after the counter has been cleared:

softirq
mptcp_finish_join()
  mptcp_pm_allow_new_subflow()
    pm->extra_subflows++;

msk owner
mptcp_disconnect()
  mptcp_set_state(sk, TCP_CLOSE);
  mptcp_pm_data_reset(msk);
    memset(&pm->reset, 0, sizeof(pm->reset));    <- without pm.lock

softirq
mptcp_finish_join()
  ret = false, the msk is owned and in TCP_CLOSE
  mptcp_pm_close_subflow(msk);
    __mptcp_pm_close_subflow()
      WARN_ON_ONCE(msk->pm.extra_subflows == 0)

The notes under the changelog mention this case, and it is resolved later in
the series by "mptcp: pm: tolerate extra_subflows reset on disconnect".

Should that patch come before this one, so the warning is not reachable in
between?

[Severity: Low]
This is a pre-existing issue, but the new code reads allow_subflows under
fallback_lock, while the comment for this lock in struct mptcp_sock
(net/mptcp/protocol.h) names a field that does not exist:

	spinlock_t	fallback_lock;	/* protects fallback,
					 * allow_infinite_fallback and
					 * allow_join
					 */

Should allow_join be allow_subflows here? The comment comes from commit
afbefa78d049, which also added allow_subflows.

> +		if (ret)
> +			msk->allow_infinite_fallback = false;

[Severity: Medium]
This isn't a bug introduced by this patch, but should MPTCP_JOINED also be
set when the passive MP_JOIN is queued?

In mptcp_finish_join(), only allow_infinite_fallback is updated at queue
time. MPTCP_JOINED is set later, when the join list is flushed:

__mptcp_flush_join_list()
  __mptcp_finish_join()
    mptcp_subflow_joined()
      set_bit(MPTCP_JOINED, &msk->flags);

In between, the msk owner can be in the transmit path and resend old data.
mptcp_sendmsg_frag() then still assumes that the peer may have fallen back:

	if (unlikely(before64(data_seq, msk->snd_nxt) &&
		     !test_bit(MPTCP_JOINED, &msk->flags) &&
		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {

If data was acked without MPTCP options on that subflow, can it be reset with
MPTCP_RST_EMIDDLEBOX, even though the established join rules out a fallback?

The notes of commit e06429079e33 ("mptcp: don't resend data acked without
MPTCP opts") describe this limitation: "with a passive join processed while
the MPTCP socket is owned, the reset is only disabled at release time".

> +		spin_unlock_bh(&msk->fallback_lock);
>  
> -		/* In case of later failures, __mptcp_flush_join_list() will
> -		 * properly orphan the ssk via mptcp_close_ssk().
> -		 */
> -		mptcp_sock_check_graft(parent, ssk);
> +		if (ret) {
> +			sock_hold(ssk);
> +			list_add_tail(&subflow->node, &msk->join_list);
> +			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);

[Severity: High]
This is a pre-existing issue, but what happens to a subflow queued here if
the msk owner is about to run, or is running, mptcp_disconnect()?

If the MP_JOIN is queued by mptcp_finish_join() while the msk is still in
TCP_ESTABLISHED, mptcp_destroy_common() only closes the subflows from
conn_list, and mptcp_disconnect() then does:

	msk->allow_subflows = true;
	msk->allow_infinite_fallback = true;
	...
	msk->cb_flags = 0;

This drops MPTCP_FLUSH_JOIN_LIST, so mptcp_release_cb() does not call
__mptcp_flush_join_list(). If its loop is entered because of the backlog,
join_list is spliced onto an on-stack list, still without being flushed.

The established subflow then stays linked to the msk, with the fallback
allowed again. Can data with a bad checksum on it still reach this warning in
mptcp_subflow_fail() (net/mptcp/subflow.c)?

	if (WARN_ON_ONCE(ssk != READ_ONCE(msk->first)))

Can data without DSS also still force a fallback, and are the ssk and msk
references leaked?

This is resolved later in the series by "mptcp: close the subflows from the
join list", which drains join_list in mptcp_destroy_common().

[Severity: Low]
This isn't a bug introduced by this patch, but should the deferred refusal
use the same reset reason as the immediate one?

If the msk leaves TCP_ESTABLISHED before the subflow is queued,
mptcp_finish_join() sets the reason:

	subflow->reset_reason = MPTCP_RST_EPROHIBIT;

If the msk leaves TCP_ESTABLISHED after that, the refusal is done in
__mptcp_flush_join_list(), which does not set reset_reason:

	if (!__mptcp_finish_join(msk, ssk))
		mptcp_subflow_reset(ssk);

The reason sent to the peer in MP_TCPRST then depends on the timing.

> +
> +			/* In case of later failures, __mptcp_flush_join_list()
> +			 * will properly orphan the ssk via mptcp_close_ssk().
> +			 */

[Severity: Low]
This is a pre-existing issue, as the comment is only re-wrapped here in
mptcp_finish_join(), but is it accurate?

On failure, __mptcp_flush_join_list() calls mptcp_subflow_reset(), not
mptcp_close_ssk(). mptcp_subflow_reset() returns early if the ssk is already
in TCP_CLOSE, and otherwise leaves the close to the worker via
MPTCP_WORK_CLOSE_SUBFLOW.

This is resolved later in the series by "mptcp: detach refused MP_JOIN
subflows from the socket", which replaces this comment.

> +			mptcp_sock_check_graft(parent, ssk);
> +		}
>  	}
>  	mptcp_data_unlock(parent);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
