Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355467;
	b=LmCKJbQbCvNZGErw2aXNojy4RZRRMNF8MOFuXpOBiSNbW9W0X9iBmEIT6aZJQ2oP7DHE
	 hjgGL+R/OBZR0NFAeNZkRwq5748KVEG717YXwfZ3iWCC+eS2x+2PgCoiSl82sU416uCXS
	 W+38A8Nyi6JX8penzfZ3I8+JCjftFRLUFGvIbyd88MSw1cFBbnTDBz5WZ+CEMY3YU1p8d
	 7wU32CL7HF6Qty6avE+QjgJrjc48M8qupWVOJ7h1ytCkb5JQwErsqUxZNPHRj+7jS//5d
	 cI2Uj4Bmn8NOmKFcF6rVNs4xN3YwveYYQ1dzkOPq+edHnhQ1U8cSZHB930n1zc/hEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355467;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e4uyzaYQORMiCIZn4k/JvJbR0ey3eX1D3lEXJwOlwsY=;
	b=bukpDOXSKK5iq+EYr5tjNKVhh4j6fYVMnox75T0FcTmCO0LhLdoARorSdT9LfIKxgMyS
	 FrOhlvbjyV90/LIzgrFjCNGF+NETSi9omckryfoLbBIRR8JHFPSiLC7NujNzwvF5BPQ3Z
	 91L9CXh6XIwqYp5KqnoJ+POZs1TDHgmmHWgv+nfWL+HRzYaYAn8n2L0tobt3rWN8Rlqxp
	 swh87TuYLQx5jFjdhj/gGm/vO9NBhfEaZ7qS7DF4sxtpNUdQa1AEerpSCm0cwDS48ySq0
	 2ZQrn9pylEr2rZq1jqcnqizgV/1b1CJ+E5HZEjLEhUa2DCd1PDXA5ZVwX/Bui/2N6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bris8BDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3613606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bris8BDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B741F000E8;
	Sun, 27 Dec 2026 07:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355467;
	bh=e4uyzaYQORMiCIZn4k/JvJbR0ey3eX1D3lEXJwOlwsY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bris8BDPjTHvW8TlK7rJp0Z16mnWwnUU5bMaAoAJbPdDOWE5R7eAfJ57ulO5vS4jc
	 kpkIcYzJ/6UyD2dkK0RWhuh0r7JSo//iJAH8EmVr0hC77cUe078lw3RZ0jZ6DEC3hH
	 xr12k6hqgN8uL4Z+NcQ8L4ULGUAukFTPbT3R0Pf4CPZRkToUl4HNfflL+slmOEvh5q
	 GvCg0UzoX7XZGlXoQ7I4AEBpA4gXVOTDLoBf3MwhbrGFIlEhRNYRooainXM9Ahen8a
	 yYkYTek6Nc4AB0qMhz13h80UQn89JTNQIiLvt8Xv/5yF9gMa7W9cBIbS5XkJH4B+Dh
	 YQ2c4l6ITQ3Ow==
Subject: Re: [PATCH mptcp-net v3 16/19] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:06 +0000
Message-ID: <179835546666.3131.8925592613065593837@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-16-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-16-1a7bf2a84b41@kernel.org>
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

- [Low] The new append-failure rollback in
  mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c:430-432)…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()…
- [Medium] This problem wasn't introduced by this patch, but the u8
  local_addr_used counter can still wrap with the userspace PM.
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() acts on an msk whose token and PM…
- [Low] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c:430-435)…

--

mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

This commit makes mptcp_pm_nl_subflow_create_doit() refuse a subflow creation
with -ENOSPC once the u8 extra_subflows counter has reached
MPTCP_PM_MAX_EXTRA_SUBFLOWS, so that it can no longer wrap to 0. The limit
check and the increment are now done under the socket lock, before the local
address is added to the userspace PM list.

Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-68540a866e5a@proton.me/

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 597261238d673..ca501078ace7d 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -415,26 +415,31 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto create_err;
>  	}
>  
> +	lock_sock(sk);
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {

[Severity: Medium]
This isn't a bug introduced by this patch, but should the token and the PM
type be checked again here, once the socket lock is held?

In net/mptcp/pm_userspace.c, mptcp_pm_nl_subflow_create_doit() only validates
them in mptcp_userspace_pm_get_sock(), before lock_sock(). Can the application
disconnect and reconnect the same msk in this window?

CPU0 (Netlink)                       CPU1 (application)
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_get_sock()
    mptcp_token_get_sock()
    mptcp_pm_is_userspace()
                                     connect(AF_UNSPEC)
                                       mptcp_disconnect()
                                         mptcp_destroy_common()
                                           mptcp_token_destroy()
                                         mptcp_pm_data_reset()
                                     connect(), then fully established
  lock_sock()
  msk->pm.extra_subflows++
  __mptcp_subflow_connect()

In that case, the subflow would be created on a connection that the request
did not target.

mptcp_pm_data_reset() also reads pm_type again from the netns setting. If that
setting was switched in the meantime, would the userspace limit of 254 be
applied to an in-kernel PM connection, bypassing its configured
limit_extra_subflows?

If the msk is not fully established when the handler gets the lock, the
connect fails with -ENOTCONN and the counter is rolled back. The window is
also narrower with this patch, as the append is now done under lock_sock().

> +		spin_unlock_bh(&msk->pm.lock);
> +		GENL_SET_ERR_MSG(info, "too many extra subflows");
> +		err = -ENOSPC;
> +		goto release_sock;
> +	}
> +	msk->pm.extra_subflows++;
> +	spin_unlock_bh(&msk->pm.lock);
> +
>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

