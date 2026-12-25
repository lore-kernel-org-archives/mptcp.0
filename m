Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198697;
	b=OMSaQGaTzPgfWtufypCbXRYOGKzwzmEZIUeojZOXua4yMOnWznewISEwRTqu/o1kV708
	 i6IMncjncat0FweOae989PU4K2lioPXUWyzB4svZBwKILUX87opts52ooJzhOPiCm8yzU
	 n54PFnAedztAqj0KaXwdH31KyhvKSHhufwbl3vDz+wzkWbLngrbHKdiKH+lOHzzYOiLy2
	 dAkZ1biZWhkn8pWVoHo5J0H5w81W7z22I+OVUK911V6Gc6a7HimiLdh6n/rZOeeQ5kFFI
	 R4wi8nVQVtYpjyubhq4ClF8cbxmxUFAduW3diITrF97JEAJq6wkAK1KzyX83FMs2ErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198697;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TviKrMhkEhTjLoZhkSc8/CRaXhs1+ubPGHALAt/xbgE=;
	b=Z0V2khnj0kPXXpfXBCFRElCIbQE8x8n5raAYPqN8/S4WKDDkbDTZ8E8X5cwfaUHi79zz
	 KbbJGJBwzUaITCshOZeb7/cA5lmhgtamxwFGj7W+d97FyvfC+gLDwbtDdvXCNRYm7UDs+
	 HfKeQIoy93gd3v+u3tMi794DbmeLeKIKmKob+dyCjBXc9fcmwmosIsbSj4BhCXUUqmbXt
	 6IXfwvEUx03hoFhEHrWdoM8cixOb+mhcGFWU7lw4eUX9ObfB3XgV5CwXjtyonjwJyxHMv
	 9l3cWgHjHG0kQOKpN82NsFfXXccZnohWRwAGV/MOCWgo+05A6i055e+7+RguF9xwaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cu5jER/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B24606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cu5jER/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8B01F000DA;
	Fri, 25 Dec 2026 11:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198696;
	bh=TviKrMhkEhTjLoZhkSc8/CRaXhs1+ubPGHALAt/xbgE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cu5jER/S9Fzx1/tlFlnGR1DccFiMPpXnxsBB1rx2fsyd5HXz5F3TznE4SQbo2JFK+
	 LhOLbafNrkGfETfXSxXL49tZPOx7WIdHDJOUkjiFJWn61j3c0bm9ZWse8LtswkYUXD
	 MTAwKGEMV3k5s3RVOoOzyE+hFy27eZWVnf6Moq5/UbNO5jILpsWWUCmUUo+HsKEIar
	 mRTPki/NJL6UqIoD5ocKY42aMAKSc9Y3srZFQWLAAmwwpRxSAjlli60Sjxx8FD/PFY
	 QUotlJYXKyT6ypvRKtDGIgfzCpkB+SJ0cJYTLu6bIrlJg7tOvCI86YDtsx85U1PoXu
	 AUoZ3nSrKmM3Q==
Subject: Re: [PATCH mptcp-net v2 14/16] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:16 +0000
Message-ID: <179819869633.3131.2923300078634505936@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-14-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-14-92406df01764@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: mptcp_pm_close_subflow() sets accept_subflow on
  userspace PM

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()…
- [Medium] This problem wasn't introduced by this patch, but the u8
  pm.local_addr_used counter is incremented without a bound in…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() looks up the msk by token and checks…

--

mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

This commit makes mptcp_pm_nl_subflow_create_doit() return -ENOSPC once the
u8 extra_subflows counter has reached MPTCP_PM_MAX_EXTRA_SUBFLOWS, so that it
can no longer wrap back to 0. The check and the increment are now done under
the socket lock, before the local address is added.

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

[Severity: Medium]
This is a pre-existing issue, but can the request end up being applied to a
different connection from the one its token named?

mptcp_pm_nl_subflow_create_doit() in net/mptcp/pm_userspace.c finds the msk
through mptcp_userspace_pm_get_sock(), which does the token lookup and the
mptcp_pm_is_userspace() check without the socket lock. Only a reference is
held until lock_sock(sk), and neither condition is checked again after it.

If the application disconnects and reconnects the socket in that window:

Netlink thread
mptcp_userspace_pm_get_sock()
   mptcp_token_get_sock()
   mptcp_pm_is_userspace()

Application
mptcp_disconnect()
   mptcp_destroy_common()
   mptcp_pm_data_reset()
      WRITE_ONCE(pm->pm_type, pm_type);
connect()
   mptcp_token_new_connect()
   [ new connection becomes fully established ]

Netlink thread
lock_sock(sk)
   msk->pm.extra_subflows++
   mptcp_userspace_pm_append_new_local_addr()
   __mptcp_subflow_connect()

then the mptcp_is_fully_established() check in __mptcp_subflow_connect()
passes, and the subflow is created on the new connection.

mptcp_pm_data_reset() also reads the PM type from the netns again, so the new
connection could be managed by the in-kernel PM if that setting has changed.

