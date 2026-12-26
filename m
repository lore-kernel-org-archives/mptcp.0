Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249026;
	b=Dtt85GeR5qE72oFoZiUmstNgF7O0flvEftCJdxNE0p9MpmOhd0z8g/9d2DM900INL4yN
	 vtClUbWUuacqrifMiYgckjC7VwskJxJ/L/tbBEC0j40EIkQK1jfLORItX5ioCifcCxGi4
	 GqUmUQUbLTXZP8wrURWhwU1PW+X63fapSvosKK0c9RogevBCBuwVCNx8fsafQwPxW4lNN
	 ANVTLyfPGwYLmg7t9aniNhVGCh10ZrAW09J2B+7iGeB0CLcRxsmn6AkPzXze4ZuyAV51Q
	 iNN4K4HYZ2mplI1JQ+f6n3I/GbFvoTZT3MsgpOA+Pzzl4jNEkC+54Kd5N5TMFsjIWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249026;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0gq1mt2rgNzg5kyBYeVuMSVVo223aievrTh9itEFwug=;
	b=z/V8nAPbnf/ql/xm/kbJtmV+NFYVbMdXhDc5tBwhA15BJnWN/wPuehJW5dahhTQmMwMm
	 kovEfcfzm5DKOkBZGfS7fbn+sUezxAlbxWUkYhxFc5mW4DRly0Tf/x8ydhbhG7AW5d7EL
	 4hVZORQuilKiuR3CZaxeouGG+jD74uv75c2gH+5FnBi1j83mIDO9OQ8QJQGh8lyNcXltJ
	 zQsPMIGZaGQFzSEblwXKPhlcEczJxmGCbX12fwI1/Qt0hMnFtGvc0V8mpB/n9M/teKw0x
	 U6vwtwhb5rPKlr8ngawsFYnONkkuMKrGi0gBJDpY8KlTqJmF9jCcE73wj7qUis9KRGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dmwqx/a5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0613F606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmwqx/a5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718AC1F000E7;
	Sat, 26 Dec 2026 01:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249025;
	bh=0gq1mt2rgNzg5kyBYeVuMSVVo223aievrTh9itEFwug=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dmwqx/a5gBaJw9Wcbae5vxrfjC2N/NQ4/Sf72y2mKpEtremvUe1fk2jD1pZ8DhGH1
	 mIsNO+5i0tX0L4kxocc5LOhNyBRWNJdm5/M1wdi/rtS8Odp3MqGSYuQekmU9i85WhE
	 wtzY8LgJd/xs58tZLo5iIcIOhhk59COL4nN+jQJAWOo+ar4EeDk6QisNFDmWAlgYyz
	 lMIyd11wAs0y0I+VS3qPxNueCpsJMOT8BItoNvjMRmaWvoikvKKxMmPEfCt1nGaaPP
	 Ev/AQV3dO0dajKqS8eTkIEQeYCjf+yhmp/YC1lWVJgSY0fr1r6u2PjbEqiI8L4+ZUT
	 tETOukbuozv5g==
Subject: Re: [PATCH mptcp-net v9 06/19] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:05 +0000
Message-ID: <179824902503.3131.3226767785427511073@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-6-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-6-b2d3d2611e5b@kernel.org>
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

Critical: 0 · High: 0 (2) · Medium: 6 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_pm_userspace_get_local_id() returns 0 for the initial
  address even when the ID0 entry could not be added back.
- [Medium] After this patch, REMOVE 0 can delete the initial {A, port 0,
  id 0} entry.
- [Medium] An MP_JOIN SYN with a valid token is enough to add back the
  ID0 entry that the userspace daemon explicitly removed, even if the…
- [Medium] Removing ID 0 while another RM_ADDR is still pending loses the
  signal, and it can no longer be retried.
