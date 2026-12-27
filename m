Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355469;
	b=O6totKJVPpS7E10BfBhULToe+szlemcV01/rtaUaI/eUOiRRUxngCxp94Sneys8rjf6k
	 xN87zswJwQQxf/OE1bQYGGny0gj7xovoSr0B6gB0NM/4BE4zD0dZRT1l/FNEjJ4zeAx4x
	 neZBSjqK3ad7S9OdAdEIJayjB/mL5uBIXBY8wfqLVRcxIzWwSDxhQ8eoHIZYcegIAoceI
	 2taT1DSPruassUHA1o/6ykCMCy8KsLay5hZYKWMQbPiMPmRKSdS+nYyUmWj56oH0gWFdi
	 9KvMWhzRiTo6pzXUn3Uqag28O3X5cVdKPIPwtwTdtW3Vy9DfXIYq/D9BIG+ifgCm5AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355469;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zUZpj4O4HuMZwrEfu5vc+qZTBSbTeiMy/LhpT32fjt8=;
	b=cN0V7oubuT34hB/kwIhSyKzbv39z1HLx89wb7Gl1Dynp6eh3NISOYNETmLUBFC/OVsf8
	 eaXi1vGzfiKMkShlachYbe/8igXfxJu7a0Uzm8LjeMLwFoZSuaKIhu3xbi83bNUrxHwRB
	 aD/Ke8eSV9SbndpN4ktOJlK5vah3v1mcAxemMbIJMvA6pXCdeEq5iC0sSqeJbsXVeSS37
	 w6O7D1Txq0o7GSh8OwwMoW47P/abmhBRP1IumVdEJxKCSPHwRzIms0KWL4Ki8hfjJuFY8
	 pbqduZSUfc5EGCJHuhsCQYZIn14QHPFpVPKCv671Ia5SbWS4aTc6hhagoI+k5IF3OoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le4qBLxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7E6606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le4qBLxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88451F008B0;
	Sun, 27 Dec 2026 07:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355468;
	bh=zUZpj4O4HuMZwrEfu5vc+qZTBSbTeiMy/LhpT32fjt8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=le4qBLxerngYELzwGS5sU8Ew1CzigM784kcBPcl1lAWmOpbZ0n06sT0DpKf9mhqbo
	 Tq7fhVCWXJB+Xiopy0JsIa2B6+VM6Kk+JiztjDvK1BL1XLDo5wRht5syU5LkPSwi8e
	 v8A4/8gVFsMSsy3NIPDAI0ry5D6dX6HOOPhzr5RB5u+BER+Tt8/nNeyOl0rPVSaRV/
	 wwr+l6UJS8CTEaWMzTQrC8ZvjtBj/KqIc4ymc5ioLvKWlDZbvR19g0Ja+fQvffXsZ/
	 m3vHupRNEu2J8bAimadAtkz+Xhn372fowGf17QztGrWUngNu9ztG46je1tpfRB4mLG
	 2TwjiY1RVTSYQ==
Subject:
 Re: [PATCH mptcp-net v3 19/19] mptcp: pm: kernel: laminar: set ID 0 if needed
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:08 +0000
Message-ID: <179835546823.3131.7326756128151703541@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-19-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-19-1a7bf2a84b41@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 (5) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch only partly closes the window between adding an
  endpoint to pernet->endp_list and setting msk->mpc_endpoint_id.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  fill_local_addresses_vec_fullmesh() in net/mptcp/pm_kernel.c has the…
- [Medium] This problem wasn't introduced by this patch, but with only
  'laminar' endpoints, mpc_endpoint_id is still unset when the endpoint…
- [Medium] This problem wasn't introduced by this patch, but
  fill_local_laminar_endp() in net/mptcp/pm_kernel.c does not skip…
- [Medium] This problem wasn't introduced by this patch, but
  fill_local_laminar_endp() in net/mptcp/pm_kernel.c does not check the…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_nl_add_subflow_or_signal_addr() in net/mptcp/pm_kernel.c checks…

--

mptcp: pm: kernel: laminar: set ID 0 if needed

When the initial subflow is closed and its address is linked to a 'laminar'
endpoint, this endpoint can be reused to create a subflow to an announced
address, but this was done with the endpoint's own ID. This patch uses the
ID 0 in this case, and sets mpc_endpoint_id in fill_local_laminar_endp() if
it was not set yet and the endpoint has not been used with its own ID.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 4b450f543bde8..13fff8672670c 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -552,6 +553,9 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
>  		__set_bit(subflow_get_local_id(subflow), unavail_id);
>  	}
>  
> +	mptcp_local_address((struct sock_common *)msk, &mpc_addr);
> +	mpc_addr.port = 0; /* entries for ID0 don't have a specific port */
> +

