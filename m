Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682726;
	b=LgsTqczOPgL0LCqf49uH9d4ixPkdo0znDOR/yAC5Rsm1sZ9/ptOkeyjVbPpP/bEHa8oZ
	 IvCneMK74EBi/Li17qFdfVPsF0KprB4ECwm32jEaA3NaUSKOIYxwe5JZkgbZnHUTe3fdd
	 J9ZDUSOsURJ2mauIsBVD9oNo4KIfDDa9RKYDwwXqrbzyQBnfiCs41b+Md33TkhZiwdyY+
	 KCvZeEuwUeFKc9YekqUvzCb99Es2reWhOW6OJweIvIExH9HfbwxwTGBSC0RZwGIbIJv5I
	 dZqkU0YTlAilJi+PD2YIDYYAYyh7WsldDjzBjq3SdMhCcecPRh3HH1BrANo7Ara7R4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682726;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UhfV00ge0GUZbjy3KLZgskKWFw5IwSjBu7T5P+o+YYE=;
	b=wXR7tfEaK+dYvmzuqAmnlb0WJPQmlBdHIIFXMGUadmqRLl1724gPFay2GYA1higOSW7N
	 7wYfBkMO2C8hP4P9ROpZLbxkEeEB3IPeHy8OWq4LJKETx9RCSdy33d+y/AalBYIDuEOZd
	 Sgb/p3eyk9474TkaWdtzCorCoZR7BaLJH3b3s5SyGinbfjeSyzYqN9cKL/e1jRckeESok
	 6qWN41YQGKFWooSwJH2vMZpmoRYkxG9Mo4mdh1GYGIwIPqKe4e8SYgAPc9iOIcLUZA8Vz
	 HgQ5/yzTbHsVOElpJ7GhEXYqICYwF5cFDGyYvkqQ9nf27i00U1Vrdgx28DMlSBNTSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw7Wnqwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79665606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw7Wnqwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9301F000E4;
	Thu, 31 Dec 2026 02:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682726;
	bh=UhfV00ge0GUZbjy3KLZgskKWFw5IwSjBu7T5P+o+YYE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Kw7WnqwdHrTCXejDMPbV2M3KrbiWUJa4TgCEe5dGgUOkJiyPlXQH2nnq1QrvSGYNP
	 P8ZiU+6MKXY7Qm8u9U9SaF/D7HOnAvl10yuoS1cOE6TRQ2bpxDpxDbDXTcByrBqmcY
	 tsTYL0eSn6+8NeG8mm30p5DLGfyCVKJnq2s/BKIdwTjPBC6MQLRIZ7g2dlpu5G+Y/K
	 ZCe1vI6uRwvuRcWy2bAJwD7LvRiY9cehijBL36IMtK60VCFVGKctty7Gh72fX3k5GY
	 uhyLill02+Lcxy09YMbYWUGUd7LsbuWYAhXvGFqgSifuqjDcKK02AORmHiHLe/ECJk
	 bEB7VYxEAexzw==
Subject: Re: [PATCH mptcp-next v8 4/9] mptcp: no longer fully_established
 after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:25 +0000
Message-ID: <179868272544.3131.7445779314506518261@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-4-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-4-97918e12732b@kernel.org>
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

- [Low] The commit message lists the visible effects after a fallback
  only for the userspace PM and for MP_JOINs in progress.
- [Low] The comment updated by this patch in
  mptcp_pm_nl_add_addr_received() says "Too early, or after a fallback:…
- [Low] At this commit, MPTCP_MIB_JOINREJECTED (MPJoinRejected) is still
  described in net/mptcp/mib.h as "The PM rejected the JOIN request".

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  adds a deterministic way to reach it.
- [Medium] This problem wasn't introduced by this patch, but
  chk_join_nr() in tools/testing/selftests/net/mptcp/mptcp_join.sh only…

--

mptcp: no longer fully_established after a fallback

This commit clears msk->fully_established in __mptcp_try_fallback(), so that
the PM and MP_JOIN paths can bail out early once a fallback has been done.
The userspace PM now gets -ENOTCONN when creating a subflow after a fallback,
and MP_JOIN subflows still being established are rejected with a counter.

> diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
> index 34a065b9e8dd7..756bbf11b7cb0 100644
> --- a/net/mptcp/mib.h
> +++ b/net/mptcp/mib.h
> @@ -28,7 +28,7 @@ enum linux_mptcp_mib_field {
>  	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
>  	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
>  	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */

[Severity: Low]
This isn't a runtime bug, but should the description of
MPTCP_MIB_JOINREJECTED be updated here as well?

After a fallback, a passive MP_JOIN is now refused on the first condition of
mptcp_can_accept_new_subflow(), before any PM state is looked at:

net/mptcp/subflow.c:mptcp_can_accept_new_subflow() {
	return mptcp_is_fully_established((void *)msk) &&
    ...
}

subflow_syn_recv_sock() then increments MPTCP_MIB_JOINREJECTED, and the
syncookie path in subflow_check_req() does the same, without the PM having
rejected anything.

This is resolved later in the series by "mptcp: reject MP_JOIN earlier",
which changes the description to "JOIN rejected after the SYN/ACK".

> -	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
> +	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* RST: JOIN on not-fully-established msk, or after a fallback */

[ ... ]

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 28513491dc91b..bdaf600d907f5 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -696,7 +696,7 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);
>  
> -	/* Too early to create subflows: only echo this ADD_ADDR */
> +	/* Too early, or after a fallback: only echo this ADD_ADDR */

