Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675155;
	b=Zda5gKxnTMPBK31+6DP8eiJdAlH64GtyX5RJEHuK8g21LTIp72sOa74Cg1JmXzlSz6fT
	 Hg6jfQXwqIrFMV1EQxK5DEV1FP1BTYXsquwA4n/5cq8wDohOB0H9dpUwWSM35daPUf8wP
	 wmIbUCGtwdCWr1lUcNQvH6rKXn1vvb8RGGrLAvfyLcFJQUBqo3nLoyrnD89oDYoCgmsyR
	 dq9cRT5TSDCMOzN0YjxVBojqd9kZZk0xvvm45oiVB4yGdk8kR7zMAP8+vFyD9CZYbpNz6
	 NSm7/D8N11E93iUTJ3x39t8C3JgVV8wB43OKa2w0OCpHhv1nil3pjGhwv9SICm0uZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675155;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q9WgL9BJwW1XGl2LaVNjCUyKOfRWjKFhRnO2kuJNPiE=;
	b=P+15gEEblrBCJw8WWVo4VYC9mMYpR7khGFzTagxo6REEtrkMGnJpPxYVxrqMmSqm74bZ
	 qi9h2Lw1tai+q2OaQRZ3dLJU/nJASd6sN4BIKvd1ym1e2+cGk9O/N0Ht1lC2qhsgSFG5P
	 1qonVbGnCojp+ePmdBe6hF6Mvl4qkVEkYZK2YVS7WPAypwy+kmJIZOaSF4QnV5hoYdlKy
	 Qerq3tiOC3mkzw4Up3OGoTVUKHZUO6tWhedUM1bF2x5OblQ6R8wVoOMQ7aMgoxwi14ND5
	 wXx8SxgL4KnMaHH0WDFfOc8Wp4oXPgON4hV75OXi5imylircOL8F3/BFwDJt8SI6HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSVMK0Rw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69F8606A68D;
	Wed, 30 Dec 2026 23:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSVMK0Rw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1CF1F000DA;
	Wed, 30 Dec 2026 23:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675154;
	bh=Q9WgL9BJwW1XGl2LaVNjCUyKOfRWjKFhRnO2kuJNPiE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RSVMK0Rw084nmpwPkaXLNJTXVX+l01DwVFzPz7UrGwSfx9ONnAuvViSSO/MxGP6sz
	 epSrVv0SlVXXBdTV/svnvaUpUqjadK1n4M7G15kg3CDi18fUeJ7MlffiyFuP++Il1X
	 9nT7I98G5ckHckWDsV5iPmd65hmZmgXTKi8gdXWpBkh2RwI6i8Wmag7aR6lxZs2Tru
	 gtWb3MJ/MGbNlw20ICZc36fq7V22FU2Chysb1r9vFsTpAlSYWil9NmcDKR2/MgE2Dr
	 dodQCc/FRiS2VxSmYFC3/3OH6OhJDD04aQBGiZEyyuU4YIa+8jFeD3PUCzEMx0llpx
	 8IsEwGrYnrmiA==
Subject: Re: [PATCH net 03/11] mptcp: forbid fallback when queuing an MP_JOIN
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 23:59:13 +0000
Message-ID: <179867515341.2435140.14268781714972869153@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-3-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-3-ab56669a26ee@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

