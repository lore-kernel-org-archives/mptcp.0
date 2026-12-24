Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104670;
	b=QhHHpi5hjHNaBjQspn5/I/xFk+uH8QfbqJ7ECwDoIQBmxeLO1ACiLzW+sf+9pUTC8wuN
	 BSP71FGZahvfpBPCK4i5TIvgOjERL4PZVKz7Ops2xQ/Dy8TTAkkVmwJ+9U625FmTNO/s/
	 Lb5212pE5/X7bY6+5H985eMZoh6iNIfkMofCOVygXZ4QZWAr2zb7YccxOJHeX7mV6RvcR
	 kB0uN1hPiSRMBdKbQCjruww6q7wC2bLBy9jaYs+Ta463/aLFwrPnb9brB8Ib8suLKFnRr
	 8+sXDvM+FVS4MnWg4G+oBfdN2qkj5Zi+4sP1s5WSSM/ZWGp9kyJCbM+cBo0eY9TNLMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104670;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dsvRT0S5OSZ1dfcE8ZiEltMZnNBqIc3ekC25LAcTm4M=;
	b=lZbB2L0ILj+tQkIiDhIjvLrLnvYUmHfKV0JmtcYb7zKEheru4Yl3v2h9dM+0LjbUViUX
	 Bladsxw71d7DAEiHsR6ygxDs4uJ3RbMLDaAJ7ZGYn5KfPjRrmzw1RFeTpwbXsArsX5m7Y
	 0bXdSLGCtObwBTtylBkX0H7ihStwY/mzztzGnbwFgasKGuh8siUug39HShmfvKWdN5HZe
	 gTVAy4KOS3GxKrSoNoXI2jKmgY6coz7q68OWz7rfboek5nKmrgz/l9pnu1/z/8li9/z1C
	 5ZY7WVdNEARxSNKrGmIEVUT++BgUw6DnB1h96WB4RrYxb6RBuk09KKxTNDzXL6K5bAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYRSYTuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BFA606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYRSYTuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5371F000D9;
	Thu, 24 Dec 2026 09:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104670;
	bh=dsvRT0S5OSZ1dfcE8ZiEltMZnNBqIc3ekC25LAcTm4M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KYRSYTuNAyEgn8wCQMWjScMXgQkChxi/DOTAwJEuspxXMzUswjPXEsLTmzT+T0abF
	 12GBTODWy0rFIBMYtoKcEO111b/ZOH0UsfiSSxysySWssaHYRjas9pDFkiUTx/qEix
	 eN1ceaSNOtS7v6kp/BOf378DpS39LESjNf0uTd7SuFKeDQHJWO6lVPHaTiuLgLUpnx
	 A9RMTkJ84bW8akWD5NJufTkDDgjmwFsuWZI1brYZvDeBzfCbBYExT1iOkWs+l/wuEW
	 41Y60jjJKvc8txxUdfwx7SI+pQx9ya+74+ENwJbifKsZ5enUumXsmQ8B2/YLzhNW7l
	 OOL4+p4MZLbRg==
Subject: Re: [PATCH mptcp-net v8 02/16] mptcp: pm: userspace: properly handle
 the ID0 case
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:09 +0000
Message-ID: <179810466990.3131.16027714812448218175@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-2-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-2-4fe2ae8655ec@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 7 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, mptcp_userspace_pm_dump_addr() reports the
  kernel-created ID 0 entry in every MPTCP_PM_CMD_GET_ADDR dump, and a…
- [Medium] At this commit, MPTCP_PM_CMD_REMOVE with ID 0 does not unlink
  the new ID0 entry.
- [Medium] At this commit, a SUBFLOW_CREATE request with ID 0 sent before
  the connection is fully established leaves its entry in the list after…
- [Medium] At this commit, local_addr_used is incremented when userspace
  adds an ID0 entry through mptcp_userspace_pm_append_new_local_addr(),…
- [Medium] mptcp_pm_userspace_created() only checks whether ID 0 is
  already in the list, not whether the initial address is.
- [Medium] Clearing the port of an ID0 request before validation in
  mptcp_pm_nl_subflow_create_doit() bypasses the address/ID conflict…
- [Medium] A failed MPTCP_PM_CMD_SET_FLAGS request can now change the
  backup priority of future subflows on the initial address.
- [Low] MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0 (explicit, or implied by a
  missing ID attribute) and a local address other than the initial one…

--

mptcp: pm: userspace: properly handle the ID0 case