[Severity: Medium]
This is a pre-existing issue, but can mpc_endpoint_id be set from a stale
address in mptcp_nl_add_subflow_or_signal_addr()?

The new code here reads the address with the msk socket lock held, so it is
not affected. The other function takes its copy before lock_sock():

net/mptcp/pm_kernel.c:mptcp_nl_add_subflow_or_signal_addr() {
    ...
	mptcp_local_address((struct sock_common *)msk, &mpc_addr);
	mpc_addr.port = 0; /* entries for ID0 don't have a port */

	lock_sock(sk);
	spin_lock_bh(&msk->pm.lock);
	if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
		msk->mpc_endpoint_id = addr->id;
    ...
}

fully_established is also checked before taking the lock, and only checked
again after this assignment, in mptcp_pm_create_subflow_or_signal_addr().

If the application disconnects the socket, and possibly reconnects it from
another address, while the netlink thread waits for the lock:

CPU0 (add endpoint: address A, ID X)    CPU1 (owns the socket lock)
mpc_addr = A
lock_sock() waits                       mptcp_disconnect()
                                          mpc_endpoint_id = 0
                                        reconnect from address B
mpc_endpoint_id = X

If B is not linked to an endpoint, mptcp_mpc_endpoint_setup() finds no entry
and does not correct the value.

Would the endpoint X then be handled as the one of the initial subflow, and
would removing it close the subflows with ID 0?

