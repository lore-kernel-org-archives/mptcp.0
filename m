Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249022;
	b=yx/712g2dsnSM9ZVRD/EK85FcH7Hq9OC8opom9fHqFrbJ3M4A5QSqlXuqoM2uIBjjvD5
	 4zI8+BhPxKWi5EuYsVQpxmnABKiYkxcKoXWpMxXTO7iRm7zY2GzrPc/LFmgTtsY02KM1T
	 EzxbWbK4EwT4dJDj0V2a7zBFNNciJISl7XiTH6+QufV1qjYVGALoR+y7GKBCPUBACsezI
	 UkCrG9S996ugdc2THsIJl6VrPF6kNfoGL4eT7sc5Z1nDcMS3qoLUVf4mO3XHK6cz8TppV
	 ujKrbnJFXSVJvR5D+qKJfGPcHyIMUs9Kn3YvT59A5RtXxpHtPvbJEHtDkwTQ1FAHPLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249022;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GO7od+3hBHxA5+eDWbbnOI0K/tomsEgQYQD2moD3o24=;
	b=qXfwRGHEhvgxpYJwtONqntA2gKh8GvAZgnZIV+ghxpxnQEir6DnMTyDL4mEx4kE/H6Mr
	 e3skCa3sF+yb6wNwxwLcrnHRhqzWgHbkb/9DEcs43qaBNFtbNh5qDjMfW+K5FjEJLUo6T
	 ioALJTS9jT2pt12NZ4pCPRgYHDO2RIenv41u4MppkurQYeK/BTuKn3fP5aOP8YqJ7Rl3A
	 Ltj9HcWJXFQXik0X17VfFkFT+3Jc9ezsaTC8uvdKUQmkuh8fvHWY/7W6lOeTzFNPhSaMT
	 I3t4ZvFHhduJbKjls1/Sb/vxe/ZbVjKXUUmg9eatQZ3HAGOtxqNx1HI2PVQh0/PePag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeUpf8uR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAFA606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeUpf8uR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E441F000DA;
	Sat, 26 Dec 2026 01:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249022;
	bh=GO7od+3hBHxA5+eDWbbnOI0K/tomsEgQYQD2moD3o24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oeUpf8uR/gSt5hQ/gtHBQOAjLfvHFFvCvf/ngWvIxymgxemdxjSL6zqfGxs1ocNrK
	 ML7ZgT2l+fvF0+rWEQ0aUrlJJd8FduoiJlYvXJ60+uSCQEu80wD15PgEQwW+xqZD+1
	 lJyF2soBdT6UV1p8vNcqc4/ybXcRKveCCAVCB4oKHGkCqj+Z/pFayoFzmLvH6881o0
	 6vVpLW64BLCbuU/1PjiybMwIzY6bS3ON64afCAhL5jV1hR1oZxbOmd78FRXz0LYCvd
	 Fg+kX07SM6+EfTCZtArH0tQ+PYjNsU+JxCZqLFRolLUtEUZC+6t+ciNWFrvBBAurSb
	 NGNuGfHfPMvqg==
Subject: Re: [PATCH mptcp-net v9 02/19] mptcp: pm: userspace: properly handle
 the ID0 case
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:01 +0000
Message-ID: <179824902177.3131.17122047126954236884@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-2-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-2-b2d3d2611e5b@kernel.org>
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

- [Medium] At this commit, the mptcp_join.sh userspace PM subtests are
  not adapted.
- [Medium] At this commit, MPTCP_PM_CMD_REMOVE with ID 0 goes through
  mptcp_userspace_pm_remove_id_zero_address(), which sends the RM_ADDR…
- [Medium] At this commit, mptcp_pm_userspace_add_id0() only checks
  whether ID 0 is already in the list, not whether the initial address…
- [Medium] At this commit, an ID0 entry added through
  mptcp_userspace_pm_append_new_local_addr() increments local_addr_used,…
- [Medium] At this commit, mptcp_pm_nl_subflow_create_doit() appends the
  ID0 entry before taking the msk socket lock, does not recheck the…

--

mptcp: pm: userspace: properly handle the ID0 case

This commit adds the initial local address (ID0) to the userspace PM local
address list when a connection is created, so that it can be handled like the
other local addresses. It also avoids matching the ID0 entry when a new ID is
needed, ignores the local port when creating a subflow with the ID0, and keeps
the ID0 entry when a subflow is destroyed or could not be created.

All the questions below are about the state of the tree at this commit. Later
patches in the same series appear to resolve each of them, as noted in each
comment.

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
Do the userspace PM subtests in mptcp_join.sh still pass at this commit?