This commit adds the initial local address, with ID 0 and no port, to the
userspace PM local address list when a connection is created. ID 0 can then be
handled like any other local address, instead of as an exception. It also
ignores the local port when creating an ID0 subflow, and keeps the ID0 entry
when a subflow is destroyed or could not be created.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f335eef1d2c98..41e2be5468ab8 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -68,7 +73,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  		addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
>  		if (addr_match && entry->addr.id == 0 && needs_id)
>  			entry->addr.id = e->addr.id;
> -		id_match = (e->addr.id == entry->addr.id);
> +		/* With needs_id, the ID is not known: only match the address */
> +		id_match = needs_id ? addr_match : e->addr.id == entry->addr.id;

[Severity: Low]
Should the commit message also list the rejection of ID 0 with a local address
other than the initial one?

With the ID0 entry now always in the list, MPTCP_PM_CMD_SUBFLOW_CREATE with
ID 0 (explicit, or implied by a missing ID attribute) and another local
address gives id_match = true and addr_match = false in
mptcp_userspace_pm_append_new_local_addr() in net/mptcp/pm_userspace.c.

It then returns -EINVAL with "did not match address and id", while this
request was accepted before.

The rejection looks intended, but the list of changes visible to the userspace
daemon only mentions 0.0.0.0 for ID0:

    - The ID0 can no longer be used with any address (0.0.0.0). Before, it
      only worked if the route was using the initial address.

The "userspace pm create id 0 subflow" test in mptcp_join.sh uses 10.0.3.2
with ID 0, so would it fail at this commit? A later patch in the series,
"selftests: mptcp: join: new ID0 subflow from the right IP", adapts it.

>  		if (addr_match || id_match)
>  			break;
>  		__set_bit(e->addr.id, id_bitmap);
> @@ -125,6 +131,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> +	/* Linked to the initial subflow: only removed with RM_ADDR */

[Severity: Medium]
Is this comment in mptcp_userspace_pm_delete_local_addr() accurate at this
commit? The commit message says something similar: "only MPTCP_PM_CMD_REMOVE
should remove it".

When MPTCP_PM_CMD_REMOVE is sent with ID 0, mptcp_pm_nl_remove_doit() in
net/mptcp/pm_userspace.c skips the code calling list_del_rcu():

	if (id_val == 0) {
		err = mptcp_userspace_pm_remove_id_zero_address(msk);
		goto out;
	}

mptcp_userspace_pm_remove_id_zero_address() only queues an RM_ADDR via
mptcp_pm_remove_addr(). Does the ID0 entry then stay in
userspace_pm_local_addr_list until the connection is destroyed, even though
the command succeeded?

This appears to be resolved later in the series by "mptcp: pm: userspace: no
ID0 exception for RM_ADDR", which drops this branch.

> +	if (is_init_id0(entry))
> +		return 0;

[Severity: Medium]
Can this early return leave a wrong ID0 entry behind after a failed
MPTCP_PM_CMD_SUBFLOW_CREATE?

On the client side, the msk can be found by its token before the connection is
fully established. If a request with ID 0 is sent at that time:

mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()   <- adds the ID0 entry
  __mptcp_subflow_connect()                    <- returns -ENOTCONN
  mptcp_userspace_pm_delete_local_addr()       <- returns 0, entry kept

mptcp_pm_userspace_created() then finds an ID0 entry and does not add the
initial address:

	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

Would ID 0 then stay linked to the address from the failed request?

This appears to be resolved later in the series by "mptcp: pm: userspace: keep
addr on subflow destroy", which checks mptcp_is_fully_established() before
adding the entry, and removes this early return.

[Severity: Medium]
Does this early return also leave local_addr_used one too high when the ID0
entry was added by the userspace daemon?

At this commit, mptcp_userspace_pm_append_new_local_addr() increments the
counter for any new entry, including ID0:

	list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
	msk->pm.local_addr_used++;

The matching decrement at the end of mptcp_userspace_pm_delete_local_addr() is
now skipped for this entry, and the value is exposed to userspace as
mptcpi_local_addr_used.

This can happen when the daemon adds the ID0 entry before the "created" event,
or after the allocation in mptcp_pm_userspace_created() failed.

This appears to be resolved later in the series by "mptcp: pm: userspace: ID0
is not part of local_addr_used".

> +
>  	/* TODO: a refcount is needed because the entry can
>  	 * be used multiple times (e.g. fullmesh mode).
>  	 */
> @@ -421,6 +431,14 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto create_err;
>  	}
>  
> +	local.addr = entry.addr;
> +	local.flags = entry.flags;
> +	local.ifindex = entry.ifindex;
> +
> +	/* The ID0 entry has no port: this one is only for the new subflow */
> +	if (!entry.addr.id)
> +		entry.addr.port = 0;

