Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198696;
	b=5sgsGG7X48I+gdv+mOALPD/jqkGUJplrGPJvia1AoH8YQ/rjzpzTOSoc3R9St0ysDeQ6
	 gudoenHpqji5OUUvw2ktNa5idzAtRNygo1rVAl7efcv/2Zgd31TLN9Ltqpnetl/dS8Z7Z
	 9iIL9c+sKLpy3yUDoKiEE8zK128c2t3no537PWudKC9JnyGSc3TQSj2G1ePOC9bOguxoP
	 pz6UrPzpY6cfUAvWUy7L040iFQFmrCyntw8mSPKOFuW7U+Mt77/PA/9+fC8smuXRW2rPs
	 rfbK1rHzjVRfgOot+EiPpAy2w4eQ9D4TYHjb4+HWGVUbC7STIBuqFSBKLwCgWjjYdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198696;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X9q6kKLDCLkOx3rx2kn1JZPLnTYOg7qgytuDbNCeBbk=;
	b=Y4wrHfGMTr9k6ZzxUIxrjAn+gd8GtiHo8wiIwBEH0bp6lsVljcMC8g+A11hvcsnXJ8eb
	 G2VJDxha1KFlfEPQukZ+lGHale68o8V0F0NVFWl0C0zA9DFKC3QjjLR6HHvDbrLKcq/bh
	 jzoiS5rXjiO0uudHcVtJHXOdHmrqDl08jtg4WQQyOis5lNGjhYNzHTf7BrJz1Vo1nOfDs
	 oRfhzz+aQa958+XwW8pjGVZl9/k2LYsAFpC9DKG0oMSv10eIcd6LVCxw9NOqDNE7NIaUT
	 osvc8A0ou8ql1oZOY8GDyoahb4nOUX4T5IiTBi6s+PXk7cawdTGZ+X6TWEAWFxUJGYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3jra9K0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBB1606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3jra9K0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015431F000DE;
	Fri, 25 Dec 2026 11:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198696;
	bh=X9q6kKLDCLkOx3rx2kn1JZPLnTYOg7qgytuDbNCeBbk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y3jra9K0RUhbOeCvQWtSYRPglcApmlJa7udQYcGYc4kWzigyDts3o48LLDk5uS/rb
	 hTr4yV08UyO+vtRqxEzDfRT85QmZDHzocCdLr78s8L/dcmSpUgo+/JRJNMMRhXC6t6
	 DZMfT6J86qIg7b2MTYDNnPrT5WzGqaSdHwTbrxbjWyzPt0obVil+G2nsMIAmiYRvGQ
	 cVKJ9lw+kDvY7O1I92BwJn9A71VfKkcMvZbjToTvBT/HLqG3ITWp8qF+t2FL3+AHNA
	 j8GXfyfnk2Q+gzZqWVZZykT0CsgwRpSreYnc0mFulkTRqIOPhvw6bC3w3d2rzXSSlp
	 ndqV/RRTSAYqw==
Subject: Re: [PATCH mptcp-net v2 13/16] mptcp: pm: tolerate extra_subflows
 reset on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:15 +0000
Message-ID: <179819869554.3131.10877810751359271766@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-13-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-13-92406df01764@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (4) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The MP_JOIN side of the disconnect race is only tolerated
  while the msk stays in TCP_CLOSE.

Pre-existing issues:
- [Medium] At this commit, mptcp_pm_nl_subflow_create_doit() in
  net/mptcp/pm_userspace.c (line 432) still does a bare…
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit() in…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_data_reset() in net/mptcp/pm.c (line 1230) clears…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() in net/mptcp/pm_userspace.c resolves…

--

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on the extra_subflows
decrement sites with a clamp and a rate-limited pr_warn(), as the counter can
be reset by a disconnect while a subflow is being accounted. For subflows
created via Netlink, the msk socket lock is now taken before the accounting.
For an MP_JOIN, the warning is skipped when the msk is in TCP_CLOSE.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..597261238d673 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	local.flags = entry.flags;
>  	local.ifindex = entry.ifindex;
>  
> +	lock_sock(sk);
> +

[Severity: Medium]
This is a pre-existing issue, but should the token and the PM type be checked
again once the msk socket lock is held here?