- [Medium] If the daemon removes ID 0 while a passive MP_JOIN to the
  initial address is in progress, the resulting subflow has local ID 0…
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() misses or spuriously sends
  RM_ADDR(0)

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  makes it reachable from a well-behaved Linux peer.
- [High] This problem wasn't introduced by this patch, but an MP_JOIN SYN
  can dereference a NULL msk->pm.ops while the connection is being torn…

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit drops the special case used by the userspace PM to remove the
ID 0, now that the initial address has its own entry in the local address
list. Removing ID 0 then depends on this entry rather than on a subflow using
ID 0. New subflows using the initial address take their ID from the list, and
the ID 0 entry is added back if it is missing.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 4e9a1a20c4971..3ee5ee4edc9ba 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1057,11 +1057,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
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

[Severity: High]
This isn't a bug introduced by this patch, but can a remote peer trigger the
WARN_ON_ONCE() in mptcp_pm_nl_rm_addr() on a host using the in-kernel PM?

net/mptcp/pm_kernel.c:mptcp_pm_nl_rm_addr() {
	if (rm_id && !WARN_ON_ONCE(msk->pm.add_addr_accepted == 0)) {
    ...
}

If the victim opens an MP_JOIN subflow from its own subflow endpoint to the
peer's initial address, request_join is set and no ADD_ADDR was accepted.
subflow_finish_connect() then takes the remote ID from the SYN-ACK:

	WRITE_ONCE(subflow->remote_id, mp_opt.join_id);

If this ID is not zero, and the peer later sends an RM_ADDR for it:

mptcp_pm_rm_addr_or_subflow()
  removed |= subflow->request_join;
  mptcp_pm_nl_rm_addr(msk, rm_id)
    WARN_ON_ONCE(msk->pm.add_addr_accepted == 0)

Nothing on this path seems to check that an ADD_ADDR was accepted.

Before this patch, a Linux peer with the userspace PM always answered with
ID 0 for its initial address, and the rm_id check skipped the warning. With
the condition above, it can now answer with the non-zero ID used to announce
the initial address and port, so a well-behaved peer can also trigger this.

The notes below the --- line mention this case and point to "mptcp: pm:
kernel: no warn on unexpected RM_ADDR", but that fix is not in this series.
Should it be applied before this patch?

[Severity: High]
This is a pre-existing issue, but can an MP_JOIN SYN dereference a NULL
msk->pm.ops while the connection is being torn down?

subflow_token_join_request() gets the msk with mptcp_token_get_sock(), which
takes a socket reference, but not the msk socket lock:

CPU A
subflow_token_join_request()
  msk = mptcp_token_get_sock()

CPU B
mptcp_destroy_common()
  mptcp_token_destroy(msk)
  mptcp_pm_destroy(msk)
    mptcp_pm_ops_release()
      msk->pm.ops = NULL;

CPU A
  mptcp_pm_get_local_id()
    msk->pm.ops->get_local_id(msk, &skc_local)
  mptcp_pm_is_backup()
    msk->pm.ops->get_priority(msk, &skc_local)

mptcp_token_destroy() only blocks new lookups, and there doesn't appear to be
a grace period before ops is cleared. Neither call checks for NULL.

With this patch, userspace PM joins to the initial address also reach
get_local_id(), where they previously returned 0 early. They already reached
the unchecked get_priority() call right after.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 35bcbd2deef78..e9b945f3d8574 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -172,6 +173,13 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  	if (id != -1)
>  		return id;
>  
> +	/* Initial address used again after having been removed: same ID */
> +	mptcp_local_address((struct sock_common *)msk, &msk_local);
> +	if (mptcp_addresses_equal(&msk_local, &skc->addr, false)) {
> +		mptcp_pm_userspace_add_id0(msk, (struct sock *)msk);
> +		return 0;
> +	}
> +

[Severity: Medium]
What happens here if mptcp_pm_userspace_add_id0() fails to add the entry?
The helper returns void, so mptcp_pm_userspace_get_local_id() returns 0 in
all cases.

Once the daemon has removed ID 0, mptcp_userspace_pm_append_new_local_addr()
can fail in three ways:

- ID 0 is now linked to another address B, e.g. via
  MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0. Only the ID matches, so -EINVAL is
  returned. No race is needed.

- MPTCP_PM_CMD_ANNOUNCE or MPTCP_PM_CMD_SUBFLOW_CREATE links the initial
  address to another ID between the two pm.lock sections: -EINVAL again. The
  SYN path doesn't hold the msk socket lock.

- sock_kmemdup() with GFP_ATOMIC fails: -ENOMEM.

The new subflow then uses local ID 0 without a matching entry in the list.

In the first case, MPTCP_PM_CMD_REMOVE with ID 0 looks at B's address. If B
is neither announced nor used by a subflow, the command succeeds without
sending an RM_ADDR, and a retry fails while the subflow on the initial
address is still up.

In the two other cases, the command fails with "address with id 0 not found".

The removed mptcp_userspace_pm_remove_id_zero_address() looked for live
subflows with local_id 0, so it handled all of these. The commit message says:

> The entry has to be added back in this case, like with the other
> addresses, to be able to close this subflow later on.

Should the error be propagated here, like it is for the other addresses at
the end of this function?

[Severity: Medium]
Can an MP_JOIN SYN that never results in a subflow add back the ID 0 entry
that the daemon explicitly removed?

For the userspace PM, joins to the initial address now reach this code from
the SYN processing, when only the token has been checked:

subflow_check_req()
  subflow_token_join_request()
    mptcp_pm_get_local_id()
      mptcp_pm_userspace_get_local_id()
        mptcp_pm_userspace_add_id0()

This is before the mptcp_pm_announced_has_ssk() port check in
subflow_check_req(), and before subflow_hmac_valid() is called for the third
ACK in subflow_syn_recv_sock(). If the request is then rejected or never
completed, nothing seems to remove the entry.

After that, announcing the initial address without a port under another ID
fails with "did not match address and id", and so does creating a subflow
with ID 0 from another address. The entry is also skipped by
mptcp_userspace_pm_dump_addr(), so it is not visible in dumps.

The commit message says the entry is added back "because a new subflow is
using the initial address", but no subflow has been created in this case.

>  	/* Same ID for all the subflows using this address */
>  	skc->addr.port = 0;
>  
> @@ -276,37 +284,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
Can the RM_ADDR for ID 0 now be sent when no subflow uses this ID, or
be skipped when one does?

The removed helper looked for a subflow with local_id 0. The removal now
goes through mptcp_userspace_pm_remove_addr_entry(). If the address was
not announced, this relies on mptcp_pm_has_subflow_saddr(), which only
compares addresses:

	mptcp_local_address(skc, &cur);
	if (mptcp_addresses_equal(&cur, saddr, saddr->port))
		return true;

It doesn't look at subflow->local_id or at the subflow state, and the
port is ignored because the ID 0 entry has no port.

An RM_ADDR for ID 0 can then be sent while no subflow uses this ID:

- The initial subflow is closed, but other subflows keep the msk alive.
  __mptcp_close_ssk() leaves msk->first in conn_list. On disconnect,
  mptcp_subflow_ctx_reset() sets local_id to -1, so the old code skipped
  it. But inet_bhash2_reset_saddr() keeps the source address when
  SOCK_BINDADDR_LOCK is set, e.g. with a bound client socket, and the
  closed subflow now matches.

- Another subflow uses the initial address with a specific port and
  another ID, e.g. 5, as described in the commit message. It matches the
  ID 0 entry, even if the initial subflow is gone.

A similar case is when the initial subflow has been closed with
MPTCP_PM_CMD_SUBFLOW_DESTROY: close_event_done makes mptcp_close_ssk()
return early later on, so tcp_disconnect() is not called and the address
stays set. That one doesn't look new, as local_id is not reset either.

In the other direction, once the initial entry has been removed, ID 0 can
be linked to another address B. If a subflow then uses the initial
address with local_id 0, e.g. after an MP_JOIN from the peer, removing
ID 0 only looks for B. Without a match, the entry is deleted and the
command reports success, but no RM_ADDR is sent and the subflow stays up.
The notes below the --- line only mention this for 0.0.0.0. This overlaps
with the ignored mptcp_pm_userspace_add_id0() failure, but here it is the
address-only match that hides the subflow.

Would it make sense to compare subflow->local_id with entry->addr.id
here, at least for ID 0, instead of only relying on the address? Or is
there a reason to prefer the address match for this ID?

[Severity: Medium]
Without this lookup by local_id, can a subflow with ID 0 become impossible to
remove if MPTCP_PM_CMD_REMOVE is handled while a passive MP_JOIN to the
initial address is in progress?

MP_JOIN SYN, ID 0 entry present
  subflow_token_join_request()
    subflow_req->local_id = local_id;

MPTCP_PM_CMD_REMOVE with ID 0
  mptcp_pm_nl_remove_doit()
    list_del_rcu(&match->list);

third ACK
  subflow_ulp_clone()
    subflow_set_local_id(new_ctx, subflow_req->local_id);

mptcp_pm_has_subflow_saddr() only walks conn_list, so it doesn't see the
pending request. If no other subflow uses the address and it was not
announced, this first command reports success without sending an RM_ADDR.

Neither subflow_ulp_clone() nor mptcp_finish_join() checks the address list
again, so the new subflow has local ID 0 without an entry. Later removals of
ID 0 then fail with "address with id 0 not found".

The code removed here would have found this subflow and sent the RM_ADDR. The
window is at least one RTT, and the peer controls when the third ACK is sent.

> -
> -	list.ids[list.nr++] = 0;
> -
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_pm_remove_addr(msk, &list);
> -	spin_unlock_bh(&msk->pm.lock);
> -
> -	err = 0;

[Severity: Medium]
Is the RM_ADDR for ID 0 now lost, without a way to retry, if another RM_ADDR
is still pending?

mptcp_pm_nl_remove_doit() unlinks the entry first, and then calls
mptcp_userspace_pm_remove_addr_entry(), which ignores the return value of
mptcp_pm_remove_addr():

net/mptcp/pm.c:mptcp_pm_remove_addr() {
    ...
	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}
    ...
}

