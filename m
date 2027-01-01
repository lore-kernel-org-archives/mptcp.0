Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802253;
	b=FGMSOZ57UOLviDB1AEzR9m224+LCYaziBOd2imveHXyuO4hnQYRf4HDQl/IJcP8OGzzs
	 N03y8RCuC6Oi2h2+OVJ4rvXINk07JoLZNywSntu/cvSrZRa5DgKJaKfiRTdLByvDN5wZA
	 CyO6L8wcmtn/mKUJiMJskVq6tMDMujD4/D3gsUTKBc+3ajH46oPp3n3LnoyVDiLKIQLVO
	 WZwn3GQyahrXfOHq52zG5gkI8w0aYQ4nPclFlWDF3kPh0sJoVHZxbTRSOE8o9tVk5AnBN
	 JumzuI78R7CVmzMYd3BHKgmvtIHQsSFxGKPjdvZaVQHQMysQDT1mXrfNmjAJm9mSNXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802253;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N51rfK7wd/YoINiXg9nTgjd2lbwG/TNDd7EmPgtzlk0=;
	b=DCmhxDtlbH5YjZUlPA98FEcegsiUKV8oPi0laMXDZGk2iIuxYLjc4eRNkwXNXV/XoWx3
	 o26bgh6NHnqAleVkWDHBZcwU8Q87f2Y7Ph2pp+Yjywg7Z5W+Z4W82RNhRdVmPo+f11aOv
	 P2hPJJ0zMxY4REzn7DS5mnYF3nsmsCRy4urCcM11vXCZC5Icx3O2ACeVjYJD7oExOEyaU
	 YxsD/L8DNPdggH9rsPwfeQe744h3igAsQBrT+5xHlAH64YkJiFhVcGwSmn6zKbkZdq1/V
	 zaJbXTHgfNT9bVViqh2SiBZrn7LV9vunzo9iPZw/WXXEYLieZgzSuBspzKZmQ1iKtUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRKoMyDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C61606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRKoMyDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3461A1F000CA;
	Fri,  1 Jan 2027 11:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802253;
	bh=N51rfK7wd/YoINiXg9nTgjd2lbwG/TNDd7EmPgtzlk0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PRKoMyDZDdTIBcETujEi5lypICKcU3dpGjMPfgJyCMbQUS0A3uJFUJgyj9l/Ehfh9
	 LcB55+2y1DS9BKjPdINAndy32v+wemSXLZ3QxmBz61z2fW+8/qJ8IQHl/ZhYskgv5p
	 iS2gtHybpWTME4sUo3Bq+KLsgkJ8dQ+4IVa29kcCWrXHt8PvpcfZWJ1Mgcs0nM7bxY
	 Rch6HCPnT347x2ML6mvjzrKHUNAujzEF89SHgN3U2y1GpvYPBV7BrfXv1Oq2ziDyvx
	 4rdC9s6SEhsxFECZjCSxR/YNB3tofRpbsnua8bYd4b67IwlQOUifKmDud6Ircuxqr3
	 SCpPlBJbixLEw==
Subject: Re: [PATCH mptcp-next mptcp-net v11 15/21] mptcp: pm: userspace: keep
 known addr on connect error
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:32 +0000
Message-ID: <179880225273.3131.6522708083264611407@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-15-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-15-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, mptcp_userspace_pm_append_new_local_addr()
  sets *is_new = true for a newly added ID0 entry too.
- [Medium] In mptcp_pm_nl_subflow_create_doit(), is_new only proves that
  this request added the entry.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() (net/mptcp/pm_userspace.c:282-299) returns…
- [Low] This problem wasn't introduced by this patch, but when
  MPTCP_PM_CMD_SUBFLOW_CREATE uses any address (0.0.0.0 or ::), the…

--

mptcp: pm: userspace: keep known addr on connect error

When a userspace-requested subflow fails to connect, the local address entry
was removed from the list even if it was there before the request. This patch
adds an is_new output parameter to mptcp_userspace_pm_append_new_local_addr(),
and only removes the entry on error if it was added for this new subflow.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index bdfc75d71430d..23f99046f5aae 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -124,6 +124,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  		/* The initial ID0 is not counted, like with the in-kernel PM */
>  		if (!is_init_id0(e))
>  			msk->pm.local_addr_used++;
> +		if (is_new)
> +			*is_new = true;

[Severity: Medium]
Can a newly added ID0 entry be left in the list after a connect error?

Here, is_new is also set to true for an ID0 entry, and
mptcp_pm_nl_subflow_create_doit() forces the port to 0 for ID 0 requests:

	if (!entry.addr.id)
		entry.addr.port = 0;

The rollback then calls mptcp_userspace_pm_delete_local_addr(), which returns
success without removing anything in this case:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_delete_local_addr() {
	...
	/* Linked to the initial subflow: only removed with RM_ADDR */
	if (is_init_id0(entry))
		return 0;
	...
}