[Severity: Low]
This has no runtime effect, but is the new comment in
mptcp_pm_nl_add_addr_received() accurate for the fallback case?

If the msk falls back between the reception of the ADD_ADDR and the worker
running, the ACK sent by mptcp_pm_addr_send_ack() doesn't seem to carry the
echo. mptcp_established_options() returns before reaching
mptcp_established_options_add_addr():

net/mptcp/options.c:mptcp_established_options() {
    ...
	if (unlikely(__mptcp_check_fallback(msk) &&
		     !mptcp_check_infinite_map(skb) &&
		     (skb || !subflow->send_infinite_map)))
		return 0;
    ...
}

The comment in mptcp_pm_add_addr_timer() also says the opposite:

	/* closed, or after a fallback: the ADD_ADDR can no longer be sent */

Could the comment say that the ADD_ADDR is only echoed in the "too early"
case, and that nothing more can be done after a fallback?

>  	if (!READ_ONCE(msk->fully_established)) {
>  		WRITE_ONCE(msk->pm.work_pending, true);
>  		return;
> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index abaacbfbf07ca..3175cdf9b3ae2 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
>  		return false;
>  	}
>  
> +	WRITE_ONCE(msk->fully_established, false);

[Severity: Low]
Should the commit message also mention an effect on the in-kernel PM? The
paragraph starting with "Some effects are visible after a fallback" only
covers the userspace PM and the MP_JOIN subflows still being established.

With the flag cleared in __mptcp_try_fallback(), fallen-back connections are
now skipped when an endpoint is added, and msk->mpc_endpoint_id is no longer
updated:

net/mptcp/pm_kernel.c:mptcp_nl_add_subflow_or_signal_addr() {
    ...
		if (!READ_ONCE(msk->fully_established) ||
		    mptcp_pm_is_userspace(msk))
			goto next;
    ...
			msk->mpc_endpoint_id = addr->id;
    ...
}

The removal path has no such check at this commit, and relies on
mpc_endpoint_id to map the endpoint to the ID 0:

net/mptcp/pm_kernel.c:mptcp_nl_remove_subflow_and_signal_addr() {
    ...
		list.ids[0] = mptcp_endp_get_local_id(msk, addr);
    ...
}

If an endpoint matching the local address of the initial subflow is added
after the fallback and then deleted, is it expected that the connection is no
longer closed, while it still is if the endpoint was added before the
fallback?

This difference is gone at the end of the series: "mptcp: pm: kernel: skip
not fully established msk" makes the removal path skip these connections too,
and documents it.

>  	msk->allow_subflows = false;
>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
> @@ -4327,7 +4328,7 @@ bool mptcp_finish_join(struct sock *ssk)
>  
>  	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
>  
> -	/* mptcp socket already closing? */
> +	/* mptcp socket already closing, or after a fallback? */
>  	if (!mptcp_is_fully_established(parent)) {
>  		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but could
the selftests also check this counter on the active side?

When ns2 has sent a SYN + MP_JOIN and the msk falls back before the SYN/ACK
arrives, subflow_finish_connect()->mptcp_finish_join() now increments
MPJoinNotEstablished in ns2. chk_join_nr() only reads it in ns1, the listener
side:

tools/testing/selftests/net/mptcp/mptcp_join.sh:chk_join_nr() {
    ...
	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinNotEstablished")
    ...
}

chk_join_tx_nr() covers ns2, but only looks at the MPJoinSynTx counters. The
test then passes whether or not the increment happens in ns2, and unexpected
increments there are not reported.

The v8 notes already mention this as pre-existing, and it is still the case
at the end of the series.

>  		subflow->reset_reason = MPTCP_RST_EMPTCP;
> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..08b428f9c9021 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
>  	u32 remote_token;
>  	int addrlen;
>  
> -	/* The userspace PM sent the request too early? */
> +	/* Too early, e.g. from the userspace PM, or after a fallback? */
>  	if (!mptcp_is_fully_established(sk))
>  		goto err_out;

[Severity: Medium]
This isn't a bug introduced by this patch, but the patch adds a deterministic
way to reach it: can a failing SUBFLOW_CREATE remove a local address entry
that was registered by an earlier request?

After a fallback, __mptcp_subflow_connect() now always returns -ENOTCONN
here, and the caller deletes the entry unconditionally:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		spin_lock_bh(&msk->pm.lock);
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		spin_unlock_bh(&msk->pm.lock);
	}
    ...
}

The caller can't tell whether this request created the entry, because
mptcp_userspace_pm_append_new_local_addr() also returns the ID of an existing
match:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

The sequence would be:

  - userspace registers an address, via ANNOUNCE or a previous SUBFLOW_CREATE
  - the msk falls back, and fully_established is cleared
  - userspace sends SUBFLOW_CREATE with the same address and ID
  - __mptcp_subflow_connect() returns -ENOTCONN
  - the existing entry is removed from userspace_pm_local_addr_list, and
    local_addr_used is decremented

A later REMOVE for that ID then fails with -EINVAL.

The v8 notes say this is fixed by "mptcp: pm: userspace: keep known addr on
connect error" in another series, which is not in the reviewed range. Could
that fix be applied first, or the dependency be tracked?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