mptcp_pm_nl_subflow_create_doit() resolves both without the lock, through
mptcp_userspace_pm_get_sock():

	msk = mptcp_token_get_sock(genl_info_net(info), nla_get_u32(token));
	...
	if (!mptcp_pm_is_userspace(msk)) {

The reference taken there keeps the msk alive, but it doesn't pin the
connection. If the application disconnects the socket (AF_UNSPEC) and
reconnects it before lock_sock() succeeds:

mptcp_disconnect()
   mptcp_destroy_common()
      mptcp_token_destroy(msk);
   mptcp_pm_data_reset(msk);

then __mptcp_subflow_connect() only checks mptcp_is_fully_established(), which
can be true for the new connection.

Would the MP_JOIN for the new connection then be sent to the remote address
given for the old one?

Also, if the PM type sysctl has changed in between, can the subflow be added
to a connection managed by the kernel PM, outside limit_extra_subflows?

>  	spin_lock_bh(&msk->pm.lock);
>  	msk->pm.extra_subflows++;

[Severity: Medium]
This isn't a bug introduced by this patch, but can this u8 counter wrap to 0?

mptcp_pm_nl_subflow_create_doit() increments extra_subflows without looking at
MPTCP_PM_MAX_EXTRA_SUBFLOWS, while the MP_JOIN path does check it in
net/mptcp/pm.c:mptcp_pm_allow_new_subflow():

	ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
	if (ret)
		pm->extra_subflows++;

A caller with CAP_NET_ADMIN over the netns could create 256 live subflows with
MPTCP_PM_CMD_SUBFLOW_CREATE. After the wrap, the check above no longer limits
anything, and mptcpi_extra_subflows and mptcpi_subflows_total are wrong.

Closing these subflows would then reach the new "extra_subflows underflow"
warnings in mptcp_pm_subflow_check_next() and __mptcp_pm_close_subflow() on a
live msk.

This looks to be fixed later in the same series by "mptcp: pm: userspace: cap
extra_subflows on Netlink subflow creation", which returns -ENOSPC before the
increment when the limit is reached.

>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
>  	release_sock(sk);
>  

[Severity: Medium]
This is a pre-existing issue, but can the error handling just below this hunk
remove an address entry still used by another subflow?

When __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit() always
does:

	mptcp_userspace_pm_delete_local_addr(msk, &entry);

However, this request might not have created the entry. If a live subflow
already uses the same local address and ID,
mptcp_userspace_pm_append_new_local_addr() returns success without adding
anything:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

A connect or bind error for a second request, with the same local address and
ID but another remote address, would then unlink and free the entry of the
first subflow, and decrement local_addr_used.

After that, wouldn't MPTCP_PM_CMD_REMOVE fail for this ID with "address with
id %u not found", and could the ID be assigned to a different address?

The later patch "mptcp: pm: userspace: cap extra_subflows on Netlink subflow
creation" mentions this as pre-existing and to be addressed separately.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index dff978f969ee8..e55ec76af4f85 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
> +	if (unlikely(msk->pm.extra_subflows == 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
> +					    msk);
> +		return;
> +	}

[Severity: Medium]
Is the TCP_CLOSE check enough for an MP_JOIN if the msk is reconnected before
the rollback?

In net/mptcp/protocol.c:mptcp_finish_join(), the accounting, the decision and
the rollback are done in three separate critical sections, without the msk
socket lock:

CPU1 (softirq)                         CPU2
mptcp_finish_join()
   mptcp_pm_allow_new_subflow()
      extra_subflows++
                                       mptcp_disconnect()
                                          mptcp_set_state(sk, TCP_CLOSE)
   join refused, ret = false
                                          mptcp_pm_data_reset()
                                       socket reconnected
   mptcp_pm_close_subflow()

The rollback then acts on the counter of the new connection.

If this counter is 0, the state is no longer TCP_CLOSE, and the "underflow"
warning is printed.

If the new connection has already accounted a subflow, that one is decremented
by mistake. The new connection could then accept one subflow above the limit,
and reach the underflow warning later on, when its last extra subflow is
closed.

The note in the changelog mentions that the counter can still be wrong by one
in this case, described as theoretical and without real impact. The window is
indeed narrow, as the softirq has to be delayed for the whole disconnect and
reconnection.

The commit message only says "do not warn when the msk is already in
TCP_CLOSE" for the MP_JOIN side. Could it, or the comment here, also mention
that the warning can still be reached after a reconnection?

> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))

[Severity: Medium]
This isn't a bug introduced by this patch, but can this decrement race with
the reset done in net/mptcp/pm.c:mptcp_pm_data_reset()?

The decrement is done under pm->lock, but the reset doesn't take this lock:

	memset(&pm->reset, 0, sizeof(pm->reset));

mptcp_disconnect() holds the msk socket lock there, while mptcp_finish_join()
only holds pm->lock when refusing an MP_JOIN, so nothing excludes the two:

CPU1 (softirq)                         CPU2
mptcp_finish_join()                    mptcp_disconnect()
   mptcp_pm_close_subflow()
      reads extra_subflows (2)
                                          mptcp_pm_data_reset()
                                             extra_subflows = 0
      writes extra_subflows (1)

The counter can still be non-zero at that point, because
mptcp_destroy_common() closes the live subflows without decrementing it.

Would the stale count then be carried over to the next connection, reducing
the number of extra subflows it can have?

More speculatively, if the compiler reloads the field between the check
against 0 and the decrement, could the u8 also wrap to 255?

The changelog says the reset without the PM lock is handled by a separate
patch for mptcp-next: "mptcp: pm: take pm->lock in mptcp_pm_data_reset()".

>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
