Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696989;
	b=MLgx2dTfPcfbG73sSIL0ArhwCPQ0DXyKHXXXzdYvW4m1uM7KzqHLjtB/OMPvgaRwZF+i
	 TMNXwsOkWFzVvUrV8/SQRXUOJc7pcP7NrOYl1zhisuoQSQCKBSUgSlI5f+ZRW68WcKdZ5
	 dPWoRcDNVYylLzwsnUSVPQPt3BahkvDCclyANmmdGlkIzisrkGjGKQFwONk9QBOi1D+FW
	 oCSLs4YuPkNBj+Ua/5mlNKDAEgWyMYW9B+y+CIfT1EHA7nOB70bvOov7tqVvmUrizeMAd
	 yaRx1CzKKGpH6ukTptFoVp4o/l4juySt9FMsD9r0s/HxZiBirys6yhqXYZ9GJcvIeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696989;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cugdHjfvejVyq9VeWcleX1DJhfTlF27nazJbWy2iP/4=;
	b=fGJPn+3gBAZJFEzp7yddwTciwnrKCBt4qtWdghcaJ2DdA0/Fygo3fDSvL+A/Ak32h0Yt
	 uGunQPAWFV3mvwSfbD3apPuy4HEmmL8pkkhHXrr54RbgjsTU1XDJAbLC/AjVk5hSrNdCL
	 OFTp8pAS0//2WeAImD6axqYx4sSekjoPr3+4W7AWkPBRyjjzw1pK82WWJ2YIXVueVa+Vv
	 Np5FpHo+ruJnpKY32MBAMoKNxJxJGyWfZPjzk3HQZttwX96JEGIxu4ojVp9hH/RbCbGWa
	 Krkfkbp/2PaGu2Y3GjuRgL/9C+2PNti34VpNwOf9QBIOaW5cI943YftSHIfXRLzQNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFdOtPCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B59E606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFdOtPCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993251F000DA;
	Thu, 31 Dec 2026 06:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696988;
	bh=cugdHjfvejVyq9VeWcleX1DJhfTlF27nazJbWy2iP/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IFdOtPCNwS9pgls7jMwmp45twdKCVzHTXzkOE9WPraSBcVJDqIwK4CAeFXPtBrYoy
	 tgehl2xLAvGyfJPZjsdlTDQ4nuRMP2W8F7N4Ao0UGLYtk8UQy/GHoXdol7l8vEDTOA
	 ZpoYLrLa4HYrv5FMoNPqgl6HEN3MA/ZzcMJoNY/iXQH8Eaj1+0j2FZy+aVuaFW7Bgr
	 gN+0BkEY0Y1RW26IpZMz4FVEIVXHfNw+qQdf+X5uf3Q8HsXO3scyCIgGzX2XMOzvC2
	 w0maDxb7iANejdBAFbHK7Tlh/oi3xSIu6nV3rAc6U2YQoB+WBBz9hIZohouEPcxuox
	 lncUPRxzUWrig==
Subject: Re: [PATCH mptcp-net v10 06/19] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:08 +0000
Message-ID: <179869698822.3131.5913367972678860462@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-6-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-6-446ff86ebfbd@kernel.org>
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

Critical: 0 · High: 0 · Medium: 7 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With this patch, an ordinary Linux server using the userspace
  PM can trigger the WARN_ON_ONCE() in mptcp_pm_nl_rm_addr() on a peer…
- [Medium] If the RM_ADDR for ID 0 is dropped because another RM_ADDR is
  still pending, the daemon can no longer simply retry the removal.
- [Medium] mptcp_pm_userspace_get_local_id() treats every error from
  mptcp_pm_userspace_add_id0() as 'ID 0 is taken'.
- [Medium] Baseline decision: not reported, resolved later in the series.
- [Medium] REMOVE(0) can now queue an RM_ADDR(0) when no live subflow
  uses the initial address, and that stale signal can later close a new…
- [Medium] The patch relies on the ID0 entry being present once the
  connection has been created, but this does not hold when a socket is…
- [Medium] mptcp: lock-drop TOCTOU race in
  mptcp_pm_userspace_get_local_id()
- [Low] If an MP_JOIN is being processed while the application
  disconnects the socket, the initial address of the old connection can…

