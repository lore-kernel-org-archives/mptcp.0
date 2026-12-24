Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104677;
	b=tQ3Le53ccivuXZ8a+fVDE+/XCPdaLUUY3mFFMeVeD2T41ULZteoIp0wxM17n5Uurtd4x
	 uFkmGR/lWGIBw7sTSJu+mtFxeyxTs8bw4IPjo4LgDNMMCVF4zszO53wgzueg9M7sadb/6
	 X7AMmg7rkYQA1KJ1g6YPX3DgWqqf6KciA4yItac0dHPYveUPBJdKvBQLfoJy4Jg6ZWkbH
	 A/7DjAKp3+vmzX7rwU5Gasco5+NBVvUwrTxNDRFvxCV8iYMsYO00tRQd9lpMTjaKvQWPA
	 pQgaUktiQ9IeQ+Xw7+05WCWVaseZ3Q1id5qVIbDFh43NgHD86Uz67qPjgTUN0/fFPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104677;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8s4lF4S5Ff5L1xf4wDqeMA+nNex8cNZpfrgq677DArw=;
	b=0EauF/YXrHdSGYR+w8+K8gdyjAk31krkM2TZczzJmiENMJyxjEzslRBnxZ5hN9lrKgT9
	 5sx2dmfgwiyyfgcNOjuSQ2wHAbaYQKoMKpf6OV1YAQArCBnizHCIJiSSjavBIJwfdevez
	 edLJMEYf9pTyfWJFN0pZ9n0zWZgcHrtSGCvc8mBxDHxfBBFBSJrrBzD93sQ9XRIyQzQHC
	 5t/TJmBXLvSlpl5/KaxpG4iOJOQ+CZq9u5TuaXICLvdl8M31TPf6rVpz2fcz2WqPNwfpR
	 8i9iQTRHUIqyxz0lTp6cmiS/G28pzSGtJFcFliYN/sxYWZl8q4CmuB8np4bhVdnvQ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQOg4BU8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28266606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQOg4BU8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E6E1F008B5;
	Thu, 24 Dec 2026 09:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104676;
	bh=8s4lF4S5Ff5L1xf4wDqeMA+nNex8cNZpfrgq677DArw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BQOg4BU8CTTW+577+/l0zlrNWyHMQo6w4BOa/CslD7l2nw3nEJx5sb4p10tLGJvbk
	 lHAkfv8y90QVVElQRjEPvTGirpR7gwT0gXjrSdAKtEE1aoAYPnyboTI4Hcqpx0sjxP
	 EiPywzAQ4vhrsWThQ7gy9BDBg37UcH7QqCbaY0buZlAjfANDxQ0iGhRJ6yl4aHLC/E
	 uswnn6axcSz7Q7MMMEw4Nqsyat1j159fnpqKRmtWe7FISV3PbJZGPGQL1B3WjPaofs
	 jf5PiLIxMGfT8qhaSzFBxvitgS7K/q41lD2Ka0fFkaUtWq7gtw5j0pgnGmetO62LYb
	 b6hyJiGZ+UQ8Q==
Subject: Re: [PATCH mptcp-next mptcp-net v8 14/16] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:16 +0000
Message-ID: <179810467624.3131.18226436494648503248@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-14-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-14-4fe2ae8655ec@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 3 (2) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says MPTCP_PM_CMD_REMOVE is only needed
  before reusing an ID with another address/port, or an address/port…
- [Medium] The new mptcp_is_fully_established() guard in
  mptcp_pm_nl_subflow_create_doit() does not guarantee that the initial…
- [Medium] In mptcp_pm_nl_subflow_create_doit(), pm.lock is released
  between adding the new address entry and deleting it when…
- [Low] With only this commit applied, mptcp_join.sh still expects
  MPTCP_PM_CMD_SUBFLOW_DESTROY to remove the local address entry.
- [Low] With only this commit applied, userspace_pm.sh reuses a local
  address with another ID, and ID 23 with another address, after a 'dsf'…
