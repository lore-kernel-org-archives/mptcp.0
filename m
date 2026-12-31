Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696987;
	b=rDPh2JTNQL35mXhaGfYLgRI0LsPBIlberaWLj5u7BQGSGhb85rBf+GqbMqEWnipRupHj
	 R31WZ+QEyFUVfV0q/G17fkohiujfTRRWizkBTqCSnOf0KZ3Eaz7F5Yiov77VvmWn32LQ9
	 wvtBpZevpvv5yG5xKUTnaUALpIyt0bkOTZmGrsgnJsM6HON3tvSYhmB8KO2IBbn5Fegt8
	 pw3LKcKeV7lh9oqCEUt2AV6WVkaqW/AkTmYRQQlVRP+Lsn5piZ1GDkyK8Atbp2nWEBl+T
	 GOeifQ63wPHKst27HVgAroIpAEnBfDgTyF49YA18Ge7XdnPrQ/Qs4bCBued2UJsNBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696987;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yxvMSGHj+ZcV9nPpmDnfq7FOv0Im1jeZz8CfTjz3kr0=;
	b=DoyFZRdCMUbsEMbN2GKLAo7LenI30nEZpN3huXV2rNAhQk17TO35e+rfO2WwFvhb6n63
	 eWJXGFVOagqWhXn3tD6yb4NRPKYFRhmmvvqNxezlwhiJLxeVTsk81Ms+Ud0A87ebLUC4r
	 /R7x6N5BZksloRIKlWFgwIocBjYtsGwXJ4tbOT6Ea92HuSQWJGZ6h3myZMG0ze0E8Fvr2
	 7c/n0VuOx8dlh+LjPobx596+huv6xWG2YL3C5nwCpOL60T1vcoAN4EJKZ3P60UOnZVvJn
	 FF2pq4Xe+6K0LF0bsdv26SrEa/6QS4QWOdteGS0cGlXOHxR9kjKPQoHa96mmtzPvcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CW/NLNLs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95929606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW/NLNLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04E431F000DA;
	Thu, 31 Dec 2026 06:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696987;
	bh=yxvMSGHj+ZcV9nPpmDnfq7FOv0Im1jeZz8CfTjz3kr0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CW/NLNLsRWPQVY2IpJSclA1jrKQqipzVxR6gF0DJ3ch/K9qkB0IRP8wsaAl73iCnC
	 tMaimdOibo6CNqKKjG5eL8fyuB/jxj6SlFjjnNXicWPI5xrHTVGEAiO9W04SF1lvm1
	 Fg8zpM/aC7uFShXnXgKF9MOHMtfRlVWVM4wFbqWuTXNXU1jYfCD0kHZoAWuKwg6A+g
	 5I1MBlS5HcoZ9IEOGKA4udpOzs/GfZDge8rGoN9Xgd0459e5MGzqi+eRStkZCNz/iU
	 YT7wgvcxGCLUuMvC+YK7VcSi9SivnqDw/L3JclniE8ZVcZi5uG95U9phd6wUnPQZKk
	 jqSlwx7XKoGqw==
Subject: Re: [PATCH mptcp-net v10 02/19] mptcp: pm: userspace: properly handle
 the ID0 case
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:06 +0000
Message-ID: <179869698658.3131.9646611263371700227@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-2-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-2-446ff86ebfbd@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, three userspace PM subtests in
  tools/testing/selftests/net/mptcp/mptcp_join.sh fail.
- [Medium] At this commit, MPTCP_PM_CMD_REMOVE with ID 0 does not unlink
  or free the ID0 entry.
- [Medium] At this commit, the initial address can be registered twice,
  under ID0 and under a nonzero ID.
- [Medium] At this commit, local_addr_used depends on who added the ID0
  entry.
- [Medium] At this commit, a SUBFLOW_CREATE with ID 0 sent before the
  connection is fully established leaves a stale ID0 entry behind.

--

mptcp: pm: userspace: properly handle the ID0 case

This commit adds the initial local address to the userspace PM local address
list as an ID0 entry when a connection is created, so that it can be handled
like any other local address. It also ignores the local port when creating a
subflow with the ID0, and keeps the ID0 entry when a subflow is destroyed or
could not be created.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index bd19e3d641579..621e8d0f867d8 100644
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
>  		if (addr_match || id_match)
>  			break;

[Severity: Medium]
Do three userspace PM subtests in
tools/testing/selftests/net/mptcp/mptcp_join.sh fail at this commit?

The subtest "userspace pm create id 0 subflow" requests the ID 0 from an
address which is not the initial one (10.0.1.2):

    userspace_pm_add_sf $ns2 10.0.3.2 0

In mptcp_userspace_pm_append_new_local_addr(), this request now matches the
automatically added ID0 entry by ID only. With id_match true and addr_match
false, ret stays at -EINVAL and mptcp_pm_nl_subflow_create_doit() fails.

The subtests "userspace pm add & remove address" and "userspace pm create
destroy subflow" compare the whole address dump with an exact string, e.g.:

    userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"

mptcp_userspace_pm_dump_addr() now also emits the ID0 entry, so the strict
comparison in mptcp_lib_check_output() no longer matches.