Unanswered issues:
- [Medium] At this commit, the new refusal path in the user-owned branch
  of mptcp_finish_join() can trigger WARN_ON_ONCE(msk->pm.extra_subflows…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  mptcp_disconnect() does not drain msk->join_list.
- [Low] This problem wasn't introduced by this patch, but the comment it
  moves in mptcp_finish_join() is inaccurate at this commit.
- [Low] This problem wasn't introduced by this patch, but the comment on
  fallback_lock in struct mptcp_sock says the lock protects…

--

mptcp: forbid fallback when queuing an MP_JOIN

This commit forbids the fallback to TCP as soon as a passive MP_JOIN subflow
is queued on the join list, instead of waiting for the msk socket to be
released. It also refuses the subflow at that point if the msk is no longer
in TCP_ESTABLISHED or if new subflows are not allowed.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 47860d6ac74d0..ee6710348ab0b 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -4299,14 +4299,24 @@ bool mptcp_finish_join(struct sock *ssk)
>  			mptcp_sock_check_graft(parent, ssk);
>  		}
>  	} else {
> -		sock_hold(ssk);
> -		list_add_tail(&subflow->node, &msk->join_list);
> -		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
> +		/* its data can be received before flushing the join list */
> +		spin_lock_bh(&msk->fallback_lock);

[Severity: Low]
This is a pre-existing issue, but should the comment on fallback_lock in
struct mptcp_sock name allow_subflows instead of allow_join?

net/mptcp/protocol.h:struct mptcp_sock {
    ...
	spinlock_t	fallback_lock;	/* protects fallback,
					 * allow_infinite_fallback and
					 * allow_join
					 */
    ...
}

There is no allow_join field. The field accessed under this lock, including
in this new branch of mptcp_finish_join(), is allow_subflows. The wrong name
is still there at the end of the series.

> +		ret = inet_sk_state_load(parent) == TCP_ESTABLISHED &&
> +		      msk->allow_subflows;

[Severity: Medium]
Can this new refusal path in mptcp_finish_join() trigger the WARN_ON_ONCE()
in __mptcp_pm_close_subflow() when it races with mptcp_disconnect()?

mptcp_pm_allow_new_subflow() increments extra_subflows before the msk state
is checked here, and mptcp_pm_data_reset() clears the counter without taking
pm->lock:

CPU0 (softirq)                       CPU1 (owns the msk lock)
mptcp_finish_join()
  mptcp_pm_allow_new_subflow()
    ++pm->extra_subflows
                                     mptcp_disconnect()
                                       mptcp_set_state(sk, TCP_CLOSE)
                                       mptcp_pm_data_reset()
                                         memset(&pm->reset, 0, ...)
  ret = false
  mptcp_pm_close_subflow()
    __mptcp_pm_close_subflow()

The last call then finds the counter at 0:

net/mptcp/protocol.h:__mptcp_pm_close_subflow() {
	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
    ...
}

Before this patch, the branch used when the msk is owned by the user never
refused a join, so it could not reach this rollback.

This is resolved later in the series by "mptcp: pm: tolerate extra_subflows
reset on disconnect", as mentioned in the notes of this patch. Would it make
sense to have that patch before this one?

> +		if (ret)
> +			msk->allow_infinite_fallback = false;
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
This isn't a bug introduced by this patch, but can the ssk queued here be
left behind by mptcp_disconnect()?

If the MP_JOIN is queued while the disconnecting task owns the msk, and
before the msk leaves TCP_ESTABLISHED, mptcp_destroy_common() only closes the
entries from conn_list and relies on a later flush:

net/mptcp/protocol.c:mptcp_destroy_common() {
    ...
	/* join list will be eventually flushed (with rst) at sock lock release time */
	mptcp_for_each_subflow_safe(msk, subflow, tmp)
		__mptcp_close_ssk(sk, mptcp_subflow_tcp_sock(subflow), subflow, 0);
    ...
}

mptcp_disconnect() then allows the fallback again, and clears
MPTCP_FLUSH_JOIN_LIST with the other flags:

net/mptcp/protocol.c:mptcp_disconnect() {
    ...
	msk->allow_infinite_fallback = true;
    ...
	msk->cb_flags = 0;
    ...
}

In that case, does the ssk stay established, with the reference taken by
sock_hold(ssk) never dropped?

With allow_infinite_fallback set to true again, data with a bad checksum on
this ssk could also reach the warning from the commit message:

net/mptcp/subflow.c:mptcp_subflow_fail() {
    ...
	if (WARN_ON_ONCE(ssk != READ_ONCE(msk->first)))
		return false;
    ...
}

Similarly, data without DSS could again force a fallback, because the
allow_infinite_fallback check in __mptcp_try_fallback() no longer blocks it.

If mptcp_release_cb() later runs for another flag or for the backlog, it also
moves the entry to an on-stack list head without flushing it:

net/mptcp/protocol.c:mptcp_release_cb() {
    ...
		INIT_LIST_HEAD(&join_list);
		list_splice_init(&msk->join_list, &join_list);
    ...
		if (flags & BIT(MPTCP_FLUSH_JOIN_LIST))
			__mptcp_flush_join_list(sk, &join_list);
    ...
}

This is resolved at the end of the series by "mptcp: close the subflows from
the join list", which is mentioned in the notes of this patch for the
disconnect case.

> +
> +			/* In case of later failures, __mptcp_flush_join_list()
> +			 * will properly orphan the ssk via mptcp_close_ssk().
> +			 */

[Severity: Low]
This is a pre-existing issue, but is this comment, moved here in
mptcp_finish_join(), accurate at this point of the series?

On failure, __mptcp_flush_join_list() does not call mptcp_close_ssk(), it
only resets the subflow:

net/mptcp/protocol.c:__mptcp_flush_join_list() {
    ...
		if (!__mptcp_finish_join(msk, ssk))
			mptcp_subflow_reset(ssk);
    ...
}

mptcp_subflow_reset() returns early if the ssk is already in TCP_CLOSE, and
otherwise leaves the close to the worker. mptcp_schedule_work() does not
queue this worker if the msk is in TCP_CLOSE:

net/mptcp/protocol.c:mptcp_schedule_work() {
	if (inet_sk_state_load(sk) == TCP_CLOSE)
		return false;
    ...
}

Both the comment and the behaviour are fixed by a later patch, "mptcp: detach
refused MP_JOIN subflows from the socket".

> +			mptcp_sock_check_graft(parent, ssk);
> +		}
>  	}
>  	mptcp_data_unlock(parent);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee%40kernel.org
