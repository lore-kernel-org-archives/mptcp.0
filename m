Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249028;
	b=MRSQBnnI3p4cf9FnP3T3bx0X0GQNFnScSM4R28A032CnTq4UxNs1+Y6L9bDGhFlJ53c+
	 d+faaWfF/dVBsgEcI5zueChQmH8tl+6O+uNhXUcR+JFlB9yX7HWAWS8SVqrkgAG44hBPc
	 m0IOHsQii/N2DKhK4btASLzWaFAdbhC4n87nJCm1xD97eZ8OI1bRl+fv2uPca0GO3WHtd
	 Pkd/yb8FKp9Pk9IfqKH/aFIeN2+SN+jZozeoN0sASa+aQz1qEkR6ZLphMOwHlw2mqnOyk
	 tdSSFwNvwor46S2zIL+KlliRWCduniAvP8C/wKUtTT3OcSvYzn0b/xte8OGaP8k/QXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249028;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fVzSF126hIdMqGv46azNswZixzJyqf09o4ZcyxBVXR8=;
	b=Qhww+6Hwci3lRd8f07qob8Ihd+M/vC5CNBcsgc/alG8StSrjTiakcxcE4Ja44QaUfVR7
	 9zrBQPh6dKI9dDypGR9d/lGc37+aZuTBZllT6o2xE9eDNO0yz8dDeppS6vTizs4r6afUl
	 dOvbxRQ8wHT02mE0Iq9ADVTUS03F/5WTnbkw1apu7toU+1rLaXW89v9mr1doPENJgoFjI
	 yPH52mFnhF1QDr0uAJ5pvvKYzsUOsxFXioIDgpkAb/whZULV8hZS0iEbkHAlXCtiY0Q1N
	 N44Sg4nb1DxGRrD6cKLRpd6NPSIO457jo5jpQ7ubM8kZBckz7IoLpU+r5yUPKqdxmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBUBfRpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B91606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBUBfRpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005F31F000DB;
	Sat, 26 Dec 2026 01:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249028;
	bh=fVzSF126hIdMqGv46azNswZixzJyqf09o4ZcyxBVXR8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YBUBfRpXahjVoQdwIwTLzHknu79umTJLOuHa9v4rYHClN5vu3kX65JdQh8TY7KfiK
	 Kj9EUSUO9MwUifSONg4ZAu6HtUXuM8J/wgZi9Hy3/TUCK8JZ+H0xwBrBKfDP8kc+vy
	 5Pmsvczlw/3NSF75y8JlpM4qsgh4A44SH9u6ek9p49DC7o+dIXpGUetfa/zJ4Q8j6t
	 kgHFxj9Wg7/l5F6fjP4RazDeBQNRXpWlU0Gr4GCehtCFRJCWpFAc/r0xhIHcm4mf7d
	 Wt4KgnWGdHeUdhIkzLwrqWTZqNl7JgnoGzDQY0AwLcSwz5R9bqjHwMLM/5CBRA5FLu
	 qe7wqyYaFpF6w==
Subject: Re: [PATCH mptcp-next mptcp-net v9 09/19] mptcp: pm: userspace: no
 cmd after a disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:07 +0000
Message-ID: <179824902755.3131.15001411735635334504@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-9-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-9-b2d3d2611e5b@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (6) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: token 0 bypasses disconnect check in
  mptcp_userspace_pm_lock_sock()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_get_addr() and mptcp_userspace_pm_dump_addr() in…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit mptcp_pm_nl_subflow_create_doit() in net/mptcp/pm_userspace.c…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit mptcp_pm_nl_announce_doit() in net/mptcp/pm_userspace.c…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() in net/mptcp/pm_userspace.c ignores a…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_set_flags() in net/mptcp/pm_userspace.c changes the…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit mptcp_pm_nl_remove_doit() in net/mptcp/pm_userspace.c unlinks…