Pre-existing issues:
- [Medium] Baseline decision: not reported, pre-existing and resolved
  later in the series.

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit drops the special handling of ID 0 in the userspace PM remove
command, and relies on the ID0 entry in the local address list instead. New
subflows using the initial address now take their ID from this list, and the
ID0 entry is added back if it is missing and ID 0 is still free.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 4e9a1a20c4971..d435e5d66ab45 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -546,6 +546,7 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
>  
>  	WRITE_ONCE(pm->server_side, server_side);
>  
> +	/* Errors are fine: already added by the daemon, or no memory */
>  	if (mptcp_pm_is_userspace(msk))
>  		mptcp_pm_userspace_add_id0(msk, ssk);
>  

[Severity: Medium]
Can mptcp_pm_new_connection() in net/mptcp/pm.c also fail to add the ID0
entry when a socket is reused for connect() with a different source address?

After a failed connect() on an unbound socket, or after a disconnect,
mptcp_subflow_ctx_reset() sets the local_id of the first subflow to -1. The
next connect() then looks up an ID before mptcp_copy_inaddrs() has updated
the msk address:

tcp_connect()
  rebuild_header()
    subflow_chk_local_id()
      mptcp_pm_get_local_id()
        mptcp_pm_userspace_get_local_id()
          mptcp_userspace_pm_append_new_local_addr(msk, skc, true)

The msk address is still unspecified, or is the one of the previous
connection, so the new source address B does not match it and is added with
ID 1.

mptcp_pm_userspace_add_id0() then finds B linked to another ID and returns
-EINVAL, which is ignored here.

For this connection, removing ID 0 is always refused, and an RM_ADDR for ID 1
does not match the ID 0 used by the peer for the initial subflow.

The wrong local_id is older than this patch. But before it, a later subflow
created by the peer to B got ID 0 from the comparison with the msk address,
and removing ID 0 then worked.

The commit message only gives these reasons for a missing entry:

    if it could not be allocated, in memory pressure, or if the userspace
    daemon did not wait for the "created" event, and has already linked this
    address to another ID.

Should the reconnect case be handled as well, or at least be described there?

> @@ -1057,11 +1058,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
>  		return -1;
>  
>  	/* The 0 ID mapping is defined by the first subflow, copied into the msk
> -	 * addr
> +	 * addr. With the userspace PM, it is in the list of local addresses.
>  	 */
>  	mptcp_local_address((struct sock_common *)msk, &msk_local);
>  	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
> -	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
> +	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
> +	    !mptcp_pm_is_userspace(msk))
>  		return 0;
>  

[Severity: Medium]
With this change in mptcp_pm_get_local_id() in net/mptcp/pm.c, can a regular
Linux server using the userspace PM now trigger the WARN_ON_ONCE() in
mptcp_pm_nl_rm_addr() on a client using the in-kernel PM?