[Severity: Medium]
This is a pre-existing issue, but can the u8 local_addr_used counter still
wrap with the userspace PM?

In net/mptcp/pm_userspace.c, mptcp_userspace_pm_append_new_local_addr()
increments it for each new entry, without any bound:

	list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
	msk->pm.local_addr_used++;

mptcp_pm_nl_remove_doit() then unlinks the entry without a matching decrement:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

Each announce or create followed by a remove of the same ID would then leave
the counter one too high, and 256 such cycles would wrap it to 0.

It also looks possible without any removal: subflow creation accepts ID 0
here, so 256 distinct IDs (0 to 255) can be listed.

After a wrap to 0, would the unguarded local_addr_used-- in
mptcp_userspace_pm_delete_local_addr() bring it to 255? The value is reported
to userspace as mptcpi_local_addr_used by mptcp_diag_fill_info().

The notes of this patch mention that a similar wrap of local_addr_used is
handled in this other series:
https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org

>  	if (err < 0) {
> +		mptcp_pm_close_subflow(msk);

[Severity: Low]
This isn't a bug, but could the selftests cover this new rollback in
mptcp_pm_nl_subflow_create_doit()?

The rollback looks correct, but the existing check in
tools/testing/selftests/net/mptcp/mptcp_join.sh doesn't seem to reach it:

	# check counters are not affected by errors at creation time
	userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null

10.0.12.2 is not configured in ns2, and the userspace PM list is empty at this
point. The append then succeeds, and the failure comes from
__mptcp_subflow_connect(), which does its own rollback.

Would it make sense to add a creation reusing a known ID with a different
address, to exercise this branch? The new -ENOSPC limit doesn't seem to be
covered by a selftest either.

>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");

[Severity: Low]
This isn't a bug introduced by this patch, but is this message accurate for
all the errors returned by mptcp_userspace_pm_append_new_local_addr()?

In net/mptcp/pm_userspace.c, this helper also fails when the PM is being
destroyed:

	if (msk->pm.status & BIT(MPTCP_PM_DESTROYING)) {
		ret = -EINVAL;
		goto append_err;
	}

and when sock_kmemdup() fails, e.g. when the socket option memory limit is
reached:

	if (!e) {
		ret = -ENOMEM;
		goto append_err;
	}

In both cases, mptcp_pm_nl_subflow_create_doit() reports that the address and
ID did not match, while the errno is still propagated correctly.

mptcp_pm_nl_announce_doit() uses the same message for the same helper. Could
it be restricted to the mismatch case in both places?

> -		goto create_err;
> +		goto release_sock;
>  	}
>  
>  	local.addr = entry.addr;
>  	local.flags = entry.flags;
>  	local.ifindex = entry.ifindex;
>  
> -	lock_sock(sk);
> -
> -	spin_lock_bh(&msk->pm.lock);
> -	msk->pm.extra_subflows++;
> -	spin_unlock_bh(&msk->pm.lock);
> -
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
> -	release_sock(sk);
> -
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  

[Severity: Medium]
This is a pre-existing issue, and the commit message already mentions it, but
can this error path in mptcp_pm_nl_subflow_create_doit() remove an address
that this request did not add?

When __mptcp_subflow_connect() fails, net/mptcp/pm_userspace.c always does:

	spin_lock_bh(&msk->pm.lock);
	mptcp_userspace_pm_delete_local_addr(msk, &entry);
	spin_unlock_bh(&msk->pm.lock);

mptcp_userspace_pm_append_new_local_addr() returns the ID both for a new entry
and for one that was already listed with the same address, port and ID:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

A failed creation reusing a known address and ID would then free the entry
still used by other subflows or by an earlier announce, and decrement
local_addr_used. After that, a remove command for this ID would fail with
"address with id %u not found", and no RM_ADDR would be sent.

Can the wrong entry be removed as well when the ports differ? The append
compares the ports:

	addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);

but mptcp_userspace_pm_lookup_addr(), used for the deletion, ignores them:

	if (mptcp_addresses_equal(&entry->addr, addr, false))
		return entry;

With the same IP listed with port A and ID 1, a failed request for port B and
ID 2 would remove the ID 1 entry, and leave the stale ID 2 one.

The notes of this patch mention that the removal of the address on connect
failure is addressed in this other series:
https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