- [Low] The netlink spec Documentation/netlink/specs/mptcp_pm.yaml
  describes 'remove' only as 'Announce removal' and 'subflow-destroy'…
- [Low] The comment 'The userspace PM sent the request too early?' in
  __mptcp_subflow_connect() is stale after this patch.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but with the
  userspace PM the u8 counter msk->pm.extra_subflows is incremented…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_remove_addr_entry() ignores the return value of…
- [Medium] This problem wasn't introduced by this patch, but a failed
  SUBFLOW_CREATE from an unspecified local address (0.0.0.0 or ::) can…

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, MPTCP_PM_CMD_SUBFLOW_DESTROY no longer removes the
local address entry, so that MPTCP_PM_CMD_REMOVE can still be used later to
send a RM_ADDR. The delete helper is now only used to drop new entries when a
subflow cannot be created, and MPTCP_PM_CMD_SUBFLOW_CREATE now checks that
the connection is fully established before adding an entry.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 605682b1a2236..8a46b1698b3a8 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -120,10 +120,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  	return ret;
>  }
>  
> -/* If the subflow is closed from the other peer (not via a
> - * subflow destroy command then), we want to keep the entry
> - * not to assign the same ID to another address and to be
> - * able to send RM_ADDR after the removal of the subflow.
> +/* Only for new entries, after an error: the other ones are kept until a REMOVE
> + * command, even without subflows, as the address might still be available.
>   */

[Severity: Medium]
This is a pre-existing issue, but can the RM_ADDR be silently lost when the
REMOVE command mentioned here is used while a previous RM_ADDR is pending?

mptcp_userspace_pm_remove_addr_entry() in net/mptcp/pm_userspace.c ignores
the return value of mptcp_pm_remove_addr():

	msk->pm.add_addr_signaled -= anno_nr;
	mptcp_pm_remove_addr(msk, &alist);

If two announced addresses are removed while the connection has no active
subflow, the first REMOVE leaves its RM_ADDR pending, because
mptcp_pm_addr_send_ack_avoid_list() has no subflow to send an ACK on.

The second REMOVE then hits this in net/mptcp/pm.c:mptcp_pm_remove_addr():

	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}

By then, mptcp_pm_nl_remove_doit() has already unlinked the entry, and it
still returns 0. The peer is not told about the second removal, and a retry
fails because the entry is gone.

Should this error be handled or reported to userspace?

>  static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  						struct mptcp_pm_addr_entry *addr)

[ ... ]

> @@ -413,22 +405,28 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (!entry.addr.id)
>  		entry.addr.port = 0;
>  
> +	lock_sock(sk);
> +
> +	/* Too early: the entry could be the one of the initial subflow */
> +	if (!mptcp_is_fully_established(sk)) {
> +		err = -ENOTCONN;
> +		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> +		goto release_sock;
> +	}

[Severity: Medium]
Is this check in mptcp_pm_nl_subflow_create_doit() enough to guarantee that
the initial ID0 entry is already in the list on the passive side?

In net/mptcp/protocol.c, mptcp_sk_clone_init() makes the msk visible by
token, marks it fully established and unlocks it. The ID0 entry is only added
after that, when subflow_syn_recv_sock() calls mptcp_pm_new_connection().

Could a SUBFLOW_CREATE with ID 0 then race like this?

CPU0
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)

CPU1
mptcp_pm_nl_subflow_create_doit()
  lock_sock(sk)
  mptcp_is_fully_established()                  <- true
  mptcp_userspace_pm_append_new_local_addr()    <- ID0, is_new = true

CPU0
  mptcp_pm_new_connection()
    mptcp_pm_userspace_created()                <- finds ID0, adds nothing

CPU1
  __mptcp_subflow_connect()                     <- fails, no sk_socket yet
  mptcp_userspace_pm_delete_local_addr()        <- removes the ID0 entry

