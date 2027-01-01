Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802245;
	b=UaQDYvOh6ltjutftTl2ytL8hAHt8kVoA0dpQepvUzyAmpocxP0fQy8ucwQJxwoXZABBg
	 23UjOu6ypmJIDRQFsxSyeNFleDhDHpPtzyzOI6uaIEjEx2WEezwCQo97XPt/Pu+3DHsu4
	 DwIftc9GE5lfxl7PVqvZ/k//nxvXAdHlb96Y4PmO/L9pDEBeEWMCMyZFzJlGgX7a77Ttu
	 DPGGPiRcw+Sx92RHiO1xs9F9H+267EikqWRFfPtPTmf2ECzSiHJU2S8EPwdXgaAwOeyKS
	 GdE2jRHh2e6ijR/fxgBGmug7NxmYiZos6MbEvDzO8tMo9/s8ZwsuRbMv+sM5+XiPmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802245;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hm2DcisY3lmAtCN2VlcbkhISIfu1qq10Ik6lgp4zCfA=;
	b=MNmzGDX1Feoj5qAr/isWrTrWtSGJ526Fmzit/0bopLevjEj4Al3ftRYbeeRm0pK5nzu7
	 IMS/8j3bpXvmfXlJ02XAtjiy379JJq3p6N5P2FnuL9jICfLzzh3ijKaH6lmM9Bv1dBAW1
	 Cd/RUh5ClnyobIKzT5ItWGQoJyjHFPcaKJSekmcpYlmpenOzm/cQ/tk98YDJSd4/8pQNU
	 ee+b0wrQe7IJjO+q7og1nM3WGsYG1tM2srQwwqMgQJF3tMPDSqQ2IJpiudfFys6uPDWRM
	 +OPUShCYIN5SNVHJA6PP6xDq7XHb6572RGdxoUWnC4IsZN0UmeUYdNou9xtXv8xaKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqmCBJJB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECF2606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqmCBJJB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345321F000C4;
	Fri,  1 Jan 2027 11:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802245;
	bh=hm2DcisY3lmAtCN2VlcbkhISIfu1qq10Ik6lgp4zCfA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GqmCBJJBTkeGXv7klEeX8EY4PWggt+xy9C1MU86CjgQZFYU/ptE95Dtmv2gwVWxlf
	 dPXU/Qc4YNe6K33S8oGYbrJ5JWHthydIqwrMjtKdGI7Vk1W8+Y7FdWziwgxCr4pWU2
	 56C/IhrxCk/a7bAZbCe59DUicJqJP6azki/M8NxexX5hVhwIPznTqkLNzyQ3t08ute
	 9NAfcxo+XXn9d7vL+H8Fk57UU+i3VSEUJsW8cXvIrJmEUFk3v6wV+Xs+2Lf4/EJsQi
	 mA3+kj00HJgUFenXCkOIWNIwWxX9Ig0zHaYeVh/Yg2rARcVwkxI4ujVOnuk5CGdruI
	 xa4g9y9lEI8ZQ==
Subject: Re: [PATCH mptcp-net v11 02/21] mptcp: pm: userspace: properly handle
 the ID0 case
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:24 +0000
Message-ID: <179880224477.3131.17950488750252333110@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-2-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-2-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the automatic ID0 entry added by
  mptcp_pm_userspace_add_id0() breaks existing mptcp_join.sh subtests.
- [Medium] At this commit, MPTCP_PM_CMD_REMOVE with ID 0 does not remove
  the new ID0 list entry.
- [Medium] At this commit, a failed MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0
  is not rolled back.
- [Medium] At this commit, mptcp_pm_userspace_add_id0() checks only
  whether ID 0 is in the list, not whether the initial address is.
- [Medium] At this commit, the two places that insert an ID0 entry
  disagree on pm.local_addr_used.
- [Low] The commit message lists the "changes visible to the userspace
  daemon" but leaves out two.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but an MP_JOIN
  received on an explicitly announced alternative port of the initial…
- [Medium] This problem wasn't introduced by this patch, but for non-zero
  IDs a failed MPTCP_PM_CMD_SUBFLOW_CREATE deletes the matching local…

--

mptcp: pm: userspace: properly handle the ID0 case

This commit adds the initial local address, with ID 0, to the userspace PM
local address list when a connection is created, so that ID 0 is handled like
the other entries. It also ignores the local port when creating a subflow with
ID 0, and keeps the ID 0 entry when a subflow is destroyed or could not be
created.