The command reports success, but nothing was queued for ID 0. Sending it
again fails because the entry is gone, even with a live subflow using ID 0.

The code removed here also ignored this error, but it only needed a live
subflow with local_id 0, so the daemon could send the command again.

The notes below the --- line say:

> Same as with the other IDs: the RM_ADDR is dropped if a previous one is
> still pending, i.e. without any active subflow.

Is that accurate? mptcp_established_options() writes either an ADD_ADDR or an
RM_ADDR on a given ACK:

	if (mptcp_established_options_add_addr(sk, skb, &opt_size, remaining,
					       has_ts, opts)) {
    ...
	} else if (mptcp_established_options_rm_addr(sk, skb, &opt_size,
						     remaining, opts)) {

With an ADD_ADDR or its echo pending, the RM_ADDR would stay queued until the
next packet, even with active subflows.

[ ... ]

> @@ -349,11 +326,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	if (id_val == 0) {
> -		err = mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -

[Severity: Medium]
Can two different local addresses end up sharing ID 0 on the same connection
after this change?

With this exception gone, mptcp_pm_nl_remove_doit() can delete the initial
entry for address A. mptcp_pm_nl_subflow_create_doit() then accepts ID 0 for
any other local address B, as it doesn't compare B with the initial address:

	if (!entry.addr.id)
		entry.addr.port = 0;

	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

B's entry is also treated as the initial one, because is_init_id0() doesn't
look at the address:

	return entry->addr.id == 0 && entry->addr.port == 0;

It is then not counted in local_addr_used, and it is skipped in dumps.

If the peer later joins the initial address A, the lookup fails,
mptcp_pm_userspace_add_id0() is refused because ID 0 belongs to B, and
mptcp_pm_userspace_get_local_id() still returns 0. An RM_ADDR for ID 0 would
then affect the subflows of both addresses.

The "id 0 subflow from another IP" subtest in mptcp_join.sh expects a failure
when using ID 0 from another address, but it only checks this while the
initial entry is still present.

This overlaps with the first case of the ignored insertion failure in
mptcp_pm_userspace_get_local_id() mentioned above.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