mptcp_pm_userspace_created() only takes pm.lock, so the msk socket lock held
on CPU1 does not prevent this. The is_init_id0() early return that used to
protect this entry in mptcp_userspace_pm_delete_local_addr() is removed by
this patch.

The connection would be left without its ID0 entry, and REMOVE or GET_ADDR
for ID 0 would return -EINVAL. This looks like the case described in the
commit message:

    a new ID0 entry could become the one of the initial subflow, and be
    removed after the error.

[Severity: Low]
This isn't a bug, but is the comment in
net/mptcp/subflow.c:__mptcp_subflow_connect() now stale?

	/* The userspace PM sent the request too early? */
	if (!mptcp_is_fully_established(sk))
		goto err_out;

mptcp_pm_nl_subflow_create_doit() is the only userspace PM caller, and it now
does the same check under the same msk socket lock before calling
__mptcp_subflow_connect(). The check can still be hit by the in-kernel PM, so
maybe only the comment needs an update?

> +
>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
>  						       &is_new);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> -		goto create_err;
> +		goto release_sock;
>  	}
>  
>  	spin_lock_bh(&msk->pm.lock);
>  	msk->pm.extra_subflows++;
>  	spin_unlock_bh(&msk->pm.lock);

[Severity: High]
This isn't a bug introduced by this patch, but can msk->pm.extra_subflows
wrap here? It is a u8, and mptcp_pm_nl_subflow_create_doit() increments it
without any upper bound.

Repeating SUBFLOW_CREATE with the same address and ID, and without a fixed
local port, matches the existing entry each time, so the address list does
not limit the number of subflows.

The passive side has the same unbounded increment when a userspace PM daemon
is active, for each MP_JOIN accepted from the peer:

net/mptcp/pm.c:mptcp_pm_allow_new_subflow() {
	...
	if (mptcp_userspace_pm_active(msk)) {
		spin_lock_bh(&pm->lock);
		pm->extra_subflows++;
		spin_unlock_bh(&pm->lock);
		return true;
	}
	...
}

The 256th concurrent extra subflow moves the counter from 255 to 0. The next
subflow close then triggers the warning in mptcp_pm_subflow_check_next():

	if (!WARN_ON_ONCE(pm->extra_subflows == 0))
		pm->extra_subflows--;

A failed connect right after the wrap triggers a similar one in
__mptcp_pm_close_subflow(). The subflow counters reported to userspace are
also wrong from then on.

Could both paths refuse new subflows under pm.lock when the counter is
already at U8_MAX, or could a wider counter be used?

>  
> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
> -	release_sock(sk);
> -
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  

[Severity: Medium]
Can the error path of mptcp_pm_nl_subflow_create_doit() remove an entry whose
ID was just given to another subflow?

		if (is_new) {
			spin_lock_bh(&msk->pm.lock);
			mptcp_userspace_pm_delete_local_addr(msk, &entry);
			spin_unlock_bh(&msk->pm.lock);
		}

pm.lock is released between the addition of the entry and this deletion. In
between, an incoming MP_JOIN to the same local address can be handled in
softirq, without the msk socket lock:

subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_pm_userspace_get_local_id()
      mptcp_userspace_pm_lookup_addr()    <- matches the temporary entry

The ID is stored in subflow_req->local_id. If __mptcp_subflow_connect() then
fails, e.g. on a bind error, the entry is deleted because is_new is still
true, while the passive subflow keeps using this ID.

After that, MPTCP_PM_CMD_REMOVE for this ID fails with -EINVAL and no RM_ADDR
can be sent. The window existed before this patch, but is this not the same
symptom as the one described in the commit message for an address that "is
used by other subflows"? The commit message also says there is no need "to
add a refcount for the addresses used by multiple subflows".

[Severity: Medium]
This is a pre-existing issue, but can a failed SUBFLOW_CREATE from an
unspecified local address (0.0.0.0 or ::) leave an extra entry in the list?

In that case, __mptcp_subflow_connect() sets local_id to -1, and the ID is
resolved later, during the connect:

tcp_connect()
  subflow_rebuild_header()
    subflow_chk_local_id()
      mptcp_pm_get_local_id()
        mptcp_pm_userspace_get_local_id()
          mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL)

This can add a second entry, for the routed source address. If tcp_connect()
fails after that, e.g. with -ENOBUFS when tcp_stream_alloc_skb() fails, the
error path in mptcp_pm_nl_subflow_create_doit() only deletes the entry from
the request.

The implicit entry then stays in the list and in local_addr_used, and using
this address with another ID fails with -EINVAL until a REMOVE is sent.

[ ... ]

> @@ -555,9 +556,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
>  		goto release_sock;
>  	}
>  
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
> -	spin_unlock_bh(&msk->pm.lock);

[Severity: Medium]
What happens to the flags and ifindex of the entry now that
mptcp_pm_nl_subflow_destroy_doit() keeps it?

If the daemon destroys a subflow, then creates or announces the same address
and ID with different flags (e.g. without backup) or another ifindex,
mptcp_userspace_pm_append_new_local_addr() matches the kept entry:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

The command succeeds, but e->flags and e->ifindex are not updated. Before
this patch, the destroy dropped the entry and the next command stored the new
attributes.

The new subflow itself uses the requested flags, but a later incoming MP_JOIN
to this address reads the old ones in mptcp_pm_userspace_get_priority():

	backup = entry && !!(entry->flags & MPTCP_PM_ADDR_FLAG_BACKUP);

GET_ADDR and its dump would also report the old values.

The commit message only mentions a REMOVE before using the ID "with another
address or local port, or this address and local port with another ID".

Should the existing entry be updated on a full match, or should this case be
documented as well?

[Severity: Low]
With only this patch applied, do the userspace PM subtests in
tools/testing/selftests/net/mptcp/mptcp_join.sh fail?

userspace_tests() still expects the entry to be gone after a subflow destroy,
for example:

	userspace_pm_chk_dump_addr "${ns2}" \
		"" \
		"after rm_sf 20"

This affects the "userspace pm add & remove address" and "userspace pm create
destroy subflow" subtests: the dumps after rm_sf, the "after rm_addr 20" and
"after error" dumps, and the local_addr_used checks.

The commit message says the selftests are adapted in the next patches, and
this one is resolved later in the series by "selftests: mptcp: join:
explicitly remove userspace pm addresses". Is the temporary failure when
bisecting at this commit acceptable?

[Severity: Low]
Similarly, does tools/testing/selftests/net/mptcp/userspace_pm.sh fail with
only this patch applied?

test_subflows() and test_subflows_v4_v6_mix() reuse an address with another
ID, or ID 23 with another address, after a dsf without a rem for ID 23. For
example, 10.0.2.1 is still linked to ID 23 on server4_token when
test_subflows() does this:

	ip netns exec "$ns1" ./pm_nl_ctl ann 10.0.2.1 token "$server4_token" id\
	   $server_addr_id

mptcp_userspace_pm_append_new_local_addr() now rejects such ann and csf
commands with -EINVAL, and several verify_subflow_events checks then fail.

This is resolved later in the series by "selftests: mptcp: userspace: clear
local address entries", so it is only visible when testing or bisecting at
this commit.

[Severity: Low]
This isn't a runtime bug, but should
Documentation/netlink/specs/mptcp_pm.yaml be updated along with this change
in mptcp_pm_nl_subflow_destroy_doit()?

The spec currently has:

      name: remove
      doc: Announce removal

      name: subflow-destroy
      doc: Destroy subflow

After this patch, remove is needed to release an address ID, even after an
explicit subflow-destroy. It can also succeed without announcing anything:
mptcp_userspace_pm_remove_addr_entry() returns early when the address is
neither announced nor used by a subflow, while mptcp_pm_nl_remove_doit() has
already unlinked the entry and returns 0.

Could the two doc strings mention this?

>  	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);
>  	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));
>  	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RMSUBFLOW);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