net/mptcp/pm_kernel.c:mptcp_pm_nl_rm_addr() {
	if (rm_id && !WARN_ON_ONCE(msk->pm.add_addr_accepted == 0)) {
    ...
}

The sequence would be:

- The server daemon announces the initial address and port with ID X. The
  client does not accept it, e.g. because its accept limit is 0.

- The client creates a subflow to the initial address from one of its own
  subflow endpoints.

- The server answers this MP_JOIN with ID X, where it was ID 0 before, and
  the client stores X as remote_id.

- The daemon removes ID X, and an RM_ADDR for X is sent.

- On the client, mptcp_pm_rm_addr_or_subflow() matches the subflow by
  remote_id and calls mptcp_pm_nl_rm_addr() with add_addr_accepted == 0.

Before this patch, remote_id was 0 and nothing matched.

This is mentioned in the notes below the "---" line, which are dropped when
the patch is applied, and the fix named there ("mptcp: pm: kernel: no warn on
unexpected RM_ADDR") is not in this series.

Should that fix come before this patch, or be listed with the other
dependencies in the commit message?

>  	skc_local.addr.id = 0;
> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 35bcbd2deef78..3d3fe88abf146 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -172,6 +173,12 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  	if (id != -1)
>  		return id;
>  
> +	/* Initial address used again after a removal: same ID, if still free */
> +	mptcp_local_address((struct sock_common *)msk, &msk_local);
> +	if (mptcp_addresses_equal(&msk_local, &skc->addr, false) &&
> +	    !mptcp_pm_userspace_add_id0(msk, (struct sock *)msk))
> +		return 0;
> +

[Severity: Medium]
Can mptcp_pm_userspace_get_local_id() in net/mptcp/pm_userspace.c return
the wrong ID if the userspace daemon links the same address and port to
another ID at the same time?

pm.lock is released after mptcp_userspace_pm_lookup_addr(), then taken
again in mptcp_userspace_pm_append_new_local_addr(), called via
mptcp_pm_userspace_add_id0(). subflow_token_join_request() gets here
without holding the msk socket lock, so the lock_sock() taken by the
netlink commands does not help.

Once the ID0 entry has been removed, this seems possible:

CPU0 (MP_JOIN to port P1)             CPU1 (netlink)
mptcp_pm_userspace_get_local_id()
  mptcp_userspace_pm_lookup_addr()
    no entry found
  releases pm.lock
                                      mptcp_pm_nl_announce_doit()
                                        adds {addr, port P1, ID N}
  mptcp_pm_userspace_add_id0()
    adds {addr, port 0, ID 0}
  returns 0 instead of N

The second step does not notice the new entry: the addresses are compared
with use_port set to true, so port 0 does not match P1, and ID 0 does not
match N.

The list then has an unexpected ID0 entry, and the new subflow uses ID 0
instead of N. Removing ID N later on would not match this subflow, while
the commit message says that such subflows can be closed by removing this
ID.

The fallback below has the same gap: skc->addr.port is set to 0 before
the second insertion, so a port-specific entry added in between is missed
as well, and a second ID is allocated for this address. That part is not
new for the other addresses, but the initial one can now reach it too:
before this patch, mptcp_pm_get_local_id() directly returned 0 for it.

The window is narrow, and it only affects the ID mapping of this
connection. But nothing sleeps here, and the allocation is already using
GFP_ATOMIC: could the lookup, the ID0 insertion and the fallback all be
done in the same pm.lock section, e.g. with a variant of
mptcp_userspace_pm_append_new_local_addr() expecting the lock to be held?

[Severity: Medium]
Should mptcp_pm_userspace_get_local_id() in net/mptcp/pm_userspace.c handle
-ENOMEM from mptcp_pm_userspace_add_id0() differently from an ID conflict?

If the ID0 entry is missing and this allocation fails in
mptcp_userspace_pm_append_new_local_addr():

	e = sock_kmemdup(sk, entry, sizeof(*entry), GFP_ATOMIC);
	if (!e) {
		ret = -ENOMEM;
		goto append_err;
	}

then the code falls through to a second insertion with needs_id set to true.

If the second allocation succeeds, the ID search starts at 1, so the initial
address is linked to a non-zero ID although ID 0 is free. That does not match
the "same ID, if still free" comment.

If it fails too, subflow_token_join_request() gets a negative local_id and
rejects an MP_JOIN to the initial address.

Before this patch, resolving the initial address needed no allocation and
always returned 0. The commit message only says that removing ID 0 is refused
under memory pressure.

[Severity: Low]
Can this same call to mptcp_pm_userspace_add_id0() in
mptcp_pm_userspace_get_local_id() link the initial address of an old
connection to ID 0 for the next one, if an MP_JOIN is being processed while
the application disconnects the socket?

subflow_token_join_request() only holds a reference on the msk, and
mptcp_pm_userspace_add_id0() copies the msk address before pm.lock is taken:

CPU1 (MP_JOIN)                        CPU2 (disconnect)
mptcp_pm_userspace_get_local_id()
  no entry found
  mptcp_pm_userspace_add_id0()
    copies the old msk address
                                      mptcp_disconnect()
                                        mptcp_pm_destroy()
                                        mptcp_pm_data_reset()
                                          clears pm.status
    mptcp_userspace_pm_append_new_local_addr()
      MPTCP_PM_DESTROYING is not set
      adds the old address with ID 0

mptcp_pm_new_connection() could then not add the right ID0 entry for the next
connection, and removing ID 0 could report success without sending an
RM_ADDR.

The window is very narrow, and this comes from reading the code only. The
later patch "mptcp: pm: userspace: no cmd after a disconnect" handles this
kind of race for the netlink commands, but not for this path.

>  	/* Same ID for all the subflows using this address */
>  	skc->addr.port = 0;
>  
> @@ -276,37 +283,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	return err;
>  }
>  
> -static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
> -{

[ ... ]

> -	lock_sock(sk);
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->local_id) == 0) {
> -			has_id_0 = true;
> -			break;
> -		}
> -	}
> -	if (!has_id_0)
> -		goto remove_err;