--

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock(), which takes the msk lock and
then checks that the token from the netlink request still matches msk->token.
The userspace PM commands that modify state now use it, so that a command is
not applied to the next connection when the socket is disconnected and reused.
The lock is also taken before modifying the list of local addresses.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 3fd0eb96e2018..6e8332b9daf58 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -225,6 +225,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
>  	return msk;
>  }
>  
> +/* Only if not disconnected in the meantime: not for the next connection */
> +static bool mptcp_userspace_pm_lock_sock(struct mptcp_sock *msk,
> +					 const struct genl_info *info)
> +{
> +	struct nlattr *token = info->attrs[MPTCP_PM_ATTR_TOKEN];
> +	struct sock *sk = (struct sock *)msk;
> +
> +	lock_sock(sk);
> +	if (nla_get_u32(token) == msk->token)
> +		return true;

[Severity: Medium]
Can a request with MPTCP_PM_ATTR_TOKEN set to 0 get past this check?

A valid token is never 0, but mptcp_token_destroy() uses this value to
mark a disconnected msk, right after having unlinked it from the token
hash table:

	WRITE_ONCE(msk->token, 0);

Nothing seems to reject 0 before reaching this helper: neither the
netlink policy, nor mptcp_userspace_pm_get_sock(), nor
mptcp_token_get_sock(). The latter walks bucket 0 under RCU, and there
is no grace period between the unlink and the write above. A lookup for
token 0 racing with a disconnect can then visit an msk which was in this
bucket, see msk->token == 0, take a reference and return it.

Once mptcp_disconnect() has released the msk lock, the comparison here
is 0 == 0, and the command is executed on a disconnected socket, which
is what this patch wants to prevent.

The window is narrow, and CAP_NET_ADMIN in the network namespace is
needed. But mptcp_pm_data_reset() has cleared MPTCP_PM_DESTROYING by
then, so mptcp_pm_nl_announce_doit() can add entries to
userspace_pm_local_addr_list and anno_list, arm the ADD_ADDR timer, and
set MPTCP_ADD_ADDR_SIGNAL. Can this stale state then leak into the next
connection using this socket? If pm_type has been switched to the
in-kernel PM in the meantime, could a later announcement of the same
address also hit the WARN_ON_ONCE() in mptcp_pm_announced_alloc()?

Should this helper also require a non-zero token, or would it be better
to reject token 0 earlier, e.g. in mptcp_userspace_pm_get_sock(),
mptcp_token_get_sock(), or with the netlink policy?

[Severity: Medium]
This is a pre-existing issue, but should mptcp_userspace_pm_get_addr() and
mptcp_userspace_pm_dump_addr() in net/mptcp/pm_userspace.c use this helper
too?

The commit message excludes MPTCP_PM_CMD_GET_ADDR because it only reads the
list of addresses. Both functions still look up the msk by token, then take a
plain lock without checking the token again:

	msk = mptcp_userspace_pm_get_sock(info);
	...
	lock_sock(sk);
	spin_lock_bh(&msk->pm.lock);

If the application calls connect(AF_UNSPEC) and then connect() again on the
same socket between these two steps, mptcp_destroy_common() destroys the old
token, mptcp_pm_destroy() frees the old address list, and the list is then
filled for the new connection.

Can a request for the old token then return the local addresses of the next
connection, or an empty but successful dump, instead of "invalid token"?

> +
> +	release_sock(sk);
> +	NL_SET_ERR_MSG_ATTR(info->extack, token, "invalid token");
> +	return false;
> +}
> +
>  int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  {
>  	struct mptcp_pm_addr_entry addr_val;
> @@ -262,14 +278,18 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)

[ ... ]

> -	lock_sock(sk);
>  	spin_lock_bh(&msk->pm.lock);
>  
>  	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {

[Severity: Medium]
This isn't a bug introduced by this patch, but is add_addr_signaled counted
too many times in mptcp_pm_nl_announce_doit() (net/mptcp/pm_userspace.c) when
the same address is announced more than once?

mptcp_pm_announced_alloc() in net/mptcp/pm.c returns true for a new entry, and
also for an existing one that goes through reset_timer:

	add_entry = mptcp_pm_announced_lookup(msk, addr);
	if (add_entry) {
		...
		goto reset_timer;
	}

The caller increments the counter in both cases:

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;

On removal, mptcp_userspace_pm_remove_addr_entry() subtracts anno_nr, which is
at most 1. After N announces and one remove, mptcpi_add_addr_signal would then
report N-1 while nothing is announced.

This looks to be fixed later in the series by "mptcp: pm: count re-announced
addr only once".

> @@ -279,9 +299,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	}
>  
>  	spin_unlock_bh(&msk->pm.lock);
> -	release_sock(sk);
>  
>  	err = 0;