With the ID0 entry now in the list, using ID 0 with another address gives
id_match without addr_match in mptcp_userspace_pm_append_new_local_addr(), and
-EINVAL is returned. This is described in the commit message, but the
"userspace pm create id 0 subflow" subtest does exactly that, while the
initial address is 10.0.1.2:

tools/testing/selftests/net/mptcp/mptcp_join.sh:userspace_tests() {
    ...
		userspace_pm_add_sf $ns2 10.0.3.2 0
    ...
}

The exact-match dump checks in the same function do not expect the additional
ID0 line either, for example:

		userspace_pm_chk_dump_addr "${ns2}" \
			"" \
			"after rm_sf 20"

Later in the series, "mptcp: pm: userspace: don't dump initial ID0" removes
the extra line, and "selftests: mptcp: join: new ID0 subflow from the right
IP" adapts the ID0 subtest.

Could these changes be ordered or squashed to avoid the bisection gap?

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
Is the ID0 entry really removed with RM_ADDR at this commit?

In net/mptcp/pm_userspace.c, MPTCP_PM_CMD_REMOVE with ID 0 still takes the
special case, before the lookup and the list_del_rcu() used for other IDs:

mptcp_pm_nl_remove_doit() {
    ...
	if (id_val == 0) {
		err = mptcp_userspace_pm_remove_id_zero_address(msk);
		goto out;
	}
    ...
}

mptcp_userspace_pm_remove_id_zero_address() calls mptcp_pm_remove_addr() to
send the RM_ADDR, but it doesn't touch userspace_pm_local_addr_list.

After a successful removal of ID 0, does the initial address stay bound to
ID0, so that a later MPTCP_PM_CMD_SUBFLOW_CREATE or MPTCP_PM_CMD_ANNOUNCE
using this address with another ID gets -EINVAL until the msk is destroyed?

The commit message says the existing exceptions are removed in the following
patches, and "mptcp: pm: userspace: no ID0 exception for RM_ADDR" does remove
this one later in the series.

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
Can a request with ID 0 that is sent too early leave a wrong ID0 entry in the
list?

In mptcp_pm_nl_subflow_create_doit(), the entry is appended before taking the
msk socket lock, without rechecking the token or the state of the connection.
If the request is handled while the msk is still in SYN_SENT, or if it races
with a disconnect() followed by a connect():

mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()  <- ID0 entry added
  __mptcp_subflow_connect()                   <- returns -ENOTCONN
  mptcp_userspace_pm_delete_local_addr()
    if (is_init_id0(entry))
            return 0;                         <- ID0 entry kept

mptcp_pm_new_connection()
  mptcp_pm_userspace_add_id0()
    if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
            goto out;                         <- initial address not added

If the failed request used another address, would ID0 then be linked to this
wrong address, with later valid ID0 requests getting -EINVAL?

Later in the series, "mptcp: pm: userspace: no cmd after a disconnect" checks
the token under the socket lock before modifying the list, and "mptcp: pm:
userspace: keep addr on subflow destroy" checks that the connection is fully
established before the append, and lets the rollback handle ID0 as well.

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
Should mptcp_pm_userspace_add_id0() also check if the initial address is
already in the list with another ID?

In net/mptcp/token.c, mptcp_token_new_connect() makes the msk reachable by
token before the connection is established. If the userspace daemon announces
the initial address without a port and with a non-zero ID in this window:

mptcp_token_new_connect()
mptcp_pm_nl_announce_doit()
  mptcp_userspace_pm_append_new_local_addr()  <- {A, port 0, id 5} added
mptcp_pm_new_connection()
  mptcp_pm_userspace_add_id0()                <- {A, port 0, id 0} added

Does the list then have two entries for the same address and port, with an
ambiguous address to ID mapping for this connection?

Later in the series, "mptcp: pm: userspace: ID0 is not part of
local_addr_used" switches this helper to
mptcp_userspace_pm_append_new_local_addr(), which rejects an address match
with a different ID.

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
Is local_addr_used also left untouched when the ID0 entry is added by the
userspace daemon?

If MPTCP_PM_CMD_SUBFLOW_CREATE is used with ID 0 while there is no ID0 entry,
because it is too early or because the allocation above failed, the entry is
added by mptcp_userspace_pm_append_new_local_addr(), which has no exception
for ID0:

		e->addr.id = id;
		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
		msk->pm.local_addr_used++;

The new early return for is_init_id0() in
mptcp_userspace_pm_delete_local_addr() then skips the matching decrement.

Can mptcpi_local_addr_used, filled by mptcp_diag_fill_info() in
net/mptcp/sockopt.c, stay one too high for this connection?

Later in the series, "mptcp: pm: userspace: ID0 is not part of
local_addr_used" guards the increment with !is_init_id0(e), and the decrements
use the same condition at the end of the series.

> +
> +out:
> +	spin_unlock_bh(&msk->pm.lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