> The initial address is now handled like the other ones, with a few
> changes visible to the userspace daemon:
>
> - Without a specific port, it can no longer be used with another ID.
>
> - With the ID0 entry in the list, the ID0 can no longer be used with
>   another address, or with any address (0.0.0.0). Before, the latter
>   only worked if the route was using the initial address, or one already
>   in the list.

[Severity: Low]
This isn't a bug, but could this list also mention two other changes visible
to the userspace daemon?

The first one is about MPTCP_PM_CMD_SUBFLOW_CREATE requests without
MPTCP_PM_ADDR_ATTR_ID. In net/mptcp/pm_netlink.c,
mptcp_pm_parse_pm_addr_attr() only sets the ID when the attribute is present:

	if (tb[MPTCP_PM_ADDR_ATTR_ID])
		addr->id = nla_get_u8(tb[MPTCP_PM_ADDR_ATTR_ID]);

A missing ID is then treated as ID 0 by mptcp_pm_nl_subflow_create_doit().
Such a request from a secondary address was accepted before this patch, and
now fails with -EINVAL and "did not match address and id". The current text
reads as if only daemons explicitly passing ID 0 were affected.

The second one is about MPTCP_PM_CMD_GET_ADDR with a token and ID 0. It now
returns an entry that the daemon never added, where it previously failed with
"address not found".

The later commit "mptcp: pm: userspace: don't dump initial ID0" notes that the
entry can still be retrieved by asking for ID 0, but the case where the ID is
omitted does not seem to be described anywhere in the series.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 23c0adbf711b1..98eeaa3c5e6a3 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -545,6 +545,10 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
>  	pr_debug("msk=%p, token=%u side=%d\n", msk, READ_ONCE(msk->token), server_side);
>  
>  	WRITE_ONCE(pm->server_side, server_side);
> +
> +	if (mptcp_pm_is_userspace(msk))
> +		mptcp_pm_userspace_add_id0(msk, ssk);
> +

[Severity: Medium]
Do some existing subtests in tools/testing/selftests/net/mptcp/mptcp_join.sh
fail at this commit, now that mptcp_pm_new_connection() adds this entry for
every userspace PM connection?

The "userspace pm create id 0 subflow" subtest uses 10.0.3.2, while the
initial address is 10.0.1.2:

	userspace_pm_add_sf $ns2 10.0.3.2 0

mptcp_userspace_pm_append_new_local_addr() now finds id_match without
addr_match, and returns -EINVAL.

The "userspace pm add & remove address" and "userspace pm create destroy
subflow" subtests compare the exact output of the dump, for example:

	userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"

mptcp_userspace_pm_dump_addr() now also emits the ID 0 entry there.

This looks limited to bisection. It appears to be resolved later in the series
by "mptcp: pm: userspace: don't dump initial ID0" and "selftests: mptcp: join:
new ID0 subflow from the right IP".

Would it make sense to reorder or squash these changes, to keep the selftests
passing at each commit?

>  	mptcp_event(MPTCP_EVENT_CREATED, msk, ssk, GFP_ATOMIC);
>  }
>  
> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 76aed0340d246..94530719e101a 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -27,6 +27,11 @@ void mptcp_userspace_pm_free_local_addr_list(struct mptcp_sock *msk)
>  	}
>  }
>  
> +static bool is_init_id0(struct mptcp_pm_addr_entry *entry)
> +{
> +	return entry->addr.id == 0 && entry->addr.port == 0;
> +}
> +
>  static struct mptcp_pm_addr_entry *
>  mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
>  			       const struct mptcp_addr_info *addr)

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can an
MP_JOIN received on an announced alternative port of the initial address get
local ID 0 instead of the announced ID?

mptcp_pm_get_local_id() in net/mptcp/pm.c ignores the port, and returns before
the userspace PM lookup:

	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;

The backup flag comes from mptcp_pm_userspace_get_priority() instead. It uses
mptcp_userspace_pm_lookup_addr(), which prefers the entry with the exact port.

If the initial address has been announced with another port and ID, and the
peer joins that port, the ID and the priority can then refer to different
entries. A later RM_ADDR for the announced ID would not match the subflow.

This appears to be resolved later in the series: "mptcp: pm: userspace: no ID0
exception for RM_ADDR" restricts this shortcut to the in-kernel PM, and
"mptcp: pm: kernel: use announced ID for initial addr:port" covers the
in-kernel PM.

> @@ -135,6 +140,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> +	/* Linked to the initial subflow: only removed with RM_ADDR */

[Severity: Medium]
Is the ID 0 entry really removed with RM_ADDR at this commit? The commit
message also says that "only MPTCP_PM_CMD_REMOVE should remove it".