[Severity: Medium]
Without this local_id check from mptcp_userspace_pm_remove_id_zero_address()
in net/mptcp/pm_userspace.c, can an RM_ADDR for ID 0 be queued when no live
subflow uses the initial address, and later close a new subflow?

The removal now relies on this check in
mptcp_userspace_pm_remove_addr_entry():

	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

mptcp_pm_has_subflow_saddr() in net/mptcp/pm.c compares the source address of
each entry in conn_list, without looking at the TCP state or local_id.

The initial subflow stays in conn_list after having been closed. It also
keeps its source address if the socket, or the listener it was accepted from,
was bound to a specific address. __mptcp_subflow_disconnect() only resets its
local_id to -1, which was enough for the removed helper to refuse the
command.

If ID 0 is removed once all the subflows are gone, would this happen?

- The closed initial subflow matches, and the RM_ADDR for ID 0 is queued.

- It stays pending, because there is no active subflow to send it on.

- A new MP_JOIN to the initial address is accepted before the close timeout,
  and mptcp_pm_userspace_get_local_id() gives it ID 0 again.

- The pending RM_ADDR for ID 0 is sent on this new subflow, and the peer
  closes it.

The commit message says:

    Like with other IDs, a RM_ADDR is only sent if the address has been
    announced, or is still used by a subflow.

Should closed subflows be skipped when checking if the address is still used?

> -
> -	list.ids[list.nr++] = 0;

[ ... ]

> @@ -349,11 +325,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	if (id_val == 0) {
> -		err = mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
>  
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
Now that ID 0 goes through the common path of mptcp_pm_nl_remove_doit() in
net/mptcp/pm_userspace.c, is it still possible to retry its removal when the
RM_ADDR has been dropped?

The entry is unlinked before trying to send the signal:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

	mptcp_userspace_pm_remove_addr_entry(msk, match);

If another RM_ADDR is still pending, mptcp_pm_remove_addr() only increments
the RMADDRTXDROP counter and returns -EINVAL. This error is ignored by
mptcp_userspace_pm_remove_addr_entry(), and the command reports success.

A second MPTCP_PM_CMD_REMOVE for ID 0 then fails with "address with id 0 not
found", while the peer still has the initial subflow open.

The removed helper ignored the send error as well, but the command could be
repeated as long as a subflow had local_id 0.

The notes below the "---" line mention the dropped signal, but not that a
retry used to work for ID 0. Could the error be reported, or the entry be
kept, when the RM_ADDR could not be queued?

[Severity: Medium]
Now that mptcp_pm_nl_remove_doit() can remove the ID0 entry, can a failed
MPTCP_PM_CMD_SUBFLOW_CREATE leave ID 0 linked to an address without any
subflow?

Once the entry has been removed, mptcp_pm_nl_subflow_create_doit() in
net/mptcp/pm_userspace.c can add a new ID0 entry for any address. If
__mptcp_subflow_connect() then fails, the error path calls
mptcp_userspace_pm_delete_local_addr(), which returns early:

	/* Linked to the initial subflow: only removed with RM_ADDR */
	if (is_init_id0(entry))
		return 0;

is_init_id0() only looks at the ID and the port, so the new entry is not
rolled back. ID 0 is then not available for the initial address until it is
removed again.

This looks resolved later in the series by "mptcp: pm: userspace: keep known
addr on connect error" and "mptcp: pm: userspace: keep addr on subflow
destroy", so it would only be visible at this commit, e.g. during a
bisection.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but is
msk->pm.local_addr_used missing a decrement in mptcp_pm_nl_remove_doit() in
net/mptcp/pm_userspace.c?

mptcp_userspace_pm_append_new_local_addr() increments it for each entry other
than the initial ID0:

	if (!is_init_id0(e))
		msk->pm.local_addr_used++;

But when such an entry is removed here, it is unlinked and freed without the
matching decrement, so mptcpi_local_addr_used is wrong after each add and
remove cycle.

This is fixed later in the series by "mptcp: pm: userspace: decrement
local_addr_used when remove". The ID0 entry, which now takes this path, is
not counted and is not affected.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