This is resolved later in the series by "mptcp: pm: userspace: don't dump
initial ID0" and "selftests: mptcp: join: new ID0 subflow from the right IP".

Could these changes be reordered or squashed, to keep the selftests passing
during a bisection?

>  		__set_bit(e->addr.id, id_bitmap);
> @@ -125,6 +131,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> +	/* Linked to the initial subflow: only removed with RM_ADDR */
> +	if (is_init_id0(entry))
> +		return 0;
> +

[Severity: Medium]
Is the ID0 entry ever removed by MPTCP_PM_CMD_REMOVE at this commit?

The comment says the entry is only removed with RM_ADDR, but
mptcp_pm_nl_remove_doit() in net/mptcp/pm_userspace.c still has this special
case:

    if (id_val == 0) {
        err = mptcp_userspace_pm_remove_id_zero_address(msk);
        goto out;
    }

mptcp_userspace_pm_remove_id_zero_address() only queues an RM_ADDR via
mptcp_pm_remove_addr(). The list_del_rcu() and kfree_rcu_mightsleep() calls
further down in mptcp_pm_nl_remove_doit() are skipped.

After a successful remove command with the ID 0, the stale entry then seems to
still resolve lookups, and to block the reuse of the ID 0 with another
address, until the msk is disconnected or destroyed.

This is fixed later in the series by "mptcp: pm: userspace: no ID0 exception
for RM_ADDR". Should that change come before or with this one?

>  	/* TODO: a refcount is needed because the entry can
>  	 * be used multiple times (e.g. fullmesh mode).
>  	 */
> @@ -419,6 +429,14 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
> +
>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

[Severity: Medium]
What happens if a subflow create command with the ID 0 is received before the
connection is fully established?

In mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c), the entry is
appended without the msk socket lock, and before the established check done in
__mptcp_subflow_connect(). The msk can already be found by token in SYN_SENT,
after mptcp_token_new_connect():

    mptcp_pm_nl_subflow_create_doit()
        mptcp_userspace_pm_append_new_local_addr()
            adds { address X, id 0, port 0 }
        __mptcp_subflow_connect()
            returns -ENOTCONN
        mptcp_userspace_pm_delete_local_addr()
            is_init_id0() is true: the entry is kept

    mptcp_finish_connect()
        mptcp_pm_new_connection()
            mptcp_pm_userspace_add_id0()
                finds an ID0 entry: the initial address is not added

If X is not the initial address, would the ID0 stay linked to the wrong
address, with later ID0 requests for the real initial address failing with
-EINVAL?

It looks like a disconnect and reconnect racing with this command can leave a
stale entry in the same way.

Both windows are closed later in the series by "mptcp: pm: userspace: no cmd
after a disconnect" and "mptcp: pm: userspace: keep addr on subflow destroy".
Could they be placed before this patch?

>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,

[ ... ]

> @@ -711,6 +725,33 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  	return ret;
>  }
>  
> +/* Add the initial local address (ID0) to the local list: easier that way */
> +void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
> +{
> +	struct mptcp_pm_addr_entry *entry;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +
> +	/* The userspace daemon might have already added an ID0 entry */
> +	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
> +		goto out;

[Severity: Medium]
Can the initial address be registered twice here, with the ID 0 and with
another ID?

mptcp_pm_userspace_add_id0() in net/mptcp/pm_userspace.c only checks if an
entry with the ID 0 exists. On an active connection still in SYN_SENT, the
daemon can already announce the initial address, without a port and with a
nonzero ID, via mptcp_pm_nl_announce_doit().

When mptcp_finish_connect() later reaches this function, no ID0 entry is
found, and a second entry is added for the same address.

Address lookups then return the earlier entry with the nonzero ID. A later
subflow create command for this address with the ID 0 also stops at that
entry in mptcp_userspace_pm_append_new_local_addr(), with addr_match true and
id_match false, and fails with -EINVAL.

This double registration is removed later in the series by "mptcp: pm:
userspace: ID0 is not part of local_addr_used". Would it make sense to check
the address here as well in this patch?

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
Is local_addr_used still consistent when the ID0 entry is added by the
userspace daemon instead of by mptcp_pm_userspace_add_id0()?

The entry is not counted here, but mptcp_userspace_pm_append_new_local_addr()
in net/mptcp/pm_userspace.c increments the counter for any new entry:

    list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
    msk->pm.local_addr_used++;

This path is used for a subflow create command with the ID 0, sent before the
"created" event or after a failed allocation in this function.

mptcp_userspace_pm_delete_local_addr() then returns early because of the new
is_init_id0() check, and skips the matching decrement:

    if (is_init_id0(entry))
        return 0;
    ...
    msk->pm.local_addr_used--;

Does this leave mptcpi_local_addr_used, filled by mptcp_diag_fill_info(), off
by one for that connection?

This is fixed later in the series by "mptcp: pm: userspace: ID0 is not part of
local_addr_used". Could the same rule be applied in the append helper in this
patch?

> +
> +out:
> +	spin_unlock_bh(&msk->pm.lock);
> +}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