In net/mptcp/pm_userspace.c, mptcp_pm_nl_remove_doit() still has a dedicated
path for ID 0:

	if (id_val == 0) {
		err = mptcp_userspace_pm_remove_id_zero_address(msk);
		goto out;
	}

mptcp_userspace_pm_remove_id_zero_address() only queues an RM_ADDR via
mptcp_pm_remove_addr(), and never unlinks the entry from
userspace_pm_local_addr_list.

After a remove request for ID 0, the stale entry then seems to stay until the
msk is destroyed or disconnected, and ID 0 cannot be reused with another
address.

This appears to be resolved later in the series by "mptcp: pm: userspace: no
ID0 exception for RM_ADDR", which drops this dedicated path.

> +	if (is_init_id0(entry))
> +		return 0;
> +

[Severity: Medium]
Can this early return in mptcp_userspace_pm_delete_local_addr() leave a wrong
ID 0 entry behind after a failed MPTCP_PM_CMD_SUBFLOW_CREATE?

is_init_id0() only looks at the ID and the port, so it also matches an entry
that the failing request has just added with an arbitrary address X. If the
request arrives while the client msk is still in SYN_SENT:

mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()  <- adds {X, ID 0}
  __mptcp_subflow_connect()                   <- returns -ENOTCONN
  mptcp_userspace_pm_delete_local_addr()      <- returns 0, entry kept

Later, mptcp_pm_userspace_add_id0() finds this entry and skips the real
initial address:

	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

ID 0 would then stay linked to X for this connection.

This appears to be resolved later in the series: "mptcp: pm: userspace: keep
addr on subflow destroy" checks that the msk is fully established before
adding the entry and drops this early return, and "mptcp: pm: userspace: keep
known addr on connect error" only rolls back entries created by the same
request.

>  	/* TODO: a refcount is needed because the entry can
>  	 * be used multiple times (e.g. fullmesh mode).
>  	 */

[ ... ]

> @@ -435,10 +452,6 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto release_sock;
>  	}
>  
> -	local.addr = entry.addr;
> -	local.flags = entry.flags;
> -	local.ifindex = entry.ifindex;
> -
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

[Severity: Medium]
This isn't a bug introduced by this patch, but for non-zero IDs, can this
error path in mptcp_pm_nl_subflow_create_doit() delete a local address entry
that existed before the request?

mptcp_userspace_pm_append_new_local_addr() returns the same ID for a new entry
and for a reused one:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

The error path then calls mptcp_userspace_pm_delete_local_addr() in both
cases. With a second subflow created from an already registered address to an
unreachable destination, the entry is deleted even if it is still announced or
used by another subflow.

A later MPTCP_PM_CMD_REMOVE for that ID would then fail, and no RM_ADDR could
be sent.

This appears to be resolved later in the series by "mptcp: pm: userspace: keep
known addr on connect error", which only deletes the entry if this request
created it.

> @@ -716,6 +729,33 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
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
Should mptcp_pm_userspace_add_id0() also check whether the initial address is
already in the list with another ID?

If the daemon gets the token early, and announces the initial address A with
ID 5 and no port before the "created" event, the list would end up with two
entries without a port for the same address:

	{A, ID 5}, {A, ID 0}

mptcp_userspace_pm_lookup_addr() then returns the first one, with ID 5, for A.

As a result, MPTCP_PM_CMD_SUBFLOW_DESTROY on the initial subflow would delete
the ID 5 entry, and MPTCP_PM_CMD_SUBFLOW_CREATE with A and ID 0 would fail.

This appears to be resolved later in the series by "mptcp: pm: userspace: ID0
is not part of local_addr_used", where this helper calls
mptcp_userspace_pm_append_new_local_addr(), which refuses an address already
present with another ID.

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

[Severity: Medium]
Is pm.local_addr_used still consistent when the ID 0 entry is added by the
daemon rather than by mptcp_pm_userspace_add_id0()?

At this commit, mptcp_userspace_pm_append_new_local_addr() counts every new
entry, including one with ID 0:

	list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
	msk->pm.local_addr_used++;

The new is_init_id0() check in mptcp_userspace_pm_delete_local_addr() then
returns before the matching decrement.

This can happen if the daemon adds the ID 0 entry before the "created" event,
or if the GFP_ATOMIC allocation above failed and the daemon later creates a
subflow with ID 0. The mptcpi_local_addr_used value exported by
mptcp_diag_fill_info() would then be one too high for the life of the
connection.

This appears to be resolved later in the series by "mptcp: pm: userspace: ID0
is not part of local_addr_used", which skips the increment for this entry.

> +	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
> +
> +out:
> +	spin_unlock_bh(&msk->pm.lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