The window is narrow, as it needs both a disconnect and a completed
reconnect. Would it make sense to check the token and
mptcp_pm_is_userspace(msk) again once the socket lock is held?

> +	spin_lock_bh(&msk->pm.lock);
> +	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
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
This isn't a bug introduced by this patch, but can pm.local_addr_used wrap in
the same way as extra_subflows did?

It is also a u8, and mptcp_userspace_pm_append_new_local_addr() in
net/mptcp/pm_userspace.c increments it without a bound for each new entry:

	list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
	msk->pm.local_addr_used++;

The remove command does not decrement it. mptcp_pm_nl_remove_doit() unlinks
the entry directly:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

so announcing and removing a single address 256 times on one connection would
bring the counter back to 0.

Linking 256 entries would do the same: an ID 0 entry through
mptcp_pm_nl_subflow_create_doit(), which does not reject ID 0, plus announced
addresses with IDs 1 to 255.

After a wrap, the next mptcp_userspace_pm_delete_local_addr() call moves the
counter from 0 to 255. mptcp_diag_fill_info() in net/mptcp/sockopt.c then
reports the wrong value to userspace in mptcpi_local_addr_used.

Should mptcp_pm_nl_remove_doit() decrement local_addr_used, and should the
increment be bounded as well?

>  	if (err < 0) {
> +		mptcp_pm_close_subflow(msk);
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> -		goto create_err;
> +		goto release_sock;
>  	}

[Severity: Medium]
Can this new call leave pm.accept_subflow set on a socket managed by the
userspace PM?

mptcp_pm_close_subflow() does more than undo the increment. Its helper,
__mptcp_pm_close_subflow() in net/mptcp/protocol.h, also does:

	if (--msk->pm.extra_subflows <
	    mptcp_pm_get_limit_extra_subflows(msk))
		WRITE_ONCE(msk->pm.accept_subflow, true);

The limit used here is the in-kernel PM one, which is 2 by default. If
mptcp_userspace_pm_append_new_local_addr() fails, e.g. because of an
address and ID mismatch, while the connection has fewer than two other
extra subflows, accept_subflow is then set to true.

Nothing clears it afterwards with the userspace PM:
mptcp_pm_allow_new_subflow() returns early in that case, without
touching accept_subflow. It then stays set until the PM data is reset.

mptcp_can_accept_new_subflow() in net/mptcp/subflow.c only needs one of
these conditions once the connection is fully established:

	((mptcp_pm_is_userspace(msk) &&
	  mptcp_userspace_pm_active(msk)) ||
	 READ_ONCE(msk->pm.accept_subflow))

so it would return true even when no userspace PM daemon is listening:

- With syncookies, subflow_check_req() would no longer reject the
  MP_JOIN SYN. It would use a slot in the global join_entries[] table,
  and a SYN+ACK would be sent instead of a reset.

- subflow_syn_recv_sock() would no longer reject the MP_JOIN 3rd ACK
  early.

The join is still refused later on by mptcp_pm_allow_new_subflow(), so
no unexpected subflow is added, but the early rejection is lost for the
rest of the connection.

Before this patch, this error path did not modify the PM counters or
accept_subflow. The same helper is already used with the userspace PM in
the error paths of __mptcp_subflow_connect() and mptcp_finish_join(), so
the underlying issue is not entirely new.

Should this path only decrement extra_subflows under pm.lock, as
mptcp_pm_subflow_check_next() does for the userspace PM? Or would it be
better for __mptcp_pm_close_subflow() to leave accept_subflow alone when
mptcp_pm_is_userspace(msk) is true, which would cover the existing
callers as well?

[ ... ]

>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
> -	release_sock(sk);
> -
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> @@ -443,6 +448,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		spin_unlock_bh(&msk->pm.lock);
>  	}

[Severity: Medium]
This is a pre-existing issue, and the commit message already says the
unconditional removal will be addressed separately, but can this error path
free a local address entry that this request did not add?

When __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit() in
net/mptcp/pm_userspace.c always calls:

	mptcp_userspace_pm_delete_local_addr(msk, &entry);

mptcp_userspace_pm_append_new_local_addr() returns the ID both for a newly
linked entry and for an already known one:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

so the caller cannot tell the two cases apart. If the address was already
announced, or is used by another subflow, a bind error or an -ENETUNREACH to
a second remote would unlink and free that shared entry.

A later MPTCP_PM_CMD_REMOVE for this ID would then fail with "address with id
%u not found" and no RM_ADDR would be sent. The ID could also be given to
another address while it is still in use.

Can a different entry be deleted as well? The append path compares addresses
with the port, but mptcp_userspace_pm_lookup_addr(), used for the deletion,
ignores both the port and the ID:

	if (mptcp_addresses_equal(&entry->addr, addr, false))
		return entry;

If address A with port 0 and ID 1 is known, and the request adds A with a
port and ID 2, a failed connect would free the ID 1 entry and leave the ID 2
entry linked.

Could the follow-up track whether the entry was added by this request, and
delete that exact entry only?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