This would happen when the daemon sends MPTCP_PM_CMD_REMOVE for ID 0, then
MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0 to an unreachable destination. Using
ID 0 with another address then fails with -EINVAL until ID 0 is removed again.

The notes below the commit message mention this case, and it looks resolved
later in the series by "mptcp: pm: userspace: keep addr on subflow destroy",
which drops this early return.

>  		ret = e->addr.id;
>  	} else if (addr_match && id_match) {
>  		ret = entry->addr.id;
> @@ -177,7 +179,7 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
>  static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  					   struct mptcp_pm_addr_entry *skc)
>  {
> -	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
> +	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);

[Severity: Low]
This is a pre-existing issue, but can the entry added here for a routed
address be left behind when the connect fails?

When MPTCP_PM_CMD_SUBFLOW_CREATE uses any address (0.0.0.0 or ::),
__mptcp_subflow_connect() sets local_id to -1, and the ID is picked after the
routing:

tcp_connect()
  subflow_rebuild_header()
    subflow_chk_local_id()
      mptcp_pm_get_local_id()
        mptcp_pm_userspace_get_local_id()
          mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL)

If the routed address is not in the list yet, a second entry is added, and the
caller is not told about it. tcp_connect() can still fail after that:

net/ipv4/tcp_output.c:tcp_connect() {
	...
	buff = tcp_stream_alloc_skb(sk, sk->sk_allocation, true);
	if (unlikely(!buff))
		return -ENOBUFS;
	...
}

In this case, mptcp_pm_nl_subflow_create_doit() only removes the entry for the
any address. The routed address keeps its automatically assigned ID until the
daemon removes it with MPTCP_PM_CMD_REMOVE.

The notes below the commit message list this case as not handled and not new.

>  }
>  
>  static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
> @@ -277,7 +279,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto announce_err;
>  	}
>  
> -	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
> +	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
> +						       NULL);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr,
>  				    "did not match address and id");

[Severity: Medium]
This isn't a bug introduced by this patch, but should
mptcp_pm_nl_announce_doit() return an error when no ADD_ADDR is scheduled?

Just after this append, the return value of mptcp_pm_announced_alloc() only
decides whether the announcement is sent:

net/mptcp/pm_userspace.c:mptcp_pm_nl_announce_doit() {
	...
	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
		mptcp_pm_addr_send_ack(msk);
	}

	spin_unlock_bh(&msk->pm.lock);

	err = 0;
	...
}

mptcp_pm_announced_alloc() returns false when its GFP_ATOMIC allocation fails:

net/mptcp/pm.c:mptcp_pm_announced_alloc() {
	...
	add_entry = kmalloc_obj(*add_entry, GFP_ATOMIC);
	if (!add_entry)
		return false;
	...
}

The daemon is then told that MPTCP_PM_CMD_ANNOUNCE succeeded, while nothing was
announced and the local address entry stays in the list.

[ ... ]

> @@ -449,7 +453,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	msk->pm.extra_subflows++;
>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
> +	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
> +						       &is_new);
>  	if (err < 0) {
>  		mptcp_pm_close_subflow(msk);
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
> @@ -461,9 +466,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> -		spin_lock_bh(&msk->pm.lock);
> -		mptcp_userspace_pm_delete_local_addr(msk, &entry);
> -		spin_unlock_bh(&msk->pm.lock);
> +		if (is_new) {
> +			spin_lock_bh(&msk->pm.lock);
> +			mptcp_userspace_pm_delete_local_addr(msk, &entry);
> +			spin_unlock_bh(&msk->pm.lock);
> +		}

[Severity: Medium]
Is is_new enough to know that the entry is still unused at this point?

pm.lock is dropped at the end of mptcp_userspace_pm_append_new_local_addr(),
and only taken again here, after __mptcp_subflow_connect() has returned. In
between, an MP_JOIN SYN handled in softirq can pick the new entry, because
subflow_token_join_request() does not take the msk socket lock:

CPU0
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()
    adds address A with ID X, is_new = true
    drops pm.lock

CPU1
subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_userspace_pm_append_new_local_addr(), needs_id = true
      finds the entry for A, returns X
  subflow_req->local_id = X

CPU0
  __mptcp_subflow_connect() returns an error
  mptcp_userspace_pm_delete_local_addr()
    removes and frees the entry for A

The incoming subflow would then use ID X with no matching entry. A later
MPTCP_PM_CMD_REMOVE for X fails with -EINVAL and no RM_ADDR can be sent, which
is the symptom described in the commit message. ID X can also be linked to
another address while this subflow is still using it.

This window existed before the patch, and the notes below the commit message
list it as not handled. But the commit message justifies the removal with "the
other peer doesn't know this address ID", which would not hold in this case.

Could the error path check, under pm.lock, that the entry is not in use before
removing it?

>  	}
>  
>  release_sock:

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