[Severity: Medium]
Can clearing the port here, in mptcp_pm_nl_subflow_create_doit(), hide a
conflict with an entry using the same address and port, but another ID?

Suppose the initial address is A, and A:Q is already registered with ID 7. For
an MPTCP_PM_CMD_SUBFLOW_CREATE request using A:Q with ID 0:

  - entry.addr becomes A:0, matches the ID0 entry, and is accepted
  - local.addr is still A:Q, and is passed to __mptcp_subflow_connect()

The new subflow is then bound to A:Q with the local ID 0, while
mptcp_userspace_pm_lookup_addr() returns the ID 7 entry for A:Q. Without the
port being cleared, this request would match A:Q by address but not by ID, and
return -EINVAL.

Should the original port be checked against the existing entries first?

At this commit, destroying this subflow also removes the ID 7 entry, because
mptcp_pm_nl_subflow_destroy_doit() looks up A:Q before calling list_del_rcu():

	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);

This second effect appears to be resolved later in the series by "mptcp: pm:
userspace: keep addr on subflow destroy", but the missing conflict check seems
to remain at the end of the series.

> +
>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,

[ ... ]

> @@ -713,6 +727,33 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  	return ret;
>  }
>  
> +/* Add the initial local address (ID0) to the local list: easier that way */
> +void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk)
> +{
> +	struct mptcp_pm_addr_entry *entry;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +
> +	/* The userspace daemon might have already added an ID0 entry */
> +	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
> +		goto out;

[Severity: Medium]
Should mptcp_pm_userspace_created() also check if the initial address is
already in the list with another ID?

On the client side, the msk can be found by its token before this function is
called, and mptcp_pm_nl_announce_doit() doesn't check the connection state. If
the daemon announces the initial address A without a port and with ID 5 before
the "created" event, the list ends up with:

  {A, port 0, ID 5}
  {A, port 0, ID 0}

The first entry then hides the second one. For a later
MPTCP_PM_CMD_SUBFLOW_CREATE with A and ID 0, the loop in
mptcp_userspace_pm_append_new_local_addr() stops at the ID 5 entry:

	if (addr_match || id_match)
		break;

Here addr_match is true and id_match is false, so would this valid request
fail with -EINVAL?

The commit message covers a daemon not waiting for the "created" event, but
only when it added an ID0 entry. This check looks the same at the end of the
series.

> +
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	if (!entry)
> +		goto out;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port = 0; /* msk port */
> +
> +	/* The initial address ID doesn't increment local_addr_used */
> +	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);

[Severity: Medium]
Will this entry now show up in every MPTCP_PM_CMD_GET_ADDR dump?

At this commit, mptcp_userspace_pm_dump_addr() in net/mptcp/pm_userspace.c only
skips the IDs that have already been dumped:

	if (test_bit(entry->addr.id, bitmap->map))
		continue;

A get request for ID 0 now also succeeds, via mptcp_userspace_pm_get_addr().
The commit message doesn't list these changes.

The "userspace pm add & remove address" and "userspace pm create destroy
subflow" tests in mptcp_join.sh compare the exact output of the dump. Would
they fail at this commit because of the additional ID 0 line?

The dump part appears to be resolved by the next patch, "mptcp: pm: userspace:
don't dump initial ID0", which also documents that the entry can still be
retrieved by asking for ID 0 explicitly.

[Severity: Medium]
With this entry in the list, can a failed MPTCP_PM_CMD_SET_FLAGS request change
the backup priority of the next subflows using the initial address?

mptcp_userspace_pm_set_flags() in net/mptcp/pm_userspace.c modifies the entry
before checking that the subflow exists:

	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
	if (entry) {
		if (bkup)
			entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
		else
			entry->flags &= ~MPTCP_PM_ADDR_FLAG_BACKUP;
	}
	...
	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

If the request has the initial address and a remote endpoint not matching any
active subflow, e.g. one that has just been closed, -EINVAL is returned with
"subflow not found", but the flag is not restored.

The next MP_JOIN received on the initial address would then use it:

subflow_token_join_request()
  mptcp_pm_is_backup()
    mptcp_pm_userspace_get_priority()

The missing rollback already existed for the other registered addresses, but
the initial address normally had no entry to modify before this patch.

Should the flag only be updated when mptcp_pm_mp_prio_send_ack() succeeds?
mptcp_userspace_pm_set_flags() looks unchanged at the end of the series.

> +
> +out:
> +	spin_unlock_bh(&msk->pm.lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