>  	rcu_read_lock();
>  	list_for_each_entry_rcu(entry, &pernet->endp_list, list) {
>  		if (!(entry->flags & MPTCP_PM_ADDR_FLAG_LAMINAR))
> @@ -560,6 +564,13 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
>  		if (!mptcp_pm_addr_families_match(sk, &entry->addr, remote))
>  			continue;
>  

[Severity: Medium]
This isn't a bug introduced by this patch, but should this loop in
fill_local_laminar_endp() skip the 'laminar' endpoints with a port?

mptcp_pm_nl_add_addr_doit() accepts a port with signal|laminar, and creates a
listening socket for it. mptcp_pm_nl_append_new_local_addr() then puts this
entry at the head of the list:

	if (!entry->addr.port)
		list_add_tail_rcu(&entry->list, &pernet->endp_list);
	else
		list_add_rcu(&entry->list, &pernet->endp_list);

On ADD_ADDR, this entry is selected first and the loop stops there. The
kernel_bind() in __mptcp_subflow_connect() uses the same address and port as
the listener, so it is expected to fail.

Are the next usable 'laminar' endpoints then never tried?

The notes of this patch already mention this as not new, and refer to a
separate patch for mptcp-next: "mptcp: pm: kernel: laminar: skip endp with a
port".

> +		/* might not be set yet: new endp, or initial subflow closed */
> +		if (test_bit(entry->addr.id, msk->pm.id_avail_bitmap) &&
> +		    !test_bit(entry->addr.id, unavail_id) &&
> +		    mptcp_addresses_equal(&entry->addr, &mpc_addr,
> +					  entry->addr.port))
> +			msk->mpc_endpoint_id = entry->addr.id;
> +

[Severity: High]
Does this fully close the window between adding an endpoint to the list and
setting mpc_endpoint_id, when the 'laminar' endpoint also has the 'subflow'
or 'fullmesh' flag?

The commit message says that mpc_endpoint_id should not be set "if this
endpoint has already been used with its own ID: this ID has to be kept, to
close all its subflows when this endpoint is removed".

This rule is enforced here, but mptcp_nl_add_subflow_or_signal_addr() only
looks at the address:

	if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
		msk->mpc_endpoint_id = addr->id;

For example, with a fully established msk using address A, no endpoint linked
to A so far, and MPTCP_PM_MPC_ENDPOINT_ACCOUNTED already set:

CPU0 (add endpoint: address A, ID X, laminar|subflow)
mptcp_pm_nl_append_new_local_addr()
  the endpoint is now in endp_list

CPU1 (another MP_JOIN subflow is closed)
mptcp_pm_subflow_check_next()
  schedules MPTCP_PM_SUBFLOW_ESTABLISHED
mptcp_pm_create_subflow_or_signal_addr()
  select_local_address() picks ID X
  mpc_endpoint_id is still 0: ID X is kept
  local_addr_used++
  subflow created with ID X

CPU0
mptcp_nl_add_subflow_or_signal_addr()
  mpc_endpoint_id = X

When this endpoint is removed, mptcp_endp_get_local_id() returns 0.

Does the subflow with ID X then stay established, with local_addr_used one
too high because __mark_subflow_endp_available() doesn't decrement it for
ID 0?

With laminar|fullmesh, an ADD_ADDR handled in the same window goes to
fill_local_addresses_vec_fullmesh(), and doesn't reach this new code.

There is also a variant going through this new check. If the peer denies
joins to ID 0, mptcp_pm_create_subflow_or_signal_addr() clears the bit X in
id_avail_bitmap, but fill_remote_addr() returns 0 and no subflow is created.
An ADD_ADDR handled next, still in the window, fails the id_avail_bitmap
check above, and ID X is used here as well.

The netlink thread takes the lock of each MPTCP socket in turn, and calls
cond_resched(), so the window grows with the number of connections.

Could the same "not already used with its own ID" check be done before the
assignment in mptcp_nl_add_subflow_or_signal_addr()? A helper resolving the
MPC endpoint by address, shared by all the selection paths and called before
clearing the availability bit, would also cover the variant.

[Severity: Medium]
This is a pre-existing issue, but does fill_local_addresses_vec_fullmesh()
in net/mptcp/pm_kernel.c need the same fallback?

It only relies on mpc_endpoint_id to select the ID 0:

	is_id0 = local->addr.id == msk->mpc_endpoint_id;

If an ADD_ADDR is handled while mpc_endpoint_id is still 0, a 'fullmesh'
endpoint using the address of the initial subflow would create a subflow with
its own ID. The two cases from the commit message seem to apply there too:

- New endpoint: the entry is in the list before mpc_endpoint_id is set.

- Initial subflow closed: endpoints with only the 'fullmesh' flag don't set
  work_pending in mptcp_pm_kernel_init(), so mptcp_mpc_endpoint_setup() may
  first run on the first ADD_ADDR. If the address of msk->first has been
  cleared by then, no endpoint is found, but MPTCP_PM_MPC_ENDPOINT_ACCOUNTED
  is still set, so the lookup is not retried.

fill_local_addresses_vec() also checks fullmesh before laminar:

	if (mptcp_pm_get_endp_fullmesh_max(msk))
		return fill_local_addresses_vec_fullmesh(msk, remote, locals,
							 locals_size,
							 c_flag_case);

Is the new code then skipped for an endpoint with both flags?

[Severity: Medium]
This problem wasn't introduced by this patch, but what happens if the
'laminar' endpoint linked to the initial subflow is removed before any
ADD_ADDR has been received?

With only 'laminar' endpoints, mptcp_pm_kernel_init() sets work_pending to
false:

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

mptcp_mpc_endpoint_setup() is then not called when the connection is
established, nor on the removal path, so mpc_endpoint_id is still 0 in
mptcp_nl_remove_subflow_and_signal_addr():

	list.ids[0] = mptcp_endp_get_local_id(msk, addr);

This gives the endpoint's own ID instead of 0. mptcp_pm_rm_subflow() finds no
subflow with this ID, and mptcp_pm_remove_announced() computes the ID in the
same way for the RM_ADDR.

Does the initial subflow stay established here, with an RM_ADDR sent for an
ID that the peer never saw for this address?

>  		if (test_bit(mptcp_endp_get_local_id(msk, &entry->addr),
>  			     unavail_id))
>  			continue;
> @@ -575,6 +586,10 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
>  		    local->addr.id != msk->mpc_endpoint_id)
>  			msk->pm.local_addr_used++;
>  
> +		/* Special case for ID0: set the correct ID */
> +		if (local->addr.id == msk->mpc_endpoint_id)
> +			local->addr.id = 0;
> +
>  		msk->pm.extra_subflows++;

[Severity: Medium]
This is a pre-existing issue, but can extra_subflows go above the configured
limit here in fill_local_laminar_endp()?

For example, with limit_extra_subflows set to 1, limit_add_addr_accepted
above 0, one 'subflow' endpoint and one unused 'laminar' endpoint:

- mptcp_pm_create_subflow_or_signal_addr() creates a subflow with the
  'subflow' endpoint, and extra_subflows is now 1.

- mptcp_pm_nl_check_work_pending() clears work_pending, but accept_addr is
  still true.

- The peer sends an ADD_ADDR with a non-zero ID. mptcp_pm_add_addr_received()
  only looks at accept_addr in this case, and schedules the worker.

- The limit is not checked before the increment above, so extra_subflows is
  now 2.

mptcp_pm_nl_add_addr_received() only compares extra_subflows with the limit
after having created the subflow:

	if (msk->pm.add_addr_accepted >= limit_add_addr_accepted ||
	    msk->pm.extra_subflows >= limit_extra_subflows)
		WRITE_ONCE(msk->pm.accept_addr, false);

Should the limit be checked before selecting a 'laminar' endpoint?

>  		found = 1;
>  		break;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