[Severity: Medium]
This is a pre-existing issue, but can mptcp_pm_nl_announce_doit() in
net/mptcp/pm_userspace.c report success when nothing has been announced?

mptcp_pm_announced_alloc() returns false if its atomic allocation fails:

	add_entry = kmalloc_obj(*add_entry, GFP_ATOMIC);
	if (!add_entry)
		return false;

There is no else branch for this case in the caller, and err is then set to 0.
No ADD_ADDR is sent and no retransmission timer is armed, but the daemon is
told that the command succeeded.

If mptcp_userspace_pm_append_new_local_addr() added a new local address entry
just before, that entry also stays in the list. Should this failure be
returned to userspace, and the new entry be rolled back?

> +release_sock:
> +	release_sock(sk);
> +
>   announce_err:
>  	sock_put(sk);
>  	return err;
> @@ -329,7 +351,10 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	lock_sock(sk);
> +	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
> +		sock_put(sk);
> +		return err;
> +	}
>  
>  	spin_lock_bh(&msk->pm.lock);
>  	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);

[Severity: Medium]
This isn't a bug introduced by this patch, but is a decrement of
local_addr_used missing in mptcp_pm_nl_remove_doit()
(net/mptcp/pm_userspace.c)?

When a matching entry is found, it is unlinked and later freed without
touching the counter:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

The counter was incremented when the entry was added, in
mptcp_userspace_pm_append_new_local_addr():

	if (!is_init_id0(e))
		msk->pm.local_addr_used++;

Each announce and remove cycle with an entry other than the initial ID0 one
would then leave mptcpi_local_addr_used one too high.

This looks to be fixed later in the series by "mptcp: pm: userspace: decrement
local_addr_used when remove".

> @@ -414,21 +439,23 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)

[ ... ]

> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
> -	release_sock(sk);
> -
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> @@ -437,6 +464,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		spin_unlock_bh(&msk->pm.lock);
>  	}

[Severity: Medium]
This is a pre-existing issue, but can this error path in
mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c) delete a local
address entry that this command did not add?

mptcp_userspace_pm_append_new_local_addr() returns the ID both when it inserts
a new entry and when it finds an existing one with the same address and ID.
When __mptcp_subflow_connect() fails, the matching entry is deleted in both
cases:

	spin_lock_bh(&msk->pm.lock);
	mptcp_userspace_pm_delete_local_addr(msk, &entry);
	spin_unlock_bh(&msk->pm.lock);

If the address, with a non-zero ID, was already announced or is used by
another subflow, its entry is then gone. A later MPTCP_PM_CMD_REMOVE for this
ID would fail with "address with id %u not found", and no RM_ADDR would be
sent.

This looks to be fixed later in the series by "mptcp: pm: userspace: keep
known addr on connect error".

>  
> +release_sock:
> +	release_sock(sk);
> +
>   create_err:
>  	sock_put(sk);
>  	return err;

[ ... ]

> @@ -610,6 +644,11 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
>  	if (local->flags & MPTCP_PM_ADDR_FLAG_BACKUP)
>  		bkup = 1;
>  
> +	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
> +		ret = -EINVAL;
> +		goto set_flags_err;
> +	}
> +
>  	spin_lock_bh(&msk->pm.lock);
>  	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
>  	if (entry) {
> @@ -620,7 +659,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
>  	}
>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to the stored
backup flag in mptcp_userspace_pm_set_flags() (net/mptcp/pm_userspace.c) when
this call fails?

The flag of the local address entry is changed first:

	if (bkup)
		entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
	else
		entry->flags &= ~MPTCP_PM_ADDR_FLAG_BACKUP;

If the local address is in the list, but no active subflow matches both the
local and remote addresses, mptcp_pm_mp_prio_send_ack() returns -EINVAL. The
command then fails with "subflow not found", but the flag change is kept.

The modified flag is visible with MPTCP_PM_CMD_GET_ADDR, and it is used by
mptcp_pm_userspace_get_priority() for later subflows using this address.

Should the entry only be updated once the subflow has been found, or the
previous flag be restored on error?

>  	release_sock(sk);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
